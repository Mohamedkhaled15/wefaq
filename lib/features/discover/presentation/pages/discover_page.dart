import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../domain/entities/member_card.dart';
import '../controllers/discover_cubit.dart';
import '../controllers/discover_state.dart';
import '../widgets/profile_match_card.dart';

/// Discover feed backed by `GET member/home-with-login`, `GET home/new-members`
/// and `GET member/my-shortlists`.
class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<DiscoverCubit>().loadFavoritesNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final authState = context.watch<AuthCubit>().state;
    final memberName =
        authState is AuthAuthenticatedState
            ? _firstName(authState.user.displayName)
            : '';

    return WefaqScaffold(
      child: BlocBuilder<DiscoverCubit, DiscoverState>(
        builder: (context, state) {
          if (state is DiscoverInitialState || state is DiscoverLoadingState) {
            return Column(
              children: [
                _buildHeader(context, memberName),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (state is DiscoverErrorState) {
            return Column(
              children: [
                _buildHeader(context, memberName),
                Expanded(
                  child: FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<DiscoverCubit>().load(),
                  ),
                ),
              ],
            );
          }

          final loaded = state as DiscoverLoadedState;
          final cubit = context.read<DiscoverCubit>();

          return RefreshIndicator(
            onRefresh: () async {
              final error =
                  loaded.segment == DiscoverLoadedState.favoritesSegment
                      ? await cubit.refreshFavorites()
                      : await cubit.refresh();
              if (!context.mounted || error == null) return;
              AppToast.showError(context, message: error);
            },
            child: ListView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _buildHeader(context, memberName),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    WefaqStyle.pagePadding,
                    2,
                    WefaqStyle.pagePadding,
                    14,
                  ),
                  child: WefaqSegment(
                    index: loaded.segment,
                    onChanged: cubit.selectSegment,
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
                if (loaded.segment == DiscoverLoadedState.latestSegment) ...[
                  _buildLatestSection(context, loaded),
                  if (loaded.feed.newcomers.isNotEmpty) ...[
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
                        itemCount: loaded.feed.newcomers.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder:
                            (context, index) => _NewMemberTile(
                              profile: loaded.feed.newcomers[index],
                              onTap:
                                  () => _openProfile(
                                    context,
                                    loaded.feed.newcomers[index].userId,
                                  ),
                            ),
                      ),
                    ),
                  ],
                ] else if (loaded.segment ==
                    DiscoverLoadedState.savedSearchesSegment)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: WefaqStyle.pagePadding,
                      vertical: 24,
                    ),
                    child: EmptyStateWidget(
                      title: l10n.wf_saved_searches_empty,
                      message: '',
                      icon: Icons.bookmark_border_rounded,
                    ),
                  )
                else
                  _buildFavoritesSection(context, loaded),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String memberName) {
    final l10n = AppStrings.of(context);
    return WefaqMainHeader(
      greeting:
          memberName.isEmpty
              ? l10n.wf_greeting_plain
              : l10n.wf_greeting(memberName),
      subtitle: l10n.wf_discover_subtitle,
      showFilter: false,
      onNotifications: () => context.push(AppRoutes.notifications),
    );
  }

  Widget _buildLatestSection(BuildContext context, DiscoverLoadedState state) {
    final l10n = AppStrings.of(context);
    final cubit = context.read<DiscoverCubit>();
    final profile = state.currentProfile;

    if (profile == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: WefaqStyle.pagePadding,
          vertical: 24,
        ),
        child: EmptyStateWidget(
          title: l10n.common_no_data,
          message: '',
          icon: Icons.explore_outlined,
          action: AppButton(title: l10n.core_retry, onPressed: cubit.load),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: WefaqStyle.pagePadding),
      child: ProfileMatchCard(
        key: ValueKey(profile.userId),
        profile: profile,
        isBusy: state.isActing,
        onInterested: () async {
          final error = await cubit.expressInterest();
          if (!context.mounted) return;
          if (error != null) {
            AppToast.showError(context, message: error);
          } else {
            AppToast.showSuccess(context, message: l10n.wf_interest_sent);
          }
        },
        onNotInterested: cubit.skip,
        onToggleShortlist: () async {
          final wasShortlisted = profile.isShortlisted;
          final error = await cubit.toggleShortlist();
          if (!context.mounted) return;
          if (error != null) {
            AppToast.showError(context, message: error);
          } else {
            AppToast.showSuccess(
              context,
              message:
                  wasShortlisted ? l10n.wf_removed_from_saved : l10n.wf_saved,
            );
          }
        },
        onOpen: () => _openProfile(context, profile.userId),
      ),
    );
  }

  Widget _buildFavoritesSection(
    BuildContext context,
    DiscoverLoadedState state,
  ) {
    final l10n = AppStrings.of(context);
    final cubit = context.read<DiscoverCubit>();

    if (state.favoritesLoading && state.favorites.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 48),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.favoritesErrorMessage != null && state.favorites.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: WefaqStyle.pagePadding,
          vertical: 24,
        ),
        child: FullScreenErrorWidget(
          message: state.favoritesErrorMessage!,
          onRetry: cubit.loadFavoritesFirstPage,
        ),
      );
    }

    if (state.favorites.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: WefaqStyle.pagePadding,
          vertical: 24,
        ),
        child: EmptyStateWidget(
          title: l10n.wf_favorites_empty,
          message: '',
          icon: Icons.favorite_border_rounded,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: WefaqStyle.pagePadding),
      child: Column(
        children: [
          for (var i = 0; i < state.favorites.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _FavoriteMemberRow(
                profile: state.favorites[i],
                onTap: () => _openProfile(context, state.favorites[i].userId),
              ),
            ),
          if (state.favoritesLoadingMore)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
              ),
            )
          else if (state.favoritesErrorMessage != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    state.favoritesErrorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      color: AppColors.error,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: cubit.loadFavoritesNextPage,
                  child: Text(l10n.core_retry),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _openProfile(BuildContext context, int userId) {
    if (userId <= 0) return;
    context.push(AppRoutes.profileDetail, extra: userId);
  }

  static String _firstName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return '';
    return trimmed.split(RegExp(r'\s+')).first;
  }
}

class _FavoriteMemberRow extends StatelessWidget {
  const _FavoriteMemberRow({required this.profile, this.onTap});

  final MemberCard profile;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final showPhoto = profile.hasPhoto && !profile.profileViewRequestStatus;
    final displayName =
        profile.name.trim().isNotEmpty ? profile.name.trim() : profile.code;
    final title =
        profile.age > 0 && displayName.isNotEmpty
            ? l10n.wf_name_age(displayName, '${profile.age}')
            : displayName;
    final subtitle = [
      if (profile.country.trim().isNotEmpty) profile.country.trim(),
      if (profile.maritalStatus.trim().isNotEmpty) profile.maritalStatus.trim(),
      if (profile.matchPercent > 0)
        l10n.wf_match_percent('${profile.matchPercent}'),
    ].join(' · ');

    return WefaqCard(
      padding: const EdgeInsets.all(10),
      onTap: onTap,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 68,
              height: 68,
              child:
                  showPhoto
                      ? AppImage(path: profile.photo, fit: BoxFit.cover)
                      : const ProtectedPhoto(showSheen: false),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      color: context.mutedColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: context.mutedColor),
        ],
      ),
    );
  }
}

class _NewMemberTile extends StatelessWidget {
  const _NewMemberTile({required this.profile, this.onTap});

  final MemberCard profile;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final showPhoto = profile.hasPhoto && !profile.profileViewRequestStatus;
    final subtitle = [
      if (profile.country.trim().isNotEmpty) profile.country.trim(),
      if (profile.matchPercent > 0) '${profile.matchPercent}%',
    ].join(' · ');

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
                    if (showPhoto)
                      AppImage(path: profile.photo, fit: BoxFit.cover)
                    else
                      const ProtectedPhoto(showSheen: false),
                    if (!showPhoto)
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
              profile.name.trim().isNotEmpty
                  ? profile.name.trim()
                  : profile.code,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: context.inkColor,
              ),
            ),
            if (subtitle.isNotEmpty)
              Text(
                subtitle,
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
