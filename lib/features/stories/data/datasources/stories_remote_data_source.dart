import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/success_story_model.dart';

abstract interface class StoriesRemoteDataSource {
  Future<PaginatedResponse<SuccessStoryModel>> fetchStories({
    required int page,
    CancelToken? cancelToken,
  });
}

class StoriesRemoteDataSourceImpl implements StoriesRemoteDataSource {
  StoriesRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<PaginatedResponse<SuccessStoryModel>> fetchStories({
    required int page,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.happyStories,
      queryParameters: {'page': page},
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return PaginatedResponse<SuccessStoryModel>.fromJson(
      json,
      SuccessStoryModel.fromJson,
    );
  }

  Map<String, dynamic> _payload(Map<String, dynamic>? data, int? statusCode) {
    if (data == null) {
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
  }

  void _ensureSuccess(Map<String, dynamic> json, int? statusCode) {
    if (!json.containsKey('result')) return;
    if (json.getBool(['result'], defaultValue: true)) return;

    throw ApiBusinessException(
      message: json.getNullableString(['message', 'error', 'msg']),
      statusCode: statusCode,
    );
  }
}
