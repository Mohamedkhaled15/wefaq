import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_review_status.dart';
import '../repositories/profile_draft_repository.dart';

class GetProfileReviewStatusUseCase {
  const GetProfileReviewStatusUseCase(this._repository);

  final ProfileDraftRepository _repository;

  Future<Either<Failure, ProfileReviewStatus>> call() {
    return _repository.fetchReviewStatus();
  }
}
