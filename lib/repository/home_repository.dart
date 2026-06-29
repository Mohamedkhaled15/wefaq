// import 'package:wesall_app/app_config.dart';
// import 'package:wesall_app/models_response/home_response.dart';
// import 'package:http/http.dart' as http;
//
// import '../helpers/main_helpers.dart';
//
// class HomeRepository {
//   // fetch home info list
//
//   Future<HomeResponse> fetchHome() async {
//     var baseUrl = "${AppConfig.BASE_URL}/member/home-with-login";
//     var accessToken = getToken;
//
//     var response = await http.get(Uri.parse(baseUrl), headers: {
//       "Accept": "application/json",
//       "Content-Type": "application/json",
//       "Authorization": "Bearer $accessToken"
//     });
//
//     var data = homeResponseFromJson(response.body);
//     print("home data -------${response.body}");
//     return data;
//   }
// }
//}

import 'dart:convert';
import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:wesall_app/helpers/main_helpers.dart';
import 'package:wesall_app/models_response/home_response.dart';
import 'package:flutter/foundation.dart';

class HomeRepository {
  Future<HomeResponse> fetchHome() async {
    var baseUrl = "${AppConfig.BASE_URL}/member/home-with-login";
    var accessToken = getToken;

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    if (response.statusCode == 200) {
      debugPrint("Home Response Success: ${response.body}");
      return homeResponseFromJson(response.body);
    } else {
      debugPrint("Home Response Error: ${response.statusCode}");
      debugPrint("Error Body: ${response.body}");

      throw Exception(
        "Failed to load home data: ${jsonDecode(response.body)['message'] ?? response.body}",
      );
    }
  }
}
