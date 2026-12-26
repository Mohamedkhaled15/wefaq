import 'package:equatable/equatable.dart';

/// One country dial code choice from `GET countries`.
class CountryDialCode extends Equatable {
  const CountryDialCode({
    required this.id,
    required this.name,
    required this.isoCode,
    required this.dialCode,
  });

  final int id;
  final String name;

  /// ISO-3166 alpha-2 country code, e.g. `SA`.
  final String isoCode;

  /// International dial code including the leading `+`, e.g. `+966`.
  final String dialCode;

  /// Menu label combining the country name and its dial code.
  String get menuLabel {
    final label = [
      if (name.trim().isNotEmpty) name.trim(),
      if (dialCode.trim().isNotEmpty) dialCode.trim(),
    ].join('  ');
    return label.isNotEmpty ? label : isoCode;
  }

  @override
  List<Object?> get props => [id, name, isoCode, dialCode];
}
