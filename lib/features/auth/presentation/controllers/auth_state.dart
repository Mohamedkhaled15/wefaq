import 'package:equatable/equatable.dart';

import '../../domain/entities/auth_user.dart';

/// Distinct states for the whole authentication flow.
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitialState extends AuthState {
  const AuthInitialState();
}

/// Checking the stored token on app start.
class AuthCheckingState extends AuthState {
  const AuthCheckingState();
}

/// A sign-in / sign-out request is in flight.
class AuthSubmittingState extends AuthState {
  const AuthSubmittingState();
}

class AuthAuthenticatedState extends AuthState {
  const AuthAuthenticatedState(this.user);

  final AuthUser user;

  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticatedState extends AuthState {
  const AuthUnauthenticatedState();
}

class AuthErrorState extends AuthState {
  const AuthErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
