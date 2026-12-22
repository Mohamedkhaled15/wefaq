import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/member_card.dart';

/// JSON mapping for a member card used by the home, new-members and shortlist
/// endpoints (`MemberData` in the legacy API).
class MemberCardModel extends MemberCard {
  const MemberCardModel({
    required super.userId,
    super.code,
    super.membership,
    super.name,
    super.photo,
    super.age,
    super.country,
    super.height,
    super.maritalStatus,
    super.religion,
    super.caste,
    super.motherTongue,
    super.interestStatus,
    super.shortlistStatus,
    super.reportStatus,
    super.profileViewRequestStatus,
    super.galleryViewRequestStatus,
    super.expressInterest,
    super.packageUpdateAlert,
    super.matchPercent,
  });

  factory MemberCardModel.fromJson(Map<String, dynamic> json) {
    final rawMembership = json['membership'];

    return MemberCardModel(
      userId: json.getInt(['user_id', 'userId', 'id']),
      code: json.getString(['code']),
      membership:
          rawMembership is num
              ? rawMembership.toInt()
              : (int.tryParse('${rawMembership ?? ''}'.trim()) ?? 0),
      name: json.getString(['name']),
      photo: json.getString(['photo']),
      age: json.getInt(['age']),
      country: json.getString(['country']),
      height: json.getString(['height']),
      maritalStatus: json.getString(['marital_status', 'maritial_status']),
      religion: json.getString(['religion']),
      caste: json.getString(['caste']),
      motherTongue: json.getString(['mother_tongue', 'mothere_tongue']),
      interestStatus: json.getString(['interest_status']),
      shortlistStatus: json.getInt(['shortlist_status']),
      reportStatus: json.getBool(['report_status']),
      profileViewRequestStatus: json.getBool([
        'profile_view_resquest_status',
        'profile_view_request_status',
      ]),
      galleryViewRequestStatus: json.getBool([
        'gallery_view_resquest_status',
        'gallery_view_request_status',
      ]),
      expressInterest: json.getBool(['express_interest']),
      packageUpdateAlert: json.getBool(['package_update_alert']),
      matchPercent: json.getInt(['match_percentage', 'match_percent']),
    );
  }

  MemberCard toEntity() => MemberCard(
    userId: userId,
    code: code,
    membership: membership,
    name: name,
    photo: photo,
    age: age,
    country: country,
    height: height,
    maritalStatus: maritalStatus,
    religion: religion,
    caste: caste,
    motherTongue: motherTongue,
    interestStatus: interestStatus,
    shortlistStatus: shortlistStatus,
    reportStatus: reportStatus,
    profileViewRequestStatus: profileViewRequestStatus,
    galleryViewRequestStatus: galleryViewRequestStatus,
    expressInterest: expressInterest,
    packageUpdateAlert: packageUpdateAlert,
    matchPercent: matchPercent,
  );
}
