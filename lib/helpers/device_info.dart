import 'package:wesall_app/core/ui/flutter_material.dart';

class DeviceInfo {
  BuildContext? context;

  double? height, width;

  DeviceInfo(BuildContext context) {
    this.context = context;
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
  }
}
