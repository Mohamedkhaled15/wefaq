import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/network/api_client.dart';
import 'package:wesall_app/core/network/api_response.dart';
import 'package:wesall_app/features/auth/data/datasources/registration_remote_data_source.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_channel.dart';
import 'package:wesall_app/features/auth/domain/entities/registration_contact.dart';

void main() {
  const emailContact = RegistrationContact(
    channel: RegistrationChannel.email,
    email: 'member@example.com',
  );

  group('RegistrationRemoteDataSource.confirmCode', () {
    test(
      'returns the verification token from the documented success body',
      () async {
        final client = _FakeApiClient(
          postResponse: _json({
            'result': true,
            'message': 'Verified',
            'data': {
              'verification_token': 'token-1',
              'token_type': 'Bearer',
              'expires_in': 1800,
              'verified_contact': 'member@example.com',
              'is_registered': false,
            },
          }),
        );
        final dataSource = RegistrationRemoteDataSourceImpl(client);

        final verification = await dataSource.confirmCode(
          contact: emailContact,
          code: '123456',
        );

        expect(verification.token, 'token-1');
        expect(verification.isRegistered, isFalse);
        expect(client.lastData, {
          'code': '123456',
          'email': 'member@example.com',
        });
      },
    );

    test(
      'turns result:false into a business exception with its message',
      () async {
        final client = _FakeApiClient(
          postResponse: _json({
            'result': false,
            'message': 'Invalid verification code',
            'reason': 'invalid_code',
          }),
        );
        final dataSource = RegistrationRemoteDataSourceImpl(client);

        expect(
          dataSource.confirmCode(contact: emailContact, code: '000000'),
          throwsA(
            isA<ApiBusinessException>().having(
              (error) => error.message,
              'message',
              'Invalid verification code',
            ),
          ),
        );
      },
    );

    test('falls back to reason when result:false has no message', () async {
      final client = _FakeApiClient(
        postResponse: _json({'result': false, 'reason': 'invalid_code'}),
      );
      final dataSource = RegistrationRemoteDataSourceImpl(client);

      expect(
        dataSource.confirmCode(contact: emailContact, code: '000000'),
        throwsA(
          isA<ApiBusinessException>().having(
            (error) => error.message,
            'message',
            'invalid_code',
          ),
        ),
      );
    });

    test('detects is_registered nested inside data', () async {
      final client = _FakeApiClient(
        postResponse: _json({
          'result': true,
          'data': {'is_registered': true, 'verification_token': 'token-1'},
        }),
      );
      final dataSource = RegistrationRemoteDataSourceImpl(client);

      expect(
        dataSource.confirmCode(contact: emailContact, code: '123456'),
        throwsA(
          isA<ApiBusinessException>().having(
            (error) => error.isRegistered,
            'isRegistered',
            isTrue,
          ),
        ),
      );
    });
  });
}

Response<Map<String, dynamic>> _json(
  Map<String, dynamic> body, {
  int statusCode = 200,
}) {
  return Response<Map<String, dynamic>>(
    requestOptions: RequestOptions(path: '/'),
    statusCode: statusCode,
    data: body,
  );
}

class _FakeApiClient implements ApiClient {
  _FakeApiClient({this.postResponse});

  final Response<Map<String, dynamic>>? postResponse;

  dynamic lastData;
  String? lastPath;

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async => throw UnimplementedError();

  @override
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    lastPath = path;
    lastData = data;

    final response = postResponse;
    if (response == null) {
      throw StateError('No fake response configured for $path');
    }
    return Response<T>(
      requestOptions: response.requestOptions,
      statusCode: response.statusCode,
      data: response.data as T,
    );
  }

  @override
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async => throw UnimplementedError();

  @override
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async => throw UnimplementedError();

  @override
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async => throw UnimplementedError();
}
