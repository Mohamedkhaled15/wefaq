import '../localization/app_language.dart';

/// Built-in, pre-translated error messages.
///
/// Repositories never pass user-facing text: they call `ErrorHandler.handle(e)`
/// and the correct localized sentence is selected here.
abstract final class ErrorStrings {
  static String get noInternet =>
      AppLanguage.isArabic
          ? 'لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة'
          : 'No internet connection, please check your network';

  static String get timeout =>
      AppLanguage.isArabic
          ? 'استغرقت الاستجابة وقتاً أطول من المعتاد، يرجى المحاولة لاحقاً'
          : 'The request timed out, please try again later';

  static String get requestCancelled =>
      AppLanguage.isArabic ? 'تم إلغاء الطلب' : 'The request was cancelled';

  static String get badRequest =>
      AppLanguage.isArabic
          ? 'البيانات المرسلة غير صحيحة، يرجى التأكد وإعادة المحاولة'
          : 'The submitted data is invalid, please check and try again';

  static String get unauthorized =>
      AppLanguage.isArabic
          ? 'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجدداً'
          : 'Your session has expired, please log in again';

  static String get forbidden =>
      AppLanguage.isArabic
          ? 'ليس لديك الصلاحية الكافية للوصول لهذا المحتوى'
          : 'You do not have permission to access this content';

  static String get notFound =>
      AppLanguage.isArabic
          ? 'العنصر المطلوب غير موجود أو تم حذفه'
          : 'The requested item was not found or has been removed';

  static String get validationError =>
      AppLanguage.isArabic
          ? 'يرجى التأكد من صحة البيانات المدخلة في الحقول'
          : 'Please make sure the form fields are valid';

  static String get internalServerError =>
      AppLanguage.isArabic
          ? 'حدث خطأ في الخادم، يرجى المحاولة في وقت لاحق'
          : 'A server error occurred, please try again later';

  static String get cacheError =>
      AppLanguage.isArabic
          ? 'تعذر استرجاع البيانات المحفوظة محلياً'
          : 'Could not read the locally cached data';

  static String get defaultError =>
      AppLanguage.isArabic
          ? 'حدث خطأ غير متوقع، يرجى المحاولة لاحقاً'
          : 'An unexpected error occurred, please try again';

  static String get blocked =>
      AppLanguage.isArabic
          ? 'تم حظر حسابك، يرجى التواصل مع الدعم'
          : 'Your account has been blocked, please contact support';

  static String get unVerified =>
      AppLanguage.isArabic
          ? 'يرجى تأكيد حسابك للمتابعة'
          : 'Please verify your account to continue';
}
