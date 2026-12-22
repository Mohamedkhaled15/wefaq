import 'package:equatable/equatable.dart';

import '../../domain/entities/registration_verification.dart';

/// Distinct states for the new-member registration flow (code + confirmation).
sealed class RegistrationState extends Equatable {
  const RegistrationState();

  @override
  List<Object?> get props => [];
}

enum RegistrationCodeSendResult { sent, rateLimited, failed }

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

class RegistrationRateLimitedState extends RegistrationState {
  const RegistrationRateLimitedState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class RegistrationVerifiedState extends RegistrationState {
  const RegistrationVerifiedState(this.verification);

  final RegistrationVerification verification;

  @override
  List<Object?> get props => [verification];
}

class RegistrationErrorState extends RegistrationState {
  const RegistrationErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
