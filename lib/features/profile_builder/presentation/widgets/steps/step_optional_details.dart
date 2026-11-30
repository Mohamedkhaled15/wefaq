import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 3 — optional appearance details.
class StepOptionalDetails extends StatelessWidget {
  const StepOptionalDetails({
    super.key,
    required this.draft,
    required this.onChanged,
  });

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step3_title,
          subtitle: l10n.wf_pb_step3_sub,
        ),
        const SizedBox(height: 20),
        WizardStepper(
          label: l10n.wf_edit_height,
          isOptional: true,
          value: draft.height,
          min: 120,
          max: 210,
          suffix: l10n.wf_unit_cm,
          onChanged: (value) => onChanged(draft.copyWith(height: value)),
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: WizardStepper(
                label: l10n.wf_pb_from,
                isOptional: true,
                value: draft.weightMin,
                min: 30,
                max: 200,
                suffix: l10n.wf_unit_kg,
                onChanged:
                    (value) => onChanged(draft.copyWith(weightMin: value)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WizardStepper(
                label: l10n.wf_pb_to,
                value: draft.weightMax,
                min: 30,
                max: 200,
                suffix: l10n.wf_unit_kg,
                onChanged:
                    (value) => onChanged(draft.copyWith(weightMax: value)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_build,
          isOptional: true,
          options: buildOptions(l10n),
          value: draft.build,
          onChanged: (value) => onChanged(draft.copyWith(build: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_skin,
          isOptional: true,
          options: skinOptions(l10n),
          value: draft.skinTone,
          onChanged: (value) => onChanged(draft.copyWith(skinTone: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_eyes,
          isOptional: true,
          options: eyeColorOptions(l10n),
          value: draft.eyeColor,
          onChanged: (value) => onChanged(draft.copyWith(eyeColor: value)),
        ),
      ],
    );
  }
}
