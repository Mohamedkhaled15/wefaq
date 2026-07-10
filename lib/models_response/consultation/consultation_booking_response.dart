import 'dart:convert';
import 'consultant_response.dart';

ConsultationBookingResponse consultationBookingResponseFromJson(String str) =>
    ConsultationBookingResponse.fromJson(json.decode(str));

String consultationBookingResponseToJson(ConsultationBookingResponse data) =>
    json.encode(data.toJson());

BookingListResponse bookingListResponseFromJson(String str) =>
    BookingListResponse.fromJson(json.decode(str));

String bookingListResponseToJson(BookingListResponse data) =>
    json.encode(data.toJson());

class ConsultationBookingResponse {
  bool? result;
  String? message;
  BookingData? data;

  ConsultationBookingResponse({this.result, this.message, this.data});

  factory ConsultationBookingResponse.fromJson(Map<String, dynamic> json) =>
      ConsultationBookingResponse(
        result: json["result"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : BookingData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "result": result,
        "message": message,
        "data": data?.toJson(),
      };
}

class BookingListResponse {
  bool? result;
  List<BookingData>? data;
  Meta? meta;

  BookingListResponse({this.result, this.data, this.meta});

  factory BookingListResponse.fromJson(Map<String, dynamic> json) =>
      BookingListResponse(
        result: json["result"],
        data: json["data"] == null
            ? null
            : List<BookingData>.from(
                json["data"].map((x) => BookingData.fromJson(x))),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
      );

  Map<String, dynamic> toJson() => {
        "result": result,
        "data": data == null
            ? null
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "meta": meta?.toJson(),
      };
}

class BookingData {
  int? id;
  int? userId;
  int? consultantId;
  String? bookingCode;
  String? type;
  String? status;
  String? sessionDate;
  String? sessionTime;
  String? problemDescription;
  double? amount;
  String? currency;
  String? paymentStatus;
  String? meetingLink;
  ConsultantUser? consultant;
  CategoryData? category;
  List<MessageData>? messages;
  ReviewData? review;

  BookingData({
    this.id,
    this.userId,
    this.consultantId,
    this.bookingCode,
    this.type,
    this.status,
    this.sessionDate,
    this.sessionTime,
    this.problemDescription,
    this.amount,
    this.currency,
    this.paymentStatus,
    this.meetingLink,
    this.consultant,
    this.category,
    this.messages,
    this.review,
  });

  factory BookingData.fromJson(Map<String, dynamic> json) => BookingData(
        id: json["id"],
        userId: json["user_id"],
        consultantId: json["consultant_id"],
        bookingCode: json["booking_code"],
        type: json["type"],
        status: json["status"],
        sessionDate: json["session_date"],
        sessionTime: json["session_time"],
        problemDescription: json["problem_description"],
        amount: json["amount"]?.toDouble(),
        currency: json["currency"],
        paymentStatus: json["payment_status"],
        meetingLink: json["meeting_link"],
        consultant: json["consultant"] == null
            ? null
            : ConsultantUser.fromJson(json["consultant"]),
        category: json["category"] == null
            ? null
            : CategoryData.fromJson(json["category"]),
        messages: json["messages"] == null
            ? null
            : List<MessageData>.from(
                json["messages"].map((x) => MessageData.fromJson(x))),
        review: json["review"] == null
            ? null
            : ReviewData.fromJson(json["review"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "consultant_id": consultantId,
        "booking_code": bookingCode,
        "type": type,
        "status": status,
        "session_date": sessionDate,
        "session_time": sessionTime,
        "problem_description": problemDescription,
        "amount": amount,
        "currency": currency,
        "payment_status": paymentStatus,
        "meeting_link": meetingLink,
        "consultant": consultant?.toJson(),
        "category": category?.toJson(),
        "messages": messages?.map((x) => x.toJson()).toList(),
        "review": review?.toJson(),
      };
}

class MessageData {
  int? id;
  int? senderId;
  String? message;
  String? attachment;
  String? createdAt;
  String? seenAt;
  ConsultantUser? sender;

  MessageData({
    this.id,
    this.senderId,
    this.message,
    this.attachment,
    this.createdAt,
    this.seenAt,
    this.sender,
  });

  factory MessageData.fromJson(Map<String, dynamic> json) => MessageData(
        id: json["id"],
        senderId: json["sender_id"],
        message: json["message"],
        attachment: json["attachment"],
        createdAt: json["created_at"],
        seenAt: json["seen_at"],
        sender: json["sender"] == null
            ? null
            : ConsultantUser.fromJson(json["sender"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sender_id": senderId,
        "message": message,
        "attachment": attachment,
        "created_at": createdAt,
        "seen_at": seenAt,
        "sender": sender?.toJson(),
      };
}

class ReviewData {
  int? id;
  int? rating;
  String? review;

  ReviewData({this.id, this.rating, this.review});

  factory ReviewData.fromJson(Map<String, dynamic> json) => ReviewData(
        id: json["id"],
        rating: json["rating"],
        review: json["review"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "rating": rating,
        "review": review,
      };
}
