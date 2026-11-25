import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../discover/domain/entities/discover_profile.dart';

/// People who liked or viewed the member, from Figma "MainApp 78:19953".
class LikesPage extends StatefulWidget {
  const LikesPage({super.key});

  @override
  State<LikesPage> createState() => _LikesPageState();
}

class _LikesPageState extends State<LikesPage> {
  int _segment = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isArabic = AppLanguage.isArabic;
    final profiles = demoDiscoverProfiles.take(3).toList();

    return WefaqScaffold(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          WefaqPageHeader(
            title: l10n.wf_likes_title,
            subtitle: l10n.wf_likes_subtitle,
            showLogo: false,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: WefaqSegment(
              index: _segment,
              layout: WefaqSegmentLayout.stacked,
              onChanged: (value) => setState(() => _segment = value),
              items: [
                WefaqSegmentItem(
                  label: l10n.wf_liked_me,
                  icon: Icons.favorite_border_rounded,
                ),
                WefaqSegmentItem(
                  label: l10n.wf_viewed_me,
                  icon: Icons.visibility_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: WefaqStyle.pagePadding),
            child: _WefaqPlusCard(),
          ),
          const SizedBox(height: 16),
          for (final profile in profiles)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                WefaqStyle.pagePadding,
                0,
                WefaqStyle.pagePadding,
                10,
              ),
              child: _LikeTile(profile: profile, isArabic: isArabic),
            ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: WefaqCard(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: context.tileColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      size: 18,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.wf_safe_space_title,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: context.inkColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.wf_safe_space_body,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 10,
                            height: 1.6,
                            color: context.mutedColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WefaqPlusCard extends StatelessWidget {
  const _WefaqPlusCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6B3468), AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(WefaqStyle.cardRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      l10n.wf_wefaq_plus,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.premium,
                        borderRadius: BorderRadius.circular(
                          WefaqStyle.pillRadius,
                        ),
                      ),
                      child: const Icon(
                        Icons.star_rounded,
                        size: 9,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.wf_wefaq_plus_desc,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10,
                    height: 1.6,
                    color: AppColors.white.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.wf_likes_quota('3', '5'),
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: AppColors.premium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: AppColors.white,
          ),
        ],
      ),
    );
  }
}

class _LikeTile extends StatelessWidget {
  const _LikeTile({required this.profile, required this.isArabic});

  final DiscoverProfile profile;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqCard(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: const SizedBox(
              width: 76,
              height: 84,
              child: ProtectedPhoto(showSheen: false),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wf_name_age(
                    profile.name.resolve(isArabic),
                    '${profile.age}',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${profile.city.resolve(isArabic)} · '
                  '${l10n.wf_match_percent('${profile.matchPercent}')}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    color: context.mutedColor,
                  ),
                ),
                const SizedBox(height: 6),
                WefaqPill(
                  text: l10n.wf_interested_in_you,
                  tone: WefaqPillTone.soft,
                  dense: true,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap:
                () => AppToast.showSuccess(
                  context,
                  message: l10n.wf_express_interest,
                ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
              ),
              child: Text(
                l10n.wf_express_interest,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
