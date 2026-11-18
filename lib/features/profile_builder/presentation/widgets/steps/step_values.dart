import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 6 — faith and values.
class StepValues extends StatelessWidget {
  const StepValues({super.key, required this.draft, required this.onChanged});

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step6_title,
          subtitle: l10n.wf_pb_step6_sub,
        ),
        const SizedBox(height: 20),
        WizardSelectField(
          label: l10n.wf_religion,
          isRequired: true,
          options: religionOptions(l10n),
          value: draft.religion,
          onChanged: (value) => onChanged(draft.copyWith(religion: value)),
        ),
        const SizedBox(height: 18),
        WizardToggleRow(
          title: l10n.wf_edit_show_sect,
          value: draft.showSect,
          icon: Icons.visibility_outlined,
          onChanged: (value) => onChanged(draft.copyWith(showSect: value)),
        ),
        if (draft.showSect) ...[
          const SizedBox(height: 18),
          WizardChoiceGroup(
            label: l10n.wf_edit_sect,
            options: sectOptions(l10n),
            selected: [draft.sect],
            onChanged: (value) => onChanged(draft.copyWith(sect: value)),
          ),
        ],
      ],
    );
  }
}
