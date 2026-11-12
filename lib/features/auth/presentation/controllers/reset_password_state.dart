import 'package:equatable/equatable.dart';

/// Distinct states for the "code + new password" step.
sealed class ResetPasswordState extends Equatable {
  const ResetPasswordState();

  @override
  List<Object?> get props => [];
}

class ResetPasswordInitialState extends ResetPasswordState {
  const ResetPasswordInitialState();
}

/// The new password is being submitted.
class ResetPasswordSubmittingState extends ResetPasswordState {
  const ResetPasswordSubmittingState();
}

/// A fresh verification code is being requested.
class ResetPasswordCodeSendingState extends ResetPasswordState {
  const ResetPasswordCodeSendingState();
}

/// A fresh verification code was sent.
class ResetPasswordCodeSentState extends ResetPasswordState {
  const ResetPasswordCodeSentState(this.message);

  /// Backend confirmation, possibly empty.
  final String message;

  @override
  List<Object?> get props => [message];
}

class ResetPasswordSuccessState extends ResetPasswordState {
  const ResetPasswordSuccessState(this.message);

  /// Backend confirmation, possibly empty.
  final String message;

  @override
  List<Object?> get props => [message];
}

class ResetPasswordErrorState extends ResetPasswordState {
  const ResetPasswordErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
