import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/account_entities.dart';
import '../controllers/packages_cubit.dart';

/// Membership plans loaded from `GET packages` with checkout powered by
/// `GET payment-types` and `POST member/package-purchase`.
class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return WefaqScaffold(
      child: BlocBuilder<PackagesCubit, PackagesState>(
        builder: (context, state) {
          if (state is PackagesInitialState || state is PackagesLoadingState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_packages_title,
                  subtitle: l10n.wf_packages_subtitle,
                ),
                const WefaqAccountTabs(current: WefaqAccountTab.plans),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (state is PackagesErrorState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_packages_title,
                  subtitle: l10n.wf_packages_subtitle,
                ),
                const WefaqAccountTabs(current: WefaqAccountTab.plans),
                Expanded(
                  child: FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<PackagesCubit>().load(),
                  ),
                ),
              ],
            );
          }

          final loaded = state as PackagesLoadedState;
          final packages = loaded.packages;

          return RefreshIndicator(
            onRefresh: () async {
              final error = await context.read<PackagesCubit>().refresh();
              if (!context.mounted || error == null) return;
              AppToast.showError(context, message: error);
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (packages.isEmpty)
                        EmptyStateWidget(
                          title: l10n.common_no_data,
                          message: '',
                          icon: Icons.workspace_premium_outlined,
                        )
                      else
                        for (var i = 0; i < packages.length; i++) ...[
                          _PackageCard(
                            package: packages[i],
                            numberFormat: numberFormat,
                            highlighted: i == 1,
                            isSubmitting: loaded.isSubmitting,
                            onSelect: () => _openCheckout(context, packages[i]),
                          ),
                          const SizedBox(height: 14),
                        ],
                      const SizedBox(height: 4),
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
        },
      ),
    );
  }

  Future<void> _openCheckout(
    BuildContext context,
    MembershipPackage package,
  ) async {
    final l10n = AppStrings.of(context);
    final cubit = context.read<PackagesCubit>();
    final result = await cubit.loadPaymentOptions();
    if (!context.mounted) return;

    if (result.error != null) {
      AppToast.showError(context, message: result.error!);
      return;
    }

    if (result.options.isEmpty) {
      AppToast.showInfo(context, message: l10n.common_no_data);
      return;
    }

    PaymentOption selected = result.options.first;
    final txController = TextEditingController();
    final detailsController = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.canvasColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (sheetContext) => StatefulBuilder(
            builder:
                (sheetContext, setSheetState) => SafeArea(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      18,
                      20,
                      MediaQuery.viewInsetsOf(sheetContext).bottom + 20,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            package.name,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: sheetContext.inkColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.package_history_payment_method,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 11,
                              color: sheetContext.mutedColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          RadioGroup<String>(
                            groupValue: selected.paymentTypeKey,
                            onChanged: (value) {
                              if (value == null) return;
                              final option = result.options.firstWhere(
                                (o) => o.paymentTypeKey == value,
                                orElse: () => selected,
                              );
                              setSheetState(() => selected = option);
                            },
                            child: Column(
                              children: [
                                for (final option in result.options)
                                  RadioListTile<String>(
                                    contentPadding: EdgeInsets.zero,
                                    value: option.paymentTypeKey,
                                    title: Text(option.displayTitle),
                                  ),
                              ],
                            ),
                          ),
                          if (selected.isManual) ...[
                            if (selected.details.trim().isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                selected.details
                                    .replaceAll(RegExp(r'<[^>]+>'), '')
                                    .trim(),
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 11,
                                  height: 1.5,
                                  color: sheetContext.mutedColor,
                                ),
                              ),
                            ],
                            const SizedBox(height: 10),
                            TextField(
                              controller: txController,
                              decoration: InputDecoration(
                                labelText: l10n.common_confirm,
                                hintText: l10n.wf_transaction_id_hint,
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: detailsController,
                              maxLines: 2,
                              decoration: InputDecoration(
                                labelText: l10n.support_ticket_details,
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          AppButton(
                            title: l10n.common_confirm,
                            onPressed: () async {
                              Navigator.of(sheetContext).pop();
                              final purchaseResult = await cubit.purchase(
                                package: package,
                                option: selected,
                                transactionId: txController.text,
                                paymentDetails: detailsController.text,
                              );
                              if (!context.mounted) return;
                              if (purchaseResult.error != null) {
                                AppToast.showError(
                                  context,
                                  message: purchaseResult.error!,
                                );
                              } else {
                                AppToast.showSuccess(
                                  context,
                                  message:
                                      purchaseResult.message ??
                                      l10n.wf_invoices_title,
                                );
                                await cubit.refresh();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ),
    );

    txController.dispose();
    detailsController.dispose();
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({
    required this.package,
    required this.numberFormat,
    required this.isSubmitting,
    required this.onSelect,
    this.highlighted = false,
  });

  final MembershipPackage package;
  final NumberFormat numberFormat;
  final bool isSubmitting;
  final VoidCallback onSelect;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final priceDisplay =
        package.priceText.trim().isNotEmpty
            ? package.priceText.trim()
            : numberFormat.format(package.price);

    final features = <({String label, bool included})>[
      (
        label:
            '${package.expressInterest} · ${l10n.premium_plans_express_interest}',
        included: package.expressInterest > 0,
      ),
      (
        label: '${package.photoGallery} · ${l10n.profile_screen_gallery}',
        included: package.photoGallery > 0,
      ),
      (
        label: '${package.contact} · ${l10n.pp_contact_details}',
        included: package.contact > 0,
      ),
      (
        label:
            '${package.profileImageView} · ${l10n.profile_screen_r_profile_image_view}',
        included: package.profileImageView > 0,
      ),
      (
        label:
            '${package.galleryImageView} · ${l10n.profile_screen_r_gallery_image_view}',
        included: package.galleryImageView > 0,
      ),
      (
        label: l10n.wf_feat_compat_score,
        included: package.autoProfileMatch > 0,
      ),
    ];

    return Container(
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
                      package.name,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        height: 1.5,
                        fontWeight: FontWeight.w700,
                        color:
                            highlighted
                                ? context.colorScheme.primary
                                : context.inkColor,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      priceDisplay,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 24,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        color: context.inkColor,
                      ),
                    ),
                    if (package.validity > 0)
                      Text(
                        '${package.validity} ${l10n.premium_plans_days}',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 9,
                          color: context.mutedColor,
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: context.tileColor,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  Icons.workspace_premium_outlined,
                  size: 18,
                  color: context.colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(height: 1, color: context.hairlineColor),
          const SizedBox(height: 12),
          for (var i = 0; i < features.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i == features.length - 1 ? 0 : 8,
              ),
              child: Row(
                children: [
                  Icon(
                    features[i].included
                        ? Icons.check_rounded
                        : Icons.close_rounded,
                    size: 13,
                    color:
                        features[i].included
                            ? AppColors.success
                            : AppColors.error,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      features[i].label.replaceAll('\n', ' '),
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        height: 1.4,
                        color:
                            features[i].included
                                ? context.inkColor
                                : context.mutedColor,
                        decoration:
                            features[i].included
                                ? null
                                : TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (package.price > 0) ...[
            const SizedBox(height: 14),
            AppButton(
              title: l10n.common_confirm,
              height: 44,
              isLoading: isSubmitting,
              isDisabled: isSubmitting,
              type:
                  highlighted ? AppButtonType.primary : AppButtonType.outlined,
              backgroundColor: highlighted ? null : context.cardColor,
              borderColor: highlighted ? null : context.hairlineColor,
              onPressed: onSelect,
            ),
          ],
        ],
      ),
    );
  }
}
