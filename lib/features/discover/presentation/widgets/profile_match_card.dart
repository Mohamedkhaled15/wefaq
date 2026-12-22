import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/member_card.dart';

/// The tall member card from the Discover feed backed by [MemberCard].
class ProfileMatchCard extends StatelessWidget {
  const ProfileMatchCard({
    super.key,
    required this.profile,
    this.isBusy = false,
    this.onInterested,
    this.onNotInterested,
    this.onToggleShortlist,
    this.onOpen,
  });

  final MemberCard profile;
  final bool isBusy;
  final VoidCallback? onInterested;
  final VoidCallback? onNotInterested;
  final VoidCallback? onToggleShortlist;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    final traits = <String>[
      if (profile.height.trim().isNotEmpty) profile.height.trim(),
      if (profile.caste.trim().isNotEmpty) profile.caste.trim(),
      if (profile.motherTongue.trim().isNotEmpty) profile.motherTongue.trim(),
    ];

    final interestAlreadyHandled =
        profile.interestSent || profile.interestReceived;

    return WefaqCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PhotoHeader(
            profile: profile,
            isBusy: isBusy,
            onToggleShortlist: onToggleShortlist,
            onOpen: onOpen,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Row(
              children: [
                if (profile.isPremium) ...[
                  WefaqPill(
                    text: l10n.wf_premium,
                    tone: WefaqPillTone.gold,
                    icon: Icons.workspace_premium_outlined,
                    dense: true,
                  ),
                  const SizedBox(width: 6),
                ] else ...[
                  WefaqPill(
                    text: l10n.wf_free_membership,
                    tone: WefaqPillTone.muted,
                    icon: Icons.person_outline_rounded,
                    dense: true,
                  ),
                  const SizedBox(width: 6),
                ],
                const Spacer(),
                if (profile.matchPercent > 0) ...[
                  WefaqPill(
                    text: l10n.wf_match_percent('${profile.matchPercent}'),
                    tone: WefaqPillTone.plum,
                    icon: Icons.auto_awesome,
                    dense: true,
                  ),
                  const SizedBox(width: 4),
                ],
                Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: context.mutedColor,
                ),
              ],
            ),
          ),
          if (traits.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final trait in traits)
                    WefaqPill(
                      text: trait,
                      tone: WefaqPillTone.soft,
                      dense: true,
                    ),
                ],
              ),
            ),
          if (profile.maritalStatus.trim().isNotEmpty ||
              profile.religion.trim().isNotEmpty ||
              profile.country.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 0),
              child: _InfoStrip(profile: profile),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    label:
                        profile.interestSent
                            ? l10n.wf_interest_sent
                            : profile.interestReceived
                            ? l10n.wf_interested_in_you
                            : l10n.wf_suitable,
                    icon:
                        profile.interestSent
                            ? Icons.check_rounded
                            : Icons.auto_awesome,
                    filled: true,
                    isBusy: isBusy,
                    onTap:
                        (isBusy || interestAlreadyHandled)
                            ? null
                            : onInterested,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionButton(
                    label: l10n.wf_not_suitable,
                    icon: Icons.close_rounded,
                    filled: false,
                    onTap: isBusy ? null : onNotInterested,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoStrip extends StatelessWidget {
  const _InfoStrip({required this.profile});

  final MemberCard profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final items = <({String label, String value})>[
      if (profile.maritalStatus.trim().isNotEmpty)
        (label: l10n.wf_marital_status, value: profile.maritalStatus.trim()),
      if (profile.religion.trim().isNotEmpty)
        (label: l10n.wf_religion, value: profile.religion.trim()),
      if (profile.country.trim().isNotEmpty)
        (label: l10n.wf_nationality, value: profile.country.trim()),
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const _InfoDivider(),
          _InfoColumn(label: items[i].label, value: items[i].value),
        ],
      ],
    );
  }
}

class _PhotoHeader extends StatelessWidget {
  const _PhotoHeader({
    required this.profile,
    required this.isBusy,
    this.onToggleShortlist,
    this.onOpen,
  });

  final MemberCard profile;
  final bool isBusy;
  final VoidCallback? onToggleShortlist;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final showPhoto = profile.hasPhoto && !profile.profileViewRequestStatus;
    final displayName =
        profile.name.trim().isNotEmpty ? profile.name.trim() : profile.code;
    final title =
        profile.age > 0 && displayName.isNotEmpty
            ? l10n.wf_name_age(displayName, '${profile.age}')
            : displayName;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(WefaqStyle.cardRadius),
      ),
      child: AspectRatio(
        aspectRatio: 366 / 340,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (showPhoto)
              AppImage(path: profile.photo, fit: BoxFit.cover)
            else
              const ProtectedPhoto(),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [
                    context.inkColor.withValues(alpha: 0.62),
                    context.inkColor.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
            if (!showPhoto)
              PositionedDirectional(
                top: 12,
                start: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.lock_outline_rounded,
                        size: 11,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.wf_protected_photo,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: onOpen),
              ),
            ),
            PositionedDirectional(
              top: 12,
              end: 12,
              child: GestureDetector(
                onTap: isBusy ? null : onToggleShortlist,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.94),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    profile.isShortlisted
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              start: 14,
              end: 14,
              bottom: 12,
              child: IgnorePointer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (title.isNotEmpty)
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 22,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                    if (profile.code.trim().isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        '${l10n.common_screen_member_id}${profile.code.trim()}',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white.withValues(alpha: 0.88),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 9,
              height: 1.4,
              color: context.mutedColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              height: 1.4,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoDivider extends StatelessWidget {
  const _InfoDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: context.hairlineColor,
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.filled,
    this.isBusy = false,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool filled;
  final bool isBusy;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final bgColor =
        filled
            ? AppColors.primary.withValues(alpha: enabled ? 1 : 0.6)
            : context.cardColor;

    return SizedBox(
      height: 46,
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: filled ? null : WefaqStyle.hairlineOf(context),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isBusy && filled)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.white,
                    ),
                  )
                else
                  Icon(
                    icon,
                    size: 16,
                    color: filled ? AppColors.white : context.mutedColor,
                  ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                      color: filled ? AppColors.white : context.inkColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
