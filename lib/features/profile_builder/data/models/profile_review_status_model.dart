import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_review_status.dart';

/// JSON mapping for `GET member/profile/status` and the submit response.
class ProfileReviewStatusModel extends ProfileReviewStatus {
  const ProfileReviewStatusModel({
    required super.status,
    super.completionPercent,
    super.submittedAt,
    super.reviewedAt,
    super.rejectionReason,
    super.canEdit,
  });

  factory ProfileReviewStatusModel.fromJson(Map<String, dynamic> json) {
    return ProfileReviewStatusModel(
      status: ProfileDraftStatus.fromCode(
        json.getString(['status', 'profile_status']),
      ),
      completionPercent: json.getInt([
        'completion_percent',
        'completionPercent',
      ]),
      submittedAt: json.getNullableDateTime(['submitted_at', 'submittedAt']),
      reviewedAt: json.getNullableDateTime(['reviewed_at', 'reviewedAt']),
      rejectionReason: json.getNullableString([
        'rejection_reason',
        'rejectionReason',
      ]),
      canEdit: json.getBool(['can_edit', 'canEdit'], defaultValue: true),
    );
  }

  ProfileReviewStatus toEntity() => ProfileReviewStatus(
    status: status,
    completionPercent: completionPercent,
    submittedAt: submittedAt,
    reviewedAt: reviewedAt,
    rejectionReason: rejectionReason,
    canEdit: canEdit,
  );
}
