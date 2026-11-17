import 'dart:math' as math;

import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Brand lockup for the splash screen.
///
/// Visual spec: Figma "Wefaq" UI kit, splash frame (402 x 874).
/// All measurements are the design's logical pixels; the layout adapts through
/// a centred column so it stays balanced on every screen size.
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Stack(
      children: [
        const Positioned.fill(child: _SplashRays()),
        SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const _SplashMark(),
                          const SizedBox(height: 3),
                          Text(
                            l10n.splash_brand_mark,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: AppTypography.arabicFontFamily,
                              fontSize: 42,
                              height: 1,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.5,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            // Letter spacing trails the last glyph; nudge the
                            // tracked word back to its optical centre.
                            padding: const EdgeInsets.only(left: 4),
                            child: Text(
                              l10n.splash_brand_latin,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: AppTypography.arabicFontFamily,
                                fontSize: 8,
                                height: 1,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 4,
                                color: Color(0xADFFFFFF),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.splash_tagline,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: AppTypography.arabicFontFamily,
                              fontSize: 15,
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                              color: Color(0xBDFFFFFF),
                            ),
                          ),
                          const SizedBox(height: 19.5),
                          const _SplashDivider(),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Two crossing 45° light rays across the brand background.
class _SplashRays extends StatelessWidget {
  const _SplashRays();

  static const List<Color> _beam = [
    Color(0x00FFFFFF),
    Color(0xFFFFFFFF),
    Color(0x00FFFFFF),
  ];
  static const List<double> _beamStops = [0.47, 0.48, 0.5];

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: Opacity(
        opacity: 0.08,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: _beam,
                    stops: _beamStops,
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _beam,
                    stops: _beamStops,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Brand lockup: soft filled diamond, two hairline diamonds and the Wefaq mark.
class _SplashMark extends StatelessWidget {
  const _SplashMark();

  /// Layout box of the mark; the painted diamonds overflow it slightly.
  static const double _box = 210;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _box,
      height: _box,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: CustomPaint(painter: _SplashMarkPainter()),
          ),
          Image.asset(
            'assets/logo/wefaq-symbol.png',
            width: 102,
            height: 102,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
          ),
        ],
      ),
    );
  }
}

/// Paints the Figma diamond stack at [size].
///
/// A rotated rounded square is built as a path so the drop shadow can keep a
/// screen-space downward offset and stay masked out of the translucent fill —
/// exactly like the design, where the diamond interior is a flat 8% white.
class _SplashMarkPainter extends CustomPainter {
  const _SplashMarkPainter();

  static const double _shadowSigma = 41;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final fill = _diamondPath(center, 148);

    final outside =
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(const Rect.fromLTRB(-4096, -4096, 4096, 4096))
          ..addPath(fill, Offset.zero);

    canvas.save();
    canvas.clipPath(outside);
    canvas.drawPath(
      fill.shift(const Offset(0, 30)),
      Paint()
        ..color = const Color(0x47231A24)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, _shadowSigma),
    );
    canvas.restore();

    canvas.drawPath(fill, Paint()..color = const Color(0x14FFFFFF));
    _stroke(canvas, _diamondPath(center, 122), const Color(0x215B2A5E));
    _stroke(canvas, _diamondPath(center, 180), const Color(0x21FFFFFF));
  }

  void _stroke(Canvas canvas, Path path, Color color) {
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _SplashMarkPainter oldDelegate) => false;
}

/// Rounded square rotated by 45°, matching the design's diamond ornament.
Path _diamondPath(Offset center, double size) {
  final rect = Rect.fromCenter(center: center, width: size, height: size);
  final rotation =
      Matrix4.identity()
        ..translateByDouble(center.dx, center.dy, 0, 1)
        ..rotateZ(-math.pi / 4)
        ..translateByDouble(-center.dx, -center.dy, 0, 1);

  final path =
      Path()..addRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: const Radius.circular(44),
          topRight: const Radius.circular(63),
          bottomRight: const Radius.circular(44),
          bottomLeft: const Radius.circular(63),
        ),
      );

  // `Path.transform` returns a new path; it does not mutate the receiver.
  return path.transform(rotation.storage);
}

/// Hairline rule with a peach diamond at its centre.
class _SplashDivider extends StatelessWidget {
  const _SplashDivider();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 105,
      height: 12,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const SizedBox(
            width: 105,
            height: 1,
            child: ColoredBox(color: Color(0x33FFFFFF)),
          ),
          Transform.rotate(
            angle: math.pi / 4,
            child: const SizedBox(
              width: 8,
              height: 8,
              child: ColoredBox(color: AppColors.brandPeach),
            ),
          ),
        ],
      ),
    );
  }
}
