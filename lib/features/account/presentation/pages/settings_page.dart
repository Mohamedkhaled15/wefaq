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
import '../../domain/entities/account_entities.dart';
import '../controllers/settings_cubit.dart';

/// Settings screen backed by `GET static-page`,
/// `POST member/account/deactivate` and `POST member/account/delete`.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final locale = context.watch<LocaleCubit>().state;
    final themeMode = context.watch<ThemeCubit>().state;
    final authState = context.watch<AuthCubit>().state;
    final settingsState = context.watch<SettingsCubit>().state;
    final email =
        authState is AuthAuthenticatedState ? authState.user.email : '';

    final isArabic = locale.languageCode == 'ar';
    final isDark = themeMode == ThemeMode.dark;

    return WefaqScaffold(
      child: Stack(
        children: [
          ListView(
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
                            onChanged:
                                (_) => context.read<ThemeCubit>().toggle(),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _Section(
                      title: l10n.wf_account_security,
                      rows: [
                        if (email.isNotEmpty)
                          _SettingsRow(
                            icon: Icons.person_outline_rounded,
                            label: l10n.wf_account_data,
                            value: email,
                          ),
                        _SettingsRow(
                          icon: Icons.lock_outline_rounded,
                          label: l10n.wf_change_password,
                          showDivider: email.isNotEmpty,
                          onTap: () => context.push(AppRoutes.changePassword),
                        ),
                        _SettingsRow(
                          icon: Icons.pause_circle_outline_rounded,
                          label: l10n.deactivate_account,
                          showDivider: true,
                          onTap: () => _confirmDeactivate(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _Section(
                      title: l10n.wf_about_wefaq,
                      rows: [
                        _SettingsRow(
                          icon: Icons.support_agent_rounded,
                          label: l10n.wf_help_support,
                          onTap: () => context.push(AppRoutes.support),
                        ),
                        _SettingsRow(
                          icon: Icons.privacy_tip_outlined,
                          label: l10n.wf_privacy_policy,
                          showDivider: true,
                          onTap:
                              () => _openStaticPage(
                                context,
                                title: l10n.wf_privacy_policy,
                                keywords: const ['privacy', 'الخصوصية'],
                              ),
                        ),
                        _SettingsRow(
                          icon: Icons.description_outlined,
                          label: l10n.wf_terms,
                          showDivider: true,
                          onTap:
                              () => _openStaticPage(
                                context,
                                title: l10n.wf_terms,
                                keywords: const ['term', 'الشروط', 'الأحكام'],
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
                            settingsState.isBusy
                                ? null
                                : () => _confirmDelete(context),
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
          if (settingsState.isBusy)
            Positioned.fill(
              child: ColoredBox(
                color: AppColors.black.withValues(alpha: 0.2),
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openStaticPage(
    BuildContext context, {
    required String title,
    required List<String> keywords,
  }) async {
    final l10n = AppStrings.of(context);
    final result = await context.read<SettingsCubit>().loadStaticPages();
    if (!context.mounted) return;

    if (result.error != null) {
      AppToast.showError(context, message: result.error!);
      return;
    }

    if (result.pages.isEmpty) {
      AppToast.showInfo(context, message: l10n.common_no_data);
      return;
    }

    StaticPageContent? matched;
    for (final page in result.pages) {
      final lower = page.title.toLowerCase();
      if (keywords.any((kw) => lower.contains(kw.toLowerCase()))) {
        matched = page;
        break;
      }
    }
    final selected = matched ?? result.pages.first;

    final plainContent =
        selected.content
            .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
            .replaceAll(RegExp(r'</p>', caseSensitive: false), '\n\n')
            .replaceAll(RegExp(r'<[^>]+>'), '')
            .trim();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.canvasColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (sheetContext) => SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.78,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      selected.title.trim().isNotEmpty
                          ? selected.title.trim()
                          : title,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: sheetContext.inkColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      plainContent.isNotEmpty
                          ? plainContent
                          : l10n.common_no_data,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        height: 1.8,
                        color: sheetContext.mutedColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
    );
  }

  Future<void> _confirmDeactivate(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(l10n.deactivate_account),
            content: Text(l10n.deactivate),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.wf_cancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.common_confirm),
              ),
            ],
          ),
    );

    if (confirmed != true || !context.mounted) return;
    final result = await context.read<SettingsCubit>().deactivateAccount();
    if (!context.mounted) return;
    if (result.error != null) {
      AppToast.showError(context, message: result.error!);
      return;
    }
    AppToast.showSuccess(
      context,
      message: result.message ?? l10n.deactivate_account,
    );
    await _signOut(context);
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(l10n.wf_delete_account),
            content: Text(l10n.delete_account),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.wf_cancel),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  foregroundColor: AppColors.white,
                ),
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.common_confirm),
              ),
            ],
          ),
    );

    if (confirmed != true || !context.mounted) return;
    final result = await context.read<SettingsCubit>().deleteAccount();
    if (!context.mounted) return;
    if (result.error != null) {
      AppToast.showError(context, message: result.error!);
      return;
    }
    AppToast.showSuccess(
      context,
      message: result.message ?? l10n.wf_delete_account,
    );
    await _signOut(context);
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
                Expanded(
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
                  Icons.chevron_right_rounded,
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
