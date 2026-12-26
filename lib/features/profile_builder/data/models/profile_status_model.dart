import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_status_info.dart';

/// Safe parser for `GET /member/profile/status`.
///
/// The wire shape is not documented in the repository, so every plausible key
/// is tried and unknown values degrade to the local draft status.
class ProfileStatusModel extends ProfileStatusInfo {
  const ProfileStatusModel({
    super.status,
    super.completion,
    super.rejectionReason,
    super.submittedAt,
    super.reviewedAt,
    super.rawStatus,
  });

  static const List<String> _statusKeys = [
    'profile_status',
    'profileStatus',
    'status',
    'review_status',
    'reviewStatus',
    'state',
    'approval_status',
    'approvalStatus',
    'profile_state',
    'profileState',
    'profile_status_code',
  ];

  static const List<String> _completionKeys = [
    'completion',
    'completion_percentage',
    'completionPercentage',
    'completion_percent',
    'completionPercent',
    'profile_completion',
    'profileCompletion',
    'profile_completion_percentage',
    'progress',
    'percentage',
  ];

  static const List<String> _completionFlagKeys = [
    'is_completed',
    'isCompleted',
    'profile_completed',
    'profileCompleted',
    'completed',
  ];

  static const List<String> _reasonKeys = [
    'rejection_reason',
    'rejectionReason',
    'reject_reason',
    'rejectReason',
    'admin_note',
    'adminNote',
    'admin_remarks',
    'admin_remarks_note',
    'review_note',
    'reviewNote',
    'remarks',
    'reason',
    'note',
  ];

  static const List<String> _submittedKeys = [
    'submitted_at',
    'submittedAt',
    'sent_at',
    'sentAt',
    'submitted_date',
    'submittedDate',
  ];

  static const List<String> _reviewedKeys = [
    'reviewed_at',
    'reviewedAt',
    'decided_at',
    'decidedAt',
    'approved_at',
    'approvedAt',
    'rejected_at',
    'rejectedAt',
    'updated_at',
    'updatedAt',
  ];

  factory ProfileStatusModel.fromJson(Map<String, dynamic> json) {
    // Some payloads nest the review object (`review`, `approval`, …) and some
    // expose a `profile_status` object instead of a plain string.
    final nestedReview = json.getMap([
      'review',
      'approval',
      'verification',
      'profile_status',
      'profileStatus',
    ]);

    var rawStatus = _readStatus(json);
    if (rawStatus.isEmpty) {
      rawStatus = nestedReview == null ? '' : _readStatus(nestedReview);
    }

    final rawCompletion = json.getDouble(_completionKeys, defaultValue: -1);
    final completedFlag = json.getBool(
      _completionFlagKeys,
      defaultValue:
          nestedReview?.getBool(_completionFlagKeys, defaultValue: false) ??
          false,
    );

    final int completion;
    if (rawCompletion >= 0) {
      // Accept both ratios (0.0 – 1.0) and percentages (0 – 100).
      completion = (rawCompletion <= 1 ? rawCompletion * 100 : rawCompletion)
          .round()
          .clamp(0, 100);
    } else {
      completion = completedFlag ? 100 : 0;
    }

    final rejectionReason =
        json.getNullableString(_reasonKeys) ??
        nestedReview?.getNullableString(_reasonKeys) ??
        '';

    return ProfileStatusModel(
      status: ProfileDraftStatus.fromCode(rawStatus),
      completion: completion,
      rejectionReason: rejectionReason,
      submittedAt:
          json.getNullableDateTime(_submittedKeys) ??
          nestedReview?.getNullableDateTime(_submittedKeys),
      reviewedAt:
          json.getNullableDateTime(_reviewedKeys) ??
          nestedReview?.getNullableDateTime(_reviewedKeys),
      rawStatus: rawStatus,
    );
  }

  ProfileStatusInfo toEntity() => ProfileStatusInfo(
    status: status,
    completion: completion,
    rejectionReason: rejectionReason,
    submittedAt: submittedAt,
    reviewedAt: reviewedAt,
    rawStatus: rawStatus,
  );

  /// Reads a status string and never stringifies a nested status object.
  static String _readStatus(Map<String, dynamic> json) {
    for (final key in _statusKeys) {
      final value = json[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
      if (value is num) return value.toString();
    }
    return '';
  }

  static ProfileStatusModel demo() {
    return const ProfileStatusModel(
      status: ProfileDraftStatus.underReview,
      completion: 82,
      rawStatus: 'under_review',
    );
  }
}
