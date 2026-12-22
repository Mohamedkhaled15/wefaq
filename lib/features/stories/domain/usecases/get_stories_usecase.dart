import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/success_story.dart';
import '../repositories/stories_repository.dart';

class StoriesParams extends Equatable {
  const StoriesParams({this.page = 1});

  final int page;

  @override
  List<Object?> get props => [page];
}

class GetStoriesUseCase
    implements UseCase<PaginatedResponse<SuccessStory>, StoriesParams> {
  const GetStoriesUseCase(this._repository);

  final StoriesRepository _repository;

  @override
  Future<Either<Failure, PaginatedResponse<SuccessStory>>> call(
    StoriesParams params,
  ) {
    return _repository.fetchStories(page: params.page);
  }
}
