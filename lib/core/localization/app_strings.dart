import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../l10n/app_localizations.dart';
import 'app_language.dart';

/// Type-safe access to every user-facing string.
///
/// Widgets must call these accessors (or `context.l10n`) instead of writing
/// literal text, so switching AR/EN rebuilds correctly.
abstract final class AppStrings {
  static AppLocalizations of(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    assert(
      localizations != null,
      'AppLocalizations is not registered. Add AppStrings.delegates to MaterialApp.',
    );
    return localizations!;
  }

  static const List<LocalizationsDelegate<dynamic>> delegates =
      AppLocalizations.localizationsDelegates;

  static const List<Locale> supportedLocales =
      AppLocalizations.supportedLocales;

  // ── Common actions ──────────────────────────────────────────────────────
  static String retry(BuildContext context) => of(context).core_retry;
  static String tryAgain(BuildContext context) => of(context).core_try_again;
  static String ok(BuildContext context) => of(context).core_ok;
  static String close(BuildContext context) => of(context).core_close;
  static String back(BuildContext context) => of(context).core_back;
  static String next(BuildContext context) => of(context).core_next;
  static String save(BuildContext context) => of(context).core_save;
  static String cancel(BuildContext context) => of(context).common_cancel;
  static String search(BuildContext context) => of(context).core_search;
  static String loading(BuildContext context) => of(context).core_loading;

  // ── States ──────────────────────────────────────────────────────────────
  static String emptyTitle(BuildContext context) =>
      of(context).core_empty_title;
  static String errorTitle(BuildContext context) =>
      of(context).core_error_title;
  static String noData(BuildContext context) => of(context).common_no_data;
  static String backToHome(BuildContext context) =>
      of(context).core_back_to_home;

  // ── Errors ──────────────────────────────────────────────────────────────
  static String noInternet(BuildContext context) =>
      of(context).core_no_internet;
  static String serverError(BuildContext context) =>
      of(context).core_server_error;
  static String unauthorized(BuildContext context) =>
      of(context).core_unauthorized;
  static String timeoutError(BuildContext context) =>
      of(context).core_timeout_error;
  static String unknownError(BuildContext context) =>
      of(context).core_unknown_error;
  static String sessionExpired(BuildContext context) =>
      of(context).core_session_expired;

  /// Context-free variant for callbacks that run outside the widget tree
  /// (e.g. the 401 interceptor).
  static String sessionExpiredMessage() =>
      lookupAppLocalizations(AppLanguage.locale).core_session_expired;

  // ── Auth ────────────────────────────────────────────────────────────────
  static String login(BuildContext context) => of(context).login_button_text;
  static String emailOrPhone(BuildContext context) =>
      of(context).common_email_or_phone;
  static String password(BuildContext context) =>
      of(context).common_password_text;

  /// Convenience for the current language, usable outside a widget tree.
  static bool get isArabic => AppLanguage.isArabic;
}

extension AppStringsContext on BuildContext {
  AppLocalizations get l10n => AppStrings.of(this);
}
