import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Shared measurements and surfaces for the Wefaq design language.
///
/// Every value is lifted from the Figma UI kit: 20pt page gutters, 14–16pt
/// card radii, pill-shaped chips and a very soft warm hairline.
abstract final class WefaqStyle {
  static const double pagePadding = 20;
  static const double cardRadius = 16;
  static const double fieldRadius = 14;
  static const double tileRadius = 12;
  static const double pillRadius = 100;
  static const double sectionGap = 20;
  static const double itemGap = 12;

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
