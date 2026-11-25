import 'package:firebase_core/firebase_core.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import 'app.dart';
import 'core/di/injector.dart';
import 'core/localization/app_strings.dart';
import 'core/localization/locale_cubit.dart';
import 'core/session/session_expired_notifier.dart';
import 'core/storage/token_storage.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/toasts/app_toast.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/domain/usecases/sign_in_usecase.dart';
import 'features/auth/domain/usecases/sign_out_usecase.dart';
import 'features/auth/presentation/controllers/auth_cubit.dart';
import 'features/auth/presentation/controllers/auth_state.dart';
import 'helpers/shared_pref.dart';
import 'legacy/legacy_bootstrap.dart';

// Legacy screens still resolve `store` from this library while they are being
// migrated to BLoC.
export 'legacy/legacy_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await SharedPref().init();

  // The interceptor is created by configureDependencies() before AuthCubit
  // exists; the notifier reads its handler at call time, so both network
  // stacks can report a 401 even though the wiring is completed below.
  await configureDependencies(onSessionExpired: SessionExpiredNotifier.notify);
  bootstrapLegacyStore();

  final themeCubit = await ThemeCubit.create();
  final localeCubit = await LocaleCubit.create();

  final authCubit = AuthCubit(
    signInUseCase: SignInUseCase(sl()),
    signOutUseCase: SignOutUseCase(sl()),
    getCurrentUserUseCase: GetCurrentUserUseCase(sl()),
    tokenStorage: sl<TokenStorage>(),
  );
  SessionExpiredNotifier.setHandler(() {
    if (authCubit.state is AuthUnauthenticatedState) return;
    AppToast.showWarning(null, message: AppStrings.sessionExpiredMessage());
    authCubit.expireSession();
  });

  runApp(
    App(authCubit: authCubit, themeCubit: themeCubit, localeCubit: localeCubit),
  );
}
