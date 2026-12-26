import 'package:dio/dio.dart';

import '../errors/failures.dart';
import '../network/api_response.dart';
import 'error_strings.dart';

/// Central, zero-boilerplate error translator.
///
/// Repositories only call `ErrorHandler.handle(e)`; the returned [Failure]
/// already carries a localized, user-ready message.
abstract final class ErrorHandler {
  static Failure handle(
    dynamic error, {
    String? customLocalMessage,
    MessageSource messageSource = MessageSource.preferBackend,
  }) {
    if (error is Failure) return error;
    if (error is FailureException) return error.failure;
    if (error is ApiBusinessException) {
      if (error.isRegistered || error.statusCode == 409) {
        return DuplicateAccountFailure(
          backendMessage: error.message,
          statusCode: 409,
          messageSource: MessageSource.preferBackend,
        );
      }
      if (error.statusCode == 429 || error.retryAfter != null) {
        return RateLimitFailure(
          backendMessage: error.message,
          retryAfter: error.retryAfter,
          messageSource: MessageSource.preferBackend,
        );
      }
      return ServerFailure(
        backendMessage: error.message,
        statusCode: error.statusCode,
        messageSource: MessageSource.preferBackend,
      );
    }
    if (error is DioException) {
      return _handleDioError(
        error,
        customLocalMessage: customLocalMessage,
        messageSource: messageSource,
      );
    }
    return UnexpectedFailure(
      localMessage: customLocalMessage ?? '',
      messageSource: messageSource,
    );
  }

  static Failure _handleDioError(
    DioException error, {
    String? customLocalMessage,
    MessageSource messageSource = MessageSource.preferBackend,
  }) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return TimeoutFailure(localMessage: customLocalMessage ?? '');

      case DioExceptionType.connectionError:
        return NetworkFailure(localMessage: customLocalMessage ?? '');

      case DioExceptionType.badCertificate:
        return NetworkFailure(
          localMessage: customLocalMessage ?? ErrorStrings.noInternet,
        );

      case DioExceptionType.cancel:
        return CancelledFailure();

      case DioExceptionType.badResponse:
        return _handleResponseError(
          error.response,
          customLocalMessage: customLocalMessage,
          messageSource: messageSource,
        );

      case DioExceptionType.unknown:
        final isSocketError =
            error.error is Exception &&
            error.message?.toLowerCase().contains('socket') == true;
        if (isSocketError) {
          return NetworkFailure(localMessage: customLocalMessage ?? '');
        }
        return UnexpectedFailure(
          localMessage: customLocalMessage ?? '',
          messageSource: messageSource,
        );
    }
  }

  static Failure _handleResponseError(
    Response<dynamic>? response, {
    String? customLocalMessage,
    MessageSource messageSource = MessageSource.preferBackend,
  }) {
    final statusCode = response?.statusCode ?? 500;
    final data = response?.data;

    String? backendMessage;
    Map<String, dynamic>? errors;
    bool isRegistered = false;
    Duration? retryAfter;

    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      final nested =
          map['data'] is Map
              ? Map<String, dynamic>.from(map['data'] as Map)
              : null;

      backendMessage =
          _firstText(map, const ['message', 'error', 'msg', 'reason']) ??
          (nested == null
              ? null
              : _firstText(nested, const [
                'message',
                'error',
                'msg',
                'reason',
              ]));
      if (map['errors'] is Map) {
        errors = Map<String, dynamic>.from(map['errors'] as Map);
      }
      isRegistered =
          _resolveRegistered(map['is_registered']) ||
          _resolveRegistered(nested?['is_registered']);
      final retrySeconds =
          _resolveRetryAfter(map['retry_after']) ??
          _resolveRetryAfter(nested?['retry_after']);
      if (retrySeconds != null) {
        retryAfter = Duration(seconds: retrySeconds);
      }

      // Aiz-style business statuses returned with HTTP 200.
      final status = map['status']?.toString().toLowerCase().trim();
      if (status == 'blocked') {
        return BlockedFailure(
          backendMessage: backendMessage,
          messageSource: messageSource,
        );
      }
      if (status == 'un_verified') {
        return UnVerifiedFailure(
          backendMessage: backendMessage,
          messageSource: messageSource,
        );
      }
    }

    // The duplicate-contact rule wins over the status code: the contract
    // allows either HTTP 409 or `is_registered: true` in the body.
    if (statusCode == 409 || isRegistered) {
      return DuplicateAccountFailure(
        backendMessage: backendMessage,
        messageSource: messageSource,
      );
    }

    if (statusCode == 429) {
      final headerSeconds = _resolveRetryAfter(
        response?.headers.value('retry-after'),
      );
      return RateLimitFailure(
        backendMessage: backendMessage,
        retryAfter:
            retryAfter ??
            (headerSeconds == null ? null : Duration(seconds: headerSeconds)),
        messageSource: messageSource,
      );
    }

    switch (statusCode) {
      case 400:
        return ServerFailure(
          localMessage: customLocalMessage ?? ErrorStrings.badRequest,
          backendMessage: backendMessage,
          statusCode: 400,
          messageSource: messageSource,
        );
      case 401:
        return UnauthorizedFailure(
          backendMessage: backendMessage,
          messageSource: messageSource,
        );
      case 403:
        return ForbiddenFailure(
          backendMessage: backendMessage,
          messageSource: messageSource,
        );
      case 404:
        return NotFoundFailure(
          backendMessage: backendMessage,
          messageSource: messageSource,
        );
      case 422:
        return ValidationFailure(
          backendMessage: backendMessage,
          errors: errors,
          messageSource: messageSource,
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerFailure(
          backendMessage: backendMessage,
          statusCode: statusCode,
          messageSource: messageSource,
        );
      default:
        return ServerFailure(
          localMessage: customLocalMessage ?? '',
          backendMessage: backendMessage,
          statusCode: statusCode,
          messageSource: messageSource,
        );
    }
  }

  /// First non-empty human-readable field among [keys].
  static String? _firstText(Map<String, dynamic> map, List<String> keys) {
    for (final key in keys) {
      final value = map[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return null;
  }

  /// The contract may send `is_registered` as a bool, `"true"`/`"1"`, or
  /// inside a nested body. Accepts every shape and defaults to false.
  static bool _resolveRegistered(dynamic raw) {
    if (raw == null) return false;
    if (raw is bool) return raw;
    if (raw is num) return raw != 0;
    final text = raw.toString().trim().toLowerCase();
    return text == 'true' || text == '1' || text == 'yes';
  }

  /// Converts `retry_after` (seconds or an ISO timestamp) into seconds.
  static int? _resolveRetryAfter(dynamic raw) {
    if (raw == null) return null;
    if (raw is num) {
      final seconds = raw.toInt();
      return seconds > 0 ? seconds : null;
    }
    final text = raw.toString().trim();
    if (text.isEmpty) return null;
    final direct = int.tryParse(text);
    if (direct != null) return direct > 0 ? direct : null;
    final date = DateTime.tryParse(text);
    if (date != null) {
      final seconds = date.difference(DateTime.now()).inSeconds;
      return seconds > 0 ? seconds : null;
    }
    return null;
  }

  /// Convenience for data sources that need to throw a typed exception
  /// instead of returning a [Failure].
  static Never throwFrom(dynamic error) {
    final failure = handle(error);
    throw FailureException(failure);
  }
}

/// Wraps a [Failure] so it can travel through `throw`/`catch`.
class FailureException implements Exception {
  const FailureException(this.failure);

  final Failure failure;

  String get message => failure.message;

  @override
  String toString() => 'FailureException(${failure.runtimeType}): $message';
}
