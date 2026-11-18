import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/helpers/get_context.dart';
import 'package:wesall_app/screens/auth/verify/verify.dart';
import 'package:wesall_app/screens/others/block_screen.dart';

class AizRequestResponse {
  static http.Response check(http.Response response) {
    var res = jsonDecode(response.body);

    if (res.runtimeType != List &&
        res['status'] == "blocked" &&
        !SystemHelper.isBlockScreenShown) {
      if (SystemHelper.context != null) {
        Navigator.push(
          SystemHelper.context!,
          MaterialPageRoute(builder: (context) => BlockScreen()),
        );
      }
    }
    if (res.runtimeType != List &&
        res['status'] == "un_verified" &&
        !SystemHelper.isVerifyScreenShown) {
      if (SystemHelper.context != null) {
        Navigator.push(
          SystemHelper.context!,
          MaterialPageRoute(builder: (context) => Verify()),
        );
      }
    }
    return response;
  }
}
