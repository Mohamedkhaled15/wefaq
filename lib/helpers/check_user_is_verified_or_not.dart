import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../const/my_theme.dart';
import '../core/errors/error_strings.dart';
import '../core/router/app_routes.dart';
import '../core/widgets/toasts/app_toast.dart';
import '../screens/core.dart';

/// Guard for legacy screens that require a verified account.
///
/// Call it from `initState` / `StoreConnector.onInit` and only load the
/// screen's data when it returns `true`.
///
/// When the account is not verified it shows the warning and removes the
/// screen **after the current frame**. Popping inside `initState` (or any
/// point during build) throws because the navigator is still building.
bool ensureVerifiedUser(BuildContext context) {
  if (store.state.userVerifyState?.isApprove == true) return true;

  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!context.mounted) return;

    AppToast.showWarning(context, message: ErrorStrings.unVerified);

    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      // Deep link with nothing underneath: fall back to the main tab.
      GoRouter.of(context).go(AppRoutes.discover);
    }
  });

  return false;
}

Future<void> checkUserVerificationAndNavigate(
  BuildContext context,
  dynamic page,
) async {
  if (store.state.userVerifyState?.isApprove != true) {
    OneContext().pop();
    store.dispatch(
      ShowMessageAction(msg: ErrorStrings.unVerified, color: MyTheme.failure),
    );
  } else {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => page));
  }
}
