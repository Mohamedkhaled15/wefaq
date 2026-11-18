import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_language.dart';

/// Owns the active [Locale] and persists the user's choice.
///
/// Also keeps [AppLanguage] in sync so non-widget layers (interceptors,
/// error handling) can localize without a `BuildContext`.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit({String initialCode = AppLanguage.arabic})
    : super(Locale(initialCode)) {
    AppLanguage.set(initialCode);
  }

  static const String _prefsKey = 'language_code';

  static Future<LocaleCubit> create() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_prefsKey);
    final code =
        (stored == AppLanguage.english)
            ? AppLanguage.english
            : AppLanguage.arabic;
    return LocaleCubit(initialCode: code);
  }

  Future<void> setLanguage(String languageCode) async {
    final normalized =
        languageCode == AppLanguage.english
            ? AppLanguage.english
            : AppLanguage.arabic;

    AppLanguage.set(normalized);
    if (super.state.languageCode != normalized) {
      emit(Locale(normalized));
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, normalized);
  }

  Future<void> toggle() {
    return setLanguage(
      state.languageCode == AppLanguage.english
          ? AppLanguage.arabic
          : AppLanguage.english,
    );
  }

  bool get isArabic => state.languageCode == AppLanguage.arabic;
}
