import 'package:equatable/equatable.dart';

import 'registration_channel.dart';

/// The contact a new member starts registration with.
///
/// Phone numbers keep both the national part (sent with `country_code` when the
/// code is requested) and the full international number (sent back when the
/// code is confirmed), matching the legacy registration endpoints.
class RegistrationContact extends Equatable {
  const RegistrationContact({
    required this.channel,
    this.email = '',
    this.countryCode = '',
    this.phoneNational = '',
    this.phoneFull = '',
  });

  final RegistrationChannel channel;
  final String email;

  /// Dial code digits without the leading `+`.
  final String countryCode;
  final String phoneNational;

  /// Full international number, e.g. `+966551234821`.
  final String phoneFull;

  bool get isPhone => channel == RegistrationChannel.phone;

  String get identifier => isPhone ? phoneFull : email;

  String get displayIdentifier => isPhone ? phoneFull : email;

  /// Digits are hidden for the "we sent a code to" line.
  String get maskedIdentifier {
    if (!isPhone) {
      final at = email.indexOf('@');
      if (at <= 1) return email;
      final name = email.substring(0, at);
      final visible = name.length <= 2 ? name : name.substring(0, 2);
      return '$visible•••${email.substring(at)}';
    }

    final digits = phoneFull.replaceAll(RegExp(r'[^0-9]'), '');
    final last =
        digits.length >= 4 ? digits.substring(digits.length - 4) : digits;
    final prefix = countryCode.isNotEmpty ? '+$countryCode' : '';
    return '$prefix ••• $last';
  }

  @override
  List<Object?> get props => [
    channel,
    email,
    countryCode,
    phoneNational,
    phoneFull,
  ];
}
