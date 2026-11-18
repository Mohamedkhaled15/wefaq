import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/screens/core.dart';

import 'guardian_middleware.dart';

class GuardianAddScreen extends StatefulWidget {
  const GuardianAddScreen({super.key});

  @override
  State<GuardianAddScreen> createState() => _GuardianAddScreenState();
}

class _GuardianAddScreenState extends State<GuardianAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdController = TextEditingController();
  final _relationController = TextEditingController();

  @override
  void dispose() {
    _userIdController.dispose();
    _relationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(text: 'إضافة ولي أمر').build(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أدخل بيانات ولي الأمر', style: Styles.bold_arsenic_14),
              const SizedBox(height: 8),
              Text(
                'أرسل طلب ليكون المستخدم ولي أمرك',
                style: Styles.regular_gull_grey_12,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _userIdController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'البريد الإلكتروني أو رقم المستخدم',
                  labelStyle: Styles.regular_gull_grey_12,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: MyTheme.app_accent_color,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'هذا الحقل مطلوب';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _relationController,
                decoration: InputDecoration(
                  labelText: 'صلة القرابة (اختياري)',
                  labelStyle: Styles.regular_gull_grey_12,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: MyTheme.app_accent_color,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _submitRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyTheme.app_accent_color,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('إرسال الطلب'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitRequest() {
    if (_formKey.currentState!.validate()) {
      final input = _userIdController.text.trim();
      final relation =
          _relationController.text.trim().isEmpty
              ? null
              : _relationController.text.trim();

      final userId = int.tryParse(input);
      if (userId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('الرجاء إدخال رقم مستخدم صحيح'),
            backgroundColor: MyTheme.failure,
          ),
        );
        return;
      }

      store.dispatch(
        sendGuardianRequestMiddleware(guardianId: userId, relation: relation),
      );

      Navigator.pop(context);
    }
  }
}
