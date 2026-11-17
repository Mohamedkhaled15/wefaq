import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import 'wefaq_style.dart';

class WefaqNavItem {
  const WefaqNavItem({
    required this.label,
    required this.icon,
    this.activeIcon,
    this.badgeCount,
  });

  final String label;
  final IconData icon;
  final IconData? activeIcon;
  final int? badgeCount;
}

/// The five-destination bar from the design: lavender pill on the active tab.
///
/// Items are declared in logical order, so a right-to-left locale puts the
/// first item on the right-hand edge exactly like the Figma comp.
class WefaqBottomNav extends StatelessWidget {
  const WefaqBottomNav({
    super.key,
    required this.items,
    required this.index,
    required this.onSelected,
  });

  final List<WefaqNavItem> items;
  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.brandCream,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _WefaqNavButton(
                    item: items[i],
                    selected: i == index,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WefaqNavButton extends StatelessWidget {
  const _WefaqNavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final WefaqNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.gullGrey;
    final badge = item.badgeCount ?? 0;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        splashColor: AppColors.lightSurfaceVariant.withValues(alpha: 0.5),
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              width: 44,
              height: 30,
              decoration: BoxDecoration(
                color:
                    selected
                        ? AppColors.lightSurfaceVariant
                        : Colors.transparent,
                borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(
                    selected ? (item.activeIcon ?? item.icon) : item.icon,
                    size: 21,
                    color: color,
                  ),
                  if (badge > 0)
                    Positioned(
                      top: 3,
                      right: 8,
                      child: Container(
                        constraints: const BoxConstraints(minWidth: 14),
                        height: 14,
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(
                            WefaqStyle.pillRadius,
                          ),
                          border: Border.all(
                            color: AppColors.brandCream,
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          badge > 9 ? '9+' : '$badge',
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 8,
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
            const SizedBox(height: 3),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10,
                height: 1.3,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
