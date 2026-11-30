import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_contact.dart';
import '../repositories/auth_repository.dart';

class SendRegistrationCodeUseCase {
  const SendRegistrationCodeUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, String>> call(RegistrationContact contact) {
    return _repository.sendRegistrationCode(contact);
  }
}
