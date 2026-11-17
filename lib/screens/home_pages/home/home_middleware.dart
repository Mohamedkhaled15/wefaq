import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/repository/home_repository.dart';
import 'package:wesall_app/screens/home_pages/home/home_action.dart';

ThunkAction<AppState> homeMiddleware() {
  return (Store<AppState> store) async {
    store.dispatch(HomeFetchingAction());

    try {
      var data = await HomeRepository().fetchHome();

      store.dispatch(HomeStoreAction(payload: data));
    } catch (e) {
      store.dispatch(HomeFailureAction(error: e.toString()));
      debugPrint("Error in Home Middleware: ${e.toString()}");
    }
  };
}
