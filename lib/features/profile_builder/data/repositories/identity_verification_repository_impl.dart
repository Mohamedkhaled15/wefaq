import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/identity_verification.dart';
import '../../domain/entities/identity_verification_request.dart';
import '../../domain/repositories/identity_verification_repository.dart';
import '../datasources/profile_builder_remote_data_source.dart';

class IdentityVerificationRepositoryImpl
    implements IdentityVerificationRepository {
  IdentityVerificationRepositoryImpl({
    required ProfileBuilderRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final ProfileBuilderRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, IdentityVerificationInfo>> fetchStatus() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      return Right(await _remote.fetchIdentityStatus());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, void>> submit(
    IdentityVerificationRequest request,
  ) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      await _remote.submitIdentity(request);
      return const Right(null);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }
}
