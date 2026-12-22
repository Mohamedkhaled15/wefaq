/// Gender stored on the member account.
///
/// The legacy backend uses `1` for male and `2` for female; new endpoints
/// should use the stable string values.
enum MemberGender {
  male(apiValue: 'male', legacyValue: 1),
  female(apiValue: 'female', legacyValue: 2);

  const MemberGender({required this.apiValue, required this.legacyValue});

  /// Stable value for new API contracts (`male` / `female`).
  final String apiValue;

  /// Legacy `/signup` integer value (`1` male, `2` female).
  final int legacyValue;

  static MemberGender? fromApiValue(String? value) {
    return switch (value?.toLowerCase()) {
      'male' || '1' => MemberGender.male,
      'female' || '2' => MemberGender.female,
      _ => null,
    };
  }
}
