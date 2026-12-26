import 'package:equatable/equatable.dart';

/// Result of `POST /registration/verification-code-confirmation`.
///
/// The `verification_token` is single-use and must be forwarded to
/// `POST /signup`.
class RegistrationVerification extends Equatable {
  const RegistrationVerification({
    required this.message,
    required this.token,
    this.isRegistered = false,
  });

  final String message;
  final String token;

  /// `is_registered: true` means the contact already has an account.
  final bool isRegistered;

  bool get hasToken => token.trim().isNotEmpty;

  @override
  List<Object?> get props => [message, token, isRegistered];
}
