import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_draft.dart';
import '../repositories/profile_draft_repository.dart';

class SaveProfileDraftUseCase {
  const SaveProfileDraftUseCase(this._repository);

  final ProfileDraftRepository _repository;

  Future<Either<Failure, void>> call(ProfileDraft draft) {
    return _repository.saveDraft(draft);
  }
}
