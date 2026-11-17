import 'package:wesall_app/screens/auth/change_password/change_password_state.dart';

enum ObscureField { oldpass, newpass, confirmpass }

ChangePasswordState? change_password_reducer(
  ChangePasswordState? state,
  dynamic action,
) {
  if (action is CpLoader) {
    return loader(state!, action);
  }

  if (action == ObscureField.oldpass) {
    state!.oldpass = !state.oldpass;
    return state;
  }
  if (action == ObscureField.newpass) {
    state!.newpass = !state.newpass;
    return state;
  }
  if (action == ObscureField.confirmpass) {
    state!.confirmpass = !state.confirmpass;
    return state;
  }

  return state;
}

ChangePasswordState loader(ChangePasswordState state, CpLoader action) {
  state.cp_loader = !state.cp_loader;
  return state;
}

class CpLoader {}
