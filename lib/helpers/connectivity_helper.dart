import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:wesall_app/screens/others/offline/offline.dart';

class ConnectivityHelper {
  Future<bool> checkInternetConnection() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    bool connected = true;
    if (connectivityResult == ConnectivityResult.none) {
      connected = false;
    } else if (connectivityResult == ConnectivityResult.mobile) {
      connected = true;
    } else if (connectivityResult == ConnectivityResult.wifi) {
      connected = true;
    }

    return connected;
  }

  Future<void> abortIfNotConnected(context, onPop) async {
    if (await checkInternetConnection() == false) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return Offline();
          },
        ),
      ).then((value) {
        onPop(value);
      });
    }
  }
}
