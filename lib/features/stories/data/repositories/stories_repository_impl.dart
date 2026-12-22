import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/paginated_response.dart';
import '../../domain/entities/success_story.dart';
import '../../domain/repositories/stories_repository.dart';
import '../datasources/stories_remote_data_source.dart';
import '../models/success_story_model.dart';

class StoriesRepositoryImpl implements StoriesRepository {
  StoriesRepositoryImpl({
    required StoriesRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final StoriesRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, PaginatedResponse<SuccessStory>>> fetchStories({
    required int page,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final response = await _remote.fetchStories(page: page);
      return Right(_toEntities(response));
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  PaginatedResponse<SuccessStory> _toEntities(
    PaginatedResponse<SuccessStoryModel> response,
  ) {
    return PaginatedResponse<SuccessStory>(
      items: response.items.map((model) => model.toEntity()).toList(),
      currentPage: response.currentPage,
      totalPages: response.totalPages,
      totalItems: response.totalItems,
      hasMore: response.hasMore,
    );
  }
}
