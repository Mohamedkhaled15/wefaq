import 'package:equatable/equatable.dart';

/// Distinct states for the "send reset code" step.
sealed class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();

  @override
  List<Object?> get props => [];
}

class ForgotPasswordInitialState extends ForgotPasswordState {
  const ForgotPasswordInitialState();
}

class ForgotPasswordSubmittingState extends ForgotPasswordState {
  const ForgotPasswordSubmittingState();
}

/// The backend accepted the identifier and sent a code.
class ForgotPasswordCodeSentState extends ForgotPasswordState {
  const ForgotPasswordCodeSentState(this.message);

  /// Backend confirmation, possibly empty.
  final String message;

  @override
  List<Object?> get props => [message];
}

class ForgotPasswordErrorState extends ForgotPasswordState {
  const ForgotPasswordErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
