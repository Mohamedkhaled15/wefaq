import 'dart:convert';

ConsultantResponse consultantResponseFromJson(String str) =>
    ConsultantResponse.fromJson(json.decode(str));

String consultantResponseToJson(ConsultantResponse data) =>
    json.encode(data.toJson());

class ConsultantResponse {
  bool? result;
  List<ConsultantData>? data;
  Meta? meta;

  ConsultantResponse({this.result, this.data, this.meta});

  factory ConsultantResponse.fromJson(Map<String, dynamic> json) =>
      ConsultantResponse(
        result: json["result"],
        data: json["data"] == null
            ? null
            : List<ConsultantData>.from(
                json["data"].map((x) => ConsultantData.fromJson(x))),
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

class ConsultantData {
  int? id;
  int? userId;
  int? consultationCategoryId;
  String? title;
  String? bio;
  String? qualifications;
  int? yearsExperience;
  double? pricePerSession;
  String? currency;
  bool? isVerified;
  double? ratingAvg;
  int? ratingCount;
  int? totalSessions;
  ConsultantUser? user;
  CategoryData? category;

  ConsultantData({
    this.id,
    this.userId,
    this.consultationCategoryId,
    this.title,
    this.bio,
    this.qualifications,
    this.yearsExperience,
    this.pricePerSession,
    this.currency,
    this.isVerified,
    this.ratingAvg,
    this.ratingCount,
    this.totalSessions,
    this.user,
    this.category,
  });

  factory ConsultantData.fromJson(Map<String, dynamic> json) =>
      ConsultantData(
        id: json["id"],
        userId: json["user_id"],
        consultationCategoryId: json["consultation_category_id"],
        title: json["title"],
        bio: json["bio"],
        qualifications: json["qualifications"],
        yearsExperience: json["years_experience"],
        pricePerSession: json["price_per_session"]?.toDouble(),
        currency: json["currency"],
        isVerified: json["is_verified"],
        ratingAvg: json["rating_avg"]?.toDouble(),
        ratingCount: json["rating_count"],
        totalSessions: json["total_sessions"],
        user: json["user"] == null
            ? null
            : ConsultantUser.fromJson(json["user"]),
        category: json["category"] == null
            ? null
            : CategoryData.fromJson(json["category"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "consultation_category_id": consultationCategoryId,
        "title": title,
        "bio": bio,
        "qualifications": qualifications,
        "years_experience": yearsExperience,
        "price_per_session": pricePerSession,
        "currency": currency,
        "is_verified": isVerified,
        "rating_avg": ratingAvg,
        "rating_count": ratingCount,
        "total_sessions": totalSessions,
        "user": user?.toJson(),
        "category": category?.toJson(),
      };
}

class CategoryData {
  int? id;
  String? name;
  String? slug;
  String? icon;
  String? description;

  CategoryData({this.id, this.name, this.slug, this.icon, this.description});

  factory CategoryData.fromJson(Map<String, dynamic> json) => CategoryData(
        id: json["id"],
        name: json["name"],
        slug: json["slug"],
        icon: json["icon"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
        "icon": icon,
        "description": description,
      };
}

class ConsultantUser {
  int? id;
  String? firstName;
  String? lastName;
  String? photo;

  ConsultantUser({this.id, this.firstName, this.lastName, this.photo});

  factory ConsultantUser.fromJson(Map<String, dynamic> json) => ConsultantUser(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        photo: json["photo"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "photo": photo,
      };
}

class Meta {
  int? currentPage;
  int? lastPage;
  int? total;

  Meta({this.currentPage, this.lastPage, this.total});

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "last_page": lastPage,
        "total": total,
      };
}
