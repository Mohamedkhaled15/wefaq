import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/identity_verification_request.dart';
import '../repositories/identity_verification_repository.dart';

class SubmitIdentityVerificationUseCase {
  const SubmitIdentityVerificationUseCase(this._repository);

  final IdentityVerificationRepository _repository;

  Future<Either<Failure, void>> call(IdentityVerificationRequest request) {
    return _repository.submit(request);
  }
}
