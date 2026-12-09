import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/network/api_client.dart';
import 'package:wesall_app/features/profile_builder/data/datasources/profile_builder_remote_data_source.dart';
import 'package:wesall_app/features/profile_builder/data/models/profile_status_model.dart';
import 'package:wesall_app/features/profile_builder/domain/entities/profile_draft.dart';

void main() {
  group('ProfileStatusModel', () {
    test('reads the documented profile_status string', () {
      final model = ProfileStatusModel.fromJson({
        'profile_status': 'underReview',
        'rejection_reason': null,
        'identity_status': 'pending',
        'identity_verified': false,
        'submitted_at': '2026-12-08T10:00:00+00:00',
      });

      expect(model.status, ProfileDraftStatus.underReview);
      expect(model.rawStatus, 'underReview');
      expect(model.submittedAt, isNotNull);
    });

    test('maps rejected with the backend reason', () {
      final model = ProfileStatusModel.fromJson({
        'profile_status': 'rejected',
        'rejection_reason': 'The photo is unclear',
      });

      expect(model.status, ProfileDraftStatus.rejected);
      expect(model.rejectionReason, 'The photo is unclear');
    });

    test('accepts a nested profile_status object without stringifying it', () {
      final model = ProfileStatusModel.fromJson({
        'profile_status': {'status': 'approved'},
      });

      expect(model.status, ProfileDraftStatus.published);
      expect(model.rawStatus, 'approved');
    });
  });

  group('ProfileBuilderRemoteDataSource.fetchStatus', () {
    test('unwraps the documented result/success/data envelope', () async {
      final dataSource = ProfileBuilderRemoteDataSourceImpl(
        _FakeApiClient(
          getResponse: _json({
            'result': true,
            'success': true,
            'data': {
              'profile_status': 'underReview',
              'rejection_reason': null,
              'identity_status': 'pending',
              'identity_verified': false,
              'submitted_at': '2026-12-08T10:00:00+00:00',
            },
          }),
        ),
      );

      final status = await dataSource.fetchStatus();

      expect(status.status, ProfileDraftStatus.underReview);
      expect(status.completion, 0);
      expect(status.submittedAt, isNotNull);
    });

    test('keeps the rejection reason from the envelope', () async {
      final dataSource = ProfileBuilderRemoteDataSourceImpl(
        _FakeApiClient(
          getResponse: _json({
            'result': true,
            'success': true,
            'data': {
              'profile_status': 'rejected',
              'rejection_reason': 'Please upload a clearer photo',
            },
          }),
        ),
      );

      final status = await dataSource.fetchStatus();

      expect(status.status, ProfileDraftStatus.rejected);
      expect(status.rejectionReason, 'Please upload a clearer photo');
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
  _FakeApiClient({this.getResponse});

  final Response<Map<String, dynamic>>? getResponse;

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async => _cast<T>(getResponse, path);

  @override
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async => throw UnimplementedError();

  Response<T> _cast<T>(Response<Map<String, dynamic>>? response, String path) {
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
