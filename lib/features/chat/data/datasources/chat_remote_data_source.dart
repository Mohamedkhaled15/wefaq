import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/chat_thread_model.dart';

abstract interface class ChatRemoteDataSource {
  Future<List<ChatThreadModel>> fetchChatThreads({CancelToken? cancelToken});
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  ChatRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<ChatThreadModel>> fetchChatThreads({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.chatList,
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data == null) {
      throw ApiBusinessException(statusCode: response.statusCode);
    }

    final json = Map<String, dynamic>.from(data);
    _ensureSuccess(json, response.statusCode);

    return json
        .getListAs([
          'data',
          'items',
          'results',
          'list',
        ], ChatThreadModel.fromJson)
        .where((thread) => thread.id > 0 && thread.memberName.isNotEmpty)
        .toList();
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
