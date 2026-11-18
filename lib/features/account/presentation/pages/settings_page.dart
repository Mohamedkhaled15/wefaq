import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';

/// Settings, rebuilt from the Figma "MainApp 78:24112" frame.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final locale = context.watch<LocaleCubit>().state;
    final themeMode = context.watch<ThemeCubit>().state;
    final authState = context.watch<AuthCubit>().state;
    final email =
        authState is AuthAuthenticatedState ? authState.user.email : '';

    final isArabic = locale.languageCode == 'ar';
    final isDark = themeMode == ThemeMode.dark;

    return WefaqScaffold(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          WefaqPageHeader(
            title: l10n.wf_settings_title,
            subtitle: l10n.wf_settings_subtitle,
          ),
          const WefaqAccountTabs(current: WefaqAccountTab.settings),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Section(
                  title: l10n.wf_preferences,
                  rows: [
                    _SettingsRow(
                      icon: Icons.language_rounded,
                      label: l10n.wf_language,
                      value: isArabic ? l10n.wf_arabic : l10n.wf_english,
                      onTap: () => context.read<LocaleCubit>().toggle(),
                    ),
                    _SettingsRow(
                      icon: Icons.dark_mode_outlined,
                      label: l10n.wf_dark_mode,
                      showDivider: true,
                      trailing: Switch.adaptive(
                        value: isDark,
                        activeThumbColor: AppColors.primary,
                        onChanged: (_) => context.read<ThemeCubit>().toggle(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _Section(
                  title: l10n.wf_account_security,
                  rows: [
                    _SettingsRow(
                      icon: Icons.person_outline_rounded,
                      label: l10n.wf_account_data,
                      value: email,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.shield_outlined,
                      label: l10n.wf_devices_sessions,
                      value: l10n.wf_devices_two,
                      showDivider: true,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.lock_outline_rounded,
                      label: l10n.wf_change_password,
                      showDivider: true,
                      onTap: () => context.push(AppRoutes.changePassword),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _Section(
                  title: l10n.wf_about_wefaq,
                  rows: [
                    _SettingsRow(
                      icon: Icons.auto_awesome,
                      label: l10n.wf_explore_features,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.support_agent_rounded,
                      label: l10n.wf_help_support,
                      showDivider: true,
                      onTap: () => context.push(AppRoutes.support),
                    ),
                    _SettingsRow(
                      icon: Icons.send_outlined,
                      label: l10n.wf_invite_friends,
                      showDivider: true,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.star_outline_rounded,
                      label: l10n.wf_rate_app,
                      showDivider: true,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.privacy_tip_outlined,
                      label: l10n.wf_privacy_policy,
                      showDivider: true,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.description_outlined,
                      label: l10n.wf_terms,
                      showDivider: true,
                      onTap:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    _SettingsRow(
                      icon: Icons.logout_rounded,
                      label: l10n.wf_logout,
                      showDivider: true,
                      danger: true,
                      onTap: () => _signOut(context),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _SecurityNote(text: l10n.wf_account_review_note),
                const SizedBox(height: 14),
                Center(
                  child: TextButton(
                    onPressed:
                        () => AppToast.showWarning(
                          context,
                          message: l10n.wf_coming_soon,
                        ),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.error,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    child: Text(
                      l10n.wf_delete_account,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.error,
                      ),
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

  Future<void> _signOut(BuildContext context) async {
    await context.read<AuthCubit>().signOut();
    if (!context.mounted) return;
    context.go(AppRoutes.login);
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.rows});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 4,
            end: 4,
            bottom: 8,
          ),
          child: Text(
            title,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
        ),
        WefaqCard(padding: EdgeInsets.zero, child: Column(children: rows)),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
    this.trailing,
    this.showDivider = false,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showDivider;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final foreground = danger ? AppColors.error : context.inkColor;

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
                  color:
                      danger
                          ? AppColors.error.withValues(alpha: 0.1)
                          : context.tileColor,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  icon,
                  size: 16,
                  color: danger ? AppColors.error : AppColors.primary,
                ),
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
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: foreground,
                  ),
                ),
              ),
              if (value != null) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    value!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 9,
                      color: context.mutedColor,
                    ),
                  ),
                ),
              ],
              if (trailing != null) ...[
                const SizedBox(width: 6),
                trailing!,
              ] else if (onTap != null) ...[
                const SizedBox(width: 4),
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  size: 17,
                  color: context.mutedColor,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SecurityNote extends StatelessWidget {
  const _SecurityNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.verified_user_outlined,
            size: 14,
            color: AppColors.success,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 9,
                height: 1.6,
                fontWeight: FontWeight.w500,
                color: AppColors.success,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
