import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../../theme/global_theme_ext.dart';

enum WefaqLogoVariant { color, white }

/// The Wefaq lockup: the two-figure mark plus the Arabic wordmark.
///
/// The wordmark is set in the same IBM Plex Sans Arabic Bold the design uses,
/// so it stays crisp at any density instead of shipping a bitmap lockup.
class WefaqLogo extends StatelessWidget {
  const WefaqLogo({
    super.key,
    this.height = 32,
    this.variant = WefaqLogoVariant.color,
    this.showWordmark = true,
  });

  final double height;
  final WefaqLogoVariant variant;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    final isWhite = variant == WefaqLogoVariant.white;
    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          isWhite
              ? 'assets/images/wefaq/wefaq-mark-white.png'
              : 'assets/images/wefaq/wefaq-mark-color.png',
          width: height,
          height: height,
          cacheWidth: (height * devicePixelRatio).round(),
          filterQuality: FilterQuality.high,
          excludeFromSemantics: true,
          semanticLabel: 'Wefaq',
        ),
        if (showWordmark) ...[
          SizedBox(width: height * 0.22),
          Text(
            'وفاق',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: height * 0.88,
              height: 1.0,
              fontWeight: FontWeight.w700,
              color: isWhite ? AppColors.white : context.colorScheme.primary,
            ),
          ),
        ],
      ],
    );
  }
}

/// Mark only — used as a watermark and inside compact badges.
class WefaqLogoMark extends StatelessWidget {
  const WefaqLogoMark({
    super.key,
    this.size = 32,
    this.variant = WefaqLogoVariant.color,
  });

  final double size;
  final WefaqLogoVariant variant;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      variant == WefaqLogoVariant.white
          ? 'assets/images/wefaq/wefaq-mark-white.png'
          : 'assets/images/wefaq/wefaq-mark-color.png',
      width: size,
      height: size,
      cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
      filterQuality: FilterQuality.high,
      excludeFromSemantics: true,
    );
  }
}
