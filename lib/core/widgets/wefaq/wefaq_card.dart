import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/global_theme_ext.dart';
import 'wefaq_style.dart';

/// Rounded surface used for every grouped block in the design.
///
/// The fill follows the theme (`context.cardColor`), so cards stay correct when
/// the app switches to dark instead of remaining pure white.
class WefaqCard extends StatelessWidget {
  const WefaqCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin,
    this.onTap,
    this.color,
    this.radius = WefaqStyle.cardRadius,
    this.border = true,
    this.shadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

  /// Overrides the themed card surface.
  final Color? color;
  final double radius;
  final bool border;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);

    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Material(
        color: color ?? context.cardColor,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              border: border ? WefaqStyle.hairlineOf(context) : null,
              boxShadow: shadow ? WefaqStyle.cardShadowOf(context) : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
