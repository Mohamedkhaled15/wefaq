import 'package:wesall_app/core/ui/flutter_material.dart';

enum AppButtonType { primary, secondary, outlined, danger }

/// Standard app button with loading and disabled states.
///
/// Width is content-driven unless [width] is provided; the button is capped at
/// 480 logical pixels so it never stretches absurdly on tablets.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.type = AppButtonType.primary,
    this.width,
    this.height = 52,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.radius = 14,
  });

  final String title;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final AppButtonType type;
  final double? width;
  final double height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = !isDisabled && !isLoading && onPressed != null;
    final foreground = _foregroundColor(theme);

    Widget content;
    if (isLoading) {
      content = SizedBox(
        height: 22,
        width: 22,
        child: CircularProgressIndicator.adaptive(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(foreground),
        ),
      );
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    }

    final button = SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: _style(theme, isEnabled),
        child: content,
      ),
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480, minHeight: 48),
      child: width == null ? button : SizedBox(width: width, child: button),
    );
  }

  Color _foregroundColor(ThemeData theme) {
    if (foregroundColor != null) return foregroundColor!;
    switch (type) {
      case AppButtonType.primary:
        return theme.colorScheme.onPrimary;
      case AppButtonType.secondary:
        return theme.colorScheme.onSecondary;
      case AppButtonType.outlined:
        return theme.colorScheme.primary;
      case AppButtonType.danger:
        return theme.colorScheme.onError;
    }
  }

  ButtonStyle _style(ThemeData theme, bool isEnabled) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
    final labelStyle = theme.textTheme.labelLarge?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w700,
    );

    switch (type) {
      case AppButtonType.primary:
        return ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? theme.colorScheme.primary,
          foregroundColor: _foregroundColor(theme),
          disabledBackgroundColor: (backgroundColor ??
                  theme.colorScheme.primary)
              .withValues(alpha: 0.35),
          disabledForegroundColor: _foregroundColor(
            theme,
          ).withValues(alpha: 0.75),
          elevation: 0,
          shape: shape,
          textStyle: labelStyle,
        );
      case AppButtonType.secondary:
        return ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? theme.colorScheme.secondary,
          foregroundColor: _foregroundColor(theme),
          elevation: 0,
          shape: shape,
          textStyle: labelStyle,
        );
      case AppButtonType.outlined:
        return ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.transparent,
          foregroundColor: _foregroundColor(theme),
          elevation: 0,
          side: BorderSide(
            color: borderColor ?? theme.colorScheme.primary,
            width: 1.2,
          ),
          shape: shape,
          textStyle: labelStyle,
        );
      case AppButtonType.danger:
        return ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? theme.colorScheme.error,
          foregroundColor: _foregroundColor(theme),
          elevation: 0,
          shape: shape,
          textStyle: labelStyle,
        );
    }
  }
}
