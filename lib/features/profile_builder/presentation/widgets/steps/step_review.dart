import 'dart:io';

import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/theme/global_theme_ext.dart';
import '../../../../../core/widgets/wefaq/wefaq.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 11 — final review before publishing.
class StepReview extends StatelessWidget {
  const StepReview({super.key, required this.draft, required this.onEdit});

  final ProfileDraft draft;
  final ValueChanged<int> onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final notSet = l10n.wf_pb_not_set;

    String label(List<WizardOption> options, String value) {
      final text = optionLabel(options, value);
      return text.isEmpty ? notSet : text;
    }

    String text(String value) => value.trim().isEmpty ? notSet : value;

    final parsedBirthDate = DateTime.tryParse(draft.dateOfBirth);
    final birthDateText =
        parsedBirthDate == null
            ? notSet
            : MaterialLocalizations.of(
              context,
            ).formatMediumDate(parsedBirthDate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step11_title,
          subtitle: l10n.wf_pb_step11_sub,
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: WefaqStyle.cardOf(context),
          child: Row(
            children: [
              Icon(
                Icons.verified_outlined,
                size: 22,
                color: context.colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.wf_pb_review_hint,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11.5,
                    height: 1.6,
                    color: context.mutedColor,
                  ),
                ),
              ),
              WefaqPill(
                text: '${draft.completionPercent}%',
                tone: WefaqPillTone.soft,
                dense: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _ReviewSection(
          title: l10n.wf_pb_review_about,
          stepIndex: 0,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_reg_first_name,
              value: text(draft.firstName),
            ),
            WizardInfoRow(
              label: l10n.wf_reg_last_name,
              value: text(draft.lastName),
            ),
            WizardInfoRow(
              label: l10n.wf_reg_gender,
              value: label(genderOptions(l10n), draft.gender),
            ),
            WizardInfoRow(label: l10n.wf_reg_dob, value: birthDateText),
            WizardInfoRow(
              label: l10n.wf_reg_on_behalf,
              value: label(onBehalfOptions(l10n), '${draft.onBehalf}'),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_nationality,
              value: label(nationalityOptions(l10n), draft.nationality),
            ),
            WizardInfoRow(
              label: l10n.wf_marital_status,
              value: label(maritalStatusOptions(l10n), draft.maritalStatus),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_housing,
              value: label(housingOptions(l10n), draft.housing),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_contact_number,
              value: text(draft.contactPhone),
            ),
            if (draft.healthNote.trim().isNotEmpty)
              WizardInfoRow(
                label: l10n.wf_pb_health_title,
                value: draft.healthNote,
              ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_education,
          stepIndex: 1,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_edit_degree,
              value: label(degreeOptions(l10n), draft.degree),
            ),
            WizardInfoRow(label: l10n.wf_edit_major, value: text(draft.major)),
            WizardInfoRow(
              label: l10n.wf_edit_university,
              value: text(draft.university),
            ),
            WizardInfoRow(label: l10n.wf_edit_job, value: text(draft.jobTitle)),
            WizardInfoRow(
              label: l10n.wf_edit_sector,
              value: label(sectorOptions(l10n), draft.sector),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_employment,
              value: label(employmentOptions(l10n), draft.employment),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_lifestyle,
          stepIndex: 3,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_edit_smoking,
              value: label(smokingOptions(l10n), draft.smoking),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_hobbies,
              value:
                  joinLabels(hobbyOptions(l10n), draft.hobbies).isEmpty
                      ? notSet
                      : joinLabels(hobbyOptions(l10n), draft.hobbies),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_travel,
              value: label(travelOptions(l10n), draft.travel),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_sport,
              value: label(sportOptions(l10n), draft.sport),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_step5_title,
          stepIndex: 4,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_pb_traits,
              value:
                  joinLabels(traitOptions(l10n), draft.traits).isEmpty
                      ? notSet
                      : joinLabels(traitOptions(l10n), draft.traits),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_communication,
              value: label(communicationOptions(l10n), draft.communication),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_partner_readiness,
              value: label(readinessOptions(l10n), draft.readiness),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_partner_children,
              value: label(childrenOptions(l10n), draft.children),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_values,
          stepIndex: 5,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_religion,
              value: label(religionOptions(l10n), draft.religion),
            ),
            if (draft.showSect)
              WizardInfoRow(
                label: l10n.wf_edit_sect,
                value: label(sectOptions(l10n), draft.sect),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_partner,
          stepIndex: 6,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_edit_partner_marital,
              value: label(
                maritalStatusOptions(l10n),
                draft.partnerMaritalStatus,
              ),
            ),
            WizardInfoRow(
              label: l10n.wf_edit_partner_children,
              value: label(childrenOptions(l10n), draft.partnerChildren),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_partner_age_range,
              value:
                  draft.partnerAgeMin > 0 && draft.partnerAgeMax > 0
                      ? '${draft.partnerAgeMin}–${draft.partnerAgeMax} ${l10n.wf_unit_year}'
                      : notSet,
            ),
            WizardInfoRow(
              label: l10n.wf_pb_partner_height_range,
              value:
                  draft.partnerHeightMin > 0 && draft.partnerHeightMax > 0
                      ? '${draft.partnerHeightMin}–${draft.partnerHeightMax} ${l10n.wf_unit_cm}'
                      : notSet,
            ),
            WizardInfoRow(
              label: l10n.wf_pb_partner_nationality,
              value: label(
                partnerNationalityOptions(l10n),
                draft.partnerNationality,
              ),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_partner_city,
              value: text(draft.partnerCity),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_guardian,
          stepIndex: 7,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_edit_guardian_name,
              value: draft.hasGuardian ? text(draft.guardianName) : notSet,
            ),
            if (draft.hasGuardian) ...[
              WizardInfoRow(
                label: l10n.wf_edit_guardian_relation,
                value: label(
                  guardianRelationOptions(l10n),
                  draft.guardianRelation,
                ),
              ),
              WizardInfoRow(
                label: l10n.wf_edit_guardian_phone,
                value: text(draft.guardianPhone),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_photos,
          stepIndex: 8,
          onEdit: onEdit,
          children: [
            if (draft.photoPaths.isEmpty)
              WizardInfoRow(label: l10n.wf_pb_photos_title, value: notSet)
            else
              SizedBox(
                height: 72,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: draft.photoPaths.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder:
                      (context, index) => ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          File(draft.photoPaths[index]),
                          width: 60,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (context, error, stackTrace) => Container(
                                width: 60,
                                color: context.tileColor,
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  size: 18,
                                  color: context.mutedColor,
                                ),
                              ),
                        ),
                      ),
                ),
              ),
            WizardInfoRow(
              label: l10n.wf_edit_photo_visibility,
              value: label(photoVisibilityOptions(l10n), draft.photoVisibility),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _ReviewSection(
          title: l10n.wf_pb_review_identity,
          stepIndex: 9,
          onEdit: onEdit,
          children: [
            WizardInfoRow(
              label: l10n.wf_pb_identity_type,
              value: label(identityTypeOptions(l10n), draft.identityType),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_identity_number,
              value: text(draft.identityNumber),
            ),
            WizardInfoRow(
              label: l10n.wf_pb_identity_front,
              value:
                  draft.identityFrontPath.isEmpty ? notSet : l10n.wf_pb_replace,
            ),
            WizardInfoRow(
              label: l10n.wf_pb_identity_selfie,
              value:
                  draft.identitySelfiePath.isEmpty
                      ? notSet
                      : l10n.wf_pb_replace,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          l10n.wf_pb_publish_note,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 10.5,
            height: 1.6,
            color: context.mutedColor,
          ),
        ),
      ],
    );
  }
}

class _ReviewSection extends StatelessWidget {
  const _ReviewSection({
    required this.title,
    required this.stepIndex,
    required this.onEdit,
    required this.children,
  });

  final String title;
  final int stepIndex;
  final ValueChanged<int> onEdit;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return WefaqCard(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
              ),
              InkWell(
                onTap: () => onEdit(stepIndex),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.edit_outlined,
                        size: 14,
                        color: context.colorScheme.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        AppStrings.of(context).wf_pb_edit,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    );
  }
}
