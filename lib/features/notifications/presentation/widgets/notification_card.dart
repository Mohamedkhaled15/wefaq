import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/app_notification.dart';

/// One row in the notifications feed (Figma "MainApp 78:23708").
///
/// Like the chat rows, notifications share one rounded surface, so the card
/// paints no background and only draws the separator when asked to.
class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
    this.showDivider = false,
  });

  final AppNotification notification;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border:
                showDivider
                    ? Border(top: BorderSide(color: context.hairlineColor))
                    : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: context.tileColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _iconFor(notification.type),
                  size: 17,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.message,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        height: 1.7,
                        fontWeight:
                            isUnread ? FontWeight.w700 : FontWeight.w500,
                        color: context.inkColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      notification.timeLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 7,
                        height: 1.5,
                        color: context.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (isUnread) ...[
                const SizedBox(width: 8),
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static IconData _iconFor(String type) {
    return switch (type) {
      'express_interest' || 'accept_interest' => Icons.favorite_border_rounded,
      'profile_picture_view' ||
      'gallery_image_view' ||
      'accept_profile_picture_view_request' ||
      'accept_gallery_image_view_request' ||
      'reject_profile_image_view_request' ||
      'reject_gallery_image_view_request' => Icons.image_outlined,
      _ => Icons.notifications_none_rounded,
    };
  }
}
