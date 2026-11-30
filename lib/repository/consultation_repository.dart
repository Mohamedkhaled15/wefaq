import 'dart:convert';
import 'package:http/http.dart' as http;

import '../app_config.dart';
import '../helpers/main_helpers.dart';
import '../models_response/others/common_response.dart';
import '../models_response/consultation/consultant_response.dart';
import '../models_response/consultation/consultation_booking_response.dart';

class ConsultationRepository {
  Future<ConsultantResponse> fetchConsultants({
    int? categoryId,
    String? search,
    int page = 1,
    int perPage = 20,
  }) async {
    var queryParams = "?page=$page&per_page=$perPage";
    if (categoryId != null) queryParams += "&category_id=$categoryId";
    if (search != null) queryParams += "&search=$search";

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/consultants$queryParams"),
      headers: {"Accept": "application/json"},
    );

    return consultantResponseFromJson(response.body);
  }

  Future<List<CategoryData>> fetchConsultantCategories() async {
    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/consultation-categories"),
      headers: {"Accept": "application/json"},
    );

    var json = jsonDecode(response.body);
    return (json['data'] as List).map((e) => CategoryData.fromJson(e)).toList();
  }

  Future<ConsultantData> fetchConsultantDetails(int id) async {
    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/consultants/$id"),
      headers: {"Accept": "application/json"},
    );

    var json = jsonDecode(response.body);
    return ConsultantData.fromJson(json["data"]);
  }

  Future<ConsultationBookingResponse> bookSession({
    required int consultantId,
    required String type,
    required String sessionDate,
    required String sessionTime,
    required String problemDescription,
    String? notes,
  }) async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse("${AppConfig.BASE_URL}/consultants/$consultantId/book"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: {
        "type": type,
        "session_date": sessionDate,
        "session_time": sessionTime,
        "problem_description": problemDescription,
        if (notes != null) "notes": notes,
      },
    );

    return consultationBookingResponseFromJson(response.body);
  }

  Future<BookingListResponse> fetchMyConsultations({
    String? status,
    int page = 1,
  }) async {
    var accessToken = getToken;
    var queryParams = "?page=$page";
    if (status != null) queryParams += "&status=$status";

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/member/my-consultations$queryParams"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return bookingListResponseFromJson(response.body);
  }

  Future<ConsultationBookingResponse> fetchBookingDetails(int id) async {
    var accessToken = getToken;

    var response = await http.get(
      Uri.parse("${AppConfig.BASE_URL}/member/consultations/$id"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return consultationBookingResponseFromJson(response.body);
  }

  Future<List<MessageData>> fetchMessages(int bookingId) async {
    var accessToken = getToken;

    var response = await http.get(
      Uri.parse(
        "${AppConfig.BASE_URL}/member/consultations/$bookingId/messages",
      ),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    var json = jsonDecode(response.body);
    return (json['data'] as List).map((e) => MessageData.fromJson(e)).toList();
  }

  Future<CommonResponse> sendMessage({
    required int bookingId,
    required String message,
  }) async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse(
        "${AppConfig.BASE_URL}/member/consultations/$bookingId/message",
      ),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: jsonEncode({"message": message}),
    );

    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> cancelBooking(int bookingId) async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse("${AppConfig.BASE_URL}/member/consultations/$bookingId/cancel"),
      headers: {
        "Accept": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> submitReview({
    required int bookingId,
    required int rating,
    String? review,
  }) async {
    var accessToken = getToken;

    var response = await http.post(
      Uri.parse("${AppConfig.BASE_URL}/member/consultations/$bookingId/review"),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: jsonEncode({
        "rating": rating,
        if (review != null) "review": review,
      }),
    );

    return commonResponseFromJson(response.body);
  }
}
