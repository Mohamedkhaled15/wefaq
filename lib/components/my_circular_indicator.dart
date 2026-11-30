import 'package:wesall_app/core/ui/flutter_material.dart';

class MyCircularIndicator extends StatelessWidget {
  // variables
  final Gradient? gradient;
  final String? icon;
  final double? width;
  final double? height;
  final double? radius;

  final Color? color;
  final double? opacity;

  const MyCircularIndicator({
    super.key,
    this.gradient,
    this.icon,
    this.width = 36,
    this.height = 36,
    this.radius = 12,
    this.color,
    this.opacity = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(radius!)),
        color: color?.withValues(alpha: opacity!),
        gradient: color == null ? gradient : null,
      ),
      child: const Center(
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      ),
    );
  }
}
