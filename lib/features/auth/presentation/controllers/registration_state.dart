import 'package:equatable/equatable.dart';

/// Distinct states for the new-member registration flow (code + confirmation).
sealed class RegistrationState extends Equatable {
  const RegistrationState();

  @override
  List<Object?> get props => [];
}

class RegistrationInitialState extends RegistrationState {
  const RegistrationInitialState();
}

class RegistrationSubmittingState extends RegistrationState {
  const RegistrationSubmittingState();
}

class RegistrationCodeSentState extends RegistrationState {
  const RegistrationCodeSentState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class RegistrationVerifiedState extends RegistrationState {
  const RegistrationVerifiedState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class RegistrationErrorState extends RegistrationState {
  const RegistrationErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
