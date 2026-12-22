import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/member_card.dart';
import '../repositories/discover_repository.dart';

class GetDiscoverFeedUseCase implements NoParamsUseCase<DiscoverFeed> {
  const GetDiscoverFeedUseCase(this._repository);

  final DiscoverRepository _repository;

  @override
  Future<Either<Failure, DiscoverFeed>> call() => _repository.fetchFeed();
}
