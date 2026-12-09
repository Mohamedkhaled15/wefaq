import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_signup_request.dart';
import '../entities/registration_signup_result.dart';
import '../repositories/registration_repository.dart';

class SignUpUseCase {
  const SignUpUseCase(this._repository);

  final RegistrationRepository _repository;

  Future<Either<Failure, RegistrationSignupResult>> call(
    RegistrationSignupRequest request,
  ) {
    return _repository.signUp(request);
  }
}
