import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../domain/entities/account_entities.dart';
import '../controllers/account_cubit.dart';

/// Account tab backed by `GET member/dashboard`.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final authState = context.watch<AuthCubit>().state;
    final user = authState is AuthAuthenticatedState ? authState.user : null;

    return WefaqScaffold(
      child: BlocBuilder<AccountCubit, AccountState>(
        builder: (context, state) {
          if (state is AccountInitialState || state is AccountLoadingState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_account_title,
                  subtitle: l10n.wf_account_subtitle,
                ),
                const WefaqAccountTabs(current: WefaqAccountTab.profile),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (state is AccountErrorState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_account_title,
                  subtitle: l10n.wf_account_subtitle,
                ),
                const WefaqAccountTabs(current: WefaqAccountTab.profile),
                Expanded(
                  child: FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<AccountCubit>().load(),
                  ),
                ),
              ],
            );
          }

          final dashboard = (state as AccountLoadedState).dashboard;
          final name =
              dashboard.memberName.trim().isNotEmpty
                  ? dashboard.memberName.trim()
                  : ((user?.displayName.trim().isNotEmpty ?? false)
                      ? user!.displayName.trim()
                      : l10n.wf_guest_member);
          final email =
              dashboard.memberEmail.trim().isNotEmpty
                  ? dashboard.memberEmail.trim()
                  : (user?.email ?? '');
          final avatar =
              dashboard.memberPhoto.trim().isNotEmpty
                  ? dashboard.memberPhoto.trim()
                  : (user?.avatar ?? '');
          final membership =
              dashboard.packageName.trim().isNotEmpty
                  ? dashboard.packageName.trim()
                  : ((user?.membership.trim().isNotEmpty ?? false)
                      ? user!.membership
                      : l10n.wf_free_plan);
          final userId = int.tryParse(user?.id ?? '') ?? 0;

          return RefreshIndicator(
            onRefresh: () async {
              final error = await context.read<AccountCubit>().refresh();
              if (!context.mounted || error == null) return;
              AppToast.showError(context, message: error);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 28),
              children: [
                WefaqPageHeader(
                  title: l10n.wf_account_title,
                  subtitle: l10n.wf_account_subtitle,
                ),
                const WefaqAccountTabs(current: WefaqAccountTab.profile),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: WefaqStyle.pagePadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ProfileCard(
                        name: name,
                        email: email,
                        avatar: avatar,
                        membership: membership,
                        approved: user?.approved ?? false,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.wf_tab_profile,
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
                            _LinkRow(
                              icon: Icons.badge_outlined,
                              label: l10n.wf_account_info_photos,
                              onTap: () => context.push(AppRoutes.editProfile),
                            ),
                            if (userId > 0)
                              _LinkRow(
                                icon: Icons.visibility_outlined,
                                label: l10n.wf_preview_profile,
                                showDivider: true,
                                onTap:
                                    () => context.push(
                                      AppRoutes.profileDetail,
                                      extra: userId,
                                    ),
                              ),
                            _LinkRow(
                              icon: Icons.receipt_long_outlined,
                              label: l10n.wf_invoices_payments,
                              showDivider: true,
                              onTap: () => context.push(AppRoutes.invoices),
                            ),
                            _LinkRow(
                              icon: Icons.favorite_border_rounded,
                              label: l10n.grid_my_interest,
                              showDivider: true,
                              onTap: () => context.go(AppRoutes.likes),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _StatsCard(dashboard: dashboard),
                      const SizedBox(height: 14),
                      _MembershipCard(
                        membership: membership,
                        expiry: dashboard.packageExpiry,
                      ),
                      const SizedBox(height: 22),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.name,
    required this.email,
    required this.avatar,
    required this.membership,
    required this.approved,
  });

  final String name;
  final String email;
  final String avatar;
  final String membership;
  final bool approved;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WefaqAvatar(imageUrl: avatar, name: name, size: 60, ring: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 16,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (email.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      height: 1.5,
                      fontWeight: FontWeight.w500,
                      color: context.mutedColor,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: [
                    if (approved)
                      WefaqPill(
                        text: l10n.wf_verified,
                        tone: WefaqPillTone.gold,
                        icon: Icons.verified_outlined,
                        dense: true,
                      ),
                    WefaqPill(
                      text: membership,
                      tone: WefaqPillTone.plum,
                      dense: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => context.push(AppRoutes.editProfile),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.tileColor,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                Icons.edit_outlined,
                size: 17,
                color: context.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.dashboard});

  final AccountDashboard dashboard;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final items = <({String value, String label})>[
      if (dashboard.remainingInterest.isNotEmpty)
        (
          value: dashboard.remainingInterest,
          label: l10n.profile_screen_r_interest,
        ),
      if (dashboard.remainingContactView.isNotEmpty)
        (
          value: dashboard.remainingContactView,
          label: l10n.profile_screen_r_contact_view,
        ),
      if (dashboard.remainingPhotoGallery.isNotEmpty)
        (
          value: dashboard.remainingPhotoGallery,
          label: l10n.profile_screen_r_gallery_image_upload,
        ),
    ];

    if (items.isEmpty) return const SizedBox.shrink();

    return WefaqCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const _StatDivider(),
            _Stat(value: items[i].value, label: items[i].label),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            maxLines: 1,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 15,
              height: 1.3,
              fontWeight: FontWeight.w700,
              color: context.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              height: 1.4,
              color: context.mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 26, color: context.hairlineColor);
  }
}

class _MembershipCard extends StatelessWidget {
  const _MembershipCard({required this.membership, required this.expiry});

  final String membership;
  final String expiry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(WefaqStyle.cardRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(AppRoutes.packages),
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppColors.plumGradient,
            borderRadius: BorderRadius.circular(WefaqStyle.cardRadius),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    size: 18,
                    color: AppColors.premium,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.wf_current_membership,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 8,
                          height: 1.5,
                          color: AppColors.white.withValues(alpha: 0.72),
                        ),
                      ),
                      Text(
                        membership,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 15,
                          height: 1.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                        ),
                      ),
                      if (expiry.trim().isNotEmpty)
                        Text(
                          expiry.trim(),
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 9,
                            height: 1.5,
                            color: AppColors.white.withValues(alpha: 0.72),
                          ),
                        ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.white,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.showDivider = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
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
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: context.tileColor,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, size: 16, color: context.colorScheme.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: context.inkColor,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 17,
                color: context.mutedColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
