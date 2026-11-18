import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_draft.dart';
import '../repositories/profile_draft_repository.dart';

class LoadProfileDraftUseCase {
  const LoadProfileDraftUseCase(this._repository);

  final ProfileDraftRepository _repository;

  Future<Either<Failure, ProfileDraft?>> call() => _repository.loadDraft();
}
