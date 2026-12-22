import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/member_interaction.dart';

/// JSON mapping for `GET member/member-info/{userId}`.
class MemberInteractionModel extends MemberInteraction {
  const MemberInteractionModel({
    super.interestStatus,
    super.shortlistStatus,
    super.reportStatus,
    super.profileViewRequestStatus,
    super.galleryViewRequestStatus,
  });

  factory MemberInteractionModel.fromJson(Map<String, dynamic> json) {
    return MemberInteractionModel(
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
    );
  }

  MemberInteraction toEntity() => MemberInteraction(
    interestStatus: interestStatus,
    shortlistStatus: shortlistStatus,
    reportStatus: reportStatus,
    profileViewRequestStatus: profileViewRequestStatus,
    galleryViewRequestStatus: galleryViewRequestStatus,
  );
}
