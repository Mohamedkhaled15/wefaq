import '../../../../l10n/app_localizations.dart';

/// One selectable option: a persisted code plus its localized label.
class WizardOption {
  const WizardOption(this.value, this.label);

  final String value;
  final String label;
}

String optionLabel(
  List<WizardOption> options,
  String value, {
  String placeholder = '',
}) {
  for (final option in options) {
    if (option.value == value) return option.label;
  }
  return placeholder;
}

String joinLabels(List<WizardOption> options, List<String> values) {
  final labels =
      values
          .map((value) => optionLabel(options, value))
          .where((label) => label.isNotEmpty)
          .toList();
  return labels.join(' · ');
}

List<WizardOption> nationalityOptions(AppLocalizations l10n) => [
  WizardOption('saudi', l10n.wf_opt_saudi),
  WizardOption('emirati', l10n.wf_uae),
  WizardOption('egyptian', l10n.wf_opt_egyptian),
  WizardOption('jordanian', l10n.wf_opt_jordanian),
  WizardOption('syrian', l10n.wf_opt_syrian),
  WizardOption('other', l10n.wf_opt_other),
];

List<WizardOption> maritalStatusOptions(AppLocalizations l10n) => [
  WizardOption('never', l10n.wf_opt_never),
  WizardOption('married', l10n.wf_married),
  WizardOption('divorced', l10n.wf_divorced),
  WizardOption('widowed', l10n.wf_widowed),
];

/// Backend marital status ids from the live registration options.
int maritalStatusIdFor(String code) => switch (code) {
  'divorced' => 1,
  'never' => 2,
  'married' => 3,
  'widowed' => 4,
  _ => 0,
};

List<WizardOption> genderOptions(AppLocalizations l10n) => [
  WizardOption('male', l10n.wf_male),
  WizardOption('female', l10n.wf_female),
];

/// On-behalf ids from the live registration options (default is myself).
List<WizardOption> onBehalfOptions(AppLocalizations l10n) => [
  WizardOption('2', l10n.wf_reg_on_behalf_myself),
  WizardOption('6', l10n.wf_reg_on_behalf_son),
  WizardOption('4', l10n.wf_reg_on_behalf_sister),
  WizardOption('5', l10n.wf_reg_on_behalf_brother),
  WizardOption('1', l10n.wf_reg_on_behalf_relative),
  WizardOption('8', l10n.wf_reg_on_behalf_friend),
];

List<WizardOption> housingOptions(AppLocalizations l10n) => [
  WizardOption('family', l10n.wf_opt_housing_family),
  WizardOption('alone', l10n.wf_opt_housing_alone),
  WizardOption('other', l10n.wf_opt_housing_other),
];

List<WizardOption> contactOwnerOptions(AppLocalizations l10n) => [
  WizardOption('mine', l10n.wf_pb_contact_mine),
  WizardOption('guardian', l10n.wf_pb_contact_guardian),
];

List<WizardOption> degreeOptions(AppLocalizations l10n) => [
  WizardOption('diploma', l10n.wf_opt_diploma),
  WizardOption('bachelor', l10n.wf_opt_bachelor),
  WizardOption('master', l10n.wf_opt_master),
  WizardOption('phd', l10n.wf_opt_phd),
];

List<WizardOption> sectorOptions(AppLocalizations l10n) => [
  WizardOption('private', l10n.wf_opt_sector_private),
  WizardOption('public', l10n.wf_opt_sector_public),
  WizardOption('nonprofit', l10n.wf_opt_sector_nonprofit),
];

List<WizardOption> employmentOptions(AppLocalizations l10n) => [
  WizardOption('employed', l10n.wf_opt_emp_employed),
  WizardOption('freelance', l10n.wf_opt_emp_freelance),
  WizardOption('student', l10n.wf_opt_emp_student),
  WizardOption('other', l10n.wf_opt_emp_other),
];

List<WizardOption> buildOptions(AppLocalizations l10n) => [
  WizardOption('slim', l10n.wf_opt_build_slim),
  WizardOption('average', l10n.wf_opt_build_average),
  WizardOption('athletic', l10n.wf_opt_build_athletic),
  WizardOption('full', l10n.wf_opt_build_full),
];

List<WizardOption> skinOptions(AppLocalizations l10n) => [
  WizardOption('fair', l10n.wf_opt_skin_fair),
  WizardOption('wheat', l10n.wf_opt_skin_wheat),
  WizardOption('tan', l10n.wf_opt_skin_tan),
  WizardOption('brown', l10n.wf_opt_skin_brown),
];

List<WizardOption> eyeColorOptions(AppLocalizations l10n) => [
  WizardOption('brown', l10n.wf_opt_eye_brown),
  WizardOption('hazel', l10n.wf_opt_eye_hazel),
  WizardOption('green', l10n.wf_opt_eye_green),
  WizardOption('blue', l10n.wf_opt_eye_blue),
];

List<WizardOption> smokingOptions(AppLocalizations l10n) => [
  WizardOption('no', l10n.wf_opt_smoke_no),
  WizardOption('yes', l10n.wf_opt_smoke_yes),
  WizardOption('quit', l10n.wf_opt_smoke_quit),
];

List<WizardOption> hobbyOptions(AppLocalizations l10n) => [
  WizardOption('sport', l10n.wf_opt_hobby_sport),
  WizardOption('travel', l10n.wf_opt_hobby_travel),
  WizardOption('reading', l10n.wf_opt_hobby_reading),
  WizardOption('cooking', l10n.wf_opt_hobby_cooking),
  WizardOption('nature', l10n.wf_opt_hobby_nature),
  WizardOption('art', l10n.wf_opt_hobby_art),
];

List<WizardOption> travelOptions(AppLocalizations l10n) => [
  WizardOption('often', l10n.wf_opt_travel_often),
  WizardOption('sometimes', l10n.wf_opt_travel_sometimes),
  WizardOption('rarely', l10n.wf_opt_travel_rarely),
];

List<WizardOption> sportOptions(AppLocalizations l10n) => [
  WizardOption('3x', l10n.wf_opt_sport_3x),
  WizardOption('daily', l10n.wf_opt_sport_daily),
  WizardOption('rarely', l10n.wf_opt_sport_rarely),
];

List<WizardOption> traitOptions(AppLocalizations l10n) => [
  WizardOption('faith', l10n.wf_pb_trait_faith),
  WizardOption('family', l10n.wf_pb_trait_family),
  WizardOption('ambitious', l10n.wf_pb_trait_ambitious),
  WizardOption('kind', l10n.wf_pb_trait_kind),
  WizardOption('honest', l10n.wf_pb_trait_honest),
  WizardOption('humorous', l10n.wf_pb_trait_humorous),
  WizardOption('calm', l10n.wf_pb_trait_calm),
  WizardOption('cultured', l10n.wf_pb_trait_cultured),
  WizardOption('responsible', l10n.wf_pb_trait_responsible),
  WizardOption('patient', l10n.wf_pb_trait_patient),
];

List<WizardOption> communicationOptions(AppLocalizations l10n) => [
  WizardOption('messages', l10n.wf_pb_comm_messages),
  WizardOption('calls', l10n.wf_pb_comm_calls),
  WizardOption('meetings', l10n.wf_pb_comm_meetings),
];

List<WizardOption> readinessOptions(AppLocalizations l10n) => [
  WizardOption('soon', l10n.wf_opt_ready_soon),
  WizardOption('open', l10n.wf_opt_ready_open),
  WizardOption('unsure', l10n.wf_opt_ready_unsure),
];

List<WizardOption> childrenOptions(AppLocalizations l10n) => [
  WizardOption('yes', l10n.wf_opt_children_yes),
  WizardOption('later', l10n.wf_opt_children_later),
  WizardOption('flexible', l10n.wf_opt_flexible),
];

List<WizardOption> familyInvolvementOptions(AppLocalizations l10n) => [
  WizardOption('fromStart', l10n.wf_pb_family_from_start),
  WizardOption('afterAgreement', l10n.wf_pb_family_after),
  WizardOption('private', l10n.wf_pb_family_private),
];

List<WizardOption> religionOptions(AppLocalizations l10n) => [
  WizardOption('muslim', l10n.wf_muslim),
  WizardOption('christian', l10n.wf_opt_religion_christian),
  WizardOption('other', l10n.wf_opt_religion_other),
];

List<WizardOption> sectOptions(AppLocalizations l10n) => [
  WizardOption('sunni', l10n.wf_opt_sect_sunni),
  WizardOption('shia', l10n.wf_opt_sect_shia),
  WizardOption('ibadi', l10n.wf_opt_sect_ibadi),
  WizardOption('private', l10n.wf_opt_sect_private),
];

List<WizardOption> partnerNationalityOptions(AppLocalizations l10n) => [
  WizardOption('', l10n.wf_pb_any),
  ...nationalityOptions(l10n),
];

List<WizardOption> guardianRelationOptions(AppLocalizations l10n) => [
  WizardOption('father', l10n.wf_opt_rel_father),
  WizardOption('mother', l10n.wf_opt_rel_mother),
  WizardOption('brother', l10n.wf_opt_rel_brother),
  WizardOption('other', l10n.wf_opt_rel_other),
];

List<WizardOption> photoVisibilityOptions(AppLocalizations l10n) => [
  WizardOption('public', l10n.wf_opt_photo_public),
  WizardOption('blurred', l10n.wf_opt_photo_blurred),
  WizardOption('hidden', l10n.wf_opt_photo_hidden),
];

List<WizardOption> identityTypeOptions(AppLocalizations l10n) => [
  WizardOption('nationalId', l10n.wf_pb_identity_national),
  WizardOption('iqama', l10n.wf_pb_identity_iqama),
  WizardOption('passport', l10n.wf_pb_identity_passport),
];
