import 'package:intl/intl.dart';

import '../../../core/constants/app_images.dart';
import '../../../l10n/app_localizations.dart';
import '../../profile_builder/domain/entities/profile_draft.dart';
import '../../profile_builder/presentation/widgets/profile_options.dart';

/// How a profile field is edited. Each kind maps to exactly one editor widget,
/// so adding a section never means writing new UI.
enum ProfileFieldKind {
  text,
  multiline,
  choice,
  multiChoice,
  range,
  stepper,
  toggle,
}

/// The editable shape of one [ProfileDraft] property.
///
/// The edit flow owns no model of its own: [read] and [write] adapt a single
/// property of the draft shared with the signup wizard, so both flows always
/// show the same values and share one option vocabulary.
class ProfileFieldSpec {
  const ProfileFieldSpec({
    required this.id,
    required this.label,
    required this.kind,
    required this.read,
    required this.write,
    this.required = false,
    this.options = const <WizardOption>[],
    this.maxSelections,
    this.min = 0,
    this.max = 100,
    this.unit = '',
    this.hint,
    this.enabledByField,
  });

  final String id;
  final String label;
  final ProfileFieldKind kind;

  /// Required fields feed the per-section completeness marker.
  final bool required;
  final List<WizardOption> options;

  /// Caps a multi-choice picker (the wizard allows five traits or hobbies).
  final int? maxSelections;
  final int min;
  final int max;
  final String unit;
  final String? hint;

  /// Disables the row while the referenced toggle is off.
  final String? enabledByField;

  /// Current value, in the shape the editor for [kind] expects.
  final Object? Function(ProfileDraft draft) read;

  /// Returns [draft] with the edited value applied.
  final ProfileDraft Function(ProfileDraft draft, Object? value) write;
}

class ProfileSectionSpec {
  const ProfileSectionSpec({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.fields,
    required this.summaryFields,
  });

  final String id;
  final String title;
  final String subtitle;

  /// SVG in [AppImages]; the hub renders it tinted with the brand colour.
  final String iconAsset;

  final List<ProfileFieldSpec> fields;

  /// Field ids shown as the one-line preview on the edit-profile hub.
  final List<String> summaryFields;
}

/// Every editable section, mapped onto the fields that actually exist in
/// [ProfileDraft].
///
/// Labels come from the localization delegate, so the same spec drives both
/// Arabic and English without a second definition, and every option code is
/// the one the signup wizard persists.
List<ProfileSectionSpec> buildProfileEditSections(AppLocalizations l10n) {
  final cm = l10n.wf_unit_cm;
  final kg = l10n.wf_unit_kg;
  final years = l10n.wf_unit_year;

  ProfileSectionSpec section({
    required String id,
    required String title,
    required String subtitle,
    required String iconAsset,
    required List<String> summaryFields,
    required List<ProfileFieldSpec> fields,
  }) {
    return ProfileSectionSpec(
      id: id,
      title: title,
      subtitle: subtitle,
      iconAsset: iconAsset,
      summaryFields: summaryFields,
      fields: fields,
    );
  }

  return <ProfileSectionSpec>[
    section(
      id: 'basic',
      title: l10n.wf_edit_section_basic,
      subtitle: l10n.wf_edit_section_basic_sub,
      iconAsset: AppImages.userRound,
      summaryFields: const ['nationality', 'maritalStatus', 'housing'],
      fields: [
        ProfileFieldSpec(
          id: 'nationality',
          label: l10n.wf_nationality,
          kind: ProfileFieldKind.choice,
          required: true,
          options: nationalityOptions(l10n),
          read: (draft) => draft.nationality,
          write: (draft, value) => draft.copyWith(nationality: value as String),
        ),
        ProfileFieldSpec(
          id: 'maritalStatus',
          label: l10n.wf_marital_status,
          kind: ProfileFieldKind.choice,
          required: true,
          options: maritalStatusOptions(l10n),
          read: (draft) => draft.maritalStatus,
          write:
              (draft, value) => draft.copyWith(maritalStatus: value as String),
        ),
        ProfileFieldSpec(
          id: 'housing',
          label: l10n.wf_edit_housing,
          kind: ProfileFieldKind.choice,
          required: true,
          options: housingOptions(l10n),
          read: (draft) => draft.housing,
          write: (draft, value) => draft.copyWith(housing: value as String),
        ),
        ProfileFieldSpec(
          id: 'contactOwner',
          label: l10n.wf_edit_contact_owner,
          kind: ProfileFieldKind.choice,
          options: contactOwnerOptions(l10n),
          read: (draft) => draft.contactOwner,
          write:
              (draft, value) => draft.copyWith(contactOwner: value as String),
        ),
        ProfileFieldSpec(
          id: 'contactPhone',
          label: l10n.wf_edit_contact_phone,
          kind: ProfileFieldKind.text,
          required: true,
          hint: l10n.wf_edit_contact_phone_hint,
          read: (draft) => draft.contactPhone,
          write:
              (draft, value) => draft.copyWith(contactPhone: value as String),
        ),
        ProfileFieldSpec(
          id: 'healthNote',
          label: l10n.wf_edit_health_note,
          kind: ProfileFieldKind.multiline,
          read: (draft) => draft.healthNote,
          write: (draft, value) => draft.copyWith(healthNote: value as String),
        ),
      ],
    ),
    section(
      id: 'education',
      title: l10n.wf_edit_section_education,
      subtitle: l10n.wf_edit_section_education_sub,
      iconAsset: AppImages.graduationCap,
      summaryFields: const ['degree', 'jobTitle'],
      fields: [
        ProfileFieldSpec(
          id: 'degree',
          label: l10n.wf_edit_degree,
          kind: ProfileFieldKind.choice,
          required: true,
          options: degreeOptions(l10n),
          read: (draft) => draft.degree,
          write: (draft, value) => draft.copyWith(degree: value as String),
        ),
        ProfileFieldSpec(
          id: 'major',
          label: l10n.wf_edit_major,
          kind: ProfileFieldKind.text,
          required: true,
          read: (draft) => draft.major,
          write: (draft, value) => draft.copyWith(major: value as String),
        ),
        ProfileFieldSpec(
          id: 'university',
          label: l10n.wf_edit_university,
          kind: ProfileFieldKind.text,
          read: (draft) => draft.university,
          write: (draft, value) => draft.copyWith(university: value as String),
        ),
        ProfileFieldSpec(
          id: 'jobTitle',
          label: l10n.wf_edit_job,
          kind: ProfileFieldKind.text,
          read: (draft) => draft.jobTitle,
          write: (draft, value) => draft.copyWith(jobTitle: value as String),
        ),
        ProfileFieldSpec(
          id: 'sector',
          label: l10n.wf_edit_sector,
          kind: ProfileFieldKind.choice,
          options: sectorOptions(l10n),
          read: (draft) => draft.sector,
          write: (draft, value) => draft.copyWith(sector: value as String),
        ),
        ProfileFieldSpec(
          id: 'employment',
          label: l10n.wf_edit_employment,
          kind: ProfileFieldKind.choice,
          options: employmentOptions(l10n),
          read: (draft) => draft.employment,
          write: (draft, value) => draft.copyWith(employment: value as String),
        ),
      ],
    ),
    section(
      id: 'appearance',
      title: l10n.wf_edit_section_appearance,
      subtitle: l10n.wf_edit_section_appearance_sub,
      iconAsset: AppImages.personStanding,
      summaryFields: const ['height', 'build'],
      fields: [
        ProfileFieldSpec(
          id: 'height',
          label: l10n.wf_edit_height,
          kind: ProfileFieldKind.stepper,
          required: true,
          min: 140,
          max: 200,
          unit: cm,
          read: (draft) => draft.height,
          write:
              (draft, value) =>
                  draft.copyWith(height: value is int ? value : 0),
        ),
        ProfileFieldSpec(
          id: 'weight',
          label: l10n.wf_edit_weight,
          kind: ProfileFieldKind.range,
          min: 40,
          max: 120,
          unit: kg,
          read:
              (draft) =>
                  draft.weightMin > 0 && draft.weightMax > 0
                      ? <int>[draft.weightMin, draft.weightMax]
                      : null,
          write: (draft, value) {
            final range = profileRangeOf(value);
            if (range == null) return draft;
            return draft.copyWith(weightMin: range.start, weightMax: range.end);
          },
        ),
        ProfileFieldSpec(
          id: 'build',
          label: l10n.wf_edit_build,
          kind: ProfileFieldKind.choice,
          required: true,
          options: buildOptions(l10n),
          read: (draft) => draft.build,
          write: (draft, value) => draft.copyWith(build: value as String),
        ),
        ProfileFieldSpec(
          id: 'skinTone',
          label: l10n.wf_edit_skin,
          kind: ProfileFieldKind.choice,
          options: skinOptions(l10n),
          read: (draft) => draft.skinTone,
          write: (draft, value) => draft.copyWith(skinTone: value as String),
        ),
        ProfileFieldSpec(
          id: 'eyeColor',
          label: l10n.wf_edit_eyes,
          kind: ProfileFieldKind.choice,
          options: eyeColorOptions(l10n),
          read: (draft) => draft.eyeColor,
          write: (draft, value) => draft.copyWith(eyeColor: value as String),
        ),
      ],
    ),
    section(
      id: 'lifestyle',
      title: l10n.wf_lifestyle,
      subtitle: l10n.wf_edit_section_lifestyle_sub,
      iconAsset: AppImages.sun,
      summaryFields: const ['smoking', 'hobbies'],
      fields: [
        ProfileFieldSpec(
          id: 'smoking',
          label: l10n.wf_edit_smoking,
          kind: ProfileFieldKind.choice,
          required: true,
          options: smokingOptions(l10n),
          read: (draft) => draft.smoking,
          write: (draft, value) => draft.copyWith(smoking: value as String),
        ),
        ProfileFieldSpec(
          id: 'hobbies',
          label: l10n.wf_edit_hobbies,
          kind: ProfileFieldKind.multiChoice,
          maxSelections: 5,
          options: hobbyOptions(l10n),
          read: (draft) => draft.hobbies,
          write: (draft, value) => draft.copyWith(hobbies: _codes(value)),
        ),
        ProfileFieldSpec(
          id: 'sport',
          label: l10n.wf_edit_sport,
          kind: ProfileFieldKind.choice,
          options: sportOptions(l10n),
          read: (draft) => draft.sport,
          write: (draft, value) => draft.copyWith(sport: value as String),
        ),
        ProfileFieldSpec(
          id: 'travel',
          label: l10n.wf_edit_travel,
          kind: ProfileFieldKind.choice,
          options: travelOptions(l10n),
          read: (draft) => draft.travel,
          write: (draft, value) => draft.copyWith(travel: value as String),
        ),
        ProfileFieldSpec(
          id: 'routine',
          label: l10n.wf_edit_routine,
          kind: ProfileFieldKind.multiline,
          hint: l10n.wf_edit_routine_hint,
          read: (draft) => draft.routine,
          write: (draft, value) => draft.copyWith(routine: value as String),
        ),
      ],
    ),
    section(
      id: 'values',
      title: l10n.wf_values,
      subtitle: l10n.wf_edit_section_values_sub,
      iconAsset: AppImages.sparkles,
      summaryFields: const ['religion', 'sect', 'readiness'],
      fields: [
        ProfileFieldSpec(
          id: 'religion',
          label: l10n.wf_religion,
          kind: ProfileFieldKind.choice,
          required: true,
          options: religionOptions(l10n),
          read: (draft) => draft.religion,
          write: (draft, value) => draft.copyWith(religion: value as String),
        ),
        ProfileFieldSpec(
          id: 'sect',
          label: l10n.wf_edit_sect,
          kind: ProfileFieldKind.choice,
          options: sectOptions(l10n),
          read: (draft) => draft.sect,
          write: (draft, value) => draft.copyWith(sect: value as String),
        ),
        ProfileFieldSpec(
          id: 'showSect',
          label: l10n.wf_edit_show_sect,
          kind: ProfileFieldKind.toggle,
          read: (draft) => draft.showSect,
          write: (draft, value) => draft.copyWith(showSect: value == true),
        ),
        ProfileFieldSpec(
          id: 'traits',
          label: l10n.wf_edit_traits,
          kind: ProfileFieldKind.multiChoice,
          required: true,
          maxSelections: 5,
          options: traitOptions(l10n),
          read: (draft) => draft.traits,
          write: (draft, value) => draft.copyWith(traits: _codes(value)),
        ),
        ProfileFieldSpec(
          id: 'communication',
          label: l10n.wf_edit_communication,
          kind: ProfileFieldKind.choice,
          required: true,
          options: communicationOptions(l10n),
          read: (draft) => draft.communication,
          write:
              (draft, value) => draft.copyWith(communication: value as String),
        ),
        ProfileFieldSpec(
          id: 'readiness',
          label: l10n.wf_edit_readiness,
          kind: ProfileFieldKind.choice,
          required: true,
          options: readinessOptions(l10n),
          read: (draft) => draft.readiness,
          write: (draft, value) => draft.copyWith(readiness: value as String),
        ),
        ProfileFieldSpec(
          id: 'children',
          label: l10n.wf_edit_children,
          kind: ProfileFieldKind.choice,
          options: childrenOptions(l10n),
          read: (draft) => draft.children,
          write: (draft, value) => draft.copyWith(children: value as String),
        ),
        ProfileFieldSpec(
          id: 'familyInvolvement',
          label: l10n.wf_edit_family,
          kind: ProfileFieldKind.choice,
          options: familyInvolvementOptions(l10n),
          read: (draft) => draft.familyInvolvement,
          write:
              (draft, value) =>
                  draft.copyWith(familyInvolvement: value as String),
        ),
      ],
    ),
    section(
      id: 'partner',
      title: l10n.wf_edit_section_partner,
      subtitle: l10n.wf_edit_section_partner_sub,
      iconAsset: AppImages.heart,
      summaryFields: const ['partnerMaritalStatus', 'partnerAge'],
      fields: [
        ProfileFieldSpec(
          id: 'partnerMaritalStatus',
          label: l10n.wf_edit_partner_marital,
          kind: ProfileFieldKind.choice,
          options: maritalStatusOptions(l10n),
          read: (draft) => draft.partnerMaritalStatus,
          write:
              (draft, value) =>
                  draft.copyWith(partnerMaritalStatus: value as String),
        ),
        ProfileFieldSpec(
          id: 'partnerAge',
          label: l10n.wf_edit_partner_age,
          kind: ProfileFieldKind.range,
          min: 18,
          max: 70,
          unit: years,
          read:
              (draft) =>
                  draft.partnerAgeMin > 0 && draft.partnerAgeMax > 0
                      ? <int>[draft.partnerAgeMin, draft.partnerAgeMax]
                      : null,
          write: (draft, value) {
            final range = profileRangeOf(value);
            if (range == null) return draft;
            return draft.copyWith(
              partnerAgeMin: range.start,
              partnerAgeMax: range.end,
            );
          },
        ),
        ProfileFieldSpec(
          id: 'partnerHeight',
          label: l10n.wf_edit_partner_height,
          kind: ProfileFieldKind.range,
          min: 140,
          max: 200,
          unit: cm,
          read:
              (draft) =>
                  draft.partnerHeightMin > 0 && draft.partnerHeightMax > 0
                      ? <int>[draft.partnerHeightMin, draft.partnerHeightMax]
                      : null,
          write: (draft, value) {
            final range = profileRangeOf(value);
            if (range == null) return draft;
            return draft.copyWith(
              partnerHeightMin: range.start,
              partnerHeightMax: range.end,
            );
          },
        ),
        ProfileFieldSpec(
          id: 'partnerNationality',
          label: l10n.wf_edit_partner_nationality,
          kind: ProfileFieldKind.choice,
          options: partnerNationalityOptions(l10n),
          read: (draft) => draft.partnerNationality,
          write:
              (draft, value) =>
                  draft.copyWith(partnerNationality: value as String),
        ),
        ProfileFieldSpec(
          id: 'partnerCity',
          label: l10n.wf_edit_partner_city,
          kind: ProfileFieldKind.text,
          read: (draft) => draft.partnerCity,
          write: (draft, value) => draft.copyWith(partnerCity: value as String),
        ),
        ProfileFieldSpec(
          id: 'partnerChildren',
          label: l10n.wf_edit_partner_children,
          kind: ProfileFieldKind.choice,
          options: childrenOptions(l10n),
          read: (draft) => draft.partnerChildren,
          write:
              (draft, value) =>
                  draft.copyWith(partnerChildren: value as String),
        ),
        ProfileFieldSpec(
          id: 'partnerReadiness',
          label: l10n.wf_edit_partner_readiness,
          kind: ProfileFieldKind.choice,
          options: readinessOptions(l10n),
          read: (draft) => draft.partnerReadiness,
          write:
              (draft, value) =>
                  draft.copyWith(partnerReadiness: value as String),
        ),
      ],
    ),
    section(
      id: 'guardian',
      title: l10n.wf_edit_section_guardian,
      subtitle: l10n.wf_edit_section_guardian_sub,
      iconAsset: AppImages.usersRound,
      summaryFields: const ['guardianName', 'guardianRelation'],
      fields: [
        ProfileFieldSpec(
          id: 'hasGuardian',
          label: l10n.wf_edit_guardian_enabled,
          kind: ProfileFieldKind.toggle,
          read: (draft) => draft.hasGuardian,
          write: (draft, value) => draft.copyWith(hasGuardian: value == true),
        ),
        ProfileFieldSpec(
          id: 'guardianName',
          label: l10n.wf_edit_guardian_name,
          kind: ProfileFieldKind.text,
          enabledByField: 'hasGuardian',
          read: (draft) => draft.guardianName,
          write:
              (draft, value) => draft.copyWith(guardianName: value as String),
        ),
        ProfileFieldSpec(
          id: 'guardianRelation',
          label: l10n.wf_edit_guardian_relation,
          kind: ProfileFieldKind.choice,
          options: guardianRelationOptions(l10n),
          enabledByField: 'hasGuardian',
          read: (draft) => draft.guardianRelation,
          write:
              (draft, value) =>
                  draft.copyWith(guardianRelation: value as String),
        ),
        ProfileFieldSpec(
          id: 'guardianPhone',
          label: l10n.wf_edit_guardian_phone,
          kind: ProfileFieldKind.text,
          enabledByField: 'hasGuardian',
          read: (draft) => draft.guardianPhone,
          write:
              (draft, value) => draft.copyWith(guardianPhone: value as String),
        ),
      ],
    ),
    section(
      id: 'privacy',
      title: l10n.wf_edit_section_privacy,
      subtitle: l10n.wf_edit_section_privacy_sub,
      iconAsset: AppImages.lock,
      summaryFields: const ['photoVisibility'],
      fields: [
        ProfileFieldSpec(
          id: 'photoVisibility',
          label: l10n.wf_edit_photo_visibility,
          kind: ProfileFieldKind.choice,
          required: true,
          options: photoVisibilityOptions(l10n),
          read: (draft) => draft.photoVisibility,
          write:
              (draft, value) =>
                  draft.copyWith(photoVisibility: value as String),
        ),
        ProfileFieldSpec(
          id: 'allowPhotoRequests',
          label: l10n.wf_edit_allow_photo_requests,
          kind: ProfileFieldKind.toggle,
          read: (draft) => draft.allowPhotoRequests,
          write:
              (draft, value) =>
                  draft.copyWith(allowPhotoRequests: value == true),
        ),
        ProfileFieldSpec(
          id: 'showInPublic',
          label: l10n.wf_edit_show_in_public,
          kind: ProfileFieldKind.toggle,
          read: (draft) => draft.showInPublic,
          write: (draft, value) => draft.copyWith(showInPublic: value == true),
        ),
      ],
    ),
  ];
}

/// The Figma persona, shown only while the member has never saved a draft.
///
/// Free-text answers use the localized demo copy so the review screen looks
/// populated; every coded answer uses the same code the wizard persists.
ProfileDraft buildProfileDraftSeed(AppLocalizations l10n) {
  return ProfileDraft(
    nationality: 'saudi',
    maritalStatus: 'never',
    housing: 'family',
    contactOwner: 'mine',
    contactPhone: '+966 55 123 4821',
    degree: 'bachelor',
    major: l10n.wf_demo_major,
    university: l10n.wf_demo_university,
    jobTitle: l10n.wf_interior_designer,
    sector: 'private',
    employment: 'employed',
    height: 165,
    weightMin: 55,
    weightMax: 65,
    build: 'average',
    skinTone: 'wheat',
    eyeColor: 'brown',
    smoking: 'no',
    hobbies: const <String>['sport', 'travel', 'reading'],
    travel: 'sometimes',
    sport: '3x',
    traits: const <String>['faith', 'family', 'kind'],
    communication: 'messages',
    readiness: 'soon',
    children: 'flexible',
    familyInvolvement: 'fromStart',
    religion: 'muslim',
    sect: 'sunni',
    partnerMaritalStatus: 'never',
    partnerAgeMin: 29,
    partnerAgeMax: 38,
    partnerHeightMin: 170,
    partnerHeightMax: 190,
    partnerChildren: 'flexible',
    partnerReadiness: 'soon',
    hasGuardian: true,
    guardianName: l10n.wf_demo_guardian_name,
    guardianRelation: 'father',
    guardianPhone: '+966 5X XXX 4821',
    photoVisibility: 'blurred',
    allowPhotoRequests: true,
    showInPublic: true,
  );
}

ProfileSectionSpec? findProfileSection(
  List<ProfileSectionSpec> sections,
  String id,
) {
  for (final section in sections) {
    if (section.id == id) return section;
  }
  return null;
}

ProfileFieldSpec? findProfileField(ProfileSectionSpec section, String id) {
  for (final field in section.fields) {
    if (field.id == id) return field;
  }
  return null;
}

List<String> _codes(Object? value) {
  if (value is! List) return const <String>[];
  return value.whereType<String>().toList(growable: false);
}

/// `true` when the field has no usable value.
bool isProfileValueEmpty(ProfileFieldSpec field, Object? value) {
  switch (field.kind) {
    case ProfileFieldKind.toggle:
      return false;
    case ProfileFieldKind.text:
    case ProfileFieldKind.multiline:
    case ProfileFieldKind.choice:
      return value is! String || value.trim().isEmpty;
    case ProfileFieldKind.multiChoice:
      return value is! List || value.isEmpty;
    case ProfileFieldKind.range:
      return profileRangeOf(value) == null;
    case ProfileFieldKind.stepper:
      return value is! int || value <= 0;
  }
}

bool isProfileSectionComplete(ProfileSectionSpec section, ProfileDraft draft) {
  var hasValue = false;
  for (final field in section.fields) {
    final empty = isProfileValueEmpty(field, field.read(draft));
    if (field.required && empty) return false;
    // A toggle always carries a value, so it must not mark a section that has
    // no data of its own (e.g. guardian, while it is switched off) complete.
    if (!empty && field.kind != ProfileFieldKind.toggle) hasValue = true;
  }
  return hasValue;
}

/// Inclusive `[start, end]` of a range field, or `null` when it is unset.
({int start, int end})? profileRangeOf(Object? value) {
  if (value is List && value.length >= 2) {
    final start = value[0];
    final end = value[1];
    if (start is int && end is int && start > 0 && end > 0) {
      return (start: start, end: end);
    }
  }
  return null;
}

/// Human-readable value for the hub summary and the field previews.
String profileValueLabel(
  ProfileFieldSpec field,
  Object? value,
  AppLocalizations l10n,
) {
  switch (field.kind) {
    case ProfileFieldKind.text:
    case ProfileFieldKind.multiline:
      return value is String ? value.trim() : '';
    case ProfileFieldKind.choice:
      if (value is! String) return '';
      return optionLabel(field.options, value);
    case ProfileFieldKind.multiChoice:
      return joinLabels(field.options, _codes(value));
    case ProfileFieldKind.range:
      final range = profileRangeOf(value);
      if (range == null) return '';
      final format = NumberFormat.decimalPattern(l10n.localeName);
      final start = format.format(range.start);
      final end = format.format(range.end);
      return field.unit.isEmpty ? '$start–$end' : '$start–$end ${field.unit}';
    case ProfileFieldKind.stepper:
      if (value is! int || value <= 0) return '';
      final number = NumberFormat.decimalPattern(l10n.localeName).format(value);
      return field.unit.isEmpty ? number : '$number ${field.unit}';
    case ProfileFieldKind.toggle:
      return '';
  }
}

/// One-line preview of a section on the hub.
String profileSectionSummary(
  ProfileSectionSpec section,
  ProfileDraft draft,
  AppLocalizations l10n,
) {
  final parts = <String>[];
  for (final id in section.summaryFields) {
    final field = findProfileField(section, id);
    if (field == null) continue;
    final label = profileValueLabel(field, field.read(draft), l10n);
    if (label.isNotEmpty) parts.add(label);
  }
  return parts.isEmpty ? l10n.wf_edit_not_set : parts.join(' · ');
}
