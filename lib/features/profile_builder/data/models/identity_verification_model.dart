import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/identity_verification.dart';

/// Safe parser for `GET /identity-verification/status`.
class IdentityVerificationModel extends IdentityVerificationInfo {
  const IdentityVerificationModel({
    super.status,
    super.rejectionReason,
    super.submittedAt,
    super.reviewedAt,
    super.rawStatus,
  });

  static const List<String> _statusKeys = [
    'status',
    'verification_status',
    'verificationStatus',
    'identity_status',
    'identityStatus',
    'identity_verification_status',
    'state',
    'review_status',
    'reviewStatus',
    'approval_status',
  ];

  static const List<String> _reasonKeys = [
    'rejection_reason',
    'rejectionReason',
    'reject_reason',
    'rejectReason',
    'admin_note',
    'adminNote',
    'admin_remarks',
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

  factory IdentityVerificationModel.fromJson(Map<String, dynamic> json) {
    final nested = json.getMap([
      'identity_verification',
      'identityVerification',
      'verification',
      'review',
      'approval',
      'document',
    ]);

    var rawStatus = json.getString(_statusKeys);
    if (rawStatus.isEmpty) {
      rawStatus = nested?.getString(_statusKeys) ?? '';
    }

    return IdentityVerificationModel(
      status: IdentityVerificationStatus.fromCode(rawStatus),
      rejectionReason:
          json.getNullableString(_reasonKeys) ??
          nested?.getNullableString(_reasonKeys) ??
          '',
      submittedAt:
          json.getNullableDateTime(_submittedKeys) ??
          nested?.getNullableDateTime(_submittedKeys),
      reviewedAt:
          json.getNullableDateTime(_reviewedKeys) ??
          nested?.getNullableDateTime(_reviewedKeys),
      rawStatus: rawStatus,
    );
  }

  IdentityVerificationInfo toEntity() => IdentityVerificationInfo(
    status: status,
    rejectionReason: rejectionReason,
    submittedAt: submittedAt,
    reviewedAt: reviewedAt,
    rawStatus: rawStatus,
  );

  static IdentityVerificationModel demo() {
    return const IdentityVerificationModel(
      status: IdentityVerificationStatus.pending,
      rawStatus: 'pending',
    );
  }
}
