import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../features/account/presentation/controllers/account_cubit.dart';
import '../../features/account/presentation/controllers/invoices_cubit.dart';
import '../../features/account/presentation/controllers/packages_cubit.dart';
import '../../features/account/presentation/controllers/settings_cubit.dart';
import '../../features/account/presentation/pages/account_page.dart';
import '../../features/account/presentation/pages/invoices_page.dart';
import '../../features/account/presentation/pages/packages_page.dart';
import '../../features/account/presentation/pages/settings_page.dart';
import '../../features/auth/domain/entities/registration_start.dart';
import '../../features/auth/presentation/controllers/auth_cubit.dart';
import '../../features/auth/presentation/controllers/auth_state.dart';
import '../../features/auth/presentation/controllers/country_dial_codes_cubit.dart';
import '../../features/auth/presentation/controllers/forgot_password_cubit.dart';
import '../../features/auth/presentation/controllers/registration_cubit.dart';
import '../../features/auth/presentation/controllers/reset_password_cubit.dart';
import '../../features/auth/presentation/pages/consent_page.dart';
import '../../features/auth/presentation/pages/covenant_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/otp_page.dart';
import '../../features/auth/presentation/pages/reset_password_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/chat/domain/entities/chat_thread.dart';
import '../../features/chat/presentation/controllers/chat_list_cubit.dart';
import '../../features/chat/presentation/pages/chat_list_page.dart';
import '../../features/discover/presentation/controllers/discover_cubit.dart';
import '../../features/discover/presentation/controllers/profile_detail_cubit.dart';
import '../../features/discover/presentation/pages/discover_page.dart';
import '../../features/discover/presentation/pages/profile_detail_page.dart';
import '../../features/likes/presentation/controllers/likes_cubit.dart';
import '../../features/likes/presentation/pages/likes_page.dart';
import '../../features/notifications/presentation/controllers/notifications_cubit.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/profile/presentation/controllers/edit_profile_cubit.dart';
import '../../features/profile/presentation/pages/edit_profile_page.dart';
import '../../features/profile/presentation/pages/edit_profile_section_page.dart';
import '../../features/profile_builder/domain/repositories/profile_draft_repository.dart';
import '../../features/profile_builder/domain/usecases/save_profile_draft_usecase.dart';
import '../../features/profile_builder/domain/usecases/submit_profile_usecase.dart';
import '../../features/profile_builder/presentation/controllers/profile_builder_cubit.dart';
import '../../features/profile_builder/presentation/controllers/profile_status_cubit.dart';
import '../../features/profile_builder/presentation/pages/profile_builder_page.dart';
import '../../features/profile_builder/presentation/pages/profile_status_page.dart';
import '../../features/startup/presentation/controllers/landing_cubit.dart';
import '../../features/startup/presentation/pages/landing_page.dart';
import '../../features/startup/presentation/pages/splash_page.dart';
import '../../features/stories/presentation/controllers/stories_cubit.dart';
import '../../features/stories/presentation/pages/success_stories_page.dart';
import '../../features/support/presentation/controllers/support_cubit.dart';
import '../../features/support/presentation/pages/support_page.dart';
import '../../screens/auth/change_password/change_password.dart';
import '../../screens/chat/chat.dart';
import '../../screens/my_dashboard_pages/interest/my_interest.dart';
import '../../screens/my_dashboard_pages/interest_request/interest_requests.dart';
import '../../screens/profile_and_gallery_picure_rqst/gallery_picture_view_rqst.dart';
import '../../screens/profile_and_gallery_picure_rqst/profile_picture_view_rqst.dart';
import '../di/injector.dart';
import '../localization/app_strings.dart';
import '../widgets/errors/full_screen_error_widget.dart';
import 'app_routes.dart';
import 'go_router_refresh_stream.dart';
import 'main_shell_page.dart';

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter create(AuthCubit authCubit) {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: AppRoutes.splash,
      debugLogDiagnostics: true,
      refreshListenable: GoRouterRefreshStream(authCubit.stream),
      redirect:
          (context, state) => _redirect(authCubit.state, state.matchedLocation),
      routes: [
        GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashPage(),
        ),
        GoRoute(
          path: AppRoutes.landing,
          builder:
              (context, state) => BlocProvider(
                create: (_) => sl<LandingCubit>(),
                child: const LandingPage(),
              ),
        ),
        GoRoute(
          path: AppRoutes.onboarding,
          // Rebuilt onboarding flow; the legacy screen remains routable while
          // the rest of the signup wizard is migrated.
          builder: (context, state) => const OnboardingPage(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: AppRoutes.register,
          builder: (context, state) => _buildSignUpScreen(),
        ),
        GoRoute(
          path: AppRoutes.forgotPassword,
          builder:
              (context, state) => BlocProvider(
                create: (_) => sl<ForgotPasswordCubit>(),
                child: const ForgotPasswordPage(),
              ),
        ),
        GoRoute(
          path: AppRoutes.resetPassword,
          // The reset step needs the channel/identifier collected on the
          // previous screen; deep links without them restart the flow.
          redirect:
              (context, state) =>
                  state.extra is ResetPasswordArgs
                      ? null
                      : AppRoutes.forgotPassword,
          builder: (context, state) {
            final args = state.extra as ResetPasswordArgs;
            return BlocProvider(
              create: (_) => sl<ResetPasswordCubit>(),
              child: ResetPasswordPage(args: args),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.verifyCode,
          // The OTP screen needs the contact and gender collected on the
          // signup screen; deep links without them restart the flow.
          redirect:
              (context, state) =>
                  state.extra is RegistrationStart ? null : AppRoutes.register,
          builder: (context, state) {
            final extra = state.extra;
            if (extra is! RegistrationStart) {
              return _buildSignUpScreen();
            }
            return BlocProvider(
              create: (_) => sl<RegistrationCubit>(),
              child: OtpPage(start: extra),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.consent,
          builder:
              (context, state) =>
                  ConsentPage(start: state.extra as RegistrationStart?),
        ),
        GoRoute(
          path: AppRoutes.covenant,
          builder:
              (context, state) =>
                  CovenantPage(start: state.extra as RegistrationStart?),
        ),
        GoRoute(
          path: AppRoutes.changePassword,
          builder: (context, state) => ChangePassword(),
        ),
        GoRoute(
          path: AppRoutes.profileBuilder,
          builder: (context, state) {
            final extra = state.extra;
            final authorizationHeader =
                extra is RegistrationStart
                    ? extra.verification?.authorizationHeader
                    : null;
            return BlocProvider(
              create:
                  (_) =>
                      sl<ProfileBuilderCubit>(param1: authorizationHeader)
                        ..load(),
              child: const ProfileBuilderPage(),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.profileStatus,
          builder:
              (context, state) => BlocProvider(
                create: (_) => sl<ProfileStatusCubit>()..load(),
                child: const ProfileStatusPage(),
              ),
        ),

        // Legacy tab locations are kept as aliases so older links land in the
        // rebuilt Wefaq tabs instead of a dead end.
        GoRoute(
          path: AppRoutes.home,
          redirect: (context, state) => AppRoutes.discover,
        ),
        GoRoute(
          path: AppRoutes.explore,
          redirect: (context, state) => AppRoutes.discover,
        ),

        GoRoute(
          path: AppRoutes.profileDetail,
          // The member profile needs its member id; deep links without it
          // fall back to the feed.
          redirect:
              (context, state) =>
                  state.extra is int ? null : AppRoutes.discover,
          builder: (context, state) {
            final userId = state.extra as int;
            return BlocProvider(
              create: (_) => sl<ProfileDetailCubit>()..load(userId),
              child: ProfileDetailPage(userId: userId),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.interests,
          builder: (context, state) => const MyInterest(),
        ),
        GoRoute(
          path: AppRoutes.interestRequests,
          builder: (context, state) => const InterestRequest(),
        ),
        GoRoute(
          path: AppRoutes.profilePictureRequests,
          builder: (context, state) => const PictureProfileViewRqst(),
        ),
        GoRoute(
          path: AppRoutes.galleryPictureRequests,
          builder: (context, state) => const GalleryProfileViewRqst(),
        ),
        GoRoute(
          path: AppRoutes.publicProfile,
          redirect:
              (context, state) =>
                  int.tryParse(state.pathParameters['id'] ?? '') == null
                      ? AppRoutes.discover
                      : null,
          builder: (context, state) {
            final userId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
            return BlocProvider(
              create: (_) => sl<ProfileDetailCubit>()..load(userId),
              child: ProfileDetailPage(userId: userId),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.chatDetails,
          // Temporary bridge: chat details still live in the legacy Redux tree.
          // Deep links without thread data fall back to the inbox.
          redirect:
              (context, state) =>
                  state.extra is ChatThread ? null : AppRoutes.chat,
          builder: (context, state) {
            final thread = state.extra as ChatThread;
            return Chat(
              chatId: thread.id,
              userId: thread.memberId,
              name: thread.memberName,
              picture: thread.memberPhoto,
            );
          },
        ),
        // Edit-profile flow: one cubit above the hub and the section editors so
        // a saved section is reflected on the hub without a reload.
        ShellRoute(
          builder:
              (context, state, child) => BlocProvider(
                create:
                    (_) => EditProfileCubit(
                      repository: sl<ProfileDraftRepository>(),
                      saveDraft: sl<SaveProfileDraftUseCase>(),
                      submitProfile: sl<SubmitProfileUseCase>(),
                    )..load(),
                child: child,
              ),
          routes: [
            GoRoute(
              path: AppRoutes.editProfile,
              builder: (context, state) => const EditProfilePage(),
            ),
            GoRoute(
              path: AppRoutes.editProfileSection,
              builder:
                  (context, state) => EditProfileSectionPage(
                    sectionId: state.pathParameters['section'] ?? '',
                  ),
            ),
          ],
        ),
        StatefulShellRoute.indexedStack(
          builder:
              (context, state, navigationShell) =>
                  MainShellPage(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.discover,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<DiscoverCubit>()..load(),
                        child: const DiscoverPage(),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.likes,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<LikesCubit>()..load(),
                        child: const LikesPage(),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.chat,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<ChatListCubit>(),
                        child: const ChatListPage(),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.stories,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<StoriesCubit>(),
                        child: const SuccessStoriesPage(),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.account,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<AccountCubit>()..load(),
                        child: const AccountPage(),
                      ),
                ),
                GoRoute(
                  path: AppRoutes.notifications,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<NotificationsCubit>(),
                        child: const NotificationsPage(),
                      ),
                ),
                GoRoute(
                  path: AppRoutes.packages,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<PackagesCubit>()..load(),
                        child: const PackagesPage(),
                      ),
                ),
                GoRoute(
                  path: AppRoutes.invoices,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<InvoicesCubit>()..loadFirstPage(),
                        child: const InvoicesPage(),
                      ),
                ),
                GoRoute(
                  path: AppRoutes.settings,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<SettingsCubit>(),
                        child: const SettingsPage(),
                      ),
                ),
                GoRoute(
                  path: AppRoutes.support,
                  builder:
                      (context, state) => BlocProvider(
                        create: (_) => sl<SupportCubit>()..load(),
                        child: const SupportPage(),
                      ),
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: FullScreenErrorWidget(
              message: state.error?.toString() ?? '',
              buttonText: AppStrings.backToHome(context),
              onRetry: () => context.go(AppRoutes.discover),
            ),
          ),
        );
      },
    );
  }

  static Widget _buildSignUpScreen() {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<RegistrationCubit>()),
        BlocProvider(create: (_) => sl<CountryDialCodesCubit>()),
      ],
      child: const SignUpPage(),
    );
  }

  static String? _redirect(AuthState authState, String location) {
    final isSplash = location == AppRoutes.splash;
    final isPublic = AppRoutes.publicPaths.contains(location);

    if (authState is AuthInitialState || authState is AuthCheckingState) {
      return isSplash ? null : AppRoutes.splash;
    }

    final isAuthenticated = authState is AuthAuthenticatedState;

    if (!isAuthenticated && !isPublic) {
      return AppRoutes.login;
    }

    if (isAuthenticated &&
        (location == AppRoutes.login ||
            location == AppRoutes.landing ||
            location == AppRoutes.onboarding ||
            location == AppRoutes.splash)) {
      return AppRoutes.discover;
    }

    return null;
  }
}
