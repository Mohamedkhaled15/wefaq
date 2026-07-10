import '../../models_response/consultation/consultant_response.dart';
import '../../models_response/consultation/consultation_booking_response.dart';

class ConsultationState {
  bool? isFetching;
  bool? isBooking;
  bool? isSendingMessage;
  List<ConsultantData>? consultants;
  List<CategoryData>? categories;
  List<BookingData>? myBookings;
  ConsultantData? selectedConsultant;
  BookingData? selectedBooking;
  List<MessageData>? messages;
  String? error;

  ConsultationState({
    this.isFetching,
    this.isBooking,
    this.isSendingMessage,
    this.consultants,
    this.categories,
    this.myBookings,
    this.selectedConsultant,
    this.selectedBooking,
    this.messages,
    this.error,
  });

  ConsultationState.initialState()
      : isFetching = false,
        isBooking = false,
        isSendingMessage = false,
        consultants = [],
        categories = [],
        myBookings = [],
        messages = [],
        error = '';
}
