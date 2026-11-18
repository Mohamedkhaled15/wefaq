import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/global_theme_ext.dart';
import 'wefaq_style.dart';

enum WefaqPillTone { soft, outline, plum, gold, peach, success, muted }

/// Small capsule label: statuses, traits, memberships and counters.
///
/// Every tone resolves its colors from the theme, so a plum pill keeps enough
/// contrast against the dark canvas instead of rendering plum-on-plum.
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
    final scheme = context.colorScheme;
    final semantic = context.semanticColors;

    final (background, foreground, border) = switch (tone) {
      WefaqPillTone.soft => (context.brandTint, scheme.primary, null),
      WefaqPillTone.outline => (null, scheme.primary, context.hairlineColor),
      WefaqPillTone.plum => (scheme.primary, scheme.onPrimary, null),
      WefaqPillTone.gold => (
        null,
        context.isDarkMode ? semantic.premium : AppColors.goldInk,
        semantic.premium,
      ),
      WefaqPillTone.peach => (semantic.accentTint, AppColors.accent, null),
      WefaqPillTone.success => (
        semantic.success.withValues(alpha: 0.14),
        semantic.success,
        null,
      ),
      WefaqPillTone.muted => (
        context.cardColor,
        context.mutedColor,
        context.hairlineColor,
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
        border: border == null ? null : Border.all(color: border),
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
