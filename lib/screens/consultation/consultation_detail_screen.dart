import 'package:intl/intl.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

import 'consultation_middleware.dart';
import 'consultation_state.dart';

class ConsultationDetailScreen extends StatefulWidget {
  final int bookingId;

  const ConsultationDetailScreen({super.key, required this.bookingId});

  @override
  State<ConsultationDetailScreen> createState() =>
      _ConsultationDetailScreenState();
}

class _ConsultationDetailScreenState extends State<ConsultationDetailScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    store.dispatch(getBookingDetailMiddleware(widget.bookingId));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return StoreConnector<AppState, ConsultationState>(
      converter: (store) => store.state.consultationState!,
      onInit:
          (store) =>
              store.dispatch(getBookingDetailMiddleware(widget.bookingId)),
      builder: (_, state) {
        final booking = state.selectedBooking;
        final messages = state.messages ?? [];
        final userId = store.state.authState?.userData?.id;

        if (booking == null) {
          return Scaffold(
            appBar: CommonAppBar(text: loc.consultations).build(context),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final canChat = ['approved', 'in_progress'].contains(booking.status);
        final canCancel = ['pending', 'approved'].contains(booking.status);
        final canReview =
            booking.status == 'completed' && booking.review == null;

        return Scaffold(
          appBar: CommonAppBar(
            text: '${loc.consultations} #${booking.bookingCode ?? ''}',
          ).build(context),
          body: Column(
            children: [
              buildBookingInfo(booking, loc),
              if (canCancel) buildCancelButton(loc),
              if (canReview) buildReviewButton(loc, booking.id!),
              const Divider(height: 1),
              if (canChat)
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child:
                            messages.isEmpty
                                ? Center(
                                  child: Text(loc.consultation_send_message),
                                )
                                : ListView.builder(
                                  controller: _scrollController,
                                  padding: const EdgeInsets.all(12),
                                  itemCount: messages.length,
                                  itemBuilder:
                                      (_, i) => buildMessageBubble(
                                        messages[i],
                                        userId,
                                      ),
                                ),
                      ),
                      buildMessageInput(loc, state),
                    ],
                  ),
                )
              else
                Expanded(
                  child: Center(
                    child: Text(
                      booking.status == 'completed'
                          ? loc.consultation_status_completed
                          : loc.consultation_status_pending,
                      style: Styles.bold_arsenic_14,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget buildBookingInfo(dynamic booking, AppLocalizations loc) {
    final statusColor = switch (booking.status) {
      'completed' => MyTheme.green,
      'cancelled' => Colors.red,
      'in_progress' => Colors.blue,
      'approved' => Colors.orange,
      _ => Colors.grey,
    };

    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.grey[50],
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${booking.consultant?.firstName ?? ''} ${booking.consultant?.lastName ?? ''}',
                  style: Styles.bold_arsenic_14,
                ),
                const SizedBox(height: 4),
                Text(
                  '${booking.amount ?? 0} ${booking.currency ?? 'SAR'}',
                  style: Styles.bold_arsenic_12,
                ),
                if (booking.sessionDate != null)
                  Text(
                    booking.sessionDate!,
                    style: Styles.regular_gull_grey_12,
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              booking.status ?? '',
              style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCancelButton(AppLocalizations loc) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          icon: const Icon(Icons.cancel, color: Colors.red),
          label: Text(
            loc.consultation_cancel,
            style: const TextStyle(color: Colors.red),
          ),
          onPressed: () {
            showDialog(
              context: context,
              builder:
                  (ctx) => AlertDialog(
                    title: Text(loc.consultation_cancel),
                    content: const Text('هل أنت متأكد من إلغاء هذه الاستشارة؟'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('إلغاء'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          store.dispatch(
                            cancelConsultationMiddleware(widget.bookingId),
                          );
                        },
                        child: const Text(
                          'تأكيد',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
            );
          },
        ),
      ),
    );
  }

  Widget buildReviewButton(AppLocalizations loc, int bookingId) {
    int rating = 5;
    final reviewController = TextEditingController();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          icon: const Icon(Icons.star, color: Colors.amber),
          label: Text(loc.consultation_review),
          onPressed: () {
            showDialog(
              context: context,
              builder:
                  (ctx) => StatefulBuilder(
                    builder:
                        (ctx, setDialogState) => AlertDialog(
                          title: Text(loc.consultation_review),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(5, (i) {
                                  return IconButton(
                                    icon: Icon(
                                      i < rating
                                          ? Icons.star
                                          : Icons.star_border,
                                      color: Colors.amber,
                                      size: 32,
                                    ),
                                    onPressed:
                                        () => setDialogState(
                                          () => rating = i + 1,
                                        ),
                                  );
                                }),
                              ),
                              TextField(
                                controller: reviewController,
                                decoration: const InputDecoration(
                                  hintText: 'اكتب تقييمك (اختياري)',
                                  border: OutlineInputBorder(),
                                ),
                                maxLines: 3,
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('إلغاء'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                store.dispatch(
                                  submitReviewMiddleware(
                                    bookingId: bookingId,
                                    rating: rating,
                                    review:
                                        reviewController.text.isNotEmpty
                                            ? reviewController.text
                                            : null,
                                  ),
                                );
                                store.dispatch(
                                  getBookingDetailMiddleware(widget.bookingId),
                                );
                              },
                              child: Text(loc.consultation_review),
                            ),
                          ],
                        ),
                  ),
            );
          },
        ),
      ),
    );
  }

  Widget buildMessageBubble(dynamic message, int? userId) {
    final isMe = message.senderId == userId;

    return Align(
      alignment: isMe ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMe ? MyTheme.app_accent_color : Colors.grey[200],
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: isMe ? const Radius.circular(12) : Radius.zero,
            bottomRight: isMe ? Radius.zero : const Radius.circular(12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.message ?? '',
              style: TextStyle(color: isMe ? Colors.white : Colors.black87),
            ),
            if (message.createdAt != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  DateFormat(
                    'HH:mm',
                  ).format(DateTime.parse(message.createdAt!)),
                  style: TextStyle(
                    fontSize: 10,
                    color: isMe ? Colors.white70 : Colors.grey,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildMessageInput(AppLocalizations loc, ConsultationState state) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: loc.consultation_send_message,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              maxLines: 3,
              minLines: 1,
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon:
                state.isSendingMessage == true
                    ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                    : Icon(Icons.send, color: MyTheme.app_accent_color),
            onPressed:
                state.isSendingMessage == true
                    ? null
                    : () {
                      final text = _messageController.text.trim();
                      if (text.isEmpty) return;
                      _messageController.clear();
                      store.dispatch(
                        sendConsultationMessageMiddleware(
                          bookingId: widget.bookingId,
                          message: text,
                        ),
                      );
                    },
          ),
        ],
      ),
    );
  }
}
