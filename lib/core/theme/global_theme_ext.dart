import 'package:wesall_app/core/ui/flutter_material.dart';

import 'app_semantic_colors.dart';

extension GlobalThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  bool get isDarkMode => theme.brightness == Brightness.dark;

  /// Semantic colors not covered by [ColorScheme].
  AppSemanticColors get semanticColors =>
      theme.extension<AppSemanticColors>() ?? AppSemanticColors.light;

  /// Brand gradient for headers, splash and premium surfaces.
  Gradient get brandGradient => semanticColors.brandGradient;
}
