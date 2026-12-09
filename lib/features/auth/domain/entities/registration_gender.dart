/// Gender values accepted by `POST /signup`.
enum RegistrationGender {
  male,
  female;

  /// Wire value required by the frozen contract.
  String get apiValue => name;

  static RegistrationGender? fromApi(String? value) {
    return switch (value?.trim().toLowerCase()) {
      'male' || '1' || 'm' => RegistrationGender.male,
      'female' || '2' || 'f' => RegistrationGender.female,
      _ => null,
    };
  }
}
