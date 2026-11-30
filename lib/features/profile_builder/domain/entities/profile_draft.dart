import 'package:equatable/equatable.dart';

/// Where the profile sits in the publishing cycle.
enum ProfileDraftStatus {
  draft,
  underReview,
  published,
  rejected;

  static ProfileDraftStatus fromCode(String? code) {
    return switch (code) {
      'underReview' => ProfileDraftStatus.underReview,
      'published' => ProfileDraftStatus.published,
      'rejected' => ProfileDraftStatus.rejected,
      _ => ProfileDraftStatus.draft,
    };
  }
}

/// Locally persisted answers for the 11-step profile wizard.
///
/// Every value is stored as a stable code (never a translated label), so the
/// draft survives a language switch. Empty strings and zeros mean "not set".
class ProfileDraft extends Equatable {
  const ProfileDraft({
    this.nationality = '',
    this.maritalStatus = '',
    this.housing = '',
    this.contactOwner = 'mine',
    this.contactPhone = '',
    this.healthNote = '',
    this.degree = '',
    this.major = '',
    this.university = '',
    this.jobTitle = '',
    this.sector = '',
    this.employment = '',
    this.height = 0,
    this.weightMin = 0,
    this.weightMax = 0,
    this.build = '',
    this.skinTone = '',
    this.eyeColor = '',
    this.smoking = '',
    this.hobbies = const <String>[],
    this.travel = '',
    this.sport = '',
    this.routine = '',
    this.traits = const <String>[],
    this.communication = '',
    this.readiness = '',
    this.children = '',
    this.familyInvolvement = '',
    this.religion = '',
    this.showSect = false,
    this.sect = '',
    this.partnerMaritalStatus = '',
    this.partnerAgeMin = 0,
    this.partnerAgeMax = 0,
    this.partnerHeightMin = 0,
    this.partnerHeightMax = 0,
    this.partnerChildren = '',
    this.partnerReadiness = '',
    this.partnerNationality = '',
    this.partnerCity = '',
    this.hasGuardian = false,
    this.guardianName = '',
    this.guardianRelation = '',
    this.guardianPhone = '',
    this.photoPaths = const <String>[],
    this.photoVisibility = 'blurred',
    this.allowPhotoRequests = true,
    this.showInPublic = true,
    this.identityType = '',
    this.identityNumber = '',
    this.identityFrontPath = '',
    this.identitySelfiePath = '',
    this.status = ProfileDraftStatus.draft,
    this.updatedAt,
  });

  final String nationality;
  final String maritalStatus;
  final String housing;
  final String contactOwner;
  final String contactPhone;
  final String healthNote;

  final String degree;
  final String major;
  final String university;
  final String jobTitle;
  final String sector;
  final String employment;

  final int height;
  final int weightMin;
  final int weightMax;
  final String build;
  final String skinTone;
  final String eyeColor;

  final String smoking;
  final List<String> hobbies;
  final String travel;
  final String sport;
  final String routine;

  final List<String> traits;
  final String communication;
  final String readiness;
  final String children;
  final String familyInvolvement;

  final String religion;
  final bool showSect;
  final String sect;

  final String partnerMaritalStatus;
  final int partnerAgeMin;
  final int partnerAgeMax;
  final int partnerHeightMin;
  final int partnerHeightMax;
  final String partnerChildren;
  final String partnerReadiness;
  final String partnerNationality;
  final String partnerCity;

  final bool hasGuardian;
  final String guardianName;
  final String guardianRelation;
  final String guardianPhone;

  final List<String> photoPaths;
  final String photoVisibility;
  final bool allowPhotoRequests;
  final bool showInPublic;

  final String identityType;
  final String identityNumber;
  final String identityFrontPath;
  final String identitySelfiePath;

  final ProfileDraftStatus status;
  final DateTime? updatedAt;

  /// Percentage of the profile that is filled, shown in the wizard header.
  double get completion {
    final checks = <bool>[
      nationality.isNotEmpty,
      maritalStatus.isNotEmpty,
      housing.isNotEmpty,
      contactPhone.isNotEmpty,
      degree.isNotEmpty,
      major.isNotEmpty || jobTitle.isNotEmpty,
      height > 0,
      build.isNotEmpty,
      smoking.isNotEmpty,
      hobbies.isNotEmpty,
      traits.isNotEmpty,
      communication.isNotEmpty,
      readiness.isNotEmpty,
      religion.isNotEmpty,
      partnerMaritalStatus.isNotEmpty,
      partnerAgeMin > 0 && partnerAgeMax > 0,
      partnerNationality.isNotEmpty || partnerCity.isNotEmpty,
      !hasGuardian || (guardianName.isNotEmpty && guardianPhone.isNotEmpty),
      photoPaths.isNotEmpty,
      identityType.isNotEmpty &&
          identityNumber.isNotEmpty &&
          identityFrontPath.isNotEmpty,
    ];
    if (checks.isEmpty) return 0;
    final completed = checks.where((isComplete) => isComplete).length;
    return completed / checks.length;
  }

  int get completionPercent => (completion * 100).round();

  ProfileDraft copyWith({
    String? nationality,
    String? maritalStatus,
    String? housing,
    String? contactOwner,
    String? contactPhone,
    String? healthNote,
    String? degree,
    String? major,
    String? university,
    String? jobTitle,
    String? sector,
    String? employment,
    int? height,
    int? weightMin,
    int? weightMax,
    String? build,
    String? skinTone,
    String? eyeColor,
    String? smoking,
    List<String>? hobbies,
    String? travel,
    String? sport,
    String? routine,
    List<String>? traits,
    String? communication,
    String? readiness,
    String? children,
    String? familyInvolvement,
    String? religion,
    bool? showSect,
    String? sect,
    String? partnerMaritalStatus,
    int? partnerAgeMin,
    int? partnerAgeMax,
    int? partnerHeightMin,
    int? partnerHeightMax,
    String? partnerChildren,
    String? partnerReadiness,
    String? partnerNationality,
    String? partnerCity,
    bool? hasGuardian,
    String? guardianName,
    String? guardianRelation,
    String? guardianPhone,
    List<String>? photoPaths,
    String? photoVisibility,
    bool? allowPhotoRequests,
    bool? showInPublic,
    String? identityType,
    String? identityNumber,
    String? identityFrontPath,
    String? identitySelfiePath,
    ProfileDraftStatus? status,
    DateTime? updatedAt,
  }) {
    return ProfileDraft(
      nationality: nationality ?? this.nationality,
      maritalStatus: maritalStatus ?? this.maritalStatus,
      housing: housing ?? this.housing,
      contactOwner: contactOwner ?? this.contactOwner,
      contactPhone: contactPhone ?? this.contactPhone,
      healthNote: healthNote ?? this.healthNote,
      degree: degree ?? this.degree,
      major: major ?? this.major,
      university: university ?? this.university,
      jobTitle: jobTitle ?? this.jobTitle,
      sector: sector ?? this.sector,
      employment: employment ?? this.employment,
      height: height ?? this.height,
      weightMin: weightMin ?? this.weightMin,
      weightMax: weightMax ?? this.weightMax,
      build: build ?? this.build,
      skinTone: skinTone ?? this.skinTone,
      eyeColor: eyeColor ?? this.eyeColor,
      smoking: smoking ?? this.smoking,
      hobbies: hobbies ?? this.hobbies,
      travel: travel ?? this.travel,
      sport: sport ?? this.sport,
      routine: routine ?? this.routine,
      traits: traits ?? this.traits,
      communication: communication ?? this.communication,
      readiness: readiness ?? this.readiness,
      children: children ?? this.children,
      familyInvolvement: familyInvolvement ?? this.familyInvolvement,
      religion: religion ?? this.religion,
      showSect: showSect ?? this.showSect,
      sect: sect ?? this.sect,
      partnerMaritalStatus: partnerMaritalStatus ?? this.partnerMaritalStatus,
      partnerAgeMin: partnerAgeMin ?? this.partnerAgeMin,
      partnerAgeMax: partnerAgeMax ?? this.partnerAgeMax,
      partnerHeightMin: partnerHeightMin ?? this.partnerHeightMin,
      partnerHeightMax: partnerHeightMax ?? this.partnerHeightMax,
      partnerChildren: partnerChildren ?? this.partnerChildren,
      partnerReadiness: partnerReadiness ?? this.partnerReadiness,
      partnerNationality: partnerNationality ?? this.partnerNationality,
      partnerCity: partnerCity ?? this.partnerCity,
      hasGuardian: hasGuardian ?? this.hasGuardian,
      guardianName: guardianName ?? this.guardianName,
      guardianRelation: guardianRelation ?? this.guardianRelation,
      guardianPhone: guardianPhone ?? this.guardianPhone,
      photoPaths: photoPaths ?? this.photoPaths,
      photoVisibility: photoVisibility ?? this.photoVisibility,
      allowPhotoRequests: allowPhotoRequests ?? this.allowPhotoRequests,
      showInPublic: showInPublic ?? this.showInPublic,
      identityType: identityType ?? this.identityType,
      identityNumber: identityNumber ?? this.identityNumber,
      identityFrontPath: identityFrontPath ?? this.identityFrontPath,
      identitySelfiePath: identitySelfiePath ?? this.identitySelfiePath,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    nationality,
    maritalStatus,
    housing,
    contactOwner,
    contactPhone,
    healthNote,
    degree,
    major,
    university,
    jobTitle,
    sector,
    employment,
    height,
    weightMin,
    weightMax,
    build,
    skinTone,
    eyeColor,
    smoking,
    hobbies,
    travel,
    sport,
    routine,
    traits,
    communication,
    readiness,
    children,
    familyInvolvement,
    religion,
    showSect,
    sect,
    partnerMaritalStatus,
    partnerAgeMin,
    partnerAgeMax,
    partnerHeightMin,
    partnerHeightMax,
    partnerChildren,
    partnerReadiness,
    partnerNationality,
    partnerCity,
    hasGuardian,
    guardianName,
    guardianRelation,
    guardianPhone,
    photoPaths,
    photoVisibility,
    allowPhotoRequests,
    showInPublic,
    identityType,
    identityNumber,
    identityFrontPath,
    identitySelfiePath,
    status,
    updatedAt,
  ];
}
