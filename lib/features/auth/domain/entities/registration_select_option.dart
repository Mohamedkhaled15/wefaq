import 'package:equatable/equatable.dart';

/// One `{value, label}` entry from `registration/options`.
///
/// Marital statuses, genders and on-behalf relations share this shape; the
/// numeric ids are kept as strings because different lists use different keys.
class RegistrationSelectOption extends Equatable {
  const RegistrationSelectOption({required this.value, required this.label});

  final String value;
  final String label;

  bool get isValid => value.trim().isNotEmpty;

  @override
  List<Object?> get props => [value, label];
}
