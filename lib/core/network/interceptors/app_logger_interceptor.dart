import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wesall_app/core/network/api_log_formatter.dart';

/// Development-only request logger that never prints credentials.
class AppLoggerInterceptor extends Interceptor {
  final Map<int, DateTime> _startTimes = {};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      _startTimes[options.hashCode] = DateTime.now();
      developer.log(
        '→ ${options.method} ${ApiLogFormatter.uri(options.uri)}',
        name: 'api',
      );
      if (options.headers.isNotEmpty) {
        developer.log(
          '  headers: ${ApiLogFormatter.value(ApiLogFormatter.headers(options.headers))}',
          name: 'api',
        );
      }
      if (options.queryParameters.isNotEmpty) {
        developer.log(
          '  query: ${ApiLogFormatter.value(options.queryParameters)}',
          name: 'api',
        );
      }
      if (options.data != null) {
        developer.log(
          '  request: ${ApiLogFormatter.value(options.data)}',
          name: 'api',
        );
      }
    }
    return handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      final start = _startTimes.remove(response.requestOptions.hashCode);
      final ms =
          start == null
              ? ''
              : ' (${DateTime.now().difference(start).inMilliseconds}ms)';
      developer.log(
        '← ${response.statusCode} ${ApiLogFormatter.uri(response.requestOptions.uri)}$ms',
        name: 'api',
      );
      if (response.headers.map.isNotEmpty) {
        developer.log(
          '  response headers: ${ApiLogFormatter.value(ApiLogFormatter.headers(response.headers.map))}',
          name: 'api',
        );
      }
      if (response.data != null) {
        developer.log(
          '  response: ${ApiLogFormatter.value(response.data)}',
          name: 'api',
        );
      }
    }
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      _startTimes.remove(err.requestOptions.hashCode);
      developer.log(
        '✕ ${err.type.name} ${err.response?.statusCode ?? ''} ${ApiLogFormatter.uri(err.requestOptions.uri)}: ${ApiLogFormatter.value(err.message)}',
        name: 'api',
      );
      final response = err.response;
      if (response != null) {
        if (response.headers.map.isNotEmpty) {
          developer.log(
            '  response headers: ${ApiLogFormatter.value(ApiLogFormatter.headers(response.headers.map))}',
            name: 'api',
          );
        }
        if (response.data != null) {
          developer.log(
            '  response: ${ApiLogFormatter.value(response.data)}',
            name: 'api',
          );
        }
      }
    }
    return handler.next(err);
  }
}
