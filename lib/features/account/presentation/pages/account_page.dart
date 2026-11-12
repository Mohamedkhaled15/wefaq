import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../../discover/domain/entities/discover_profile.dart';

/// Account tab, rebuilt from the Figma "MainApp 78:21887" frame.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final authState = context.watch<AuthCubit>().state;
    final user = authState is AuthAuthenticatedState ? authState.user : null;

    final name =
        (user?.displayName.trim().isNotEmpty ?? false)
            ? user!.displayName.trim()
            : l10n.wf_guest_member;
    final membership =
        (user?.membership.trim().isNotEmpty ?? false)
            ? user!.membership
            : l10n.wf_free_plan;
    final email = user?.email ?? '';

    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return WefaqScaffold(
      child: ListView(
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
                  avatar: user?.avatar ?? '',
                  membership: membership,
                  location: l10n.wf_riyadh,
                  profession: l10n.wf_interior_designer,
                ),
                const SizedBox(height: 12),
                _StatsCard(numberFormat: numberFormat),
                const SizedBox(height: 12),
                _CompletionCard(),
                const SizedBox(height: 14),
                _MembershipCard(membership: membership),
                const SizedBox(height: 20),
                WefaqSectionTitle(
                  title: l10n.wf_services_title,
                  subtitle: l10n.wf_services_subtitle,
                ),
                _ServiceCard(
                  icon: Icons.volunteer_activism_outlined,
                  title: l10n.wf_service_vip,
                  description: l10n.wf_service_vip_desc,
                ),
                const SizedBox(height: 10),
                _ServiceCard(
                  icon: Icons.trending_up_rounded,
                  title: l10n.wf_service_boost,
                  description: l10n.wf_service_boost_desc,
                ),
                const SizedBox(height: 10),
                _ServiceCard(
                  icon: Icons.visibility_off_outlined,
                  title: l10n.wf_service_offline,
                  description: l10n.wf_service_offline_desc,
                ),
                const SizedBox(height: 22),
                Text(
                  l10n.wf_tab_profile,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandInk,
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
                        onTap:
                            () => AppToast.showInfo(
                              context,
                              message: l10n.wf_coming_soon,
                            ),
                      ),
                      _LinkRow(
                        icon: Icons.visibility_outlined,
                        label: l10n.wf_preview_profile,
                        showDivider: true,
                        onTap:
                            () => context.push(
                              AppRoutes.profileDetail,
                              extra: demoDiscoverProfiles.first,
                            ),
                      ),
                      _LinkRow(
                        icon: Icons.receipt_long_outlined,
                        label: l10n.wf_invoices_payments,
                        showDivider: true,
                        onTap: () => context.push(AppRoutes.invoices),
                      ),
                    ],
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

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.name,
    required this.email,
    required this.avatar,
    required this.membership,
    required this.location,
    required this.profession,
  });

  final String name;
  final String email;
  final String avatar;
  final String membership;
  final String location;
  final String profession;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WefaqAvatar(
            imageUrl: avatar,
            name: name,
            size: 60,
            ring: true,
            isOnline: true,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 16,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandInk,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '🇸🇦 $location · $profession',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.stormGrey,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: [
                    WefaqPill(
                      text: l10n.wf_verified,
                      tone: WefaqPillTone.gold,
                      icon: Icons.verified_outlined,
                      dense: true,
                    ),
                    WefaqPill(
                      text: membership.toUpperCase(),
                      tone: WefaqPillTone.plum,
                      dense: true,
                    ),
                    WefaqPill(
                      text: l10n.wf_under_review,
                      tone: WefaqPillTone.peach,
                      dense: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap:
                () => AppToast.showInfo(context, message: l10n.wf_coming_soon),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.lightSurfaceVariant,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.edit_outlined,
                size: 17,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.numberFormat});

  final NumberFormat numberFormat;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqCard(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          _Stat(value: numberFormat.format(18), label: l10n.wf_stat_likes),
          const _StatDivider(),
          _Stat(value: numberFormat.format(126), label: l10n.wf_stat_views),
          const _StatDivider(),
          _Stat(
            value: '${numberFormat.format(84)}%',
            label: l10n.wf_stat_completion,
          ),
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
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 15,
              height: 1.3,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              height: 1.4,
              color: AppColors.stormGrey,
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
    return Container(width: 1, height: 26, color: AppColors.hairline);
  }
}

class _CompletionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.wf_complete_profile_title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandInk,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '84%',
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: const LinearProgressIndicator(
              value: 0.84,
              minHeight: 6,
              backgroundColor: AppColors.brandSand,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.wf_complete_profile_body,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              height: 1.6,
              color: AppColors.stormGrey,
            ),
          ),
        ],
      ),
    );
  }
}

class _MembershipCard extends StatelessWidget {
  const _MembershipCard({required this.membership});

  final String membership;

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
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6B3468), AppColors.primary],
            ),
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
                      Text(
                        l10n.wf_free_membership_desc,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 8,
                          height: 1.5,
                          color: AppColors.white.withValues(alpha: 0.72),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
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

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return WefaqCard(
      padding: const EdgeInsets.all(12),
      onTap:
          () => AppToast.showInfo(
            context,
            message: AppStrings.of(context).wf_coming_soon,
          ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.lightSurfaceVariant,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, size: 18, color: AppColors.primary),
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
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    height: 1.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandInk,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 8,
                    height: 1.6,
                    color: AppColors.stormGrey,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Directionality.of(context) == TextDirection.rtl
                ? Icons.chevron_left_rounded
                : Icons.chevron_right_rounded,
            size: 18,
            color: AppColors.gullGrey,
          ),
        ],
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
                    ? const Border(top: BorderSide(color: AppColors.hairline))
                    : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.lightSurfaceVariant,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandInk,
                  ),
                ),
              ),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.chevron_left_rounded
                    : Icons.chevron_right_rounded,
                size: 17,
                color: AppColors.gullGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
