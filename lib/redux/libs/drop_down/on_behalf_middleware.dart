import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/repository/drop_down_repository.dart';
import 'package:wesall_app/screens/auth/signup/signup_action.dart';

ThunkAction<AppState> fetchOnbehalfMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await DropDownRepository().fetchOnBehalf();

      store.dispatch(SignupStoreOnBehalfAction(payload: data));
    } catch (e) {
      debugPrint(e.toString());
      return;
    }
  };
}
