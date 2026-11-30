import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../../core/localization/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../../../core/theme/global_theme_ext.dart';
import '../../../../../core/widgets/toasts/app_toast.dart';
import '../../../../../core/widgets/wefaq/wefaq.dart';
import '../../../domain/entities/profile_draft.dart';
import '../profile_options.dart';
import '../wizard_controls.dart';

/// Step 9 — photos and visibility.
class StepPhotos extends StatefulWidget {
  const StepPhotos({super.key, required this.draft, required this.onChanged});

  final ProfileDraft draft;
  final ValueChanged<ProfileDraft> onChanged;

  @override
  State<StepPhotos> createState() => _StepPhotosState();
}

class _StepPhotosState extends State<StepPhotos> {
  static const int _maxPhotos = 6;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickPhoto() async {
    final l10n = AppStrings.of(context);
    if (widget.draft.photoPaths.length >= _maxPhotos) {
      AppToast.showWarning(context, message: l10n.wf_pb_max_photos);
      return;
    }

    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (!mounted || picked == null) return;

      widget.onChanged(
        widget.draft.copyWith(
          photoPaths: [...widget.draft.photoPaths, picked.path],
        ),
      );
    } catch (_) {
      if (!mounted) return;
      AppToast.showError(context, message: l10n.wf_pb_photo_failed);
    }
  }

  void _removePhoto(String path) {
    widget.onChanged(
      widget.draft.copyWith(
        photoPaths:
            widget.draft.photoPaths.where((item) => item != path).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final photos = widget.draft.photoPaths;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WizardStepHeader(
          title: l10n.wf_pb_step9_title,
          subtitle: l10n.wf_pb_step9_sub,
        ),
        const SizedBox(height: 20),
        WizardFieldLabel(label: l10n.wf_pb_photos_title, isRequired: true),
        Text(
          l10n.wf_pb_photos_hint,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 10.5,
            height: 1.6,
            color: context.mutedColor,
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            const gap = 10.0;
            final tileWidth = (constraints.maxWidth - gap * 2) / 3;
            final tileHeight = tileWidth * 1.15;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (var i = 0; i < photos.length; i++)
                  _PhotoTile(
                    path: photos[i],
                    width: tileWidth,
                    height: tileHeight,
                    isMain: i == 0,
                    onRemove: () => _removePhoto(photos[i]),
                  ),
                if (photos.length < _maxPhotos)
                  SizedBox(
                    width: tileWidth,
                    height: tileHeight,
                    child: Material(
                      color: context.semanticColors.fieldFill,
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.fieldRadius,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: _pickPhoto,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              WefaqStyle.fieldRadius,
                            ),
                            border: Border.all(color: context.hairlineColor),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_a_photo_outlined,
                                size: 22,
                                color: context.colorScheme.primary,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                l10n.wf_pb_add_photo,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: context.mutedColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 22),
        WizardSelectField(
          label: l10n.wf_edit_photo_visibility,
          isRequired: true,
          options: photoVisibilityOptions(l10n),
          value: widget.draft.photoVisibility,
          onChanged:
              (value) => widget.onChanged(
                widget.draft.copyWith(photoVisibility: value),
              ),
        ),
        const SizedBox(height: 18),
        WizardToggleRow(
          title: l10n.wf_edit_allow_photo_requests,
          value: widget.draft.allowPhotoRequests,
          icon: Icons.visibility_outlined,
          onChanged:
              (value) => widget.onChanged(
                widget.draft.copyWith(allowPhotoRequests: value),
              ),
        ),
        const SizedBox(height: 12),
        WizardToggleRow(
          title: l10n.wf_edit_show_in_public,
          value: widget.draft.showInPublic,
          icon: Icons.search_rounded,
          onChanged:
              (value) =>
                  widget.onChanged(widget.draft.copyWith(showInPublic: value)),
        ),
      ],
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.path,
    required this.width,
    required this.height,
    required this.isMain,
    required this.onRemove,
  });

  final String path;
  final double width;
  final double height;
  final bool isMain;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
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
          if (isMain)
            PositionedDirectional(
              top: 6,
              start: 6,
              child: WefaqPill(
                text: AppStrings.of(context).wf_pb_photo_main,
                tone: WefaqPillTone.plum,
                dense: true,
              ),
            ),
          PositionedDirectional(
            top: 4,
            end: 4,
            child: Semantics(
              button: true,
              label: AppStrings.of(context).wf_pb_photo_remove,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.55),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 15,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
