import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';

import '../../const/my_theme.dart';
import '../../redux/app/app_state.dart';
import '../../redux/libs/helpers/show_message_state.dart';
import '../../repository/guardian_repository.dart';
import 'guardian_action.dart';

ThunkAction<AppState> getMyGuardianMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().fetchMyGuardian();
      store.dispatch(MyGuardianStoreAction(payload: data.data));
    } catch (e) {
      store.dispatch(GuardianFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> getWardsMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().fetchWards();
      store.dispatch(WardsStoreAction(payload: data.data));
    } catch (e) {
      store.dispatch(GuardianFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> getRequestsMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().fetchRequests();
      store.dispatch(RequestsStoreAction(payload: data.data));
    } catch (e) {
      store.dispatch(GuardianFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> getMyRequestsMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().fetchMyRequests();
      store.dispatch(MyRequestsStoreAction(payload: data.data));
    } catch (e) {
      store.dispatch(GuardianFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> sendGuardianRequestMiddleware({
  required int guardianId,
  String? relation,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().sendRequest(
        guardianId: guardianId,
        relation: relation,
      );

      if (data.result == true) {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'تم إرسال الطلب بنجاح',
            color: MyTheme.success,
          ),
        );
        store.dispatch(getMyRequestsMiddleware());
      } else {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'حدث خطأ',
            color: MyTheme.failure,
          ),
        );
      }
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}

ThunkAction<AppState> respondToRequestMiddleware({
  required int requestId,
  required String status,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().respondToRequest(
        requestId: requestId,
        status: status,
      );

      if (data.result == true) {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'تم الرد على الطلب',
            color: MyTheme.success,
          ),
        );
        store.dispatch(getRequestsMiddleware());
        store.dispatch(getMyGuardianMiddleware());
      } else {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'حدث خطأ',
            color: MyTheme.failure,
          ),
        );
      }
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}

ThunkAction<AppState> removeGuardianMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().removeGuardian();

      if (data.result == true) {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'تم إزالة الوصي بنجاح',
            color: MyTheme.success,
          ),
        );
        store.dispatch(getMyGuardianMiddleware());
      } else {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'حدث خطأ',
            color: MyTheme.failure,
          ),
        );
      }
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}

ThunkAction<AppState> cancelRequestMiddleware(int id) {
  return (Store<AppState> store) async {
    try {
      var data = await GuardianRepository().cancelRequest(id);

      if (data.result == true) {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'تم إلغاء الطلب',
            color: MyTheme.success,
          ),
        );
        store.dispatch(getMyRequestsMiddleware());
      } else {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'حدث خطأ',
            color: MyTheme.failure,
          ),
        );
      }
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}
