import 'package:flutter/widgets.dart';

/// Global language holder used by layers that have no [BuildContext]
/// (error handling, interceptors, repositories).
///
/// The UI layer keeps it in sync through `LocaleCubit`.
abstract final class AppLanguage {
  static const String arabic = 'ar';
  static const String english = 'en';

  static String _code = arabic;

  static String get code => _code;

  static bool get isArabic => _code == arabic;

  static Locale get locale => Locale(_code);

  static void set(String? languageCode) {
    if (languageCode == null || languageCode.trim().isEmpty) return;
    _code = languageCode;
  }
}
