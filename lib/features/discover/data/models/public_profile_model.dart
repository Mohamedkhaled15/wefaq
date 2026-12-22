import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/public_profile.dart';

/// JSON mapping for `GET member/public-profile/{userId}`.
///
/// The payload nests every section under its own object, so every read goes
/// through the safe JSON helpers and tolerates missing or misnamed fields.
class PublicProfileModel {
  PublicProfileModel._(this._entity);

  final PublicProfile _entity;

  factory PublicProfileModel.fromJson(
    Map<String, dynamic> json, {
    int userId = 0,
  }) {
    final basic = json.getMap(['basic_info']) ?? const <String, dynamic>{};
    final presentAddress =
        json.getMap(['present_address']) ?? const <String, dynamic>{};
    final permanentAddress =
        json.getMap(['permanent_address']) ?? const <String, dynamic>{};
    final contact =
        json.getMap(['contact_details']) ?? const <String, dynamic>{};
    final physical =
        json.getMap(['physical_attributes']) ?? const <String, dynamic>{};
    final hobbies =
        json.getMap(['hobbies_interest']) ?? const <String, dynamic>{};
    final attitude =
        json.getMap(['attitude_behavior']) ?? const <String, dynamic>{};
    final residence =
        json.getMap(['residence_info']) ?? const <String, dynamic>{};
    final spiritual =
        json.getMap(['spiritual_backgrounds']) ?? const <String, dynamic>{};
    final lifestyles =
        json.getMap(['lifestyles']) ?? const <String, dynamic>{};
    final astrologies =
        json.getMap(['astrologies']) ?? const <String, dynamic>{};
    final family =
        json.getMap(['families_information']) ?? const <String, dynamic>{};
    final partner =
        json.getMap(['partner_expectation']) ?? const <String, dynamic>{};
    final introductionSection = json.getMap([
      'intoduction',
      'introduction',
    ]);

    final introduction =
        introductionSection?.getString(['introduction', 'about']) ??
        (json['introduction'] is String
            ? json.getString(['introduction'])
            : (json['intoduction'] is String
                ? json.getString(['intoduction'])
                : ''));

    final education =
        json.getListAs<ProfileTimelineEntry>(['education'], (item) {
          return _timelineEntry(
            title: item.getString(['degree']),
            subtitle: item.getString(['institution']),
            item: item,
          );
        });

    final career = json.getListAs<ProfileTimelineEntry>(['career'], (item) {
      return _timelineEntry(
        title: item.getString(['designation']),
        subtitle: item.getString(['company']),
        item: item,
      );
    });

    final knownLanguages =
        json
            .getList(['known_languages'])
            .map(_readName)
            .where((name) => name.isNotEmpty)
            .toList();

    final galleryImages =
        json
            .getList(['photo_gallery'])
            .whereType<Map>()
            .map(
              (item) => Map<String, dynamic>.from(
                item,
              ).getString(['image_path', 'image', 'photo']),
            )
            .where((path) => path.isNotEmpty)
            .toList();

    final profileMatch = _optionalInt(json, 'profile_match');

    return PublicProfileModel._(
      PublicProfile(
        userId: userId,
        firstName: basic.getString(['firs_name', 'first_name']),
        lastName: basic.getString(['last_name']),
        code: basic.getString(['code']),
        age: basic.getString(['age']),
        gender: basic.getString(['gender']),
        phone: basic.getString(['phone']),
        photo: basic.getString(['photo']),
        religion: basic.getString(['religion']),
        caste: basic.getString(['caste']),
        maritalStatus: basic.getString(['maritial_status', 'marital_status']),
        onBehalf: _readName(basic['onbehalf'] ?? basic['on_behalf']),
        noOfChildren: basic.getString(['no_of_children']),
        mahrAmount: basic.getString(['mahr_amount']),
        mahrCurrency: basic.getString(['mahr_currency']),
        introduction: introduction,
        email: contact.getString(['email']),
        contactPhone: contact.getString(['phone']),
        presentCountry: presentAddress.getString(['country']),
        presentState: presentAddress.getString(['state']),
        presentCity: presentAddress.getString(['city']),
        presentPostalCode: presentAddress.getString(['postal_code']),
        permanentCountry: permanentAddress.getString(['country']),
        permanentState: permanentAddress.getString(['state']),
        permanentCity: permanentAddress.getString(['city']),
        permanentPostalCode: permanentAddress.getString(['postal_code']),
        education: education,
        career: career,
        height: physical.getString(['height']),
        weight: physical.getString(['weight']),
        eyeColor: physical.getString(['eye_color']),
        hairColor: physical.getString(['hair_color']),
        complexion: physical.getString(['complexion']),
        bloodGroup: physical.getString(['blood_group']),
        bodyType: physical.getString(['body_type']),
        bodyArt: physical.getString(['body_art']),
        disability: physical.getString(['disability']),
        knownLanguages: knownLanguages,
        motherTongue: _readName(json['mother_tongue']),
        hobbies: hobbies.getString(['hobbies']),
        interests: hobbies.getString(['interests']),
        music: hobbies.getString(['music']),
        books: hobbies.getString(['books']),
        movies: hobbies.getString(['movies']),
        tvShows: hobbies.getString(['tv_shows']),
        sports: hobbies.getString(['sports']),
        fitnessActivities: hobbies.getString(['fitness_activities']),
        cuisines: hobbies.getString(['cuisines']),
        dressStyles: hobbies.getString(['dress_styles']),
        affection: attitude.getString(['affection']),
        humor: attitude.getString(['humor']),
        politicalViews: attitude.getString(['political_views']),
        religiousService: attitude.getString(['religious_service']),
        birthCountry: residence.getString(['birth_country']),
        residenceCountry: residence.getString([
          'recidency_country',
          'residence_country',
        ]),
        growUpCountry: residence.getString(['growup_country', 'grow_up_country']),
        immigrationStatus: residence.getString(['immigration_status']),
        ethnicity: spiritual.getString(['ethnicity']),
        personalValue: spiritual.getString(['personal_value']),
        communityValue: spiritual.getString(['community_value']),
        religiousLevel: spiritual.getString(['religious_level']),
        diet: lifestyles.getString(['diet']),
        drink: lifestyles.getString(['drink']),
        smoke: lifestyles.getString(['smoke']),
        livingWith: lifestyles.getString(['living_with']),
        sunSign: astrologies.getString(['sun_sign']),
        moonSign: astrologies.getString(['moon_sign']),
        timeOfBirth: astrologies.getString(['time_of_birth']),
        cityOfBirth: astrologies.getString(['city_of_birth']),
        father: family.getString(['father']),
        fatherOccupation: family.getString(['father_occupation']),
        mother: family.getString(['mother']),
        motherOccupation: family.getString(['mother_occupation']),
        siblings: family.getString(['sibling']),
        noOfBrothers: family.getString(['no_of_brothers']),
        noOfSisters: family.getString(['no_of_sisters']),
        aboutParents: family.getString(['about_parents']),
        aboutSiblings: family.getString(['about_siblings']),
        aboutRelatives: family.getString(['about_relatives']),
        partnerExpectation: ProfilePartnerExpectation(
          general: partner.getString(['general']),
          maritalStatus: partner.getString(['marital_status']),
          childrenAcceptable: partner.getString(['children_acceptable']),
          education: partner.getString(['education']),
          profession: partner.getString(['profession']),
          smokingAcceptable: partner.getString(['smoking_acceptable']),
          drinkingAcceptable: partner.getString(['drinking_acceptable']),
          diet: partner.getString(['diet']),
          bodyType: partner.getString(['body_type']),
          personalValue: partner.getString(['personal_value']),
          manglik: partner.getString(['manglik']),
          language: partner.getString(['language']),
          complexion: partner.getString(['complexion']),
        ),
        galleryImages: galleryImages,
        profileMatch: profileMatch,
        viewContactCheck: json.getBool(['view_contact_check']),
        profilePicRequest: json.getBool(['profile_pic_request']),
      ),
    );
  }

  PublicProfile toEntity() => _entity;

  static ProfileTimelineEntry _timelineEntry({
    required String title,
    required String subtitle,
    required Map<String, dynamic> item,
  }) {
    final start = item.getString(['start']);
    final end = item.getString(['end']);
    final isPresent = item.getBool(['present']);
    final period = [
      start,
      if (!isPresent) end,
    ].where((part) => part.trim().isNotEmpty).join(' - ');

    return ProfileTimelineEntry(
      title: title,
      subtitle: subtitle,
      period: period,
      isPresent: isPresent,
    );
  }

  static String _readName(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(
        value,
      ).getString(['name', 'title', 'value']);
    }
    if (value == null) return '';
    return value.toString().trim();
  }

  static int? _optionalInt(Map<String, dynamic> json, String key) {
    if (!json.containsKey(key) || json[key] == null) return null;
    final value = json[key];
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim());
    return null;
  }
}
