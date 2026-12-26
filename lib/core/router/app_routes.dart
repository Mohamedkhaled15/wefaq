/// Every navigable location in the app.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String landing = '/landing';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String registrationDetails = '/auth/register/details';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyCode = '/auth/verify';
  static const String consent = '/auth/consent';
  static const String covenant = '/auth/covenant';
  static const String changePassword = '/auth/change-password';

  // Profile onboarding (pre-auth until the backend returns a session on
  // verification). Each step is public so deep links never dead-end.
  static const String profileBuilder = '/profile-builder';
  static const String profileStatus = '/profile-builder/status';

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

  // Profile editing (full screen, outside the tab shell)
  static const String editProfile = '/account/edit-profile';
  static const String editProfileSection = '$editProfile/:section';

  static String editProfileSectionPath(String section) =>
      '$editProfile/$section';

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
    registrationDetails,
    forgotPassword,
    resetPassword,
    verifyCode,
    consent,
    covenant,
    profileBuilder,
    profileStatus,
  };
}
