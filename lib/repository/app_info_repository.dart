import 'dart:convert';
import 'dart:io';

import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:flutter/foundation.dart';
import 'package:wesall_app/models_response/others/token_update_response.dart';


import '../app_config.dart';
import '../helpers/shared_pref.dart';
import '../models_response/others/addon_check_response.dart';
import '../models_response/others/app_info_response.dart';
import '../models_response/others/static_page_response.dart';

class AppInfoRepository {
  Future<AppInfoResponse> fetchAppInfo() async {
    var baseUrl = "${AppConfig.BASE_URL}/app-info";
    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/json",
    };

    try {
      final response = await AizApi.get(Uri.parse(baseUrl), headers: headers);

      if (response.statusCode == 200) {
        return appInfoResponseFromJson(response.body);
      } else {
        throw Exception(
          'Failed to load App Info. Status Code: ${response.statusCode}',
        );
      }
    } on SocketException {
      throw Exception('No Internet connection 😑');
    } on FormatException {
      throw Exception('Bad response format 👎');
    } catch (e) {
      debugPrint("An unexpected error occurred: $e");
      rethrow;
    }
  }

  Future<AddonCheckResponse> fetchAddonCheck() async {
    var baseUrl = "${AppConfig.BASE_URL}/addon-check";

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    );

    var data = addonCheckResponseFromJson(response.body);
    return data;
  }

  Future<StaticPageResponse> fetchStaticPage() async {
    var baseUrl = "${AppConfig.BASE_URL}/static-page";

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    );

    var data = staticPageResponseFromJson(response.body);
    return data;
  }

  Future<TokenUpdateResponse> getDeviceTokenUpdateResponse({
    deviceToken,
  }) async {
    var baseUrl = "${AppConfig.BASE_URL}/update-device-token";
    var accessToken = SharedPref().accessToken;

    var postBody = jsonEncode({"device_token": deviceToken});

    var response = await AizApi.post(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: postBody,
    );

    var data = tokenUpdateResponseFromJson(response.body);
    return data;
  }
}
