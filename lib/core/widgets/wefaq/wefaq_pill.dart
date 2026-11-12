import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import 'wefaq_style.dart';

enum WefaqPillTone { soft, outline, plum, gold, peach, success, muted }

/// Small capsule label: statuses, traits, memberships and counters.
class WefaqPill extends StatelessWidget {
  const WefaqPill({
    super.key,
    required this.text,
    this.tone = WefaqPillTone.soft,
    this.icon,
    this.dense = false,
  });

  final String text;
  final WefaqPillTone tone;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (tone) {
      WefaqPillTone.soft => (
        AppColors.lightSurfaceVariant,
        AppColors.primary,
        Colors.transparent,
      ),
      WefaqPillTone.outline => (
        Colors.transparent,
        AppColors.primary,
        AppColors.lightBorder,
      ),
      WefaqPillTone.plum => (
        AppColors.primary,
        AppColors.white,
        Colors.transparent,
      ),
      WefaqPillTone.gold => (
        Colors.transparent,
        AppColors.goldInk,
        AppColors.premium,
      ),
      WefaqPillTone.peach => (
        AppColors.peachTint,
        AppColors.accent,
        Colors.transparent,
      ),
      WefaqPillTone.success => (
        AppColors.success.withValues(alpha: 0.12),
        AppColors.success,
        Colors.transparent,
      ),
      WefaqPillTone.muted => (
        AppColors.white,
        AppColors.stormGrey,
        AppColors.hairline,
      ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
        border: border == Colors.transparent ? null : Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: dense ? 10 : 12, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: dense ? 9 : 11,
              height: 1.35,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
