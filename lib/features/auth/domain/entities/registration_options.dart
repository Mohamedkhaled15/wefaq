import 'package:equatable/equatable.dart';

import 'registration_country.dart';
import 'registration_policy.dart';
import 'registration_select_option.dart';

/// Everything the registration screens need from
/// `GET /registration/options` plus the canonical `GET /countries` list.
class RegistrationOptions extends Equatable {
  const RegistrationOptions({
    required this.countries,
    required this.policy,
    this.genders = const <RegistrationSelectOption>[],
    this.maritalStatuses = const <RegistrationSelectOption>[],
    this.onBehalfOptions = const <RegistrationSelectOption>[],
  });

  final List<RegistrationCountry> countries;
  final RegistrationPolicy policy;
  final List<RegistrationSelectOption> genders;
  final List<RegistrationSelectOption> maritalStatuses;
  final List<RegistrationSelectOption> onBehalfOptions;

  bool get hasCountries => countries.isNotEmpty;

  /// Country used by the phone field when the list first loads.
  RegistrationCountry? countryByIso(String isoCode) {
    final normalized = isoCode.trim().toUpperCase();
    for (final country in countries) {
      if (country.isoCode.toUpperCase() == normalized) return country;
    }
    return null;
  }

  RegistrationOptions copyWith({
    List<RegistrationCountry>? countries,
    RegistrationPolicy? policy,
    List<RegistrationSelectOption>? genders,
    List<RegistrationSelectOption>? maritalStatuses,
    List<RegistrationSelectOption>? onBehalfOptions,
  }) {
    return RegistrationOptions(
      countries: countries ?? this.countries,
      policy: policy ?? this.policy,
      genders: genders ?? this.genders,
      maritalStatuses: maritalStatuses ?? this.maritalStatuses,
      onBehalfOptions: onBehalfOptions ?? this.onBehalfOptions,
    );
  }

  /// Offline/demo fixture with the same countries the design uses.
  factory RegistrationOptions.demo() {
    return const RegistrationOptions(
      countries: RegistrationCountry.demoList,
      policy: RegistrationPolicy.defaults,
      genders: [
        RegistrationSelectOption(value: 'male', label: 'ذكر'),
        RegistrationSelectOption(value: 'female', label: 'أنثى'),
      ],
      maritalStatuses: [
        RegistrationSelectOption(value: '1', label: 'منفصل / منفصلة'),
        RegistrationSelectOption(value: '2', label: 'أعزب / عزباء'),
        RegistrationSelectOption(value: '3', label: 'متزوج / متزوجة'),
        RegistrationSelectOption(value: '4', label: 'أرمل / أرملة'),
      ],
      onBehalfOptions: [
        RegistrationSelectOption(value: '2', label: 'نفسي'),
        RegistrationSelectOption(value: '6', label: 'ابني'),
        RegistrationSelectOption(value: '4', label: 'أختي'),
        RegistrationSelectOption(value: '5', label: 'أخي'),
        RegistrationSelectOption(value: '1', label: 'قريب'),
        RegistrationSelectOption(value: '8', label: 'صديق'),
      ],
    );
  }

  @override
  List<Object?> get props => [
    countries,
    policy,
    genders,
    maritalStatuses,
    onBehalfOptions,
  ];
}
