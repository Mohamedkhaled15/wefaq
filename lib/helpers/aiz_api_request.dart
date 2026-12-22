import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:wesall_app/core/network/api_log_formatter.dart';
import 'package:wesall_app/helpers/aiz_request_response.dart';

class AizApi {
  static final http.Client client = http.Client();

  static Future<http.Response> get(
    Uri url, {
    Map<String, String>? headers,
  }) async {
    return _execute(
      'GET',
      url,
      headers: headers,
      request: () => client.get(url, headers: headers),
    );
  }

  static Future<http.Response> post(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    return _execute(
      'POST',
      url,
      headers: headers,
      body: body,
      request:
          () => client.post(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
    );
  }

  static Future<http.Response> put(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    return _execute(
      'PUT',
      url,
      headers: headers,
      body: body,
      request:
          () =>
              client.put(url, headers: headers, body: body, encoding: encoding),
    );
  }

  static Future<http.Response> patch(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    return _execute(
      'PATCH',
      url,
      headers: headers,
      body: body,
      request:
          () => client.patch(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
    );
  }

  static Future<http.Response> delete(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    return _execute(
      'DELETE',
      url,
      headers: headers,
      body: body,
      request:
          () => client.delete(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
    );
  }

  static Future<http.Response> rawGet(
    Uri url, {
    Map<String, String>? headers,
  }) {
    return _execute(
      'GET',
      url,
      headers: headers,
      request: () => client.get(url, headers: headers),
      checkResponse: false,
    );
  }

  static Future<http.Response> rawPost(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) {
    return _execute(
      'POST',
      url,
      headers: headers,
      body: body,
      request:
          () => client.post(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
      checkResponse: false,
    );
  }

  static Future<http.Response> rawPut(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) {
    return _execute(
      'PUT',
      url,
      headers: headers,
      body: body,
      request:
          () => client.put(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
      checkResponse: false,
    );
  }

  static Future<http.Response> rawPatch(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) {
    return _execute(
      'PATCH',
      url,
      headers: headers,
      body: body,
      request:
          () => client.patch(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
      checkResponse: false,
    );
  }

  static Future<http.Response> rawDelete(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) {
    return _execute(
      'DELETE',
      url,
      headers: headers,
      body: body,
      request:
          () => client.delete(
            url,
            headers: headers,
            body: body,
            encoding: encoding,
          ),
      checkResponse: false,
    );
  }

  static Future<http.Response> _execute(
    String method,
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    required Future<http.Response> Function() request,
    bool checkResponse = true,
  }) async {
    final stopwatch = Stopwatch()..start();
    if (kDebugMode) {
      developer.log('→ $method ${ApiLogFormatter.uri(url)}', name: 'api');
      if (headers != null && headers.isNotEmpty) {
        developer.log(
          '  headers: ${ApiLogFormatter.value(ApiLogFormatter.headers(headers))}',
          name: 'api',
        );
      }
      if (body != null) {
        developer.log('  request: ${ApiLogFormatter.value(body)}', name: 'api');
      }
    }

    try {
      final response = await request();
      stopwatch.stop();
      if (kDebugMode) {
        developer.log(
          '← ${response.statusCode} ${ApiLogFormatter.uri(url)} (${stopwatch.elapsedMilliseconds}ms)',
          name: 'api',
        );
        if (response.headers.isNotEmpty) {
          developer.log(
            '  response headers: ${ApiLogFormatter.value(ApiLogFormatter.headers(response.headers))}',
            name: 'api',
          );
        }
        if (response.body.isNotEmpty) {
          developer.log(
            '  response: ${ApiLogFormatter.value(response.body)}',
            name: 'api',
          );
        }
      }
      if (!checkResponse) return response;
      return AizRequestResponse.check(response, requestHeaders: headers);
    } catch (error) {
      stopwatch.stop();
      if (kDebugMode) {
        developer.log(
          '✕ $method ${ApiLogFormatter.uri(url)} (${stopwatch.elapsedMilliseconds}ms): ${ApiLogFormatter.value(error.toString())}',
          name: 'api',
        );
      }
      rethrow;
    }
  }
}
