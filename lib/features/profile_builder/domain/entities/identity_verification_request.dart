import 'package:equatable/equatable.dart';

/// Payload of `POST /identity-verification/submit`.
///
/// The document type and number travel as text fields; the two images are
/// attached by the data source as multipart files.
class IdentityVerificationRequest extends Equatable {
  const IdentityVerificationRequest({
    required this.identityType,
    required this.identityNumber,
    required this.identityFrontPath,
    required this.identitySelfiePath,
  });

  /// Local wizard code (`nationalId`, `iqama`, `passport`).
  final String identityType;
  final String identityNumber;
  final String identityFrontPath;
  final String identitySelfiePath;

  /// Wire value expected by the contract.
  String get apiIdentityType => switch (identityType) {
    'nationalId' => 'national_id',
    'iqama' => 'iqama',
    'passport' => 'passport',
    _ => identityType,
  };

  bool get hasFrontImage => identityFrontPath.trim().isNotEmpty;

  bool get hasSelfieImage => identitySelfiePath.trim().isNotEmpty;

  Map<String, dynamic> toJson() {
    return {
      'identity_type': apiIdentityType,
      'identity_number': identityNumber.trim(),
    };
  }

  @override
  List<Object?> get props => [
    identityType,
    identityNumber,
    identityFrontPath,
    identitySelfiePath,
  ];
}
