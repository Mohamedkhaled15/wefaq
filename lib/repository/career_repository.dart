import 'dart:convert';

import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:wesall_app/main.dart';
import 'package:wesall_app/models_response/others/common_response.dart';
import 'package:wesall_app/redux/libs/helpers/show_message_state.dart';

import '../helpers/main_helpers.dart';
import '../redux/libs/manage_profile/manage_profile_middleware/manage_profile_get_middlewares.dart';

class CareerRepository {
  Future<CommonResponse> postCareerStatus({id, required status}) async {
    var baseUrl = "${AppConfig.BASE_URL}/member/career-status/update";
    var accessToken = getToken;

    var postBody = jsonEncode({"status": status ? 1 : 0, "id": id});

    var response = await AizApi.post(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: postBody,
    );

    var responseBody = commonResponseFromJson(response.body);

    if (responseBody.result == true) {
      store.dispatch(careerGetMiddleware());

      store.dispatch(
        ShowMessageAction(msg: responseBody.message, color: MyTheme.success),
      );
    } else {
      store.dispatch(
        ShowMessageAction(msg: responseBody.message, color: MyTheme.failure),
      );
    }

    return responseBody;
  }
}
