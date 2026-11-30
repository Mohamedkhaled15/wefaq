import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar.dart';
import 'package:wesall_app/components/common_widget.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/helpers/aiz_route.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

import 'consultation_detail_screen.dart';
import 'consultation_middleware.dart';
import 'consultation_state.dart';

class MyConsultationsScreen extends StatefulWidget {
  const MyConsultationsScreen({super.key});

  @override
  State<MyConsultationsScreen> createState() => _MyConsultationsScreenState();
}

class _MyConsultationsScreenState extends State<MyConsultationsScreen> {
  String? _selectedStatus;

  @override
  void initState() {
    super.initState();
    store.dispatch(getMyConsultationsMiddleware());
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return StoreConnector<AppState, ConsultationState>(
      converter: (store) => store.state.consultationState!,
      onInit: (store) => store.dispatch(getMyConsultationsMiddleware()),
      builder: (_, state) {
        final bookings = state.myBookings ?? [];

        return Scaffold(
          appBar: CommonAppBar(
            text: loc.consultation_my_bookings,
          ).build(context),
          body: Column(
            children: [
              buildStatusFilter(),
              Expanded(
                child:
                    state.isFetching == true
                        ? CommonWidget.circularIndicator
                        : bookings.isEmpty
                        ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(loc.common_no_data),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed:
                                    () => store.dispatch(
                                      getMyConsultationsMiddleware(),
                                    ),
                                child: const Text('Refresh'),
                              ),
                            ],
                          ),
                        )
                        : ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: bookings.length,
                          separatorBuilder:
                              (_, _) => const SizedBox(height: 12),
                          itemBuilder:
                              (_, i) => buildBookingCard(bookings[i], loc),
                        ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildStatusFilter() {
    const statuses = <String?>[
      null,
      'pending',
      'approved',
      'in_progress',
      'completed',
      'cancelled',
    ];
    const labels = [
      'All',
      'Pending',
      'Approved',
      'In Progress',
      'Completed',
      'Cancelled',
    ];

    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: statuses.length,
        itemBuilder:
            (_, i) => Padding(
              padding: const EdgeInsets.only(left: 8),
              child: FilterChip(
                label: Text(labels[i]),
                selected: _selectedStatus == statuses[i],
                onSelected: (_) {
                  setState(() => _selectedStatus = statuses[i]);
                  store.dispatch(
                    getMyConsultationsMiddleware(status: statuses[i]),
                  );
                },
              ),
            ),
      ),
    );
  }

  Widget buildBookingCard(dynamic booking, AppLocalizations loc) {
    final statusColor = switch (booking.status) {
      'completed' => MyTheme.green,
      'cancelled' => Colors.red,
      'in_progress' => Colors.blue,
      'approved' => Colors.orange,
      _ => Colors.grey,
    };

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap:
            () => AIZRoute.push(
              context,
              ConsultationDetailScreen(bookingId: booking.id!),
            ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    booking.bookingCode ?? '',
                    style: Styles.bold_arsenic_14,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      booking.status ?? '',
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '${booking.consultant?.firstName ?? ''} ${booking.consultant?.lastName ?? ''}',
                style: Styles.regular_gull_grey_12,
              ),
              const SizedBox(height: 4),
              Text(
                '${booking.amount ?? 0} ${booking.currency ?? 'SAR'}',
                style: Styles.bold_arsenic_12,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed:
                        () => AIZRoute.push(
                          context,
                          ConsultationDetailScreen(bookingId: booking.id!),
                        ),
                    child: Text(loc.consultation_send_message),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
