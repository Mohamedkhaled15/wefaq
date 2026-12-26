import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';

/// Membership plans, rebuilt from the Figma "MainApp 78:23204" frame.
class PackagesPage extends StatefulWidget {
  const PackagesPage({super.key});

  @override
  State<PackagesPage> createState() => _PackagesPageState();
}

class _PackagesPageState extends State<PackagesPage> {
  bool _yearly = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    final premiumPrice = _yearly ? 711 : 79;
    final vipPrice = _yearly ? 1611 : 179;

    return WefaqScaffold(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          WefaqPageHeader(
            title: l10n.wf_packages_title,
            subtitle: l10n.wf_packages_subtitle,
          ),
          const WefaqAccountTabs(current: WefaqAccountTab.plans),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: _BillingToggle(
              yearly: _yearly,
              onChanged: (value) => setState(() => _yearly = value),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WefaqStyle.pagePadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PlanCard(
                  label: l10n.wf_free_plan,
                  price: numberFormat.format(0),
                  icon: Icons.person_outline_rounded,
                  features: [
                    (label: l10n.wf_feat_likes_5, included: true),
                    (label: l10n.wf_feat_basic_search, included: true),
                    (label: l10n.wf_feat_no_messages, included: false),
                  ],
                  footer: _CurrentPlanPill(label: l10n.wf_current_plan),
                ),
                const SizedBox(height: 14),
                _PlanCard(
                  label: l10n.wf_premium,
                  price: numberFormat.format(premiumPrice),
                  icon: Icons.auto_awesome,
                  highlighted: true,
                  badge: l10n.wf_most_chosen,
                  features: [
                    (label: l10n.wf_feat_likes_50, included: true),
                    (label: l10n.wf_feat_messages, included: true),
                    (label: l10n.wf_feat_advanced_search, included: true),
                    (label: l10n.wf_feat_views_likes, included: true),
                    (label: l10n.wf_feat_compat_score, included: true),
                    (label: l10n.wf_feat_incognito, included: true),
                  ],
                  action: AppButton(
                    title: l10n.wf_choose_premium,
                    height: 46,
                    onPressed:
                        () => AppToast.showInfo(
                          context,
                          message: l10n.wf_coming_soon,
                        ),
                  ),
                ),
                const SizedBox(height: 14),
                _PlanCard(
                  label: l10n.wf_vip,
                  price: numberFormat.format(vipPrice),
                  icon: Icons.workspace_premium_outlined,
                  gold: true,
                  features: [
                    (label: l10n.wf_feat_unlimited_likes, included: true),
                    (label: l10n.wf_feat_priority_search, included: true),
                    (label: l10n.wf_feat_vip_badge, included: true),
                    (label: l10n.wf_feat_priority_support, included: true),
                    (label: l10n.wf_feat_consult_discount, included: true),
                    (label: l10n.wf_feat_analytics, included: true),
                    (label: l10n.wf_feat_match_expert, included: true),
                  ],
                  action: AppButton(
                    title: l10n.wf_choose_vip,
                    height: 46,
                    type: AppButtonType.outlined,
                    backgroundColor: context.cardColor,
                    borderColor: context.hairlineColor,
                    onPressed:
                        () => AppToast.showInfo(
                          context,
                          message: l10n.wf_coming_soon,
                        ),
                  ),
                ),
                const SizedBox(height: 18),
                AppButton(
                  title: l10n.wf_invoice_history,
                  type: AppButtonType.outlined,
                  backgroundColor: context.cardColor,
                  borderColor: context.hairlineColor,
                  height: 48,
                  onPressed: () => context.push(AppRoutes.invoices),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.wf_secure_payment,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    height: 1.6,
                    color: context.mutedColor,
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

class _BillingToggle extends StatelessWidget {
  const _BillingToggle({required this.yearly, required this.onChanged});

  final bool yearly;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.tileColor,
        borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: _BillingOption(
              label: l10n.wf_monthly,
              selected: !yearly,
              onTap: () => onChanged(false),
            ),
          ),
          Expanded(
            child: _BillingOption(
              label: l10n.wf_yearly,
              badge: l10n.wf_save_25,
              selected: yearly,
              onTap: () => onChanged(true),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillingOption extends StatelessWidget {
  const _BillingOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? context.cardColor : Colors.transparent,
            borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
            boxShadow: selected ? WefaqStyle.cardShadowOf(context) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color:
                      selected
                          ? context.colorScheme.primary
                          : context.mutedColor,
                ),
              ),
              if (badge != null) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
                  ),
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 7,
                      fontWeight: FontWeight.w700,
                      color: AppColors.success,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.label,
    required this.price,
    required this.icon,
    required this.features,
    this.footer,
    this.action,
    this.highlighted = false,
    this.gold = false,
    this.badge,
  });

  final String label;
  final String price;
  final IconData icon;
  final List<({String label, bool included})> features;
  final Widget? footer;
  final Widget? action;
  final bool highlighted;
  final bool gold;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    final card = Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(WefaqStyle.cardRadius),
        border: Border.all(
          color:
              highlighted ? context.colorScheme.primary : context.hairlineColor,
          width: highlighted ? 1.6 : 1,
        ),
        boxShadow: WefaqStyle.cardShadowOf(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        height: 1.6,
                        fontWeight: FontWeight.w600,
                        color:
                            highlighted
                                ? context.colorScheme.primary
                                : context.mutedColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Flexible(
                          child: Text(
                            price,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 26,
                              height: 1.15,
                              fontWeight: FontWeight.w700,
                              color: context.inkColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            l10n.wf_price_unit,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                              color: context.mutedColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color:
                      gold
                          ? AppColors.premium.withValues(alpha: 0.16)
                          : context.tileColor,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color:
                      gold
                          ? (context.isDarkMode
                              ? AppColors.premium
                              : AppColors.goldInk)
                          : context.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: context.hairlineColor),
          const SizedBox(height: 12),
          _FeatureGrid(features: features),
          if (footer != null) ...[const SizedBox(height: 14), footer!],
          if (action != null) ...[const SizedBox(height: 14), action!],
        ],
      ),
    );

    if (badge == null) return card;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(padding: const EdgeInsets.only(top: 9), child: card),
        PositionedDirectional(
          top: 0,
          start: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
                bottom: Radius.circular(8),
              ),
            ),
            child: Text(
              badge!,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.features});

  final List<({String label, bool included})> features;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < features.length; index += 2)
          Padding(
            padding: EdgeInsets.only(
              bottom: index + 2 < features.length ? 9 : 0,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _Feature(feature: features[index])),
                const SizedBox(width: 10),
                Expanded(
                  child:
                      index + 1 < features.length
                          ? _Feature(feature: features[index + 1])
                          : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({required this.feature});

  final ({String label, bool included}) feature;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          feature.included ? Icons.check_rounded : Icons.close_rounded,
          size: 12,
          color: feature.included ? AppColors.success : AppColors.error,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            feature.label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              height: 1.6,
              fontWeight: FontWeight.w500,
              color: feature.included ? context.inkColor : context.mutedColor,
              decoration: feature.included ? null : TextDecoration.lineThrough,
            ),
          ),
        ),
      ],
    );
  }
}

class _CurrentPlanPill extends StatelessWidget {
  const _CurrentPlanPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_rounded, size: 14, color: AppColors.success),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}
