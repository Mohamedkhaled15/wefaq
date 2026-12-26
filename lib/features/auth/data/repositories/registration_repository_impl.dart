import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_options.dart';
import '../../domain/entities/registration_signup_request.dart';
import '../../domain/entities/registration_signup_result.dart';
import '../../domain/entities/registration_verification.dart';
import '../../domain/repositories/registration_repository.dart';
import '../datasources/registration_remote_data_source.dart';
import '../debug/dev_registration_bypass.dart';

class RegistrationRepositoryImpl implements RegistrationRepository {
  RegistrationRepositoryImpl({
    required RegistrationRemoteDataSource remoteDataSource,
    required TokenStorage tokenStorage,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _tokenStorage = tokenStorage,
       _networkInfo = networkInfo;

  final RegistrationRemoteDataSource _remote;
  final TokenStorage _tokenStorage;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, RegistrationOptions>> fetchOptions() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      return Right(await _remote.fetchOptions());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, String>> sendCode(RegistrationContact contact) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      return Right(await _remote.sendCode(contact));
    } catch (error) {
      final failure = ErrorHandler.handle(error);
      if (DevRegistrationBypass.shouldContinueAfterSendFailure(failure)) {
        debugPrint(
          '[DEV] OTP send failed (${failure.runtimeType}); continuing so '
          '${DevRegistrationBypass.primaryCode} can be used.',
        );
        return Right(DevRegistrationBypass.sendMessage);
      }
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, RegistrationVerification>> confirmCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    // Debug builds accept the bypass code without asking the backend. Real
    // codes still take the normal path.
    if (DevRegistrationBypass.matchesCode(code)) {
      debugPrint(
        '[DEV] OTP bypass accepted; no confirmation request was sent.',
      );
      return Right(DevRegistrationBypass.verification());
    }

    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      return Right(await _remote.confirmCode(contact: contact, code: code));
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, RegistrationSignupResult>> signUp(
    RegistrationSignupRequest request,
  ) async {
    // The bypass token never reaches the backend: the contract requires a real
    // single-use token, so signing up locally keeps the flow testable without
    // creating an account. The mock token is deliberately not persisted.
    if (DevRegistrationBypass.matchesToken(request.verificationToken)) {
      debugPrint(
        '[DEV] Signup mocked locally; the backend account was not created.',
      );
      return Right(DevRegistrationBypass.signUpResult(request));
    }

    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final result = await _remote.signUp(request);

      // The contract may sign the new member in immediately. Persisting the
      // token here keeps the auth layer free of registration specifics.
      final session = result.session;
      if (session != null && session.accessToken.trim().isNotEmpty) {
        await _tokenStorage.saveAccessToken(session.accessToken);
      }
      return Right(result);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }
}
