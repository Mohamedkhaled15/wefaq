import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_draft.dart';
import '../repositories/profile_draft_repository.dart';

class SubmitProfileUseCase {
  const SubmitProfileUseCase(this._repository);

  final ProfileDraftRepository _repository;

  Future<Either<Failure, ProfileDraft>> call(
    ProfileDraft draft, {
    String? authorizationHeader,
  }) {
    return _repository.submitForReview(
      draft,
      authorizationHeader: authorizationHeader,
    );
  }
}
