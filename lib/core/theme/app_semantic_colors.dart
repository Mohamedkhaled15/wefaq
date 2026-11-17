import 'package:wesall_app/core/ui/flutter_material.dart';

import 'app_colors.dart';

/// Extra semantic colors that do not exist in [ColorScheme].
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.warning,
    required this.info,
    required this.premium,
    required this.border,
    required this.mutedText,
    required this.brandGradient,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color premium;
  final Color border;
  final Color mutedText;
  final Gradient brandGradient;

  static const AppSemanticColors light = AppSemanticColors(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    premium: AppColors.premium,
    border: AppColors.lightBorder,
    mutedText: AppColors.lightTextSecondary,
    brandGradient: AppColors.brandGradient,
  );

  static const AppSemanticColors dark = AppSemanticColors(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    premium: AppColors.premium,
    border: AppColors.darkBorder,
    mutedText: AppColors.darkTextSecondary,
    brandGradient: AppColors.brandGradient,
  );

  @override
  AppSemanticColors copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? premium,
    Color? border,
    Color? mutedText,
    Gradient? brandGradient,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      premium: premium ?? this.premium,
      border: border ?? this.border,
      mutedText: mutedText ?? this.mutedText,
      brandGradient: brandGradient ?? this.brandGradient,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      info: Color.lerp(info, other.info, t) ?? info,
      premium: Color.lerp(premium, other.premium, t) ?? premium,
      border: Color.lerp(border, other.border, t) ?? border,
      mutedText: Color.lerp(mutedText, other.mutedText, t) ?? mutedText,
      brandGradient: t < 0.5 ? brandGradient : other.brandGradient,
    );
  }
}
