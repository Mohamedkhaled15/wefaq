import 'package:equatable/equatable.dart';

import '../../domain/entities/auth_session.dart';

/// Distinct states for the new-member registration flow: contact verification,
/// consent and the account creation request.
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

/// The contact already belongs to an account (`is_registered` / HTTP 409).
class RegistrationDuplicateAccountState extends RegistrationState {
  const RegistrationDuplicateAccountState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// `POST /signup` succeeded; a session is present when the backend signs the
/// new member in immediately.
class RegistrationCompletedState extends RegistrationState {
  const RegistrationCompletedState({required this.message, this.session});

  final String message;
  final AuthSession? session;

  bool get canAdoptSession => session != null;

  @override
  List<Object?> get props => [message, session];
}

class RegistrationErrorState extends RegistrationState {
  const RegistrationErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
