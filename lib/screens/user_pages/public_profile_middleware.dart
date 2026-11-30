import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/repository/public_profile_repository.dart';
import 'package:wesall_app/screens/user_pages/public_profile_action.dart';

ThunkAction<AppState> publicProfileMiddleware({required int userId}) {
  return (Store<AppState> store) async {
    try {
      var data = await PublicProfileRepository().fetchPublicProfile(
        userId: userId,
      );

      store.dispatch(PublicProfileStoreAction(data: data.data));
    } catch (e) {
      debugPrint(e.toString());
      store.dispatch(PublicProfileFailureAction(error: e.toString()));
    }
  };
}
