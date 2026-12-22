import 'package:equatable/equatable.dart';

/// Interaction flags between the signed-in member and another member, from
/// `GET member/member-info/{userId}`.
class MemberInteraction extends Equatable {
  const MemberInteraction({
    this.interestStatus = '',
    this.shortlistStatus = 0,
    this.reportStatus = false,
    this.profileViewRequestStatus = false,
    this.galleryViewRequestStatus = false,
  });

  final String interestStatus;
  final int shortlistStatus;
  final bool reportStatus;
  final bool profileViewRequestStatus;
  final bool galleryViewRequestStatus;

  bool get isShortlisted => shortlistStatus == 1;

  bool get isReported => reportStatus;

  bool get interestReceived =>
      interestStatus.toLowerCase().trim() == 'received interest';

  bool get interestSent {
    final status = interestStatus.toLowerCase().trim();
    return status == 'sent' || status == 'accepted';
  }

  @override
  List<Object?> get props => [
    interestStatus,
    shortlistStatus,
    reportStatus,
    profileViewRequestStatus,
    galleryViewRequestStatus,
  ];
}
