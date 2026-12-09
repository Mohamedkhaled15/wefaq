import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_session.dart';
import '../entities/auth_user.dart';
import '../entities/password_reset_channel.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, AuthSession>> signIn({
    required String emailOrPhone,
    required String password,
  });

  Future<Either<Failure, AuthUser>> currentUser();

  Future<Either<Failure, void>> signOut();

  /// Sends the reset code; resolves with the backend confirmation message.
  Future<Either<Failure, String>> requestPasswordReset({
    required PasswordResetChannel channel,
    required String emailOrPhone,
  });

  /// Consumes the reset code and sets the new password.
  Future<Either<Failure, String>> resetPassword({
    required PasswordResetChannel channel,
    required String emailOrPhone,
    required String code,
    required String password,
    required String passwordConfirmation,
  });
}
