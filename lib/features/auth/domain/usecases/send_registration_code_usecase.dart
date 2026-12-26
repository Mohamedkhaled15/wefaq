import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_contact.dart';
import '../repositories/registration_repository.dart';

class SendRegistrationCodeUseCase {
  const SendRegistrationCodeUseCase(this._repository);

  final RegistrationRepository _repository;

  Future<Either<Failure, String>> call(RegistrationContact contact) {
    return _repository.sendCode(contact);
  }
}
