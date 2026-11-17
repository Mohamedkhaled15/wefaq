import 'package:wesall_app/core/ui/flutter_material.dart';

import '../core/theme/app_colors.dart';

/// Legacy palette bridge.
///
/// The Redux screens still read colors from `MyTheme`; every value now maps to
/// the Wefaq design tokens so both UI trees stay on the same brand.
class MyTheme {
  // Brand
  static const Color app_accent_color = AppColors.primary;

  static Color gradient_color_1 = AppColors.primary;
  static Color gradient_color_2 = AppColors.accent;

  // Status
  static Color success = AppColors.success;
  static Color failure = AppColors.error;
  static Color real_review = AppColors.error;
  static Color icon_premium_color = AppColors.premium;

  // Progress
  static Color light_sea_green = AppColors.info;
  static Color green = AppColors.success;
  static Color medium_sea_green = AppColors.success;

  // Neutrals
  static const Color white = AppColors.white;
  static const Color black = AppColors.black;
  static Color solitude = AppColors.solitude;
  static Color zircon = AppColors.zircon;
  static Color very_light_grey = AppColors.lightGrey;
  static Color light_grey = AppColors.lightGrey;
  static Color gull_grey = AppColors.gullGrey;
  static Color silver = AppColors.stormGrey;
  static Color storm_grey = AppColors.stormGrey;
  static Color arsenic = AppColors.arsenic;
}
