import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';

/// Success stories tab, rebuilt from the Figma "MainApp 78:21641" frame.
///
/// The Figma prototype ships three demo journeys; they are rendered from
/// localised copy until the stories endpoint is available.
class SuccessStoriesPage extends StatelessWidget {
  const SuccessStoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final yearFormat = NumberFormat(
      '0',
      Localizations.localeOf(context).toLanguageTag(),
    );

    final stories = [
      _StoryData(
        number: '01',
        title: l10n.wf_story_1_title,
        place: l10n.wf_saudi,
        year: yearFormat.format(2024),
        body: l10n.wf_story_1_body,
      ),
      _StoryData(
        number: '02',
        title: l10n.wf_story_2_title,
        place: l10n.wf_uae,
        year: yearFormat.format(2023),
        body: l10n.wf_story_2_body,
      ),
      _StoryData(
        number: '03',
        title: l10n.wf_story_3_title,
        place: l10n.wf_jordan,
        year: yearFormat.format(2025),
        body: l10n.wf_story_3_body,
      ),
    ];

    return WefaqScaffold(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          WefaqPageHeader(
            title: l10n.wf_stories_title,
            subtitle: l10n.wf_stories_subtitle,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              2,
              WefaqStyle.pagePadding,
              8,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.lightSurfaceVariant,
                borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.shield_outlined,
                    size: 14,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      l10n.wf_stories_disclaimer,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          for (final story in stories) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                WefaqStyle.pagePadding,
                0,
                WefaqStyle.pagePadding,
                12,
              ),
              child: _StoryCard(
                story: story,
                onRead: () => _showStory(context, story),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showStory(BuildContext context, _StoryData story) {
    final l10n = AppStrings.of(context);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.brandCream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (sheetContext) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.hairline,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    story.title,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.brandInk,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.wf_story_place_year(story.place, story.year),
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      color: AppColors.stormGrey,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    story.body,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      height: 1.9,
                      color: AppColors.stormGrey,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.wf_stories_disclaimer,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 9,
                      height: 1.6,
                      color: AppColors.gullGrey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    title: l10n.wf_close,
                    type: AppButtonType.outlined,
                    backgroundColor: AppColors.white,
                    borderColor: AppColors.lightBorder,
                    onPressed: () => Navigator.of(sheetContext).pop(),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}

class _StoryData {
  const _StoryData({
    required this.number,
    required this.title,
    required this.place,
    required this.year,
    required this.body,
  });

  final String number;
  final String title;
  final String place;
  final String year;
  final String body;
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.onRead});

  final _StoryData story;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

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
              color: AppColors.lightSurfaceVariant,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              story.number,
              style: const TextStyle(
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
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandInk,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.wf_story_place_year(story.place, story.year),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                    color: AppColors.stormGrey,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  story.body,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10,
                    height: 1.75,
                    color: AppColors.stormGrey,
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
                        Text(
                          l10n.wf_read_full_story,
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: AppColors.accent,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Icon(
                          Directionality.of(context) == TextDirection.rtl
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
