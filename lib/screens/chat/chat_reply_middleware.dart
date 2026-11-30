import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/repository/chat_repository.dart';
import 'package:wesall_app/screens/chat/chat_details_middleware.dart';
import 'package:wesall_app/screens/chat/chat_middleware.dart';

ThunkAction<AppState> chatReplyMiddleware({
  int? id,
  String? text,
  dynamic attachment,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await ChatRepository().postChatReply(
        id: id,
        attachment: attachment,
        text: text,
      );

      if (data.result == true) {
        store.dispatch(chatDetailsMiddleware(chatId: id));
        store.dispatch(chatMiddleware());
      }
    } catch (e) {
      debugPrint(e.toString());
      return;
    }
  };
}
