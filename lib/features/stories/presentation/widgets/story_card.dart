import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/success_story.dart';

/// Card for one success story in the stories list.
class StoryCard extends StatelessWidget {
  const StoryCard({
    super.key,
    required this.story,
    required this.number,
    required this.onRead,
  });

  final SuccessStory story;

  /// Two-digit display order, e.g. `01`.
  final String number;

  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.tileColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              number,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  story.title,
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
                if (story.date.trim().isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.wf_stories_posted_on(story.date),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                      color: context.mutedColor,
                    ),
                  ),
                ],
                const SizedBox(height: 7),
                Text(
                  story.details,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10,
                    height: 1.75,
                    color: context.mutedColor,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: onRead,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.wf_read_full_story,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Icon(
                          isRtl
                              ? Icons.arrow_back_rounded
                              : Icons.arrow_forward_rounded,
                          size: 13,
                          color: AppColors.accent,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
