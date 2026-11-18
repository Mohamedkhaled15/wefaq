import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/app_colors.dart';
import '../../theme/global_theme_ext.dart';

/// Shared measurements and surfaces for the Wefaq design language.
///
/// Every value is lifted from the Figma UI kit: 20pt page gutters, 14–16pt
/// card radii, pill-shaped chips and a very soft warm hairline.
///
/// Colors are resolved from the active theme through the `*Of(context)`
/// helpers so light and dark share one implementation. The static defaults are
/// kept only for call sites that genuinely sit outside a [BuildContext].
abstract final class WefaqStyle {
  static const double pagePadding = 20;
  static const double cardRadius = 16;
  static const double fieldRadius = 14;
  static const double tileRadius = 12;
  static const double pillRadius = 100;
  static const double sectionGap = 20;
  static const double itemGap = 12;

  // --- Theme-aware surfaces -------------------------------------------------

  /// Hairline border for the current brightness.
  static Border hairlineOf(BuildContext context) =>
      Border.fromBorderSide(BorderSide(color: context.hairlineColor));

  /// Soft elevation. Dark surfaces read depth from contrast, not shadows.
  static List<BoxShadow> cardShadowOf(BuildContext context) {
    if (context.isDarkMode) {
      return const [
        BoxShadow(
          color: Color(0x33000000),
          blurRadius: 16,
          offset: Offset(0, 6),
        ),
      ];
    }
    return [
      BoxShadow(
        color: AppColors.brandInk.withValues(alpha: 0.04),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ];
  }

  static List<BoxShadow> raisedShadowOf(BuildContext context) {
    if (context.isDarkMode) {
      return const [
        BoxShadow(
          color: Color(0x4D000000),
          blurRadius: 16,
          offset: Offset(0, 4),
        ),
      ];
    }
    return [
      BoxShadow(
        color: AppColors.brandInk.withValues(alpha: 0.08),
        blurRadius: 16,
        offset: const Offset(0, 4),
      ),
    ];
  }

  /// Card surface for the current brightness.
  static BoxDecoration cardOf(
    BuildContext context, {
    Color? color,
    double radius = cardRadius,
    bool border = true,
    bool shadow = true,
  }) {
    return BoxDecoration(
      color: color ?? context.cardColor,
      borderRadius: BorderRadius.circular(radius),
      border: border ? hairlineOf(context) : null,
      boxShadow: shadow ? cardShadowOf(context) : null,
    );
  }

  /// Soft grouped surface for the current brightness.
  static BoxDecoration tileOf(
    BuildContext context, {
    Color? color,
    double radius = tileRadius,
  }) {
    return BoxDecoration(
      color: color ?? context.tileColor,
      borderRadius: BorderRadius.circular(radius),
    );
  }

  // --- Legacy statics (light only) -----------------------------------------

  static const Border hairline = Border.fromBorderSide(
    BorderSide(color: AppColors.hairline),
  );

  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: AppColors.brandInk.withValues(alpha: 0.04),
      blurRadius: 18,
      offset: const Offset(0, 6),
    ),
  ];

  static List<BoxShadow> get raisedShadow => [
    BoxShadow(
      color: AppColors.brandInk.withValues(alpha: 0.08),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static BoxDecoration card({
    Color color = AppColors.white,
    double radius = cardRadius,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: hairline,
      boxShadow: cardShadow,
    );
  }

  static BoxDecoration tile({
    Color color = AppColors.plumTint,
    double radius = tileRadius,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
    );
  }
}
