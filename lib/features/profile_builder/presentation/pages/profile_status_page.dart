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
import '../../domain/entities/profile_status_info.dart';
import '../controllers/profile_status_cubit.dart';
import '../controllers/profile_status_state.dart';

/// Profile status screen from the Figma frame `2008:2199`.
///
/// The review state comes from `GET /member/profile/status`; when that call
/// fails the locally persisted draft status is shown with a small notice.
class ProfileStatusPage extends StatelessWidget {
  const ProfileStatusPage({super.key});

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
                  ProfileStatusLoadedState(
                    :final draft,
                    :final status,
                    :final syncError,
                  ) =>
                    _StatusContent(
                      draft: draft,
                      status: status,
                      syncError: syncError,
                      onRefresh:
                          () => context.read<ProfileStatusCubit>().load(),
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
    required this.status,
    required this.syncError,
    required this.onRefresh,
  });

  final ProfileDraft draft;
  final ProfileStatusInfo status;
  final String? syncError;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final current = status.status;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    // The backend completion wins; the local draft is the offline fallback.
    final completion =
        status.completion > 0 ? status.completion : draft.completionPercent;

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
          if (syncError != null) ...[
            _SyncNotice(message: syncError!, onRetry: onRefresh),
            const SizedBox(height: 14),
          ],
          _StatusCard(status: current),
          const SizedBox(height: 16),
          _CompletionCard(percent: completion),
          const SizedBox(height: 22),
          _StatusTimeline(status: current),
          if (current == ProfileDraftStatus.rejected &&
              status.rejectionReason.trim().isNotEmpty) ...[
            const SizedBox(height: 18),
            _RejectionNote(reason: status.rejectionReason.trim()),
          ],
          const SizedBox(height: 22),
          AppButton(
            title: l10n.wf_pb_explore_app,
            icon:
                isRtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded,
            onPressed: () => context.go(AppRoutes.discover),
          ),
          if (status.canResume) ...[
            const SizedBox(height: 10),
            AppButton(
              title: l10n.wf_pb_resume,
              type: AppButtonType.outlined,
              onPressed: () => context.push(AppRoutes.profileBuilder),
            ),
          ],
        ],
      ),
    );
  }
}

class _SyncNotice extends StatelessWidget {
  const _SyncNotice({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
      decoration: BoxDecoration(
        color: AppColors.premium.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off_rounded, size: 17, color: AppColors.goldInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10.5,
                height: 1.6,
                color: AppColors.goldInk,
              ),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(
              AppStrings.of(context).core_retry,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: context.colorScheme.primary,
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

class _CompletionCard extends StatelessWidget {
  const _CompletionCard({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    final clamped = percent.clamp(0, 100);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: WefaqStyle.cardOf(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.of(context).wf_pb_completion,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12,
                    height: 1.5,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
              ),
              Text(
                '$clamped%',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: context.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: clamped / 100,
              minHeight: 6,
              backgroundColor: context.hairlineColor,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _RejectionNote extends StatelessWidget {
  const _RejectionNote({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    final error = context.colorScheme.error;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
        border: Border.all(color: error.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 16, color: error),
              const SizedBox(width: 6),
              Text(
                AppStrings.of(context).wf_pb_status_rejection_reason,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            reason,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11.5,
              height: 1.7,
              color: context.inkColor,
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

Color _toneOf(BuildContext context, ProfileDraftStatus status) {
  return switch (status) {
    ProfileDraftStatus.draft => context.mutedColor,
    ProfileDraftStatus.underReview => AppColors.premium,
    ProfileDraftStatus.published => context.semanticColors.success,
    ProfileDraftStatus.rejected => context.colorScheme.error,
  };
}
