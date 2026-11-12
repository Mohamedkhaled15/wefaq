import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/password_reset_channel.dart';
import '../repositories/auth_repository.dart';

class RequestPasswordResetParams extends Equatable {
  const RequestPasswordResetParams({
    required this.channel,
    required this.emailOrPhone,
  });

  final PasswordResetChannel channel;
  final String emailOrPhone;

  @override
  List<Object?> get props => [channel, emailOrPhone];
}

/// Sends the verification code used to reset a forgotten password.
///
/// Returns the backend confirmation message (empty when none was sent).
class RequestPasswordResetUseCase
    implements UseCase<String, RequestPasswordResetParams> {
  const RequestPasswordResetUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<Either<Failure, String>> call(RequestPasswordResetParams params) {
    return _repository.requestPasswordReset(
      channel: params.channel,
      emailOrPhone: params.emailOrPhone.trim(),
    );
  }
}
