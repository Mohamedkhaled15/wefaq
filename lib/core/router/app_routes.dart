/// Every navigable location in the app.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String landing = '/landing';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyCode = '/auth/verify';
  static const String changePassword = '/auth/change-password';

  // Main shell tabs
  static const String discover = '/discover';
  static const String likes = '/likes';
  static const String stories = '/stories';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String chat = '/chat';
  static const String account = '/account';

  // Secondary
  static const String chatDetails = '/chat/:chatId';
  static const String notifications = '/notifications';
  static const String search = '/search';
  static const String packages = '/packages';
  static const String invoices = '/invoices';
  static const String support = '/support';
  static const String wallet = '/wallet';
  static const String settings = '/settings';

  // Interests and picture-view requests (notification destinations)
  static const String profileDetail = '/profile';
  static const String interests = '/interests';
  static const String interestRequests = '/interests/requests';
  static const String profilePictureRequests = '/profile/picture-requests';
  static const String galleryPictureRequests = '/gallery/picture-requests';
  static const String publicProfile = '/user/:id';

  static String publicProfilePath(int userId) => '/user/$userId';

  static String chatDetailsPath(int chatId) => '/chat/$chatId';

  /// Paths that do not require an authenticated session.
  static const Set<String> publicPaths = {
    splash,
    onboarding,
    landing,
    login,
    register,
    forgotPassword,
    resetPassword,
    verifyCode,
  };
}
