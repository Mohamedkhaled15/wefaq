import 'package:wesall_app/core/ui/flutter_material.dart';

import 'app_semantic_colors.dart';

extension GlobalThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  bool get isDarkMode => theme.brightness == Brightness.dark;

  /// Semantic colors not covered by [ColorScheme].
  AppSemanticColors get semanticColors =>
      theme.extension<AppSemanticColors>() ??
      (isDarkMode ? AppSemanticColors.dark : AppSemanticColors.light);

  /// Brand gradient for headers, splash and premium surfaces.
  Gradient get brandGradient => semanticColors.brandGradient;

  /// Page background behind every scrollable.
  Color get canvasColor => semanticColors.canvas;

  /// Card / sheet surface.
  Color get cardColor => semanticColors.card;

  /// Softer grouped surface (rows, track backgrounds).
  Color get tileColor => semanticColors.tile;

  /// Primary text and icon color.
  Color get inkColor => semanticColors.ink;

  /// Secondary body text.
  Color get mutedColor => semanticColors.mutedText;

  /// Hairline border color.
  Color get hairlineColor => semanticColors.border;

  /// Plum accent at tint strength (selected chips, protected blocks).
  Color get brandTint => semanticColors.brandTint;

  /// Peach accent at tint strength (badges, soft highlights).
  Color get accentTint => semanticColors.accentTint;
}
