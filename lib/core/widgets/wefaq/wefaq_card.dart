import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/app_colors.dart';
import 'wefaq_style.dart';

/// White rounded surface used for every grouped block in the design.
class WefaqCard extends StatelessWidget {
  const WefaqCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin,
    this.onTap,
    this.color = AppColors.white,
    this.radius = WefaqStyle.cardRadius,
    this.border = true,
    this.shadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color color;
  final double radius;
  final bool border;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);

    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Material(
        color: color,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              border: border ? WefaqStyle.hairline : null,
              boxShadow: shadow ? WefaqStyle.cardShadow : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
