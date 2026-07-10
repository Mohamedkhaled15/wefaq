// To parse this JSON data, do
//
//     final familyGetResponse = familyGetResponseFromJson(jsonString);

import 'dart:convert';

FamilyGetResponse familyGetResponseFromJson(String str) =>
    FamilyGetResponse.fromJson(json.decode(str));

String familyGetResponseToJson(FamilyGetResponse data) =>
    json.encode(data.toJson());

class FamilyGetResponse {
  FamilyGetResponse({this.data, this.result, this.message});

  FamilyData? data;
  bool? result;

  String? message;

  factory FamilyGetResponse.fromJson(Map<String, dynamic> json) =>
      FamilyGetResponse(
        data: json["data"] == null ? null : FamilyData.fromJson(json["data"]),
        result: json["result"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "result": result,
        "message": message,
      };
}

class FamilyData {
  FamilyData({
    this.father,
    this.fatherOccupation,
    this.mother,
    this.motherOccupation,
    this.sibling,
    this.noOfBrothers,
    this.noOfSisters,
    this.aboutParents,
    this.aboutSiblings,
    this.aboutRelatives,
  });

  String? father;
  String? fatherOccupation;
  String? mother;
  String? motherOccupation;
  String? sibling;
  String? noOfBrothers;
  String? noOfSisters;
  String? aboutParents;
  String? aboutSiblings;
  String? aboutRelatives;

  factory FamilyData.fromJson(Map<String, dynamic> json) => FamilyData(
        father: json["father"],
        fatherOccupation: json["father_occupation"],
        mother: json["mother"],
        motherOccupation: json["mother_occupation"],
        sibling: json["sibling"],
        noOfBrothers: json["no_of_brothers"],
        noOfSisters: json["no_of_sisters"],
        aboutParents: json["about_parents"],
        aboutSiblings: json["about_siblings"],
        aboutRelatives: json["about_relatives"],
      );

  Map<String, dynamic> toJson() => {
        "father": father,
        "father_occupation": fatherOccupation,
        "mother": mother,
        "mother_occupation": motherOccupation,
        "sibling": sibling,
        "no_of_brothers": noOfBrothers,
        "no_of_sisters": noOfSisters,
        "about_parents": aboutParents,
        "about_siblings": aboutSiblings,
        "about_relatives": aboutRelatives,
      };
}
