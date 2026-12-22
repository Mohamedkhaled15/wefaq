import 'package:equatable/equatable.dart';

import 'profile_draft.dart';

/// Server-side review state of the member's profile.
class ProfileReviewStatus extends Equatable {
  const ProfileReviewStatus({
    required this.status,
    this.completionPercent = 0,
    this.submittedAt,
    this.reviewedAt,
    this.rejectionReason,
    this.canEdit = true,
  });

  final ProfileDraftStatus status;
  final int completionPercent;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;

  /// Populated by the backend when [status] is [ProfileDraftStatus.rejected].
  final String? rejectionReason;

  /// Whether the backend currently allows editing the profile.
  final bool canEdit;

  bool get hasRejectionReason =>
      rejectionReason != null && rejectionReason!.trim().isNotEmpty;

  @override
  List<Object?> get props => [
    status,
    completionPercent,
    submittedAt,
    reviewedAt,
    rejectionReason,
    canEdit,
  ];
}
