import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/network/api_log_formatter.dart';

void main() {
  test('redacts sensitive values from nested request and response data', () {
    final logged = ApiLogFormatter.value({
      'access_token': 'access-secret',
      'token_type': 'Bearer',
      'status_code': 429,
      'email': 'person@example.com',
      'profile': {'phone': '+15551234567', 'display_name': 'Private Name'},
      'verified_contact': {'type': 'email', 'value': 'person@example.com'},
    });
    final data = jsonDecode(logged) as Map<String, dynamic>;

    expect(data['access_token'], '***');
    expect(data['token_type'], 'Bearer');
    expect(data['status_code'], 429);
    expect(data['email'], '***');
    expect(data['profile']['phone'], '***');
    expect(data['profile']['display_name'], '***');
    expect(data['verified_contact'], '***');
    expect(logged, isNot(contains('access-secret')));
    expect(logged, isNot(contains('person@example.com')));
  });

  test('redacts sensitive query parameters and multipart fields', () {
    final uri = Uri.parse(
      'https://api.example.test/verify?email=person%40example.com&lang=ar',
    );
    final loggedUri = Uri.parse(ApiLogFormatter.uri(uri));

    expect(loggedUri.queryParameters['email'], '***');
    expect(loggedUri.queryParameters['lang'], 'ar');

    final data =
        FormData()
          ..fields.addAll([
            const MapEntry('verification_code', '123456'),
            const MapEntry('locale', 'ar'),
          ]);
    final loggedBody = jsonDecode(ApiLogFormatter.value(data));

    expect(loggedBody['fields']['verification_code'], '***');
    expect(loggedBody['fields']['locale'], 'ar');
  });

  test('redacts URL-encoded credentials', () {
    final logged = ApiLogFormatter.value(
      'email=person%40example.com&password=secret&lang=ar',
    );
    final data = jsonDecode(logged) as Map<String, dynamic>;

    expect(data['email'], '***');
    expect(data['password'], '***');
    expect(data['lang'], 'ar');
  });
}
