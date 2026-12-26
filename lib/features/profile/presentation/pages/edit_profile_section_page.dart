import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../profile_builder/domain/entities/profile_draft.dart';
import '../controllers/edit_profile_cubit.dart';
import '../controllers/edit_profile_state.dart';
import '../profile_edit_specs.dart';
import '../widgets/profile_field_editor.dart';

/// Editor for one profile section: the same fields the signup wizard asks for,
/// prefilled from the shared draft, with one save action.
class EditProfileSectionPage extends StatefulWidget {
  const EditProfileSectionPage({super.key, required this.sectionId});

  final String sectionId;

  @override
  State<EditProfileSectionPage> createState() => _EditProfileSectionPageState();
}

class _EditProfileSectionPageState extends State<EditProfileSectionPage> {
  /// Working copy: edits stay local until the member taps save.
  ProfileDraft? _draft;

  /// Snapshot the working copy started from, for the dirty guard.
  ProfileDraft? _original;
  bool _saving = false;
  bool _allowPop = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initFrom(context.read<EditProfileCubit>().state);
  }

  void _initFrom(EditProfileState state) {
    if (_draft != null) return;
    if (state is! EditProfileReadyState) return;
    _draft = state.draft;
    _original = state.draft;
  }

  bool get _isDirty => _draft != _original;

  void _apply(ProfileFieldSpec field, Object? value) {
    final draft = _draft;
    if (draft == null) return;
    setState(() => _draft = field.write(draft, value));
  }

  bool _isFieldEnabled(ProfileSectionSpec? section, ProfileFieldSpec field) {
    final dependency = field.enabledByField;
    if (dependency == null || section == null) return true;

    final draft = _draft;
    if (draft == null) return true;

    final toggle = findProfileField(section, dependency);
    if (toggle == null) return true;
    return toggle.read(draft) == true;
  }

  Future<void> _save() async {
    final draft = _draft;
    if (draft == null || _saving) return;

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);

    final cubit = context.read<EditProfileCubit>();
    cubit.update((_) => draft);
    final failure = await cubit.save();
    if (!mounted) return;

    if (failure != null) {
      // Keep the snapshot unchanged so the member can retry, roll the shared
      // draft back, and let the back guard keep warning about unsaved edits.
      final original = _original;
      if (original != null) cubit.revert(original);
      setState(() => _saving = false);
      AppToast.showError(context, message: failure);
      return;
    }

    setState(() {
      _saving = false;
      _original = draft;
    });

    AppToast.showSuccess(
      context,
      message: AppStrings.of(context).wf_edit_saved,
    );
    _leave();
  }

  /// Leaves the editor once [PopScope] allows it.
  ///
  /// `canPop` is only re-read after the rebuild triggered by [setState], so the
  /// actual pop has to wait one frame.
  void _leave() {
    if (!mounted) return;
    setState(() => _allowPop = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(AppRoutes.account);
      }
    });
  }

  Future<void> _confirmDiscard() async {
    if (!_isDirty) {
      _leave();
      return;
    }

    final l10n = AppStrings.of(context);
    final leave = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            backgroundColor: context.cardColor,
            title: Text(
              l10n.wf_edit_discard_title,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.inkColor,
              ),
            ),
            content: Text(
              l10n.wf_edit_discard_body,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                height: 1.6,
                color: context.mutedColor,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.wf_edit_discard_keep),
              ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(
                  l10n.wf_edit_discard_leave,
                  style: const TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
    );

    if (leave != true || !mounted) return;
    _leave();
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilds once the shared cubit finishes loading, which covers a deep
    // link straight into a section instead of only the hub → section path.
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) => _buildPage(context, state),
    );
  }

  Widget _buildPage(BuildContext context, EditProfileState state) {
    final l10n = AppStrings.of(context);
    final sections = buildProfileEditSections(l10n);
    final section = findProfileSection(sections, widget.sectionId);

    if (section == null) {
      // Unknown/deep-linked id: leave instead of showing a broken editor.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(AppRoutes.account);
        }
      });
      return const WefaqScaffold(child: SizedBox.shrink());
    }

    _initFrom(state);
    final draft = _draft;
    if (draft == null) {
      if (state is EditProfileFailureState) {
        return WefaqScaffold(
          child: FullScreenErrorWidget(
            message: state.message,
            buttonText: l10n.core_retry,
            onRetry:
                () => context.read<EditProfileCubit>().load(
                  seed: buildProfileDraftSeed(l10n),
                ),
          ),
        );
      }
      return const WefaqScaffold(
        child: Center(child: CircularProgressIndicator.adaptive()),
      );
    }

    return PopScope(
      canPop: _allowPop || !_isDirty,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _confirmDiscard();
      },
      child: WefaqScaffold(
        bottomNavigationBar: _buildBottomBar(context, l10n),
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            WefaqWizardHeader(onBack: _confirmDiscard),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: WefaqStyle.pagePadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.wf_edit_title,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    section.title,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 26,
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                      color: context.inkColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    section.subtitle,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      height: 1.6,
                      color: context.mutedColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  WefaqCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < section.fields.length; i++) ...[
                          if (i > 0) const SizedBox(height: 16),
                          ProfileFieldEditor(
                            field: section.fields[i],
                            value: section.fields[i].read(draft),
                            enabled: _isFieldEnabled(
                              section,
                              section.fields[i],
                            ),
                            onChanged:
                                (value) => _apply(section.fields[i], value),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: context.cardColor,
        border: Border(top: BorderSide(color: context.hairlineColor)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            10,
            WefaqStyle.pagePadding,
            10,
          ),
          child: Row(
            children: [
              Expanded(
                child: AppButton(
                  title: l10n.wf_edit_save,
                  icon: Icons.check_rounded,
                  height: 48,
                  isLoading: _saving,
                  isDisabled: !_isDirty,
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
