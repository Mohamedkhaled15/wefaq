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
    final hasExplicitAuthorization = options.headers.keys.any(
      (key) => key.toLowerCase() == 'authorization',
    );
    if (!isPublic && !hasExplicitAuthorization) {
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
    final rejected = _rejectedAuthorization(err);
    if (rejected != null) {
      final current = await _tokenStorage.readAccessToken();
      // Only a rejection of the current session token should end that session.
      // A verification token used for registration is intentionally not stored.
      final isCurrentSessionToken =
          current != null &&
          current.isNotEmpty &&
          rejected == 'Bearer $current';
      if (isCurrentSessionToken) {
        // Drop the rejected token before notifying the app; the callback flips
        // the auth state, and GoRouter's redirect then shows the login screen.
        await _tokenStorage.clear();
        onSessionExpired?.call();
      }
    }
    return handler.next(err);
  }

  /// The bearer header of a protected request rejected with 401, if any.
  ///
  /// A 401 without a token is not an expiry: a wrong password on a public
  /// endpoint (sign-in, password reset, ...) must not log an existing session
  /// out.
  String? _rejectedAuthorization(DioException err) {
    if (err.response?.statusCode != 401) return null;
    final request = err.requestOptions;
    if (publicPaths.any(request.path.contains)) return null;

    for (final entry in request.headers.entries) {
      if (entry.key.toLowerCase() != 'authorization') continue;
      final raw = entry.value;
      final value = raw == null ? '' : raw.toString().trim();
      return value.isEmpty ? null : value;
    }
    return null;
  }
}
