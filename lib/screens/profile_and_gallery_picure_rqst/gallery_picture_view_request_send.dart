import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/models_response/others/common_response.dart';
import 'package:wesall_app/redux/app/app_state.dart';
import 'package:wesall_app/redux/libs/helpers/show_message_state.dart';
import 'package:wesall_app/screens/account/account_middleware.dart';

import '../../repository/public_profile_and_gallery_view_request_repository.dart';

ThunkAction<AppState> sendGalleryPictureViewRequestAction({required int id}) {
  return (Store<AppState> store) async {
    try {
      CommonResponse data = await ProfileAndGalleryViewRequestRepository()
          .postGalleryPictureViewRequest(id: id);
      final loadingContext =
          store.state.publicProfileState!.galleryLoadingContext;
      if (loadingContext.mounted) Navigator.pop(loadingContext);
      if (data.result == true) {
        store.dispatch(accountMiddleware());

        store.dispatch(
          ShowMessageAction(msg: data.message, color: MyTheme.success),
        );
      } else {
        store.dispatch(
          ShowMessageAction(msg: data.message, color: MyTheme.failure),
        );
      }
    } catch (e) {
      //print(e.toString());
    }
  };
}
