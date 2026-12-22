import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/likes_repository.dart';
import 'likes_state.dart';

class LikesCubit extends Cubit<LikesState> {
  LikesCubit({required LikesRepository repository})
    : _repository = repository,
      super(const LikesInitialState());

  final LikesRepository _repository;

  int _receivedRequestId = 0;
  int _sentRequestId = 0;

  Future<void> load() async {
    if (isClosed) return;
    final requestId = ++_receivedRequestId;
    emit(const LikesLoadingState());

    final result = await _repository.fetchInterestRequests(page: 1);
    if (isClosed || requestId != _receivedRequestId) return;

    result.fold(
      (failure) => emit(LikesErrorState(failure.message)),
      (response) => emit(
        LikesLoadedState(
          received: response.items,
          receivedPage: response.currentPage,
          receivedHasMore: response.hasMore,
        ),
      ),
    );
  }

  Future<String?> refresh() async {
    if (isClosed) return null;
    final current = state;
    if (current is! LikesLoadedState) {
      await load();
      final latest = state;
      return latest is LikesErrorState ? latest.message : null;
    }

    if (current.segment == LikesLoadedState.sentSegment) {
      return _refreshSent();
    }
    return _refreshReceived();
  }

  Future<String?> _refreshReceived() async {
    final requestId = ++_receivedRequestId;
    final result = await _repository.fetchInterestRequests(page: 1);
    if (isClosed || requestId != _receivedRequestId) return null;

    final latest = state;
    if (latest is! LikesLoadedState) return null;

    return result.fold((failure) => failure.message, (response) {
      emit(
        latest.copyWith(
          received: response.items,
          receivedPage: response.currentPage,
          receivedHasMore: response.hasMore,
          clearReceivedError: true,
        ),
      );
      return null;
    });
  }

  Future<void> loadSentFirstPage() async {
    if (isClosed) return;
    final current = state;
    if (current is! LikesLoadedState) return;

    final requestId = ++_sentRequestId;
    emit(current.copyWith(sentLoading: true, clearSentError: true));

    final result = await _repository.fetchMyInterests(page: 1);
    if (isClosed || requestId != _sentRequestId) return;

    final latest = state;
    if (latest is! LikesLoadedState) return;

    result.fold(
      (failure) => emit(
        latest.copyWith(sentLoading: false, sentErrorMessage: failure.message),
      ),
      (response) => emit(
        latest.copyWith(
          sent: response.items,
          sentPage: response.currentPage,
          sentHasMore: response.hasMore,
          sentLoading: false,
          sentLoaded: true,
          clearSentError: true,
        ),
      ),
    );
  }

  Future<String?> _refreshSent() async {
    final requestId = ++_sentRequestId;
    final result = await _repository.fetchMyInterests(page: 1);
    if (isClosed || requestId != _sentRequestId) return null;

    final latest = state;
    if (latest is! LikesLoadedState) return null;

    return result.fold((failure) => failure.message, (response) {
      emit(
        latest.copyWith(
          sent: response.items,
          sentPage: response.currentPage,
          sentHasMore: response.hasMore,
          sentLoading: false,
          sentLoaded: true,
          clearSentError: true,
        ),
      );
      return null;
    });
  }

  void selectSegment(int index) {
    final current = state;
    if (isClosed || current is! LikesLoadedState) return;
    if (current.segment == index) return;

    emit(current.copyWith(segment: index));
    if (index == LikesLoadedState.sentSegment &&
        !current.sentLoaded &&
        !current.sentLoading) {
      loadSentFirstPage();
    }
  }

  Future<void> loadNextPage() async {
    if (isClosed) return;
    final current = state;
    if (current is! LikesLoadedState) return;

    if (current.segment == LikesLoadedState.receivedSegment) {
      await _loadMoreReceived(current);
    } else {
      await _loadMoreSent(current);
    }
  }

  Future<void> _loadMoreReceived(LikesLoadedState current) async {
    if (current.receivedLoadingMore || !current.receivedHasMore) return;

    final requestId = ++_receivedRequestId;
    emit(current.copyWith(receivedLoadingMore: true, clearReceivedError: true));

    final result = await _repository.fetchInterestRequests(
      page: current.receivedPage + 1,
    );
    if (isClosed || requestId != _receivedRequestId) return;

    final latest = state;
    if (latest is! LikesLoadedState) return;

    result.fold(
      (failure) => emit(
        latest.copyWith(
          receivedLoadingMore: false,
          receivedErrorMessage: failure.message,
        ),
      ),
      (response) {
        final seen = latest.received.map((e) => e.interestId).toSet();
        emit(
          latest.copyWith(
            received: [
              ...latest.received,
              ...response.items.where((e) => seen.add(e.interestId)),
            ],
            receivedPage: response.currentPage,
            receivedHasMore: response.hasMore,
            receivedLoadingMore: false,
            clearReceivedError: true,
          ),
        );
      },
    );
  }

  Future<void> _loadMoreSent(LikesLoadedState current) async {
    if (current.sentLoading ||
        current.sentLoadingMore ||
        !current.sentLoaded ||
        !current.sentHasMore) {
      return;
    }

    final requestId = ++_sentRequestId;
    emit(current.copyWith(sentLoadingMore: true, clearSentError: true));

    final result = await _repository.fetchMyInterests(
      page: current.sentPage + 1,
    );
    if (isClosed || requestId != _sentRequestId) return;

    final latest = state;
    if (latest is! LikesLoadedState) return;

    result.fold(
      (failure) => emit(
        latest.copyWith(
          sentLoadingMore: false,
          sentErrorMessage: failure.message,
        ),
      ),
      (response) {
        final seen = latest.sent.map((e) => e.userId).toSet();
        emit(
          latest.copyWith(
            sent: [
              ...latest.sent,
              ...response.items.where((e) => seen.add(e.userId)),
            ],
            sentPage: response.currentPage,
            sentHasMore: response.hasMore,
            sentLoadingMore: false,
            clearSentError: true,
          ),
        );
      },
    );
  }

  Future<String?> accept(int interestId) async {
    return _respond(interestId, accept: true);
  }

  Future<String?> reject(int interestId) async {
    return _respond(interestId, accept: false);
  }

  Future<String?> _respond(int interestId, {required bool accept}) async {
    if (isClosed || interestId <= 0) return null;
    final current = state;
    if (current is! LikesLoadedState || current.actingInterestId != null) {
      return null;
    }

    emit(current.copyWith(actingInterestId: interestId));
    final result =
        accept
            ? await _repository.acceptInterest(interestId)
            : await _repository.rejectInterest(interestId);
    if (isClosed) return null;

    final latest = state;
    return result.fold(
      (failure) {
        if (latest is LikesLoadedState) {
          emit(latest.copyWith(clearActingInterestId: true));
        }
        return failure.message;
      },
      (_) {
        if (latest is LikesLoadedState) {
          final updated =
              latest.received
                  .where((item) => item.interestId != interestId)
                  .toList();
          emit(
            latest.copyWith(received: updated, clearActingInterestId: true),
          );
        }
        return null;
      },
    );
  }
}
