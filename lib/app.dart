import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:go_router/go_router.dart';

import 'app_config.dart';
import 'core/localization/app_strings.dart';
import 'core/localization/locale_cubit.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/toasts/app_toast.dart';
import 'features/auth/presentation/controllers/auth_cubit.dart';
import 'legacy/legacy_store.dart';
import 'redux/app/app_state.dart';

class App extends StatefulWidget {
  const App({
    super.key,
    required this.authCubit,
    required this.themeCubit,
    required this.localeCubit,
  });

  final AuthCubit authCubit;
  final ThemeCubit themeCubit;
  final LocaleCubit localeCubit;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router = AppRouter.create(widget.authCubit);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: widget.authCubit),
          BlocProvider.value(value: widget.themeCubit),
          BlocProvider.value(value: widget.localeCubit),
        ],
        child: BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) {
            return BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                return MaterialApp.router(
                  routerConfig: _router,
                  scaffoldMessengerKey: AppToast.scaffoldMessengerKey,
                  debugShowCheckedModeBanner: false,
                  title: AppConfig.app_name,
                  theme: AppTheme.light,
                  darkTheme: AppTheme.dark,
                  themeMode: themeMode,
                  locale: locale,
                  localizationsDelegates: AppStrings.delegates,
                  supportedLocales: AppStrings.supportedLocales,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
