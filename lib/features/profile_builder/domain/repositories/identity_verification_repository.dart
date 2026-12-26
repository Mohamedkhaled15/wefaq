import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/identity_verification.dart';
import '../entities/identity_verification_request.dart';

abstract interface class IdentityVerificationRepository {
  Future<Either<Failure, IdentityVerificationInfo>> fetchStatus();

  Future<Either<Failure, void>> submit(IdentityVerificationRequest request);
}
