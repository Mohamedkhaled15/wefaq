import 'package:intl/intl.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../domain/entities/chat_thread.dart';

/// One row in the member inbox (Figma "Chat 78:20565").
///
/// Rows are designed to be stacked inside a single rounded surface, so the
/// tile itself paints no background; [showDivider] draws the hairline that
/// separates consecutive conversations.
class ChatThreadTile extends StatelessWidget {
  const ChatThreadTile({
    super.key,
    required this.thread,
    this.onTap,
    this.showDivider = false,
  });

  final ChatThread thread;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final timeLabel = _timeLabel(context);
    final preview =
        thread.lastMessage.trim().isEmpty
            ? l10n.chat_list_last_message_empty
            : thread.lastMessage;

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
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          child: Row(
            children: [
              _Avatar(thread: thread),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            thread.memberName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 14,
                              height: 1.4,
                              fontWeight: FontWeight.w700,
                              color: context.inkColor,
                            ),
                          ),
                        ),
                        if (thread.packageImage.trim().isNotEmpty) ...[
                          const SizedBox(width: 5),
                          SizedBox(
                            width: 18,
                            height: 16,
                            child: AppImage(
                              path: thread.packageImage,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                        const SizedBox(width: 8),
                        Text(
                          timeLabel ?? '',
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 10,
                            height: 1.4,
                            fontWeight: FontWeight.w500,
                            color: context.mutedColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            preview,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 11,
                              height: 1.5,
                              fontWeight:
                                  thread.hasUnread
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                              color:
                                  thread.hasUnread
                                      ? context.inkColor
                                      : context.mutedColor,
                            ),
                          ),
                        ),
                        if (thread.hasUnread) ...[
                          const SizedBox(width: 8),
                          _UnreadBadge(
                            count: thread.unreadCount,
                            semanticLabel: l10n.chat_list_unread_messages,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _timeLabel(BuildContext context) {
    final label = thread.lastMessageLabel.trim();
    if (label.isNotEmpty && DateTime.tryParse(label) == null) return label;

    final at = thread.lastMessageAt;
    if (at == null) return null;

    final locale = Localizations.localeOf(context).toLanguageTag();
    try {
      return DateFormat.jm(locale).format(at);
    } on Object {
      return DateFormat.jm().format(at);
    }
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.thread});

  final ChatThread thread;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 53,
      height: 53,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipOval(
            child: SizedBox(
              width: 53,
              height: 53,
              child:
                  thread.memberPhoto.trim().isEmpty
                      ? Container(
                        color: context.tileColor,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.person_outline_rounded,
                          size: 24,
                          color: AppColors.primary,
                        ),
                      )
                      : AppImage(
                        path: thread.memberPhoto,
                        width: 53,
                        height: 53,
                        fit: BoxFit.cover,
                      ),
            ),
          ),
          PositionedDirectional(
            start: 1,
            bottom: 1,
            child: Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: thread.isOnline ? AppColors.success : context.mutedColor,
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

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count, required this.semanticLabel});

  final int count;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final label = count > 99 ? '99+' : '$count';

    return Semantics(
      label: '$semanticLabel: $count',
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 19),
        height: 19,
        padding: const EdgeInsets.symmetric(horizontal: 5),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          maxLines: 1,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 10,
            height: 1,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
