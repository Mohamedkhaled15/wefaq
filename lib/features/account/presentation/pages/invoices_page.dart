import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';

/// Invoice history, rebuilt from the Figma "MainApp 78:22921" frame.
class InvoicesPage extends StatelessWidget {
  const InvoicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final numberFormat = NumberFormat.decimalPattern(locale);
    final dateFormat = DateFormat.yMMMd(locale);

    final invoices = [
      _InvoiceData(
        id: 'INV-2025-0042',
        date: DateTime(2025, 6, 1),
        amount: 79,
        paid: true,
      ),
      _InvoiceData(
        id: 'INV-2025-0031',
        date: DateTime(2025, 5, 1),
        amount: 79,
        paid: true,
      ),
      _InvoiceData(
        id: 'INV-2025-0018',
        date: DateTime(2025, 4, 1),
        amount: 79,
        paid: false,
      ),
    ];

    return WefaqScaffold(
      child: ListView(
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
                _TotalCard(
                  total: l10n.wf_price(numberFormat.format(158)),
                  count: l10n.wf_invoice_count,
                ),
                const SizedBox(height: 12),
                WefaqCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (var i = 0; i < invoices.length; i++)
                        _InvoiceRow(
                          invoice: invoices[i],
                          plan: l10n.wf_premium,
                          amount: l10n.wf_price(
                            numberFormat.format(invoices[i].amount),
                          ),
                          date: dateFormat.format(invoices[i].date),
                          showDivider: i > 0,
                        ),
                    ],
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
                    borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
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
  }
}

class _InvoiceData {
  const _InvoiceData({
    required this.id,
    required this.date,
    required this.amount,
    required this.paid,
  });

  final String id;
  final DateTime date;
  final int amount;
  final bool paid;
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.total, required this.count});

  final String total;
  final String count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Container(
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
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              size: 18,
              color: AppColors.premium,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wf_total_paid,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    height: 1.6,
                    color: AppColors.white.withValues(alpha: 0.75),
                  ),
                ),
                Text(
                  total,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 16,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
          Text(
            count,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              height: 1.5,
              color: AppColors.white.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({
    required this.invoice,
    required this.plan,
    required this.amount,
    required this.date,
    required this.showDivider,
  });

  final _InvoiceData invoice;
  final String plan;
  final String amount;
  final String date;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final statusColor = invoice.paid ? AppColors.success : AppColors.error;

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
              invoice.paid ? Icons.check_rounded : Icons.close_rounded,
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
                  plan,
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
                Text(
                  '${invoice.id} · $date',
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
                amount,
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
                invoice.paid ? l10n.wf_paid : l10n.wf_failed,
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
          const SizedBox(width: 10),
          GestureDetector(
            onTap:
                () => AppToast.showSuccess(
                  context,
                  message: l10n.wf_invoice_downloaded,
                ),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: context.tileColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.download_rounded,
                size: 16,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
