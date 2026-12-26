import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/registration_country.dart';
import '../../domain/entities/registration_options.dart';
import '../../domain/entities/registration_policy.dart';
import '../../domain/entities/registration_select_option.dart';
import 'registration_country_model.dart';

/// Parses the frozen `GET /registration/options` payload:
///
/// ```json
/// {"result": true, "data": {
///   "options": {"countries": [...], "genders": [...], ...},
///   "policies": {"consent": {...}, "verification": {...}}
/// }}
/// ```
class RegistrationOptionsModel extends RegistrationOptions {
  const RegistrationOptionsModel({
    required super.countries,
    required super.policy,
    super.genders,
    super.maritalStatuses,
    super.onBehalfOptions,
  });

  factory RegistrationOptionsModel.fromJson(Map<String, dynamic> json) {
    final root = json.getMap(['data']) ?? json;
    final options = root.getMap(['options']) ?? root;
    final policies = root.getMap(['policies', 'policy']) ?? const {};

    return RegistrationOptionsModel(
      countries: options
          .getListAs(
            ['countries', 'countries_list'],
            RegistrationCountryModel.fromJson,
          )
          .where((country) => country.name.isNotEmpty)
          .toList(),
      policy: _policyFromJson(policies),
      genders: _selectOptions(options, ['genders']),
      maritalStatuses: _selectOptions(options, [
        'marital_statuses',
        'maritalStatuses',
      ]),
      onBehalfOptions: _selectOptions(options, [
        'on_behalves',
        'onBehalf',
        'on_behalf',
      ]),
    );
  }

  static RegistrationPolicy _policyFromJson(Map<String, dynamic> json) {
    final consent = json.getMap(['consent']) ?? const {};
    final verification = json.getMap(['verification']) ?? const {};
    final minAgeMap = json.getMap(['min_age']);
    final minAge =
        minAgeMap?.getInt(
          ['member', 'female', 'male'],
          defaultValue: RegistrationPolicy.defaults.minAge,
        ) ??
        RegistrationPolicy.defaults.minAge;

    return RegistrationPolicy(
      termsVersion:
          consent.getString(
            ['terms_version', 'termsVersion'],
          ).ifEmpty(RegistrationPolicy.defaults.termsVersion),
      privacyVersion:
          consent.getString(
            ['privacy_version', 'privacyVersion'],
          ).ifEmpty(RegistrationPolicy.defaults.privacyVersion),
      covenantVersion:
          consent.getString(
            ['covenant_version', 'covenantVersion'],
          ).ifEmpty(RegistrationPolicy.defaults.covenantVersion),
      onBehalfDefault: json.getInt(
        ['on_behalf_default', 'onBehalfDefault'],
        defaultValue: RegistrationPolicy.defaults.onBehalfDefault,
      ),
      minAge: minAge,
      otpLength: verification.getInt(
        ['otp_length', 'otpLength'],
        defaultValue: RegistrationPolicy.defaults.otpLength,
      ),
      resendCooldownSeconds: verification.getInt(
        ['resend_cooldown_seconds', 'resendCooldownSeconds'],
        defaultValue: RegistrationPolicy.defaults.resendCooldownSeconds,
      ),
      supportedLocales: json
          .getList(['supported_locales'])
          .whereType<String>()
          .toList(),
    );
  }

  static List<RegistrationSelectOption> _selectOptions(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    return json
        .getList(keys)
        .whereType<Map>()
        .map((raw) {
          final map = Map<String, dynamic>.from(raw);
          return RegistrationSelectOption(
            value: map.getString(['value', 'id', 'code']),
            label: map.getString(['label', 'name', 'title']),
          );
        })
        .where((option) => option.isValid)
        .toList();
  }

  RegistrationOptions toEntity() => RegistrationOptions(
    countries: countries
        .map(
          (country) => RegistrationCountry(
            id: country.id,
            name: country.name,
            isoCode: country.isoCode,
            dialCode: country.dialCode,
          ),
        )
        .toList(),
    policy: policy,
    genders: genders,
    maritalStatuses: maritalStatuses,
    onBehalfOptions: onBehalfOptions,
  );

  factory RegistrationOptionsModel.demo() {
    final demo = RegistrationOptions.demo();
    return RegistrationOptionsModel(
      countries: demo.countries,
      policy: demo.policy,
      genders: demo.genders,
      maritalStatuses: demo.maritalStatuses,
      onBehalfOptions: demo.onBehalfOptions,
    );
  }
}

extension _IfEmpty on String {
  String ifEmpty(String fallback) => trim().isEmpty ? fallback : this;
}
