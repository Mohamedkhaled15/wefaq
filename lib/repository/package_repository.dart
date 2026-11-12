import 'dart:convert';

import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:wesall_app/models_response/others/common_response.dart';
import 'package:wesall_app/models_response/package/package_history_response.dart';
import 'package:wesall_app/models_response/package/package_list_response.dart';
import 'package:wesall_app/models_response/package/packge_details_response.dart';

import '../helpers/main_helpers.dart';

class PackageRepository {
  // fetch package list

  Future<PackageListResponse> fetchPackageList() async {
    var baseUrl = "${AppConfig.BASE_URL}/packages";
    var accessToken = getToken;

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    var data = packageListResponseFromJson(response.body);
    return data;
  }

  // fetch package details for user
  Future<PackageDetailsResponse> fetchPackageDetail({packageId}) async {
    var baseUrl = "${AppConfig.BASE_URL}/package-details";
    var accessToken = getToken;
    var postBody = jsonEncode({"package_id": packageId});

    var response = await AizApi.post(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: postBody,
    );

    var data = packageDetailsResponseFromJson(response.body);

    return data;
  }

  // fetch package history
  Future<PackageHistoryResponse> fetchPackageHistory({page}) async {
    var baseUrl =
        "${AppConfig.BASE_URL}/member/package-purchase-history?page=$page";
    var accessToken = getToken;

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    var data = packageHistoryResponseFromJson(response.body);

    return data;
  }

  // package purchase
  Future<CommonResponse> packagePurchase({
    amount,
    packageId,
    paymentMethod,
  }) async {
    var baseUrl = "${AppConfig.BASE_URL}/member/package-purchase";
    var accessToken = getToken;
    var postBody = jsonEncode({
      "amount": amount.toString(),
      "package_id": packageId.toString(),
      "payment_method": paymentMethod.toString(),
    });

    var response = await AizApi.post(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: postBody,
    );

    var data = commonResponseFromJson(response.body);

    return data;
  }
}
