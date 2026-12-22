import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/network/interceptors/auth_interceptor.dart';
import 'package:wesall_app/core/storage/token_storage.dart';

void main() {
  test(
    'preserves registration bearer and does not expire a missing session',
    () async {
      final tokenStorage = _MemoryTokenStorage();
      final adapter = _UnauthorizedAdapter();
      var sessionExpired = false;
      final dio = Dio(BaseOptions(baseUrl: 'https://test.example'));
      dio.httpClientAdapter = adapter;
      dio.interceptors.add(
        AuthInterceptor(
          tokenStorage: tokenStorage,
          onSessionExpired: () => sessionExpired = true,
        ),
      );
      addTearDown(() => dio.close(force: true));

      await expectLater(
        dio.post<void>(
          '/member/profile/submit',
          data: const {},
          options: Options(
            headers: const {'Authorization': 'Bearer registration-token'},
          ),
        ),
        throwsA(isA<DioException>()),
      );

      expect(adapter.authorizationHeader, 'Bearer registration-token');
      expect(tokenStorage.didClear, isFalse);
      expect(sessionExpired, isFalse);
    },
  );
}

class _MemoryTokenStorage extends TokenStorage {
  bool didClear = false;

  @override
  Future<String?> readAccessToken() async => null;

  @override
  Future<void> clear() async {
    didClear = true;
  }
}

class _UnauthorizedAdapter implements HttpClientAdapter {
  String? authorizationHeader;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final authorizationEntries = options.headers.entries.where(
      (entry) => entry.key.toLowerCase() == 'authorization',
    );
    authorizationHeader =
        authorizationEntries.isEmpty
            ? null
            : authorizationEntries.first.value.toString();

    return ResponseBody.fromString(
      jsonEncode({'message': 'Unauthorized'}),
      401,
      headers: const {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
