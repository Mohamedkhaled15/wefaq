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
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/profile_draft.dart';
import '../controllers/profile_status_cubit.dart';
import '../controllers/profile_status_state.dart';

/// Profile status screen from the Figma frame `2008:2199`.
///
/// The published status comes from the locally persisted draft. The pills at
/// the bottom are design previews only and never change the stored status.
class ProfileStatusPage extends StatefulWidget {
  const ProfileStatusPage({super.key});

  @override
  State<ProfileStatusPage> createState() => _ProfileStatusPageState();
}

class _ProfileStatusPageState extends State<ProfileStatusPage> {
  ProfileDraftStatus? _preview;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileStatusCubit, ProfileStatusState>(
      builder: (context, state) {
        return WefaqScaffold(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(
                  WefaqStyle.pagePadding,
                  10,
                  WefaqStyle.pagePadding,
                  6,
                ),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: WefaqLogo(height: 26),
                ),
              ),
              Expanded(
                child: switch (state) {
                  ProfileStatusLoadingState() => const Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                  ProfileStatusFailureState(:final message) =>
                    FullScreenErrorWidget(
                      message: message,
                      onRetry: () => context.read<ProfileStatusCubit>().load(),
                    ),
                  ProfileStatusLoadedState(:final draft) => _StatusContent(
                    draft: draft,
                    preview: _preview,
                    onPreview: (status) => setState(() => _preview = status),
                  ),
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatusContent extends StatelessWidget {
  const _StatusContent({
    required this.draft,
    required this.preview,
    required this.onPreview,
  });

  final ProfileDraft draft;
  final ProfileDraftStatus? preview;
  final ValueChanged<ProfileDraftStatus> onPreview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final status = preview ?? draft.status;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final canResume =
        status == ProfileDraftStatus.draft ||
        status == ProfileDraftStatus.rejected;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        14,
        WefaqStyle.pagePadding,
        26,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _StatusCard(status: status),
          const SizedBox(height: 22),
          _StatusTimeline(status: status),
          const SizedBox(height: 22),
          AppButton(
            title: l10n.wf_pb_explore_app,
            icon:
                isRtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded,
            onPressed: () => context.go(AppRoutes.discover),
          ),
          if (canResume) ...[
            const SizedBox(height: 10),
            AppButton(
              title: l10n.wf_pb_resume,
              type: AppButtonType.outlined,
              onPressed: () => context.push(AppRoutes.profileBuilder),
            ),
          ],
          const SizedBox(height: 26),
          Text(
            l10n.wf_pb_status_preview,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 10,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: context.mutedColor,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _PreviewPill(
                  label: l10n.wf_pb_status_draft,
                  selected: status == ProfileDraftStatus.draft,
                  onTap: () => onPreview(ProfileDraftStatus.draft),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PreviewPill(
                  label: l10n.wf_pb_status_review,
                  selected: status == ProfileDraftStatus.underReview,
                  onTap: () => onPreview(ProfileDraftStatus.underReview),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _PreviewPill(
                  label: l10n.wf_pb_status_published,
                  selected: status == ProfileDraftStatus.published,
                  onTap: () => onPreview(ProfileDraftStatus.published),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PreviewPill(
                  label: l10n.wf_pb_status_rejected,
                  selected: status == ProfileDraftStatus.rejected,
                  onTap: () => onPreview(ProfileDraftStatus.rejected),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.premium.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
            ),
            child: Text(
              l10n.wf_pb_status_demo_note,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 9.5,
                height: 1.6,
                color: AppColors.goldInk,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.status});

  final ProfileDraftStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final tone = _toneOf(context, status);
    final icon = switch (status) {
      ProfileDraftStatus.draft => Icons.edit_note_rounded,
      ProfileDraftStatus.underReview => Icons.shield_outlined,
      ProfileDraftStatus.published => Icons.verified_outlined,
      ProfileDraftStatus.rejected => Icons.report_gmailerrorred_rounded,
    };
    final title = switch (status) {
      ProfileDraftStatus.draft => l10n.wf_pb_status_draft,
      ProfileDraftStatus.underReview => l10n.wf_pb_status_review,
      ProfileDraftStatus.published => l10n.wf_pb_status_published,
      ProfileDraftStatus.rejected => l10n.wf_pb_status_rejected,
    };
    final body = switch (status) {
      ProfileDraftStatus.draft => l10n.wf_pb_status_draft_body,
      ProfileDraftStatus.underReview => l10n.wf_pb_status_review_body,
      ProfileDraftStatus.published => l10n.wf_pb_status_published_body,
      ProfileDraftStatus.rejected => l10n.wf_pb_status_rejected_body,
    };

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
      decoration: WefaqStyle.cardOf(context),
      child: Column(
        children: [
          Container(
            width: 66,
            height: 66,
            decoration: BoxDecoration(
              color: tone.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, size: 30, color: tone),
          ),
          const SizedBox(height: 14),
          Text(
            l10n.wf_pb_status_file,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              height: 1.5,
              color: context.mutedColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 25,
              height: 1.4,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11.5,
              height: 1.8,
              color: context.mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  const _StatusTimeline({required this.status});

  final ProfileDraftStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final completed = status != ProfileDraftStatus.draft;
    final sent = status != ProfileDraftStatus.draft;
    final decided =
        status == ProfileDraftStatus.published ||
        status == ProfileDraftStatus.rejected;
    final failed = status == ProfileDraftStatus.rejected;

    final success = context.semanticColors.success;
    final failure = context.colorScheme.error;

    return LayoutBuilder(
      builder: (context, constraints) {
        final lineInset = constraints.maxWidth / 6;
        return SizedBox(
          height: 72,
          child: Stack(
            children: [
              PositionedDirectional(
                top: 17,
                start: lineInset,
                end: lineInset,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 2,
                        color: sent ? success : context.hairlineColor,
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 2,
                        color:
                            decided
                                ? (failed ? failure : success)
                                : context.hairlineColor,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: _TimelineNode(
                      label: l10n.wf_pb_status_complete,
                      done: completed,
                    ),
                  ),
                  Expanded(
                    child: _TimelineNode(
                      label: l10n.wf_pb_status_sent,
                      done: sent,
                    ),
                  ),
                  Expanded(
                    child: _TimelineNode(
                      label: l10n.wf_pb_status_decision,
                      done: decided,
                      failed: failed,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TimelineNode extends StatelessWidget {
  const _TimelineNode({
    required this.label,
    required this.done,
    this.failed = false,
  });

  final String label;
  final bool done;
  final bool failed;

  @override
  Widget build(BuildContext context) {
    final tone =
        failed ? context.colorScheme.error : context.semanticColors.success;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: done ? tone : AppColors.premium.withValues(alpha: 0.14),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child:
              done
                  ? Icon(
                    failed ? Icons.close_rounded : Icons.check_rounded,
                    size: 18,
                    color: AppColors.white,
                  )
                  : Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.goldInk,
                      shape: BoxShape.circle,
                    ),
                  ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 9.5,
            height: 1.4,
            fontWeight: done ? FontWeight.w600 : FontWeight.w400,
            color: done ? context.inkColor : context.mutedColor,
          ),
        ),
      ],
    );
  }
}

class _PreviewPill extends StatelessWidget {
  const _PreviewPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Material(
      color: selected ? scheme.primary : context.cardColor,
      borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
            border: selected ? null : Border.all(color: context.hairlineColor),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 10.5,
              height: 1.4,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? scheme.onPrimary : context.inkColor,
            ),
          ),
        ),
      ),
    );
  }
}

Color _toneOf(BuildContext context, ProfileDraftStatus status) {
  return switch (status) {
    ProfileDraftStatus.draft => context.mutedColor,
    ProfileDraftStatus.underReview => AppColors.premium,
    ProfileDraftStatus.published => context.semanticColors.success,
    ProfileDraftStatus.rejected => context.colorScheme.error,
  };
}
