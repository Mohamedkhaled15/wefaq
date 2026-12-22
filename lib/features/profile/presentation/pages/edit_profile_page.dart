import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/constants/app_images.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../../profile_builder/domain/entities/profile_draft.dart';
import '../controllers/edit_profile_cubit.dart';
import '../controllers/edit_profile_state.dart';
import '../profile_edit_specs.dart';

/// Edit-profile hub, built on the wizard's review step (`2008:1993`):
/// one row per profile section with its current values and a completeness
/// marker, opening the matching editor.
class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  /// Pops back to the account tab; a deep link straight into the hub has no
  /// history to pop, so it falls back to the tab itself.
  static void _back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.account);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final sections = buildProfileEditSections(l10n);

    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) {
        if (state is EditProfileFailureState) {
          return WefaqScaffold(
            child: FullScreenErrorWidget(
              message: state.message,
              buttonText: l10n.core_retry,
              onRetry: () => context.read<EditProfileCubit>().load(),
            ),
          );
        }

        final draft =
            state is EditProfileReadyState ? state.draft : const ProfileDraft();

        return WefaqScaffold(
          bottomNavigationBar: const _PreviewBar(),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              WefaqWizardHeader(onBack: () => _back(context)),
              _CompletionBlock(percent: draft.completionPercent),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: WefaqStyle.pagePadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.wf_edit_title,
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
                      l10n.wf_edit_subtitle,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 11,
                        height: 1.6,
                        color: context.mutedColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    WefaqCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < sections.length; i++)
                            _SectionRow(
                              section: sections[i],
                              draft: draft,
                              showDivider: i > 0,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _MediaCard(draft: draft),
                    const SizedBox(height: 12),
                    _PrivateNote(text: l10n.wf_edit_private_note),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CompletionBlock extends StatelessWidget {
  const _CompletionBlock({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final number = NumberFormat.decimalPattern(l10n.localeName).format(percent);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        4,
        WefaqStyle.pagePadding,
        16,
      ),
      child: WefaqCard(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.wf_edit_completion,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 13,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                      color: context.inkColor,
                    ),
                  ),
                ),
                Text(
                  '$number%',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 18,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: context.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: LinearProgressIndicator(
                value: percent / 100,
                minHeight: 6,
                backgroundColor: context.tileColor,
                valueColor: AlwaysStoppedAnimation<Color>(
                  context.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.wf_edit_updates,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                height: 1.45,
                color: context.mutedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionRow extends StatelessWidget {
  const _SectionRow({
    required this.section,
    required this.draft,
    required this.showDivider,
  });

  final ProfileSectionSpec section;
  final ProfileDraft draft;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final complete = isProfileSectionComplete(section, draft);
    final summary = profileSectionSummary(section, draft, l10n);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.push(AppRoutes.editProfileSectionPath(section.id)),
        child: Container(
          decoration: BoxDecoration(
            border:
                showDivider
                    ? Border(top: BorderSide(color: context.hairlineColor))
                    : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: WefaqStyle.tileOf(context),
                child: AppImage(
                  path: section.iconAsset,
                  width: 17,
                  height: 17,
                  color: context.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                        color: context.inkColor,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      summary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 11,
                        height: 1.4,
                        color: context.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              WefaqPill(
                text:
                    complete ? l10n.wf_edit_complete : l10n.wf_edit_incomplete,
                tone: complete ? WefaqPillTone.success : WefaqPillTone.muted,
                icon: complete ? Icons.check_rounded : null,
                dense: true,
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                size: 17,
                color: context.mutedColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Read-only statuses: photos live in their own gallery flow and identity
/// verification is review-driven, so neither is editable here.
class _MediaCard extends StatelessWidget {
  const _MediaCard({required this.draft});

  final ProfileDraft draft;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final photos = NumberFormat.decimalPattern(
      l10n.localeName,
    ).format(draft.photoPaths.length);
    final identityComplete =
        draft.identityType.isNotEmpty &&
        draft.identityNumber.isNotEmpty &&
        draft.identityFrontPath.isNotEmpty;

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.wf_edit_photos_title,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: context.inkColor,
            ),
          ),
          const SizedBox(height: 10),
          _StatusRow(
            icon: AppImages.images,
            label: l10n.wf_edit_photos_count(photos),
            status: l10n.wf_edit_photos_review,
            tone: WefaqPillTone.peach,
          ),
          const SizedBox(height: 8),
          _StatusRow(
            icon: AppImages.badgeCheck,
            label: l10n.wf_edit_identity,
            status: identityComplete ? l10n.wf_verified : l10n.wf_edit_not_set,
            tone:
                identityComplete ? WefaqPillTone.success : WefaqPillTone.muted,
          ),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.icon,
    required this.label,
    required this.status,
    required this.tone,
  });

  final String icon;
  final String label;
  final String status;
  final WefaqPillTone tone;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: WefaqStyle.tileOf(context),
          child: AppImage(
            path: icon,
            width: 15,
            height: 15,
            color: context.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: context.inkColor,
            ),
          ),
        ),
        WefaqPill(text: status, tone: tone, dense: true),
      ],
    );
  }
}

class _PrivateNote extends StatelessWidget {
  const _PrivateNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: context.brandTint,
        borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
      ),
      child: Row(
        children: [
          AppImage(
            path: AppImages.shieldCheck,
            width: 15,
            height: 15,
            color: context.colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                height: 1.5,
                fontWeight: FontWeight.w500,
                color: context.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewBar extends StatelessWidget {
  const _PreviewBar();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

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
                  title: l10n.wf_edit_preview,
                  icon: Icons.visibility_outlined,
                  height: 48,
                  onPressed: () {
                    final authState = context.read<AuthCubit>().state;
                    final userId =
                        authState is AuthAuthenticatedState
                            ? int.tryParse(authState.user.id) ?? 0
                            : 0;
                    if (userId <= 0) return;
                    context.push(AppRoutes.profileDetail, extra: userId);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
