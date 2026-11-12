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
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      backendMessage =
          map['message']?.toString() ??
          map['error']?.toString() ??
          map['msg']?.toString();
      if (map['errors'] is Map) {
        errors = Map<String, dynamic>.from(map['errors'] as Map);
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
