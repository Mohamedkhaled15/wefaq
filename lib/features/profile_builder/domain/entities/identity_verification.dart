import 'package:equatable/equatable.dart';

/// Review state of the identity document uploaded by the member.
enum IdentityVerificationStatus {
  notSubmitted,
  pending,
  approved,
  rejected;

  static IdentityVerificationStatus fromCode(String? code) {
    final normalized = (code ?? '')
        .trim()
        .toLowerCase()
        .replaceAll('-', '_')
        .replaceAll(' ', '_');

    return switch (normalized) {
      'pending' ||
      'under_review' ||
      'underreview' ||
      'in_review' ||
      'submitted' ||
      'reviewing' => IdentityVerificationStatus.pending,
      'approved' ||
      'verified' ||
      'accepted' ||
      'published' => IdentityVerificationStatus.approved,
      'rejected' ||
      'declined' ||
      'changes_requested' ||
      'failed' => IdentityVerificationStatus.rejected,
      _ => IdentityVerificationStatus.notSubmitted,
    };
  }
}

/// Latest identity-verification status returned by the backend.
class IdentityVerificationInfo extends Equatable {
  const IdentityVerificationInfo({
    this.status = IdentityVerificationStatus.notSubmitted,
    this.rejectionReason = '',
    this.submittedAt,
    this.reviewedAt,
    this.rawStatus = '',
  });

  final IdentityVerificationStatus status;
  final String rejectionReason;
  final DateTime? submittedAt;
  final DateTime? reviewedAt;
  final String rawStatus;

  bool get isApproved => status == IdentityVerificationStatus.approved;

  bool get canSubmit =>
      status == IdentityVerificationStatus.notSubmitted ||
      status == IdentityVerificationStatus.rejected;

  /// Demo fixture used by skeleton/preview widgets.
  static IdentityVerificationInfo demo({IdentityVerificationStatus? status}) {
    return IdentityVerificationInfo(
      status: status ?? IdentityVerificationStatus.pending,
      submittedAt: DateTime(2026, 1, 12),
      rawStatus: (status ?? IdentityVerificationStatus.pending).name,
    );
  }

  @override
  List<Object?> get props => [
    status,
    rejectionReason,
    submittedAt,
    reviewedAt,
    rawStatus,
  ];
}
