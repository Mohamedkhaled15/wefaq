import 'package:dio/dio.dart';

import '../../storage/token_storage.dart';
import '../api_endpoints.dart';

/// Injects the bearer token and handles expired sessions.
///
/// Extends [QueuedInterceptor] so parallel 401 responses cannot trigger
/// concurrent session handling.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required TokenStorage tokenStorage,
    this.onSessionExpired,
    this.publicPaths = const [
      ApiEndpoints.signIn,
      ApiEndpoints.signUp,
      ApiEndpoints.forgotPassword,
      ApiEndpoints.resetPassword,
      ApiEndpoints.socialLogin,
      ApiEndpoints.registrationSendCode,
      ApiEndpoints.registrationConfirmCode,
    ],
  }) : _tokenStorage = tokenStorage;

  final TokenStorage _tokenStorage;
  final void Function()? onSessionExpired;
  final List<String> publicPaths;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isPublic = publicPaths.any(options.path.contains);
    if (!isPublic) {
      final token = await _tokenStorage.readAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      await _tokenStorage.clear();
      onSessionExpired?.call();
    }
    return handler.next(err);
  }
}
