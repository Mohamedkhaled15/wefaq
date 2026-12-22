import 'package:equatable/equatable.dart';

import 'member_gender.dart';
import 'registration_contact.dart';
import 'registration_verification.dart';

/// Everything collected on the first registration screen.
///
/// The contact is what the verification endpoints need; the gender is carried
/// unchanged until the account-creation call so `/signup` can persist it.
class RegistrationStart extends Equatable {
  const RegistrationStart({
    required this.contact,
    required this.gender,
    this.verification,
  });

  final RegistrationContact contact;
  final MemberGender gender;
  final RegistrationVerification? verification;

  RegistrationStart copyWith({
    RegistrationContact? contact,
    MemberGender? gender,
    RegistrationVerification? verification,
  }) {
    return RegistrationStart(
      contact: contact ?? this.contact,
      gender: gender ?? this.gender,
      verification: verification ?? this.verification,
    );
  }

  @override
  List<Object?> get props => [contact, gender, verification];
}
