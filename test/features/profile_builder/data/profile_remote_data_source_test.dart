import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/network/api_client.dart';
import 'package:wesall_app/features/profile_builder/data/datasources/profile_remote_data_source.dart';
import 'package:wesall_app/features/profile_builder/data/models/profile_draft_model.dart';
import 'package:wesall_app/features/profile_builder/domain/entities/profile_draft.dart';

void main() {
  test(
    'profile submission uses the supplied verification bearer token',
    () async {
      final client = _RecordingApiClient();
      final source = ProfileRemoteDataSourceImpl(client);

      await source.submitProfile(
        draft: ProfileDraftModel.fromEntity(const ProfileDraft()),
        authorizationHeader: 'Bearer registration-token',
      );

      expect(
        client.lastOptions?.headers?['Authorization'],
        'Bearer registration-token',
      );
    },
  );
}

class _RecordingApiClient implements ApiClient {
  Options? lastOptions;

  @override
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    lastOptions = options;
    return Response<T>(
      requestOptions: RequestOptions(path: path),
      data:
          {
                'result': true,
                'data': {'status': 'draft'},
              }
              as T,
    );
  }

  @override
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => throw UnimplementedError();

  @override
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => throw UnimplementedError();

  @override
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => throw UnimplementedError();

  @override
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => throw UnimplementedError();
}
