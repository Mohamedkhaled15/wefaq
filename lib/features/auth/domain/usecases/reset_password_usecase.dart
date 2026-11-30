import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/password_reset_channel.dart';
import '../repositories/auth_repository.dart';

class ResetPasswordParams extends Equatable {
  const ResetPasswordParams({
    required this.channel,
    required this.emailOrPhone,
    required this.code,
    required this.password,
    required this.passwordConfirmation,
  });

  final PasswordResetChannel channel;
  final String emailOrPhone;
  final String code;
  final String password;
  final String passwordConfirmation;

  @override
  List<Object?> get props => [
    channel,
    emailOrPhone,
    code,
    password,
    passwordConfirmation,
  ];
}

/// Completes the reset flow with the emailed / texted verification code.
///
/// Returns the backend confirmation message (empty when none was sent).
class ResetPasswordUseCase implements UseCase<String, ResetPasswordParams> {
  const ResetPasswordUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, String>> call(ResetPasswordParams params) {
    return _repository.resetPassword(
      channel: params.channel,
      emailOrPhone: params.emailOrPhone.trim(),
      code: params.code.trim(),
      password: params.password,
      passwordConfirmation: params.passwordConfirmation,
    );
  }
}
