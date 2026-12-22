import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_contact.dart';
import '../entities/registration_verification.dart';
import '../repositories/auth_repository.dart';

class ConfirmRegistrationCodeUseCase {
  const ConfirmRegistrationCodeUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, RegistrationVerification>> call({
    required RegistrationContact contact,
    required String code,
  }) {
    return _repository.confirmRegistrationCode(contact: contact, code: code);
  }
}
