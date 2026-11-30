import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pretty_http_logger/pretty_http_logger.dart';
import 'package:wesall_app/helpers/aiz_request_response.dart';

class AizApi {
  static final HttpWithMiddleware client = HttpWithMiddleware.build(
    middlewares: [HttpLogger(logLevel: LogLevel.BODY)],
  );

  static Future<http.Response> get(
    Uri url, {
    Map<String, String>? headers,
  }) async {
    var response = await client.get(url, headers: headers);
    return AizRequestResponse.check(response, requestHeaders: headers);
  }

  static Future<http.Response> post(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    var response = await client.post(
      url,
      headers: headers,
      body: body,
      encoding: encoding,
    );

    return AizRequestResponse.check(response, requestHeaders: headers);
  }

  static Future<http.Response> put(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    var response = await client.put(
      url,
      headers: headers,
      body: body,
      encoding: encoding,
    );

    return AizRequestResponse.check(response, requestHeaders: headers);
  }

  static Future<http.Response> patch(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    var response = await client.patch(
      url,
      headers: headers,
      body: body,
      encoding: encoding,
    );

    return AizRequestResponse.check(response, requestHeaders: headers);
  }

  static Future<http.Response> delete(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
  }) async {
    var response = await client.delete(
      url,
      headers: headers,
      body: body,
      encoding: encoding,
    );

    return AizRequestResponse.check(response, requestHeaders: headers);
  }
}
