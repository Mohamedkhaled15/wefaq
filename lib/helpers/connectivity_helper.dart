import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/screens/others/offline/offline.dart';

class ConnectivityHelper {
  Future<bool> checkInternetConnection() async {
    // connectivity_plus 6+ returns every active transport, and an empty result
    // (or ConnectivityResult.none) means the device is offline.
    final List<ConnectivityResult> connectivityResults =
        await Connectivity().checkConnectivity();
    return connectivityResults.any(
      (result) => result != ConnectivityResult.none,
    );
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
