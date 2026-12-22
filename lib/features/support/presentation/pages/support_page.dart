import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/support_entities.dart';
import '../controllers/support_cubit.dart';

/// Help and support tickets backed by `GET member/my-tickets`,
/// `GET member/support-ticket/categories`, `POST member/support-ticket/store`
/// and `POST member/ticket-reply`.
class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: Column(
        children: [
          WefaqSubHeader(
            title: l10n.wf_support_title,
            actions: [
              WefaqIconButton(
                icon: Icons.add_rounded,
                tooltip: l10n.support_ticket_create_ticket,
                onPressed: () {
                  final state = context.read<SupportCubit>().state;
                  if (state is! SupportLoadedState) return;
                  _showCreateTicketSheet(context, state.categories);
                },
              ),
            ],
          ),
          Divider(height: 1, color: context.hairlineColor),
          Expanded(
            child: BlocBuilder<SupportCubit, SupportState>(
              builder: (context, state) {
                if (state is SupportInitialState ||
                    state is SupportLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is SupportErrorState) {
                  return FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<SupportCubit>().load(),
                  );
                }

                final loaded = state as SupportLoadedState;
                final cubit = context.read<SupportCubit>();

                return RefreshIndicator(
                  onRefresh: () async {
                    final error = await cubit.refresh();
                    if (!context.mounted || error == null) return;
                    AppToast.showError(context, message: error);
                  },
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      WefaqStyle.pagePadding,
                      14,
                      WefaqStyle.pagePadding,
                      24,
                    ),
                    children: [
                      if (loaded.tickets.isEmpty)
                        EmptyStateWidget(
                          title: l10n.common_no_data,
                          message: '',
                          icon: Icons.support_agent_rounded,
                          action: AppButton(
                            title: l10n.support_ticket_create_ticket,
                            onPressed:
                                () => _showCreateTicketSheet(
                                  context,
                                  loaded.categories,
                                ),
                          ),
                        )
                      else
                        for (final ticket in loaded.tickets)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _TicketCard(
                              ticket: ticket,
                              onTap: () => _showTicketSheet(context, ticket),
                            ),
                          ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showCreateTicketSheet(
    BuildContext context,
    List<SupportCategory> categories,
  ) async {
    final l10n = AppStrings.of(context);
    final subjectCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    int? selectedCategoryId =
        categories.isNotEmpty ? categories.first.id : null;
    final cubit = context.read<SupportCubit>();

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
                      16,
                      20,
                      MediaQuery.viewInsetsOf(sheetContext).bottom + 20,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.support_ticket_create_ticket,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: sheetContext.inkColor,
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: subjectCtrl,
                            decoration: InputDecoration(
                              labelText: l10n.support_ticket_subject,
                            ),
                          ),
                          if (categories.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            DropdownButtonFormField<int>(
                              initialValue: selectedCategoryId,
                              decoration: InputDecoration(
                                labelText: l10n.support_ticket_category,
                              ),
                              items: [
                                for (final category in categories)
                                  DropdownMenuItem<int>(
                                    value: category.id,
                                    child: Text(category.name),
                                  ),
                              ],
                              onChanged:
                                  (val) => setSheetState(
                                    () => selectedCategoryId = val,
                                  ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          TextField(
                            controller: descCtrl,
                            maxLines: 4,
                            decoration: InputDecoration(
                              labelText: l10n.support_ticket_details,
                            ),
                          ),
                          const SizedBox(height: 16),
                          AppButton(
                            title: l10n.support_ticket_send,
                            onPressed: () async {
                              final subject = subjectCtrl.text.trim();
                              final details = descCtrl.text.trim();
                              if (subject.isEmpty ||
                                  details.isEmpty ||
                                  selectedCategoryId == null) {
                                return;
                              }
                              Navigator.of(sheetContext).pop();
                              final error = await cubit.createTicket(
                                subject: subject,
                                categoryId: selectedCategoryId!,
                                description: details,
                              );
                              if (!context.mounted) return;
                              if (error != null) {
                                AppToast.showError(context, message: error);
                              } else {
                                AppToast.showSuccess(
                                  context,
                                  message: l10n.support_ticket_create_ticket,
                                );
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

    subjectCtrl.dispose();
    descCtrl.dispose();
  }

  Future<void> _showTicketSheet(
    BuildContext context,
    SupportTicket ticket,
  ) async {
    final l10n = AppStrings.of(context);
    final replyCtrl = TextEditingController();
    final cubit = context.read<SupportCubit>();
    final locale = Localizations.localeOf(context).toLanguageTag();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.canvasColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (sheetContext) => SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.viewInsetsOf(sheetContext).bottom + 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.78,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      ticket.subject,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: sheetContext.inkColor,
                      ),
                    ),
                    if (ticket.ticketId.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        '#${ticket.ticketId}',
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 10,
                          color: sheetContext.mutedColor,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: [
                          if (ticket.description.trim().isNotEmpty)
                            _ReplyBubble(
                              text: ticket.description.trim(),
                              time: _formatDate(ticket.createdAt, locale),
                            ),
                          for (final reply in ticket.replies)
                            _ReplyBubble(
                              text: reply.reply,
                              time: _formatDate(reply.createdAt, locale),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: replyCtrl,
                            decoration: InputDecoration(
                              hintText: l10n.wf_message_hint,
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          onPressed: () async {
                            final text = replyCtrl.text.trim();
                            if (text.isEmpty) return;
                            Navigator.of(sheetContext).pop();
                            final error = await cubit.reply(
                              ticketId: ticket.id,
                              replyText: text,
                            );
                            if (!context.mounted) return;
                            if (error != null) {
                              AppToast.showError(context, message: error);
                            } else {
                              AppToast.showSuccess(
                                context,
                                message: l10n.support_ticket_send,
                              );
                            }
                          },
                          icon: Transform.flip(
                            flipX:
                                Directionality.of(sheetContext) ==
                                TextDirection.rtl,
                            child: const Icon(Icons.send_rounded, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
    );

    replyCtrl.dispose();
  }

  static String _formatDate(DateTime? date, String locale) {
    if (date == null) return '';
    try {
      return DateFormat.yMMMd(locale).add_jm().format(date.toLocal());
    } on Object {
      return date.toIso8601String();
    }
  }
}

class _TicketCard extends StatelessWidget {
  const _TicketCard({required this.ticket, required this.onTap});

  final SupportTicket ticket;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final meta = [
      if (ticket.ticketId.isNotEmpty) '#${ticket.ticketId}',
      if (ticket.categoryName.isNotEmpty) ticket.categoryName,
    ].join(' · ');

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: context.tileColor,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.support_agent_rounded,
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
                  ticket.subject,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
                if (meta.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      color: context.mutedColor,
                    ),
                  ),
                ],
                if (ticket.description.trim().isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    ticket.description.trim(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      height: 1.5,
                      color: context.mutedColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          WefaqPill(
            text:
                ticket.isSolved
                    ? l10n.support_ticket_view
                    : l10n.support_ticket_status,
            tone: ticket.isSolved ? WefaqPillTone.gold : WefaqPillTone.soft,
            dense: true,
          ),
        ],
      ),
    );
  }
}

class _ReplyBubble extends StatelessWidget {
  const _ReplyBubble({required this.text, required this.time});

  final String text;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: WefaqCard(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              text,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                height: 1.6,
                color: context.inkColor,
              ),
            ),
            if (time.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                time,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 9,
                  color: context.mutedColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
