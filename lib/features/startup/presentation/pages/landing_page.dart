import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';

/// Public welcome screen, rebuilt from the Figma "App 77:592" frame.
class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          8,
          WefaqStyle.pagePadding,
          20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const WefaqLogo(height: 28),
                const Spacer(),
                const WefaqLanguagePill(),
              ],
            ),
            const SizedBox(height: 18),
            const _LandingHero(),
            const SizedBox(height: 24),
            Text(
              l10n.wf_landing_title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 26,
                height: 1.35,
                fontWeight: FontWeight.w700,
                color: context.inkColor,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.wf_landing_subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 14,
                height: 1.7,
                fontWeight: FontWeight.w400,
                color: context.mutedColor,
              ),
            ),
            const SizedBox(height: 24),
            AppButton(
              title: l10n.wf_create_account,
              onPressed: () => context.push(AppRoutes.register),
            ),
            const SizedBox(height: 12),
            AppButton(
              title: l10n.wf_sign_in,
              type: AppButtonType.outlined,
              backgroundColor: context.cardColor,
              borderColor: context.hairlineColor,
              onPressed: () => context.push(AppRoutes.login),
            ),
            const SizedBox(height: 32),
            Text(
              l10n.wf_terms_consent,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 9,
                height: 1.5,
                color: context.mutedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Soft gradient plate with the plum diamond mark and arch outlines.
class _LandingHero extends StatelessWidget {
  const _LandingHero();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 362 / 268,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF7E3E4), Color(0xFFFDF7F1)],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const _HeroArch(size: 268, opacity: 0.55),
              const _HeroArch(size: 196, opacity: 0.4),
              Transform.rotate(
                angle: math.pi / 4,
                child: Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF6B3468), AppColors.primary],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.28),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Transform.rotate(
                    angle: -math.pi / 4,
                    child: const Center(
                      child: WefaqLogoMark(
                        size: 62,
                        variant: WefaqLogoVariant.white,
                      ),
                    ),
                  ),
                ),
              ),
              const Positioned(
                top: 44,
                left: 58,
                child: _DiamondDot(size: 14, color: AppColors.accent),
              ),
              const Positioned(
                top: 132,
                right: 62,
                child: _DiamondDot(size: 11, color: Color(0xFFE9A98C)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroArch extends StatelessWidget {
  const _HeroArch({required this.size, required this.opacity});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Transform.translate(
        offset: Offset(0, size * 0.32),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(size / 2)),
            border: Border.all(
              color: AppColors.white.withValues(alpha: opacity),
              width: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}

class _DiamondDot extends StatelessWidget {
  const _DiamondDot({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: math.pi / 4,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}
