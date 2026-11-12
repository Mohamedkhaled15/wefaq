import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import 'wefaq_style.dart';

enum WefaqSegmentLayout { inline, stacked }

class WefaqSegmentItem {
  const WefaqSegmentItem({required this.label, this.icon, this.badgeCount});

  final String label;
  final IconData? icon;
  final int? badgeCount;
}

/// Lavender segmented control: white selected pill on a soft track.
class WefaqSegment extends StatelessWidget {
  const WefaqSegment({
    super.key,
    required this.items,
    required this.index,
    required this.onChanged,
    this.layout = WefaqSegmentLayout.inline,
    this.labelSize,
    this.iconSize,
  });

  final List<WefaqSegmentItem> items;
  final int index;
  final ValueChanged<int> onChanged;
  final WefaqSegmentLayout layout;
  final double? labelSize;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final stacked = layout == WefaqSegmentLayout.stacked;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: _WefaqSegmentButton(
                item: items[i],
                selected: i == index,
                stacked: stacked,
                labelSize: labelSize,
                iconSize: iconSize,
                onTap: () => onChanged(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _WefaqSegmentButton extends StatelessWidget {
  const _WefaqSegmentButton({
    required this.item,
    required this.selected,
    required this.stacked,
    required this.onTap,
    this.labelSize,
    this.iconSize,
  });

  final WefaqSegmentItem item;
  final bool selected;
  final bool stacked;
  final VoidCallback onTap;
  final double? labelSize;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.stormGrey;
    final badgeCount = item.badgeCount ?? 0;
    final labelText = Text(
      item.label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: labelSize ?? (stacked ? 11 : 12),
        height: 1.3,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        color: color,
      ),
    );
    final label =
        badgeCount > 0
            ? Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(child: labelText),
                const SizedBox(width: 4),
                Container(
                  constraints: const BoxConstraints(minWidth: 15),
                  height: 15,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 8,
                      height: 1,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            )
            : labelText;

    final icon =
        item.icon == null
            ? null
            : Icon(
              item.icon,
              size: iconSize ?? (stacked ? 18 : 14),
              color: selected ? AppColors.primary : AppColors.gullGrey,
            );

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: 6,
            vertical: stacked ? 8 : 10,
          ),
          decoration: BoxDecoration(
            color: selected ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
            boxShadow: selected ? WefaqStyle.cardShadow : null,
          ),
          child:
              stacked
                  ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[icon, const SizedBox(height: 4)],
                      label,
                    ],
                  )
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) ...[icon, const SizedBox(width: 5)],
                      Flexible(child: label),
                    ],
                  ),
        ),
      ),
    );
  }
}
