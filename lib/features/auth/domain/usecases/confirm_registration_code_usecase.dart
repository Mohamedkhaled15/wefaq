import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_contact.dart';
import '../entities/registration_verification.dart';
import '../repositories/registration_repository.dart';

class ConfirmRegistrationCodeUseCase {
  const ConfirmRegistrationCodeUseCase(this._repository);

  final RegistrationRepository _repository;

  Future<Either<Failure, RegistrationVerification>> call({
    required RegistrationContact contact,
    required String code,
  }) {
    return _repository.confirmCode(contact: contact, code: code);
  }
}
