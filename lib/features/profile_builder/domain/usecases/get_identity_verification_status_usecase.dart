import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/identity_verification.dart';
import '../repositories/identity_verification_repository.dart';

class GetIdentityVerificationStatusUseCase {
  const GetIdentityVerificationStatusUseCase(this._repository);

  final IdentityVerificationRepository _repository;

  Future<Either<Failure, IdentityVerificationInfo>> call() {
    return _repository.fetchStatus();
  }
}
