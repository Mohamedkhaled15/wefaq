import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Placeholder art for the "protected photo" state in the design.
///
/// The Figma comp blurs the member's photo until a picture request is accepted;
/// this renders the same anonymised silhouette instead of a stock portrait.
class ProtectedPhoto extends StatelessWidget {
  const ProtectedPhoto({super.key, this.showSheen = true});

  final bool showSheen;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFDCC3DA), Color(0xFFF3DED2)],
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
                    color: AppColors.primary.withValues(alpha: 0.42),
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
                  color: AppColors.primary.withValues(alpha: 0.55),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          if (showSheen)
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  colors: [Color(0x33FFFFFF), Color(0x00FFFFFF)],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
