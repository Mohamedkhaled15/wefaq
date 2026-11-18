import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/widgets/wefaq/wefaq.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 7 — life partner preferences.
class StepPartner extends StatelessWidget {
  const StepPartner({super.key, required this.draft, required this.onChanged});

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step7_title,
          subtitle: l10n.wf_pb_step7_sub,
        ),
        const SizedBox(height: 22),
        WefaqSectionTitle(title: l10n.wf_pb_partner_family),
        WizardChoiceGroup(
          label: l10n.wf_edit_partner_marital,
          options: maritalStatusOptions(l10n),
          selected: [draft.partnerMaritalStatus],
          onChanged:
              (value) => onChanged(draft.copyWith(partnerMaritalStatus: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_partner_children,
          options: childrenOptions(l10n),
          value: draft.partnerChildren,
          onChanged:
              (value) => onChanged(draft.copyWith(partnerChildren: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_partner_readiness,
          options: readinessOptions(l10n),
          value: draft.partnerReadiness,
          onChanged:
              (value) => onChanged(draft.copyWith(partnerReadiness: value)),
        ),
        const SizedBox(height: 26),
        WefaqSectionTitle(title: l10n.wf_pb_partner_appearance),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: WizardStepper(
                label: l10n.wf_pb_from,
                value: draft.partnerAgeMin,
                min: 18,
                max: 80,
                suffix: l10n.wf_unit_year,
                onChanged:
                    (value) => onChanged(
                      draft.copyWith(
                        partnerAgeMin: value,
                        partnerAgeMax:
                            draft.partnerAgeMax < value
                                ? value
                                : draft.partnerAgeMax,
                      ),
                    ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WizardStepper(
                label: l10n.wf_pb_to,
                value: draft.partnerAgeMax,
                min: 18,
                max: 80,
                suffix: l10n.wf_unit_year,
                onChanged:
                    (value) => onChanged(
                      draft.copyWith(
                        partnerAgeMax: value,
                        partnerAgeMin:
                            draft.partnerAgeMin > value
                                ? value
                                : draft.partnerAgeMin,
                      ),
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: WizardStepper(
                label: l10n.wf_pb_from,
                value: draft.partnerHeightMin,
                min: 140,
                max: 200,
                suffix: l10n.wf_unit_cm,
                onChanged:
                    (value) => onChanged(
                      draft.copyWith(
                        partnerHeightMin: value,
                        partnerHeightMax:
                            draft.partnerHeightMax < value
                                ? value
                                : draft.partnerHeightMax,
                      ),
                    ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WizardStepper(
                label: l10n.wf_pb_to,
                value: draft.partnerHeightMax,
                min: 140,
                max: 200,
                suffix: l10n.wf_unit_cm,
                onChanged:
                    (value) => onChanged(
                      draft.copyWith(
                        partnerHeightMax: value,
                        partnerHeightMin:
                            draft.partnerHeightMin > value
                                ? value
                                : draft.partnerHeightMin,
                      ),
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        WefaqSectionTitle(title: l10n.wf_pb_partner_location),
        WizardSelectField(
          label: l10n.wf_pb_partner_nationality,
          options: partnerNationalityOptions(l10n),
          value: draft.partnerNationality,
          onChanged:
              (value) => onChanged(draft.copyWith(partnerNationality: value)),
        ),
        const SizedBox(height: 18),
        WizardTextField(
          label: l10n.wf_pb_partner_city,
          isOptional: true,
          value: draft.partnerCity,
          onChanged: (value) => onChanged(draft.copyWith(partnerCity: value)),
        ),
      ],
    );
  }
}
