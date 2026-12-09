import 'package:equatable/equatable.dart';

/// A country from the canonical `GET /countries` list.
class RegistrationCountry extends Equatable {
  const RegistrationCountry({
    required this.id,
    required this.name,
    this.isoCode = '',
    this.dialCode = '',
  });

  final int id;
  final String name;

  /// ISO 3166-1 alpha-2 code, e.g. `SA`.
  final String isoCode;

  /// Dialing code digits without the leading `+`, e.g. `966`.
  final String dialCode;

  bool get hasDialCode => dialCode.trim().isNotEmpty;

  /// Value sent as `country_code` on signup.
  String get countryCode => dialCode.replaceAll(RegExp(r'[^0-9]'), '');

  /// Value rendered in the phone picker.
  String get phoneCode => hasDialCode ? '+$countryCode' : '';

  String get label {
    final code = isoCode.trim();
    return code.isEmpty ? name : '$name ($code)';
  }

  static const List<RegistrationCountry> demoList = [
    RegistrationCountry(id: 191, name: 'Saudi Arabia', isoCode: 'SA', dialCode: '966'),
    RegistrationCountry(id: 229, name: 'United Arab Emirates', isoCode: 'AE', dialCode: '971'),
    RegistrationCountry(id: 117, name: 'Kuwait', isoCode: 'KW', dialCode: '965'),
    RegistrationCountry(id: 178, name: 'Qatar', isoCode: 'QA', dialCode: '974'),
    RegistrationCountry(id: 17, name: 'Bahrain', isoCode: 'BH', dialCode: '973'),
    RegistrationCountry(id: 165, name: 'Oman', isoCode: 'OM', dialCode: '968'),
    RegistrationCountry(id: 111, name: 'Jordan', isoCode: 'JO', dialCode: '962'),
    RegistrationCountry(id: 64, name: 'Egypt', isoCode: 'EG', dialCode: '20'),
    RegistrationCountry(id: 231, name: 'United States', isoCode: 'US', dialCode: '1'),
    RegistrationCountry(id: 230, name: 'United Kingdom', isoCode: 'GB', dialCode: '44'),
  ];

  @override
  List<Object?> get props => [id, name, isoCode, dialCode];
}
