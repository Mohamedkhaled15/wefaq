import 'package:equatable/equatable.dart';

import '../../domain/entities/member_card.dart';

/// Distinct states for the Discover tab.
sealed class DiscoverState extends Equatable {
  const DiscoverState();

  @override
  List<Object?> get props => [];
}

class DiscoverInitialState extends DiscoverState {
  const DiscoverInitialState();
}

/// First feed load is in flight.
class DiscoverLoadingState extends DiscoverState {
  const DiscoverLoadingState();
}

class DiscoverErrorState extends DiscoverState {
  const DiscoverErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class DiscoverLoadedState extends DiscoverState {
  const DiscoverLoadedState({
    required this.feed,
    this.segment = latestSegment,
    this.currentIndex = 0,
    this.isActing = false,
    this.favorites = const [],
    this.favoritesPage = 1,
    this.favoritesHasMore = false,
    this.favoritesLoading = false,
    this.favoritesLoadingMore = false,
    this.favoritesErrorMessage,
    this.favoritesLoaded = false,
  });

  static const int latestSegment = 0;
  static const int savedSearchesSegment = 1;
  static const int favoritesSegment = 2;

  final DiscoverFeed feed;
  final int segment;

  /// Position of the profile shown in the Latest segment.
  final int currentIndex;

  /// A write action (interest / shortlist) is in flight.
  final bool isActing;

  /// Saved profiles from `GET member/my-shortlists`, paginated.
  final List<MemberCard> favorites;
  final int favoritesPage;
  final bool favoritesHasMore;
  final bool favoritesLoading;
  final bool favoritesLoadingMore;
  final String? favoritesErrorMessage;
  final bool favoritesLoaded;

  /// The profile currently on screen; null once the member skipped past the
  /// last card of the feed.
  MemberCard? get currentProfile {
    if (currentIndex < 0 || currentIndex >= feed.latest.length) return null;
    return feed.latest[currentIndex];
  }

  DiscoverLoadedState copyWith({
    DiscoverFeed? feed,
    int? segment,
    int? currentIndex,
    bool? isActing,
    List<MemberCard>? favorites,
    int? favoritesPage,
    bool? favoritesHasMore,
    bool? favoritesLoading,
    bool? favoritesLoadingMore,
    String? favoritesErrorMessage,
    bool clearFavoritesError = false,
    bool? favoritesLoaded,
  }) {
    return DiscoverLoadedState(
      feed: feed ?? this.feed,
      segment: segment ?? this.segment,
      currentIndex: currentIndex ?? this.currentIndex,
      isActing: isActing ?? this.isActing,
      favorites: favorites ?? this.favorites,
      favoritesPage: favoritesPage ?? this.favoritesPage,
      favoritesHasMore: favoritesHasMore ?? this.favoritesHasMore,
      favoritesLoading: favoritesLoading ?? this.favoritesLoading,
      favoritesLoadingMore: favoritesLoadingMore ?? this.favoritesLoadingMore,
      favoritesErrorMessage:
          clearFavoritesError
              ? null
              : (favoritesErrorMessage ?? this.favoritesErrorMessage),
      favoritesLoaded: favoritesLoaded ?? this.favoritesLoaded,
    );
  }

  @override
  List<Object?> get props => [
    feed,
    segment,
    currentIndex,
    isActing,
    favorites,
    favoritesPage,
    favoritesHasMore,
    favoritesLoading,
    favoritesLoadingMore,
    favoritesErrorMessage,
    favoritesLoaded,
  ];
}
