import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/country_dial_code.dart';
import '../../domain/entities/password_reset_channel.dart';
import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_verification.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/auth_session_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required TokenStorage tokenStorage,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _tokenStorage = tokenStorage,
       _networkInfo = networkInfo;

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, AuthSession>> signIn({
    required String emailOrPhone,
    required String password,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await _remote.signIn(
        emailOrPhone: emailOrPhone,
        password: password,
      );
      await _tokenStorage.saveAccessToken(model.accessToken);
      return Right(_toEntity(model));
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, AuthUser>> currentUser() async {
    try {
      final model = await _remote.currentUser();
      return Right(model.toEntity());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await _remote.signOut();
    } catch (_) {
      // Local session must be cleared even when the server call fails.
    } finally {
      await _tokenStorage.clear();
    }
    return const Right(null);
  }

  @override
  Future<Either<Failure, String>> requestPasswordReset({
    required PasswordResetChannel channel,
    required String emailOrPhone,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final message = await _remote.requestPasswordReset(
        channel: channel,
        emailOrPhone: emailOrPhone,
      );
      return Right(message);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, String>> resetPassword({
    required PasswordResetChannel channel,
    required String emailOrPhone,
    required String code,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final message = await _remote.resetPassword(
        channel: channel,
        emailOrPhone: emailOrPhone,
        code: code,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      return Right(message);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, String>> sendRegistrationCode(
    RegistrationContact contact,
  ) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final message = await _remote.sendRegistrationCode(contact);
      return Right(message);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, RegistrationVerification>> confirmRegistrationCode({
    required RegistrationContact contact,
    required String code,
  }) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final verification = await _remote.confirmRegistrationCode(
        contact: contact,
        code: code,
      );
      return Right(verification);
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, List<CountryDialCode>>> fetchCountryDialCodes() async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final models = await _remote.fetchCountryDialCodes();
      return Right(models.map((model) => model.toEntity()).toList());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  AuthSession _toEntity(AuthSessionModel model) {
    return AuthSession(
      accessToken: model.accessToken,
      tokenType: model.tokenType,
      user: model.user,
    );
  }
}
