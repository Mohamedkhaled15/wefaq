import 'package:wesall_app/legacy/legacy_store.dart';
import 'package:wesall_app/redux/libs/add_on/addon_check_middleware.dart';
import 'package:wesall_app/redux/libs/app_info/app_info_middleware.dart';
import 'package:wesall_app/redux/libs/auth/auth_middleware.dart';
import 'package:wesall_app/redux/libs/common/common_states_middleware.dart';
import 'package:wesall_app/redux/libs/drop_down/profile_dropdown_middleware.dart';
import 'package:wesall_app/redux/libs/feature/feature_check_middleware.dart';
import 'package:wesall_app/middleware/app_check_middleware.dart';

/// Temporary bootstrap for screens that still read the legacy Redux store.
///
/// Remove this file together with `lib/redux` and `lib/legacy/legacy_store.dart`
/// once the last feature is migrated to BLoC.
void bootstrapLegacyStore() {
  store.dispatch(featureCheckMiddleware());
  store.dispatch(appInfoMiddleware());
  store.dispatch(addonCheckMiddleware());
  store.dispatch(authMiddleware());
  store.dispatch(profiledropdownMiddleware());
  store.dispatch(commonStateCountryMiddleware());
  store.dispatch(appCheckMiddleware());
}
