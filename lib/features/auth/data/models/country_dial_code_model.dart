import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/country_dial_code.dart';

class CountryDialCodeModel extends CountryDialCode {
  const CountryDialCodeModel({
    required super.id,
    required super.name,
    required super.isoCode,
    required super.dialCode,
  });

  factory CountryDialCodeModel.fromJson(Map<String, dynamic> json) {
    final phoneCode = json.getString(['phone_code', 'phoneCode']);
    final dialDigits = json.getString(['dial_code', 'dialCode']);

    var dialCode = phoneCode;
    if (dialCode.isEmpty && dialDigits.isNotEmpty) {
      dialCode = dialDigits;
    }
    if (dialCode.isNotEmpty && !dialCode.startsWith('+')) {
      dialCode = '+$dialCode';
    }

    return CountryDialCodeModel(
      id: json.getInt(['id']),
      name: json.getString(['name']),
      isoCode: json.getString(['code', 'iso_code', 'isoCode', 'iso2']),
      dialCode: dialCode,
    );
  }

  CountryDialCode toEntity() =>
      CountryDialCode(id: id, name: name, isoCode: isoCode, dialCode: dialCode);
}
