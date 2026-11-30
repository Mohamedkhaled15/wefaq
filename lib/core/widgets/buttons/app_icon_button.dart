import 'package:wesall_app/core/ui/flutter_material.dart';

/// Circular icon action with a guaranteed 48×48 touch target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.size = 48,
    this.iconSize = 22,
    this.isSelected = false,
    this.backgroundColor,
    this.foregroundColor,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double size;
  final double iconSize;
  final bool isSelected;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background =
        backgroundColor ??
        (isSelected
            ? scheme.primary.withValues(alpha: 0.12)
            : Colors.transparent);

    return Tooltip(
      message: tooltip ?? '',
      child: Material(
        color: background,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              icon,
              size: iconSize,
              color:
                  foregroundColor ??
                  (isSelected ? scheme.primary : scheme.onSurface),
            ),
          ),
        ),
      ),
    );
  }
}
