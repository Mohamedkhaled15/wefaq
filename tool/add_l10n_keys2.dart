// Appends the remaining Wefaq keys and corrects two demo strings so they match
// the final Figma copy. Idempotent: existing additions are skipped.
//
// Run: dart run tool/add_l10n_keys2.dart
import 'dart:convert';
import 'dart:io';

/// key -> [english, arabic]
const Map<String, List<String>> _messages = {
  'wf_under_review': ['Under review', 'قيد المراجعة'],
  'wf_current_membership': ['Current membership', 'عضويتك الحالية'],
  'wf_account_info_photos': ['My info and photos', 'معلوماتي وصوري'],
  'wf_preview_profile': ['Preview my profile', 'معاينة ملفي'],
  'wf_invoices_payments': ['Invoices and payments', 'الفواتير والمدفوعات'],
  'wf_service_offline': ['Offline visibility service', 'خدمة الظهور أوفلاين'],
  'wf_service_offline_desc': [
    'Use the app without showing your online status',
    'استخدم التطبيق دون إظهار حالة اتصالك',
  ],
  'wf_saudi': ['Saudi Arabia', 'السعودية'],
  'wf_uae': ['United Arab Emirates', 'الإمارات'],
  'wf_jordan': ['Jordan', 'الأردن'],
  'wf_price_unit': ['SAR / month', 'ر.س / شهر'],
  'wf_download_invoice': ['Download invoice', 'تحميل الفاتورة'],
  'wf_invoice_downloaded': ['Invoice downloaded', 'تم تحميل الفاتورة'],
  'wf_view_all': ['View all', 'عرض الكل'],
  'wf_account_review_note': [
    'Your account is verified and protected with two-factor authentication.',
    'حسابك موثّق ومحمي بالمصادقة الثنائية.',
  ],
};

/// Existing keys whose Figma copy changed.
const Map<String, List<String>> _updates = {
  'wf_service_vip': ['VIP matchmaking service', 'خدمة الخاطبة VIP'],
  'wf_service_vip_desc': [
    'Personal help finding the right partner',
    'مساعدة شخصية للبحث عن شريك مناسب',
  ],
  'wf_service_boost_desc': [
    'Boost your profile in one or more countries',
    'عزّز ظهور ملفك في دولة أو أكثر',
  ],
  'wf_free_membership_desc': [
    'Unlock messages, advanced search and more.',
    'افتحي الرسائل والبحث المتقدم والمزيد.',
  ],
};

void main() {
  _merge('lib/l10n/app_en.arb', 0);
  _merge('lib/l10n/app_ar.arb', 1);
  stdout.writeln('Wefaq copy updated.');
}

void _merge(String path, int languageIndex) {
  final file = File(path);
  final contents = file.readAsStringSync();
  final decoded = jsonDecode(contents) as Map<String, dynamic>;

  final lines = <String>[];
  for (final entry in _messages.entries) {
    if (decoded.containsKey(entry.key)) continue;
    lines.add(
      '  ${jsonEncode(entry.key)}: ${jsonEncode(entry.value[languageIndex])},',
    );
  }

  var merged = contents;
  for (final entry in _updates.entries) {
    final encodedKey = jsonEncode(entry.key);
    final pattern = RegExp(
      '^  ${RegExp.escape(encodedKey)}: .*,\$',
      multiLine: true,
    );
    if (!pattern.hasMatch(merged)) {
      throw StateError('Missing key ${entry.key} in $path');
    }
    merged = merged.replaceFirst(
      pattern,
      '  $encodedKey: ${jsonEncode(entry.value[languageIndex])},',
    );
  }

  if (lines.isNotEmpty) {
    final trimmed = merged.trimRight();
    final closing = trimmed.lastIndexOf('}');
    final before = trimmed.substring(0, closing).trimRight();
    final prefix = before.endsWith(',') ? before : '$before,';
    merged =
        '${prefix}\n${lines.join('\n').replaceFirst(RegExp(r',$'), '')}\n}\n';
  }

  final validated = jsonDecode(merged) as Map<String, dynamic>;
  final expected =
      decoded.length +
      lines.length;
  if (validated.length != expected) {
    throw StateError('Unexpected key count for $path: ${validated.length}');
  }
  for (final entry in _updates.entries) {
    if (validated[entry.key] != entry.value[languageIndex]) {
      throw StateError('Update failed for ${entry.key} in $path');
    }
  }

  file.writeAsStringSync(merged);
  stdout.writeln('$path: +${lines.length} keys');
}
