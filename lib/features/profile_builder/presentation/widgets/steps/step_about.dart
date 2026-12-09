import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/theme/global_theme_ext.dart';
import '../../../../../core/widgets/wefaq/wefaq.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 1 — basic details and the private contact number.
class StepAbout extends StatelessWidget {
  const StepAbout({super.key, required this.draft, required this.onChanged});

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final now = DateTime.now();
    final earliestBirthDate = DateTime(now.year - 100, now.month, now.day);
    final latestBirthDate = DateTime(now.year - 18, now.month, now.day);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step1_title,
          subtitle: l10n.wf_pb_step1_sub,
        ),
        const SizedBox(height: 20),
        WizardTextField(
          label: l10n.wf_reg_first_name,
          isRequired: true,
          value: draft.firstName,
          hint: l10n.wf_first_name_hint,
          onChanged: (value) => onChanged(draft.copyWith(firstName: value)),
        ),
        const SizedBox(height: 14),
        WizardTextField(
          label: l10n.wf_reg_last_name,
          isRequired: true,
          value: draft.lastName,
          hint: l10n.wf_last_name_hint,
          onChanged: (value) => onChanged(draft.copyWith(lastName: value)),
        ),
        const SizedBox(height: 18),
        WizardChoiceGroup(
          label: l10n.wf_reg_gender,
          isRequired: true,
          options: genderOptions(l10n),
          selected: [draft.gender],
          onChanged: (value) => onChanged(draft.copyWith(gender: value)),
        ),
        const SizedBox(height: 18),
        WizardDateField(
          label: l10n.wf_reg_dob,
          isRequired: true,
          value: draft.dateOfBirth,
          firstDate: earliestBirthDate,
          lastDate: latestBirthDate,
          onChanged: (value) => onChanged(draft.copyWith(dateOfBirth: value)),
        ),
        const SizedBox(height: 18),
        WizardChoiceGroup(
          label: l10n.wf_reg_on_behalf,
          isRequired: true,
          options: onBehalfOptions(l10n),
          selected: ['${draft.onBehalf}'],
          onChanged:
              (value) => onChanged(
                draft.copyWith(onBehalf: int.tryParse(value) ?? draft.onBehalf),
              ),
        ),
        const SizedBox(height: 22),
        WizardSelectField(
          label: l10n.wf_pb_nationality,
          isRequired: true,
          options: nationalityOptions(l10n),
          value: draft.nationality,
          onChanged: (value) => onChanged(draft.copyWith(nationality: value)),
        ),
        const SizedBox(height: 18),
        WizardChoiceGroup(
          label: l10n.wf_marital_status,
          isRequired: true,
          options: maritalStatusOptions(l10n),
          selected: [draft.maritalStatus],
          onChanged:
              (value) => onChanged(
                draft.copyWith(
                  maritalStatus: value,
                  maritalStatusId: maritalStatusIdFor(value),
                ),
              ),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_pb_housing,
          isRequired: true,
          options: housingOptions(l10n),
          value: draft.housing,
          onChanged: (value) => onChanged(draft.copyWith(housing: value)),
        ),
        const SizedBox(height: 22),
        WefaqCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: context.brandTint,
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.tileRadius,
                      ),
                    ),
                    child: Icon(
                      Icons.lock_outline_rounded,
                      size: 19,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.wf_pb_contact_card_title,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 13,
                            height: 1.5,
                            fontWeight: FontWeight.w700,
                            color: context.inkColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          l10n.wf_pb_contact_card_body,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 10.5,
                            height: 1.6,
                            color: context.mutedColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              WizardChoiceGroup(
                label: l10n.wf_pb_contact_owner,
                options: contactOwnerOptions(l10n),
                selected: [draft.contactOwner],
                onChanged:
                    (value) => onChanged(draft.copyWith(contactOwner: value)),
              ),
              const SizedBox(height: 14),
              WizardTextField(
                label: l10n.wf_pb_contact_number,
                isRequired: true,
                value: draft.contactPhone,
                hint: l10n.wf_reg_phone_hint,
                keyboardType: TextInputType.phone,
                onChanged:
                    (value) => onChanged(draft.copyWith(contactPhone: value)),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.shield_outlined,
                    size: 14,
                    color: context.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      l10n.wf_pb_contact_note,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        height: 1.6,
                        color: context.mutedColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        WefaqCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.healing_outlined,
                    size: 20,
                    color: context.colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.wf_pb_health_title,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: context.inkColor,
                          ),
                        ),
                        Text(
                          l10n.wf_pb_health_sub,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 10.5,
                            color: context.mutedColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              WizardTextField(
                label: l10n.wf_pb_health_field,
                isOptional: true,
                value: draft.healthNote,
                maxLines: 3,
                minLines: 2,
                onChanged:
                    (value) => onChanged(draft.copyWith(healthNote: value)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
