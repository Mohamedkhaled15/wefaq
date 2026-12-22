import 'package:one_context/one_context.dart';
import 'package:wesall_app/legacy/legacy_store.dart';
import 'package:wesall_app/redux/libs/add_on/addon_check_middleware.dart';
import 'package:wesall_app/redux/libs/app_info/app_info_middleware.dart';
import 'package:wesall_app/redux/libs/auth/auth_middleware.dart';
import 'package:wesall_app/redux/libs/common/common_states_middleware.dart';
import 'package:wesall_app/redux/libs/drop_down/profile_dropdown_middleware.dart';
import 'package:wesall_app/redux/libs/feature/feature_check_middleware.dart';
import 'package:wesall_app/middleware/app_check_middleware.dart';

import '../core/router/app_router.dart';

/// Temporary bootstrap for screens that still read the legacy Redux store
/// and navigate through one_context.
///
/// Remove this file together with `lib/redux` and `lib/legacy/legacy_store.dart`
/// once the last feature is migrated to BLoC.
void bootstrapLegacyStore() {
  // Legacy screens call OneContext().pop()/navigator.* with no context of
  // their own. Bind one_context to the GoRouter navigator; without this it
  // asserts "Navigator key not found" on every call.
  OneContext().key = AppRouter.rootNavigatorKey;

  store.dispatch(featureCheckMiddleware());
  store.dispatch(appInfoMiddleware());
  store.dispatch(addonCheckMiddleware());
  store.dispatch(authMiddleware());
  store.dispatch(profiledropdownMiddleware());
  store.dispatch(commonStateCountryMiddleware());
  store.dispatch(appCheckMiddleware());
}
