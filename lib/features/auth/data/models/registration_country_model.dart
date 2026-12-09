import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/registration_country.dart';

class RegistrationCountryModel extends RegistrationCountry {
  const RegistrationCountryModel({
    required super.id,
    required super.name,
    super.isoCode,
    super.dialCode,
  });

  factory RegistrationCountryModel.fromJson(Map<String, dynamic> json) {
    final rawDial = json.getString([
      'dial_code',
      'phone_code',
      'dialing_code',
    ]);
    final fallbackCode = json.getString(['code']);
    final dial = rawDial.isNotEmpty
        ? rawDial
        : (RegExp(r'^[0-9]+$').hasMatch(fallbackCode) ? fallbackCode : '');

    return RegistrationCountryModel(
      id: json.getInt(['id']),
      name: json.getString(['name', 'country', 'title']),
      isoCode: json.getString(['code', 'iso_code', 'iso2', 'short_name']),
      dialCode: dial.replaceAll(RegExp(r'[^0-9]'), ''),
    );
  }

  RegistrationCountry toEntity() => RegistrationCountry(
    id: id,
    name: name,
    isoCode: isoCode,
    dialCode: dialCode,
  );

  factory RegistrationCountryModel.demo() => const RegistrationCountryModel(
    id: 191,
    name: 'Saudi Arabia',
    isoCode: 'SA',
    dialCode: '966',
  );

  static List<RegistrationCountryModel> demoList() => RegistrationCountry
      .demoList
      .map(
        (country) => RegistrationCountryModel(
          id: country.id,
          name: country.name,
          isoCode: country.isoCode,
          dialCode: country.dialCode,
        ),
      )
      .toList();
}
