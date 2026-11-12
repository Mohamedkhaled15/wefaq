import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/landing_slide.dart';
import '../../domain/repositories/landing_repository.dart';
import '../datasources/landing_remote_data_source.dart';

class LandingRepositoryImpl implements LandingRepository {
  LandingRepositoryImpl({
    required LandingRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final LandingRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, List<LandingSlide>>> fetchSlides() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final models = await _remote.fetchSlides();
      return Right(models.map((model) => model.toEntity()).toList());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }
}
