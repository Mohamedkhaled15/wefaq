import 'package:wesall_app/models_response/others/addon_check_response.dart';

class AddonState {
  AddonState({
    this.data,
    this.error,
  });

  AddonData? data;
  String? error;

  AddonState.initialState()
      : data = null,
        error = '';
}
