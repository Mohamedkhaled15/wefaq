import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/widgets/toasts/app_toast.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 5 — traits, communication and intentions.
class StepWhatSetsApart extends StatelessWidget {
  const StepWhatSetsApart({
    super.key,
    required this.draft,
    required this.onChanged,
  });

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  static const int _maxTraits = 5;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step5_title,
          subtitle: l10n.wf_pb_step5_sub,
        ),
        const SizedBox(height: 20),
        WizardChoiceGroup(
          label: l10n.wf_pb_traits,
          hint: l10n.wf_pb_traits_hint,
          options: traitOptions(l10n),
          multi: true,
          selected: draft.traits,
          onChanged: (value) {
            final traits = List<String>.from(draft.traits);
            if (traits.contains(value)) {
              traits.remove(value);
              onChanged(draft.copyWith(traits: traits));
              return;
            }
            if (traits.length >= _maxTraits) {
              AppToast.showWarning(context, message: l10n.wf_pb_max_traits);
              return;
            }
            traits.add(value);
            onChanged(draft.copyWith(traits: traits));
          },
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_pb_communication,
          options: communicationOptions(l10n),
          value: draft.communication,
          onChanged: (value) => onChanged(draft.copyWith(communication: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_partner_readiness,
          options: readinessOptions(l10n),
          value: draft.readiness,
          onChanged: (value) => onChanged(draft.copyWith(readiness: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_edit_partner_children,
          options: childrenOptions(l10n),
          value: draft.children,
          onChanged: (value) => onChanged(draft.copyWith(children: value)),
        ),
        const SizedBox(height: 18),
        WizardSelectField(
          label: l10n.wf_pb_family_involvement,
          options: familyInvolvementOptions(l10n),
          value: draft.familyInvolvement,
          onChanged:
              (value) => onChanged(draft.copyWith(familyInvolvement: value)),
        ),
      ],
    );
  }
}
