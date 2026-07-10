import '../../enums/enums.dart';
import 'consultation_action.dart';
import 'consultation_state.dart';

ConsultationState? consultationReducer(ConsultationState? state, dynamic action) {
  if (action is ConsultantsStoreAction) {
    state!.isFetching = false;
    state.consultants = action.payload!.data;
    return state;
  }

  if (action is ConsultantsFailureAction) {
    state!.error = action.error;
    state.isFetching = false;
    return state;
  }

  if (action is CategoriesStoreAction) {
    state!.categories = action.payload;
    return state;
  }

  if (action is ConsultantDetailStoreAction) {
    state!.selectedConsultant = action.payload;
    return state;
  }

  if (action is MyBookingsStoreAction) {
    state!.myBookings = action.payload!.data;
    state.isFetching = false;
    return state;
  }

  if (action is MyBookingsFailureAction) {
    state!.error = action.error;
    state.isFetching = false;
    return state;
  }

  if (action is BookingStoreAction) {
    state!.isBooking = false;
    return state;
  }

  if (action is BookingDetailStoreAction) {
    state!.selectedBooking = action.payload!.data;
    return state;
  }

  if (action is MessagesStoreAction) {
    state!.messages = action.payload;
    return state;
  }

  if (action is SendMessageStoreAction) {
    state!.messages = [...?state.messages, action.payload!];
    state.isSendingMessage = false;
    return state;
  }

  if (action is BookingCancelSuccessAction) {
    state!.myBookings = state.myBookings
        ?.map((b) {
          if (b.id == action.bookingId) {
            b.status = 'cancelled';
          }
          return b;
        })
        .toList();
    return state;
  }

  if (action == Reset.consultation) {
    state = ConsultationState.initialState();
    return state;
  }

  return state;
}
