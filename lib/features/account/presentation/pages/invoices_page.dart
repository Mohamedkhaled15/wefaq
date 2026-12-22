import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/account_entities.dart';
import '../controllers/invoices_cubit.dart';

/// Invoice history loaded from `GET member/package-purchase-history`.
class InvoicesPage extends StatefulWidget {
  const InvoicesPage({super.key});

  @override
  State<InvoicesPage> createState() => _InvoicesPageState();
}

class _InvoicesPageState extends State<InvoicesPage> {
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
      context.read<InvoicesCubit>().loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: BlocBuilder<InvoicesCubit, InvoicesState>(
        builder: (context, state) {
          if (state is InvoicesInitialState || state is InvoicesLoadingState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_invoices_title,
                  subtitle: l10n.wf_invoices_subtitle,
                ),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (state is InvoicesErrorState) {
            return Column(
              children: [
                WefaqPageHeader(
                  title: l10n.wf_invoices_title,
                  subtitle: l10n.wf_invoices_subtitle,
                ),
                Expanded(
                  child: FullScreenErrorWidget(
                    message: state.message,
                    onRetry:
                        () => context.read<InvoicesCubit>().loadFirstPage(),
                  ),
                ),
              ],
            );
          }

          final loaded = state as InvoicesLoadedState;
          final cubit = context.read<InvoicesCubit>();

          return RefreshIndicator(
            onRefresh: () async {
              final error = await cubit.refresh();
              if (!context.mounted || error == null) return;
              AppToast.showError(context, message: error);
            },
            child: ListView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 28),
              children: [
                WefaqPageHeader(
                  title: l10n.wf_invoices_title,
                  subtitle: l10n.wf_invoices_subtitle,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: WefaqStyle.pagePadding,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: GestureDetector(
                      onTap: () => context.go(AppRoutes.packages),
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Directionality.of(context) == TextDirection.rtl
                                  ? Icons.arrow_forward_rounded
                                  : Icons.arrow_back_rounded,
                              size: 15,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.wf_back_to_packages,
                              style: const TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: WefaqStyle.pagePadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (loaded.items.isEmpty)
                        EmptyStateWidget(
                          title: l10n.common_no_data,
                          message: '',
                          icon: Icons.receipt_long_outlined,
                        )
                      else
                        WefaqCard(
                          padding: EdgeInsets.zero,
                          child: Column(
                            children: [
                              for (var i = 0; i < loaded.items.length; i++)
                                _InvoiceRow(
                                  invoice: loaded.items[i],
                                  showDivider: i > 0,
                                ),
                            ],
                          ),
                        ),
                      if (loaded.isLoadingMore)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2.4),
                          ),
                        )
                      else if (loaded.paginationError != null)
                        Center(
                          child: TextButton(
                            onPressed: cubit.loadNextPage,
                            child: Text(l10n.core_retry),
                          ),
                        ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: context.tileColor,
                          borderRadius: BorderRadius.circular(
                            WefaqStyle.tileRadius,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.shield_outlined,
                              size: 14,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                l10n.wf_invoice_help,
                                style: const TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 9,
                                  height: 1.6,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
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
        },
      ),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({required this.invoice, required this.showDivider});

  final PackageInvoice invoice;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final statusColor = invoice.isPaid ? AppColors.success : AppColors.error;
    final meta = [
      if (invoice.paymentCode.trim().isNotEmpty) invoice.paymentCode.trim(),
      if (invoice.date.trim().isNotEmpty) invoice.date.trim(),
    ].join(' · ');

    return Container(
      decoration: BoxDecoration(
        border:
            showDivider
                ? Border(top: BorderSide(color: context.hairlineColor))
                : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              invoice.isPaid ? Icons.check_rounded : Icons.close_rounded,
              size: 15,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  invoice.packageName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    height: 1.5,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (meta.isNotEmpty)
                  Text(
                    meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 8,
                      height: 1.6,
                      color: context.mutedColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                invoice.amount,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  height: 1.5,
                  fontWeight: FontWeight.w700,
                  color: context.inkColor,
                ),
              ),
              Text(
                invoice.paymentStatus.trim().isNotEmpty
                    ? invoice.paymentStatus.trim()
                    : (invoice.isPaid ? l10n.wf_paid : l10n.wf_failed),
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 8,
                  height: 1.6,
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
