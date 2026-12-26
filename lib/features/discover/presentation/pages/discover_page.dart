import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../domain/entities/discover_profile.dart';
import '../widgets/profile_match_card.dart';

/// Discover feed, rebuilt from the Figma "MainApp 78:10750" frame.
class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  int _segment = 0;
  int _profileIndex = 0;

  void _advance() {
    setState(() {
      _profileIndex = (_profileIndex + 1) % demoDiscoverProfiles.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isArabic = AppLanguage.isArabic;

    final authState = context.watch<AuthCubit>().state;
    final memberName =
        authState is AuthAuthenticatedState
            ? _firstName(authState.user.displayName)
            : '';

    final profile = demoDiscoverProfiles[_profileIndex];
    final newcomers =
        demoDiscoverProfiles.where((item) => item != profile).take(4).toList();

    return WefaqScaffold(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          WefaqMainHeader(
            greeting:
                memberName.isEmpty
                    ? l10n.wf_greeting_plain
                    : l10n.wf_greeting(memberName),
            subtitle: l10n.wf_discover_subtitle,
            notificationCount: 3,
            onNotifications: () => context.push(AppRoutes.notifications),
            onFilter: () => context.push(AppRoutes.search),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              2,
              WefaqStyle.pagePadding,
              14,
            ),
            child: WefaqSegment(
              index: _segment,
              onChanged: (value) => setState(() => _segment = value),
              items: [
                WefaqSegmentItem(
                  label: l10n.wf_latest,
                  icon: Icons.explore_outlined,
                ),
                WefaqSegmentItem(
                  label: l10n.wf_saved_search,
                  icon: Icons.bookmark_border_rounded,
                ),
                WefaqSegmentItem(
                  label: l10n.wf_favorites,
                  icon: Icons.favorite_border_rounded,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: ProfileMatchCard(
              key: ValueKey(profile.name.en),
              profile: profile,
              onInterested: _advance,
              onNotInterested: _advance,
              onOpen:
                  () => context.push(AppRoutes.profileDetail, extra: profile),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: WefaqSectionTitle(
              title: l10n.wf_new_members,
              padding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 196,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: WefaqStyle.pagePadding,
              ),
              itemCount: newcomers.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder:
                  (context, index) => _NewMemberTile(
                    profile: newcomers[index],
                    isArabic: isArabic,
                    onTap:
                        () => context.push(
                          AppRoutes.profileDetail,
                          extra: newcomers[index],
                        ),
                  ),
            ),
          ),
        ],
      ),
    );
  }

  static String _firstName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return '';
    return trimmed.split(RegExp(r'\s+')).first;
  }
}

class _NewMemberTile extends StatelessWidget {
  const _NewMemberTile({
    required this.profile,
    required this.isArabic,
    this.onTap,
  });

  final DiscoverProfile profile;
  final bool isArabic;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 140,
                height: 132,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const ProtectedPhoto(showSheen: false),
                    PositionedDirectional(
                      top: 8,
                      start: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(
                            WefaqStyle.pillRadius,
                          ),
                        ),
                        child: const Icon(
                          Icons.lock_outline_rounded,
                          size: 10,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              profile.name.resolve(isArabic),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: context.inkColor,
              ),
            ),
            Text(
              '${profile.city.resolve(isArabic)} · ${profile.matchPercent}%',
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
        ),
      ),
    );
  }
}
