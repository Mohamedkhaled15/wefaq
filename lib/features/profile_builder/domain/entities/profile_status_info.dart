import 'package:equatable/equatable.dart';

import 'profile_draft.dart';

/// Server-side review state of the member profile.
///
/// The backend contract does not publish the exact response shape yet, so the
/// data layer parses every plausible key and falls back to the locally stored
/// [ProfileDraftStatus] when the payload is incomplete.
class ProfileStatusInfo extends Equatable {
  const ProfileStatusInfo({
    this.status = ProfileDraftStatus.draft,
    this.completion = 0,
    this.rejectionReason = '',
    this.submittedAt,
    this.reviewedAt,
    this.rawStatus = '',
  });

  final ProfileDraftStatus status;

  /// Profile completion as a percentage (`0` – `100`).
  final int completion;

  /// Reviewer note shown when [status] is rejected.
  final String rejectionReason;

  final DateTime? submittedAt;
  final DateTime? reviewedAt;

  /// Original backend status string, kept for debugging and future mapping.
  final String rawStatus;

  double get completionRatio => completion.clamp(0, 100) / 100;

  bool get canResume =>
      status == ProfileDraftStatus.draft ||
      status == ProfileDraftStatus.rejected;

  /// Demo fixture used by skeleton/preview widgets.
  static ProfileStatusInfo demo({ProfileDraftStatus? status}) {
    return ProfileStatusInfo(
      status: status ?? ProfileDraftStatus.underReview,
      completion: 82,
      submittedAt: DateTime(2026, 1, 12),
      reviewedAt: DateTime(2026, 1, 14),
      rawStatus: (status ?? ProfileDraftStatus.underReview).name,
    );
  }

  @override
  List<Object?> get props => [
    status,
    completion,
    rejectionReason,
    submittedAt,
    reviewedAt,
    rawStatus,
  ];
}
