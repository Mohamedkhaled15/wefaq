import '../../enums/enums.dart';
import 'guardian_action.dart';
import 'guardian_state.dart';

GuardianState? guardianReducer(GuardianState? state, dynamic action) {
  if (action is MyGuardianStoreAction) {
    state!.myGuardian = action.payload;
    state.isFetching = false;
    return state;
  }

  if (action is WardsStoreAction) {
    state!.wards = action.payload;
    state.isFetching = false;
    return state;
  }

  if (action is RequestsStoreAction) {
    state!.requests = action.payload;
    state.isFetching = false;
    return state;
  }

  if (action is MyRequestsStoreAction) {
    state!.myRequests = action.payload;
    state.isFetching = false;
    return state;
  }

  if (action is GuardianFailureAction) {
    state!.error = action.error;
    state.isFetching = false;
    return state;
  }

  if (action == Reset.guardian) {
    state = GuardianState.initialState();
    return state;
  }

  return state;
}
