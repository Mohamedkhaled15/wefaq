import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesall_app/core/errors/error_handler.dart';
import 'package:wesall_app/core/errors/failures.dart';

void main() {
  test('a 422 body with only reason keeps that message', () {
    final failure = ErrorHandler.handle(
      DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.badResponse,
        response: Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/'),
          statusCode: 422,
          data: {'reason': 'The verification code has expired.'},
        ),
      ),
    );

    expect(failure, isA<ValidationFailure>());
    expect(failure.message, 'The verification code has expired.');
  });

  test('is_registered nested inside data still maps to the duplicate rule', () {
    final failure = ErrorHandler.handle(
      DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.badResponse,
        response: Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/'),
          statusCode: 409,
          data: {
            'data': {'is_registered': true},
          },
        ),
      ),
    );

    expect(failure, isA<DuplicateAccountFailure>());
  });

  test('a 429 with only the Retry-After header still carries the delay', () {
    final failure = ErrorHandler.handle(
      DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.badResponse,
        response: Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: '/'),
          statusCode: 429,
          headers: Headers.fromMap({
            'retry-after': ['60'],
          }),
          data: const <String, dynamic>{},
        ),
      ),
    );

    expect(failure, isA<RateLimitFailure>());
    expect(
      (failure as RateLimitFailure).retryAfter,
      const Duration(seconds: 60),
    );
    expect(failure.message, contains('60'));
  });
}
