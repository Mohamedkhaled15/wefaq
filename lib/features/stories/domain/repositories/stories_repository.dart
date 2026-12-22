import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../entities/success_story.dart';

abstract interface class StoriesRepository {
  Future<Either<Failure, PaginatedResponse<SuccessStory>>> fetchStories({
    required int page,
  });
}
