import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../localization/app_language.dart';
import '../../localization/locale_cubit.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/global_theme_ext.dart';
import 'wefaq_icon_button.dart';
import 'wefaq_logo.dart';
import 'wefaq_style.dart';

/// The 44×44 language switch: shows the language you would switch *to*.
class WefaqLanguagePill extends StatelessWidget {
  const WefaqLanguagePill({super.key, this.onDark = false});

  /// Renders the pill for placement on a plum / image header.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleCubit>().state;
    final isArabic = locale.languageCode == AppLanguage.arabic;

    final background =
        onDark ? Colors.white.withValues(alpha: 0.16) : context.cardColor;
    final foreground = onDark ? AppColors.white : context.colorScheme.primary;
    final border =
        onDark ? Colors.white.withValues(alpha: 0.24) : context.hairlineColor;

    return Semantics(
      button: true,
      label: isArabic ? 'Switch to English' : 'التبديل إلى العربية',
      child: SizedBox(
        width: 44,
        height: 44,
        child: Material(
          color: background,
          borderRadius: BorderRadius.circular(WefaqStyle.tileRadius + 2),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => context.read<LocaleCubit>().toggle(),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(WefaqStyle.tileRadius + 2),
                border: Border.all(color: border),
              ),
              alignment: Alignment.center,
              child: Text(
                isArabic ? 'EN' : 'ع',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Home-tab header: brand lockup, greeting and the header actions.
class WefaqMainHeader extends StatelessWidget {
  const WefaqMainHeader({
    super.key,
    required this.greeting,
    this.subtitle,
    this.notificationCount = 0,
    this.onNotifications,
    this.onFilter,
    this.showFilter = true,
  });

  final String greeting;
  final String? subtitle;
  final int notificationCount;
  final VoidCallback? onNotifications;
  final VoidCallback? onFilter;
  final bool showFilter;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        10,
        WefaqStyle.pagePadding,
        10,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const WefaqLogo(height: 30),
                const SizedBox(height: 8),
                Text(
                  greeting,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 18,
                    height: 1.35,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                      color: context.mutedColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const WefaqLanguagePill(),
                const SizedBox(width: 8),
                WefaqIconButton(
                  icon: Icons.notifications_none_rounded,
                  tooltip: 'Notifications',
                  badgeCount: notificationCount,
                  onPressed: onNotifications,
                ),
                if (showFilter) ...[
                  const SizedBox(width: 8),
                  WefaqIconButton(
                    icon: Icons.tune_rounded,
                    tooltip: 'Filters',
                    onPressed: onFilter,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Section header used by the account-style tabs: big title, subtitle, logo.
class WefaqPageHeader extends StatelessWidget {
  const WefaqPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.showLogo = true,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        14,
        WefaqStyle.pagePadding,
        12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 22,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                      color: context.mutedColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 12),
            Padding(padding: const EdgeInsets.only(top: 4), child: trailing!),
          ] else if (showLogo) ...[
            const SizedBox(width: 12),
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: WefaqLogo(height: 28, showWordmark: false),
            ),
          ],
        ],
      ),
    );
  }
}

/// Compact header for pushed screens: back affordance, title and actions.
class WefaqSubHeader extends StatelessWidget {
  const WefaqSubHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
    this.showBack = true,
    this.onBack,
  });

  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final bool showBack;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        10,
        WefaqStyle.pagePadding,
        10,
      ),
      child: Row(
        children: [
          if (showBack) ...[
            WefaqIconButton(
              icon:
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward_rounded
                      : Icons.arrow_back_rounded,
              tooltip: 'Back',
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 18,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      height: 1.4,
                      color: context.mutedColor,
                    ),
                  ),
              ],
            ),
          ),
          for (final action in actions) ...[const SizedBox(width: 8), action],
        ],
      ),
    );
  }
}

/// Header used by the profile wizard: language pill on the start edge, the
/// brand lockup centered and the back affordance on the end edge — the
/// arrangement from the Figma wizard frames (`2008:3` … `2008:1994`).
class WefaqWizardHeader extends StatelessWidget {
  const WefaqWizardHeader({super.key, this.onBack, this.showBack = true});

  final VoidCallback? onBack;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        10,
        WefaqStyle.pagePadding,
        6,
      ),
      child: Row(
        children: [
          const WefaqLanguagePill(),
          Expanded(child: Center(child: WefaqLogo(height: 26))),
          if (showBack)
            WefaqIconButton(
              icon:
                  isRtl
                      ? Icons.arrow_forward_rounded
                      : Icons.arrow_back_rounded,
              tooltip: 'Back',
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            )
          else
            const SizedBox(width: 44),
        ],
      ),
    );
  }
}
