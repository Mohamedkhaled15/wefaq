
import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:wesall_app/helpers/shared_pref.dart';
import 'package:wesall_app/screens/core.dart';

ThunkAction<AppState> appCheckMiddleware() {
  return (Store<AppState> store) async {
    try {
      var accessToken = SharedPref().accessToken;
      await AizApi.get(
        Uri.parse("${AppConfig.BASE_URL}/app-check"),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );
    } catch (_) {}
  };
}