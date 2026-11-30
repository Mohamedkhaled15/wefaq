import 'dart:ui';

import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/global_theme_ext.dart';

/// Placeholder art for the "protected photo" state in the design.
///
/// The Figma comp blurs the member's photo until a picture request is accepted;
/// this renders the same anonymised silhouette instead of a stock portrait.
class ProtectedPhoto extends StatelessWidget {
  const ProtectedPhoto({super.key, this.showSheen = true});

  final bool showSheen;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final dark = context.isDarkMode;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors:
              dark
                  ? const [Color(0xFF3A2B3C), Color(0xFF34262A)]
                  : const [Color(0xFFDCC3DA), Color(0xFFF3DED2)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              widthFactor: 0.7,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
                child: Container(
                  height: 210,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: dark ? 0.55 : 0.42),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(120),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: const Alignment(0, 0.35),
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: dark ? 0.7 : 0.55),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          if (showSheen)
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  colors: [
                    Colors.white.withValues(alpha: dark ? 0.08 : 0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
