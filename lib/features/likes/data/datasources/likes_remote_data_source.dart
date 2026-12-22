import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/interest_member_model.dart';

abstract interface class LikesRemoteDataSource {
  Future<PaginatedResponse<InterestMemberModel>> fetchInterestRequests({
    required int page,
    CancelToken? cancelToken,
  });

  Future<PaginatedResponse<InterestMemberModel>> fetchMyInterests({
    required int page,
    CancelToken? cancelToken,
  });

  Future<String?> acceptInterest(int interestId, {CancelToken? cancelToken});

  Future<String?> rejectInterest(int interestId, {CancelToken? cancelToken});
}

class LikesRemoteDataSourceImpl implements LikesRemoteDataSource {
  LikesRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<PaginatedResponse<InterestMemberModel>> fetchInterestRequests({
    required int page,
    CancelToken? cancelToken,
  }) async {
    return _fetchPage(
      ApiEndpoints.interestRequests,
      page: page,
      cancelToken: cancelToken,
    );
  }

  @override
  Future<PaginatedResponse<InterestMemberModel>> fetchMyInterests({
    required int page,
    CancelToken? cancelToken,
  }) async {
    return _fetchPage(
      ApiEndpoints.myInterests,
      page: page,
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> acceptInterest(int interestId, {CancelToken? cancelToken}) {
    return _postInterestAction(
      ApiEndpoints.interestAccept,
      interestId,
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> rejectInterest(int interestId, {CancelToken? cancelToken}) {
    return _postInterestAction(
      ApiEndpoints.interestReject,
      interestId,
      cancelToken: cancelToken,
    );
  }

  Future<PaginatedResponse<InterestMemberModel>> _fetchPage(
    String path, {
    required int page,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      path,
      queryParameters: {'page': page},
      cancelToken: cancelToken,
    );

    final raw = response.data;
    if (raw == null) {
      throw ApiBusinessException(statusCode: response.statusCode);
    }
    final json = Map<String, dynamic>.from(raw);
    _ensureSuccess(json, response.statusCode);

    return PaginatedResponse<InterestMemberModel>.fromJson(
      json,
      InterestMemberModel.fromJson,
    );
  }

  Future<String?> _postInterestAction(
    String path,
    int interestId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      path,
      data: {'interest_id': interestId},
      cancelToken: cancelToken,
    );

    final json =
        response.data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(response.data!);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
  }

  void _ensureSuccess(Map<String, dynamic> json, int? statusCode) {
    final hasResultFlag =
        json.containsKey('result') || json.containsKey('success');
    if (!hasResultFlag) return;
    if (json.getBool(['result', 'success'], defaultValue: true)) return;

    throw ApiBusinessException(
      message: json.getNullableString(['message', 'error', 'msg']),
      statusCode: statusCode,
    );
  }
}
