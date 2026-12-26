import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/theme/global_theme_ext.dart';
import '../../../../../core/widgets/toasts/app_toast.dart';
import '../../../../../core/widgets/wefaq/wefaq.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 10 — identity document and selfie upload.
class StepIdentity extends StatefulWidget {
  const StepIdentity({super.key, required this.draft, required this.onChanged});

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  State<StepIdentity> createState() => _StepIdentityState();
}

class _StepIdentityState extends State<StepIdentity> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pick({required bool front}) async {
    final l10n = AppStrings.of(context);
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (!mounted || picked == null) return;

      widget.onChanged(
        front
            ? widget.draft.copyWith(identityFrontPath: picked.path)
            : widget.draft.copyWith(identitySelfiePath: picked.path),
      );
    } catch (_) {
      if (!mounted) return;
      AppToast.showError(context, message: l10n.wf_pb_photo_failed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step10_title,
          subtitle: l10n.wf_pb_step10_sub,
        ),
        const SizedBox(height: 20),
        WizardSelectField(
          label: l10n.wf_pb_identity_type,
          isRequired: true,
          options: identityTypeOptions(l10n),
          value: widget.draft.identityType,
          onChanged:
              (value) =>
                  widget.onChanged(widget.draft.copyWith(identityType: value)),
        ),
        const SizedBox(height: 18),
        WizardTextField(
          label: l10n.wf_pb_identity_number,
          isRequired: true,
          value: widget.draft.identityNumber,
          keyboardType: TextInputType.number,
          onChanged:
              (value) => widget.onChanged(
                widget.draft.copyWith(identityNumber: value),
              ),
        ),
        const SizedBox(height: 20),
        _UploadCard(
          label: l10n.wf_pb_identity_front,
          uploadLabel: l10n.wf_pb_upload,
          replaceLabel: l10n.wf_pb_replace,
          path: widget.draft.identityFrontPath,
          onTap: () => _pick(front: true),
        ),
        const SizedBox(height: 14),
        _UploadCard(
          label: l10n.wf_pb_identity_selfie,
          uploadLabel: l10n.wf_pb_upload,
          replaceLabel: l10n.wf_pb_replace,
          path: widget.draft.identitySelfiePath,
          onTap: () => _pick(front: false),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: context.brandTint,
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
          ),
          child: Row(
            children: [
              Icon(
                Icons.lock_outline_rounded,
                size: 16,
                color: context.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.wf_pb_identity_note,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10.5,
                    height: 1.6,
                    color: context.mutedColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UploadCard extends StatelessWidget {
  const _UploadCard({
    required this.label,
    required this.uploadLabel,
    required this.replaceLabel,
    required this.path,
    required this.onTap,
  });

  final String label;
  final String uploadLabel;
  final String replaceLabel;
  final String path;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasFile = path.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardFieldLabel(label: label, isRequired: true),
        Material(
          color: context.semanticColors.fieldFill,
          borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              height: 112,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
                border: Border.all(color: context.hairlineColor),
              ),
              child:
                  hasFile
                      ? Stack(
                        fit: StackFit.expand,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(
                              WefaqStyle.fieldRadius,
                            ),
                            child: Image.file(
                              File(path),
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) => Container(
                                    color: context.tileColor,
                                    child: Icon(
                                      Icons.broken_image_outlined,
                                      color: context.mutedColor,
                                    ),
                                  ),
                            ),
                          ),
                          PositionedDirectional(
                            bottom: 8,
                            end: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: context.cardColor,
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(
                                  color: context.hairlineColor,
                                ),
                              ),
                              child: Text(
                                replaceLabel,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: context.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                      : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.upload_file_outlined,
                            size: 24,
                            color: context.colorScheme.primary,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            uploadLabel,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: context.mutedColor,
                            ),
                          ),
                        ],
                      ),
            ),
          ),
        ),
      ],
    );
  }
}
