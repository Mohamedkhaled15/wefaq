import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_contact.dart';
import '../entities/registration_options.dart';
import '../entities/registration_signup_request.dart';
import '../entities/registration_signup_result.dart';
import '../entities/registration_verification.dart';

/// Frozen Phase 1 registration contract.
abstract interface class RegistrationRepository {
  /// Options, policies and the canonical country list.
  Future<Either<Failure, RegistrationOptions>> fetchOptions();

  /// Sends the new-member verification code to the phone or email.
  Future<Either<Failure, String>> sendCode(RegistrationContact contact);

  /// Confirms the code and captures the single-use `verification_token`.
  Future<Either<Failure, RegistrationVerification>> confirmCode({
    required RegistrationContact contact,
    required String code,
  });

  /// Creates the account and stores the returned access token when present.
  Future<Either<Failure, RegistrationSignupResult>> signUp(
    RegistrationSignupRequest request,
  );
}
