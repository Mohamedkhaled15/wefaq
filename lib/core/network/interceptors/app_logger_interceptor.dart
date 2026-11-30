import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Development-only request logger that never prints credentials.
class AppLoggerInterceptor extends Interceptor {
  static const List<String> _sensitiveHeaders = [
    'authorization',
    'cookie',
    'set-cookie',
  ];

  final Map<int, DateTime> _startTimes = {};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      _startTimes[options.hashCode] = DateTime.now();
      developer.log('→ ${options.method} ${options.uri}', name: 'api');
      final masked = Map<String, dynamic>.from(options.headers);
      for (final key in masked.keys) {
        if (_sensitiveHeaders.contains(key.toLowerCase())) {
          masked[key] = '***';
        }
      }
      if (masked.isNotEmpty) {
        developer.log('  headers: $masked', name: 'api');
      }
      if (options.data != null) {
        developer.log('  body: ${_maskBody(options.data)}', name: 'api');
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
        '← ${response.statusCode} ${response.requestOptions.uri}$ms',
        name: 'api',
      );
    }
    return handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      _startTimes.remove(err.requestOptions.hashCode);
      developer.log(
        '✕ ${err.type.name} ${err.requestOptions.uri}: ${err.message}',
        name: 'api',
      );
    }
    return handler.next(err);
  }

  Object? _maskBody(Object? body) {
    if (body is Map) {
      final copy = Map<String, dynamic>.from(body);
      for (final key in ['password', 'password_confirmation', 'old_password']) {
        if (copy.containsKey(key)) copy[key] = '***';
      }
      return copy;
    }
    return body;
  }
}
