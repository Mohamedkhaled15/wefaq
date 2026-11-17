import 'package:wesall_app/core/ui/flutter_cupertino.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/redux/libs/auth/auth_reducer.dart';
import 'package:wesall_app/repository/auth_repository.dart';

ThunkAction<AppState> authMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await AuthRepository().getAuthData();
      store.dispatch(AuthData(data));
    } catch (e) {
      debugPrint(e.toString());
      return;
    }
  };
}
