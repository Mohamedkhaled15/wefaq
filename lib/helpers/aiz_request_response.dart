import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:wesall_app/core/session/session_expired_notifier.dart';
import 'package:wesall_app/core/storage/token_storage.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/helpers/get_context.dart';
import 'package:wesall_app/helpers/shared_pref.dart';
import 'package:wesall_app/screens/auth/verify/verify.dart';
import 'package:wesall_app/screens/others/block_screen.dart';

class AizRequestResponse {
  static http.Response check(
    http.Response response, {
    Map<String, String>? requestHeaders,
  }) {
    // Checked before decoding: a 401 body is not guaranteed to be JSON, and
    // the session must end whatever the payload looks like.
    if (response.statusCode == 401) {
      final rejected = _authorization(requestHeaders);
      if (rejected != null && !_isStale(rejected)) {
        unawaited(TokenStorage().clear());
        SessionExpiredNotifier.notify();
        return response;
      }
    }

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

  /// The Authorization value sent with the request, if it carried a real
  /// bearer token. Public legacy calls (sign-in, landing content) must not end
  /// the session.
  ///
  /// The outgoing headers are passed explicitly because the logging middleware
  /// rebuilds responses with a synthetic request that carries no headers.
  static String? _authorization(Map<String, String>? requestHeaders) {
    if (requestHeaders == null) return null;

    for (final entry in requestHeaders.entries) {
      if (entry.key.toLowerCase() != 'authorization') continue;

      final value = entry.value.trim();
      final token = _tokenOf(value);
      if (token.isEmpty || token.toLowerCase() == 'null') return null;
      return value;
    }
    return null;
  }

  /// Whether the token was already replaced by a newer sign-in while this
  /// request was in flight.
  static bool _isStale(String rejectedAuthorization) {
    final current = SharedPref().accessToken;
    return current.isNotEmpty && _tokenOf(rejectedAuthorization) != current;
  }

  static String _tokenOf(String authorization) {
    final value = authorization.trim();
    return value.toLowerCase().startsWith('bearer ')
        ? value.substring(7).trim()
        : value;
  }
}
