import '../../models_response/consultation/consultant_response.dart';
import '../../models_response/consultation/consultation_booking_response.dart';
import '../../models_response/others/common_response.dart';

class ConsultantsStoreAction {
  ConsultantResponse? payload;
  ConsultantsStoreAction({this.payload});
}

class ConsultantsFailureAction {
  String? error;
  ConsultantsFailureAction({this.error});
}

class CategoriesStoreAction {
  List<CategoryData>? payload;
  CategoriesStoreAction({this.payload});
}

class ConsultantDetailStoreAction {
  ConsultantData? payload;
  ConsultantDetailStoreAction({this.payload});
}

class MyBookingsStoreAction {
  BookingListResponse? payload;
  MyBookingsStoreAction({this.payload});
}

class MyBookingsFailureAction {
  String? error;
  MyBookingsFailureAction({this.error});
}

class BookingStoreAction {
  ConsultationBookingResponse? payload;
  BookingStoreAction({this.payload});
}

class BookingDetailStoreAction {
  ConsultationBookingResponse? payload;
  BookingDetailStoreAction({this.payload});
}

class BookingCancelSuccessAction {
  int? bookingId;
  BookingCancelSuccessAction({this.bookingId});
}

class ReviewStoreAction {
  CommonResponse? payload;
  ReviewStoreAction({this.payload});
}

class MessagesStoreAction {
  List<MessageData>? payload;
  MessagesStoreAction({this.payload});
}

class SendMessageStoreAction {
  MessageData? payload;
  SendMessageStoreAction({this.payload});
}
