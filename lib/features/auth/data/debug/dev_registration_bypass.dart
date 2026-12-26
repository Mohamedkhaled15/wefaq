import 'package:flutter/foundation.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/registration_signup_request.dart';
import '../../domain/entities/registration_signup_result.dart';
import '../../domain/entities/registration_verification.dart';

/// Debug-only shortcut through the OTP wall.
///
/// The live backend throttles OTP sends per contact (HTTP 429 for 60s), the
/// confirmation token is single-use and expires in 30 minutes, and delivery is
/// external, so walking the registration flow over and over is slow. In debug
/// builds this class lets the flow continue without a usable code:
///
/// 1. a throttled or 5xx `sendCode` does not block the screen,
/// 2. [codes] are accepted locally instead of calling the confirmation
///    endpoint,
/// 3. a `POST /signup` carrying [token] is answered with a local mock session,
///    so the member lands in the profile builder with the basics seeded.
///
/// The mock account exists **in memory for this run only**: the mock access
/// token is never persisted, so restarting the app returns to the sign-in
/// screen and no debug session can leak into a later run. Every entry point is
/// guarded by [kDebugMode], so release builds cannot take this path.
abstract final class DevRegistrationBypass {
  /// Accepted codes.
  ///
  /// The OTP field is a six-digit pin, so [primaryCode] is the one that can
  /// actually be typed; `0000` is accepted as well for programmatic callers.
  static const Set<String> codes = {'0000', '000000'};

  /// The code to type on the OTP screen.
  static const String primaryCode = '000000';

  /// Forwarded as `verification_token`; the repository recognises it and never
  /// sends `POST /signup`.
  static const String token = 'debug-verification-token';

  /// Session token of the local mock account. Never written to storage.
  static const String mockAccessToken = 'debug-access-token';

  /// Message returned to the UI when a send failure does not block the flow.
  static const String sendMessage =
      'Debug mode: continue with code $primaryCode';

  static bool get enabled => kDebugMode;

  static bool matchesCode(String code) =>
      enabled && codes.contains(code.trim());

  static bool matchesToken(String value) => enabled && value.trim() == token;

  /// Keeps the flow moving when the backend refuses to send a code, without
  /// hiding contract errors that the flow must still surface (duplicate
  /// account, validation).
  static bool shouldContinueAfterSendFailure(Failure failure) {
    if (!enabled) return false;
    if (failure is RateLimitFailure) return true;
    return failure is ServerFailure && (failure.statusCode ?? 500) >= 500;
  }

  static RegistrationVerification verification() {
    return const RegistrationVerification(
      message: 'Debug verification accepted',
      token: token,
    );
  }

  static RegistrationSignupResult signUpResult(
    RegistrationSignupRequest request,
  ) {
    final user = AuthUser(
      id: 'debug-member',
      name: request.fullName,
      email: request.email.trim(),
      phone: request.phone.trim(),
      membership: 'Free',
      membershipCode: 1,
      type: 'member',
      profileStatus: 'draft',
      emailVerified: true,
      approved: true,
    );
    return RegistrationSignupResult(
      message: 'Debug signup accepted',
      session: AuthSession(accessToken: mockAccessToken, user: user),
    );
  }
}
