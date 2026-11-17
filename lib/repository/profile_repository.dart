import 'package:wesall_app/app_config.dart';
import 'package:flutter/foundation.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';

import 'package:wesall_app/models_response/account_response.dart';


import '../helpers/main_helpers.dart';

class AccountRepository {
  // fetch profile

  Future<AccountResponse> fetchAccountInfo() async {
    var baseUrl = "${AppConfig.BASE_URL}/member/dashboard";
    var accessToken = getToken;

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );
    debugPrint("RAW JSON RESPONSE FROM PROFILE API: ${response.body}");
    var data = profileResponseFromJson(response.body);

    return data;
  }
}
