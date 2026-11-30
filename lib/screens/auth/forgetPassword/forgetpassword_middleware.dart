import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/helpers/navigator_push.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/repository/auth_repository.dart';
import 'package:wesall_app/screens/auth/new_password.dart';

import '../../../redux/libs/helpers/show_message_state.dart';
import 'forgetpassword_action.dart';

ThunkAction<AppState> forgetPasswordMiddleware({
  email,
  send_by,
  bool isResend = false,
  context,
}) {
  return (Store<AppState> store) async {
    store.dispatch(FpLoader());

    try {
      var data = await AuthRepository().forgetPassword(
        email: email,
        send_by: send_by,
      );

      if (data.result) {
        store.dispatch(
          ShowMessageAction(msg: data.message, color: MyTheme.success),
        );
        if (!isResend) {
          NavigatorPush.push(
            context,
            NewPassword(sendBy: send_by, emailOrPhone: email),
          );
        }
      } else {
        store.dispatch(
          ShowMessageAction(msg: data.message, color: MyTheme.failure),
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    store.dispatch(FpLoader());
  };
}
