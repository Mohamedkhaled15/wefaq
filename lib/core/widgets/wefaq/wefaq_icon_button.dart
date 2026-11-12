import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import 'wefaq_style.dart';

enum WefaqIconButtonStyle { surface, plum, ghost }

/// 44×44 rounded-square icon action used in headers and cards.
///
/// Supports an optional notification count rendered as a peach badge that
/// overhangs the top-trailing corner, exactly like the Figma header.
class WefaqIconButton extends StatelessWidget {
  const WefaqIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.badgeCount,
    this.style = WefaqIconButtonStyle.surface,
    this.size = 44,
    this.iconSize = 21,
    this.isSelected = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final int? badgeCount;
  final WefaqIconButtonStyle style;
  final double size;
  final double iconSize;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (style) {
      WefaqIconButtonStyle.plum => (
        AppColors.primary,
        AppColors.white,
        Colors.transparent,
      ),
      WefaqIconButtonStyle.ghost => (
        Colors.transparent,
        isSelected ? AppColors.primary : AppColors.stormGrey,
        Colors.transparent,
      ),
      WefaqIconButtonStyle.surface => (
        AppColors.white,
        isSelected ? AppColors.primary : AppColors.primary,
        AppColors.hairline,
      ),
    };

    final showBadge = badgeCount != null && badgeCount! > 0;

    return Semantics(
      button: true,
      label: tooltip,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: Material(
                color: background,
                borderRadius: BorderRadius.circular(WefaqStyle.tileRadius + 2),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onPressed,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.tileRadius + 2,
                      ),
                      border: Border.all(color: border),
                    ),
                    child: Icon(icon, size: iconSize, color: foreground),
                  ),
                ),
              ),
            ),
            if (showBadge)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 19),
                  height: 19,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
                    border: Border.all(color: AppColors.white, width: 1.5),
                  ),
                  child: Text(
                    badgeCount! > 9 ? '9+' : '$badgeCount',
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      height: 1,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
