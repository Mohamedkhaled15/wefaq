import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar.dart';
import 'package:wesall_app/components/common_widget.dart';
import 'package:wesall_app/components/my_images.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/helpers/aiz_route.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

import 'consultation_booking_screen.dart';
import 'consultation_middleware.dart';
import 'consultation_state.dart';

class ConsultantListScreen extends StatefulWidget {
  const ConsultantListScreen({super.key});

  @override
  State<ConsultantListScreen> createState() => _ConsultantListScreenState();
}

class _ConsultantListScreenState extends State<ConsultantListScreen> {
  int? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, ConsultationState>(
      converter: (store) => store.state.consultationState!,
      onInit:
          (store) => {
            store.dispatch(getConsultantsMiddleware()),
            store.dispatch(getConsultantCategoriesMiddleware()),
          },
      builder: (_, state) {
        final consultants = state.consultants ?? [];

        return Scaffold(
          appBar: CommonAppBar(
            text: AppLocalizations.of(context)!.consultations,
          ).build(context),
          body: Column(
            children: [
              buildCategoryFilter(state),
              Expanded(
                child:
                    state.isFetching == true
                        ? CommonWidget.circularIndicator
                        : consultants.isEmpty
                        ? const Center(child: Text('لا يوجد مستشارون متاحون'))
                        : ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: consultants.length,
                          separatorBuilder:
                              (_, _) => const SizedBox(height: 12),
                          itemBuilder:
                              (_, i) => buildConsultantCard(consultants[i]),
                        ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildCategoryFilter(ConsultationState state) {
    final categories = state.categories ?? [];
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          FilterChip(
            label: const Text('الكل'),
            selected: _selectedCategoryId == null,
            onSelected: (_) {
              setState(() => _selectedCategoryId = null);
              store.dispatch(getConsultantsMiddleware());
            },
          ),
          const SizedBox(width: 8),
          ...categories.map(
            (cat) => Padding(
              padding: const EdgeInsets.only(left: 8),
              child: FilterChip(
                label: Text(cat.name ?? ''),
                selected: _selectedCategoryId == cat.id,
                onSelected: (_) {
                  setState(() => _selectedCategoryId = cat.id);
                  store.dispatch(getConsultantsMiddleware(categoryId: cat.id));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildConsultantCard(dynamic consultant) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap:
            () => AIZRoute.push(
              context,
              ConsultantBookingScreen(consultantId: consultant.id!),
            ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: SizedBox(
                  width: 60,
                  height: 60,
                  child: MyImages.normalImage(consultant.user?.photo ?? ''),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${consultant.user?.firstName ?? ''} ${consultant.user?.lastName ?? ''}',
                      style: Styles.bold_arsenic_14,
                    ),
                    if (consultant.title != null)
                      Text(
                        consultant.title!,
                        style: Styles.regular_gull_grey_12,
                      ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (consultant.isVerified == true)
                          Icon(Icons.verified, color: MyTheme.green, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '${consultant.ratingAvg ?? 0}',
                          style: Styles.regular_gull_grey_12,
                        ),
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 8),
                        Text(
                          '${consultant.pricePerSession ?? 0} ${consultant.currency ?? 'SAR'}',
                          style: Styles.bold_arsenic_12,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
