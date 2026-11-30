import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 2 — education and work.
class StepEducation extends StatelessWidget {
  const StepEducation({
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
          title: l10n.wf_pb_step2_title,
          subtitle: l10n.wf_pb_step2_sub,
        ),
        const SizedBox(height: 20),
        WizardSelectField(
          label: l10n.wf_edit_degree,
          options: degreeOptions(l10n),
          value: draft.degree,
          onChanged: (value) => onChanged(draft.copyWith(degree: value)),
        ),
        const SizedBox(height: 18),
        WizardTextField(
          label: l10n.wf_edit_major,
          value: draft.major,
          onChanged: (value) => onChanged(draft.copyWith(major: value)),
        ),
        const SizedBox(height: 18),
        WizardTextField(
          label: l10n.wf_edit_university,
          value: draft.university,
          onChanged: (value) => onChanged(draft.copyWith(university: value)),
        ),
        const SizedBox(height: 18),
        WizardTextField(
          label: l10n.wf_edit_job,
          value: draft.jobTitle,
          onChanged: (value) => onChanged(draft.copyWith(jobTitle: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_sector,
          options: sectorOptions(l10n),
          value: draft.sector,
          onChanged: (value) => onChanged(draft.copyWith(sector: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_employment,
          options: employmentOptions(l10n),
          value: draft.employment,
          onChanged: (value) => onChanged(draft.copyWith(employment: value)),
        ),
      ],
    );
  }
}
