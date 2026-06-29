import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/const/const.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:wesall_app/models_response/notifications_get_response.dart';
import 'package:wesall_app/models_response/others/common_response.dart';
import 'package:wesall_app/screens/startup_pages/splash_screen.dart';

class NotificationRepository {
  Future<NotificationsGetResponse> fetchNotification({page = 1}) async {
    try {
      var baseUrl = "${AppConfig.BASE_URL}/member/notifications?page=$page";
      var accessToken = prefs.getString(Const.accessToken);

      var response = await AizApi.get(
        Uri.parse(baseUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );
      return notificationsGetResponseFromJson(response.body);
    } catch (e) {
      rethrow;
    }
  }

  Future<CommonResponse> markNotifications() async {
    var baseUrl = "${AppConfig.BASE_URL}/member/mark-all-as-read";
    var accessToken = prefs.getString(Const.accessToken);

    try {
      var response = await AizApi.get(
        Uri.parse(baseUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      var data = commonResponseFromJson(response.body);
      return data;
    } catch (e) {
      rethrow;
    }
  }
}
