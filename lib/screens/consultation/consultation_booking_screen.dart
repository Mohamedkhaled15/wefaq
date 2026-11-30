import 'package:intl/intl.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

import 'consultation_middleware.dart';
import 'consultation_state.dart';

class ConsultantBookingScreen extends StatefulWidget {
  final int consultantId;

  const ConsultantBookingScreen({super.key, required this.consultantId});

  @override
  State<ConsultantBookingScreen> createState() =>
      _ConsultantBookingScreenState();
}

class _ConsultantBookingScreenState extends State<ConsultantBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  String _selectedType = 'text';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = TimeOfDay(hour: 10, minute: 0);
  final _problemController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    store.dispatch(getConsultantDetailMiddleware(widget.consultantId));
  }

  @override
  void dispose() {
    _problemController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return StoreConnector<AppState, ConsultationState>(
      converter: (store) => store.state.consultationState!,
      builder: (_, state) {
        final consultant = state.selectedConsultant;
        final isBooking = state.isBooking ?? false;

        return Scaffold(
          appBar: CommonAppBar(text: loc.consultation_book).build(context),
          body:
              consultant == null
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          buildConsultantInfo(consultant, loc),
                          const SizedBox(height: 24),
                          buildSessionType(loc),
                          const SizedBox(height: 16),
                          buildDatePicker(loc),
                          const SizedBox(height: 16),
                          buildTimePicker(loc),
                          const SizedBox(height: 16),
                          buildProblemField(loc),
                          const SizedBox(height: 16),
                          buildNotesField(loc),
                          const SizedBox(height: 24),
                          buildSubmitButton(isBooking, loc),
                        ],
                      ),
                    ),
                  ),
        );
      },
    );
  }

  Widget buildConsultantInfo(dynamic consultant, AppLocalizations loc) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage:
                  consultant.user?.photo != null
                      ? NetworkImage(consultant.user!.photo!)
                      : null,
              child:
                  consultant.user?.photo == null
                      ? Icon(Icons.person, color: Colors.white)
                      : null,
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
                  Text(
                    consultant.title ?? '',
                    style: Styles.regular_gull_grey_12,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${consultant.pricePerSession ?? 0} ${consultant.currency ?? 'SAR'} / ${loc.consultation_type}',
                    style: Styles.bold_arsenic_12,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSessionType(AppLocalizations loc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(loc.consultation_type, style: Styles.bold_arsenic_14),
        const SizedBox(height: 8),
        Row(
          children: [
            _typeChip('text', loc.consultation_text, Icons.chat),
            const SizedBox(width: 8),
            _typeChip('audio', loc.consultation_audio, Icons.headset),
            const SizedBox(width: 8),
            _typeChip('video', loc.consultation_video, Icons.videocam),
          ],
        ),
      ],
    );
  }

  Widget _typeChip(String value, String label, IconData icon) {
    final selected = _selectedType == value;
    return FilterChip(
      label: Text(label),
      avatar: Icon(icon, size: 18),
      selected: selected,
      onSelected: (_) => setState(() => _selectedType = value),
    );
  }

  Widget buildDatePicker(AppLocalizations loc) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 60)),
        );
        if (picked != null) setState(() => _selectedDate = picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: loc.consultation_date,
          prefixIcon: const Icon(Icons.calendar_today),
          border: const OutlineInputBorder(),
        ),
        child: Text(DateFormat('yyyy-MM-dd').format(_selectedDate)),
      ),
    );
  }

  Widget buildTimePicker(AppLocalizations loc) {
    return InkWell(
      onTap: () async {
        final picked = await showTimePicker(
          context: context,
          initialTime: _selectedTime,
        );
        if (picked != null) setState(() => _selectedTime = picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: loc.consultation_time,
          prefixIcon: const Icon(Icons.access_time),
          border: const OutlineInputBorder(),
        ),
        child: Text(_selectedTime.format(context)),
      ),
    );
  }

  Widget buildProblemField(AppLocalizations loc) {
    return TextFormField(
      controller: _problemController,
      decoration: InputDecoration(
        labelText: loc.consultation_problem,
        border: const OutlineInputBorder(),
        alignLabelWithHint: true,
      ),
      maxLines: 4,
      maxLength: 5000,
      validator: (v) => v == null || v.isEmpty ? 'هذا الحقل مطلوب' : null,
    );
  }

  Widget buildNotesField(AppLocalizations loc) {
    return TextFormField(
      controller: _notesController,
      decoration: InputDecoration(
        labelText: 'ملاحظات إضافية (اختياري)',
        border: const OutlineInputBorder(),
        alignLabelWithHint: true,
      ),
      maxLines: 3,
      maxLength: 2000,
    );
  }

  Widget buildSubmitButton(bool isBooking, AppLocalizations loc) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: MyTheme.app_accent_color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed:
            isBooking
                ? null
                : () {
                  if (!_formKey.currentState!.validate()) return;
                  store.dispatch(
                    bookSessionMiddleware(
                      consultantId: widget.consultantId,
                      type: _selectedType,
                      sessionDate: DateFormat(
                        'yyyy-MM-dd',
                      ).format(_selectedDate),
                      sessionTime:
                          '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
                      problemDescription: _problemController.text,
                      notes:
                          _notesController.text.isNotEmpty
                              ? _notesController.text
                              : null,
                    ),
                  );
                  Navigator.pop(context);
                  store.dispatch(getMyConsultationsMiddleware());
                },
        child:
            isBooking
                ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                : Text(loc.consultation_book),
      ),
    );
  }
}
