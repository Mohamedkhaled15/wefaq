import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/success_story.dart';
import '../../domain/usecases/get_stories_usecase.dart';
import 'stories_state.dart';

class StoriesCubit extends Cubit<StoriesState> {
  StoriesCubit({required GetStoriesUseCase getStoriesUseCase})
    : _getStories = getStoriesUseCase,
      super(const StoriesInitialState());

  final GetStoriesUseCase _getStories;

  /// Invalidates responses that arrive after a newer request.
  int _requestId = 0;

  Future<void> loadFirstPage() async {
    if (isClosed) return;

    final requestId = ++_requestId;
    emit(StoriesLoadingState());

    final result = await _getStories(const StoriesParams(page: 1));
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(StoriesErrorState(failure.message)),
      (response) => emit(
        StoriesLoadedState(
          items: response.items,
          page: response.currentPage,
          hasMore: response.hasMore,
        ),
      ),
    );
  }

  Future<void> refresh() => loadFirstPage();

  Future<void> loadNextPage() async {
    final current = state;
    if (current is! StoriesLoadedState ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    final requestId = ++_requestId;
    emit(current.copyWith(isLoadingMore: true, clearPaginationError: true));

    final result = await _getStories(StoriesParams(page: current.page + 1));
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) {
        final latest = state;
        if (latest is StoriesLoadedState) {
          emit(
            latest.copyWith(
              isLoadingMore: false,
              paginationErrorMessage: failure.message,
            ),
          );
        }
      },
      (response) {
        final latest = state;
        if (latest is! StoriesLoadedState) return;
        emit(
          latest.copyWith(
            items: _merge(latest.items, response.items),
            page: response.currentPage,
            hasMore: response.hasMore,
            isLoadingMore: false,
            clearPaginationError: true,
          ),
        );
      },
    );
  }

  List<SuccessStory> _merge(
    List<SuccessStory> existing,
    List<SuccessStory> incoming,
  ) {
    final seen = existing.map((item) => item.id).toSet();
    return [...existing, ...incoming.where((item) => seen.add(item.id))];
  }
}
