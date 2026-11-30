import 'package:dio/dio.dart';

import '../../localization/app_language.dart';

/// Sends the currently selected language with every request so the backend can
/// return the matching bilingual payload.
class LanguageInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept-Language'] = AppLanguage.code;
    options.headers['lang'] = AppLanguage.code;
    return handler.next(options);
  }
}
