import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/app_notification_model.dart';

abstract interface class NotificationsRemoteDataSource {
  Future<PaginatedResponse<AppNotificationModel>> fetchNotifications({
    required int page,
    CancelToken? cancelToken,
  });

  Future<void> markAllAsRead({CancelToken? cancelToken});
}

class NotificationsRemoteDataSourceImpl
    implements NotificationsRemoteDataSource {
  NotificationsRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<PaginatedResponse<AppNotificationModel>> fetchNotifications({
    required int page,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.memberNotifications,
      queryParameters: {'page': page},
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return PaginatedResponse<AppNotificationModel>.fromJson(
      json,
      AppNotificationModel.fromJson,
    );
  }

  @override
  Future<void> markAllAsRead({CancelToken? cancelToken}) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.markAllNotificationsRead,
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data == null) return;

    final json = Map<String, dynamic>.from(data);
    _ensureSuccess(json, response.statusCode);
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
