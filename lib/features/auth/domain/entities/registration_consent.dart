import 'package:equatable/equatable.dart';

/// The consent block sent with `POST /signup`.
class RegistrationConsent extends Equatable {
  const RegistrationConsent({
    this.termsAccepted = false,
    this.privacyAccepted = false,
    this.covenantAccepted = false,
    this.termsVersion = '1.0',
    this.privacyVersion = '1.0',
    this.covenantVersion = '1.0',
  });

  final bool termsAccepted;
  final bool privacyAccepted;
  final bool covenantAccepted;
  final String termsVersion;
  final String privacyVersion;
  final String covenantVersion;

  /// The app always walks the member through all three acceptances.
  bool get isComplete =>
      termsAccepted && privacyAccepted && covenantAccepted;

  bool get hasTermsAndPrivacy => termsAccepted && privacyAccepted;

  Map<String, dynamic> toJson() => {
    'terms_accepted': termsAccepted,
    'privacy_accepted': privacyAccepted,
    'covenant_accepted': covenantAccepted,
    'terms_version': termsVersion,
    'privacy_version': privacyVersion,
    'covenant_version': covenantVersion,
  };

  RegistrationConsent copyWith({
    bool? termsAccepted,
    bool? privacyAccepted,
    bool? covenantAccepted,
    String? termsVersion,
    String? privacyVersion,
    String? covenantVersion,
  }) {
    return RegistrationConsent(
      termsAccepted: termsAccepted ?? this.termsAccepted,
      privacyAccepted: privacyAccepted ?? this.privacyAccepted,
      covenantAccepted: covenantAccepted ?? this.covenantAccepted,
      termsVersion: termsVersion ?? this.termsVersion,
      privacyVersion: privacyVersion ?? this.privacyVersion,
      covenantVersion: covenantVersion ?? this.covenantVersion,
    );
  }

  @override
  List<Object?> get props => [
    termsAccepted,
    privacyAccepted,
    covenantAccepted,
    termsVersion,
    privacyVersion,
    covenantVersion,
  ];
}
