import 'dart:convert';

GuardianResponse guardianResponseFromJson(String str) =>
    GuardianResponse.fromJson(json.decode(str));

String guardianResponseToJson(GuardianResponse data) =>
    json.encode(data.toJson());

GuardianListResponse guardianListResponseFromJson(String str) =>
    GuardianListResponse.fromJson(json.decode(str));

String guardianListResponseToJson(GuardianListResponse data) =>
    json.encode(data.toJson());

class GuardianResponse {
  bool? result;
  GuardianUserData? data;

  GuardianResponse({this.result, this.data});

  factory GuardianResponse.fromJson(Map<String, dynamic> json) =>
      GuardianResponse(
        result: json["result"],
        data: json["data"] == null
            ? null
            : GuardianUserData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "result": result,
        "data": data?.toJson(),
      };
}

class GuardianListResponse {
  bool? result;
  List<GuardianUserData>? data;

  GuardianListResponse({this.result, this.data});

  factory GuardianListResponse.fromJson(Map<String, dynamic> json) =>
      GuardianListResponse(
        result: json["result"],
        data: json["data"] == null
            ? null
            : List<GuardianUserData>.from(
                json["data"].map((x) => GuardianUserData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "result": result,
        "data": data == null
            ? null
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class GuardianUserData {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? photo;
  String? relation;
  String? status;
  GuardianUserData? requester;
  GuardianUserData? guardian;
  String? createdAt;

  GuardianUserData({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.photo,
    this.relation,
    this.status,
    this.requester,
    this.guardian,
    this.createdAt,
  });

  factory GuardianUserData.fromJson(Map<String, dynamic> json) =>
      GuardianUserData(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        email: json["email"],
        phone: json["phone"],
        photo: json["photo"],
        relation: json["relation"],
        status: json["status"],
        requester: json["requester"] == null
            ? null
            : GuardianUserData.fromJson(json["requester"]),
        guardian: json["guardian"] == null
            ? null
            : GuardianUserData.fromJson(json["guardian"]),
        createdAt: json["created_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "phone": phone,
        "photo": photo,
        "relation": relation,
        "status": status,
        "requester": requester?.toJson(),
        "guardian": guardian?.toJson(),
        "created_at": createdAt,
      };
}
