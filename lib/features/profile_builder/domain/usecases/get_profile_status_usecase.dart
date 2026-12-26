import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/profile_status_info.dart';
import '../repositories/profile_draft_repository.dart';

class GetProfileStatusUseCase {
  const GetProfileStatusUseCase(this._repository);

  final ProfileDraftRepository _repository;

  Future<Either<Failure, ProfileStatusInfo>> call() {
    return _repository.fetchStatus();
  }
}
