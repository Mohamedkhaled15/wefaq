import '../utils/safe_json_ext.dart';

/// Generic envelope for every backend response.
///
/// Understands both the project's Aiz-style payload (`result` + `message`) and
/// conventional `success` / `data` envelopes.
class ApiResponse<T> {
  const ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.statusCode,
    this.errors,
  });

  final bool success;
  final String? message;
  final T? data;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) fromJsonT, {
    List<String> dataKeys = const ['data', 'payload', 'body', 'result'],
  }) {
    final success = _resolveSuccess(json);
    final message = json.getNullableString(['message', 'msg', 'error']);
    final statusCode = json.getInt([
      'status_code',
      'statusCode',
      'code',
    ], defaultValue: success ? 200 : 400);

    Map<String, dynamic>? errors;
    final rawErrors = json.getMap(['errors']);
    if (rawErrors != null) errors = rawErrors;

    Map<String, dynamic>? payload;
    for (final key in dataKeys) {
      final value = json[key];
      if (value is Map) {
        payload = Map<String, dynamic>.from(value);
        break;
      }
    }

    // No nested envelope: the model is built from the root object itself.
    payload ??= json;

    return ApiResponse<T>(
      success: success,
      message: message,
      statusCode: statusCode,
      errors: errors,
      data: fromJsonT(payload),
    );
  }

  factory ApiResponse.demo({
    required T data,
    String message = '',
    int statusCode = 200,
  }) {
    return ApiResponse<T>(
      success: true,
      message: message,
      data: data,
      statusCode: statusCode,
    );
  }

  bool get hasData => data != null;

  /// Throws when the envelope reports a business failure.
  T requireData() {
    if (!success || data == null) {
      throw ApiBusinessException(
        message: message,
        statusCode: statusCode,
        errors: errors,
      );
    }
    return data as T;
  }

  static bool _resolveSuccess(Map<String, dynamic> json) {
    if (json.containsKey('result')) {
      final result = json['result'];
      if (result is bool) return result;
      if (result is num) return result == 1;
      if (result is String) {
        return result.toLowerCase() == 'true' || result == '1';
      }
    }
    if (json.containsKey('success')) {
      return json.getBool(['success'], defaultValue: true);
    }
    final status = json['status'];
    if (status is String) {
      final normalized = status.toLowerCase();
      if (normalized == 'blocked' || normalized == 'un_verified') return false;
    }
    final statusCode = json.getInt([
      'status_code',
      'statusCode',
      'code',
    ], defaultValue: 200);
    return statusCode >= 200 && statusCode < 300;
  }
}

/// Raised when the backend answers with `result: false` or an error status.
class ApiBusinessException implements Exception {
  const ApiBusinessException({
    this.message,
    this.statusCode,
    this.errors,
    this.isRegistered = false,
    this.retryAfter,
  });

  final String? message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  /// Duplicate-contact marker: HTTP 409 or `is_registered: true`.
  final bool isRegistered;

  /// Cooldown requested by the backend (`retry_after`), when present.
  final Duration? retryAfter;

  @override
  String toString() =>
      'ApiBusinessException($statusCode, registered=$isRegistered): $message';
}
