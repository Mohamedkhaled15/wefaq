// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get common_screen_8_or_more_char => 'استخدم 8 أحرف أو أكثر';

  @override
  String get common_screen_confim_password => 'تأكيد كلمة المرور';

  @override
  String get common_email_or_phone => 'البريد الإلكتروني أو الهاتف';

  @override
  String get common_password_text => 'كلمة المرور';

  @override
  String get common_active_members => 'الأعضاء';

  @override
  String get common_active_explore => 'استكشاف';

  @override
  String get common_active_account => 'الحساب';

  @override
  String get common_active_chat => 'المحادثة';

  @override
  String get common_get_started => 'ابدأ الآن';

  @override
  String get common_screen_member_id => 'رقم العضو: ';

  @override
  String get common_screen_blogs => 'المدونات';

  @override
  String get common_screen_use_email => 'استخدم البريد الإلكتروني بدلاً من ذلك';

  @override
  String get common_screen_use_phone => 'استخدم الهاتف بدلاً من ذلك';

  @override
  String get common_confirm => 'تأكيد';

  @override
  String get common_purchase => 'شراء';

  @override
  String get common_login_first => 'يرجى تسجيل الدخول أولاً';

  @override
  String get common_no_data => 'لا توجد بيانات';

  @override
  String get common_report => 'إبلاغ';

  @override
  String get common_cancel => 'إلغاء';

  @override
  String get common_report_reason => 'سبب الإبلاغ *';

  @override
  String get common_report_member => 'الإبلاغ عن عضو';

  @override
  String get common_shortlist => 'قائمة المفضلة';

  @override
  String get common_shortlisted => 'تمت الإضافة للمفضلة';

  @override
  String get public_profile => 'متطابق ';

  @override
  String get home_screen_full_profile => 'الملف الشخصي الكامل';

  @override
  String get view_more => 'عرض المزيد';

  @override
  String get checkout_screen_checkout => 'الدفع';

  @override
  String get login_screen_email_helper_text => 'استخدم رمز الدولة قبل الرقم';

  @override
  String get login_text_sub_title => 'أدخل بيانات تسجيل الدخول';

  @override
  String get login_screen_if_have_account => 'ليس لديك حساب؟';

  @override
  String get login_text_title => 'تسجيل الدخول إلى حسابك';

  @override
  String get login_screen_forget_password => 'نسيت كلمة المرور؟';

  @override
  String get login_screen_or_signup => 'أو، سجّل الدخول بـ';

  @override
  String get login_screen_signup => 'إنشاء حساب';

  @override
  String get login_button_text => 'تسجيل الدخول';

  @override
  String get forget_screen_subtitle =>
      'أدخل بريدك الإلكتروني أو رقم هاتفك\n لاستعادة كلمة المرور';

  @override
  String get forget_screen_use_email_instead =>
      'استخدم البريد الإلكتروني بدلاً من ذلك';

  @override
  String get forget_screen_title => 'نسيت كلمة المرور!';

  @override
  String get forget_screen_or_back_to => 'أو، العودة إلى';

  @override
  String get forget_screen_send_code => 'إرسال الرمز';

  @override
  String get forget_screen_login => 'تسجيل الدخول';

  @override
  String get auth_email_label => 'البريد الإلكتروني';

  @override
  String get auth_phone_label => 'رقم الهاتف';

  @override
  String get auth_email_hint => 'johndoe@example.com';

  @override
  String get auth_phone_hint => '+966 5X XXX XXXX';

  @override
  String get auth_email_required => 'يرجى إدخال البريد الإلكتروني';

  @override
  String get auth_email_invalid => 'يرجى إدخال بريد إلكتروني صالح';

  @override
  String get auth_phone_required => 'يرجى إدخال رقم الهاتف';

  @override
  String get auth_phone_invalid => 'يرجى إدخال رقم هاتف صالح';

  @override
  String get auth_otp_required => 'يرجى إدخال رمز التحقق';

  @override
  String get auth_otp_invalid => 'أدخل الرمز المكوّن من 6 أرقام';

  @override
  String get auth_password_required => 'يرجى إدخال كلمة المرور';

  @override
  String get auth_confirm_password_required => 'يرجى تأكيد كلمة المرور';

  @override
  String get auth_passwords_do_not_match => 'كلمتا المرور غير متطابقتين';

  @override
  String get auth_code_sent => 'تم إرسال رمز التحقق بنجاح';

  @override
  String get auth_reset_success => 'تمت إعادة تعيين كلمة المرور بنجاح';

  @override
  String get auth_didnt_receive_code => 'لم تستلم الرمز؟';

  @override
  String auth_resend_in(int seconds) {
    return 'إعادة الإرسال بعد $seconds ثانية';
  }

  @override
  String get signup_screen_subtitle => 'أكمل النموذج للبدء';

  @override
  String get signup_screen_already_account => 'لديك حساب بالفعل';

  @override
  String get signup_screen_title => 'إنشاء حسابك';

  @override
  String get signup_screen_use_phone_instead => 'استخدم الهاتف بدلاً من ذلك';

  @override
  String get signup_screen_join_with => 'أو، انضم بـ';

  @override
  String get signup_screen_dob => 'تاريخ الميلاد';

  @override
  String get signup_screen_first_name => 'الاسم الأول';

  @override
  String get signup_screen_last_name => 'اسم العائلة';

  @override
  String get signup_screen_onbehalf => 'بالنيابة عن';

  @override
  String get signup_screen_button_text_signup => 'إنشاء حساب';

  @override
  String get signup_screen_gender => 'الجنس';

  @override
  String get signup_screen_login => 'تسجيل الدخول';

  @override
  String get signup_screen_terms_part2 => 'الشروط والأحكام ';

  @override
  String get signup_screen_terms_part1 => 'أوافق على ';

  @override
  String get signup_screen_terms_part4 => 'سياسة الخصوصية ';

  @override
  String get signup_screen_terms_part3 => 'و ';

  @override
  String get signup_screen_refer_code => 'رمز الإحالة';

  @override
  String get new_password_screen_subtitle => 'أدخل كلمة المرور الجديدة';

  @override
  String get new_password_screen_title => 'إنشاء كلمة مرور جديدة';

  @override
  String get verify_screen_btn_text => 'تحقق';

  @override
  String get verify_now => 'تحقق الآن';

  @override
  String get not_verified => 'غير موثق';

  @override
  String get verify_screen_title => 'رمز التحقق';

  @override
  String get verify_screen_sub_title => 'أدخل الرمز الذي أرسلناه إليك';

  @override
  String get search_screen_title => 'بحث';

  @override
  String get show_search => 'جميع الأعضاء النشطين';

  @override
  String get search_secreen_age_from => 'العمر من';

  @override
  String get search_screen_to => 'إلى';

  @override
  String get search_screen_religion => 'الديانة';

  @override
  String get search_screen_mother_tongue => 'اللغة الأم';

  @override
  String get advanced_search_secreen_age_from => 'العمر من';

  @override
  String get advanced_search_screen_to => 'إلى';

  @override
  String get advanced_search_screen_marital_status => 'الحالة الاجتماعية';

  @override
  String get advanced_search_screen_caste => 'الطائفة';

  @override
  String get advanced_search_screen_sub_caste => 'الطائفة الفرعية';

  @override
  String get advanced_search_screen_profession => 'المهنة';

  @override
  String get advanced_search_screen_country => 'الدولة';

  @override
  String get advanced_search_screen_state => 'المنطقة';

  @override
  String get advanced_search_screen_city => 'المدينة';

  @override
  String get advanced_search_screen_min_height => 'أدنى طول';

  @override
  String get advanced_search_screen_max_height => 'أقصى طول';

  @override
  String get advanced_search_screen_member_type => 'نوع العضوية';

  @override
  String get advanced_search_screen_btn_text => 'بحث';

  @override
  String get advanced_search_screen_premium => 'مميز';

  @override
  String get advanced_search_screen_free => 'مجاني';

  @override
  String get advanced_search_screen_all => 'الكل';

  @override
  String get common_advanced_search_switch => 'التبديل إلى البحث المتقدم';

  @override
  String get common_basic_search_switch => 'التبديل إلى البحث الأساسي';

  @override
  String get profile_screen_public_profile => 'الملف العام';

  @override
  String get profile_screen_manage_profile => 'إدارة الملف الشخصي';

  @override
  String get profile_screen_gallery => 'معرض الصور';

  @override
  String get profile_screen_r_interest => 'الاهتمامات المتبقية';

  @override
  String get profile_screen_r_contact_view => 'مشاهدات جهات الاتصال المتبقية';

  @override
  String get profile_screen_r_gallery_image_upload =>
      'الصور المتبقية في المعرض';

  @override
  String get profile_screen_r_profile_image_view =>
      'مشاهدات صورة الملف\nالشخصي المتبقية';

  @override
  String get profile_screen_r_gallery_image_view =>
      'مشاهدات صور المعرض\nالمتبقية';

  @override
  String get profile_screen_my_wallet => 'محفظتي';

  @override
  String get profile_screen_messages => 'الرسائل';

  @override
  String get profile_screen_profile_match => 'تطابق الملفات';

  @override
  String get profile_screen_notifications => 'الإشعارات';

  @override
  String get profile_screen_my_interest => 'اهتماماتي';

  @override
  String get profile_screen_ignore_users => 'تجاهل المستخدمين';

  @override
  String get profile_screen_happy_stories => 'قصص سعيدة';

  @override
  String get profile_screen_support => 'الدعم';

  @override
  String get profile_screen_package => 'الباقة ';

  @override
  String get profile_screen_upgrade => 'ترقية الباقة';

  @override
  String get profile_screen_expire_on => 'تنتهي في: ';

  @override
  String get profile_screen_package_details => 'تفاصيل الباقة';

  @override
  String get profile_screen_package_history => 'سجل شراء الباقات';

  @override
  String get referral_user => 'مستخدم الإحالة';

  @override
  String get referral_earnings => 'أرباح الإحالة';

  @override
  String get referral_wallet => 'محفظة الإحالة';

  @override
  String get change_password => 'تغيير كلمة المرور';

  @override
  String get deactivate_account => 'تعطيل الحساب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get howitworks_screen_1 => '1';

  @override
  String get howitworks_screen_1_signup => 'إنشاء حساب';

  @override
  String get howitworks_screen_1_reg_for_free =>
      'سجّل مجاناً وأضف\n ملفك الشخصي';

  @override
  String get howitworks_screen_2 => '2';

  @override
  String get howitworks_screen_2_connect => 'تواصل';

  @override
  String get howitworks_screen_2_select_and_connect =>
      'اختر وتواصل مع\n من يعجبك';

  @override
  String get howitworks_screen_3 => '3';

  @override
  String get howitworks_screen_3_interact => 'تفاعل';

  @override
  String get howitworks_screen_3_become_premium =>
      'اشترك كعضو مميز و\n ابدأ المحادثة';

  @override
  String get howitworks_screen_3_or_continue_as_guest => 'أو، تابع كزائر؟';

  @override
  String get landing_page_title => 'ابحث عن رفيق حياتك\nمعنا';

  @override
  String get landing_page_sub_title =>
      'دعنا نساعدك في إيجاد شريك حياتك\nلتستمتع بكل لحظة.';

  @override
  String get landing_page_how_it_works => 'كيف يعمل؟';

  @override
  String get home_9_premium_members => 'الأعضاء المميزون';

  @override
  String get home_9_trusted_by_users => 'موثوق من الملايين';

  @override
  String get home_9_premium_trusted_by => 'موثوق من المستخدمين';

  @override
  String get home_9_new_members => 'أعضاء جدد';

  @override
  String get home_9_happy_stories => 'قصص سعيدة';

  @override
  String get home_9_packages => 'الباقات';

  @override
  String get home_9_real_reviews => 'تقييمات حقيقية';

  @override
  String get home_9_blog_section => 'قسم المدونة';

  @override
  String get home_9_best_matches => 'أفضل التطابقات';

  @override
  String get home_9_verified_profile => 'ملف موثق';

  @override
  String get home_9_100_privacy => 'خصوصية 100%';

  @override
  String get chat_list_matched_profile => 'الملفات المتطابقة';

  @override
  String get chat_list_messages => 'الرسائل';

  @override
  String get manage_profile => 'إدارة الملف الشخصي';

  @override
  String get manage_profile_introduction => 'التعريف الشخصي';

  @override
  String get manage_profile_contact_number => 'رقم الاتصال';

  @override
  String get manage_profile_your_contact_details => 'تغيير بريدك الإلكتروني';

  @override
  String get manage_profile_your_email_id => 'عنوان البريد الإلكتروني';

  @override
  String get manage_profile_basic_info => 'المعلومات الأساسية';

  @override
  String get manage_profile_your_address => 'عنوانك';

  @override
  String get manage_profile_education_Info => 'المعلومات التعليمية';

  @override
  String get manage_profile_Career => 'المسيرة المهنية';

  @override
  String get manage_profile_career_info => 'المعلومات المهنية';

  @override
  String get manage_profile_career_title => 'بيانات مسيرتك المهنية';

  @override
  String get manage_profile_present_address => 'العنوان الحالي';

  @override
  String get manage_profile_Residency_Info => 'معلومات الإقامة';

  @override
  String get manage_profile_spiritual_n_social_back =>
      'الخلفية الروحية والاجتماعية';

  @override
  String get manage_profile_f_name => 'الاسم الأول';

  @override
  String get manage_profile_l_name => 'اسم العائلة';

  @override
  String get manage_profile_gender => 'الجنس';

  @override
  String get manage_profile_dob => 'تاريخ الميلاد';

  @override
  String get manage_profile_phone_num => 'رقم الهاتف';

  @override
  String get manage_profile_onbehalf => 'بالنيابة عن';

  @override
  String get manage_profile_marital_status => 'الحالة الاجتماعية';

  @override
  String get manage_profile_number_of_child => 'عدد الأطفال';

  @override
  String get manage_profile_photo => 'الصورة (800x800)';

  @override
  String get change_password_screen_old_pass => 'كلمة المرور القديمة';

  @override
  String get change_password_screen_new_pass => 'كلمة المرور الجديدة';

  @override
  String get change_password_screen_confirm_pass => 'تأكيد كلمة المرور';

  @override
  String get manage_profile_city => 'المدينة';

  @override
  String get manage_profile_degree => 'الدرجة العلمية';

  @override
  String get manage_profile_institution => 'المؤسسة التعليمية';

  @override
  String get manage_profile_start => 'البداية';

  @override
  String get manage_profile_end => 'النهاية';

  @override
  String get manage_profile_designation => 'المسمى الوظيفي';

  @override
  String get manage_profile_company => 'الشركة';

  @override
  String get manage_profile_height => 'الطول (بالقدم)';

  @override
  String get manage_profile_weight => 'الوزن (بالكيلوجرام)';

  @override
  String get manage_profile_eye_color => 'لون العيون';

  @override
  String get manage_profile_hair_color => 'لون الشعر';

  @override
  String get manage_profile_blood_group => 'فصيلة الدم';

  @override
  String get manage_profile_body_type => 'نوع الجسم';

  @override
  String get manage_profile_body_art => 'زخارف الجسم';

  @override
  String get manage_profile_disability => 'الإعاقة';

  @override
  String get manage_profile_mother_tongue => 'اللغة الأم';

  @override
  String get manage_profile_country => 'الدولة';

  @override
  String get manage_profile_state => 'المنطقة';

  @override
  String get manage_profile_postal_code => 'الرمز البريدي';

  @override
  String get manage_profile_father => 'الأب';

  @override
  String get manage_profile_mother => 'الأم';

  @override
  String get manage_profile_sibling => 'الأشقاء';

  @override
  String get happy_story => 'قصص سعيدة';

  @override
  String get happy_stories_posted_by => 'نشر بواسطة:';

  @override
  String get happy_stories_on => 'في:';

  @override
  String get notifications_page_title => 'الإشعارات';

  @override
  String get my_profile_detailed_profile => 'الملف الشخصي التفصيلي';

  @override
  String get my_profile_partner_preference => 'تفضيلات الشريك';

  @override
  String get my_profile_gallery => 'معرض الصور';

  @override
  String get my_profile_report => 'إبلاغ';

  @override
  String get my_profile_reported => 'تم الإبلاغ';

  @override
  String get my_profile_ignore_user => 'تجاهل';

  @override
  String get public_profile_about_user => 'نبذة';

  @override
  String get public_profile_basic_info => 'المعلومات الأساسية';

  @override
  String get public_profile_contact_details => 'تغيير بريدك الإلكتروني';

  @override
  String get public_profile_edu_details => 'التفاصيل التعليمية';

  @override
  String get public_profile_physical_attri => 'السمات الجسدية';

  @override
  String get public_profile_Lang => 'اللغة';

  @override
  String get public_profile_your_lang => 'لغتك';

  @override
  String get public_profile_mother_tounge => 'اللغة الأم';

  @override
  String get public_profile_hobbies_n_interest => 'الهوايات والاهتمامات';

  @override
  String get public_profile_your_hobbies_n_interest => 'هواياتك واهتماماتك';

  @override
  String get manage_profile_hobbies => 'الهوايات';

  @override
  String get manage_profile_interests => 'الاهتمامات';

  @override
  String get manage_profile_music => 'الموسيقى';

  @override
  String get manage_profile_books => 'الكتب';

  @override
  String get manage_profile_movies => 'الأفلام';

  @override
  String get manage_profile_tv_shows => 'البرامج التلفزيونية';

  @override
  String get manage_profile_sports => 'الرياضة';

  @override
  String get manage_profile_fitness_activities => 'أنشطة اللياقة البدنية';

  @override
  String get manage_profile_cuisines => 'المطابخ';

  @override
  String get manage_profile_dress_styles => 'أساليب الملبس';

  @override
  String get public_profile_personal_attri_behavior => 'الموقف الشخصي والسلوك';

  @override
  String get public_profile_your_personal_attri_behavior =>
      'موقفك الشخصي وسلوكك';

  @override
  String get public_profile_residency_info => 'معلومات الإقامة';

  @override
  String get public_profile_your_residency_info => 'معلومات إقامتك';

  @override
  String get public_profile_your_introduction => 'تعريفك الشخصي';

  @override
  String get public_profile_birth_country => 'بلد الميلاد';

  @override
  String get public_profile_residency_country => 'بلد الإقامة';

  @override
  String get public_profile_growup_country => 'بلد النشأة';

  @override
  String get public_profile_immigration_status => 'حالة الهجرة';

  @override
  String get public_profile_spiritual_n_social => 'الخلفية الروحية والاجتماعية';

  @override
  String get public_profile_your_spiritual_n_social =>
      'خلفيتك الروحية والاجتماعية';

  @override
  String get manage_profile_religion => 'الديانة';

  @override
  String get manage_profile_caste => 'الطائفة';

  @override
  String get manage_profile_sub_caste => 'الطائفة الفرعية';

  @override
  String get manage_profile_ethnicity => 'العرق';

  @override
  String get manage_profile_personal_val => 'القيم الشخصية';

  @override
  String get manage_profile_family_val => 'القيم الأسرية';

  @override
  String get manage_profile_community_val => 'القيم المجتمعية';

  @override
  String get public_profile_life_style => 'نمط الحياة';

  @override
  String get public_profile_your_life_style => 'نمط حياتك';

  @override
  String get manage_profile_diet => 'النظام الغذائي';

  @override
  String get manage_profile_drink => 'المشروبات';

  @override
  String get manage_profile_smoke => 'التدخين';

  @override
  String get manage_profile_living_with => 'السكن مع';

  @override
  String get public_profile_Partner_expectation => 'توقعات الشريك';

  @override
  String get public_profile_your_Partner_expectation => 'توقعاتك من الشريك';

  @override
  String get public_profile_Education_info => 'المعلومات التعليمية';

  @override
  String get public_profile_Your_Education_info => 'معلوماتك التعليمية';

  @override
  String get manage_profile_physical_attri => 'سماتك الجسدية';

  @override
  String get public_profile_known_language => 'اللغات المعروفة';

  @override
  String get public_profile_affection => 'المودة';

  @override
  String get public_profile_humor => 'روح الدعابة';

  @override
  String get public_profile_political_view => 'الآراء السياسية';

  @override
  String get public_profile_religious_service => 'الخدمة الدينية';

  @override
  String get manage_profile_astronomic_info => 'المعلومات الفلكية';

  @override
  String get manage_profile_your_astronomic_info => 'معلوماتك الفلكية';

  @override
  String get manage_profile_sun_sign => 'برج الشمس';

  @override
  String get manage_profile_moon_sign => 'برج القمر';

  @override
  String get manage_profile_time_of_birth => 'وقت الميلاد';

  @override
  String get manage_profile_city_of_birth => 'مدينة الميلاد';

  @override
  String get manage_profile_permanent_address => 'العنوان الدائم';

  @override
  String get manage_profile_your_permanent_address => 'عنوانك الدائم';

  @override
  String get manage_profile_family_info => 'معلومات الأسرة';

  @override
  String get manage_profile_your_family_info => 'معلومات أسرتك';

  @override
  String get manage_profile_general_req => 'المتطلبات العامة';

  @override
  String get manage_profile_residence_country => 'بلد الإقامة';

  @override
  String get manage_profile_min_height => 'الحد الأدنى للطول (بالقدم)';

  @override
  String get manage_profile_max_weight => 'الحد الأقصى للوزن (بالكيلوجرام)';

  @override
  String get manage_profile_children_acceptable => 'قبول وجود أطفال';

  @override
  String get manage_profile_education => 'التعليم';

  @override
  String get manage_profile_profession => 'المهنة';

  @override
  String get manage_profile_smoking_acceptable => 'قبول التدخين';

  @override
  String get manage_profile_drinking_acceptable => 'قبول تناول الكحول';

  @override
  String get manage_profile_dieting_acceptable => 'قبول اتباع حمية غذائية';

  @override
  String get manage_profile_personal_value => 'القيم الشخصية';

  @override
  String get manage_profile_manglik => 'مانجليك';

  @override
  String get manage_profile_preferred_country => 'الدولة المفضلة';

  @override
  String get manage_profile_preferred_state => 'المنطقة المفضلة';

  @override
  String get manage_profile_family_value => 'القيم الأسرية';

  @override
  String get manage_profile_complexion => 'لون البشرة';

  @override
  String get public_profile_name => 'الاسم:';

  @override
  String get public_profile_religion => 'الديانة:';

  @override
  String get public_profile_age => 'العمر:';

  @override
  String get public_profile_first_lang => 'اللغة الأولى:';

  @override
  String get public_profile_children => 'عدد الأطفال:';

  @override
  String get public_profile_height => 'الطول:';

  @override
  String get public_profile_dob => 'تاريخ الميلاد:';

  @override
  String get public_profile_marital_status => 'الحالة الاجتماعية:';

  @override
  String get public_profile_country => 'الدولة';

  @override
  String get public_profile_state => 'المنطقة';

  @override
  String get public_profile_city => 'المدينة';

  @override
  String get public_profile_postal_code => 'الرمز البريدي';

  @override
  String get public_profile_contact_number => 'رقم الاتصال';

  @override
  String get public_profile_email => 'عنوان البريد الإلكتروني';

  @override
  String get public_profile_degree => 'الدرجة العلمية';

  @override
  String get public_profile_institution => 'المؤسسة التعليمية';

  @override
  String get public_profile_start => 'البداية';

  @override
  String get public_profile_end => 'النهاية';

  @override
  String get public_profile_designation => 'المسمى الوظيفي';

  @override
  String get public_profile_company => 'الشركة';

  @override
  String get public_profile_eye_color => 'لون العيون';

  @override
  String get public_profile_complexion => 'لون البشرة';

  @override
  String get public_profile_body_type => 'نوع الجسم';

  @override
  String get public_profile_disability => 'الإعاقة';

  @override
  String get public_profile_weight => 'الوزن';

  @override
  String get public_profile_hair_color => 'لون الشعر';

  @override
  String get public_profile_blood_group => 'فصيلة الدم';

  @override
  String get public_profile_body_art => 'زخارف الجسم';

  @override
  String get public_profile_general => 'عام';

  @override
  String get referral_screen => 'الإحالة';

  @override
  String get referral_earning_screen => 'أرباح الإحالة';

  @override
  String get referral_screen_referral_code => 'رمز الإحالة:';

  @override
  String get referral_screen_name => 'الاسم';

  @override
  String get referral_screen_date => 'التاريخ';

  @override
  String get referral_earning_screen_amount => 'المبلغ';

  @override
  String get referral_earnings_wallet => 'طلب سحب من المحفظة';

  @override
  String get wallet_screen => 'محفظتي';

  @override
  String get wallet_screen_my_wallet => 'رصيد المحفظة';

  @override
  String get wallet_screen_recharge_wallet => 'شحن المحفظة';

  @override
  String get wallet_screen_date => 'التاريخ';

  @override
  String get wallet_screen_amount => 'المبلغ';

  @override
  String get wallet_screen_details => 'التفاصيل';

  @override
  String get wallet_screen_status => 'الحالة';

  @override
  String get package_history => 'سجل الباقات';

  @override
  String get package_details => 'تفاصيل الباقة';

  @override
  String get package_history_code => 'الرمز';

  @override
  String get package_history_package => 'الباقة';

  @override
  String get package_history_payment_method => 'طريقة الدفع';

  @override
  String get package_history_amount => 'المبلغ';

  @override
  String get package_history_payment_status => 'حالة الدفع';

  @override
  String get package_history_purchase_date => 'تاريخ الشراء';

  @override
  String get support_ticket => 'تذاكر الدعم';

  @override
  String get support_ticket_create_ticket => 'إنشاء تذكرة';

  @override
  String get support_ticket_status => 'الحالة';

  @override
  String get support_ticket_subject => 'الموضوع';

  @override
  String get support_ticket_sub_category => 'الفئة الفرعية للموضوع';

  @override
  String get support_ticket_category => 'الفئة';

  @override
  String get support_ticket_new_reply => 'رد جديد';

  @override
  String get support_ticket_view => 'عرض';

  @override
  String get support_ticket_send => 'إرسال';

  @override
  String get support_ticket_details => 'التفاصيل';

  @override
  String get consultations => 'الاستشارات';

  @override
  String get consultation_book => 'حجز استشارة';

  @override
  String get consultation_my_bookings => 'استشاراتي';

  @override
  String get consultation_type => 'نوع الجلسة';

  @override
  String get consultation_text => 'نصي';

  @override
  String get consultation_audio => 'صوتي';

  @override
  String get consultation_video => 'فيديو';

  @override
  String get consultation_date => 'التاريخ';

  @override
  String get consultation_time => 'الوقت';

  @override
  String get consultation_problem => 'وصف المشكلة';

  @override
  String get consultation_status_pending => 'قيد الانتظار';

  @override
  String get consultation_status_approved => 'تمت الموافقة';

  @override
  String get consultation_status_in_progress => 'قيد التنفيذ';

  @override
  String get consultation_status_completed => 'مكتملة';

  @override
  String get consultation_status_cancelled => 'ملغية';

  @override
  String get consultation_rating => 'التقييم';

  @override
  String get consultation_review => 'المراجعة';

  @override
  String get consultation_send_message => 'إرسال رسالة';

  @override
  String get consultation_cancel => 'إلغاء الاستشارة';

  @override
  String get consultant_price => 'السعر';

  @override
  String get consultant_experience => 'الخبرة';

  @override
  String get consultant_verified => 'موثق';

  @override
  String get ignore_screen_ignore_members => 'الأعضاء المتجاهَلون';

  @override
  String get ignore_screen_remove => 'إزالة';

  @override
  String get my_shortlist_screen_appbar_title => 'قائمة المفضلة';

  @override
  String get my_interest_screen_appbar_title => 'اهتماماتي';

  @override
  String get my_interest_screen_request_interests => 'طلبات الاهتمام';

  @override
  String get interest_request_screen_appbar_title => 'طلبات الاهتمام';

  @override
  String get profile_picture_screen_appbar_title =>
      'طلبات مشاهدة صورة الملف الشخصي';

  @override
  String get gallery_picture_screen_appbar_title => 'طلبات مشاهدة صور المعرض';

  @override
  String get active_members_screen_appbar_title => 'الأعضاء النشطون';

  @override
  String get premium_plans_appbar_title => 'الخطط المميزة';

  @override
  String get premium_plans_choose_plan => 'اختر خطتك';

  @override
  String get premium_plans_choose_plan_sub => 'اختر إحدى باقاتنا حسب احتياجك.';

  @override
  String get premium_plans_express_interest => 'أبدِ اهتمامك';

  @override
  String get premium_plans_gallery_photo_upload => 'رفع صور المعرض';

  @override
  String get premium_plans_contact_info_view => 'مشاهدة معلومات الاتصال';

  @override
  String get premium_plans_show_profile_match => 'عرض تطابق الملفات التلقائي';

  @override
  String get premium_plans_days => 'أيام';

  @override
  String get happy_story_screen_appbar_title => 'القصص السعيدة';

  @override
  String get blogs_screen_appbar_title => 'جميع المدونات';

  @override
  String get blogs_screen_read_full_blogs => 'اقرأ المدونة كاملة';

  @override
  String get blog_details_screen_appbar_title => 'تفاصيل المدونة';

  @override
  String get gallery_1_screen_featured_photos => 'صور المعرض';

  @override
  String get gallery_1_screen_add_new_image => 'إضافة صورة جديدة';

  @override
  String get change_email_screen_appbar_title => 'تغيير بريدك الإلكتروني';

  @override
  String get deactivate =>
      'سيؤدي تعطيل حسابك إلى منعك من تنفيذ أي إجراءات. هل أنت متأكد من رغبتك في تعطيل حسابك؟';

  @override
  String get reactivate => 'هل تريد فعلاً إعادة تفعيل حسابك؟';

  @override
  String get delete_account => 'هل تريد فعلاً حذف حسابك؟';

  @override
  String get exit => 'هل تريد الخروج من التطبيق؟';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get happy_stories_details_appbar_title => 'القصص السعيدة';

  @override
  String get introduction => 'التعريف';

  @override
  String get happy_stories_form_appbar_title => 'إنشاء قصة سعيدة';

  @override
  String get happy_stories_form_sub_title => 'أضف قصتك';

  @override
  String get happy_stories_form_story_title => 'عنوان القصة';

  @override
  String get happy_stories_form_story_details => 'تفاصيل القصة';

  @override
  String get happy_stories_form_partner_name => 'اسم الشريك';

  @override
  String get happy_stories_form_photos => 'الصور';

  @override
  String get happy_stories_form_video_provider => 'مزود الفيديو';

  @override
  String get happy_stories_form_video_link => 'رابط الفيديو';

  @override
  String get happy_stories_form_warning_text =>
      'استخدم رابطاً صحيحاً دون معاملات إضافية. لا تستخدم روابط المشاركة المختصرة أو كود الإطار المضمّن.';

  @override
  String get save_change_btn_text => 'حفظ التغييرات';

  @override
  String get my_happy_stories_appbar_title => 'قصتي السعيدة';

  @override
  String get paypal_screen_title => 'الدفع عبر PayPal';

  @override
  String get instamojo_screen_title => 'الدفع عبر Instamojo';

  @override
  String get phonepe_screen_title => 'الدفع عبر PhonePe';

  @override
  String get stripe_screen_title => 'الدفع عبر Stripe';

  @override
  String get razorpay_screen_title => 'الدفع عبر Razorpay';

  @override
  String get paytm_screen_title => 'الدفع عبر Paytm';

  @override
  String get test => 'في السطر الأخير لن يكون هناك فاصلة في ملف arb';

  @override
  String get package_purchase => 'شراء باقة';

  @override
  String get please_update_your_package_des =>
      'أنت تستخدم الباقة المجانية، يرجى ترقية باقتك.';

  @override
  String get please_update_your_package => 'يرجى تحديث باقتك.';

  @override
  String get otp => 'رمز OTP';

  @override
  String get re_send_otp => 'إعادة إرسال OTP';

  @override
  String get or_logout => 'أو تسجيل الخروج';

  @override
  String get ok => 'حسناً';

  @override
  String get something_went_wrong => 'حدث خطأ ما!';

  @override
  String get info => 'معلومة!';

  @override
  String get contact_us => 'تواصل معنا';

  @override
  String get a => '';

  @override
  String get grid_my_wallet => 'محفظتي';

  @override
  String get grid_messages => 'الرسائل';

  @override
  String get grid_profile_match => 'تطابق الملف الشخصي';

  @override
  String get grid_notifications => 'الإشعارات';

  @override
  String get grid_my_interest => 'اهتماماتي';

  @override
  String get grid_profile_picture_requests => 'طلبات عرض صورة الملف';

  @override
  String get grid_my_shortlist => 'قائمتي المختصرة';

  @override
  String get grid_ignore_list => 'قائمة التجاهل';

  @override
  String get grid_my_happy_story => 'قصتي السعيدة';

  @override
  String get grid_blogs => 'المدونات';

  @override
  String get grid_support_ticket => 'تذكرة الدعم';

  @override
  String get grid_referral => 'الإحالة';

  @override
  String get grid_referral_earnings => 'أرباح الإحالة';

  @override
  String get grid_referral_wallet => 'محفظة الإحالة';

  @override
  String get menu_faq => 'الأسئلة الشائعة';

  @override
  String get menu_logout => 'تسجيل الخروج';

  @override
  String get menu_contact_us => 'تواصل معنا';

  @override
  String get menu_delete_account => 'حذف الحساب';

  @override
  String get menu_change_password => 'تغيير كلمة المرور';

  @override
  String get menu_deactivate_account => 'تعطيل الحساب';

  @override
  String get menu_reactivate_account => 'إعادة تفعيل الحساب';

  @override
  String get deactivated_account_message =>
      'حسابك معطّل. يرجى إعادة تفعيله لاستخدام هذه الميزة.';

  @override
  String get pp_about => 'نبذة عني';

  @override
  String pp_on_behalf(String name) {
    return 'بالنيابة عن $name';
  }

  @override
  String get pp_basic_information => 'المعلومات الأساسية';

  @override
  String get pp_contact_details => 'بيانات التواصل';

  @override
  String get pp_present_address => 'العنوان الحالي';

  @override
  String get pp_education_details => 'التفاصيل التعليمية';

  @override
  String get pp_career_details => 'التفاصيل المهنية';

  @override
  String get pp_physical_attributes => 'المواصفات الجسدية';

  @override
  String get pp_language => 'اللغات';

  @override
  String get pp_hobbies_interest => 'الهوايات والاهتمامات';

  @override
  String get pp_personal_attitude => 'الشخصية والسلوك';

  @override
  String get pp_residency_information => 'معلومات الإقامة';

  @override
  String get pp_spiritual_social => 'الخلفية الدينية والاجتماعية';

  @override
  String get pp_life_style => 'نمط الحياة';

  @override
  String get pp_astronomic_information => 'المعلومات الفلكية';

  @override
  String get pp_permanent_address => 'العنوان الدائم';

  @override
  String get pp_family_information => 'معلومات الأسرة';

  @override
  String get core_retry => 'إعادة المحاولة';

  @override
  String get core_try_again => 'حاول مرة أخرى';

  @override
  String get core_ok => 'حسناً';

  @override
  String get core_close => 'إغلاق';

  @override
  String get core_back => 'رجوع';

  @override
  String get core_next => 'التالي';

  @override
  String get core_save => 'حفظ';

  @override
  String get core_loading => 'جارٍ التحميل...';

  @override
  String get core_search => 'بحث';

  @override
  String get core_empty_title => 'لا يوجد شيء هنا بعد';

  @override
  String get core_error_title => 'حدث خطأ ما';

  @override
  String get core_no_internet =>
      'لا يوجد اتصال بالإنترنت، يرجى التحقق من الشبكة';

  @override
  String get core_server_error => 'حدث خطأ في الخادم، يرجى المحاولة لاحقاً';

  @override
  String get core_unauthorized =>
      'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجدداً';

  @override
  String get core_timeout_error =>
      'استغرق الطلب وقتاً طويلاً، يرجى المحاولة مرة أخرى';

  @override
  String get core_unknown_error => 'حدث خطأ غير متوقع، يرجى المحاولة لاحقاً';

  @override
  String get core_back_to_home => 'العودة للرئيسية';

  @override
  String get core_session_expired => 'انتهت الجلسة، يرجى تسجيل الدخول مجدداً';

  @override
  String get notifications_mark_all_read => 'تحديد الكل كمقروء';

  @override
  String get notifications_mark_all_read_success =>
      'تم تحديد جميع الإشعارات كمقروءة';

  @override
  String get notifications_no_more => 'لا توجد إشعارات أخرى';

  @override
  String get notifications_empty_title => 'لا توجد إشعارات بعد';

  @override
  String get notifications_empty_message => 'عندما يتفاعل معك أحدهم ستجده هنا';

  @override
  String get notifications_verify_required => 'يرجى توثيق حسابك لعرض الإشعارات';

  @override
  String get chat_list_empty_title => 'لا توجد محادثات بعد';

  @override
  String get chat_list_empty_message => 'ابدأ محادثة وستظهر هنا';

  @override
  String get chat_list_verify_required => 'يرجى توثيق حسابك لعرض رسائلك';

  @override
  String get chat_list_last_message_empty => 'لا توجد رسائل بعد';

  @override
  String get chat_list_unread_messages => 'رسائل غير مقروءة';

  @override
  String get splash_brand_mark => 'وفاق';

  @override
  String get splash_brand_latin => 'WEFAQ';

  @override
  String get splash_tagline => 'بداية جادّة لحياة مشتركة';

  @override
  String get wf_nav_discover => 'اكتشف';

  @override
  String get wf_nav_likes => 'الإعجابات';

  @override
  String get wf_nav_chats => 'المحادثات';

  @override
  String get wf_nav_stories => 'قصص النجاح';

  @override
  String get wf_nav_account => 'حسابي';

  @override
  String get wf_skip => 'تخطي';

  @override
  String get wf_next => 'التالي';

  @override
  String get wf_back => 'رجوع';

  @override
  String get wf_save => 'حفظ';

  @override
  String get wf_cancel => 'إلغاء';

  @override
  String get wf_continue => 'متابعة';

  @override
  String get wf_retry => 'حاول مرة أخرى';

  @override
  String get wf_start_journey => 'ابدأ رحلتك';

  @override
  String get wf_get_started => 'ابدأ الآن';

  @override
  String get wf_verified => 'موثّق';

  @override
  String get wf_unverified => 'غير موثّق';

  @override
  String get wf_free_membership => 'عضوية مجانية';

  @override
  String get wf_free_plan => 'مجاني';

  @override
  String get wf_new => 'جديد';

  @override
  String get wf_active_now => 'نشط الآن';

  @override
  String get wf_protected_photo => 'صورة محمية';

  @override
  String get wf_view_profile => 'عرض الملف';

  @override
  String get wf_search => 'بحث';

  @override
  String get wf_close => 'إغلاق';

  @override
  String get wf_onb_connection_title => 'شريك حياة يشاركك قيمك';

  @override
  String get wf_onb_connection_body =>
      'اكتشف أشخاصًا جادّين في الزواج، وابدأ رحلة التعارف على أسس من التفاهم والاحترام.';

  @override
  String get wf_onb_privacy_title => 'خصوصيتك أولويتنا';

  @override
  String get wf_onb_privacy_body =>
      'تحكّم في ظهور صورك ومعلوماتك، وحدّد من يمكنه التواصل معك بكل راحة وثقة.';

  @override
  String get wf_onb_marriage_title => 'خطوة جادّة نحو الزواج';

  @override
  String get wf_onb_marriage_body =>
      'تعارف هادف، وخطوات واضحة، مع إمكانية إشراك الأسرة في الوقت المناسب.';

  @override
  String get wf_landing_title => 'أهلًا بك في وفاق';

  @override
  String get wf_landing_subtitle => 'رحلتك نحو ارتباط جاد تبدأ من هنا';

  @override
  String get wf_create_account => 'إنشاء حساب';

  @override
  String get wf_sign_in => 'تسجيل الدخول';

  @override
  String get wf_sign_up => 'إنشاء حساب';

  @override
  String get wf_browse_app => 'استعراض التطبيق';

  @override
  String get wf_demo_only => 'للعرض التجريبي فقط';

  @override
  String get wf_terms_consent => 'بمتابعتك، أنت توافق على الشروط و الخصوصية';

  @override
  String get wf_login_title => 'مرحباً بعودتك';

  @override
  String get wf_login_subtitle => 'سجّلي الدخول لمتابعة رحلتك بثقة.';

  @override
  String get wf_email_or_phone => 'البريد الإلكتروني/ رقم الجوال';

  @override
  String get wf_email => 'البريد الإلكتروني';

  @override
  String get wf_email_hint => 'name@example.com';

  @override
  String get wf_password => 'كلمة المرور';

  @override
  String get wf_forgot_password => 'نسيت كلمة المرور؟';

  @override
  String get wf_or_continue_with => 'أو المتابعة باستخدام';

  @override
  String get wf_no_account => 'ليس لديك حساب؟';

  @override
  String get wf_forgot_title => 'استعادة كلمة المرور';

  @override
  String get wf_forgot_subtitle =>
      'أدخلي بريدك الإلكتروني وسنرسل لك رمزاً آمناً لاستعادة حسابك.';

  @override
  String get wf_send_reset_code => 'إرسال رمز الاستعادة';

  @override
  String get wf_back_to_login => 'العودة إلى تسجيل الدخول';

  @override
  String get wf_discover_subtitle => 'قد يكون وفاقك أقرب مما تتوقعين';

  @override
  String get wf_latest => 'الأحدث';

  @override
  String get wf_saved_search => 'البحث المحفوظ';

  @override
  String get wf_favorites => 'المفضلة';

  @override
  String get wf_not_suitable => 'غير مناسب';

  @override
  String get wf_suitable => 'مناسب لي';

  @override
  String get wf_nationality => 'الجنسية';

  @override
  String get wf_religion => 'الديانة';

  @override
  String get wf_marital_status => 'الحالة الاجتماعية';

  @override
  String get wf_new_members => 'أعضاء جدد';

  @override
  String get wf_no_profiles => 'لا توجد ملفات جديدة الآن';

  @override
  String get wf_single => 'أعزب';

  @override
  String get wf_married => 'متزوج';

  @override
  String get wf_divorced => 'مطلق';

  @override
  String get wf_widowed => 'أرمل';

  @override
  String get wf_muslim => 'مسلم';

  @override
  String get wf_likes_title => 'أشخاص مهتمون بك';

  @override
  String get wf_likes_subtitle => 'نُظهر فقط من تتوافق نواياهم وتفضيلاتهم معك';

  @override
  String get wf_liked_me => 'من أعجب بي';

  @override
  String get wf_viewed_me => 'من شاهد ملفي';

  @override
  String get wf_wefaq_plus => 'وفاق بلس';

  @override
  String get wf_wefaq_plus_desc =>
      'شاهد من أبدى اهتمامه بك واحصل على خيارات بحث أوسع.';

  @override
  String get wf_express_interest => 'إبداء اهتمام';

  @override
  String get wf_interested_in_you => 'أبدى اهتمامًا بك';

  @override
  String get wf_reject => 'رفض';

  @override
  String get wf_accept => 'قبول';

  @override
  String get wf_safe_space_title => 'مساحة آمنة للتعارف الجاد';

  @override
  String get wf_safe_space_body => 'يمكنك إخفاء ملفك أو حظر أي حساب في أي وقت.';

  @override
  String get wf_chats_title => 'محادثاتك';

  @override
  String get wf_chats_subtitle => 'تواصلي باحترام ووضوح';

  @override
  String get wf_search_chats => 'ابحث في المحادثات';

  @override
  String get wf_typing => 'يكتب الآن...';

  @override
  String get wf_yesterday => 'أمس';

  @override
  String get wf_start_conversation => 'ابدئي حواراً هادفاً';

  @override
  String get wf_chats_locked => 'المحادثات متاحة بعد الاهتمام المتبادل.';

  @override
  String get wf_stories_title => 'قصص النجاح';

  @override
  String get wf_stories_subtitle =>
      'نماذج تجريبية لرحلات بدأت بالوضوح والاحترام';

  @override
  String get wf_stories_disclaimer =>
      'جميع القصص أدناه محتوى تجريبي وليست شهادات حقيقية.';

  @override
  String get wf_read_full_story => 'اقرأ القصة كاملة';

  @override
  String get wf_account_title => 'ملفي الشخصي';

  @override
  String get wf_account_subtitle => 'بيانات واضحة، فرص أكثر توافقًا';

  @override
  String get wf_tab_profile => 'ملفي';

  @override
  String get wf_tab_packages => 'الباقات';

  @override
  String get wf_tab_notifications => 'التنبيهات';

  @override
  String get wf_tab_settings => 'الإعدادات';

  @override
  String get wf_stat_likes => 'إعجابات';

  @override
  String get wf_stat_views => 'مشاهدة';

  @override
  String get wf_stat_completion => 'اكتمال الملف';

  @override
  String get wf_complete_profile_title => 'أكملي ملفك لفرص أفضل';

  @override
  String get wf_complete_profile_body => 'أضيفي نبذة عن رؤيتك للحياة الزوجية.';

  @override
  String get wf_free_membership_desc => 'افتحي الرسائل والبحث المتقدم والمزيد.';

  @override
  String get wf_services_title => 'خدمات وفاق المميزة';

  @override
  String get wf_services_subtitle =>
      'خدمات إضافية تساعدك في رحلة البحث عن شريك الحياة';

  @override
  String get wf_service_vip => 'خدمة الخاطبة VIP';

  @override
  String get wf_service_vip_desc => 'مساعدة شخصية للبحث عن شريك مناسب';

  @override
  String get wf_service_boost => 'تعزيز الظهور المميز';

  @override
  String get wf_service_boost_desc => 'عزّز ظهور ملفك في دولة أو أكثر';

  @override
  String get wf_edit_profile => 'تعديل الملف';

  @override
  String get wf_notifications_title => 'مركز التنبيهات';

  @override
  String get wf_notifications_subtitle => 'كل ما يهمك، دون إزعاج';

  @override
  String get wf_all => 'الكل';

  @override
  String get wf_unread => 'غير المقروءة';

  @override
  String get wf_mark_all_read => 'تحديد الكل كمقروء';

  @override
  String get wf_notif_prefs => 'تفضيلات التنبيهات';

  @override
  String get wf_notif_matches => 'توافقات وإعجابات جديدة';

  @override
  String get wf_notif_messages => 'الرسائل والاهتمامات';

  @override
  String get wf_notif_views => 'مشاهدات الملف';

  @override
  String get wf_notif_safety => 'نصائح الأمان والتوافق';

  @override
  String get wf_notif_weekly => 'ملخص أسبوعي بالبريد';

  @override
  String get wf_packages_title => 'العضوية والباقات';

  @override
  String get wf_packages_subtitle => 'اختاري التجربة المناسبة لرحلتك';

  @override
  String get wf_monthly => 'شهري';

  @override
  String get wf_yearly => 'سنوي';

  @override
  String get wf_save_25 => 'وفر ٢٥٪';

  @override
  String get wf_current_plan => 'باقتك الحالية';

  @override
  String get wf_premium => 'بريميوم';

  @override
  String get wf_vip => 'VIP';

  @override
  String get wf_choose_premium => 'اختيار بريميوم';

  @override
  String get wf_choose_vip => 'اختيار VIP';

  @override
  String get wf_most_chosen => 'الأكثر اختياراً';

  @override
  String get wf_invoice_history => 'عرض سجل الفواتير';

  @override
  String get wf_secure_payment => 'دفع آمن ويمكنك الإلغاء في أي وقت.';

  @override
  String get wf_per_month => '/ شهر';

  @override
  String get wf_invoices_title => 'سجل الفواتير';

  @override
  String get wf_invoices_subtitle => 'جميع مدفوعاتك في مكان واحد';

  @override
  String get wf_back_to_packages => 'العودة إلى الباقات';

  @override
  String get wf_total_paid => 'إجمالي المدفوعات';

  @override
  String get wf_paid => 'مدفوعة';

  @override
  String get wf_failed => 'فشلت';

  @override
  String get wf_invoice_help => 'تحتاجين مساعدة في دفعة؟ تواصلي مع الدعم.';

  @override
  String get wf_no_invoices => 'لا توجد فواتير بعد';

  @override
  String get wf_settings_title => 'الإعدادات';

  @override
  String get wf_settings_subtitle => 'الأمان والخصوصية والتحكم';

  @override
  String get wf_preferences => 'التفضيلات';

  @override
  String get wf_language => 'اللغة';

  @override
  String get wf_arabic => 'العربية';

  @override
  String get wf_dark_mode => 'المظهر الداكن';

  @override
  String get wf_account_security => 'الحساب والأمان';

  @override
  String get wf_account_data => 'بيانات الحساب';

  @override
  String get wf_devices_sessions => 'الأجهزة والجلسات';

  @override
  String get wf_devices_two => 'جهازان';

  @override
  String get wf_change_password => 'تغيير كلمة المرور';

  @override
  String get wf_about_wefaq => 'حول وفاق';

  @override
  String get wf_explore_features => 'اكتشف مميزات وفاق';

  @override
  String get wf_help_support => 'المساعدة والدعم';

  @override
  String get wf_invite_friends => 'دعوة الأصدقاء';

  @override
  String get wf_rate_app => 'تقييم التطبيق';

  @override
  String get wf_privacy_policy => 'سياسة الخصوصية';

  @override
  String get wf_terms => 'الشروط والأحكام';

  @override
  String get wf_logout => 'تسجيل الخروج';

  @override
  String get wf_account_secured => 'حسابك موثّق ومحمي بالمصادقة الثنائية.';

  @override
  String get wf_delete_account => 'حذف حسابي';

  @override
  String get wf_support_title => 'المساعدة والدعم';

  @override
  String get wf_support_agent => 'دعم وفاق';

  @override
  String get wf_support_welcome =>
      'أهلًا بك في دعم وفاق، اكتب استفسارك وسيتواصل معك فريق الدعم في أقرب وقت.';

  @override
  String get wf_message_hint => 'اكتب رسالتك...';

  @override
  String get wf_support_demo =>
      'محادثة تجريبية فقط — لا يتم إرسال رسائل حقيقية.';

  @override
  String wf_greeting(String name) {
    return 'مساء الخير، $name';
  }

  @override
  String wf_match_percent(String value) {
    return '$value% توافق';
  }

  @override
  String wf_name_age(String name, String age) {
    return '$name، $age';
  }

  @override
  String wf_distance_km(String km) {
    return 'يبعد عنك $km كم';
  }

  @override
  String wf_likes_quota(String remaining, String total) {
    return 'متبقي $remaining من $total إعجابات اليوم';
  }

  @override
  String wf_price(String price) {
    return '$price ر.س';
  }

  @override
  String wf_story_place_year(String place, String year) {
    return '$place · $year';
  }

  @override
  String wf_unread_count(String count) {
    return '$count جديد';
  }

  @override
  String get wf_request_photo => 'طلب إظهار الصورة';

  @override
  String get wf_strong_match => 'توافق قوي';

  @override
  String get wf_match_basis => 'بناءً على القيم ونمط الحياة والأهداف';

  @override
  String get wf_values => 'القيم';

  @override
  String get wf_lifestyle => 'نمط الحياة';

  @override
  String get wf_marriage_goals => 'أهداف الزواج';

  @override
  String get wf_about => 'نبذة';

  @override
  String get wf_demo_bio =>
      'أؤمن أن المودة تبدأ بالوضوح والاحترام، والعائلة جزء أساسي من الطريق.';

  @override
  String get wf_photo_requested => 'تم إرسال طلب إظهار الصورة';

  @override
  String get wf_saved => 'تم الحفظ';

  @override
  String get wf_more => 'المزيد';

  @override
  String get wf_report => 'إبلاغ';

  @override
  String get wf_block => 'حظر';

  @override
  String get wf_notification_match => 'لديك توافق جديد بنسبة ٩٤٪';

  @override
  String get wf_notification_like => 'شخص جديد أبدى اهتمامه بملفك';

  @override
  String get wf_notification_photo => 'تم قبول طلب إظهار الصورة';

  @override
  String get wf_notification_safety => 'نصيحة أمان: أبقي التواصل داخل وفاق';

  @override
  String get wf_time_12m => 'منذ ١٢ دقيقة';

  @override
  String get wf_time_1h => 'منذ ساعة';

  @override
  String get wf_time_2d => 'منذ يومين';

  @override
  String get wf_feat_likes_5 => '٥ إعجابات يومياً';

  @override
  String get wf_feat_basic_search => 'بحث أساسي';

  @override
  String get wf_feat_no_messages => 'بدون رسائل';

  @override
  String get wf_feat_likes_50 => '٥٠ إعجاباً يومياً';

  @override
  String get wf_feat_messages => 'الرسائل';

  @override
  String get wf_feat_advanced_search => 'بحث متقدم';

  @override
  String get wf_feat_views_likes => 'من شاهدني أو أعجب بي';

  @override
  String get wf_feat_compat_score => 'درجة التوافق';

  @override
  String get wf_feat_incognito => 'التصفح الخفي';

  @override
  String get wf_feat_unlimited_likes => 'إعجابات غير محدودة';

  @override
  String get wf_feat_priority_search => 'أولوية في البحث';

  @override
  String get wf_feat_vip_badge => 'شارة VIP';

  @override
  String get wf_feat_priority_support => 'دعم ذو أولوية';

  @override
  String get wf_feat_consult_discount => 'خصم على الاستشارات';

  @override
  String get wf_feat_analytics => 'تحليلات مفصلة';

  @override
  String get wf_feat_match_expert => 'خبير توافق شخصي';

  @override
  String get wf_invoice_count => 'فاتورتان مدفوعتان';

  @override
  String get wf_story_1_title => 'نورة وعبدالله';

  @override
  String get wf_story_1_body =>
      'بدأ التعارف بقيم مشتركة وحديث واضح عن الأسرة والمستقبل.';

  @override
  String get wf_story_2_title => 'ريم وعمر';

  @override
  String get wf_story_2_body =>
      'جمعتهما الجدية في الزواج وتقدير الحوار الهادئ والصريح.';

  @override
  String get wf_story_3_title => 'سارة ويوسف';

  @override
  String get wf_story_3_body =>
      'تحوّل توافقهما في القيم إلى رحلة تعارف محترمة وواضحة.';

  @override
  String get wf_chat_opening => 'أهلاً سارة، سررت بالتوافق معك';

  @override
  String get wf_chat_thanks => 'شكراً على صراحتك ووضوحك';

  @override
  String get wf_support_message_1 => 'مرحبًا، لدي استفسار عن إعدادات الخصوصية.';

  @override
  String get wf_support_message_2 => 'بالتأكيد، اكتب تفاصيل استفسارك وسنساعدك.';

  @override
  String get wf_demo_content => 'محتوى تجريبي';

  @override
  String get wf_coming_soon => 'قريباً';

  @override
  String get wf_learn_more => 'اعرف المزيد';

  @override
  String get wf_under_review => 'قيد المراجعة';

  @override
  String get wf_current_membership => 'عضويتك الحالية';

  @override
  String get wf_account_info_photos => 'معلوماتي وصوري';

  @override
  String get wf_preview_profile => 'معاينة ملفي';

  @override
  String get wf_invoices_payments => 'الفواتير والمدفوعات';

  @override
  String get wf_service_offline => 'خدمة الظهور أوفلاين';

  @override
  String get wf_service_offline_desc => 'استخدم التطبيق دون إظهار حالة اتصالك';

  @override
  String get wf_saudi => 'السعودية';

  @override
  String get wf_uae => 'الإمارات';

  @override
  String get wf_jordan => 'الأردن';

  @override
  String get wf_price_unit => 'ر.س / شهر';

  @override
  String get wf_download_invoice => 'تحميل الفاتورة';

  @override
  String get wf_invoice_downloaded => 'تم تحميل الفاتورة';

  @override
  String get wf_view_all => 'عرض الكل';

  @override
  String get wf_account_review_note => 'حسابك موثّق ومحمي بالمصادقة الثنائية.';

  @override
  String get wf_english => 'الإنجليزية';

  @override
  String get wf_riyadh => 'الرياض';

  @override
  String get wf_interior_designer => 'مصممة داخلية';

  @override
  String get wf_chat_message_hint => 'اكتب رسالتك هنا…';

  @override
  String get wf_chat_no_messages => 'لا توجد رسائل بعد';

  @override
  String get wf_chat_no_messages_desc => 'ابدأ الحديث بسلام واحترام.';

  @override
  String get wf_chat_view_profile => 'عرض الملف';

  @override
  String get wf_chat_send => 'إرسال الرسالة';

  @override
  String get wf_greeting_plain => 'مساء الخير';

  @override
  String get wf_guest_member => 'عضو وفاق';

  @override
  String get wf_male => 'ذكر';

  @override
  String get wf_female => 'أنثى';

  @override
  String get wf_select_date => 'اختر التاريخ';

  @override
  String get wf_first_name_hint => 'مثال: محمد';

  @override
  String get wf_last_name_hint => 'مثال: العتيبي';

  @override
  String get wf_email_label => 'البريد الإلكتروني';

  @override
  String get wf_phone_label => 'رقم الجوال';

  @override
  String get wf_verification_code_hint => 'أدخل رمز التحقق';
}
