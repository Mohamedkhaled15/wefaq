import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/member_interaction.dart';
import '../../domain/entities/public_profile.dart';
import 'profile_info_section.dart';

/// Scrollable profile content below the photo header.
class ProfileDetailBody extends StatelessWidget {
  const ProfileDetailBody({
    super.key,
    required this.detail,
    required this.isActionRunning,
    required this.photoRequested,
    required this.galleryRequested,
    this.onRequestPhoto,
    this.onViewContact,
    this.onRequestGallery,
  });

  final ProfileDetail detail;
  final bool isActionRunning;
  final bool photoRequested;
  final bool galleryRequested;
  final VoidCallback? onRequestPhoto;
  final VoidCallback? onViewContact;
  final VoidCallback? onRequestGallery;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final profile = detail.profile;
    final interaction = detail.interaction;
    final locked = profile.photoLocked(interaction);

    final displayName = profile.displayName;
    final hasAge = profile.age.trim().isNotEmpty;
    final title =
        hasAge && displayName.isNotEmpty
            ? l10n.wf_name_age(displayName, profile.age.trim())
            : displayName;

    final metaPills = <Widget>[
      if (profile.maritalStatus.trim().isNotEmpty)
        WefaqPill(
          text: profile.maritalStatus.trim(),
          tone: WefaqPillTone.muted,
          dense: true,
        ),
      if (profile.religion.trim().isNotEmpty)
        WefaqPill(
          text: profile.religion.trim(),
          tone: WefaqPillTone.muted,
          dense: true,
        ),
      if (profile.residenceCountry.trim().isNotEmpty)
        WefaqPill(
          text: profile.residenceCountry.trim(),
          tone: WefaqPillTone.muted,
          icon: Icons.public_rounded,
          dense: true,
        ),
      if (profile.presentCity.trim().isNotEmpty)
        WefaqPill(
          text: profile.presentCity.trim(),
          tone: WefaqPillTone.muted,
          icon: Icons.place_outlined,
          dense: true,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 22,
                        height: 1.3,
                        fontWeight: FontWeight.w700,
                        color: context.inkColor,
                      ),
                    ),
                  if (profile.code.trim().isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      '${l10n.common_screen_member_id}${profile.code.trim()}',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        height: 1.5,
                        color: context.mutedColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (locked) ...[
              const SizedBox(width: 8),
              _RequestPhotoButton(
                requested: photoRequested,
                isBusy: isActionRunning,
                onTap: onRequestPhoto,
              ),
            ],
          ],
        ),
        if (metaPills.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 6, runSpacing: 6, children: metaPills),
        ],
        if (profile.profileMatch != null && profile.profileMatch! > 0) ...[
          const SizedBox(height: 16),
          _CompatibilityCard(score: profile.profileMatch!),
        ],
        if (profile.introduction.trim().isNotEmpty) ...[
          const SizedBox(height: 20),
          ProfileSectionHeading(title: l10n.wf_about),
          const SizedBox(height: 8),
          Text(
            profile.introduction.trim(),
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 12,
              height: 1.9,
              color: context.mutedColor,
            ),
          ),
        ],
        const SizedBox(height: 18),
        _ContactSection(
          profile: profile,
          isActionRunning: isActionRunning,
          onViewContact: onViewContact,
        ),
        _GallerySection(
          profile: profile,
          interaction: interaction,
          isActionRunning: isActionRunning,
          requested: galleryRequested,
          onRequestGallery: onRequestGallery,
        ),
        ProfileInfoSection(
          title: l10n.pp_basic_information,
          rows: [
            ProfileInfoRowData(
              l10n.manage_profile_gender,
              profile.gender.trim(),
            ),
            ProfileInfoRowData(l10n.wf_age, profile.age.trim()),
            ProfileInfoRowData(
              l10n.manage_profile_marital_status,
              profile.maritalStatus.trim(),
            ),
            ProfileInfoRowData(
              l10n.manage_profile_religion,
              profile.religion.trim(),
            ),
            ProfileInfoRowData(
              l10n.manage_profile_caste,
              profile.caste.trim(),
            ),
            ProfileInfoRowData(
              l10n.manage_profile_mother_tongue,
              profile.motherTongue.trim(),
            ),
            ProfileInfoRowData(
              l10n.manage_profile_onbehalf,
              profile.onBehalf.trim(),
            ),
            ProfileInfoRowData(
              l10n.manage_profile_number_of_child,
              profile.noOfChildren.trim(),
            ),
            ProfileInfoRowData(
              l10n.wf_mahr,
              [
                profile.mahrAmount.trim(),
                profile.mahrCurrency.trim(),
              ].where((part) => part.isNotEmpty).join(' '),
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_present_address,
          rows: _addressRows(
            context,
            country: profile.presentCountry,
            state: profile.presentState,
            city: profile.presentCity,
            postalCode: profile.presentPostalCode,
          ),
        ),
        ProfileInfoSection(
          title: l10n.pp_permanent_address,
          rows: _addressRows(
            context,
            country: profile.permanentCountry,
            state: profile.permanentState,
            city: profile.permanentCity,
            postalCode: profile.permanentPostalCode,
          ),
        ),
        ProfileTimelineSection(
          title: l10n.pp_education_details,
          entries: profile.education,
        ),
        ProfileTimelineSection(
          title: l10n.pp_career_details,
          entries: profile.career,
        ),
        ProfileInfoSection(
          title: l10n.pp_physical_attributes,
          rows: [
            ProfileInfoRowData(l10n.manage_profile_height, profile.height),
            ProfileInfoRowData(l10n.manage_profile_weight, profile.weight),
            ProfileInfoRowData(l10n.manage_profile_eye_color, profile.eyeColor),
            ProfileInfoRowData(
              l10n.manage_profile_hair_color,
              profile.hairColor,
            ),
            ProfileInfoRowData(l10n.manage_profile_complexion, profile.complexion),
            ProfileInfoRowData(l10n.manage_profile_blood_group, profile.bloodGroup),
            ProfileInfoRowData(l10n.manage_profile_body_type, profile.bodyType),
            ProfileInfoRowData(l10n.manage_profile_body_art, profile.bodyArt),
            ProfileInfoRowData(l10n.manage_profile_disability, profile.disability),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_language,
          rows: [
            ProfileInfoRowData(
              l10n.public_profile_mother_tounge,
              profile.motherTongue,
            ),
            ProfileInfoRowData(
              l10n.public_profile_known_language,
              profile.knownLanguages.join(', '),
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_hobbies_interest,
          rows: [
            ProfileInfoRowData(l10n.manage_profile_hobbies, profile.hobbies),
            ProfileInfoRowData(l10n.manage_profile_interests, profile.interests),
            ProfileInfoRowData(l10n.manage_profile_music, profile.music),
            ProfileInfoRowData(l10n.manage_profile_books, profile.books),
            ProfileInfoRowData(l10n.manage_profile_movies, profile.movies),
            ProfileInfoRowData(l10n.manage_profile_tv_shows, profile.tvShows),
            ProfileInfoRowData(l10n.manage_profile_sports, profile.sports),
            ProfileInfoRowData(
              l10n.manage_profile_fitness_activities,
              profile.fitnessActivities,
            ),
            ProfileInfoRowData(l10n.manage_profile_cuisines, profile.cuisines),
            ProfileInfoRowData(
              l10n.manage_profile_dress_styles,
              profile.dressStyles,
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_personal_attitude,
          rows: [
            ProfileInfoRowData(l10n.public_profile_affection, profile.affection),
            ProfileInfoRowData(l10n.public_profile_humor, profile.humor),
            ProfileInfoRowData(
              l10n.public_profile_political_view,
              profile.politicalViews,
            ),
            ProfileInfoRowData(
              l10n.public_profile_religious_service,
              profile.religiousService,
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_residency_information,
          rows: [
            ProfileInfoRowData(
              l10n.public_profile_birth_country,
              profile.birthCountry,
            ),
            ProfileInfoRowData(
              l10n.public_profile_residency_country,
              profile.residenceCountry,
            ),
            ProfileInfoRowData(
              l10n.public_profile_growup_country,
              profile.growUpCountry,
            ),
            ProfileInfoRowData(
              l10n.public_profile_immigration_status,
              profile.immigrationStatus,
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_spiritual_social,
          rows: [
            ProfileInfoRowData(l10n.manage_profile_ethnicity, profile.ethnicity),
            ProfileInfoRowData(
              l10n.manage_profile_personal_value,
              profile.personalValue,
            ),
            ProfileInfoRowData(
              l10n.manage_profile_community_val,
              profile.communityValue,
            ),
            ProfileInfoRowData(l10n.wf_religious_level, profile.religiousLevel),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_life_style,
          rows: [
            ProfileInfoRowData(l10n.manage_profile_diet, profile.diet),
            ProfileInfoRowData(l10n.manage_profile_drink, profile.drink),
            ProfileInfoRowData(l10n.manage_profile_smoke, profile.smoke),
            ProfileInfoRowData(
              l10n.manage_profile_living_with,
              profile.livingWith,
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_astronomic_information,
          rows: [
            ProfileInfoRowData(l10n.manage_profile_sun_sign, profile.sunSign),
            ProfileInfoRowData(l10n.manage_profile_moon_sign, profile.moonSign),
            ProfileInfoRowData(
              l10n.manage_profile_time_of_birth,
              profile.timeOfBirth,
            ),
            ProfileInfoRowData(
              l10n.manage_profile_city_of_birth,
              profile.cityOfBirth,
            ),
          ],
        ),
        ProfileInfoSection(
          title: l10n.pp_family_information,
          rows: [
            ProfileInfoRowData(l10n.manage_profile_father, profile.father),
            ProfileInfoRowData(
              l10n.wf_father_occupation,
              profile.fatherOccupation,
            ),
            ProfileInfoRowData(l10n.manage_profile_mother, profile.mother),
            ProfileInfoRowData(
              l10n.wf_mother_occupation,
              profile.motherOccupation,
            ),
            ProfileInfoRowData(l10n.manage_profile_sibling, profile.siblings),
            ProfileInfoRowData(l10n.wf_brothers, profile.noOfBrothers),
            ProfileInfoRowData(l10n.wf_sisters, profile.noOfSisters),
            ProfileInfoRowData(l10n.wf_about_parents, profile.aboutParents),
            ProfileInfoRowData(l10n.wf_about_siblings, profile.aboutSiblings),
            ProfileInfoRowData(l10n.wf_about_relatives, profile.aboutRelatives),
          ],
        ),
        ProfileInfoSection(
          title: l10n.public_profile_Partner_expectation,
          rows: _partnerRows(context, profile.partnerExpectation),
        ),
      ],
    );
  }

  List<ProfileInfoRowData> _addressRows(
    BuildContext context, {
    required String country,
    required String state,
    required String city,
    required String postalCode,
  }) {
    final l10n = AppStrings.of(context);
    return [
      ProfileInfoRowData(l10n.public_profile_country, country),
      ProfileInfoRowData(l10n.public_profile_state, state),
      ProfileInfoRowData(l10n.public_profile_city, city),
      ProfileInfoRowData(l10n.public_profile_postal_code, postalCode),
    ];
  }

  List<ProfileInfoRowData> _partnerRows(
    BuildContext context,
    ProfilePartnerExpectation partner,
  ) {
    final l10n = AppStrings.of(context);
    String value(String raw) {
      final trimmed = raw.trim();
      if (trimmed.toLowerCase() == 'dose_not_matter') return l10n.wf_pb_any;
      return trimmed;
    }

    return [
      ProfileInfoRowData(
        l10n.manage_profile_general_req,
        value(partner.general),
      ),
      ProfileInfoRowData(
        l10n.manage_profile_marital_status,
        value(partner.maritalStatus),
      ),
      ProfileInfoRowData(
        l10n.manage_profile_children_acceptable,
        value(partner.childrenAcceptable),
      ),
      ProfileInfoRowData(
        l10n.manage_profile_education,
        value(partner.education),
      ),
      ProfileInfoRowData(
        l10n.manage_profile_profession,
        value(partner.profession),
      ),
      ProfileInfoRowData(
        l10n.manage_profile_smoking_acceptable,
        value(partner.smokingAcceptable),
      ),
      ProfileInfoRowData(
        l10n.manage_profile_drinking_acceptable,
        value(partner.drinkingAcceptable),
      ),
      ProfileInfoRowData(l10n.manage_profile_diet, value(partner.diet)),
      ProfileInfoRowData(l10n.manage_profile_body_type, value(partner.bodyType)),
      ProfileInfoRowData(
        l10n.manage_profile_personal_value,
        value(partner.personalValue),
      ),
      ProfileInfoRowData(l10n.manage_profile_manglik, value(partner.manglik)),
      ProfileInfoRowData(l10n.public_profile_Lang, value(partner.language)),
      ProfileInfoRowData(
        l10n.manage_profile_complexion,
        value(partner.complexion),
      ),
    ];
  }
}

class _RequestPhotoButton extends StatelessWidget {
  const _RequestPhotoButton({
    required this.requested,
    required this.isBusy,
    this.onTap,
  });

  final bool requested;
  final bool isBusy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final enabled = !requested && !isBusy && onTap != null;
    final primary = context.colorScheme.primary;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: context.cardColor,
          borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
          border: WefaqStyle.hairlineOf(context),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isBusy)
              SizedBox(
                width: 13,
                height: 13,
                child: CircularProgressIndicator(strokeWidth: 2, color: primary),
              )
            else
              Icon(
                requested
                    ? Icons.check_circle_outline_rounded
                    : Icons.image_outlined,
                size: 13,
                color: requested ? context.mutedColor : primary,
              ),
            const SizedBox(width: 5),
            Text(
              requested ? l10n.wf_photo_requested : l10n.wf_request_photo,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: requested ? context.mutedColor : primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompatibilityCard extends StatelessWidget {
  const _CompatibilityCard({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final primary = context.colorScheme.primary;

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(color: primary, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              l10n.wf_match_percent('$score'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                height: 1.2,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wf_strong_match,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.wf_match_basis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    height: 1.5,
                    color: context.mutedColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection({
    required this.profile,
    required this.isActionRunning,
    this.onViewContact,
  });

  final PublicProfile profile;
  final bool isActionRunning;
  final VoidCallback? onViewContact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionHeading(title: l10n.pp_contact_details),
          const SizedBox(height: 8),
          if (profile.viewContactCheck)
            WefaqCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (profile.email.trim().isNotEmpty)
                    _ContactRow(
                      icon: Icons.email_outlined,
                      label: l10n.public_profile_email,
                      value: profile.email.trim(),
                    ),
                  if (profile.email.trim().isNotEmpty &&
                      profile.contactPhone.trim().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Divider(height: 1, color: context.hairlineColor),
                    ),
                  if (profile.contactPhone.trim().isNotEmpty)
                    _ContactRow(
                      icon: Icons.phone_outlined,
                      label: l10n.public_profile_contact_number,
                      value: profile.contactPhone.trim(),
                    ),
                  if (!profile.hasContactDetails)
                    Text(
                      l10n.wf_pb_not_set,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 11,
                        color: context.mutedColor,
                      ),
                    ),
                ],
              ),
            )
          else
            WefaqCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 16,
                        color: context.mutedColor,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.wf_edit_contact_phone_hint,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11,
                            height: 1.6,
                            color: context.mutedColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    title: l10n.wf_view_contact,
                    icon: Icons.visibility_outlined,
                    type: AppButtonType.outlined,
                    backgroundColor: context.cardColor,
                    borderColor: context.hairlineColor,
                    isLoading: isActionRunning,
                    isDisabled: isActionRunning,
                    onPressed: onViewContact,
                    height: 44,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: context.mutedColor),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 10,
                  height: 1.5,
                  color: context.mutedColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  color: context.inkColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GallerySection extends StatelessWidget {
  const _GallerySection({
    required this.profile,
    required this.interaction,
    required this.isActionRunning,
    required this.requested,
    this.onRequestGallery,
  });

  final PublicProfile profile;
  final MemberInteraction interaction;
  final bool isActionRunning;
  final bool requested;
  final VoidCallback? onRequestGallery;

  @override
  Widget build(BuildContext context) {
    if (profile.galleryImages.isEmpty) return const SizedBox.shrink();
    final l10n = AppStrings.of(context);
    final unlocked = interaction.galleryViewRequestStatus;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionHeading(title: l10n.profile_screen_gallery),
          const SizedBox(height: 8),
          if (unlocked)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: profile.galleryImages.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder:
                  (context, index) => AppImage(
                    path: profile.galleryImages[index],
                    borderRadius: WefaqStyle.tileRadius,
                  ),
            )
          else
            WefaqCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 16,
                        color: context.mutedColor,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.wf_gallery_locked,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: context.inkColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    title:
                        requested
                            ? l10n.wf_gallery_requested
                            : l10n.wf_gallery_request,
                    icon:
                        requested
                            ? Icons.check_circle_outline_rounded
                            : Icons.photo_library_outlined,
                    type: AppButtonType.outlined,
                    backgroundColor: context.cardColor,
                    borderColor: context.hairlineColor,
                    isLoading: isActionRunning && !requested,
                    isDisabled: isActionRunning || requested,
                    onPressed: requested ? null : onRequestGallery,
                    height: 44,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
