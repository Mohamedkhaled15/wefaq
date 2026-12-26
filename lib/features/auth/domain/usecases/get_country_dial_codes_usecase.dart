import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/country_dial_code.dart';
import '../repositories/auth_repository.dart';

class GetCountryDialCodesUseCase {
  const GetCountryDialCodesUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, List<CountryDialCode>>> call() {
    return _repository.fetchCountryDialCodes();
  }
}
