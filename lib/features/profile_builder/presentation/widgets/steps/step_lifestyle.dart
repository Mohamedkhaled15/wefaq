import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 4 — habits and interests.
class StepLifestyle extends StatelessWidget {
  const StepLifestyle({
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
          title: l10n.wf_pb_step4_title,
          subtitle: l10n.wf_pb_step4_sub,
        ),
        const SizedBox(height: 20),
        WizardChoiceGroup(
          label: l10n.wf_edit_smoking,
          options: smokingOptions(l10n),
          selected: [draft.smoking],
          onChanged: (value) => onChanged(draft.copyWith(smoking: value)),
        ),
        const SizedBox(height: 18),
        WizardChoiceGroup(
          label: l10n.wf_edit_hobbies,
          options: hobbyOptions(l10n),
          multi: true,
          selected: draft.hobbies,
          onChanged: (value) {
            final hobbies = List<String>.from(draft.hobbies);
            if (hobbies.contains(value)) {
              hobbies.remove(value);
            } else {
              hobbies.add(value);
            }
            onChanged(draft.copyWith(hobbies: hobbies));
          },
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_travel,
          options: travelOptions(l10n),
          value: draft.travel,
          onChanged: (value) => onChanged(draft.copyWith(travel: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_sport,
          options: sportOptions(l10n),
          value: draft.sport,
          onChanged: (value) => onChanged(draft.copyWith(sport: value)),
        ),
        const SizedBox(height: 18),
        WizardTextField(
          label: l10n.wf_pb_routine,
          isOptional: true,
          value: draft.routine,
          hint: l10n.wf_pb_routine_hint,
          maxLines: 3,
          minLines: 2,
          onChanged: (value) => onChanged(draft.copyWith(routine: value)),
        ),
      ],
    );
  }
}
