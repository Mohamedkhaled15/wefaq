import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';

import '../../const/my_theme.dart';
import '../../redux/app/app_state.dart';
import '../../redux/libs/helpers/show_message_state.dart';
import '../../repository/consultation_repository.dart';
import 'consultation_action.dart';

ThunkAction<AppState> getConsultantsMiddleware({
  int? categoryId,
  String? search,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().fetchConsultants(
        categoryId: categoryId,
        search: search,
      );
      store.dispatch(ConsultantsStoreAction(payload: data));
    } catch (e) {
      store.dispatch(ConsultantsFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> getConsultantCategoriesMiddleware() {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().fetchConsultantCategories();
      store.dispatch(CategoriesStoreAction(payload: data));
    } catch (e) {
      store.dispatch(ConsultantsFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> getConsultantDetailMiddleware(int id) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().fetchConsultantDetails(id);
      store.dispatch(ConsultantDetailStoreAction(payload: data));
    } catch (e) {
      store.dispatch(ConsultantsFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> getMyConsultationsMiddleware({String? status}) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().fetchMyConsultations(
        status: status,
      );
      store.dispatch(MyBookingsStoreAction(payload: data));
    } catch (e) {
      store.dispatch(MyBookingsFailureAction(error: e.toString()));
    }
  };
}

ThunkAction<AppState> bookSessionMiddleware({
  required int consultantId,
  required String type,
  required String sessionDate,
  required String sessionTime,
  required String problemDescription,
  String? notes,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().bookSession(
        consultantId: consultantId,
        type: type,
        sessionDate: sessionDate,
        sessionTime: sessionTime,
        problemDescription: problemDescription,
        notes: notes,
      );

      store.dispatch(BookingStoreAction(payload: data));

      if (data.result == true) {
        store.dispatch(
          ShowMessageAction(
            msg: data.message ?? 'تم الحجز بنجاح',
            color: MyTheme.success,
          ),
        );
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

ThunkAction<AppState> getBookingDetailMiddleware(int id) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().fetchBookingDetails(id);
      store.dispatch(BookingDetailStoreAction(payload: data));
      if (data.data?.messages != null) {
        store.dispatch(MessagesStoreAction(payload: data.data!.messages));
      }
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}

ThunkAction<AppState> getMessagesMiddleware(int bookingId) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().fetchMessages(bookingId);
      store.dispatch(MessagesStoreAction(payload: data));
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}

ThunkAction<AppState> sendConsultationMessageMiddleware({
  required int bookingId,
  required String message,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().sendMessage(
        bookingId: bookingId,
        message: message,
      );

      if (data.result == true) {
        store.dispatch(getMessagesMiddleware(bookingId));
      }
    } catch (e) {
      store.dispatch(
        ShowMessageAction(msg: e.toString(), color: MyTheme.failure),
      );
    }
  };
}

ThunkAction<AppState> cancelConsultationMiddleware(int bookingId) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().cancelBooking(bookingId);

      if (data.result == true) {
        store.dispatch(BookingCancelSuccessAction(bookingId: bookingId));
        store.dispatch(
          ShowMessageAction(msg: 'تم إلغاء الاستشارة', color: MyTheme.success),
        );
        store.dispatch(getMyConsultationsMiddleware());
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

ThunkAction<AppState> submitReviewMiddleware({
  required int bookingId,
  required int rating,
  String? review,
}) {
  return (Store<AppState> store) async {
    try {
      var data = await ConsultationRepository().submitReview(
        bookingId: bookingId,
        rating: rating,
        review: review,
      );

      if (data.result == true) {
        store.dispatch(ReviewStoreAction(payload: data));
        store.dispatch(
          ShowMessageAction(msg: 'تم إضافة التقييم', color: MyTheme.success),
        );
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
