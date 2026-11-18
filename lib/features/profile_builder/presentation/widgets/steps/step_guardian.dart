import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/theme/global_theme_ext.dart';
import '../../../../../core/widgets/wefaq/wefaq.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 8 — guardian or companion.
class StepGuardian extends StatelessWidget {
  const StepGuardian({super.key, required this.draft, required this.onChanged});

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step8_title,
          subtitle: l10n.wf_pb_step8_sub,
        ),
        const SizedBox(height: 20),
        WizardToggleRow(
          title: l10n.wf_edit_guardian_enabled,
          subtitle: l10n.wf_pb_guardian_note,
          value: draft.hasGuardian,
          icon: Icons.family_restroom_rounded,
          onChanged: (value) => onChanged(draft.copyWith(hasGuardian: value)),
        ),
        if (draft.hasGuardian) ...[
          const SizedBox(height: 18),
          WizardTextField(
            label: l10n.wf_edit_guardian_name,
            isRequired: true,
            value: draft.guardianName,
            onChanged:
                (value) => onChanged(draft.copyWith(guardianName: value)),
          ),
          const SizedBox(height: 18),
          WizardSelectField(
            label: l10n.wf_edit_guardian_relation,
            options: guardianRelationOptions(l10n),
            value: draft.guardianRelation,
            onChanged:
                (value) => onChanged(draft.copyWith(guardianRelation: value)),
          ),
          const SizedBox(height: 18),
          WizardTextField(
            label: l10n.wf_edit_guardian_phone,
            isRequired: true,
            value: draft.guardianPhone,
            hint: l10n.wf_reg_phone_hint,
            keyboardType: TextInputType.phone,
            onChanged:
                (value) => onChanged(draft.copyWith(guardianPhone: value)),
          ),
        ] else ...[
          const SizedBox(height: 18),
          WefaqCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: context.mutedColor,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.wf_pb_guardian_off_note,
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
          ),
        ],
      ],
    );
  }
}
