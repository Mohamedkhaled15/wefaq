import 'package:wesall_app/core/ui/flutter_material.dart';

import 'app_colors.dart';

/// Extra semantic colors that do not exist in [ColorScheme].
///
/// The Wefaq UI is built on a warm cream canvas, white cards and a plum ink,
/// so those roles need names that survive a brightness switch. Widgets read
/// them through `context.semanticColors` instead of `AppColors.white` /
/// `AppColors.brandCream`, which is what makes the whole tree react to
/// [ThemeMode].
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
    required this.canvas,
    required this.card,
    required this.tile,
    required this.ink,
    required this.accentTint,
    required this.brandTint,
    required this.fieldFill,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color premium;

  /// Hairline borders on cards, fields and dividers.
  final Color border;

  /// Secondary body text.
  final Color mutedText;
  final Gradient brandGradient;

  /// Page background behind every scrollable.
  final Color canvas;

  /// Surface of a card or sheet sitting on [canvas].
  final Color card;

  /// Softer surface used for grouped rows and progress tracks.
  final Color tile;

  /// Primary text / icon color ("ink").
  final Color ink;

  /// Peach accent at tint strength (badges, soft highlights).
  final Color accentTint;

  /// Plum accent at tint strength (selected chips, protected blocks).
  final Color brandTint;

  /// Input fill, one step lighter than [card] on dark and pure white on light.
  final Color fieldFill;

  static const AppSemanticColors light = AppSemanticColors(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    premium: AppColors.premium,
    border: AppColors.lightBorder,
    mutedText: AppColors.lightTextSecondary,
    brandGradient: AppColors.brandGradient,
    canvas: AppColors.brandCream,
    card: AppColors.lightSurface,
    tile: AppColors.tile,
    ink: AppColors.brandInk,
    accentTint: AppColors.peachTint,
    brandTint: AppColors.plumTint,
    fieldFill: AppColors.white,
  );

  static const AppSemanticColors dark = AppSemanticColors(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    premium: AppColors.premium,
    border: AppColors.darkBorder,
    mutedText: AppColors.darkTextSecondary,
    brandGradient: AppColors.brandGradient,
    canvas: AppColors.darkBackground,
    card: AppColors.darkSurface,
    tile: AppColors.darkSurfaceVariant,
    ink: AppColors.darkTextPrimary,
    accentTint: Color(0xFF3A2A26),
    brandTint: Color(0xFF342A36),
    fieldFill: AppColors.darkSurfaceVariant,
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
    Color? canvas,
    Color? card,
    Color? tile,
    Color? ink,
    Color? accentTint,
    Color? brandTint,
    Color? fieldFill,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      premium: premium ?? this.premium,
      border: border ?? this.border,
      mutedText: mutedText ?? this.mutedText,
      brandGradient: brandGradient ?? this.brandGradient,
      canvas: canvas ?? this.canvas,
      card: card ?? this.card,
      tile: tile ?? this.tile,
      ink: ink ?? this.ink,
      accentTint: accentTint ?? this.accentTint,
      brandTint: brandTint ?? this.brandTint,
      fieldFill: fieldFill ?? this.fieldFill,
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
      canvas: Color.lerp(canvas, other.canvas, t) ?? canvas,
      card: Color.lerp(card, other.card, t) ?? card,
      tile: Color.lerp(tile, other.tile, t) ?? tile,
      ink: Color.lerp(ink, other.ink, t) ?? ink,
      accentTint: Color.lerp(accentTint, other.accentTint, t) ?? accentTint,
      brandTint: Color.lerp(brandTint, other.brandTint, t) ?? brandTint,
      fieldFill: Color.lerp(fieldFill, other.fieldFill, t) ?? fieldFill,
    );
  }
}
