import 'dart:convert';
import 'package:http/http.dart' as http;

import '../app_config.dart';
import '../helpers/main_helpers.dart';
import '../models_response/guardian/guardian_response.dart';
import '../models_response/others/common_response.dart';

class GuardianRepository {
  Future<GuardianResponse> fetchMyGuardian() async {
    var accessToken = getToken;

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/guardian"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return guardianResponseFromJson(response.body);
  }

  Future<GuardianListResponse> fetchWards() async {
    var accessToken = getToken;

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/guardian/wards"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return guardianListResponseFromJson(response.body);
  }

  Future<GuardianListResponse> fetchRequests() async {
    var accessToken = getToken;

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/guardian/incoming-requests"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return guardianListResponseFromJson(response.body);
  }

  Future<GuardianListResponse> fetchMyRequests() async {
    var accessToken = getToken;

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/guardian/my-requests"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return guardianListResponseFromJson(response.body);
  }

  Future<CommonResponse> sendRequest({
    required int guardianId,
    String? relation,
  }) async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse("${AppConfig.BASE_URL}/guardian/request"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: jsonEncode({
        "guardian_id": guardianId,
        if (relation != null) "relation": relation,
      }),
    );

    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> respondToRequest({
    required int requestId,
    required String status,
  }) async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse("${AppConfig.BASE_URL}/guardian/request/$requestId/respond"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: jsonEncode({"status": status}),
    );

    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> removeGuardian() async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse("${AppConfig.BASE_URL}/guardian/remove"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> cancelRequest(int id) async {
    var accessToken = getToken;

    var response = await http.delete(
      Uri.parse("${AppConfig.BASE_URL}/guardian/request/$id"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return commonResponseFromJson(response.body);
  }
}
