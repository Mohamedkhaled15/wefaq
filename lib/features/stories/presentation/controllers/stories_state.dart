import 'package:equatable/equatable.dart';

import '../../data/models/success_story_model.dart';
import '../../domain/entities/success_story.dart';

/// Distinct states for the success stories feed.
sealed class StoriesState extends Equatable {
  const StoriesState();

  @override
  List<Object?> get props => [];
}

class StoriesInitialState extends StoriesState {
  const StoriesInitialState();
}

/// First page (or pull-to-refresh) is in flight.
class StoriesLoadingState extends StoriesState {
  StoriesLoadingState({List<SuccessStory>? demoItems})
    : demoItems =
          demoItems ??
          SuccessStoryModel.demoList()
              .map((model) => model.toEntity())
              .toList();

  /// Demo data that feeds the shimmer layout without changing its shape.
  final List<SuccessStory> demoItems;

  @override
  List<Object?> get props => [demoItems];
}

class StoriesLoadedState extends StoriesState {
  const StoriesLoadedState({
    required this.items,
    this.page = 1,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.paginationErrorMessage,
  });

  final List<SuccessStory> items;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final String? paginationErrorMessage;

  StoriesLoadedState copyWith({
    List<SuccessStory>? items,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    String? paginationErrorMessage,
    bool clearPaginationError = false,
  }) {
    return StoriesLoadedState(
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      paginationErrorMessage:
          clearPaginationError
              ? null
              : (paginationErrorMessage ?? this.paginationErrorMessage),
    );
  }

  @override
  List<Object?> get props => [
    items,
    page,
    hasMore,
    isLoadingMore,
    paginationErrorMessage,
  ];
}

class StoriesErrorState extends StoriesState {
  const StoriesErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
