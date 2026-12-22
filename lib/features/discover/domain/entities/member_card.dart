import 'package:equatable/equatable.dart';

/// A member card returned by the Discover/home APIs (`MemberData`).
class MemberCard extends Equatable {
  const MemberCard({
    required this.userId,
    this.code = '',
    this.membership = 0,
    this.name = '',
    this.photo = '',
    this.age = 0,
    this.country = '',
    this.height = '',
    this.maritalStatus = '',
    this.religion = '',
    this.caste = '',
    this.motherTongue = '',
    this.interestStatus = '',
    this.shortlistStatus = 0,
    this.reportStatus = false,
    this.profileViewRequestStatus = false,
    this.galleryViewRequestStatus = false,
    this.expressInterest = false,
    this.packageUpdateAlert = false,
    this.matchPercent = 0,
  });

  final int userId;
  final String code;

  /// Numeric membership tier; `2` is the premium tier in the legacy API.
  final int membership;

  final String name;
  final String photo;
  final int age;
  final String country;
  final String height;
  final String maritalStatus;
  final String religion;
  final String caste;
  final String motherTongue;
  final String interestStatus;
  final int shortlistStatus;
  final bool reportStatus;
  final bool profileViewRequestStatus;
  final bool galleryViewRequestStatus;
  final bool expressInterest;
  final bool packageUpdateAlert;
  final int matchPercent;

  bool get hasPhoto => photo.trim().isNotEmpty;

  bool get isShortlisted => shortlistStatus == 1;

  bool get isPremium => membership == 2;

  bool get interestReceived =>
      interestStatus.toLowerCase().trim() == 'received interest';

  bool get interestSent {
    final status = interestStatus.toLowerCase().trim();
    return expressInterest || status == 'sent' || status == 'accepted';
  }

  MemberCard copyWith({
    String? interestStatus,
    int? shortlistStatus,
    bool? reportStatus,
    bool? profileViewRequestStatus,
    bool? expressInterest,
  }) {
    return MemberCard(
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
      interestStatus: interestStatus ?? this.interestStatus,
      shortlistStatus: shortlistStatus ?? this.shortlistStatus,
      reportStatus: reportStatus ?? this.reportStatus,
      profileViewRequestStatus:
          profileViewRequestStatus ?? this.profileViewRequestStatus,
      galleryViewRequestStatus: galleryViewRequestStatus,
      expressInterest: expressInterest ?? this.expressInterest,
      packageUpdateAlert: packageUpdateAlert,
      matchPercent: matchPercent,
    );
  }

  @override
  List<Object?> get props => [
    userId,
    code,
    membership,
    name,
    photo,
    age,
    country,
    height,
    maritalStatus,
    religion,
    caste,
    motherTongue,
    interestStatus,
    shortlistStatus,
    reportStatus,
    profileViewRequestStatus,
    galleryViewRequestStatus,
    expressInterest,
    packageUpdateAlert,
    matchPercent,
  ];
}

/// The signed-in Discover feed: latest members and newcomers.
class DiscoverFeed extends Equatable {
  const DiscoverFeed({this.latest = const [], this.newcomers = const []});

  final List<MemberCard> latest;
  final List<MemberCard> newcomers;

  @override
  List<Object?> get props => [latest, newcomers];
}
