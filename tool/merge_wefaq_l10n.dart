// One-off migration helper: appends the Wefaq UI strings extracted from the
// Figma design to both ARB files, preserving the existing bytes.
//
// Run: dart run tool/merge_wefaq_l10n.dart
import 'dart:convert';
import 'dart:io';

/// key -> [english, arabic]
const Map<String, List<String>> _messages = {
  // Bottom navigation
  'wf_nav_discover': ['Discover', 'اكتشف'],
  'wf_nav_likes': ['Likes', 'الإعجابات'],
  'wf_nav_chats': ['Chats', 'المحادثات'],
  'wf_nav_stories': ['Stories', 'قصص النجاح'],
  'wf_nav_account': ['Account', 'حسابي'],

  // Shared actions and labels
  'wf_skip': ['Skip', 'تخطي'],
  'wf_next': ['Next', 'التالي'],
  'wf_back': ['Back', 'رجوع'],
  'wf_save': ['Save', 'حفظ'],
  'wf_cancel': ['Cancel', 'إلغاء'],
  'wf_continue': ['Continue', 'متابعة'],
  'wf_retry': ['Try again', 'حاول مرة أخرى'],
  'wf_start_journey': ['Start your journey', 'ابدأ رحلتك'],
  'wf_get_started': ['Get started', 'ابدأ الآن'],
  'wf_verified': ['Verified', 'موثّق'],
  'wf_unverified': ['Unverified', 'غير موثّق'],
  'wf_free_membership': ['Free membership', 'عضوية مجانية'],
  'wf_free_plan': ['Free', 'مجاني'],
  'wf_new': ['New', 'جديد'],
  'wf_active_now': ['Active now', 'نشط الآن'],
  'wf_protected_photo': ['Protected photo', 'صورة محمية'],
  'wf_view_profile': ['View profile', 'عرض الملف'],
  'wf_search': ['Search', 'بحث'],
  'wf_close': ['Close', 'إغلاق'],

  // Onboarding
  'wf_onb_connection_title': [
    'A life partner who shares your values',
    'شريك حياة يشاركك قيمك',
  ],
  'wf_onb_connection_body': [
    'Discover people who are serious about marriage and start a journey built on understanding and respect.',
    'اكتشف أشخاصًا جادّين في الزواج، وابدأ رحلة التعارف على أسس من التفاهم والاحترام.',
  ],
  'wf_onb_privacy_title': ['Your privacy comes first', 'خصوصيتك أولويتنا'],
  'wf_onb_privacy_body': [
    'Control who sees your photos and details, and decide who can reach you — comfortably and safely.',
    'تحكّم في ظهور صورك ومعلوماتك، وحدّد من يمكنه التواصل معك بكل راحة وثقة.',
  ],
  'wf_onb_marriage_title': ['A serious step towards marriage', 'خطوة جادّة نحو الزواج'],
  'wf_onb_marriage_body': [
    'Purposeful introductions, clear steps, and the option to involve your family at the right time.',
    'تعارف هادف، وخطوات واضحة، مع إمكانية إشراك الأسرة في الوقت المناسب.',
  ],

  // Landing
  'wf_landing_title': ['Welcome to Wefaq', 'أهلًا بك في وفاق'],
  'wf_landing_subtitle': [
    'Your journey to a serious commitment starts here',
    'رحلتك نحو ارتباط جاد تبدأ من هنا',
  ],
  'wf_create_account': ['Create account', 'إنشاء حساب'],
  'wf_sign_in': ['Sign in', 'تسجيل الدخول'],
  'wf_sign_up': ['Sign up', 'إنشاء حساب'],
  'wf_browse_app': ['Browse the app', 'استعراض التطبيق'],
  'wf_demo_only': ['Demo only', 'للعرض التجريبي فقط'],
  'wf_terms_consent': [
    'By continuing you agree to the Terms and Privacy policy',
    'بمتابعتك، أنت توافق على الشروط و الخصوصية',
  ],

  // Auth
  'wf_login_title': ['Welcome back', 'مرحباً بعودتك'],
  'wf_login_subtitle': [
    'Sign in to continue your journey with confidence.',
    'سجّلي الدخول لمتابعة رحلتك بثقة.',
  ],
  'wf_email_or_phone': ['Email / mobile number', 'البريد الإلكتروني/ رقم الجوال'],
  'wf_email': ['Email', 'البريد الإلكتروني'],
  'wf_email_hint': ['name@example.com', 'name@example.com'],
  'wf_password': ['Password', 'كلمة المرور'],
  'wf_forgot_password': ['Forgot password?', 'نسيت كلمة المرور؟'],
  'wf_or_continue_with': ['Or continue with', 'أو المتابعة باستخدام'],
  'wf_no_account': ["Don't have an account?", 'ليس لديك حساب؟'],
  'wf_forgot_title': ['Reset password', 'استعادة كلمة المرور'],
  'wf_forgot_subtitle': [
    "Enter your email and we'll send a secure code to reset your account.",
    'أدخلي بريدك الإلكتروني وسنرسل لك رمزاً آمناً لاستعادة حسابك.',
  ],
  'wf_send_reset_code': ['Send reset code', 'إرسال رمز الاستعادة'],
  'wf_back_to_login': ['Back to sign in', 'العودة إلى تسجيل الدخول'],

  // Discover
  'wf_discover_subtitle': [
    'Your match may be closer than you think',
    'قد يكون وفاقك أقرب مما تتوقعين',
  ],
  'wf_latest': ['Latest', 'الأحدث'],
  'wf_saved_search': ['Saved searches', 'البحث المحفوظ'],
  'wf_favorites': ['Favorites', 'المفضلة'],
  'wf_not_suitable': ['Not for me', 'غير مناسب'],
  'wf_suitable': ['Suitable for me', 'مناسب لي'],
  'wf_nationality': ['Nationality', 'الجنسية'],
  'wf_religion': ['Religion', 'الديانة'],
  'wf_marital_status': ['Marital status', 'الحالة الاجتماعية'],
  'wf_new_members': ['New members', 'أعضاء جدد'],
  'wf_no_profiles': ['No new profiles right now', 'لا توجد ملفات جديدة الآن'],
  'wf_single': ['Single', 'أعزب'],
  'wf_married': ['Married', 'متزوج'],
  'wf_divorced': ['Divorced', 'مطلق'],
  'wf_widowed': ['Widowed', 'أرمل'],
  'wf_muslim': ['Muslim', 'مسلم'],

  // Likes
  'wf_likes_title': ['People interested in you', 'أشخاص مهتمون بك'],
  'wf_likes_subtitle': [
    'We only show people whose intentions and preferences align with yours',
    'نُظهر فقط من تتوافق نواياهم وتفضيلاتهم معك',
  ],
  'wf_liked_me': ['Liked me', 'من أعجب بي'],
  'wf_viewed_me': ['Viewed my profile', 'من شاهد ملفي'],
  'wf_wefaq_plus': ['Wefaq Plus', 'وفاق بلس'],
  'wf_wefaq_plus_desc': [
    'See who showed interest and unlock wider search options.',
    'شاهد من أبدى اهتمامه بك واحصل على خيارات بحث أوسع.',
  ],
  'wf_express_interest': ['Show interest', 'إبداء اهتمام'],
  'wf_interested_in_you': ['Showed interest in you', 'أبدى اهتمامًا بك'],
  'wf_reject': ['Pass', 'رفض'],
  'wf_accept': ['Accept', 'قبول'],
  'wf_safe_space_title': ['A safe space for serious introductions', 'مساحة آمنة للتعارف الجاد'],
  'wf_safe_space_body': [
    'You can hide your profile or block any account at any time.',
    'يمكنك إخفاء ملفك أو حظر أي حساب في أي وقت.',
  ],

  // Chats
  'wf_chats_title': ['Your conversations', 'محادثاتك'],
  'wf_chats_subtitle': ['Communicate with respect and clarity', 'تواصلي باحترام ووضوح'],
  'wf_search_chats': ['Search chats', 'ابحث في المحادثات'],
  'wf_typing': ['typing…', 'يكتب الآن...'],
  'wf_yesterday': ['Yesterday', 'أمس'],
  'wf_start_conversation': ['Start a meaningful conversation', 'ابدئي حواراً هادفاً'],
  'wf_chats_locked': [
    'Conversations unlock after mutual interest.',
    'المحادثات متاحة بعد الاهتمام المتبادل.',
  ],

  // Success stories
  'wf_stories_title': ['Success stories', 'قصص النجاح'],
  'wf_stories_subtitle': [
    'Demo journeys that began with clarity and respect',
    'نماذج تجريبية لرحلات بدأت بالوضوح والاحترام',
  ],
  'wf_stories_disclaimer': [
    'All stories below are demo content, not real testimonials.',
    'جميع القصص أدناه محتوى تجريبي وليست شهادات حقيقية.',
  ],
  'wf_read_full_story': ['Read the full story', 'اقرأ القصة كاملة'],

  // Account
  'wf_account_title': ['My profile', 'ملفي الشخصي'],
  'wf_account_subtitle': ['Clear details, closer matches', 'بيانات واضحة، فرص أكثر توافقًا'],
  'wf_tab_profile': ['Profile', 'ملفي'],
  'wf_tab_packages': ['Plans', 'الباقات'],
  'wf_tab_notifications': ['Alerts', 'التنبيهات'],
  'wf_tab_settings': ['Settings', 'الإعدادات'],
  'wf_stat_likes': ['Likes', 'إعجابات'],
  'wf_stat_views': ['Views', 'مشاهدة'],
  'wf_stat_completion': ['Profile complete', 'اكتمال الملف'],
  'wf_complete_profile_title': [
    'Complete your profile for better matches',
    'أكملي ملفك لفرص أفضل',
  ],
  'wf_complete_profile_body': [
    'Add a note about your vision for married life.',
    'أضيفي نبذة عن رؤيتك للحياة الزوجية.',
  ],
  'wf_free_membership_desc': [
    'Get noticed, advanced search and more',
    'اجذب الرجال والبحث المتقدم والمزيد',
  ],
  'wf_services_title': ['Wefaq premium services', 'خدمات وفاق المميزة'],
  'wf_services_subtitle': [
    'Extra services that support your search for a life partner',
    'خدمات إضافية تساعدك في رحلة البحث عن شريك الحياة',
  ],
  'wf_service_vip': ['Private VIP service', 'خدمة VIP الخاصة'],
  'wf_service_vip_desc': [
    'Personal help finding the right partner',
    'مساعدة شخصية للبحث عن شريك مناسب',
  ],
  'wf_service_boost': ['Premium visibility boost', 'تعزيز الظهور المميز'],
  'wf_service_boost_desc': [
    'Boost your profile in one or more countries',
    'عزز ظهور ملفك في دوله أو أكثر',
  ],
  'wf_edit_profile': ['Edit profile', 'تعديل الملف'],

  // Notifications
  'wf_notifications_title': ['Notification center', 'مركز التنبيهات'],
  'wf_notifications_subtitle': [
    'Everything that matters, without noise',
    'كل ما يهمك، دون إزعاج',
  ],
  'wf_all': ['All', 'الكل'],
  'wf_unread': ['Unread', 'غير المقروءة'],
  'wf_mark_all_read': ['Mark all as read', 'تحديد الكل كمقروء'],
  'wf_notif_prefs': ['Notification preferences', 'تفضيلات التنبيهات'],
  'wf_notif_matches': ['New matches and likes', 'توافقات وإعجابات جديدة'],
  'wf_notif_messages': ['Messages and interests', 'الرسائل والاهتمامات'],
  'wf_notif_views': ['Profile views', 'مشاهدات الملف'],
  'wf_notif_safety': ['Safety and match tips', 'نصائح الأمان والتوافق'],
  'wf_notif_weekly': ['Weekly email summary', 'ملخص أسبوعي بالبريد'],

  // Membership plans
  'wf_packages_title': ['Membership and plans', 'العضوية والباقات'],
  'wf_packages_subtitle': [
    'Pick the experience that fits your journey',
    'اختاري التجربة المناسبة لرحلتك',
  ],
  'wf_monthly': ['Monthly', 'شهري'],
  'wf_yearly': ['Yearly', 'سنوي'],
  'wf_save_25': ['Save 25%', 'وفر ٢٥٪'],
  'wf_current_plan': ['Your current plan', 'باقتك الحالية'],
  'wf_premium': ['Premium', 'بريميوم'],
  'wf_vip': ['VIP', 'VIP'],
  'wf_choose_premium': ['Choose Premium', 'اختيار بريميوم'],
  'wf_choose_vip': ['Choose VIP', 'اختيار VIP'],
  'wf_most_chosen': ['Most chosen', 'الأكثر اختياراً'],
  'wf_invoice_history': ['View invoice history', 'عرض سجل الفواتير'],
  'wf_secure_payment': [
    'Secure payment, cancel anytime.',
    'دفع آمن ويمكنك الإلغاء في أي وقت.',
  ],
  'wf_per_month': ['/ month', '/ شهر'],

  // Invoices
  'wf_invoices_title': ['Invoice history', 'سجل الفواتير'],
  'wf_invoices_subtitle': ['All your payments in one place', 'جميع مدفوعاتك في مكان واحد'],
  'wf_back_to_packages': ['Back to plans', 'العودة إلى الباقات'],
  'wf_total_paid': ['Total paid', 'إجمالي المدفوعات'],
  'wf_paid': ['Paid', 'مدفوعة'],
  'wf_failed': ['Failed', 'فشلت'],
  'wf_invoice_help': [
    'Need help with a payment? Contact support.',
    'تحتاجين مساعدة في دفعة؟ تواصلي مع الدعم.',
  ],
  'wf_no_invoices': ['No invoices yet', 'لا توجد فواتير بعد'],

  // Settings
  'wf_settings_title': ['Settings', 'الإعدادات'],
  'wf_settings_subtitle': [
    'Security, privacy and control',
    'الأمان والخصوصية والتحكم',
  ],
  'wf_preferences': ['Preferences', 'التفضيلات'],
  'wf_language': ['Language', 'اللغة'],
  'wf_arabic': ['Arabic', 'العربية'],
  'wf_dark_mode': ['Dark mode', 'المظهر الداكن'],
  'wf_account_security': ['Account and security', 'الحساب والأمان'],
  'wf_account_data': ['Account details', 'بيانات الحساب'],
  'wf_devices_sessions': ['Devices and sessions', 'الأجهزة والجلسات'],
  'wf_devices_two': ['Two devices', 'جهازان'],
  'wf_change_password': ['Change password', 'تغيير كلمة المرور'],
  'wf_about_wefaq': ['About Wefaq', 'حول وفاق'],
  'wf_explore_features': ['Explore Wefaq features', 'اكتشف مميزات وفاق'],
  'wf_help_support': ['Help and support', 'المساعدة والدعم'],
  'wf_invite_friends': ['Invite friends', 'دعوة الأصدقاء'],
  'wf_rate_app': ['Rate the app', 'تقييم التطبيق'],
  'wf_privacy_policy': ['Privacy policy', 'سياسة الخصوصية'],
  'wf_terms': ['Terms and conditions', 'الشروط والأحكام'],
  'wf_logout': ['Sign out', 'تسجيل الخروج'],
  'wf_account_secured': [
    'Your account is verified and protected with two-factor authentication.',
    'حسابك موثّق ومحمي بالمصادقة الثنائية.',
  ],
  'wf_delete_account': ['Delete my account', 'حذف حسابي'],

  // Support
  'wf_support_title': ['Help and support', 'المساعدة والدعم'],
  'wf_support_agent': ['Wefaq support', 'دعم وفاق'],
  'wf_support_welcome': [
    'Welcome to Wefaq support. Write your question and our team will reply shortly.',
    'أهلًا بك في دعم وفاق، اكتب استفسارك وسيتواصل معك فريق الدعم في أقرب وقت.',
  ],
  'wf_message_hint': ['Write your message…', 'اكتب رسالتك...'],
  'wf_support_demo': [
    'Demo conversation only — no real messages are sent.',
    'محادثة تجريبية فقط — لا يتم إرسال رسائل حقيقية.',
  ],
};

/// Parameterised messages and their placeholder metadata.
const Map<String, Map<String, String>> _placeholders = {
  'wf_greeting': {'name': 'name'},
  'wf_match_percent': {'value': 'value'},
  'wf_name_age': {'name': 'name', 'age': 'age'},
  'wf_distance_km': {'km': 'km'},
  'wf_likes_quota': {'remaining': 'remaining', 'total': 'total'},
  'wf_price': {'price': 'price'},
  'wf_story_place_year': {'place': 'place', 'year': 'year'},
  'wf_unread_count': {'count': 'count'},
};

const Map<String, List<String>> _parameterised = {
  'wf_greeting': ['Good evening, {name}', 'مساء الخير، {name}'],
  'wf_match_percent': ['{value}% match', '{value}% توافق'],
  'wf_name_age': ['{name}, {age}', '{name}، {age}'],
  'wf_distance_km': ['{km} km away', 'يبعد عنك {km} كم'],
  'wf_likes_quota': [
    '{remaining} of {total} likes left today',
    'متبقي {remaining} من {total} إعجابات اليوم',
  ],
  'wf_price': ['{price} SAR', '{price} ر.س'],
  'wf_story_place_year': ['{place} · {year}', '{place} · {year}'],
  'wf_unread_count': ['{count} new', '{count} جديد'],
};

void main() {
  _merge('lib/l10n/app_en.arb', 0, withMeta: true);
  _merge('lib/l10n/app_ar.arb', 1, withMeta: false);
  stdout.writeln('Wefaq strings merged.');
}

void _merge(String path, int languageIndex, {required bool withMeta}) {
  final file = File(path);
  final contents = file.readAsStringSync();

  final lines = <String>[];
  void add(String key, String value) {
    lines.add('  ${jsonEncode(key)}: ${jsonEncode(value)},');
  }

  for (final entry in _messages.entries) {
    add(entry.key, entry.value[languageIndex]);
  }
  for (final entry in _parameterised.entries) {
    add(entry.key, entry.value[languageIndex]);
    if (!withMeta) continue;
    final placeholders = _placeholders[entry.key]!;
    lines.add('  ${jsonEncode('@${entry.key}')}: {');
    lines.add('    "placeholders": {');
    final entries = placeholders.entries.toList();
    for (var i = 0; i < entries.length; i++) {
      final comma = i == entries.length - 1 ? '' : ',';
      lines.add(
        '      ${jsonEncode(entries[i].key)}: '
        '{"type": "String"}$comma',
      );
    }
    lines.add('    }');
    lines.add('  },');
  }

  final trimmed = contents.trimRight();
  final closing = trimmed.lastIndexOf('}');
  final before = trimmed.substring(0, closing).trimRight();
  final prefix = before.endsWith(',') ? before : '$before,';

  // JSON forbids a trailing comma, so the last inserted member must not have one.
  final body = lines.join('\n');
  final merged = '${prefix}\n${body.replaceFirst(RegExp(r',$'), '')}\n}\n';

  // Sanity check: the result must still be valid JSON.
  final decoded = jsonDecode(merged) as Map<String, dynamic>;
  if (!decoded.containsKey(_messages.keys.first)) {
    throw StateError('Merge failed for $path');
  }

  file.writeAsStringSync(merged);
  stdout.writeln('$path: ${decoded.length} keys');
}
