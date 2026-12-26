import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/registration_options.dart';
import '../repositories/registration_repository.dart';

class GetRegistrationOptionsUseCase {
  const GetRegistrationOptionsUseCase(this._repository);

  final RegistrationRepository _repository;

  Future<Either<Failure, RegistrationOptions>> call() {
    return _repository.fetchOptions();
  }
}
