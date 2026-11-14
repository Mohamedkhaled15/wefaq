import '../../models_response/guardian/guardian_response.dart';

class GuardianState {
  bool? isFetching;
  GuardianUserData? myGuardian;
  List<GuardianUserData>? wards;
  List<GuardianUserData>? requests;
  List<GuardianUserData>? myRequests;
  String? error;

  GuardianState({
    this.isFetching,
    this.myGuardian,
    this.wards,
    this.requests,
    this.myRequests,
    this.error,
  });

  GuardianState.initialState()
      : isFetching = false,
        myGuardian = null,
        wards = [],
        requests = [],
        myRequests = [],
        error = '';
}
