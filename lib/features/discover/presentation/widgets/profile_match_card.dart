import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/discover_profile.dart';

/// The tall member card from the Discover feed.
class ProfileMatchCard extends StatelessWidget {
  const ProfileMatchCard({
    super.key,
    required this.profile,
    this.onInterested,
    this.onNotInterested,
    this.onOpen,
  });

  final DiscoverProfile profile;
  final VoidCallback? onInterested;
  final VoidCallback? onNotInterested;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isArabic = AppLanguage.isArabic;

    return WefaqCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PhotoHeader(profile: profile, onOpen: onOpen),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Row(
              children: [
                if (profile.isVerified) ...[
                  WefaqPill(
                    text: l10n.wf_verified,
                    tone: WefaqPillTone.gold,
                    icon: Icons.verified_outlined,
                    dense: true,
                  ),
                  const SizedBox(width: 6),
                ],
                WefaqPill(
                  text:
                      profile.membership == 'Free'
                          ? l10n.wf_free_membership
                          : profile.membership,
                  tone: WefaqPillTone.gold,
                  icon: Icons.workspace_premium_outlined,
                  dense: true,
                ),
                const Spacer(),
                WefaqPill(
                  text: l10n.wf_match_percent('${profile.matchPercent}'),
                  tone: WefaqPillTone.plum,
                  icon: Icons.auto_awesome,
                  dense: true,
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: context.mutedColor,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final trait in profile.traits)
                  WefaqPill(
                    text: trait.resolve(isArabic),
                    tone: WefaqPillTone.soft,
                    dense: true,
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 14, 12, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoColumn(
                  label: l10n.wf_marital_status,
                  value: profile.maritalStatus.resolve(isArabic),
                ),
                const _InfoDivider(),
                _InfoColumn(
                  label: l10n.wf_religion,
                  value: profile.religion.resolve(isArabic),
                ),
                const _InfoDivider(),
                _InfoColumn(
                  label: l10n.wf_nationality,
                  value: profile.nationality.resolve(isArabic),
                  flag: _flagFor(profile.nationality.en),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Row(
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.wf_active_now,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: context.inkColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    label: l10n.wf_suitable,
                    icon: Icons.auto_awesome,
                    filled: true,
                    onTap: onInterested,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ActionButton(
                    label: l10n.wf_not_suitable,
                    icon: Icons.close_rounded,
                    filled: false,
                    onTap: onNotInterested,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String? _flagFor(String nationality) {
    return switch (nationality) {
      'Saudi' => '🇸🇦',
      'Emirati' => '🇦🇪',
      'Egyptian' => '🇪🇬',
      'Qatari' => '🇶🇦',
      _ => null,
    };
  }
}

class _PhotoHeader extends StatelessWidget {
  const _PhotoHeader({required this.profile, this.onOpen});

  final DiscoverProfile profile;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isArabic = AppLanguage.isArabic;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(WefaqStyle.cardRadius),
      ),
      child: AspectRatio(
        aspectRatio: 366 / 340,
        child: Stack(
          fit: StackFit.expand,
          children: [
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
            PositionedDirectional(
              top: 12,
              start: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.pillRadius,
                      ),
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
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (profile.isNew) ...[
                    const SizedBox(height: 6),
                    WefaqPill(
                      text: l10n.wf_new,
                      tone: WefaqPillTone.peach,
                      dense: true,
                    ),
                  ],
                ],
              ),
            ),
            PositionedDirectional(
              top: 12,
              end: 12,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.94),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.bookmark_border_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
              ),
            ),
            PositionedDirectional(
              start: 14,
              end: 14,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          l10n.wf_name_age(
                            profile.name.resolve(isArabic),
                            '${profile.age}',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 22,
                            height: 1.2,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      if (profile.isVerified) ...[
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.verified_rounded,
                          size: 17,
                          color: AppColors.accent,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profile.profession.resolve(isArabic),
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: AppColors.white.withValues(alpha: 0.88),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColors.lightGrey,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        l10n.wf_distance_km('${profile.distanceKm}'),
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 8,
                          fontWeight: FontWeight.w500,
                          color: AppColors.white.withValues(alpha: 0.82),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: onOpen),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  const _InfoColumn({required this.label, required this.value, this.flag});

  final String label;
  final String value;
  final String? flag;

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
          Row(
            children: [
              if (flag != null) ...[
                Text(flag!, style: TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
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
              ),
            ],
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
    this.onTap,
  });

  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: Material(
        color: filled ? AppColors.primary : AppColors.white,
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
