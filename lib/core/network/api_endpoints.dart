import '../../app_config.dart';

/// Every backend path in one place.
abstract final class ApiEndpoints {
  static const String baseUrl = '${AppConfig.BASE_URL}/';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 60);

  /// Sent as `identity_matrix` on authentication calls.
  static final String identityMatrix = AppConfig.purshase_code;

  // ── Auth ────────────────────────────────────────────────────────────────
  static const String signIn = 'signin';
  static const String signUp = 'signup';
  static const String logout = 'logout';
  static const String socialLogin = 'social-login';
  static const String userByToken = 'user-by-token';
  static const String forgotPassword = 'forgot/password';
  static const String resetPassword = 'reset/password';
  static const String verifyCode = 'verify/code';
  static const String resendVerifyCode = 'resend-verify/code';
  static const String changePassword = 'member/change/password';
  static const String deactivateAccount = 'member/account/deactivate';
  static const String deleteAccount = 'member/account/delete';
  static const String registrationOptions = 'registration/options';
  static const String countries = 'countries';
  static const String registrationSendCode =
      'registration/verification-code-send';
  static const String registrationConfirmCode =
      'registration/verification-code-confirmation';

  // ── App ─────────────────────────────────────────────────────────────────
  static const String appCheck = 'app-check';
  static const String deviceToken = 'update-device-token';
  static const String appInfo = 'app-info';

  // ── Profile ─────────────────────────────────────────────────────────────
  static const String profile = 'member/profile';
  static const String memberProfileStatus = 'member/profile/status';
  static const String memberProfileSubmit = 'member/profile/submit';
  static const String identityVerificationStatus =
      'identity-verification/status';
  static const String identityVerificationSubmit =
      'identity-verification/submit';
  static const String publicProfile = 'member/public-profile';
  static const String gallery = 'member/gallery';
  static const String shortlist = 'member/shortlist';
  static const String ignore = 'member/ignore';
  static const String interest = 'member/interest';

  // ── Discovery ───────────────────────────────────────────────────────────
  static const String home = 'home';
  static const String explore = 'explore';
  static const String landingSlider = 'home/slider';
  static const String search = 'search';
  static const String matchedProfile = 'matched-profile';

  // ── Chat / notifications ────────────────────────────────────────────────
  static const String chat = 'chat';
  static const String chatList = 'member/chat-list';
  static const String chatView = 'member/chat-view';
  static const String chatReply = 'member/chat-reply';
  static const String notifications = 'notifications';
  static const String memberNotifications = 'member/notifications';
  static const String markAllNotificationsRead = 'member/mark-all-as-read';

  // ── Commerce ────────────────────────────────────────────────────────────
  static const String packages = 'packages';
  static const String wallet = 'wallet';
  static const String paymentTypes = 'payment-types';
  static const String referral = 'referral';
}
