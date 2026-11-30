import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

/// Auth-only styling derived from the global theme.
class AuthTheme {
  const AuthTheme(this.context);

  final BuildContext context;

  LinearGradient get headerGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [context.colorScheme.primary, context.colorScheme.secondary],
  );

  BoxDecoration get formCardDecoration => BoxDecoration(
    color: context.colorScheme.surface,
    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
    boxShadow: [
      if (!context.isDarkMode)
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.06),
          blurRadius: 24,
          offset: const Offset(0, -4),
        ),
    ],
  );

  TextStyle? get titleStyle => context.textTheme.headlineSmall?.copyWith(
    fontWeight: FontWeight.w700,
    color: context.colorScheme.onSurface,
  );

  TextStyle? get subtitleStyle => context.textTheme.bodyMedium?.copyWith(
    color: context.semanticColors.mutedText,
  );

  BoxDecoration get logoBadgeDecoration => BoxDecoration(
    color: Colors.white.withValues(alpha: 0.14),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
  );
}

extension AuthThemeContext on BuildContext {
  AuthTheme get authTheme => AuthTheme(this);
}
