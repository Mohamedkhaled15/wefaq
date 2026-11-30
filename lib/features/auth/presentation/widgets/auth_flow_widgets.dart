import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';

/// Back affordance on the start edge, language switch on the end edge.
class AuthFlowHeader extends StatelessWidget {
  const AuthFlowHeader({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Row(
      children: [
        if (onBack != null)
          WefaqIconButton(
            icon:
                isRtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
            tooltip: AppStrings.of(context).core_back,
            onPressed: onBack,
          )
        else
          const SizedBox(height: 44),
        const Spacer(),
        const WefaqLanguagePill(),
      ],
    );
  }
}

/// The plum rounded icon block used by the Figma code, consent and covenant
/// screens, with an optional small accent badge at the trailing corner.
class AuthIconBadge extends StatelessWidget {
  const AuthIconBadge({
    super.key,
    required this.icon,
    this.badgeIcon,
    this.size = 92,
  });

  final IconData icon;
  final IconData? badgeIcon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(size * 0.32),
              boxShadow: WefaqStyle.raisedShadowOf(context),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: size * 0.42, color: AppColors.white),
          ),
          if (badgeIcon != null)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: size * 0.32,
                height: size * 0.32,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(size * 0.1),
                  border: Border.all(color: context.canvasColor, width: 3),
                ),
                alignment: Alignment.center,
                child: Icon(
                  badgeIcon,
                  size: size * 0.18,
                  color: AppColors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Check-row card used by the consent screen.
class ConsentCheckTile extends StatelessWidget {
  const ConsentCheckTile({
    super.key,
    required this.value,
    required this.title,
    required this.onChanged,
    this.note,
  });

  final bool value;
  final String title;
  final String? note;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Semantics(
      checked: value,
      child: Material(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(WefaqStyle.cardRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onChanged(!value),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(WefaqStyle.cardRadius),
              border: Border.all(
                color: value ? scheme.primary : context.hairlineColor,
                width: value ? 1.4 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: value ? scheme.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(7),
                    border: Border.all(
                      color: value ? scheme.primary : context.hairlineColor,
                      width: 1.5,
                    ),
                  ),
                  child:
                      value
                          ? Icon(
                            Icons.check_rounded,
                            size: 16,
                            color: scheme.onPrimary,
                          )
                          : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 12.5,
                          height: 1.6,
                          fontWeight: FontWeight.w600,
                          color: context.inkColor,
                        ),
                      ),
                      if (note != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          note!,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 10.5,
                            height: 1.6,
                            color: context.mutedColor,
                          ),
                        ),
                      ],
                    ],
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

/// Small reassurance line under the primary action.
class AuthAssuranceNote extends StatelessWidget {
  const AuthAssuranceNote({
    super.key,
    required this.text,
    this.icon = Icons.lock_outline_rounded,
  });

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 13, color: context.mutedColor),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 10.5,
              height: 1.5,
              color: context.mutedColor,
            ),
          ),
        ),
      ],
    );
  }
}
