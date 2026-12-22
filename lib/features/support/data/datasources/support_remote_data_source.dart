import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/support_models.dart';

abstract interface class SupportRemoteDataSource {
  Future<List<SupportTicketModel>> fetchTickets({CancelToken? cancelToken});

  Future<List<SupportCategoryModel>> fetchCategories({
    CancelToken? cancelToken,
  });

  Future<String?> createTicket({
    required String subject,
    required int categoryId,
    required String description,
    CancelToken? cancelToken,
  });

  Future<String?> replyToTicket({
    required int ticketId,
    required String reply,
    CancelToken? cancelToken,
  });
}

class SupportRemoteDataSourceImpl implements SupportRemoteDataSource {
  SupportRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<SupportTicketModel>> fetchTickets({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.myTickets,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return json
        .getList(['data'])
        .whereType<Map>()
        .map(
          (item) => SupportTicketModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  @override
  Future<List<SupportCategoryModel>> fetchCategories({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.supportTicketCategories,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return json
        .getList(['data'])
        .whereType<Map>()
        .map(
          (item) =>
              SupportCategoryModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  @override
  Future<String?> createTicket({
    required String subject,
    required int categoryId,
    required String description,
    CancelToken? cancelToken,
  }) async {
    final formData = FormData.fromMap({
      'subject': subject,
      'support_category_id': '$categoryId',
      'description': description,
    });
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.supportTicketStore,
      data: formData,
      cancelToken: cancelToken,
    );
    final json =
        response.data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(response.data!);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
  }

  @override
  Future<String?> replyToTicket({
    required int ticketId,
    required String reply,
    CancelToken? cancelToken,
  }) async {
    final formData = FormData.fromMap({
      'support_ticket_id': '$ticketId',
      'reply': reply,
    });
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.ticketReply,
      data: formData,
      cancelToken: cancelToken,
    );
    final json =
        response.data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(response.data!);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
  }

  Map<String, dynamic> _payload(Map<String, dynamic>? data, int? statusCode) {
    if (data == null) {
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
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
