// Appends only the Wefaq keys that are still missing from both ARB files.
//
// Run: dart run tool/add_l10n_keys.dart
import 'dart:convert';
import 'dart:io';

/// key -> [english, arabic]
const Map<String, List<String>> _messages = {
  // Profile detail
  'wf_request_photo': ['Request photo reveal', 'طلب إظهار الصورة'],
  'wf_strong_match': ['Strong match', 'توافق قوي'],
  'wf_match_basis': [
    'Based on values, lifestyle and goals',
    'بناءً على القيم ونمط الحياة والأهداف',
  ],
  'wf_values': ['Values', 'القيم'],
  'wf_lifestyle': ['Lifestyle', 'نمط الحياة'],
  'wf_marriage_goals': ['Marriage goals', 'أهداف الزواج'],
  'wf_about': ['About', 'نبذة'],
  'wf_demo_bio': [
    'I believe affection starts with clarity and respect, and that family is an essential part of the journey.',
    'أؤمن أن المودة تبدأ بالوضوح والاحترام، والعائلة جزء أساسي من الطريق.',
  ],
  'wf_photo_requested': ['Photo reveal requested', 'تم إرسال طلب إظهار الصورة'],
  'wf_saved': ['Saved', 'تم الحفظ'],
  'wf_more': ['More', 'المزيد'],
  'wf_report': ['Report', 'إبلاغ'],
  'wf_block': ['Block', 'حظر'],

  // Notifications
  'wf_notification_match': [
    'You have a new 94% match',
    'لديك توافق جديد بنسبة ٩٤٪',
  ],
  'wf_notification_like': [
    'Someone new showed interest in your profile',
    'شخص جديد أبدى اهتمامه بملفك',
  ],
  'wf_notification_photo': [
    'Your photo reveal request was accepted',
    'تم قبول طلب إظهار الصورة',
  ],
  'wf_notification_safety': [
    'Safety tip: keep the conversation inside Wefaq',
    'نصيحة أمان: أبقي التواصل داخل وفاق',
  ],
  'wf_time_12m': ['12 minutes ago', 'منذ ١٢ دقيقة'],
  'wf_time_1h': ['1 hour ago', 'منذ ساعة'],
  'wf_time_2d': ['2 days ago', 'منذ يومين'],

  // Plan features
  'wf_feat_likes_5': ['5 likes per day', '٥ إعجابات يومياً'],
  'wf_feat_basic_search': ['Basic search', 'بحث أساسي'],
  'wf_feat_no_messages': ['No messages', 'بدون رسائل'],
  'wf_feat_likes_50': ['50 likes per day', '٥٠ إعجاباً يومياً'],
  'wf_feat_messages': ['Messages', 'الرسائل'],
  'wf_feat_advanced_search': ['Advanced search', 'بحث متقدم'],
  'wf_feat_views_likes': [
    'Who viewed or liked me',
    'من شاهدني أو أعجب بي',
  ],
  'wf_feat_compat_score': ['Compatibility score', 'درجة التوافق'],
  'wf_feat_incognito': ['Incognito browsing', 'التصفح الخفي'],
  'wf_feat_unlimited_likes': ['Unlimited likes', 'إعجابات غير محدودة'],
  'wf_feat_priority_search': ['Priority in search', 'أولوية في البحث'],
  'wf_feat_vip_badge': ['VIP badge', 'شارة VIP'],
  'wf_feat_priority_support': ['Priority support', 'دعم ذو أولوية'],
  'wf_feat_consult_discount': [
    'Discount on consultations',
    'خصم على الاستشارات',
  ],
  'wf_feat_analytics': ['Detailed analytics', 'تحليلات مفصلة'],
  'wf_feat_match_expert': ['Personal match expert', 'خبير توافق شخصي'],

  // Invoices
  'wf_invoice_count': ['Two paid invoices', 'فاتورتان مدفوعتان'],

  // Success stories
  'wf_story_1_title': ['Noura & Abdullah', 'نورة وعبدالله'],
  'wf_story_1_body': [
    'They started with shared values and an open conversation about family and the future.',
    'بدأ التعارف بقيم مشتركة وحديث واضح عن الأسرة والمستقبل.',
  ],
  'wf_story_2_title': ['Reem & Omar', 'ريم وعمر'],
  'wf_story_2_body': [
    'Serious intentions brought them together, along with a calm and honest conversation.',
    'جمعتهما الجدية في الزواج وتقدير الحوار الهادئ والصريح.',
  ],
  'wf_story_3_title': ['Sara & Youssef', 'سارة ويوسف'],
  'wf_story_3_body': [
    'Their shared values turned into a respectful and clear journey of getting to know each other.',
    'تحوّل توافقهما في القيم إلى رحلة تعارف محترمة وواضحة.',
  ],

  // Chat list
  'wf_chat_opening': [
    'Hello Sara, it was a pleasure to match with you',
    'أهلاً سارة، سررت بالتوافق معك',
  ],
  'wf_chat_thanks': [
    'Thank you for your honesty and clarity',
    'شكراً على صراحتك ووضوحك',
  ],

  // Support
  'wf_support_message_1': [
    'Hello, I have a question about privacy settings.',
    'مرحبًا، لدي استفسار عن إعدادات الخصوصية.',
  ],
  'wf_support_message_2': [
    'Of course — share the details and we will help you.',
    'بالتأكيد، اكتب تفاصيل استفسارك وسنساعدك.',
  ],

  // Misc
  'wf_demo_content': ['Demo content', 'محتوى تجريبي'],
  'wf_coming_soon': ['Coming soon', 'قريباً'],
  'wf_learn_more': ['Learn more', 'اعرف المزيد'],
};

void main() {
  _merge('lib/l10n/app_en.arb', 0);
  _merge('lib/l10n/app_ar.arb', 1);
  stdout.writeln('Missing Wefaq keys added.');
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

  if (lines.isEmpty) {
    stdout.writeln('$path: nothing to add');
    return;
  }

  final trimmed = contents.trimRight();
  final closing = trimmed.lastIndexOf('}');
  final before = trimmed.substring(0, closing).trimRight();
  final prefix = before.endsWith(',') ? before : '$before,';

  final merged =
      '${prefix}\n${lines.join('\n').replaceFirst(RegExp(r',$'), '')}\n}\n';
  final validated = jsonDecode(merged) as Map<String, dynamic>;
  if (validated.length != decoded.length + lines.length) {
    throw StateError('Merge changed the key count unexpectedly for $path');
  }

  file.writeAsStringSync(merged);
  stdout.writeln('$path: +${lines.length} keys');
}
