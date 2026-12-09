import 'package:equatable/equatable.dart';

/// Registration rules returned under `data.policies` by
/// `GET /registration/options`.
class RegistrationPolicy extends Equatable {
  const RegistrationPolicy({
    this.termsVersion = '1.0',
    this.privacyVersion = '1.0',
    this.covenantVersion = '1.0',
    this.onBehalfDefault = 1,
    this.minAge = 18,
    this.otpLength = 6,
    this.resendCooldownSeconds = 60,
    this.supportedLocales = const ['en'],
  });

  final String termsVersion;
  final String privacyVersion;
  final String covenantVersion;

  /// Default relation id sent as `on_behalf`.
  final int onBehalfDefault;

  final int minAge;
  final int otpLength;
  final int resendCooldownSeconds;
  final List<String> supportedLocales;

  static const RegistrationPolicy defaults = RegistrationPolicy();

  RegistrationPolicy copyWith({
    String? termsVersion,
    String? privacyVersion,
    String? covenantVersion,
    int? onBehalfDefault,
    int? minAge,
    int? otpLength,
    int? resendCooldownSeconds,
    List<String>? supportedLocales,
  }) {
    return RegistrationPolicy(
      termsVersion: termsVersion ?? this.termsVersion,
      privacyVersion: privacyVersion ?? this.privacyVersion,
      covenantVersion: covenantVersion ?? this.covenantVersion,
      onBehalfDefault: onBehalfDefault ?? this.onBehalfDefault,
      minAge: minAge ?? this.minAge,
      otpLength: otpLength ?? this.otpLength,
      resendCooldownSeconds: resendCooldownSeconds ?? this.resendCooldownSeconds,
      supportedLocales: supportedLocales ?? this.supportedLocales,
    );
  }

  @override
  List<Object?> get props => [
    termsVersion,
    privacyVersion,
    covenantVersion,
    onBehalfDefault,
    minAge,
    otpLength,
    resendCooldownSeconds,
    supportedLocales,
  ];
}
