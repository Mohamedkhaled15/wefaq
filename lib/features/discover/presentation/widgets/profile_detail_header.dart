import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/member_interaction.dart';
import '../../domain/entities/public_profile.dart';

/// Photo header of the profile detail screen with the overlay actions.
class ProfileDetailHeader extends StatelessWidget {
  const ProfileDetailHeader({
    super.key,
    required this.profile,
    required this.interaction,
    required this.isActionRunning,
    required this.onBack,
    required this.onToggleShortlist,
    required this.onMore,
  });

  final PublicProfile profile;
  final MemberInteraction interaction;
  final bool isActionRunning;
  final VoidCallback onBack;
  final VoidCallback onToggleShortlist;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final topInset = MediaQuery.paddingOf(context).top;
    final locked = profile.photoLocked(interaction) || !profile.hasPhoto;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Stack(
      fit: StackFit.expand,
      children: [
        if (!locked)
          AppImage(path: profile.photo, fit: BoxFit.cover)
        else
          const ProtectedPhoto(showSheen: false),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                context.inkColor.withValues(alpha: 0.18),
                context.inkColor.withValues(alpha: 0.04),
                context.inkColor.withValues(alpha: 0.32),
              ],
            ),
          ),
        ),
        if (locked)
          Positioned(
            left: 0,
            right: 0,
            bottom: 96,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 12,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      l10n.wf_protected_photo,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Positioned(
          top: topInset + 10,
          left: WefaqStyle.pagePadding,
          right: WefaqStyle.pagePadding,
          child: Row(
            children: [
              WefaqIconButton(
                icon:
                    isRtl
                        ? Icons.arrow_forward_rounded
                        : Icons.arrow_back_rounded,
                tooltip: l10n.wf_back,
                onPressed: onBack,
              ),
              const Spacer(),
              WefaqIconButton(
                icon:
                    interaction.isShortlisted
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                tooltip:
                    interaction.isShortlisted
                        ? l10n.common_shortlisted
                        : l10n.common_shortlist,
                onPressed: isActionRunning ? null : onToggleShortlist,
              ),
              const SizedBox(width: 8),
              WefaqIconButton(
                icon: Icons.more_horiz_rounded,
                tooltip: l10n.wf_more,
                onPressed: onMore,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
