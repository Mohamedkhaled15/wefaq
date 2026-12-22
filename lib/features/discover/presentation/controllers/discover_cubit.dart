import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/member_card.dart';
import '../../domain/usecases/discover_action_usecase.dart';
import '../../domain/usecases/get_discover_feed_usecase.dart';
import '../../domain/usecases/get_shortlists_usecase.dart';
import 'discover_state.dart';

class DiscoverCubit extends Cubit<DiscoverState> {
  DiscoverCubit({
    required GetDiscoverFeedUseCase getDiscoverFeed,
    required GetShortlistsUseCase getShortlists,
    required DiscoverActionUseCase discoverAction,
  }) : _getDiscoverFeed = getDiscoverFeed,
       _getShortlists = getShortlists,
       _discoverAction = discoverAction,
       super(const DiscoverInitialState());

  final GetDiscoverFeedUseCase _getDiscoverFeed;
  final GetShortlistsUseCase _getShortlists;
  final DiscoverActionUseCase _discoverAction;

  /// Invalidates feed responses that arrive after a newer request.
  int _feedRequestId = 0;

  /// Invalidates favorites responses that arrive after a newer request.
  int _favoritesRequestId = 0;

  /// First load of the Discover feed.
  Future<void> load() async {
    if (isClosed) return;

    final requestId = ++_feedRequestId;
    emit(const DiscoverLoadingState());

    final result = await _getDiscoverFeed();
    if (isClosed || requestId != _feedRequestId) return;

    result.fold(
      (failure) => emit(DiscoverErrorState(failure.message)),
      (feed) => emit(DiscoverLoadedState(feed: feed)),
    );
  }

  /// Pull-to-refresh of the feed.
  ///
  /// Returns the failure message, or `null` when the refresh succeeded, so the
  /// page can show a toast without dropping the data already on screen.
  Future<String?> refresh() async {
    if (isClosed) return null;

    final current = state;
    if (current is! DiscoverLoadedState) {
      await load();
      final latest = state;
      return latest is DiscoverErrorState ? latest.message : null;
    }

    final requestId = ++_feedRequestId;
    final result = await _getDiscoverFeed();
    if (isClosed || requestId != _feedRequestId) return null;

    final latest = state;
    return result.fold(
      (failure) => failure.message,
      (feed) {
        if (latest is! DiscoverLoadedState) return null;
        final maxIndex = feed.latest.isEmpty ? 0 : feed.latest.length - 1;
        emit(
          latest.copyWith(
            feed: feed,
            currentIndex:
                latest.currentIndex > maxIndex ? maxIndex : latest.currentIndex,
          ),
        );
        return null;
      },
    );
  }

  void selectSegment(int index) {
    final current = state;
    if (isClosed || current is! DiscoverLoadedState) return;
    if (current.segment == index) return;

    emit(current.copyWith(segment: index));

    if (index == DiscoverLoadedState.favoritesSegment &&
        !current.favoritesLoaded &&
        !current.favoritesLoading) {
      loadFavoritesFirstPage();
    }
  }

  /// "Not for me": moves to the next member locally.
  void skip() {
    final current = state;
    if (isClosed || current is! DiscoverLoadedState) return;

    emit(current.copyWith(currentIndex: current.currentIndex + 1));
  }

  /// Shows interest in the member currently on screen.
  Future<String?> expressInterest() async {
    if (isClosed) return null;

    final current = state;
    if (current is! DiscoverLoadedState) return null;

    final profile = current.currentProfile;
    if (profile == null ||
        current.isActing ||
        profile.interestSent ||
        profile.interestReceived) {
      return null;
    }

    emit(current.copyWith(isActing: true));
    final result = await _discoverAction(
      DiscoverActionParams(
        action: DiscoverAction.expressInterest,
        userId: profile.userId,
      ),
    );
    if (isClosed) return null;

    final failure = result.fold((failure) => failure.message, (_) => null);
    final latest = state;
    if (failure != null) {
      if (latest is DiscoverLoadedState) {
        emit(latest.copyWith(isActing: false));
      }
      return failure;
    }

    if (latest is DiscoverLoadedState) {
      final updated = _updateCard(
        latest.feed.latest,
        profile.userId,
        (card) => card.copyWith(expressInterest: true, interestStatus: 'sent'),
      );
      emit(
        latest.copyWith(
          feed: DiscoverFeed(latest: updated, newcomers: latest.feed.newcomers),
          isActing: false,
        ),
      );
    }
    return null;
  }

  /// Adds or removes the member currently on screen from the shortlist.
  Future<String?> toggleShortlist() async {
    if (isClosed) return null;

    final current = state;
    if (current is! DiscoverLoadedState) return null;

    final profile = current.currentProfile;
    if (profile == null || current.isActing) return null;

    final action =
        profile.isShortlisted
            ? DiscoverAction.removeShortlist
            : DiscoverAction.addShortlist;

    emit(current.copyWith(isActing: true));
    final result = await _discoverAction(
      DiscoverActionParams(action: action, userId: profile.userId),
    );
    if (isClosed) return null;

    final failure = result.fold((failure) => failure.message, (_) => null);
    final latest = state;
    if (failure != null) {
      if (latest is DiscoverLoadedState) {
        emit(latest.copyWith(isActing: false));
      }
      return failure;
    }

    if (latest is DiscoverLoadedState) {
      final updated = _updateCard(
        latest.feed.latest,
        profile.userId,
        (card) => card.copyWith(
          shortlistStatus: action == DiscoverAction.addShortlist ? 1 : 0,
        ),
      );
      emit(
        latest.copyWith(
          feed: DiscoverFeed(latest: updated, newcomers: latest.feed.newcomers),
          isActing: false,
        ),
      );
    }
    return null;
  }

  /// Loads the first page of saved profiles.
  Future<void> loadFavoritesFirstPage() async {
    if (isClosed) return;

    final current = state;
    if (current is! DiscoverLoadedState) return;

    final requestId = ++_favoritesRequestId;
    emit(current.copyWith(favoritesLoading: true, clearFavoritesError: true));

    final result = await _getShortlists(const ShortlistsParams(page: 1));
    if (isClosed || requestId != _favoritesRequestId) return;

    final latest = state;
    if (latest is! DiscoverLoadedState) return;

    result.fold(
      (failure) => emit(
        latest.copyWith(
          favoritesLoading: false,
          favoritesErrorMessage: failure.message,
        ),
      ),
      (response) => emit(
        latest.copyWith(
          favorites: response.items,
          favoritesPage: response.currentPage,
          favoritesHasMore: response.hasMore,
          favoritesLoaded: true,
          favoritesLoading: false,
          clearFavoritesError: true,
        ),
      ),
    );
  }

  /// Pull-to-refresh of the saved profiles list.
  Future<String?> refreshFavorites() async {
    if (isClosed) return null;

    final current = state;
    if (current is! DiscoverLoadedState) return null;

    final requestId = ++_favoritesRequestId;
    final result = await _getShortlists(const ShortlistsParams(page: 1));
    if (isClosed || requestId != _favoritesRequestId) return null;

    final latest = state;
    if (latest is! DiscoverLoadedState) return null;

    return result.fold(
      (failure) {
        if (latest.favorites.isEmpty) {
          emit(
            latest.copyWith(
              favoritesLoading: false,
              favoritesErrorMessage: failure.message,
            ),
          );
        }
        return failure.message;
      },
      (response) {
        emit(
          latest.copyWith(
            favorites: response.items,
            favoritesPage: response.currentPage,
            favoritesHasMore: response.hasMore,
            favoritesLoaded: true,
            favoritesLoading: false,
            clearFavoritesError: true,
          ),
        );
        return null;
      },
    );
  }

  /// Loads the next page of saved profiles when the list nears its end.
  Future<void> loadFavoritesNextPage() async {
    if (isClosed) return;

    final current = state;
    if (current is! DiscoverLoadedState ||
        current.segment != DiscoverLoadedState.favoritesSegment ||
        current.favoritesLoading ||
        current.favoritesLoadingMore ||
        !current.favoritesLoaded ||
        !current.favoritesHasMore) {
      return;
    }

    final requestId = ++_favoritesRequestId;
    emit(current.copyWith(favoritesLoadingMore: true, clearFavoritesError: true));

    final result = await _getShortlists(
      ShortlistsParams(page: current.favoritesPage + 1),
    );
    if (isClosed || requestId != _favoritesRequestId) return;

    final latest = state;
    if (latest is! DiscoverLoadedState) return;

    result.fold(
      (failure) => emit(
        latest.copyWith(
          favoritesLoadingMore: false,
          favoritesErrorMessage: failure.message,
        ),
      ),
      (response) {
        final stateNow = state;
        if (stateNow is! DiscoverLoadedState) return;
        final seen = stateNow.favorites.map((item) => item.userId).toSet();
        emit(
          stateNow.copyWith(
            favorites: [
              ...stateNow.favorites,
              ...response.items.where((item) => seen.add(item.userId)),
            ],
            favoritesPage: response.currentPage,
            favoritesHasMore: response.hasMore,
            favoritesLoadingMore: false,
            clearFavoritesError: true,
          ),
        );
      },
    );
  }

  List<MemberCard> _updateCard(
    List<MemberCard> cards,
    int userId,
    MemberCard Function(MemberCard card) update,
  ) {
    return [
      for (final card in cards)
        if (card.userId == userId) update(card) else card,
    ];
  }
}
