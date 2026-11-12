import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import '../images/app_image.dart';

/// Circular avatar for member photos and profile headers.
///
/// Falls back to the member's initial on a plum tint when there is no photo,
/// which keeps the protected-photo flow from showing a broken image.
class WefaqAvatar extends StatelessWidget {
  const WefaqAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = 44,
    this.ring = false,
    this.isOnline = false,
  });

  final String? imageUrl;
  final String? name;
  final double size;
  final bool ring;
  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    final trimmedName = name?.trim() ?? '';
    final initial = trimmedName.isEmpty ? null : trimmedName.substring(0, 1);

    final avatar = ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child:
            imageUrl != null && imageUrl!.trim().isNotEmpty
                ? AppImage(
                  path: imageUrl!,
                  width: size,
                  height: size,
                  fit: BoxFit.cover,
                )
                : Container(
                  color: AppColors.lightSurfaceVariant,
                  alignment: Alignment.center,
                  child:
                      initial == null
                          ? Icon(
                            Icons.person_outline_rounded,
                            size: size * 0.5,
                            color: AppColors.primary,
                          )
                          : Text(
                            initial,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: size * 0.38,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                ),
      ),
    );

    return SizedBox(
      width: size + (ring ? 6 : 0),
      height: size + (ring ? 6 : 0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (ring)
            Container(
              width: size + 6,
              height: size + 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.lightSurfaceVariant,
                  width: 2,
                ),
              ),
            ),
          avatar,
          if (isOnline)
            PositionedDirectional(
              bottom: 1,
              end: 1,
              child: Container(
                width: size * 0.26,
                height: size * 0.26,
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
