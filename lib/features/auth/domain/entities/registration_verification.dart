import 'package:equatable/equatable.dart';

class RegistrationVerification extends Equatable {
  const RegistrationVerification({
    required this.verificationToken,
    this.tokenType = 'Bearer',
    this.expiresIn,
    this.expiresAt,
    this.verifiedContact,
    this.isRegistered = false,
    this.message = '',
  });

  final String verificationToken;
  final String tokenType;
  final int? expiresIn;
  final DateTime? expiresAt;
  final VerifiedRegistrationContact? verifiedContact;
  final bool isRegistered;
  final String message;

  String get authorizationHeader => '$tokenType $verificationToken';

  @override
  List<Object?> get props => [
    verificationToken,
    tokenType,
    expiresIn,
    expiresAt,
    verifiedContact,
    isRegistered,
    message,
  ];
}

class VerifiedRegistrationContact extends Equatable {
  const VerifiedRegistrationContact({required this.type, required this.value});

  final String type;
  final String value;

  @override
  List<Object?> get props => [type, value];
}
