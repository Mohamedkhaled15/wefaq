import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../../onboarding/presentation/pages/onboarding_page.dart';
import '../widgets/splash_view.dart';

/// Brand splash screen; restores the session while the brand moment plays.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final authCubit = context.read<AuthCubit>();

    // Let the brand moment breathe while the session is restored.
    final results = await Future.wait<Object?>([
      authCubit.restoreSession(),
      Future<void>.delayed(const Duration(milliseconds: 1800)),
      SharedPreferences.getInstance(),
    ]);

    if (!mounted) return;

    if (authCubit.state is AuthAuthenticatedState) {
      context.go(AppRoutes.discover);
      return;
    }

    // A stored token was rejected with 401 during restore: the interceptor
    // cleared it and flagged the session as expired, so go straight to login
    // instead of the onboarding/landing intro.
    if (authCubit.sessionExpired) {
      context.go(AppRoutes.login);
      return;
    }

    final prefs = results[2] as SharedPreferences;
    final seenOnboarding = prefs.getBool(OnboardingPage.seenPrefKey) ?? false;
    context.go(seenOnboarding ? AppRoutes.landing : AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.brandPlum,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(backgroundColor: AppColors.brandPlum, body: SplashView()),
    );
  }
}
