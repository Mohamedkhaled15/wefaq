import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../domain/entities/app_notification.dart';
import '../controllers/notifications_cubit.dart';
import '../controllers/notifications_state.dart';
import '../widgets/notification_card.dart';

/// Notification centre, rebuilt from the Figma "MainApp 78:23708" frame.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final ScrollController _scrollController = ScrollController();
  final List<bool> _preferences = [true, true, true, true, true];

  int _segment = 0;
  bool _requiresVerification = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    final authState = context.read<AuthCubit>().state;
    if (authState is AuthAuthenticatedState && !authState.user.approved) {
      _requiresVerification = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        AppToast.showError(
          context,
          message: AppStrings.of(context).notifications_verify_required,
        );
        if (context.canPop()) context.pop();
      });
      return;
    }

    context.read<NotificationsCubit>().loadFirstPage();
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
      context.read<NotificationsCubit>().loadNextPage();
    }
  }

  Future<void> _markAllAsRead() async {
    final error = await context.read<NotificationsCubit>().markAllAsRead();
    if (!mounted) return;

    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      AppToast.showSuccess(
        context,
        message: AppStrings.of(context).notifications_mark_all_read_success,
      );
    }
  }

  void _openNotification(AppNotification notification) {
    switch (notification.type) {
      case 'express_interest':
        context.push(AppRoutes.interestRequests);
        break;
      case 'accept_interest':
        context.push(AppRoutes.interests);
        break;
      case 'profile_picture_view':
        context.push(AppRoutes.profilePictureRequests);
        break;
      case 'gallery_image_view':
        context.push(AppRoutes.galleryPictureRequests);
        break;
      case 'reject_profile_image_view_request':
        context.go(AppRoutes.discover);
        break;
      case 'accept_profile_picture_view_request':
      case 'accept_gallery_image_view_request':
      case 'reject_gallery_image_view_request':
        if (notification.actorId > 0) {
          context.push(AppRoutes.publicProfilePath(notification.actorId));
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: Column(
        children: [
          WefaqPageHeader(
            title: l10n.wf_notifications_title,
            subtitle: l10n.wf_notifications_subtitle,
          ),
          const WefaqAccountTabs(current: WefaqAccountTab.alerts),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                final unread =
                    state is NotificationsLoadedState ? state.unreadCount : 0;

                return WefaqSegment(
                  index: _segment,
                  onChanged: (value) => setState(() => _segment = value),
                  items: [
                    WefaqSegmentItem(label: l10n.wf_all),
                    WefaqSegmentItem(label: l10n.wf_unread, badgeCount: unread),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              2,
              WefaqStyle.pagePadding,
              0,
            ),
            child: BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                final loaded = state is NotificationsLoadedState ? state : null;
                final canMark =
                    loaded != null &&
                    loaded.hasUnread &&
                    !loaded.isMarkingAllRead;

                return Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: canMark ? _markAllAsRead : null,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      disabledForegroundColor: context.mutedColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: const Icon(Icons.done_all_rounded, size: 15),
                    label: Text(
                      l10n.wf_mark_all_read,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child:
                _requiresVerification
                    ? EmptyStateWidget(
                      title: l10n.notifications_verify_required,
                      icon: Icons.verified_user_outlined,
                    )
                    : BlocBuilder<NotificationsCubit, NotificationsState>(
                      builder: (context, state) {
                        if (state is NotificationsInitialState) {
                          return const SizedBox.shrink();
                        }

                        if (state is NotificationsLoadingState) {
                          return _buildSkeleton(state.demoItems);
                        }

                        if (state is NotificationsErrorState) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    state.message,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 12,
                                      height: 1.7,
                                      color: context.mutedColor,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  TextButton(
                                    onPressed:
                                        () =>
                                            context
                                                .read<NotificationsCubit>()
                                                .loadFirstPage(),
                                    child: Text(l10n.core_retry),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        if (state is NotificationsLoadedState) {
                          return _buildList(state);
                        }

                        return const SizedBox.shrink();
                      },
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton(List<AppNotification> demoItems) {
    return Skeletonizer(
      enabled: true,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          12,
          WefaqStyle.pagePadding,
          24,
        ),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          WefaqCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < demoItems.length; i++)
                  NotificationCard(
                    notification: demoItems[i],
                    showDivider: i > 0,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(NotificationsLoadedState state) {
    final l10n = AppStrings.of(context);
    final cubit = context.read<NotificationsCubit>();
    final items =
        _segment == 1
            ? state.items.where((item) => !item.isRead).toList()
            : state.items;

    return RefreshIndicator(
      onRefresh: cubit.refresh,
      child: ListView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          10,
          WefaqStyle.pagePadding,
          24,
        ),
        children: [
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: EmptyStateWidget(
                title: l10n.notifications_empty_title,
                message: l10n.notifications_empty_message,
                icon: Icons.notifications_none_rounded,
              ),
            )
          else
            WefaqCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < items.length; i++)
                    NotificationCard(
                      notification: items[i],
                      showDivider: i > 0,
                      onTap: () => _openNotification(items[i]),
                    ),
                ],
              ),
            ),
          if (state.isLoadingMore)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
              ),
            )
          else if (state.paginationErrorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      state.paginationErrorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        color: AppColors.error,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: cubit.loadNextPage,
                    child: Text(l10n.core_retry),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 20),
          Text(
            l10n.wf_notif_prefs,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
          const SizedBox(height: 10),
          WefaqCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _PreferenceRow(
                  label: l10n.wf_notif_matches,
                  value: _preferences[0],
                  onChanged: (value) => _setPreference(0, value),
                ),
                _PreferenceRow(
                  label: l10n.wf_notif_messages,
                  value: _preferences[1],
                  showDivider: true,
                  onChanged: (value) => _setPreference(1, value),
                ),
                _PreferenceRow(
                  label: l10n.wf_notif_views,
                  value: _preferences[2],
                  showDivider: true,
                  onChanged: (value) => _setPreference(2, value),
                ),
                _PreferenceRow(
                  label: l10n.wf_notif_safety,
                  value: _preferences[3],
                  showDivider: true,
                  onChanged: (value) => _setPreference(3, value),
                ),
                _PreferenceRow(
                  label: l10n.wf_notif_weekly,
                  value: _preferences[4],
                  showDivider: true,
                  onChanged: (value) => _setPreference(4, value),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _setPreference(int index, bool value) {
    setState(() => _preferences[index] = value);
  }
}

class _PreferenceRow extends StatelessWidget {
  const _PreferenceRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.showDivider = false,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border:
            showDivider
                ? Border(top: BorderSide(color: context.hairlineColor))
                : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                height: 1.6,
                fontWeight: FontWeight.w500,
                color: context.inkColor,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            activeThumbColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
