import '../../models_response/guardian/guardian_response.dart';

class MyGuardianStoreAction {
  GuardianUserData? payload;
  MyGuardianStoreAction({this.payload});
}

class WardsStoreAction {
  List<GuardianUserData>? payload;
  WardsStoreAction({this.payload});
}

class RequestsStoreAction {
  List<GuardianUserData>? payload;
  RequestsStoreAction({this.payload});
}

class MyRequestsStoreAction {
  List<GuardianUserData>? payload;
  MyRequestsStoreAction({this.payload});
}

class GuardianFailureAction {
  String? error;
  GuardianFailureAction({this.error});
}
