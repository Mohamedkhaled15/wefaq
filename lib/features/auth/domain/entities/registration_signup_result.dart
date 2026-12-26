import 'package:equatable/equatable.dart';

import 'auth_session.dart';

/// Outcome of `POST /signup`.
class RegistrationSignupResult extends Equatable {
  const RegistrationSignupResult({required this.message, this.session});

  final String message;

  /// Present when the backend returns an access token with the new account.
  final AuthSession? session;

  bool get hasSession => session != null;

  @override
  List<Object?> get props => [message, session];
}
