import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/interest_member.dart';
import '../controllers/likes_cubit.dart';
import '../controllers/likes_state.dart';

/// People who showed interest (`GET member/interest-requests`) and interests
/// sent by the signed-in member (`GET member/my-interests`).
class LikesPage extends StatefulWidget {
  const LikesPage({super.key});

  @override
  State<LikesPage> createState() => _LikesPageState();
}

class _LikesPageState extends State<LikesPage> {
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
      context.read<LikesCubit>().loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: BlocBuilder<LikesCubit, LikesState>(
        builder: (context, state) {
          if (state is LikesInitialState || state is LikesLoadingState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_likes_title,
                  subtitle: l10n.wf_likes_subtitle,
                  showLogo: false,
                ),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (state is LikesErrorState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_likes_title,
                  subtitle: l10n.wf_likes_subtitle,
                  showLogo: false,
                ),
                Expanded(
                  child: FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<LikesCubit>().load(),
                  ),
                ),
              ],
            );
          }

          final loaded = state as LikesLoadedState;
          final cubit = context.read<LikesCubit>();

          return RefreshIndicator(
            onRefresh: () async {
              final error = await cubit.refresh();
              if (!context.mounted || error == null) return;
              AppToast.showError(context, message: error);
            },
            child: ListView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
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
                    index: loaded.segment,
                    layout: WefaqSegmentLayout.stacked,
                    onChanged: cubit.selectSegment,
                    items: [
                      WefaqSegmentItem(
                        label: l10n.wf_liked_me,
                        icon: Icons.favorite_border_rounded,
                      ),
                      WefaqSegmentItem(
                        label: l10n.grid_my_interest,
                        icon: Icons.send_outlined,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: WefaqStyle.pagePadding,
                  ),
                  child: _WefaqPlusCard(),
                ),
                const SizedBox(height: 16),
                if (loaded.segment == LikesLoadedState.receivedSegment)
                  ..._buildReceived(context, loaded)
                else
                  ..._buildSent(context, loaded),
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
        },
      ),
    );
  }

  List<Widget> _buildReceived(BuildContext context, LikesLoadedState state) {
    final l10n = AppStrings.of(context);
    final cubit = context.read<LikesCubit>();

    if (state.received.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: WefaqStyle.pagePadding,
            vertical: 20,
          ),
          child: EmptyStateWidget(
            title: l10n.common_no_data,
            message: '',
            icon: Icons.favorite_border_rounded,
          ),
        ),
      ];
    }

    return [
      for (final item in state.received)
        Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            0,
            WefaqStyle.pagePadding,
            10,
          ),
          child: _ReceivedInterestTile(
            member: item,
            isBusy: state.actingInterestId == item.interestId,
            onOpen: () => _openProfile(context, item.userId),
            onAccept: () async {
              final error = await cubit.accept(item.interestId);
              if (!context.mounted) return;
              if (error != null) {
                AppToast.showError(context, message: error);
              } else {
                AppToast.showSuccess(context, message: l10n.wf_accept);
              }
            },
            onReject: () async {
              final error = await cubit.reject(item.interestId);
              if (!context.mounted) return;
              if (error != null) {
                AppToast.showError(context, message: error);
              } else {
                AppToast.showSuccess(context, message: l10n.wf_reject);
              }
            },
          ),
        ),
      if (state.receivedLoadingMore)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(child: CircularProgressIndicator(strokeWidth: 2.4)),
        )
      else if (state.receivedErrorMessage != null)
        Center(
          child: TextButton(
            onPressed: cubit.loadNextPage,
            child: Text(l10n.core_retry),
          ),
        ),
    ];
  }

  List<Widget> _buildSent(BuildContext context, LikesLoadedState state) {
    final l10n = AppStrings.of(context);
    final cubit = context.read<LikesCubit>();

    if (state.sentLoading && state.sent.isEmpty) {
      return const [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 40),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    if (state.sentErrorMessage != null && state.sent.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: WefaqStyle.pagePadding,
            vertical: 20,
          ),
          child: FullScreenErrorWidget(
            message: state.sentErrorMessage!,
            onRetry: cubit.loadSentFirstPage,
          ),
        ),
      ];
    }

    if (state.sent.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: WefaqStyle.pagePadding,
            vertical: 20,
          ),
          child: EmptyStateWidget(
            title: l10n.common_no_data,
            message: '',
            icon: Icons.send_outlined,
          ),
        ),
      ];
    }

    return [
      for (final item in state.sent)
        Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            0,
            WefaqStyle.pagePadding,
            10,
          ),
          child: _SentInterestTile(
            member: item,
            onOpen: () => _openProfile(context, item.userId),
          ),
        ),
      if (state.sentLoadingMore)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(child: CircularProgressIndicator(strokeWidth: 2.4)),
        )
      else if (state.sentErrorMessage != null)
        Center(
          child: TextButton(
            onPressed: cubit.loadNextPage,
            child: Text(l10n.core_retry),
          ),
        ),
    ];
  }

  void _openProfile(BuildContext context, int userId) {
    if (userId <= 0) return;
    context.push(AppRoutes.profileDetail, extra: userId);
  }
}

class _WefaqPlusCard extends StatelessWidget {
  const _WefaqPlusCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return GestureDetector(
      onTap: () => context.go(AppRoutes.packages),
      child: Container(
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
                        style: const TextStyle(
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
      ),
    );
  }
}

class _ReceivedInterestTile extends StatelessWidget {
  const _ReceivedInterestTile({
    required this.member,
    required this.isBusy,
    required this.onOpen,
    required this.onAccept,
    required this.onReject,
  });

  final InterestMember member;
  final bool isBusy;
  final VoidCallback onOpen;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final title =
        member.age > 0 && member.name.trim().isNotEmpty
            ? l10n.wf_name_age(member.name.trim(), '${member.age}')
            : member.name.trim();
    final subtitle = [
      if (member.country.trim().isNotEmpty) member.country.trim(),
      if (member.religion.trim().isNotEmpty) member.religion.trim(),
    ].join(' · ');

    return WefaqCard(
      padding: const EdgeInsets.all(10),
      onTap: onOpen,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 72,
              height: 78,
              child:
                  member.hasPhoto
                      ? AppImage(path: member.photo, fit: BoxFit.cover)
                      : const ProtectedPhoto(showSheen: false),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title.isNotEmpty)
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
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 9,
                      color: context.mutedColor,
                    ),
                  ),
                ],
                const SizedBox(height: 6),
                WefaqPill(
                  text:
                      member.status.trim().isNotEmpty
                          ? member.status.trim()
                          : l10n.wf_interested_in_you,
                  tone: WefaqPillTone.soft,
                  dense: true,
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          if (isBusy)
            const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: onAccept,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.pillRadius,
                      ),
                    ),
                    child: Text(
                      l10n.wf_accept,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: onReject,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: context.cardColor,
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.pillRadius,
                      ),
                      border: WefaqStyle.hairlineOf(context),
                    ),
                    child: Text(
                      l10n.wf_reject,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: context.mutedColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _SentInterestTile extends StatelessWidget {
  const _SentInterestTile({required this.member, required this.onOpen});

  final InterestMember member;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final title =
        member.age > 0 && member.name.trim().isNotEmpty
            ? l10n.wf_name_age(member.name.trim(), '${member.age}')
            : member.name.trim();
    final subtitle = [
      if (member.country.trim().isNotEmpty) member.country.trim(),
      if (member.religion.trim().isNotEmpty) member.religion.trim(),
    ].join(' · ');

    return WefaqCard(
      padding: const EdgeInsets.all(10),
      onTap: onOpen,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 68,
              height: 68,
              child:
                  member.hasPhoto
                      ? AppImage(path: member.photo, fit: BoxFit.cover)
                      : const ProtectedPhoto(showSheen: false),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title.isNotEmpty)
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
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 9,
                      color: context.mutedColor,
                    ),
                  ),
                ],
                const SizedBox(height: 6),
                WefaqPill(
                  text:
                      member.status.trim().isNotEmpty
                          ? member.status.trim()
                          : l10n.wf_interest_sent,
                  tone: WefaqPillTone.muted,
                  dense: true,
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: context.mutedColor),
        ],
      ),
    );
  }
}
