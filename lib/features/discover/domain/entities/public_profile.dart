import 'package:equatable/equatable.dart';

import 'member_interaction.dart';

/// One timeline entry in the education or career section.
class ProfileTimelineEntry extends Equatable {
  const ProfileTimelineEntry({
    this.title = '',
    this.subtitle = '',
    this.period = '',
    this.isPresent = false,
  });

  final String title;
  final String subtitle;
  final String period;

  /// Whether the entry is ongoing (`present: true` from the backend).
  final bool isPresent;

  bool get isEmpty =>
      title.trim().isEmpty && subtitle.trim().isEmpty && period.trim().isEmpty;

  @override
  List<Object?> get props => [title, subtitle, period, isPresent];
}

/// Textual fields of the partner-expectation section.
class ProfilePartnerExpectation extends Equatable {
  const ProfilePartnerExpectation({
    this.general = '',
    this.maritalStatus = '',
    this.childrenAcceptable = '',
    this.education = '',
    this.profession = '',
    this.smokingAcceptable = '',
    this.drinkingAcceptable = '',
    this.diet = '',
    this.bodyType = '',
    this.personalValue = '',
    this.manglik = '',
    this.language = '',
    this.complexion = '',
  });

  final String general;
  final String maritalStatus;
  final String childrenAcceptable;
  final String education;
  final String profession;
  final String smokingAcceptable;
  final String drinkingAcceptable;
  final String diet;
  final String bodyType;
  final String personalValue;
  final String manglik;
  final String language;
  final String complexion;

  bool get isEmpty => [
    general,
    maritalStatus,
    childrenAcceptable,
    education,
    profession,
    smokingAcceptable,
    drinkingAcceptable,
    diet,
    bodyType,
    personalValue,
    manglik,
    language,
    complexion,
  ].every((value) => value.trim().isEmpty);

  @override
  List<Object?> get props => [
    general,
    maritalStatus,
    childrenAcceptable,
    education,
    profession,
    smokingAcceptable,
    drinkingAcceptable,
    diet,
    bodyType,
    personalValue,
    manglik,
    language,
    complexion,
  ];
}

/// Full member profile from `GET member/public-profile/{userId}`.
class PublicProfile extends Equatable {
  const PublicProfile({
    this.userId = 0,
    this.firstName = '',
    this.lastName = '',
    this.code = '',
    this.age = '',
    this.gender = '',
    this.phone = '',
    this.photo = '',
    this.religion = '',
    this.caste = '',
    this.maritalStatus = '',
    this.onBehalf = '',
    this.noOfChildren = '',
    this.mahrAmount = '',
    this.mahrCurrency = '',
    this.introduction = '',
    this.email = '',
    this.contactPhone = '',
    this.presentCountry = '',
    this.presentState = '',
    this.presentCity = '',
    this.presentPostalCode = '',
    this.permanentCountry = '',
    this.permanentState = '',
    this.permanentCity = '',
    this.permanentPostalCode = '',
    this.education = const [],
    this.career = const [],
    this.height = '',
    this.weight = '',
    this.eyeColor = '',
    this.hairColor = '',
    this.complexion = '',
    this.bloodGroup = '',
    this.bodyType = '',
    this.bodyArt = '',
    this.disability = '',
    this.knownLanguages = const [],
    this.motherTongue = '',
    this.hobbies = '',
    this.interests = '',
    this.music = '',
    this.books = '',
    this.movies = '',
    this.tvShows = '',
    this.sports = '',
    this.fitnessActivities = '',
    this.cuisines = '',
    this.dressStyles = '',
    this.affection = '',
    this.humor = '',
    this.politicalViews = '',
    this.religiousService = '',
    this.birthCountry = '',
    this.residenceCountry = '',
    this.growUpCountry = '',
    this.immigrationStatus = '',
    this.ethnicity = '',
    this.personalValue = '',
    this.communityValue = '',
    this.religiousLevel = '',
    this.diet = '',
    this.drink = '',
    this.smoke = '',
    this.livingWith = '',
    this.sunSign = '',
    this.moonSign = '',
    this.timeOfBirth = '',
    this.cityOfBirth = '',
    this.father = '',
    this.fatherOccupation = '',
    this.mother = '',
    this.motherOccupation = '',
    this.siblings = '',
    this.noOfBrothers = '',
    this.noOfSisters = '',
    this.aboutParents = '',
    this.aboutSiblings = '',
    this.aboutRelatives = '',
    this.partnerExpectation = const ProfilePartnerExpectation(),
    this.galleryImages = const [],
    this.profileMatch,
    this.viewContactCheck = false,
    this.profilePicRequest = false,
  });

  final int userId;
  final String firstName;
  final String lastName;
  final String code;
  final String age;
  final String gender;
  final String phone;
  final String photo;
  final String religion;
  final String caste;
  final String maritalStatus;
  final String onBehalf;
  final String noOfChildren;
  final String mahrAmount;
  final String mahrCurrency;
  final String introduction;

  /// Contact details are only shown after [viewContactCheck] is granted.
  final String email;
  final String contactPhone;

  final String presentCountry;
  final String presentState;
  final String presentCity;
  final String presentPostalCode;
  final String permanentCountry;
  final String permanentState;
  final String permanentCity;
  final String permanentPostalCode;

  final List<ProfileTimelineEntry> education;
  final List<ProfileTimelineEntry> career;

  final String height;
  final String weight;
  final String eyeColor;
  final String hairColor;
  final String complexion;
  final String bloodGroup;
  final String bodyType;
  final String bodyArt;
  final String disability;

  final List<String> knownLanguages;
  final String motherTongue;

  final String hobbies;
  final String interests;
  final String music;
  final String books;
  final String movies;
  final String tvShows;
  final String sports;
  final String fitnessActivities;
  final String cuisines;
  final String dressStyles;

  final String affection;
  final String humor;
  final String politicalViews;
  final String religiousService;

  final String birthCountry;
  final String residenceCountry;
  final String growUpCountry;
  final String immigrationStatus;

  final String ethnicity;
  final String personalValue;
  final String communityValue;
  final String religiousLevel;

  final String diet;
  final String drink;
  final String smoke;
  final String livingWith;

  final String sunSign;
  final String moonSign;
  final String timeOfBirth;
  final String cityOfBirth;

  final String father;
  final String fatherOccupation;
  final String mother;
  final String motherOccupation;
  final String siblings;
  final String noOfBrothers;
  final String noOfSisters;
  final String aboutParents;
  final String aboutSiblings;
  final String aboutRelatives;

  final ProfilePartnerExpectation partnerExpectation;
  final List<String> galleryImages;

  /// Backend compatibility percentage; null when the API omits it.
  final int? profileMatch;

  /// Whether the current member has unlocked contact details.
  final bool viewContactCheck;

  /// Whether the owner requires a request before revealing the photo.
  final bool profilePicRequest;

  String get fullName => [
    firstName.trim(),
    lastName.trim(),
  ].where((part) => part.isNotEmpty).join(' ');

  String get displayName => fullName.isEmpty ? code : fullName;

  bool get hasPhoto => photo.trim().isNotEmpty;

  String get presentAddress => [
    presentCity,
    presentState,
    presentCountry,
  ].where((part) => part.trim().isNotEmpty).join(', ');

  String get permanentAddress => [
    permanentCity,
    permanentState,
    permanentCountry,
  ].where((part) => part.trim().isNotEmpty).join(', ');

  bool get hasContactDetails =>
      email.trim().isNotEmpty || contactPhone.trim().isNotEmpty;

  /// Photo is locked when the owner requires approval and it is not granted.
  bool photoLocked(MemberInteraction interaction) {
    return profilePicRequest && !interaction.profileViewRequestStatus;
  }

  @override
  List<Object?> get props => [
    userId,
    firstName,
    lastName,
    code,
    age,
    gender,
    phone,
    photo,
    religion,
    caste,
    maritalStatus,
    onBehalf,
    noOfChildren,
    mahrAmount,
    mahrCurrency,
    introduction,
    email,
    contactPhone,
    presentCountry,
    presentState,
    presentCity,
    presentPostalCode,
    permanentCountry,
    permanentState,
    permanentCity,
    permanentPostalCode,
    education,
    career,
    height,
    weight,
    eyeColor,
    hairColor,
    complexion,
    bloodGroup,
    bodyType,
    bodyArt,
    disability,
    knownLanguages,
    motherTongue,
    hobbies,
    interests,
    music,
    books,
    movies,
    tvShows,
    sports,
    fitnessActivities,
    cuisines,
    dressStyles,
    affection,
    humor,
    politicalViews,
    religiousService,
    birthCountry,
    residenceCountry,
    growUpCountry,
    immigrationStatus,
    ethnicity,
    personalValue,
    communityValue,
    religiousLevel,
    diet,
    drink,
    smoke,
    livingWith,
    sunSign,
    moonSign,
    timeOfBirth,
    cityOfBirth,
    father,
    fatherOccupation,
    mother,
    motherOccupation,
    siblings,
    noOfBrothers,
    noOfSisters,
    aboutParents,
    aboutSiblings,
    aboutRelatives,
    partnerExpectation,
    galleryImages,
    profileMatch,
    viewContactCheck,
    profilePicRequest,
  ];
}

/// Combined payload for the profile-detail screen.
class ProfileDetail extends Equatable {
  const ProfileDetail({required this.profile, required this.interaction});

  final PublicProfile profile;
  final MemberInteraction interaction;

  @override
  List<Object?> get props => [profile, interaction];
}
