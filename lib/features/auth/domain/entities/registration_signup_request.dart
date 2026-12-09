import 'package:equatable/equatable.dart';

import 'registration_consent.dart';
import 'registration_gender.dart';

/// Complete payload of `POST /signup`.
class RegistrationSignupRequest extends Equatable {
  const RegistrationSignupRequest({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dateOfBirth,
    required this.password,
    required this.passwordConfirmation,
    required this.verificationToken,
    required this.consent,
    required this.locale,
    this.email = '',
    this.phone = '',
    this.countryCode = '',
    this.onBehalf = 1,
  });

  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  /// Dialing code digits without `+`.
  final String countryCode;

  final RegistrationGender gender;
  final int onBehalf;
  final DateTime dateOfBirth;
  final String password;
  final String passwordConfirmation;
  final String verificationToken;
  final RegistrationConsent consent;
  final String locale;

  String get fullName => '$firstName $lastName'.trim();

  bool get isPhone => phone.trim().isNotEmpty;

  String get dateOfBirthIso {
    final month = dateOfBirth.month.toString().padLeft(2, '0');
    final day = dateOfBirth.day.toString().padLeft(2, '0');
    return '${dateOfBirth.year}-$month-$day';
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName.trim(),
      'last_name': lastName.trim(),
      if (isPhone) ...{
        'phone': phone.trim(),
        'country_code': countryCode.replaceAll(RegExp(r'[^0-9]'), ''),
      } else
        'email': email.trim(),
      'gender': gender.apiValue,
      'on_behalf': onBehalf,
      'date_of_birth': dateOfBirthIso,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'verification_token': verificationToken,
      'consent': consent.toJson(),
      'locale': locale,
    };
  }

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    email,
    phone,
    countryCode,
    gender,
    onBehalf,
    dateOfBirth,
    password,
    passwordConfirmation,
    verificationToken,
    consent,
    locale,
  ];
}
