// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @common_screen_8_or_more_char.
  ///
  /// In en, this message translates to:
  /// **'Use 8 or more character'**
  String get common_screen_8_or_more_char;

  /// No description provided for @common_screen_confim_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get common_screen_confim_password;

  /// No description provided for @common_email_or_phone.
  ///
  /// In en, this message translates to:
  /// **'Email or Phone'**
  String get common_email_or_phone;

  /// No description provided for @common_password_text.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get common_password_text;

  /// No description provided for @common_active_members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get common_active_members;

  /// No description provided for @common_active_explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get common_active_explore;

  /// No description provided for @common_active_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get common_active_account;

  /// No description provided for @common_active_chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get common_active_chat;

  /// No description provided for @common_get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get common_get_started;

  /// No description provided for @common_screen_member_id.
  ///
  /// In en, this message translates to:
  /// **'Member ID: '**
  String get common_screen_member_id;

  /// No description provided for @common_screen_blogs.
  ///
  /// In en, this message translates to:
  /// **'Blogs'**
  String get common_screen_blogs;

  /// No description provided for @common_screen_use_email.
  ///
  /// In en, this message translates to:
  /// **'Use email instead'**
  String get common_screen_use_email;

  /// No description provided for @common_screen_use_phone.
  ///
  /// In en, this message translates to:
  /// **'Use phone instead'**
  String get common_screen_use_phone;

  /// No description provided for @common_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get common_confirm;

  /// No description provided for @common_purchase.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get common_purchase;

  /// No description provided for @common_login_first.
  ///
  /// In en, this message translates to:
  /// **'Please Login First'**
  String get common_login_first;

  /// No description provided for @common_no_data.
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get common_no_data;

  /// No description provided for @common_report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get common_report;

  /// No description provided for @common_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get common_cancel;

  /// No description provided for @common_report_reason.
  ///
  /// In en, this message translates to:
  /// **'Report Reason *'**
  String get common_report_reason;

  /// No description provided for @common_report_member.
  ///
  /// In en, this message translates to:
  /// **'Report Member'**
  String get common_report_member;

  /// No description provided for @common_shortlist.
  ///
  /// In en, this message translates to:
  /// **'Shortlist'**
  String get common_shortlist;

  /// No description provided for @common_shortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get common_shortlisted;

  /// No description provided for @public_profile.
  ///
  /// In en, this message translates to:
  /// **'Matched '**
  String get public_profile;

  /// No description provided for @home_screen_full_profile.
  ///
  /// In en, this message translates to:
  /// **'Full Profile'**
  String get home_screen_full_profile;

  /// No description provided for @view_more.
  ///
  /// In en, this message translates to:
  /// **'View more'**
  String get view_more;

  /// No description provided for @checkout_screen_checkout.
  ///
  /// In en, this message translates to:
  /// **'CHECKOUT'**
  String get checkout_screen_checkout;

  /// No description provided for @login_screen_email_helper_text.
  ///
  /// In en, this message translates to:
  /// **'Use country code before number'**
  String get login_screen_email_helper_text;

  /// No description provided for @login_text_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Enter your login credentials'**
  String get login_text_sub_title;

  /// No description provided for @login_screen_if_have_account.
  ///
  /// In en, this message translates to:
  /// **'Do not have an account?'**
  String get login_screen_if_have_account;

  /// No description provided for @login_text_title.
  ///
  /// In en, this message translates to:
  /// **'Login to your account'**
  String get login_text_title;

  /// No description provided for @login_screen_forget_password.
  ///
  /// In en, this message translates to:
  /// **'Forget Password ?'**
  String get login_screen_forget_password;

  /// No description provided for @login_screen_or_signup.
  ///
  /// In en, this message translates to:
  /// **'or, Login with'**
  String get login_screen_or_signup;

  /// No description provided for @login_screen_signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get login_screen_signup;

  /// No description provided for @login_button_text.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_button_text;

  /// No description provided for @forget_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address or phone number\n to recover your password'**
  String get forget_screen_subtitle;

  /// No description provided for @forget_screen_use_email_instead.
  ///
  /// In en, this message translates to:
  /// **'Use Email instead'**
  String get forget_screen_use_email_instead;

  /// No description provided for @forget_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Forget Password!'**
  String get forget_screen_title;

  /// No description provided for @forget_screen_or_back_to.
  ///
  /// In en, this message translates to:
  /// **'Or, back to'**
  String get forget_screen_or_back_to;

  /// No description provided for @forget_screen_send_code.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get forget_screen_send_code;

  /// No description provided for @forget_screen_login.
  ///
  /// In en, this message translates to:
  /// **'login'**
  String get forget_screen_login;

  /// No description provided for @auth_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get auth_email_label;

  /// No description provided for @auth_phone_label.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get auth_phone_label;

  /// No description provided for @auth_email_hint.
  ///
  /// In en, this message translates to:
  /// **'johndoe@example.com'**
  String get auth_email_hint;

  /// No description provided for @auth_phone_hint.
  ///
  /// In en, this message translates to:
  /// **'+966 5X XXX XXXX'**
  String get auth_phone_hint;

  /// No description provided for @auth_email_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get auth_email_required;

  /// No description provided for @auth_email_invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get auth_email_invalid;

  /// No description provided for @auth_phone_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get auth_phone_required;

  /// No description provided for @auth_phone_invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get auth_phone_invalid;

  /// No description provided for @auth_otp_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code'**
  String get auth_otp_required;

  /// No description provided for @auth_otp_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get auth_otp_invalid;

  /// No description provided for @auth_password_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get auth_password_required;

  /// No description provided for @auth_confirm_password_required.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get auth_confirm_password_required;

  /// No description provided for @auth_passwords_do_not_match.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get auth_passwords_do_not_match;

  /// No description provided for @auth_code_sent.
  ///
  /// In en, this message translates to:
  /// **'Verification code sent successfully'**
  String get auth_code_sent;

  /// No description provided for @auth_reset_success.
  ///
  /// In en, this message translates to:
  /// **'Your password has been reset successfully'**
  String get auth_reset_success;

  /// No description provided for @auth_didnt_receive_code.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code?'**
  String get auth_didnt_receive_code;

  /// No description provided for @auth_resend_in.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String auth_resend_in(int seconds);

  /// No description provided for @signup_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill out the form to get started'**
  String get signup_screen_subtitle;

  /// No description provided for @signup_screen_already_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account'**
  String get signup_screen_already_account;

  /// No description provided for @signup_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signup_screen_title;

  /// No description provided for @signup_screen_use_phone_instead.
  ///
  /// In en, this message translates to:
  /// **'Use phone instead'**
  String get signup_screen_use_phone_instead;

  /// No description provided for @signup_screen_join_with.
  ///
  /// In en, this message translates to:
  /// **'or, join with'**
  String get signup_screen_join_with;

  /// No description provided for @signup_screen_dob.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get signup_screen_dob;

  /// No description provided for @signup_screen_first_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get signup_screen_first_name;

  /// No description provided for @signup_screen_last_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get signup_screen_last_name;

  /// No description provided for @signup_screen_onbehalf.
  ///
  /// In en, this message translates to:
  /// **'On behalf'**
  String get signup_screen_onbehalf;

  /// No description provided for @signup_screen_button_text_signup.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signup_screen_button_text_signup;

  /// No description provided for @signup_screen_gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get signup_screen_gender;

  /// No description provided for @signup_screen_login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get signup_screen_login;

  /// No description provided for @signup_screen_terms_part2.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions '**
  String get signup_screen_terms_part2;

  /// No description provided for @signup_screen_terms_part1.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get signup_screen_terms_part1;

  /// No description provided for @signup_screen_terms_part4.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy '**
  String get signup_screen_terms_part4;

  /// No description provided for @signup_screen_terms_part3.
  ///
  /// In en, this message translates to:
  /// **'& '**
  String get signup_screen_terms_part3;

  /// No description provided for @signup_screen_refer_code.
  ///
  /// In en, this message translates to:
  /// **'Refer Code'**
  String get signup_screen_refer_code;

  /// No description provided for @new_password_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get new_password_screen_subtitle;

  /// No description provided for @new_password_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get new_password_screen_title;

  /// No description provided for @verify_screen_btn_text.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify_screen_btn_text;

  /// No description provided for @verify_now.
  ///
  /// In en, this message translates to:
  /// **'Verify Now'**
  String get verify_now;

  /// No description provided for @not_verified.
  ///
  /// In en, this message translates to:
  /// **'Not Verified'**
  String get not_verified;

  /// No description provided for @verify_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verify_screen_title;

  /// No description provided for @verify_screen_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Enter the code we send you'**
  String get verify_screen_sub_title;

  /// No description provided for @search_screen_title.
  ///
  /// In en, this message translates to:
  /// **'SEARCH'**
  String get search_screen_title;

  /// No description provided for @show_search.
  ///
  /// In en, this message translates to:
  /// **'All ACTIVE MEMBERS'**
  String get show_search;

  /// No description provided for @search_secreen_age_from.
  ///
  /// In en, this message translates to:
  /// **'Age from'**
  String get search_secreen_age_from;

  /// No description provided for @search_screen_to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get search_screen_to;

  /// No description provided for @search_screen_religion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get search_screen_religion;

  /// No description provided for @search_screen_mother_tongue.
  ///
  /// In en, this message translates to:
  /// **'Mother Tongue'**
  String get search_screen_mother_tongue;

  /// No description provided for @advanced_search_secreen_age_from.
  ///
  /// In en, this message translates to:
  /// **'Age from'**
  String get advanced_search_secreen_age_from;

  /// No description provided for @advanced_search_screen_to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get advanced_search_screen_to;

  /// No description provided for @advanced_search_screen_marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital Status'**
  String get advanced_search_screen_marital_status;

  /// No description provided for @advanced_search_screen_caste.
  ///
  /// In en, this message translates to:
  /// **'Caste'**
  String get advanced_search_screen_caste;

  /// No description provided for @advanced_search_screen_sub_caste.
  ///
  /// In en, this message translates to:
  /// **'Sub Caste'**
  String get advanced_search_screen_sub_caste;

  /// No description provided for @advanced_search_screen_profession.
  ///
  /// In en, this message translates to:
  /// **'Profession'**
  String get advanced_search_screen_profession;

  /// No description provided for @advanced_search_screen_country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get advanced_search_screen_country;

  /// No description provided for @advanced_search_screen_state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get advanced_search_screen_state;

  /// No description provided for @advanced_search_screen_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get advanced_search_screen_city;

  /// No description provided for @advanced_search_screen_min_height.
  ///
  /// In en, this message translates to:
  /// **'Min Height'**
  String get advanced_search_screen_min_height;

  /// No description provided for @advanced_search_screen_max_height.
  ///
  /// In en, this message translates to:
  /// **'Max Height'**
  String get advanced_search_screen_max_height;

  /// No description provided for @advanced_search_screen_member_type.
  ///
  /// In en, this message translates to:
  /// **'Member Type'**
  String get advanced_search_screen_member_type;

  /// No description provided for @advanced_search_screen_btn_text.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get advanced_search_screen_btn_text;

  /// No description provided for @advanced_search_screen_premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get advanced_search_screen_premium;

  /// No description provided for @advanced_search_screen_free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get advanced_search_screen_free;

  /// No description provided for @advanced_search_screen_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get advanced_search_screen_all;

  /// No description provided for @common_advanced_search_switch.
  ///
  /// In en, this message translates to:
  /// **'Switch to Advanced Search'**
  String get common_advanced_search_switch;

  /// No description provided for @common_basic_search_switch.
  ///
  /// In en, this message translates to:
  /// **'Switch to Basic Search'**
  String get common_basic_search_switch;

  /// No description provided for @profile_screen_public_profile.
  ///
  /// In en, this message translates to:
  /// **'Public Profile'**
  String get profile_screen_public_profile;

  /// No description provided for @profile_screen_manage_profile.
  ///
  /// In en, this message translates to:
  /// **'Manage Profile'**
  String get profile_screen_manage_profile;

  /// No description provided for @profile_screen_gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get profile_screen_gallery;

  /// No description provided for @profile_screen_r_interest.
  ///
  /// In en, this message translates to:
  /// **'Remaining Interest'**
  String get profile_screen_r_interest;

  /// No description provided for @profile_screen_r_contact_view.
  ///
  /// In en, this message translates to:
  /// **'Remaining Contact View'**
  String get profile_screen_r_contact_view;

  /// No description provided for @profile_screen_r_gallery_image_upload.
  ///
  /// In en, this message translates to:
  /// **'Remaining Gallery Image'**
  String get profile_screen_r_gallery_image_upload;

  /// No description provided for @profile_screen_r_profile_image_view.
  ///
  /// In en, this message translates to:
  /// **'Remaining Profile \nImage View'**
  String get profile_screen_r_profile_image_view;

  /// No description provided for @profile_screen_r_gallery_image_view.
  ///
  /// In en, this message translates to:
  /// **'Remaining Gallery \nImage View'**
  String get profile_screen_r_gallery_image_view;

  /// No description provided for @profile_screen_my_wallet.
  ///
  /// In en, this message translates to:
  /// **'My Wallet'**
  String get profile_screen_my_wallet;

  /// No description provided for @profile_screen_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get profile_screen_messages;

  /// No description provided for @profile_screen_profile_match.
  ///
  /// In en, this message translates to:
  /// **'Profile Match'**
  String get profile_screen_profile_match;

  /// No description provided for @profile_screen_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profile_screen_notifications;

  /// No description provided for @profile_screen_my_interest.
  ///
  /// In en, this message translates to:
  /// **'My Interest'**
  String get profile_screen_my_interest;

  /// No description provided for @profile_screen_ignore_users.
  ///
  /// In en, this message translates to:
  /// **'Ignore users'**
  String get profile_screen_ignore_users;

  /// No description provided for @profile_screen_happy_stories.
  ///
  /// In en, this message translates to:
  /// **'Happy Story'**
  String get profile_screen_happy_stories;

  /// No description provided for @profile_screen_support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get profile_screen_support;

  /// No description provided for @profile_screen_package.
  ///
  /// In en, this message translates to:
  /// **'Package '**
  String get profile_screen_package;

  /// No description provided for @profile_screen_upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Package'**
  String get profile_screen_upgrade;

  /// No description provided for @profile_screen_expire_on.
  ///
  /// In en, this message translates to:
  /// **'Expire on: '**
  String get profile_screen_expire_on;

  /// No description provided for @profile_screen_package_details.
  ///
  /// In en, this message translates to:
  /// **'Package Details'**
  String get profile_screen_package_details;

  /// No description provided for @profile_screen_package_history.
  ///
  /// In en, this message translates to:
  /// **'Package Purchase History'**
  String get profile_screen_package_history;

  /// No description provided for @referral_user.
  ///
  /// In en, this message translates to:
  /// **'Referral User'**
  String get referral_user;

  /// No description provided for @referral_earnings.
  ///
  /// In en, this message translates to:
  /// **'Referral Ear...'**
  String get referral_earnings;

  /// No description provided for @referral_wallet.
  ///
  /// In en, this message translates to:
  /// **'Referral Wa...'**
  String get referral_wallet;

  /// No description provided for @change_password.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get change_password;

  /// No description provided for @deactivate_account.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Account'**
  String get deactivate_account;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @howitworks_screen_1.
  ///
  /// In en, this message translates to:
  /// **'1'**
  String get howitworks_screen_1;

  /// No description provided for @howitworks_screen_1_signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get howitworks_screen_1_signup;

  /// No description provided for @howitworks_screen_1_reg_for_free.
  ///
  /// In en, this message translates to:
  /// **'Register for free & put up\n your Profile'**
  String get howitworks_screen_1_reg_for_free;

  /// No description provided for @howitworks_screen_2.
  ///
  /// In en, this message translates to:
  /// **'2'**
  String get howitworks_screen_2;

  /// No description provided for @howitworks_screen_2_connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get howitworks_screen_2_connect;

  /// No description provided for @howitworks_screen_2_select_and_connect.
  ///
  /// In en, this message translates to:
  /// **'Select & Connect with\n Matches you like'**
  String get howitworks_screen_2_select_and_connect;

  /// No description provided for @howitworks_screen_3.
  ///
  /// In en, this message translates to:
  /// **'3'**
  String get howitworks_screen_3;

  /// No description provided for @howitworks_screen_3_interact.
  ///
  /// In en, this message translates to:
  /// **'Interact'**
  String get howitworks_screen_3_interact;

  /// No description provided for @howitworks_screen_3_become_premium.
  ///
  /// In en, this message translates to:
  /// **'Become a Premium Member &\n Start a Conversation'**
  String get howitworks_screen_3_become_premium;

  /// No description provided for @howitworks_screen_3_or_continue_as_guest.
  ///
  /// In en, this message translates to:
  /// **'or, Continue as guest ?'**
  String get howitworks_screen_3_or_continue_as_guest;

  /// No description provided for @landing_page_title.
  ///
  /// In en, this message translates to:
  /// **'Find Your Best\nFriend With Us'**
  String get landing_page_title;

  /// No description provided for @landing_page_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Let\'s find your life partner\nto enjoy every moment of your life.'**
  String get landing_page_sub_title;

  /// No description provided for @landing_page_how_it_works.
  ///
  /// In en, this message translates to:
  /// **'How it works ?'**
  String get landing_page_how_it_works;

  /// No description provided for @home_9_premium_members.
  ///
  /// In en, this message translates to:
  /// **'Premium Members'**
  String get home_9_premium_members;

  /// No description provided for @home_9_trusted_by_users.
  ///
  /// In en, this message translates to:
  /// **'Trusted by millions'**
  String get home_9_trusted_by_users;

  /// No description provided for @home_9_premium_trusted_by.
  ///
  /// In en, this message translates to:
  /// **'Trusted By Users'**
  String get home_9_premium_trusted_by;

  /// No description provided for @home_9_new_members.
  ///
  /// In en, this message translates to:
  /// **'New Members'**
  String get home_9_new_members;

  /// No description provided for @home_9_happy_stories.
  ///
  /// In en, this message translates to:
  /// **'Happy Stories'**
  String get home_9_happy_stories;

  /// No description provided for @home_9_packages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get home_9_packages;

  /// No description provided for @home_9_real_reviews.
  ///
  /// In en, this message translates to:
  /// **'Real Reviews'**
  String get home_9_real_reviews;

  /// No description provided for @home_9_blog_section.
  ///
  /// In en, this message translates to:
  /// **'Blog Section'**
  String get home_9_blog_section;

  /// No description provided for @home_9_best_matches.
  ///
  /// In en, this message translates to:
  /// **'Best Matches'**
  String get home_9_best_matches;

  /// No description provided for @home_9_verified_profile.
  ///
  /// In en, this message translates to:
  /// **'Verified Profile'**
  String get home_9_verified_profile;

  /// No description provided for @home_9_100_privacy.
  ///
  /// In en, this message translates to:
  /// **'100 Privacy'**
  String get home_9_100_privacy;

  /// No description provided for @chat_list_matched_profile.
  ///
  /// In en, this message translates to:
  /// **'Matched Profile'**
  String get chat_list_matched_profile;

  /// No description provided for @chat_list_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chat_list_messages;

  /// No description provided for @manage_profile.
  ///
  /// In en, this message translates to:
  /// **'Manage Profile'**
  String get manage_profile;

  /// No description provided for @manage_profile_introduction.
  ///
  /// In en, this message translates to:
  /// **'Personal Introduction'**
  String get manage_profile_introduction;

  /// No description provided for @manage_profile_contact_number.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get manage_profile_contact_number;

  /// No description provided for @manage_profile_your_contact_details.
  ///
  /// In en, this message translates to:
  /// **'Change your email'**
  String get manage_profile_your_contact_details;

  /// No description provided for @manage_profile_your_email_id.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get manage_profile_your_email_id;

  /// No description provided for @manage_profile_basic_info.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get manage_profile_basic_info;

  /// No description provided for @manage_profile_your_address.
  ///
  /// In en, this message translates to:
  /// **'Your Address'**
  String get manage_profile_your_address;

  /// No description provided for @manage_profile_education_Info.
  ///
  /// In en, this message translates to:
  /// **'Education Info'**
  String get manage_profile_education_Info;

  /// No description provided for @manage_profile_Career.
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get manage_profile_Career;

  /// No description provided for @manage_profile_career_info.
  ///
  /// In en, this message translates to:
  /// **'Career Info'**
  String get manage_profile_career_info;

  /// No description provided for @manage_profile_career_title.
  ///
  /// In en, this message translates to:
  /// **'Your Career info'**
  String get manage_profile_career_title;

  /// No description provided for @manage_profile_present_address.
  ///
  /// In en, this message translates to:
  /// **'Present Address'**
  String get manage_profile_present_address;

  /// No description provided for @manage_profile_Residency_Info.
  ///
  /// In en, this message translates to:
  /// **'Residency Information'**
  String get manage_profile_Residency_Info;

  /// No description provided for @manage_profile_spiritual_n_social_back.
  ///
  /// In en, this message translates to:
  /// **'Spiritiual & Social Background'**
  String get manage_profile_spiritual_n_social_back;

  /// No description provided for @manage_profile_f_name.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get manage_profile_f_name;

  /// No description provided for @manage_profile_l_name.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get manage_profile_l_name;

  /// No description provided for @manage_profile_gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get manage_profile_gender;

  /// No description provided for @manage_profile_dob.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get manage_profile_dob;

  /// No description provided for @manage_profile_phone_num.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get manage_profile_phone_num;

  /// No description provided for @manage_profile_onbehalf.
  ///
  /// In en, this message translates to:
  /// **'On Behalf'**
  String get manage_profile_onbehalf;

  /// No description provided for @manage_profile_marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital Status'**
  String get manage_profile_marital_status;

  /// No description provided for @manage_profile_number_of_child.
  ///
  /// In en, this message translates to:
  /// **'Number of Children'**
  String get manage_profile_number_of_child;

  /// No description provided for @manage_profile_photo.
  ///
  /// In en, this message translates to:
  /// **'Photo (800x800)'**
  String get manage_profile_photo;

  /// No description provided for @change_password_screen_old_pass.
  ///
  /// In en, this message translates to:
  /// **'Old password'**
  String get change_password_screen_old_pass;

  /// No description provided for @change_password_screen_new_pass.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get change_password_screen_new_pass;

  /// No description provided for @change_password_screen_confirm_pass.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get change_password_screen_confirm_pass;

  /// No description provided for @manage_profile_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get manage_profile_city;

  /// No description provided for @manage_profile_degree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get manage_profile_degree;

  /// No description provided for @manage_profile_institution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get manage_profile_institution;

  /// No description provided for @manage_profile_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get manage_profile_start;

  /// No description provided for @manage_profile_end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get manage_profile_end;

  /// No description provided for @manage_profile_designation.
  ///
  /// In en, this message translates to:
  /// **'Designation'**
  String get manage_profile_designation;

  /// No description provided for @manage_profile_company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get manage_profile_company;

  /// No description provided for @manage_profile_height.
  ///
  /// In en, this message translates to:
  /// **'Height (In Feet)'**
  String get manage_profile_height;

  /// No description provided for @manage_profile_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight (In Kg)'**
  String get manage_profile_weight;

  /// No description provided for @manage_profile_eye_color.
  ///
  /// In en, this message translates to:
  /// **'Eye Color'**
  String get manage_profile_eye_color;

  /// No description provided for @manage_profile_hair_color.
  ///
  /// In en, this message translates to:
  /// **'Hair Color'**
  String get manage_profile_hair_color;

  /// No description provided for @manage_profile_blood_group.
  ///
  /// In en, this message translates to:
  /// **'Blood Group'**
  String get manage_profile_blood_group;

  /// No description provided for @manage_profile_body_type.
  ///
  /// In en, this message translates to:
  /// **'Body Type'**
  String get manage_profile_body_type;

  /// No description provided for @manage_profile_body_art.
  ///
  /// In en, this message translates to:
  /// **'Body Art'**
  String get manage_profile_body_art;

  /// No description provided for @manage_profile_disability.
  ///
  /// In en, this message translates to:
  /// **'Disability'**
  String get manage_profile_disability;

  /// No description provided for @manage_profile_mother_tongue.
  ///
  /// In en, this message translates to:
  /// **'Mother Tongue'**
  String get manage_profile_mother_tongue;

  /// No description provided for @manage_profile_country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get manage_profile_country;

  /// No description provided for @manage_profile_state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get manage_profile_state;

  /// No description provided for @manage_profile_postal_code.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get manage_profile_postal_code;

  /// No description provided for @manage_profile_father.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get manage_profile_father;

  /// No description provided for @manage_profile_mother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get manage_profile_mother;

  /// No description provided for @manage_profile_sibling.
  ///
  /// In en, this message translates to:
  /// **'Sibling'**
  String get manage_profile_sibling;

  /// No description provided for @happy_story.
  ///
  /// In en, this message translates to:
  /// **'Happy Stories'**
  String get happy_story;

  /// No description provided for @happy_stories_posted_by.
  ///
  /// In en, this message translates to:
  /// **'Posted By :'**
  String get happy_stories_posted_by;

  /// No description provided for @happy_stories_on.
  ///
  /// In en, this message translates to:
  /// **'On:'**
  String get happy_stories_on;

  /// No description provided for @notifications_page_title.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATIONS'**
  String get notifications_page_title;

  /// No description provided for @my_profile_detailed_profile.
  ///
  /// In en, this message translates to:
  /// **'Detailed Profile'**
  String get my_profile_detailed_profile;

  /// No description provided for @my_profile_partner_preference.
  ///
  /// In en, this message translates to:
  /// **'Partner Preference'**
  String get my_profile_partner_preference;

  /// No description provided for @my_profile_gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get my_profile_gallery;

  /// No description provided for @my_profile_report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get my_profile_report;

  /// No description provided for @my_profile_reported.
  ///
  /// In en, this message translates to:
  /// **'Reported'**
  String get my_profile_reported;

  /// No description provided for @my_profile_ignore_user.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get my_profile_ignore_user;

  /// No description provided for @public_profile_about_user.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get public_profile_about_user;

  /// No description provided for @public_profile_basic_info.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get public_profile_basic_info;

  /// No description provided for @public_profile_contact_details.
  ///
  /// In en, this message translates to:
  /// **'Change your email'**
  String get public_profile_contact_details;

  /// No description provided for @public_profile_edu_details.
  ///
  /// In en, this message translates to:
  /// **'Education Details'**
  String get public_profile_edu_details;

  /// No description provided for @public_profile_physical_attri.
  ///
  /// In en, this message translates to:
  /// **'Physical Attributes'**
  String get public_profile_physical_attri;

  /// No description provided for @public_profile_Lang.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get public_profile_Lang;

  /// No description provided for @public_profile_your_lang.
  ///
  /// In en, this message translates to:
  /// **'Your Language'**
  String get public_profile_your_lang;

  /// No description provided for @public_profile_mother_tounge.
  ///
  /// In en, this message translates to:
  /// **'Mother Tongue'**
  String get public_profile_mother_tounge;

  /// No description provided for @public_profile_hobbies_n_interest.
  ///
  /// In en, this message translates to:
  /// **'Hobbies & Interest'**
  String get public_profile_hobbies_n_interest;

  /// No description provided for @public_profile_your_hobbies_n_interest.
  ///
  /// In en, this message translates to:
  /// **'Your Hobbies & Interest'**
  String get public_profile_your_hobbies_n_interest;

  /// No description provided for @manage_profile_hobbies.
  ///
  /// In en, this message translates to:
  /// **'Hobbies'**
  String get manage_profile_hobbies;

  /// No description provided for @manage_profile_interests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get manage_profile_interests;

  /// No description provided for @manage_profile_music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get manage_profile_music;

  /// No description provided for @manage_profile_books.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get manage_profile_books;

  /// No description provided for @manage_profile_movies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get manage_profile_movies;

  /// No description provided for @manage_profile_tv_shows.
  ///
  /// In en, this message translates to:
  /// **'TV Shows'**
  String get manage_profile_tv_shows;

  /// No description provided for @manage_profile_sports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get manage_profile_sports;

  /// No description provided for @manage_profile_fitness_activities.
  ///
  /// In en, this message translates to:
  /// **'Fitness Activities'**
  String get manage_profile_fitness_activities;

  /// No description provided for @manage_profile_cuisines.
  ///
  /// In en, this message translates to:
  /// **'Cuisines'**
  String get manage_profile_cuisines;

  /// No description provided for @manage_profile_dress_styles.
  ///
  /// In en, this message translates to:
  /// **'Dress Styles'**
  String get manage_profile_dress_styles;

  /// No description provided for @public_profile_personal_attri_behavior.
  ///
  /// In en, this message translates to:
  /// **'Personal Attitude & Behaviour'**
  String get public_profile_personal_attri_behavior;

  /// No description provided for @public_profile_your_personal_attri_behavior.
  ///
  /// In en, this message translates to:
  /// **'Your Personal Attitude & Behaviour'**
  String get public_profile_your_personal_attri_behavior;

  /// No description provided for @public_profile_residency_info.
  ///
  /// In en, this message translates to:
  /// **'Residency Information'**
  String get public_profile_residency_info;

  /// No description provided for @public_profile_your_residency_info.
  ///
  /// In en, this message translates to:
  /// **'Your Residency Information'**
  String get public_profile_your_residency_info;

  /// No description provided for @public_profile_your_introduction.
  ///
  /// In en, this message translates to:
  /// **'Your Introduction'**
  String get public_profile_your_introduction;

  /// No description provided for @public_profile_birth_country.
  ///
  /// In en, this message translates to:
  /// **'Birth Country'**
  String get public_profile_birth_country;

  /// No description provided for @public_profile_residency_country.
  ///
  /// In en, this message translates to:
  /// **'Residency Country'**
  String get public_profile_residency_country;

  /// No description provided for @public_profile_growup_country.
  ///
  /// In en, this message translates to:
  /// **'Grow Up Country'**
  String get public_profile_growup_country;

  /// No description provided for @public_profile_immigration_status.
  ///
  /// In en, this message translates to:
  /// **'Immigration Status'**
  String get public_profile_immigration_status;

  /// No description provided for @public_profile_spiritual_n_social.
  ///
  /// In en, this message translates to:
  /// **'Spritual & Social Background'**
  String get public_profile_spiritual_n_social;

  /// No description provided for @public_profile_your_spiritual_n_social.
  ///
  /// In en, this message translates to:
  /// **'Your Spritual & Social Background'**
  String get public_profile_your_spiritual_n_social;

  /// No description provided for @manage_profile_religion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get manage_profile_religion;

  /// No description provided for @manage_profile_caste.
  ///
  /// In en, this message translates to:
  /// **'Caste'**
  String get manage_profile_caste;

  /// No description provided for @manage_profile_sub_caste.
  ///
  /// In en, this message translates to:
  /// **'Sub Caste'**
  String get manage_profile_sub_caste;

  /// No description provided for @manage_profile_ethnicity.
  ///
  /// In en, this message translates to:
  /// **'Ethnicity'**
  String get manage_profile_ethnicity;

  /// No description provided for @manage_profile_personal_val.
  ///
  /// In en, this message translates to:
  /// **'Personal Value'**
  String get manage_profile_personal_val;

  /// No description provided for @manage_profile_family_val.
  ///
  /// In en, this message translates to:
  /// **'Family Value'**
  String get manage_profile_family_val;

  /// No description provided for @manage_profile_community_val.
  ///
  /// In en, this message translates to:
  /// **'Community Value'**
  String get manage_profile_community_val;

  /// No description provided for @public_profile_life_style.
  ///
  /// In en, this message translates to:
  /// **'Life Style'**
  String get public_profile_life_style;

  /// No description provided for @public_profile_your_life_style.
  ///
  /// In en, this message translates to:
  /// **'Your Life Style'**
  String get public_profile_your_life_style;

  /// No description provided for @manage_profile_diet.
  ///
  /// In en, this message translates to:
  /// **'Diet'**
  String get manage_profile_diet;

  /// No description provided for @manage_profile_drink.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get manage_profile_drink;

  /// No description provided for @manage_profile_smoke.
  ///
  /// In en, this message translates to:
  /// **'Smoke'**
  String get manage_profile_smoke;

  /// No description provided for @manage_profile_living_with.
  ///
  /// In en, this message translates to:
  /// **'Living with'**
  String get manage_profile_living_with;

  /// No description provided for @public_profile_Partner_expectation.
  ///
  /// In en, this message translates to:
  /// **'Partner Expectation'**
  String get public_profile_Partner_expectation;

  /// No description provided for @public_profile_your_Partner_expectation.
  ///
  /// In en, this message translates to:
  /// **'Your Partner Expectation'**
  String get public_profile_your_Partner_expectation;

  /// No description provided for @public_profile_Education_info.
  ///
  /// In en, this message translates to:
  /// **'Education Info'**
  String get public_profile_Education_info;

  /// No description provided for @public_profile_Your_Education_info.
  ///
  /// In en, this message translates to:
  /// **'Your Education Info'**
  String get public_profile_Your_Education_info;

  /// No description provided for @manage_profile_physical_attri.
  ///
  /// In en, this message translates to:
  /// **'Your Physical Attributes'**
  String get manage_profile_physical_attri;

  /// No description provided for @public_profile_known_language.
  ///
  /// In en, this message translates to:
  /// **'Known Language'**
  String get public_profile_known_language;

  /// No description provided for @public_profile_affection.
  ///
  /// In en, this message translates to:
  /// **'Affection'**
  String get public_profile_affection;

  /// No description provided for @public_profile_humor.
  ///
  /// In en, this message translates to:
  /// **'Humor'**
  String get public_profile_humor;

  /// No description provided for @public_profile_political_view.
  ///
  /// In en, this message translates to:
  /// **'Political Views'**
  String get public_profile_political_view;

  /// No description provided for @public_profile_religious_service.
  ///
  /// In en, this message translates to:
  /// **'Religious Service'**
  String get public_profile_religious_service;

  /// No description provided for @manage_profile_astronomic_info.
  ///
  /// In en, this message translates to:
  /// **'Astronomic Information'**
  String get manage_profile_astronomic_info;

  /// No description provided for @manage_profile_your_astronomic_info.
  ///
  /// In en, this message translates to:
  /// **'Your Astronomic Information'**
  String get manage_profile_your_astronomic_info;

  /// No description provided for @manage_profile_sun_sign.
  ///
  /// In en, this message translates to:
  /// **'Sun Sign'**
  String get manage_profile_sun_sign;

  /// No description provided for @manage_profile_moon_sign.
  ///
  /// In en, this message translates to:
  /// **'Moon Sign'**
  String get manage_profile_moon_sign;

  /// No description provided for @manage_profile_time_of_birth.
  ///
  /// In en, this message translates to:
  /// **'Time of Birth'**
  String get manage_profile_time_of_birth;

  /// No description provided for @manage_profile_city_of_birth.
  ///
  /// In en, this message translates to:
  /// **'City of Birth'**
  String get manage_profile_city_of_birth;

  /// No description provided for @manage_profile_permanent_address.
  ///
  /// In en, this message translates to:
  /// **'Permanent Address'**
  String get manage_profile_permanent_address;

  /// No description provided for @manage_profile_your_permanent_address.
  ///
  /// In en, this message translates to:
  /// **'Your Permanent Address'**
  String get manage_profile_your_permanent_address;

  /// No description provided for @manage_profile_family_info.
  ///
  /// In en, this message translates to:
  /// **'Family Information'**
  String get manage_profile_family_info;

  /// No description provided for @manage_profile_your_family_info.
  ///
  /// In en, this message translates to:
  /// **'Your Family Information'**
  String get manage_profile_your_family_info;

  /// No description provided for @manage_profile_general_req.
  ///
  /// In en, this message translates to:
  /// **'General Requirement'**
  String get manage_profile_general_req;

  /// No description provided for @manage_profile_residence_country.
  ///
  /// In en, this message translates to:
  /// **'Residence Country'**
  String get manage_profile_residence_country;

  /// No description provided for @manage_profile_min_height.
  ///
  /// In en, this message translates to:
  /// **'Min Height (In Feet)'**
  String get manage_profile_min_height;

  /// No description provided for @manage_profile_max_weight.
  ///
  /// In en, this message translates to:
  /// **'Max Weight (In Kg)'**
  String get manage_profile_max_weight;

  /// No description provided for @manage_profile_children_acceptable.
  ///
  /// In en, this message translates to:
  /// **'Children Acceptable'**
  String get manage_profile_children_acceptable;

  /// No description provided for @manage_profile_education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get manage_profile_education;

  /// No description provided for @manage_profile_profession.
  ///
  /// In en, this message translates to:
  /// **'Profession'**
  String get manage_profile_profession;

  /// No description provided for @manage_profile_smoking_acceptable.
  ///
  /// In en, this message translates to:
  /// **'Smoking Acceptable'**
  String get manage_profile_smoking_acceptable;

  /// No description provided for @manage_profile_drinking_acceptable.
  ///
  /// In en, this message translates to:
  /// **'Drinking Acceptable'**
  String get manage_profile_drinking_acceptable;

  /// No description provided for @manage_profile_dieting_acceptable.
  ///
  /// In en, this message translates to:
  /// **'Dieting Acceptable'**
  String get manage_profile_dieting_acceptable;

  /// No description provided for @manage_profile_personal_value.
  ///
  /// In en, this message translates to:
  /// **'Personal Value'**
  String get manage_profile_personal_value;

  /// No description provided for @manage_profile_manglik.
  ///
  /// In en, this message translates to:
  /// **'Manglik'**
  String get manage_profile_manglik;

  /// No description provided for @manage_profile_preferred_country.
  ///
  /// In en, this message translates to:
  /// **'Preferred Country'**
  String get manage_profile_preferred_country;

  /// No description provided for @manage_profile_preferred_state.
  ///
  /// In en, this message translates to:
  /// **'Preferred State'**
  String get manage_profile_preferred_state;

  /// No description provided for @manage_profile_family_value.
  ///
  /// In en, this message translates to:
  /// **'Family Value'**
  String get manage_profile_family_value;

  /// No description provided for @manage_profile_complexion.
  ///
  /// In en, this message translates to:
  /// **'Complexion'**
  String get manage_profile_complexion;

  /// No description provided for @public_profile_name.
  ///
  /// In en, this message translates to:
  /// **'Name:'**
  String get public_profile_name;

  /// No description provided for @public_profile_religion.
  ///
  /// In en, this message translates to:
  /// **'Religion:'**
  String get public_profile_religion;

  /// No description provided for @public_profile_age.
  ///
  /// In en, this message translates to:
  /// **'Age:'**
  String get public_profile_age;

  /// No description provided for @public_profile_first_lang.
  ///
  /// In en, this message translates to:
  /// **'First Language:'**
  String get public_profile_first_lang;

  /// No description provided for @public_profile_children.
  ///
  /// In en, this message translates to:
  /// **'No. of Children:'**
  String get public_profile_children;

  /// No description provided for @public_profile_height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get public_profile_height;

  /// No description provided for @public_profile_dob.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth:'**
  String get public_profile_dob;

  /// No description provided for @public_profile_marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital Status:'**
  String get public_profile_marital_status;

  /// No description provided for @public_profile_country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get public_profile_country;

  /// No description provided for @public_profile_state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get public_profile_state;

  /// No description provided for @public_profile_city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get public_profile_city;

  /// No description provided for @public_profile_postal_code.
  ///
  /// In en, this message translates to:
  /// **'Postal Code'**
  String get public_profile_postal_code;

  /// No description provided for @public_profile_contact_number.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get public_profile_contact_number;

  /// No description provided for @public_profile_email.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get public_profile_email;

  /// No description provided for @public_profile_degree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get public_profile_degree;

  /// No description provided for @public_profile_institution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get public_profile_institution;

  /// No description provided for @public_profile_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get public_profile_start;

  /// No description provided for @public_profile_end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get public_profile_end;

  /// No description provided for @public_profile_designation.
  ///
  /// In en, this message translates to:
  /// **'Designation'**
  String get public_profile_designation;

  /// No description provided for @public_profile_company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get public_profile_company;

  /// No description provided for @public_profile_eye_color.
  ///
  /// In en, this message translates to:
  /// **'Eye Color'**
  String get public_profile_eye_color;

  /// No description provided for @public_profile_complexion.
  ///
  /// In en, this message translates to:
  /// **'Complexion'**
  String get public_profile_complexion;

  /// No description provided for @public_profile_body_type.
  ///
  /// In en, this message translates to:
  /// **'Body Type'**
  String get public_profile_body_type;

  /// No description provided for @public_profile_disability.
  ///
  /// In en, this message translates to:
  /// **'Disability'**
  String get public_profile_disability;

  /// No description provided for @public_profile_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get public_profile_weight;

  /// No description provided for @public_profile_hair_color.
  ///
  /// In en, this message translates to:
  /// **'Hair Color'**
  String get public_profile_hair_color;

  /// No description provided for @public_profile_blood_group.
  ///
  /// In en, this message translates to:
  /// **'Blood Group'**
  String get public_profile_blood_group;

  /// No description provided for @public_profile_body_art.
  ///
  /// In en, this message translates to:
  /// **'Body Art'**
  String get public_profile_body_art;

  /// No description provided for @public_profile_general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get public_profile_general;

  /// No description provided for @referral_screen.
  ///
  /// In en, this message translates to:
  /// **'REFERRAL'**
  String get referral_screen;

  /// No description provided for @referral_earning_screen.
  ///
  /// In en, this message translates to:
  /// **'REFERRAL EARNINGS'**
  String get referral_earning_screen;

  /// No description provided for @referral_screen_referral_code.
  ///
  /// In en, this message translates to:
  /// **'Referral Code:'**
  String get referral_screen_referral_code;

  /// No description provided for @referral_screen_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get referral_screen_name;

  /// No description provided for @referral_screen_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get referral_screen_date;

  /// No description provided for @referral_earning_screen_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get referral_earning_screen_amount;

  /// No description provided for @referral_earnings_wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet Withdraw Request'**
  String get referral_earnings_wallet;

  /// No description provided for @wallet_screen.
  ///
  /// In en, this message translates to:
  /// **'MY WALLET'**
  String get wallet_screen;

  /// No description provided for @wallet_screen_my_wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet Balance'**
  String get wallet_screen_my_wallet;

  /// No description provided for @wallet_screen_recharge_wallet.
  ///
  /// In en, this message translates to:
  /// **'Recharge Wallet'**
  String get wallet_screen_recharge_wallet;

  /// No description provided for @wallet_screen_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get wallet_screen_date;

  /// No description provided for @wallet_screen_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get wallet_screen_amount;

  /// No description provided for @wallet_screen_details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get wallet_screen_details;

  /// No description provided for @wallet_screen_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get wallet_screen_status;

  /// No description provided for @package_history.
  ///
  /// In en, this message translates to:
  /// **'Package History'**
  String get package_history;

  /// No description provided for @package_details.
  ///
  /// In en, this message translates to:
  /// **'PACKAGE DETAILS'**
  String get package_details;

  /// No description provided for @package_history_code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get package_history_code;

  /// No description provided for @package_history_package.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get package_history_package;

  /// No description provided for @package_history_payment_method.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get package_history_payment_method;

  /// No description provided for @package_history_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get package_history_amount;

  /// No description provided for @package_history_payment_status.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get package_history_payment_status;

  /// No description provided for @package_history_purchase_date.
  ///
  /// In en, this message translates to:
  /// **'Purchase Date'**
  String get package_history_purchase_date;

  /// No description provided for @support_ticket.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT TICKET'**
  String get support_ticket;

  /// No description provided for @support_ticket_create_ticket.
  ///
  /// In en, this message translates to:
  /// **'Create Ticket'**
  String get support_ticket_create_ticket;

  /// No description provided for @support_ticket_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get support_ticket_status;

  /// No description provided for @support_ticket_subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get support_ticket_subject;

  /// No description provided for @support_ticket_sub_category.
  ///
  /// In en, this message translates to:
  /// **'Subject Category'**
  String get support_ticket_sub_category;

  /// No description provided for @support_ticket_category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get support_ticket_category;

  /// No description provided for @support_ticket_new_reply.
  ///
  /// In en, this message translates to:
  /// **'New Reply'**
  String get support_ticket_new_reply;

  /// No description provided for @support_ticket_view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get support_ticket_view;

  /// No description provided for @support_ticket_send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get support_ticket_send;

  /// No description provided for @support_ticket_details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get support_ticket_details;

  /// No description provided for @consultations.
  ///
  /// In en, this message translates to:
  /// **'Consultations'**
  String get consultations;

  /// No description provided for @consultation_book.
  ///
  /// In en, this message translates to:
  /// **'Book Consultation'**
  String get consultation_book;

  /// No description provided for @consultation_my_bookings.
  ///
  /// In en, this message translates to:
  /// **'My Consultations'**
  String get consultation_my_bookings;

  /// No description provided for @consultation_type.
  ///
  /// In en, this message translates to:
  /// **'Session Type'**
  String get consultation_type;

  /// No description provided for @consultation_text.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get consultation_text;

  /// No description provided for @consultation_audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get consultation_audio;

  /// No description provided for @consultation_video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get consultation_video;

  /// No description provided for @consultation_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get consultation_date;

  /// No description provided for @consultation_time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get consultation_time;

  /// No description provided for @consultation_problem.
  ///
  /// In en, this message translates to:
  /// **'Describe your problem'**
  String get consultation_problem;

  /// No description provided for @consultation_status_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get consultation_status_pending;

  /// No description provided for @consultation_status_approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get consultation_status_approved;

  /// No description provided for @consultation_status_in_progress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get consultation_status_in_progress;

  /// No description provided for @consultation_status_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get consultation_status_completed;

  /// No description provided for @consultation_status_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get consultation_status_cancelled;

  /// No description provided for @consultation_rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get consultation_rating;

  /// No description provided for @consultation_review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get consultation_review;

  /// No description provided for @consultation_send_message.
  ///
  /// In en, this message translates to:
  /// **'Send Message'**
  String get consultation_send_message;

  /// No description provided for @consultation_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel Consultation'**
  String get consultation_cancel;

  /// No description provided for @consultant_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get consultant_price;

  /// No description provided for @consultant_experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get consultant_experience;

  /// No description provided for @consultant_verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get consultant_verified;

  /// No description provided for @ignore_screen_ignore_members.
  ///
  /// In en, this message translates to:
  /// **'IGNORE MEMBERS'**
  String get ignore_screen_ignore_members;

  /// No description provided for @ignore_screen_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get ignore_screen_remove;

  /// No description provided for @my_shortlist_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'MY SHORTLIST'**
  String get my_shortlist_screen_appbar_title;

  /// No description provided for @my_interest_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'MY INTERESTS'**
  String get my_interest_screen_appbar_title;

  /// No description provided for @my_interest_screen_request_interests.
  ///
  /// In en, this message translates to:
  /// **'Interests Request'**
  String get my_interest_screen_request_interests;

  /// No description provided for @interest_request_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'Interest Requests'**
  String get interest_request_screen_appbar_title;

  /// No description provided for @profile_picture_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'Profile Picture View Requests'**
  String get profile_picture_screen_appbar_title;

  /// No description provided for @gallery_picture_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'Gallery Picture View Requests'**
  String get gallery_picture_screen_appbar_title;

  /// No description provided for @active_members_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE MEMBERS'**
  String get active_members_screen_appbar_title;

  /// No description provided for @premium_plans_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM PLANS'**
  String get premium_plans_appbar_title;

  /// No description provided for @premium_plans_choose_plan.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get premium_plans_choose_plan;

  /// No description provided for @premium_plans_choose_plan_sub.
  ///
  /// In en, this message translates to:
  /// **'Choose any of our packages as per your need.'**
  String get premium_plans_choose_plan_sub;

  /// No description provided for @premium_plans_express_interest.
  ///
  /// In en, this message translates to:
  /// **'Express Interest'**
  String get premium_plans_express_interest;

  /// No description provided for @premium_plans_gallery_photo_upload.
  ///
  /// In en, this message translates to:
  /// **'Gallery photo upload'**
  String get premium_plans_gallery_photo_upload;

  /// No description provided for @premium_plans_contact_info_view.
  ///
  /// In en, this message translates to:
  /// **'Contact info view'**
  String get premium_plans_contact_info_view;

  /// No description provided for @premium_plans_show_profile_match.
  ///
  /// In en, this message translates to:
  /// **'Show auto profile match'**
  String get premium_plans_show_profile_match;

  /// No description provided for @premium_plans_days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get premium_plans_days;

  /// No description provided for @happy_story_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'HAPPY STORIES'**
  String get happy_story_screen_appbar_title;

  /// No description provided for @blogs_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'ALL BLOGS'**
  String get blogs_screen_appbar_title;

  /// No description provided for @blogs_screen_read_full_blogs.
  ///
  /// In en, this message translates to:
  /// **'Read full blog'**
  String get blogs_screen_read_full_blogs;

  /// No description provided for @blog_details_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'BLOG DETAILS'**
  String get blog_details_screen_appbar_title;

  /// No description provided for @gallery_1_screen_featured_photos.
  ///
  /// In en, this message translates to:
  /// **'Gallery Photos'**
  String get gallery_1_screen_featured_photos;

  /// No description provided for @gallery_1_screen_add_new_image.
  ///
  /// In en, this message translates to:
  /// **'Add new image'**
  String get gallery_1_screen_add_new_image;

  /// No description provided for @change_email_screen_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'Change your email'**
  String get change_email_screen_appbar_title;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivating your account will prevent you from performing any actions. Are you sure you want to deactivate your account?'**
  String get deactivate;

  /// No description provided for @reactivate.
  ///
  /// In en, this message translates to:
  /// **'Do You Really Want To Reactivate Your Account'**
  String get reactivate;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Do You Really Want To Delete Your Account'**
  String get delete_account;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Do you want to exit the app?'**
  String get exit;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @happy_stories_details_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'HAPPY STORIES'**
  String get happy_stories_details_appbar_title;

  /// No description provided for @introduction.
  ///
  /// In en, this message translates to:
  /// **'Introduction'**
  String get introduction;

  /// No description provided for @happy_stories_form_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'Create Happy Stories'**
  String get happy_stories_form_appbar_title;

  /// No description provided for @happy_stories_form_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add Your Story'**
  String get happy_stories_form_sub_title;

  /// No description provided for @happy_stories_form_story_title.
  ///
  /// In en, this message translates to:
  /// **'Story Title'**
  String get happy_stories_form_story_title;

  /// No description provided for @happy_stories_form_story_details.
  ///
  /// In en, this message translates to:
  /// **'Story Details'**
  String get happy_stories_form_story_details;

  /// No description provided for @happy_stories_form_partner_name.
  ///
  /// In en, this message translates to:
  /// **'Partner Name'**
  String get happy_stories_form_partner_name;

  /// No description provided for @happy_stories_form_photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get happy_stories_form_photos;

  /// No description provided for @happy_stories_form_video_provider.
  ///
  /// In en, this message translates to:
  /// **'Video Provider'**
  String get happy_stories_form_video_provider;

  /// No description provided for @happy_stories_form_video_link.
  ///
  /// In en, this message translates to:
  /// **'Video Link'**
  String get happy_stories_form_video_link;

  /// No description provided for @happy_stories_form_warning_text.
  ///
  /// In en, this message translates to:
  /// **'Use proper link without extra parameter. Don\'t use short share link/embedded iframe code.'**
  String get happy_stories_form_warning_text;

  /// No description provided for @save_change_btn_text.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get save_change_btn_text;

  /// No description provided for @my_happy_stories_appbar_title.
  ///
  /// In en, this message translates to:
  /// **'My Happy Story'**
  String get my_happy_stories_appbar_title;

  /// No description provided for @paypal_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Pay with Paypal'**
  String get paypal_screen_title;

  /// No description provided for @instamojo_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Pay with Instamojo'**
  String get instamojo_screen_title;

  /// No description provided for @phonepe_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Pay with PhonePe'**
  String get phonepe_screen_title;

  /// No description provided for @stripe_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Pay with Stripe'**
  String get stripe_screen_title;

  /// No description provided for @razorpay_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Pay with Razorpay'**
  String get razorpay_screen_title;

  /// No description provided for @paytm_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Pay with Paytm'**
  String get paytm_screen_title;

  /// No description provided for @test.
  ///
  /// In en, this message translates to:
  /// **'in the last line there will be no comma in arb file'**
  String get test;

  /// No description provided for @package_purchase.
  ///
  /// In en, this message translates to:
  /// **'Package Purchase'**
  String get package_purchase;

  /// No description provided for @please_update_your_package_des.
  ///
  /// In en, this message translates to:
  /// **'Your are using free package please upgrade your package.'**
  String get please_update_your_package_des;

  /// No description provided for @please_update_your_package.
  ///
  /// In en, this message translates to:
  /// **'Please Update Your Package.'**
  String get please_update_your_package;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// No description provided for @re_send_otp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get re_send_otp;

  /// No description provided for @or_logout.
  ///
  /// In en, this message translates to:
  /// **'Or Logout'**
  String get or_logout;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @something_went_wrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong!'**
  String get something_went_wrong;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info!'**
  String get info;

  /// No description provided for @contact_us.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contact_us;

  /// No description provided for @a.
  ///
  /// In en, this message translates to:
  /// **''**
  String get a;

  /// No description provided for @grid_my_wallet.
  ///
  /// In en, this message translates to:
  /// **'My Wallet'**
  String get grid_my_wallet;

  /// No description provided for @grid_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get grid_messages;

  /// No description provided for @grid_profile_match.
  ///
  /// In en, this message translates to:
  /// **'Profile Match'**
  String get grid_profile_match;

  /// No description provided for @grid_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get grid_notifications;

  /// No description provided for @grid_my_interest.
  ///
  /// In en, this message translates to:
  /// **'My Interest'**
  String get grid_my_interest;

  /// No description provided for @grid_profile_picture_requests.
  ///
  /// In en, this message translates to:
  /// **'Profile Picture View Requests'**
  String get grid_profile_picture_requests;

  /// No description provided for @grid_my_shortlist.
  ///
  /// In en, this message translates to:
  /// **'My Shortlist'**
  String get grid_my_shortlist;

  /// No description provided for @grid_ignore_list.
  ///
  /// In en, this message translates to:
  /// **'Ignore List'**
  String get grid_ignore_list;

  /// No description provided for @grid_my_happy_story.
  ///
  /// In en, this message translates to:
  /// **'My Happy Story'**
  String get grid_my_happy_story;

  /// No description provided for @grid_blogs.
  ///
  /// In en, this message translates to:
  /// **'Blogs'**
  String get grid_blogs;

  /// No description provided for @grid_support_ticket.
  ///
  /// In en, this message translates to:
  /// **'Support Ticket'**
  String get grid_support_ticket;

  /// No description provided for @grid_referral.
  ///
  /// In en, this message translates to:
  /// **'Referral'**
  String get grid_referral;

  /// No description provided for @grid_referral_earnings.
  ///
  /// In en, this message translates to:
  /// **'Ref.. Earnings'**
  String get grid_referral_earnings;

  /// No description provided for @grid_referral_wallet.
  ///
  /// In en, this message translates to:
  /// **'Ref.. Wallet'**
  String get grid_referral_wallet;

  /// No description provided for @menu_faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get menu_faq;

  /// No description provided for @menu_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get menu_logout;

  /// No description provided for @menu_contact_us.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get menu_contact_us;

  /// No description provided for @menu_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get menu_delete_account;

  /// No description provided for @menu_change_password.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get menu_change_password;

  /// No description provided for @menu_deactivate_account.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Account'**
  String get menu_deactivate_account;

  /// No description provided for @menu_reactivate_account.
  ///
  /// In en, this message translates to:
  /// **'Reactivate Account'**
  String get menu_reactivate_account;

  /// No description provided for @deactivated_account_message.
  ///
  /// In en, this message translates to:
  /// **'Your account is deactivated. Please reactivate it to use this feature.'**
  String get deactivated_account_message;

  /// No description provided for @pp_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get pp_about;

  /// No description provided for @pp_on_behalf.
  ///
  /// In en, this message translates to:
  /// **'On Behalf {name}'**
  String pp_on_behalf(String name);

  /// No description provided for @pp_basic_information.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get pp_basic_information;

  /// No description provided for @pp_contact_details.
  ///
  /// In en, this message translates to:
  /// **'Contact Details'**
  String get pp_contact_details;

  /// No description provided for @pp_present_address.
  ///
  /// In en, this message translates to:
  /// **'Present Address'**
  String get pp_present_address;

  /// No description provided for @pp_education_details.
  ///
  /// In en, this message translates to:
  /// **'Education Details'**
  String get pp_education_details;

  /// No description provided for @pp_career_details.
  ///
  /// In en, this message translates to:
  /// **'Career Details'**
  String get pp_career_details;

  /// No description provided for @pp_physical_attributes.
  ///
  /// In en, this message translates to:
  /// **'Physical Attributes'**
  String get pp_physical_attributes;

  /// No description provided for @pp_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get pp_language;

  /// No description provided for @pp_hobbies_interest.
  ///
  /// In en, this message translates to:
  /// **'Hobbies & Interest'**
  String get pp_hobbies_interest;

  /// No description provided for @pp_personal_attitude.
  ///
  /// In en, this message translates to:
  /// **'Personal Attitude & Behavior'**
  String get pp_personal_attitude;

  /// No description provided for @pp_residency_information.
  ///
  /// In en, this message translates to:
  /// **'Residency Information'**
  String get pp_residency_information;

  /// No description provided for @pp_spiritual_social.
  ///
  /// In en, this message translates to:
  /// **'Spiritual & Social Background'**
  String get pp_spiritual_social;

  /// No description provided for @pp_life_style.
  ///
  /// In en, this message translates to:
  /// **'Life Style'**
  String get pp_life_style;

  /// No description provided for @pp_astronomic_information.
  ///
  /// In en, this message translates to:
  /// **'Astronomic Information'**
  String get pp_astronomic_information;

  /// No description provided for @pp_permanent_address.
  ///
  /// In en, this message translates to:
  /// **'Permanent Address'**
  String get pp_permanent_address;

  /// No description provided for @pp_family_information.
  ///
  /// In en, this message translates to:
  /// **'Family Information'**
  String get pp_family_information;

  /// No description provided for @core_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get core_retry;

  /// No description provided for @core_try_again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get core_try_again;

  /// No description provided for @core_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get core_ok;

  /// No description provided for @core_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get core_close;

  /// No description provided for @core_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get core_back;

  /// No description provided for @core_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get core_next;

  /// No description provided for @core_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get core_save;

  /// No description provided for @core_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get core_loading;

  /// No description provided for @core_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get core_search;

  /// No description provided for @core_empty_title.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get core_empty_title;

  /// No description provided for @core_error_title.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get core_error_title;

  /// No description provided for @core_no_internet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection, please check your network'**
  String get core_no_internet;

  /// No description provided for @core_server_error.
  ///
  /// In en, this message translates to:
  /// **'A server error occurred, please try again later'**
  String get core_server_error;

  /// No description provided for @core_unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired, please log in again'**
  String get core_unauthorized;

  /// No description provided for @core_timeout_error.
  ///
  /// In en, this message translates to:
  /// **'The request timed out, please try again'**
  String get core_timeout_error;

  /// No description provided for @core_unknown_error.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred, please try again'**
  String get core_unknown_error;

  /// No description provided for @core_back_to_home.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get core_back_to_home;

  /// No description provided for @core_session_expired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please log in again'**
  String get core_session_expired;

  /// No description provided for @notifications_mark_all_read.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notifications_mark_all_read;

  /// No description provided for @notifications_mark_all_read_success.
  ///
  /// In en, this message translates to:
  /// **'All notifications marked as read'**
  String get notifications_mark_all_read_success;

  /// No description provided for @notifications_no_more.
  ///
  /// In en, this message translates to:
  /// **'No more notifications'**
  String get notifications_no_more;

  /// No description provided for @notifications_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notifications_empty_title;

  /// No description provided for @notifications_empty_message.
  ///
  /// In en, this message translates to:
  /// **'When someone interacts with you, you will see it here'**
  String get notifications_empty_message;

  /// No description provided for @notifications_verify_required.
  ///
  /// In en, this message translates to:
  /// **'Please verify your account to view notifications'**
  String get notifications_verify_required;

  /// No description provided for @chat_list_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chat_list_empty_title;

  /// No description provided for @chat_list_empty_message.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation and it will appear here'**
  String get chat_list_empty_message;

  /// No description provided for @chat_list_verify_required.
  ///
  /// In en, this message translates to:
  /// **'Please verify your account to view your messages'**
  String get chat_list_verify_required;

  /// No description provided for @chat_list_last_message_empty.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chat_list_last_message_empty;

  /// No description provided for @chat_list_unread_messages.
  ///
  /// In en, this message translates to:
  /// **'Unread messages'**
  String get chat_list_unread_messages;

  /// Brand wordmark. Intentionally identical in every locale.
  ///
  /// In en, this message translates to:
  /// **'وفاق'**
  String get splash_brand_mark;

  /// No description provided for @splash_brand_latin.
  ///
  /// In en, this message translates to:
  /// **'WEFAQ'**
  String get splash_brand_latin;

  /// No description provided for @splash_tagline.
  ///
  /// In en, this message translates to:
  /// **'A serious beginning to a life together'**
  String get splash_tagline;

  /// No description provided for @wf_nav_discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get wf_nav_discover;

  /// No description provided for @wf_nav_likes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get wf_nav_likes;

  /// No description provided for @wf_nav_chats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get wf_nav_chats;

  /// No description provided for @wf_nav_stories.
  ///
  /// In en, this message translates to:
  /// **'Stories'**
  String get wf_nav_stories;

  /// No description provided for @wf_nav_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get wf_nav_account;

  /// No description provided for @wf_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get wf_skip;

  /// No description provided for @wf_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get wf_next;

  /// No description provided for @wf_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get wf_back;

  /// No description provided for @wf_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get wf_save;

  /// No description provided for @wf_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get wf_cancel;

  /// No description provided for @wf_continue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get wf_continue;

  /// No description provided for @wf_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get wf_retry;

  /// No description provided for @wf_start_journey.
  ///
  /// In en, this message translates to:
  /// **'Start your journey'**
  String get wf_start_journey;

  /// No description provided for @wf_get_started.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get wf_get_started;

  /// No description provided for @wf_verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get wf_verified;

  /// No description provided for @wf_unverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get wf_unverified;

  /// No description provided for @wf_free_membership.
  ///
  /// In en, this message translates to:
  /// **'Free membership'**
  String get wf_free_membership;

  /// No description provided for @wf_free_plan.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get wf_free_plan;

  /// No description provided for @wf_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get wf_new;

  /// No description provided for @wf_active_now.
  ///
  /// In en, this message translates to:
  /// **'Active now'**
  String get wf_active_now;

  /// No description provided for @wf_protected_photo.
  ///
  /// In en, this message translates to:
  /// **'Protected photo'**
  String get wf_protected_photo;

  /// No description provided for @wf_view_profile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get wf_view_profile;

  /// No description provided for @wf_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get wf_search;

  /// No description provided for @wf_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get wf_close;

  /// No description provided for @wf_onb_connection_title.
  ///
  /// In en, this message translates to:
  /// **'A life partner who shares your values'**
  String get wf_onb_connection_title;

  /// No description provided for @wf_onb_connection_body.
  ///
  /// In en, this message translates to:
  /// **'Discover people who are serious about marriage and start a journey built on understanding and respect.'**
  String get wf_onb_connection_body;

  /// No description provided for @wf_onb_privacy_title.
  ///
  /// In en, this message translates to:
  /// **'Your privacy comes first'**
  String get wf_onb_privacy_title;

  /// No description provided for @wf_onb_privacy_body.
  ///
  /// In en, this message translates to:
  /// **'Control who sees your photos and details, and decide who can reach you — comfortably and safely.'**
  String get wf_onb_privacy_body;

  /// No description provided for @wf_onb_marriage_title.
  ///
  /// In en, this message translates to:
  /// **'A serious step towards marriage'**
  String get wf_onb_marriage_title;

  /// No description provided for @wf_onb_marriage_body.
  ///
  /// In en, this message translates to:
  /// **'Purposeful introductions, clear steps, and the option to involve your family at the right time.'**
  String get wf_onb_marriage_body;

  /// No description provided for @wf_landing_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wefaq'**
  String get wf_landing_title;

  /// No description provided for @wf_landing_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey to a serious commitment starts here'**
  String get wf_landing_subtitle;

  /// No description provided for @wf_create_account.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get wf_create_account;

  /// No description provided for @wf_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get wf_sign_in;

  /// No description provided for @wf_sign_up.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get wf_sign_up;

  /// No description provided for @wf_browse_app.
  ///
  /// In en, this message translates to:
  /// **'Browse the app'**
  String get wf_browse_app;

  /// No description provided for @wf_demo_only.
  ///
  /// In en, this message translates to:
  /// **'Demo only'**
  String get wf_demo_only;

  /// No description provided for @wf_terms_consent.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the Terms and Privacy policy'**
  String get wf_terms_consent;

  /// No description provided for @wf_login_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get wf_login_title;

  /// No description provided for @wf_login_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your journey with confidence.'**
  String get wf_login_subtitle;

  /// No description provided for @wf_email_or_phone.
  ///
  /// In en, this message translates to:
  /// **'Email / mobile number'**
  String get wf_email_or_phone;

  /// No description provided for @wf_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get wf_email;

  /// No description provided for @wf_email_hint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get wf_email_hint;

  /// No description provided for @wf_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get wf_password;

  /// No description provided for @wf_forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get wf_forgot_password;

  /// No description provided for @wf_or_continue_with.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get wf_or_continue_with;

  /// No description provided for @wf_no_account.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get wf_no_account;

  /// No description provided for @wf_forgot_title.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get wf_forgot_title;

  /// No description provided for @wf_forgot_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send a secure code to reset your account.'**
  String get wf_forgot_subtitle;

  /// No description provided for @wf_send_reset_code.
  ///
  /// In en, this message translates to:
  /// **'Send reset code'**
  String get wf_send_reset_code;

  /// No description provided for @wf_back_to_login.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get wf_back_to_login;

  /// No description provided for @wf_discover_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your match may be closer than you think'**
  String get wf_discover_subtitle;

  /// No description provided for @wf_latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get wf_latest;

  /// No description provided for @wf_saved_search.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get wf_saved_search;

  /// No description provided for @wf_favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get wf_favorites;

  /// No description provided for @wf_not_suitable.
  ///
  /// In en, this message translates to:
  /// **'Not for me'**
  String get wf_not_suitable;

  /// No description provided for @wf_suitable.
  ///
  /// In en, this message translates to:
  /// **'Suitable for me'**
  String get wf_suitable;

  /// No description provided for @wf_nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get wf_nationality;

  /// No description provided for @wf_religion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get wf_religion;

  /// No description provided for @wf_marital_status.
  ///
  /// In en, this message translates to:
  /// **'Marital status'**
  String get wf_marital_status;

  /// No description provided for @wf_new_members.
  ///
  /// In en, this message translates to:
  /// **'New members'**
  String get wf_new_members;

  /// No description provided for @wf_no_profiles.
  ///
  /// In en, this message translates to:
  /// **'No new profiles right now'**
  String get wf_no_profiles;

  /// No description provided for @wf_single.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get wf_single;

  /// No description provided for @wf_married.
  ///
  /// In en, this message translates to:
  /// **'Married'**
  String get wf_married;

  /// No description provided for @wf_divorced.
  ///
  /// In en, this message translates to:
  /// **'Divorced'**
  String get wf_divorced;

  /// No description provided for @wf_widowed.
  ///
  /// In en, this message translates to:
  /// **'Widowed'**
  String get wf_widowed;

  /// No description provided for @wf_muslim.
  ///
  /// In en, this message translates to:
  /// **'Muslim'**
  String get wf_muslim;

  /// No description provided for @wf_likes_title.
  ///
  /// In en, this message translates to:
  /// **'People interested in you'**
  String get wf_likes_title;

  /// No description provided for @wf_likes_subtitle.
  ///
  /// In en, this message translates to:
  /// **'We only show people whose intentions and preferences align with yours'**
  String get wf_likes_subtitle;

  /// No description provided for @wf_liked_me.
  ///
  /// In en, this message translates to:
  /// **'Liked me'**
  String get wf_liked_me;

  /// No description provided for @wf_viewed_me.
  ///
  /// In en, this message translates to:
  /// **'Viewed my profile'**
  String get wf_viewed_me;

  /// No description provided for @wf_wefaq_plus.
  ///
  /// In en, this message translates to:
  /// **'Wefaq Plus'**
  String get wf_wefaq_plus;

  /// No description provided for @wf_wefaq_plus_desc.
  ///
  /// In en, this message translates to:
  /// **'See who showed interest and unlock wider search options.'**
  String get wf_wefaq_plus_desc;

  /// No description provided for @wf_express_interest.
  ///
  /// In en, this message translates to:
  /// **'Show interest'**
  String get wf_express_interest;

  /// No description provided for @wf_interested_in_you.
  ///
  /// In en, this message translates to:
  /// **'Showed interest in you'**
  String get wf_interested_in_you;

  /// No description provided for @wf_reject.
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get wf_reject;

  /// No description provided for @wf_accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get wf_accept;

  /// No description provided for @wf_safe_space_title.
  ///
  /// In en, this message translates to:
  /// **'A safe space for serious introductions'**
  String get wf_safe_space_title;

  /// No description provided for @wf_safe_space_body.
  ///
  /// In en, this message translates to:
  /// **'You can hide your profile or block any account at any time.'**
  String get wf_safe_space_body;

  /// No description provided for @wf_chats_title.
  ///
  /// In en, this message translates to:
  /// **'Your conversations'**
  String get wf_chats_title;

  /// No description provided for @wf_chats_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Communicate with respect and clarity'**
  String get wf_chats_subtitle;

  /// No description provided for @wf_search_chats.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get wf_search_chats;

  /// No description provided for @wf_typing.
  ///
  /// In en, this message translates to:
  /// **'typing…'**
  String get wf_typing;

  /// No description provided for @wf_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get wf_yesterday;

  /// No description provided for @wf_start_conversation.
  ///
  /// In en, this message translates to:
  /// **'Start a meaningful conversation'**
  String get wf_start_conversation;

  /// No description provided for @wf_chats_locked.
  ///
  /// In en, this message translates to:
  /// **'Conversations unlock after mutual interest.'**
  String get wf_chats_locked;

  /// No description provided for @wf_stories_title.
  ///
  /// In en, this message translates to:
  /// **'Success stories'**
  String get wf_stories_title;

  /// No description provided for @wf_stories_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Real journeys that began with clarity and respect'**
  String get wf_stories_subtitle;

  /// No description provided for @wf_stories_disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Stories shared by members who found their partner through Wefaq.'**
  String get wf_stories_disclaimer;

  /// No description provided for @wf_read_full_story.
  ///
  /// In en, this message translates to:
  /// **'Read the full story'**
  String get wf_read_full_story;

  /// No description provided for @wf_stories_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No success stories yet'**
  String get wf_stories_empty_title;

  /// No description provided for @wf_stories_empty_message.
  ///
  /// In en, this message translates to:
  /// **'New stories will appear here once members share them.'**
  String get wf_stories_empty_message;

  /// No description provided for @wf_stories_posted_on.
  ///
  /// In en, this message translates to:
  /// **'Posted on {date}'**
  String wf_stories_posted_on(String date);

  /// No description provided for @wf_account_title.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get wf_account_title;

  /// No description provided for @wf_account_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear details, closer matches'**
  String get wf_account_subtitle;

  /// No description provided for @wf_tab_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get wf_tab_profile;

  /// No description provided for @wf_tab_packages.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get wf_tab_packages;

  /// No description provided for @wf_tab_notifications.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get wf_tab_notifications;

  /// No description provided for @wf_tab_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get wf_tab_settings;

  /// No description provided for @wf_stat_likes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get wf_stat_likes;

  /// No description provided for @wf_stat_views.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get wf_stat_views;

  /// No description provided for @wf_stat_completion.
  ///
  /// In en, this message translates to:
  /// **'Profile complete'**
  String get wf_stat_completion;

  /// No description provided for @wf_complete_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile for better matches'**
  String get wf_complete_profile_title;

  /// No description provided for @wf_complete_profile_body.
  ///
  /// In en, this message translates to:
  /// **'Add a note about your vision for married life.'**
  String get wf_complete_profile_body;

  /// No description provided for @wf_free_membership_desc.
  ///
  /// In en, this message translates to:
  /// **'Unlock messages, advanced search and more.'**
  String get wf_free_membership_desc;

  /// No description provided for @wf_services_title.
  ///
  /// In en, this message translates to:
  /// **'Wefaq premium services'**
  String get wf_services_title;

  /// No description provided for @wf_services_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Extra services that support your search for a life partner'**
  String get wf_services_subtitle;

  /// No description provided for @wf_service_vip.
  ///
  /// In en, this message translates to:
  /// **'VIP matchmaking service'**
  String get wf_service_vip;

  /// No description provided for @wf_service_vip_desc.
  ///
  /// In en, this message translates to:
  /// **'Personal help finding the right partner'**
  String get wf_service_vip_desc;

  /// No description provided for @wf_service_boost.
  ///
  /// In en, this message translates to:
  /// **'Premium visibility boost'**
  String get wf_service_boost;

  /// No description provided for @wf_service_boost_desc.
  ///
  /// In en, this message translates to:
  /// **'Boost your profile in one or more countries'**
  String get wf_service_boost_desc;

  /// No description provided for @wf_edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get wf_edit_profile;

  /// No description provided for @wf_notifications_title.
  ///
  /// In en, this message translates to:
  /// **'Notification center'**
  String get wf_notifications_title;

  /// No description provided for @wf_notifications_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything that matters, without noise'**
  String get wf_notifications_subtitle;

  /// No description provided for @wf_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wf_all;

  /// No description provided for @wf_unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get wf_unread;

  /// No description provided for @wf_mark_all_read.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get wf_mark_all_read;

  /// No description provided for @wf_notif_prefs.
  ///
  /// In en, this message translates to:
  /// **'Notification preferences'**
  String get wf_notif_prefs;

  /// No description provided for @wf_notif_matches.
  ///
  /// In en, this message translates to:
  /// **'New matches and likes'**
  String get wf_notif_matches;

  /// No description provided for @wf_notif_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages and interests'**
  String get wf_notif_messages;

  /// No description provided for @wf_notif_views.
  ///
  /// In en, this message translates to:
  /// **'Profile views'**
  String get wf_notif_views;

  /// No description provided for @wf_notif_safety.
  ///
  /// In en, this message translates to:
  /// **'Safety and match tips'**
  String get wf_notif_safety;

  /// No description provided for @wf_notif_weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly email summary'**
  String get wf_notif_weekly;

  /// No description provided for @wf_packages_title.
  ///
  /// In en, this message translates to:
  /// **'Membership and plans'**
  String get wf_packages_title;

  /// No description provided for @wf_packages_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the experience that fits your journey'**
  String get wf_packages_subtitle;

  /// No description provided for @wf_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get wf_monthly;

  /// No description provided for @wf_yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get wf_yearly;

  /// No description provided for @wf_save_25.
  ///
  /// In en, this message translates to:
  /// **'Save 25%'**
  String get wf_save_25;

  /// No description provided for @wf_current_plan.
  ///
  /// In en, this message translates to:
  /// **'Your current plan'**
  String get wf_current_plan;

  /// No description provided for @wf_premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get wf_premium;

  /// No description provided for @wf_vip.
  ///
  /// In en, this message translates to:
  /// **'VIP'**
  String get wf_vip;

  /// No description provided for @wf_choose_premium.
  ///
  /// In en, this message translates to:
  /// **'Choose Premium'**
  String get wf_choose_premium;

  /// No description provided for @wf_choose_vip.
  ///
  /// In en, this message translates to:
  /// **'Choose VIP'**
  String get wf_choose_vip;

  /// No description provided for @wf_most_chosen.
  ///
  /// In en, this message translates to:
  /// **'Most chosen'**
  String get wf_most_chosen;

  /// No description provided for @wf_invoice_history.
  ///
  /// In en, this message translates to:
  /// **'View invoice history'**
  String get wf_invoice_history;

  /// No description provided for @wf_secure_payment.
  ///
  /// In en, this message translates to:
  /// **'Secure payment, cancel anytime.'**
  String get wf_secure_payment;

  /// No description provided for @wf_per_month.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get wf_per_month;

  /// No description provided for @wf_invoices_title.
  ///
  /// In en, this message translates to:
  /// **'Invoice history'**
  String get wf_invoices_title;

  /// No description provided for @wf_invoices_subtitle.
  ///
  /// In en, this message translates to:
  /// **'All your payments in one place'**
  String get wf_invoices_subtitle;

  /// No description provided for @wf_back_to_packages.
  ///
  /// In en, this message translates to:
  /// **'Back to plans'**
  String get wf_back_to_packages;

  /// No description provided for @wf_total_paid.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get wf_total_paid;

  /// No description provided for @wf_paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get wf_paid;

  /// No description provided for @wf_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get wf_failed;

  /// No description provided for @wf_invoice_help.
  ///
  /// In en, this message translates to:
  /// **'Need help with a payment? Contact support.'**
  String get wf_invoice_help;

  /// No description provided for @wf_no_invoices.
  ///
  /// In en, this message translates to:
  /// **'No invoices yet'**
  String get wf_no_invoices;

  /// No description provided for @wf_settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get wf_settings_title;

  /// No description provided for @wf_settings_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Security, privacy and control'**
  String get wf_settings_subtitle;

  /// No description provided for @wf_preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get wf_preferences;

  /// No description provided for @wf_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get wf_language;

  /// No description provided for @wf_arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get wf_arabic;

  /// No description provided for @wf_dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get wf_dark_mode;

  /// No description provided for @wf_account_security.
  ///
  /// In en, this message translates to:
  /// **'Account and security'**
  String get wf_account_security;

  /// No description provided for @wf_account_data.
  ///
  /// In en, this message translates to:
  /// **'Account details'**
  String get wf_account_data;

  /// No description provided for @wf_devices_sessions.
  ///
  /// In en, this message translates to:
  /// **'Devices and sessions'**
  String get wf_devices_sessions;

  /// No description provided for @wf_devices_two.
  ///
  /// In en, this message translates to:
  /// **'Two devices'**
  String get wf_devices_two;

  /// No description provided for @wf_change_password.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get wf_change_password;

  /// No description provided for @wf_about_wefaq.
  ///
  /// In en, this message translates to:
  /// **'About Wefaq'**
  String get wf_about_wefaq;

  /// No description provided for @wf_explore_features.
  ///
  /// In en, this message translates to:
  /// **'Explore Wefaq features'**
  String get wf_explore_features;

  /// No description provided for @wf_help_support.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get wf_help_support;

  /// No description provided for @wf_invite_friends.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get wf_invite_friends;

  /// No description provided for @wf_rate_app.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get wf_rate_app;

  /// No description provided for @wf_privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get wf_privacy_policy;

  /// No description provided for @wf_terms.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get wf_terms;

  /// No description provided for @wf_logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get wf_logout;

  /// No description provided for @wf_account_secured.
  ///
  /// In en, this message translates to:
  /// **'Your account is verified and protected with two-factor authentication.'**
  String get wf_account_secured;

  /// No description provided for @wf_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get wf_delete_account;

  /// No description provided for @wf_support_title.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get wf_support_title;

  /// No description provided for @wf_support_agent.
  ///
  /// In en, this message translates to:
  /// **'Wefaq support'**
  String get wf_support_agent;

  /// No description provided for @wf_support_welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wefaq support. Write your question and our team will reply shortly.'**
  String get wf_support_welcome;

  /// No description provided for @wf_message_hint.
  ///
  /// In en, this message translates to:
  /// **'Write your message…'**
  String get wf_message_hint;

  /// No description provided for @wf_support_demo.
  ///
  /// In en, this message translates to:
  /// **'Demo conversation only — no real messages are sent.'**
  String get wf_support_demo;

  /// No description provided for @wf_greeting.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String wf_greeting(String name);

  /// No description provided for @wf_match_percent.
  ///
  /// In en, this message translates to:
  /// **'{value}% match'**
  String wf_match_percent(String value);

  /// No description provided for @wf_name_age.
  ///
  /// In en, this message translates to:
  /// **'{name}, {age}'**
  String wf_name_age(String name, String age);

  /// No description provided for @wf_distance_km.
  ///
  /// In en, this message translates to:
  /// **'{km} km away'**
  String wf_distance_km(String km);

  /// No description provided for @wf_likes_quota.
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {total} likes left today'**
  String wf_likes_quota(String remaining, String total);

  /// No description provided for @wf_price.
  ///
  /// In en, this message translates to:
  /// **'{price} SAR'**
  String wf_price(String price);

  /// No description provided for @wf_story_place_year.
  ///
  /// In en, this message translates to:
  /// **'{place} · {year}'**
  String wf_story_place_year(String place, String year);

  /// No description provided for @wf_unread_count.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String wf_unread_count(String count);

  /// No description provided for @wf_request_photo.
  ///
  /// In en, this message translates to:
  /// **'Request photo reveal'**
  String get wf_request_photo;

  /// No description provided for @wf_strong_match.
  ///
  /// In en, this message translates to:
  /// **'Strong match'**
  String get wf_strong_match;

  /// No description provided for @wf_match_basis.
  ///
  /// In en, this message translates to:
  /// **'Based on values, lifestyle and goals'**
  String get wf_match_basis;

  /// No description provided for @wf_values.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get wf_values;

  /// No description provided for @wf_lifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get wf_lifestyle;

  /// No description provided for @wf_marriage_goals.
  ///
  /// In en, this message translates to:
  /// **'Marriage goals'**
  String get wf_marriage_goals;

  /// No description provided for @wf_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get wf_about;

  /// No description provided for @wf_demo_bio.
  ///
  /// In en, this message translates to:
  /// **'I believe affection starts with clarity and respect, and that family is an essential part of the journey.'**
  String get wf_demo_bio;

  /// No description provided for @wf_photo_requested.
  ///
  /// In en, this message translates to:
  /// **'Photo reveal requested'**
  String get wf_photo_requested;

  /// No description provided for @wf_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get wf_saved;

  /// No description provided for @wf_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get wf_more;

  /// No description provided for @wf_report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get wf_report;

  /// No description provided for @wf_block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get wf_block;

  /// No description provided for @wf_notification_match.
  ///
  /// In en, this message translates to:
  /// **'You have a new 94% match'**
  String get wf_notification_match;

  /// No description provided for @wf_notification_like.
  ///
  /// In en, this message translates to:
  /// **'Someone new showed interest in your profile'**
  String get wf_notification_like;

  /// No description provided for @wf_notification_photo.
  ///
  /// In en, this message translates to:
  /// **'Your photo reveal request was accepted'**
  String get wf_notification_photo;

  /// No description provided for @wf_notification_safety.
  ///
  /// In en, this message translates to:
  /// **'Safety tip: keep the conversation inside Wefaq'**
  String get wf_notification_safety;

  /// No description provided for @wf_time_12m.
  ///
  /// In en, this message translates to:
  /// **'12 minutes ago'**
  String get wf_time_12m;

  /// No description provided for @wf_time_1h.
  ///
  /// In en, this message translates to:
  /// **'1 hour ago'**
  String get wf_time_1h;

  /// No description provided for @wf_time_2d.
  ///
  /// In en, this message translates to:
  /// **'2 days ago'**
  String get wf_time_2d;

  /// No description provided for @wf_feat_likes_5.
  ///
  /// In en, this message translates to:
  /// **'5 likes per day'**
  String get wf_feat_likes_5;

  /// No description provided for @wf_feat_basic_search.
  ///
  /// In en, this message translates to:
  /// **'Basic search'**
  String get wf_feat_basic_search;

  /// No description provided for @wf_feat_no_messages.
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get wf_feat_no_messages;

  /// No description provided for @wf_feat_likes_50.
  ///
  /// In en, this message translates to:
  /// **'50 likes per day'**
  String get wf_feat_likes_50;

  /// No description provided for @wf_feat_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get wf_feat_messages;

  /// No description provided for @wf_feat_advanced_search.
  ///
  /// In en, this message translates to:
  /// **'Advanced search'**
  String get wf_feat_advanced_search;

  /// No description provided for @wf_feat_views_likes.
  ///
  /// In en, this message translates to:
  /// **'Who viewed or liked me'**
  String get wf_feat_views_likes;

  /// No description provided for @wf_feat_compat_score.
  ///
  /// In en, this message translates to:
  /// **'Compatibility score'**
  String get wf_feat_compat_score;

  /// No description provided for @wf_feat_incognito.
  ///
  /// In en, this message translates to:
  /// **'Incognito browsing'**
  String get wf_feat_incognito;

  /// No description provided for @wf_feat_unlimited_likes.
  ///
  /// In en, this message translates to:
  /// **'Unlimited likes'**
  String get wf_feat_unlimited_likes;

  /// No description provided for @wf_feat_priority_search.
  ///
  /// In en, this message translates to:
  /// **'Priority in search'**
  String get wf_feat_priority_search;

  /// No description provided for @wf_feat_vip_badge.
  ///
  /// In en, this message translates to:
  /// **'VIP badge'**
  String get wf_feat_vip_badge;

  /// No description provided for @wf_feat_priority_support.
  ///
  /// In en, this message translates to:
  /// **'Priority support'**
  String get wf_feat_priority_support;

  /// No description provided for @wf_feat_consult_discount.
  ///
  /// In en, this message translates to:
  /// **'Discount on consultations'**
  String get wf_feat_consult_discount;

  /// No description provided for @wf_feat_analytics.
  ///
  /// In en, this message translates to:
  /// **'Detailed analytics'**
  String get wf_feat_analytics;

  /// No description provided for @wf_feat_match_expert.
  ///
  /// In en, this message translates to:
  /// **'Personal match expert'**
  String get wf_feat_match_expert;

  /// No description provided for @wf_invoice_count.
  ///
  /// In en, this message translates to:
  /// **'Two paid invoices'**
  String get wf_invoice_count;

  /// No description provided for @wf_story_1_title.
  ///
  /// In en, this message translates to:
  /// **'Noura & Abdullah'**
  String get wf_story_1_title;

  /// No description provided for @wf_story_1_body.
  ///
  /// In en, this message translates to:
  /// **'They started with shared values and an open conversation about family and the future.'**
  String get wf_story_1_body;

  /// No description provided for @wf_story_2_title.
  ///
  /// In en, this message translates to:
  /// **'Reem & Omar'**
  String get wf_story_2_title;

  /// No description provided for @wf_story_2_body.
  ///
  /// In en, this message translates to:
  /// **'Serious intentions brought them together, along with a calm and honest conversation.'**
  String get wf_story_2_body;

  /// No description provided for @wf_story_3_title.
  ///
  /// In en, this message translates to:
  /// **'Sara & Youssef'**
  String get wf_story_3_title;

  /// No description provided for @wf_story_3_body.
  ///
  /// In en, this message translates to:
  /// **'Their shared values turned into a respectful and clear journey of getting to know each other.'**
  String get wf_story_3_body;

  /// No description provided for @wf_chat_opening.
  ///
  /// In en, this message translates to:
  /// **'Hello Sara, it was a pleasure to match with you'**
  String get wf_chat_opening;

  /// No description provided for @wf_chat_thanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your honesty and clarity'**
  String get wf_chat_thanks;

  /// No description provided for @wf_support_message_1.
  ///
  /// In en, this message translates to:
  /// **'Hello, I have a question about privacy settings.'**
  String get wf_support_message_1;

  /// No description provided for @wf_support_message_2.
  ///
  /// In en, this message translates to:
  /// **'Of course — share the details and we will help you.'**
  String get wf_support_message_2;

  /// No description provided for @wf_demo_content.
  ///
  /// In en, this message translates to:
  /// **'Demo content'**
  String get wf_demo_content;

  /// No description provided for @wf_coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get wf_coming_soon;

  /// No description provided for @wf_learn_more.
  ///
  /// In en, this message translates to:
  /// **'Learn more'**
  String get wf_learn_more;

  /// No description provided for @wf_under_review.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get wf_under_review;

  /// No description provided for @wf_current_membership.
  ///
  /// In en, this message translates to:
  /// **'Current membership'**
  String get wf_current_membership;

  /// No description provided for @wf_account_info_photos.
  ///
  /// In en, this message translates to:
  /// **'My info and photos'**
  String get wf_account_info_photos;

  /// No description provided for @wf_preview_profile.
  ///
  /// In en, this message translates to:
  /// **'Preview my profile'**
  String get wf_preview_profile;

  /// No description provided for @wf_invoices_payments.
  ///
  /// In en, this message translates to:
  /// **'Invoices and payments'**
  String get wf_invoices_payments;

  /// No description provided for @wf_service_offline.
  ///
  /// In en, this message translates to:
  /// **'Offline visibility service'**
  String get wf_service_offline;

  /// No description provided for @wf_service_offline_desc.
  ///
  /// In en, this message translates to:
  /// **'Use the app without showing your online status'**
  String get wf_service_offline_desc;

  /// No description provided for @wf_saudi.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get wf_saudi;

  /// No description provided for @wf_uae.
  ///
  /// In en, this message translates to:
  /// **'United Arab Emirates'**
  String get wf_uae;

  /// No description provided for @wf_jordan.
  ///
  /// In en, this message translates to:
  /// **'Jordan'**
  String get wf_jordan;

  /// No description provided for @wf_price_unit.
  ///
  /// In en, this message translates to:
  /// **'SAR / month'**
  String get wf_price_unit;

  /// No description provided for @wf_download_invoice.
  ///
  /// In en, this message translates to:
  /// **'Download invoice'**
  String get wf_download_invoice;

  /// No description provided for @wf_invoice_downloaded.
  ///
  /// In en, this message translates to:
  /// **'Invoice downloaded'**
  String get wf_invoice_downloaded;

  /// No description provided for @wf_view_all.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get wf_view_all;

  /// No description provided for @wf_account_review_note.
  ///
  /// In en, this message translates to:
  /// **'Your account is verified and protected with two-factor authentication.'**
  String get wf_account_review_note;

  /// No description provided for @wf_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get wf_english;

  /// No description provided for @wf_riyadh.
  ///
  /// In en, this message translates to:
  /// **'Riyadh'**
  String get wf_riyadh;

  /// No description provided for @wf_interior_designer.
  ///
  /// In en, this message translates to:
  /// **'Interior designer'**
  String get wf_interior_designer;

  /// No description provided for @wf_chat_message_hint.
  ///
  /// In en, this message translates to:
  /// **'Type your message here…'**
  String get wf_chat_message_hint;

  /// No description provided for @wf_chat_no_messages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get wf_chat_no_messages;

  /// No description provided for @wf_chat_no_messages_desc.
  ///
  /// In en, this message translates to:
  /// **'Start the conversation with a respectful salam.'**
  String get wf_chat_no_messages_desc;

  /// No description provided for @wf_chat_view_profile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get wf_chat_view_profile;

  /// No description provided for @wf_chat_send.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get wf_chat_send;

  /// No description provided for @wf_greeting_plain.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get wf_greeting_plain;

  /// No description provided for @wf_guest_member.
  ///
  /// In en, this message translates to:
  /// **'Wefaq member'**
  String get wf_guest_member;

  /// No description provided for @wf_male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get wf_male;

  /// No description provided for @wf_female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get wf_female;

  /// No description provided for @wf_select_date.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get wf_select_date;

  /// No description provided for @wf_first_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mohammed'**
  String get wf_first_name_hint;

  /// No description provided for @wf_last_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Alotaibi'**
  String get wf_last_name_hint;

  /// No description provided for @wf_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get wf_email_label;

  /// No description provided for @wf_phone_label.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get wf_phone_label;

  /// No description provided for @wf_verification_code_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter verification code'**
  String get wf_verification_code_hint;

  /// No description provided for @wf_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get wf_edit_title;

  /// No description provided for @wf_edit_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your details and choose what others see.'**
  String get wf_edit_subtitle;

  /// No description provided for @wf_edit_completion.
  ///
  /// In en, this message translates to:
  /// **'Profile completion'**
  String get wf_edit_completion;

  /// No description provided for @wf_edit_updates.
  ///
  /// In en, this message translates to:
  /// **'Updates as you progress'**
  String get wf_edit_updates;

  /// No description provided for @wf_edit_save.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get wf_edit_save;

  /// No description provided for @wf_edit_saved.
  ///
  /// In en, this message translates to:
  /// **'Your changes are saved'**
  String get wf_edit_saved;

  /// No description provided for @wf_edit_not_set.
  ///
  /// In en, this message translates to:
  /// **'Not added yet'**
  String get wf_edit_not_set;

  /// No description provided for @wf_edit_complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get wf_edit_complete;

  /// No description provided for @wf_edit_incomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get wf_edit_incomplete;

  /// No description provided for @wf_edit_preview.
  ///
  /// In en, this message translates to:
  /// **'Preview as others see it'**
  String get wf_edit_preview;

  /// No description provided for @wf_edit_private_note.
  ///
  /// In en, this message translates to:
  /// **'Contact details and documents never appear on your public profile.'**
  String get wf_edit_private_note;

  /// No description provided for @wf_edit_discard_title.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get wf_edit_discard_title;

  /// No description provided for @wf_edit_discard_body.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t saved the changes in this section.'**
  String get wf_edit_discard_body;

  /// No description provided for @wf_edit_discard_keep.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get wf_edit_discard_keep;

  /// No description provided for @wf_edit_discard_leave.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get wf_edit_discard_leave;

  /// No description provided for @wf_edit_section_basic.
  ///
  /// In en, this message translates to:
  /// **'Basic information'**
  String get wf_edit_section_basic;

  /// No description provided for @wf_edit_section_basic_sub.
  ///
  /// In en, this message translates to:
  /// **'Name, age, location and marital status'**
  String get wf_edit_section_basic_sub;

  /// No description provided for @wf_edit_section_education.
  ///
  /// In en, this message translates to:
  /// **'Education and work'**
  String get wf_edit_section_education;

  /// No description provided for @wf_edit_section_education_sub.
  ///
  /// In en, this message translates to:
  /// **'Qualification and career'**
  String get wf_edit_section_education_sub;

  /// No description provided for @wf_edit_section_appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get wf_edit_section_appearance;

  /// No description provided for @wf_edit_section_appearance_sub.
  ///
  /// In en, this message translates to:
  /// **'Height, build and features'**
  String get wf_edit_section_appearance_sub;

  /// No description provided for @wf_edit_section_lifestyle_sub.
  ///
  /// In en, this message translates to:
  /// **'Habits and interests'**
  String get wf_edit_section_lifestyle_sub;

  /// No description provided for @wf_edit_section_values_sub.
  ///
  /// In en, this message translates to:
  /// **'Personal choices, privately'**
  String get wf_edit_section_values_sub;

  /// No description provided for @wf_edit_section_partner.
  ///
  /// In en, this message translates to:
  /// **'Life partner'**
  String get wf_edit_section_partner;

  /// No description provided for @wf_edit_section_partner_sub.
  ///
  /// In en, this message translates to:
  /// **'What you prefer and what is essential'**
  String get wf_edit_section_partner_sub;

  /// No description provided for @wf_edit_section_guardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian or companion'**
  String get wf_edit_section_guardian;

  /// No description provided for @wf_edit_section_guardian_sub.
  ///
  /// In en, this message translates to:
  /// **'Family support at your choice'**
  String get wf_edit_section_guardian_sub;

  /// No description provided for @wf_edit_section_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and visibility'**
  String get wf_edit_section_privacy;

  /// No description provided for @wf_edit_section_privacy_sub.
  ///
  /// In en, this message translates to:
  /// **'Control what appears on your profile'**
  String get wf_edit_section_privacy_sub;

  /// No description provided for @wf_edit_photos_title.
  ///
  /// In en, this message translates to:
  /// **'Photos and identity'**
  String get wf_edit_photos_title;

  /// No description provided for @wf_edit_identity.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get wf_edit_identity;

  /// No description provided for @wf_edit_housing.
  ///
  /// In en, this message translates to:
  /// **'Living arrangement'**
  String get wf_edit_housing;

  /// No description provided for @wf_edit_degree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get wf_edit_degree;

  /// No description provided for @wf_edit_major.
  ///
  /// In en, this message translates to:
  /// **'Major'**
  String get wf_edit_major;

  /// No description provided for @wf_edit_university.
  ///
  /// In en, this message translates to:
  /// **'University or institution'**
  String get wf_edit_university;

  /// No description provided for @wf_edit_job.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get wf_edit_job;

  /// No description provided for @wf_edit_sector.
  ///
  /// In en, this message translates to:
  /// **'Work sector'**
  String get wf_edit_sector;

  /// No description provided for @wf_edit_employment.
  ///
  /// In en, this message translates to:
  /// **'Employment status'**
  String get wf_edit_employment;

  /// No description provided for @wf_edit_height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get wf_edit_height;

  /// No description provided for @wf_edit_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight range'**
  String get wf_edit_weight;

  /// No description provided for @wf_edit_build.
  ///
  /// In en, this message translates to:
  /// **'Body build'**
  String get wf_edit_build;

  /// No description provided for @wf_edit_skin.
  ///
  /// In en, this message translates to:
  /// **'Skin tone'**
  String get wf_edit_skin;

  /// No description provided for @wf_edit_eyes.
  ///
  /// In en, this message translates to:
  /// **'Eye color'**
  String get wf_edit_eyes;

  /// No description provided for @wf_edit_smoking.
  ///
  /// In en, this message translates to:
  /// **'Smoking'**
  String get wf_edit_smoking;

  /// No description provided for @wf_edit_hobbies.
  ///
  /// In en, this message translates to:
  /// **'Hobbies and interests'**
  String get wf_edit_hobbies;

  /// No description provided for @wf_edit_sport.
  ///
  /// In en, this message translates to:
  /// **'Physical activity'**
  String get wf_edit_sport;

  /// No description provided for @wf_edit_travel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get wf_edit_travel;

  /// No description provided for @wf_edit_sect.
  ///
  /// In en, this message translates to:
  /// **'Sect'**
  String get wf_edit_sect;

  /// No description provided for @wf_edit_show_sect.
  ///
  /// In en, this message translates to:
  /// **'Show my sect on my profile'**
  String get wf_edit_show_sect;

  /// No description provided for @wf_edit_partner_marital.
  ///
  /// In en, this message translates to:
  /// **'Accepted marital status'**
  String get wf_edit_partner_marital;

  /// No description provided for @wf_edit_partner_age.
  ///
  /// In en, this message translates to:
  /// **'Preferred age'**
  String get wf_edit_partner_age;

  /// No description provided for @wf_edit_partner_height.
  ///
  /// In en, this message translates to:
  /// **'Preferred height'**
  String get wf_edit_partner_height;

  /// No description provided for @wf_edit_partner_children.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get wf_edit_partner_children;

  /// No description provided for @wf_edit_partner_readiness.
  ///
  /// In en, this message translates to:
  /// **'Readiness for marriage'**
  String get wf_edit_partner_readiness;

  /// No description provided for @wf_edit_guardian_enabled.
  ///
  /// In en, this message translates to:
  /// **'I have a guardian or companion'**
  String get wf_edit_guardian_enabled;

  /// No description provided for @wf_edit_guardian_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get wf_edit_guardian_name;

  /// No description provided for @wf_edit_guardian_relation.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get wf_edit_guardian_relation;

  /// No description provided for @wf_edit_guardian_phone.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get wf_edit_guardian_phone;

  /// No description provided for @wf_edit_contact_owner.
  ///
  /// In en, this message translates to:
  /// **'Contact number owner'**
  String get wf_edit_contact_owner;

  /// No description provided for @wf_edit_contact_phone.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get wf_edit_contact_phone;

  /// No description provided for @wf_edit_contact_phone_hint.
  ///
  /// In en, this message translates to:
  /// **'Shown only after both sides agree to a serious match.'**
  String get wf_edit_contact_phone_hint;

  /// No description provided for @wf_edit_health_note.
  ///
  /// In en, this message translates to:
  /// **'Health and access needs'**
  String get wf_edit_health_note;

  /// No description provided for @wf_edit_routine.
  ///
  /// In en, this message translates to:
  /// **'Your daily routine'**
  String get wf_edit_routine;

  /// No description provided for @wf_edit_routine_hint.
  ///
  /// In en, this message translates to:
  /// **'Work hours, sleep, and how your week usually looks.'**
  String get wf_edit_routine_hint;

  /// No description provided for @wf_edit_traits.
  ///
  /// In en, this message translates to:
  /// **'Traits that describe you'**
  String get wf_edit_traits;

  /// No description provided for @wf_edit_communication.
  ///
  /// In en, this message translates to:
  /// **'Preferred way to communicate'**
  String get wf_edit_communication;

  /// No description provided for @wf_edit_readiness.
  ///
  /// In en, this message translates to:
  /// **'Readiness for marriage'**
  String get wf_edit_readiness;

  /// No description provided for @wf_edit_children.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get wf_edit_children;

  /// No description provided for @wf_edit_family.
  ///
  /// In en, this message translates to:
  /// **'Family involvement'**
  String get wf_edit_family;

  /// No description provided for @wf_edit_partner_nationality.
  ///
  /// In en, this message translates to:
  /// **'Preferred nationality'**
  String get wf_edit_partner_nationality;

  /// No description provided for @wf_edit_partner_city.
  ///
  /// In en, this message translates to:
  /// **'Preferred city'**
  String get wf_edit_partner_city;

  /// No description provided for @wf_edit_photo_visibility.
  ///
  /// In en, this message translates to:
  /// **'Photo visibility'**
  String get wf_edit_photo_visibility;

  /// No description provided for @wf_edit_allow_photo_requests.
  ///
  /// In en, this message translates to:
  /// **'Allow photo reveal requests'**
  String get wf_edit_allow_photo_requests;

  /// No description provided for @wf_edit_show_in_public.
  ///
  /// In en, this message translates to:
  /// **'Show my profile in search results'**
  String get wf_edit_show_in_public;

  /// No description provided for @wf_opt_saudi.
  ///
  /// In en, this message translates to:
  /// **'Saudi'**
  String get wf_opt_saudi;

  /// No description provided for @wf_opt_egyptian.
  ///
  /// In en, this message translates to:
  /// **'Egyptian'**
  String get wf_opt_egyptian;

  /// No description provided for @wf_opt_jordanian.
  ///
  /// In en, this message translates to:
  /// **'Jordanian'**
  String get wf_opt_jordanian;

  /// No description provided for @wf_opt_syrian.
  ///
  /// In en, this message translates to:
  /// **'Syrian'**
  String get wf_opt_syrian;

  /// No description provided for @wf_opt_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get wf_opt_other;

  /// No description provided for @wf_opt_housing_family.
  ///
  /// In en, this message translates to:
  /// **'With family'**
  String get wf_opt_housing_family;

  /// No description provided for @wf_opt_housing_alone.
  ///
  /// In en, this message translates to:
  /// **'Independent'**
  String get wf_opt_housing_alone;

  /// No description provided for @wf_opt_housing_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get wf_opt_housing_other;

  /// No description provided for @wf_opt_never.
  ///
  /// In en, this message translates to:
  /// **'Never married'**
  String get wf_opt_never;

  /// No description provided for @wf_opt_diploma.
  ///
  /// In en, this message translates to:
  /// **'Diploma'**
  String get wf_opt_diploma;

  /// No description provided for @wf_opt_bachelor.
  ///
  /// In en, this message translates to:
  /// **'Bachelor'**
  String get wf_opt_bachelor;

  /// No description provided for @wf_opt_master.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get wf_opt_master;

  /// No description provided for @wf_opt_phd.
  ///
  /// In en, this message translates to:
  /// **'Doctorate'**
  String get wf_opt_phd;

  /// No description provided for @wf_opt_sector_private.
  ///
  /// In en, this message translates to:
  /// **'Private sector'**
  String get wf_opt_sector_private;

  /// No description provided for @wf_opt_sector_public.
  ///
  /// In en, this message translates to:
  /// **'Public sector'**
  String get wf_opt_sector_public;

  /// No description provided for @wf_opt_sector_nonprofit.
  ///
  /// In en, this message translates to:
  /// **'Non-profit'**
  String get wf_opt_sector_nonprofit;

  /// No description provided for @wf_opt_emp_employed.
  ///
  /// In en, this message translates to:
  /// **'Employed'**
  String get wf_opt_emp_employed;

  /// No description provided for @wf_opt_emp_freelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get wf_opt_emp_freelance;

  /// No description provided for @wf_opt_emp_student.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get wf_opt_emp_student;

  /// No description provided for @wf_opt_emp_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get wf_opt_emp_other;

  /// No description provided for @wf_opt_build_slim.
  ///
  /// In en, this message translates to:
  /// **'Slim'**
  String get wf_opt_build_slim;

  /// No description provided for @wf_opt_build_average.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get wf_opt_build_average;

  /// No description provided for @wf_opt_build_athletic.
  ///
  /// In en, this message translates to:
  /// **'Athletic'**
  String get wf_opt_build_athletic;

  /// No description provided for @wf_opt_build_full.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get wf_opt_build_full;

  /// No description provided for @wf_opt_skin_fair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get wf_opt_skin_fair;

  /// No description provided for @wf_opt_skin_wheat.
  ///
  /// In en, this message translates to:
  /// **'Wheat'**
  String get wf_opt_skin_wheat;

  /// No description provided for @wf_opt_skin_tan.
  ///
  /// In en, this message translates to:
  /// **'Tan'**
  String get wf_opt_skin_tan;

  /// No description provided for @wf_opt_skin_brown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get wf_opt_skin_brown;

  /// No description provided for @wf_opt_eye_brown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get wf_opt_eye_brown;

  /// No description provided for @wf_opt_eye_hazel.
  ///
  /// In en, this message translates to:
  /// **'Hazel'**
  String get wf_opt_eye_hazel;

  /// No description provided for @wf_opt_eye_green.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get wf_opt_eye_green;

  /// No description provided for @wf_opt_eye_blue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get wf_opt_eye_blue;

  /// No description provided for @wf_opt_smoke_no.
  ///
  /// In en, this message translates to:
  /// **'Non-smoker'**
  String get wf_opt_smoke_no;

  /// No description provided for @wf_opt_smoke_yes.
  ///
  /// In en, this message translates to:
  /// **'Smoker'**
  String get wf_opt_smoke_yes;

  /// No description provided for @wf_opt_smoke_quit.
  ///
  /// In en, this message translates to:
  /// **'Quit smoking'**
  String get wf_opt_smoke_quit;

  /// No description provided for @wf_opt_hobby_sport.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get wf_opt_hobby_sport;

  /// No description provided for @wf_opt_hobby_travel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get wf_opt_hobby_travel;

  /// No description provided for @wf_opt_hobby_reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get wf_opt_hobby_reading;

  /// No description provided for @wf_opt_hobby_cooking.
  ///
  /// In en, this message translates to:
  /// **'Cooking'**
  String get wf_opt_hobby_cooking;

  /// No description provided for @wf_opt_hobby_nature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get wf_opt_hobby_nature;

  /// No description provided for @wf_opt_hobby_art.
  ///
  /// In en, this message translates to:
  /// **'Arts'**
  String get wf_opt_hobby_art;

  /// No description provided for @wf_opt_sport_3x.
  ///
  /// In en, this message translates to:
  /// **'3 times a week'**
  String get wf_opt_sport_3x;

  /// No description provided for @wf_opt_sport_daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get wf_opt_sport_daily;

  /// No description provided for @wf_opt_sport_rarely.
  ///
  /// In en, this message translates to:
  /// **'Occasionally'**
  String get wf_opt_sport_rarely;

  /// No description provided for @wf_opt_travel_often.
  ///
  /// In en, this message translates to:
  /// **'Often'**
  String get wf_opt_travel_often;

  /// No description provided for @wf_opt_travel_sometimes.
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get wf_opt_travel_sometimes;

  /// No description provided for @wf_opt_travel_rarely.
  ///
  /// In en, this message translates to:
  /// **'Rarely'**
  String get wf_opt_travel_rarely;

  /// No description provided for @wf_opt_religion_christian.
  ///
  /// In en, this message translates to:
  /// **'Christian'**
  String get wf_opt_religion_christian;

  /// No description provided for @wf_opt_religion_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get wf_opt_religion_other;

  /// No description provided for @wf_opt_sect_sunni.
  ///
  /// In en, this message translates to:
  /// **'Sunni'**
  String get wf_opt_sect_sunni;

  /// No description provided for @wf_opt_sect_shia.
  ///
  /// In en, this message translates to:
  /// **'Shia'**
  String get wf_opt_sect_shia;

  /// No description provided for @wf_opt_sect_ibadi.
  ///
  /// In en, this message translates to:
  /// **'Ibadi'**
  String get wf_opt_sect_ibadi;

  /// No description provided for @wf_opt_sect_private.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get wf_opt_sect_private;

  /// No description provided for @wf_opt_children_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes, God willing'**
  String get wf_opt_children_yes;

  /// No description provided for @wf_opt_children_later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get wf_opt_children_later;

  /// No description provided for @wf_opt_ready_soon.
  ///
  /// In en, this message translates to:
  /// **'Within 6–12 months'**
  String get wf_opt_ready_soon;

  /// No description provided for @wf_opt_ready_open.
  ///
  /// In en, this message translates to:
  /// **'Open to the right time'**
  String get wf_opt_ready_open;

  /// No description provided for @wf_opt_ready_unsure.
  ///
  /// In en, this message translates to:
  /// **'Not decided yet'**
  String get wf_opt_ready_unsure;

  /// No description provided for @wf_opt_rel_father.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get wf_opt_rel_father;

  /// No description provided for @wf_opt_rel_mother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get wf_opt_rel_mother;

  /// No description provided for @wf_opt_rel_brother.
  ///
  /// In en, this message translates to:
  /// **'Brother'**
  String get wf_opt_rel_brother;

  /// No description provided for @wf_opt_rel_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get wf_opt_rel_other;

  /// No description provided for @wf_opt_photo_public.
  ///
  /// In en, this message translates to:
  /// **'Visible to everyone'**
  String get wf_opt_photo_public;

  /// No description provided for @wf_opt_photo_blurred.
  ///
  /// In en, this message translates to:
  /// **'Blurred until I approve'**
  String get wf_opt_photo_blurred;

  /// No description provided for @wf_opt_photo_hidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get wf_opt_photo_hidden;

  /// No description provided for @wf_demo_major.
  ///
  /// In en, this message translates to:
  /// **'Interior design'**
  String get wf_demo_major;

  /// No description provided for @wf_demo_university.
  ///
  /// In en, this message translates to:
  /// **'King Saud University'**
  String get wf_demo_university;

  /// No description provided for @wf_demo_guardian_name.
  ///
  /// In en, this message translates to:
  /// **'Mohammed Alotaibi'**
  String get wf_demo_guardian_name;

  /// No description provided for @wf_unit_cm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get wf_unit_cm;

  /// No description provided for @wf_unit_kg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get wf_unit_kg;

  /// No description provided for @wf_unit_year.
  ///
  /// In en, this message translates to:
  /// **'yrs'**
  String get wf_unit_year;

  /// No description provided for @wf_opt_flexible.
  ///
  /// In en, this message translates to:
  /// **'Flexible'**
  String get wf_opt_flexible;

  /// No description provided for @wf_reg_title.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get wf_reg_title;

  /// No description provided for @wf_reg_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your contact details are never shown to anyone.'**
  String get wf_reg_subtitle;

  /// No description provided for @wf_reg_phone_tab.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get wf_reg_phone_tab;

  /// No description provided for @wf_reg_email_tab.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get wf_reg_email_tab;

  /// No description provided for @wf_reg_phone_label.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get wf_reg_phone_label;

  /// No description provided for @wf_reg_phone_hint.
  ///
  /// In en, this message translates to:
  /// **'5X XXX XXXX'**
  String get wf_reg_phone_hint;

  /// No description provided for @wf_reg_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get wf_reg_email_label;

  /// No description provided for @wf_reg_gender_label.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get wf_reg_gender_label;

  /// No description provided for @wf_reg_gender_hint.
  ///
  /// In en, this message translates to:
  /// **'This helps us show the right profile options and partner preferences.'**
  String get wf_reg_gender_hint;

  /// No description provided for @wf_reg_gender_required.
  ///
  /// In en, this message translates to:
  /// **'Select your gender'**
  String get wf_reg_gender_required;

  /// No description provided for @wf_reg_continue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get wf_reg_continue;

  /// No description provided for @wf_reg_have_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get wf_reg_have_account;

  /// No description provided for @wf_reg_sign_in_link.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get wf_reg_sign_in_link;

  /// No description provided for @wf_reg_google.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get wf_reg_google;

  /// No description provided for @wf_reg_apple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get wf_reg_apple;

  /// No description provided for @wf_reg_invalid_phone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid mobile number'**
  String get wf_reg_invalid_phone;

  /// No description provided for @wf_reg_invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get wf_reg_invalid_email;

  /// No description provided for @wf_reg_code_sent.
  ///
  /// In en, this message translates to:
  /// **'Verification code sent'**
  String get wf_reg_code_sent;

  /// No description provided for @wf_reg_send_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the verification code'**
  String get wf_reg_send_failed;

  /// No description provided for @wf_reg_rate_limited_male.
  ///
  /// In en, this message translates to:
  /// **'A code may already have been sent. Enter the latest code you received, or wait before requesting another.'**
  String get wf_reg_rate_limited_male;

  /// No description provided for @wf_reg_rate_limited_female.
  ///
  /// In en, this message translates to:
  /// **'A code may already have been sent. Enter the latest code you received, or wait before requesting another.'**
  String get wf_reg_rate_limited_female;

  /// No description provided for @wf_otp_title_male.
  ///
  /// In en, this message translates to:
  /// **'Verify the code'**
  String get wf_otp_title_male;

  /// No description provided for @wf_otp_title_female.
  ///
  /// In en, this message translates to:
  /// **'Verify the code'**
  String get wf_otp_title_female;

  /// No description provided for @wf_otp_subtitle.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to'**
  String get wf_otp_subtitle;

  /// No description provided for @wf_otp_change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get wf_otp_change;

  /// No description provided for @wf_otp_verify_male.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get wf_otp_verify_male;

  /// No description provided for @wf_otp_verify_female.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get wf_otp_verify_female;

  /// No description provided for @wf_otp_no_code.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code?'**
  String get wf_otp_no_code;

  /// No description provided for @wf_otp_resend_in.
  ///
  /// In en, this message translates to:
  /// **'Resend in {time}'**
  String wf_otp_resend_in(String time);

  /// No description provided for @wf_otp_resend.
  ///
  /// In en, this message translates to:
  /// **'Resend the code'**
  String get wf_otp_resend;

  /// No description provided for @wf_otp_privacy_note.
  ///
  /// In en, this message translates to:
  /// **'The Wefaq team will never ask you to share this code.'**
  String get wf_otp_privacy_note;

  /// No description provided for @wf_otp_invalid_male.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get wf_otp_invalid_male;

  /// No description provided for @wf_otp_invalid_female.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get wf_otp_invalid_female;

  /// No description provided for @wf_otp_resend_done.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent'**
  String get wf_otp_resend_done;

  /// No description provided for @wf_otp_missing_args.
  ///
  /// In en, this message translates to:
  /// **'Start again from the sign-up screen'**
  String get wf_otp_missing_args;

  /// No description provided for @wf_consent_title.
  ///
  /// In en, this message translates to:
  /// **'Before we start'**
  String get wf_consent_title;

  /// No description provided for @wf_consent_subtitle.
  ///
  /// In en, this message translates to:
  /// **'The Wefaq community is built on clarity and mutual respect.'**
  String get wf_consent_subtitle;

  /// No description provided for @wf_consent_age.
  ///
  /// In en, this message translates to:
  /// **'I confirm that I am 18 years or older'**
  String get wf_consent_age;

  /// No description provided for @wf_consent_age_note.
  ///
  /// In en, this message translates to:
  /// **'Wefaq is for adults only.'**
  String get wf_consent_age_note;

  /// No description provided for @wf_consent_terms.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Terms of Use.'**
  String get wf_consent_terms;

  /// No description provided for @wf_consent_privacy.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Privacy Policy.'**
  String get wf_consent_privacy;

  /// No description provided for @wf_consent_accept.
  ///
  /// In en, this message translates to:
  /// **'I agree and continue'**
  String get wf_consent_accept;

  /// No description provided for @wf_consent_secure.
  ///
  /// In en, this message translates to:
  /// **'Your data is encrypted and protected'**
  String get wf_consent_secure;

  /// No description provided for @wf_consent_must_accept.
  ///
  /// In en, this message translates to:
  /// **'Please accept all the statements to continue'**
  String get wf_consent_must_accept;

  /// No description provided for @wf_covenant_title.
  ///
  /// In en, this message translates to:
  /// **'The covenant and charter of legitimate marriage'**
  String get wf_covenant_title;

  /// No description provided for @wf_covenant_bismillah.
  ///
  /// In en, this message translates to:
  /// **'In the name of Allah, the Most Gracious, the Most Merciful'**
  String get wf_covenant_bismillah;

  /// No description provided for @wf_covenant_intro.
  ///
  /// In en, this message translates to:
  /// **'I swear by Allah the Almighty, and pledge to Allah, to be truthful and trustworthy in all the information and data I provide through this app. I affirm that my purpose in using the app is to seriously seek legitimate marriage in accordance with Islamic law, aiming to build a family founded on affection, mercy and respect.'**
  String get wf_covenant_intro;

  /// No description provided for @wf_covenant_commitments_title.
  ///
  /// In en, this message translates to:
  /// **'I pledge to the following:'**
  String get wf_covenant_commitments_title;

  /// No description provided for @wf_covenant_point_1.
  ///
  /// In en, this message translates to:
  /// **'Commit to honesty and never provide misleading or false information, photos or data.'**
  String get wf_covenant_point_1;

  /// No description provided for @wf_covenant_point_2.
  ///
  /// In en, this message translates to:
  /// **'Be serious in communication and never use the app for entertainment, games or exploiting others.'**
  String get wf_covenant_point_2;

  /// No description provided for @wf_covenant_point_3.
  ///
  /// In en, this message translates to:
  /// **'Respect all members and protect their dignity and privacy.'**
  String get wf_covenant_point_3;

  /// No description provided for @wf_covenant_point_4.
  ///
  /// In en, this message translates to:
  /// **'Never use the app for unlawful purposes or anything contrary to Islamic morals and etiquette.'**
  String get wf_covenant_point_4;

  /// No description provided for @wf_covenant_point_5.
  ///
  /// In en, this message translates to:
  /// **'Stay within the limits of legitimate interaction and observe Islamic guidelines in communication and getting acquainted.'**
  String get wf_covenant_point_5;

  /// No description provided for @wf_covenant_point_6.
  ///
  /// In en, this message translates to:
  /// **'Never insult, blackmail, delete, or exploit the trust of others in any way.'**
  String get wf_covenant_point_6;

  /// No description provided for @wf_covenant_point_7.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge that marriage is a responsibility and a solemn covenant, not a passing relationship.'**
  String get wf_covenant_point_7;

  /// No description provided for @wf_covenant_closing.
  ///
  /// In en, this message translates to:
  /// **'Allah is my witness to what I say. I pledge to abide by the above and take responsibility for the accuracy of my data.'**
  String get wf_covenant_closing;

  /// No description provided for @wf_covenant_accept.
  ///
  /// In en, this message translates to:
  /// **'I agree and commit'**
  String get wf_covenant_accept;

  /// No description provided for @wf_covenant_must_accept.
  ///
  /// In en, this message translates to:
  /// **'You need to agree to the covenant to continue'**
  String get wf_covenant_must_accept;

  /// No description provided for @wf_pb_step_of.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String wf_pb_step_of(String current, String total);

  /// No description provided for @wf_pb_save_draft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get wf_pb_save_draft;

  /// No description provided for @wf_pb_draft_saved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get wf_pb_draft_saved;

  /// No description provided for @wf_pb_completion.
  ///
  /// In en, this message translates to:
  /// **'Profile completion'**
  String get wf_pb_completion;

  /// No description provided for @wf_pb_completion_hint.
  ///
  /// In en, this message translates to:
  /// **'Updates as you progress'**
  String get wf_pb_completion_hint;

  /// No description provided for @wf_pb_finish.
  ///
  /// In en, this message translates to:
  /// **'Review profile'**
  String get wf_pb_finish;

  /// No description provided for @wf_pb_publish.
  ///
  /// In en, this message translates to:
  /// **'Publish my profile'**
  String get wf_pb_publish;

  /// No description provided for @wf_pb_send_for_review.
  ///
  /// In en, this message translates to:
  /// **'Send for review'**
  String get wf_pb_send_for_review;

  /// No description provided for @wf_pb_publish_note.
  ///
  /// In en, this message translates to:
  /// **'You can keep editing while your profile is under review.'**
  String get wf_pb_publish_note;

  /// No description provided for @wf_pb_published.
  ///
  /// In en, this message translates to:
  /// **'Your profile was sent for review'**
  String get wf_pb_published;

  /// No description provided for @wf_pb_save_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the draft'**
  String get wf_pb_save_failed;

  /// No description provided for @wf_pb_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get wf_pb_required;

  /// No description provided for @wf_pb_optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get wf_pb_optional;

  /// No description provided for @wf_pb_select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get wf_pb_select;

  /// No description provided for @wf_pb_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get wf_pb_clear;

  /// No description provided for @wf_pb_any.
  ///
  /// In en, this message translates to:
  /// **'No preference'**
  String get wf_pb_any;

  /// No description provided for @wf_pb_from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get wf_pb_from;

  /// No description provided for @wf_pb_to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get wf_pb_to;

  /// No description provided for @wf_pb_add_later.
  ///
  /// In en, this message translates to:
  /// **'Add later'**
  String get wf_pb_add_later;

  /// No description provided for @wf_pb_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get wf_pb_edit;

  /// No description provided for @wf_pb_not_set.
  ///
  /// In en, this message translates to:
  /// **'Not added yet'**
  String get wf_pb_not_set;

  /// No description provided for @wf_pb_step1_title.
  ///
  /// In en, this message translates to:
  /// **'Let\'s get to know you'**
  String get wf_pb_step1_title;

  /// No description provided for @wf_pb_step1_sub.
  ///
  /// In en, this message translates to:
  /// **'A few details that help us find the right match.'**
  String get wf_pb_step1_sub;

  /// No description provided for @wf_pb_step2_title.
  ///
  /// In en, this message translates to:
  /// **'Education and work'**
  String get wf_pb_step2_title;

  /// No description provided for @wf_pb_step2_sub.
  ///
  /// In en, this message translates to:
  /// **'Your studies and career path.'**
  String get wf_pb_step2_sub;

  /// No description provided for @wf_pb_step3_title.
  ///
  /// In en, this message translates to:
  /// **'Optional details'**
  String get wf_pb_step3_title;

  /// No description provided for @wf_pb_step3_sub.
  ///
  /// In en, this message translates to:
  /// **'Share only what you are comfortable with.'**
  String get wf_pb_step3_sub;

  /// No description provided for @wf_pb_step4_title.
  ///
  /// In en, this message translates to:
  /// **'Your lifestyle'**
  String get wf_pb_step4_title;

  /// No description provided for @wf_pb_step4_sub.
  ///
  /// In en, this message translates to:
  /// **'Habits and interests that shape your day.'**
  String get wf_pb_step4_sub;

  /// No description provided for @wf_pb_step5_title.
  ///
  /// In en, this message translates to:
  /// **'What sets you apart'**
  String get wf_pb_step5_title;

  /// No description provided for @wf_pb_step5_sub.
  ///
  /// In en, this message translates to:
  /// **'The qualities and intentions that matter to you.'**
  String get wf_pb_step5_sub;

  /// No description provided for @wf_pb_children_plan.
  ///
  /// In en, this message translates to:
  /// **'Readiness to have children'**
  String get wf_pb_children_plan;

  /// No description provided for @wf_pb_step6_title.
  ///
  /// In en, this message translates to:
  /// **'Values and faith'**
  String get wf_pb_step6_title;

  /// No description provided for @wf_pb_step6_sub.
  ///
  /// In en, this message translates to:
  /// **'Your personal choices stay private.'**
  String get wf_pb_step6_sub;

  /// No description provided for @wf_pb_step7_title.
  ///
  /// In en, this message translates to:
  /// **'Life partner preferences'**
  String get wf_pb_step7_title;

  /// No description provided for @wf_pb_step7_sub.
  ///
  /// In en, this message translates to:
  /// **'The qualities you look for in a partner.'**
  String get wf_pb_step7_sub;

  /// No description provided for @wf_pb_step8_title.
  ///
  /// In en, this message translates to:
  /// **'Guardian or companion'**
  String get wf_pb_step8_title;

  /// No description provided for @wf_pb_step8_sub.
  ///
  /// In en, this message translates to:
  /// **'Family support, only if you choose it.'**
  String get wf_pb_step8_sub;

  /// No description provided for @wf_pb_step9_title.
  ///
  /// In en, this message translates to:
  /// **'Your photos and privacy'**
  String get wf_pb_step9_title;

  /// No description provided for @wf_pb_step9_sub.
  ///
  /// In en, this message translates to:
  /// **'You decide who sees your photos.'**
  String get wf_pb_step9_sub;

  /// No description provided for @wf_pb_step10_title.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get wf_pb_step10_title;

  /// No description provided for @wf_pb_step10_sub.
  ///
  /// In en, this message translates to:
  /// **'A private step to keep the community trusted.'**
  String get wf_pb_step10_sub;

  /// No description provided for @wf_pb_step11_title.
  ///
  /// In en, this message translates to:
  /// **'Review your profile'**
  String get wf_pb_step11_title;

  /// No description provided for @wf_pb_step11_sub.
  ///
  /// In en, this message translates to:
  /// **'One last look before publishing.'**
  String get wf_pb_step11_sub;

  /// No description provided for @wf_pb_nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get wf_pb_nationality;

  /// No description provided for @wf_pb_housing.
  ///
  /// In en, this message translates to:
  /// **'Living arrangement'**
  String get wf_pb_housing;

  /// No description provided for @wf_pb_contact_card_title.
  ///
  /// In en, this message translates to:
  /// **'Contact details after a serious agreement'**
  String get wf_pb_contact_card_title;

  /// No description provided for @wf_pb_contact_card_body.
  ///
  /// In en, this message translates to:
  /// **'This number stays private and is only shared after both sides agree and exchange contact details.'**
  String get wf_pb_contact_card_body;

  /// No description provided for @wf_pb_contact_owner.
  ///
  /// In en, this message translates to:
  /// **'Contact number owner'**
  String get wf_pb_contact_owner;

  /// No description provided for @wf_pb_contact_mine.
  ///
  /// In en, this message translates to:
  /// **'My personal number'**
  String get wf_pb_contact_mine;

  /// No description provided for @wf_pb_contact_guardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian\'s number'**
  String get wf_pb_contact_guardian;

  /// No description provided for @wf_pb_contact_number.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get wf_pb_contact_number;

  /// No description provided for @wf_pb_contact_note.
  ///
  /// In en, this message translates to:
  /// **'Your contact number never appears on your public profile or in normal chats.'**
  String get wf_pb_contact_note;

  /// No description provided for @wf_pb_health_title.
  ///
  /// In en, this message translates to:
  /// **'Health and accessibility needs'**
  String get wf_pb_health_title;

  /// No description provided for @wf_pb_health_sub.
  ///
  /// In en, this message translates to:
  /// **'Optional and private'**
  String get wf_pb_health_sub;

  /// No description provided for @wf_pb_health_field.
  ///
  /// In en, this message translates to:
  /// **'Anything we should know?'**
  String get wf_pb_health_field;

  /// No description provided for @wf_pb_routine.
  ///
  /// In en, this message translates to:
  /// **'Daily routine'**
  String get wf_pb_routine;

  /// No description provided for @wf_pb_routine_hint.
  ///
  /// In en, this message translates to:
  /// **'How does your usual day look?'**
  String get wf_pb_routine_hint;

  /// No description provided for @wf_pb_traits.
  ///
  /// In en, this message translates to:
  /// **'Traits that describe you'**
  String get wf_pb_traits;

  /// No description provided for @wf_pb_traits_hint.
  ///
  /// In en, this message translates to:
  /// **'Choose up to 5'**
  String get wf_pb_traits_hint;

  /// No description provided for @wf_pb_max_traits.
  ///
  /// In en, this message translates to:
  /// **'You can choose up to 5 traits'**
  String get wf_pb_max_traits;

  /// No description provided for @wf_pb_trait_faith.
  ///
  /// In en, this message translates to:
  /// **'Committed to faith'**
  String get wf_pb_trait_faith;

  /// No description provided for @wf_pb_trait_family.
  ///
  /// In en, this message translates to:
  /// **'Family first'**
  String get wf_pb_trait_family;

  /// No description provided for @wf_pb_trait_ambitious.
  ///
  /// In en, this message translates to:
  /// **'Ambitious'**
  String get wf_pb_trait_ambitious;

  /// No description provided for @wf_pb_trait_kind.
  ///
  /// In en, this message translates to:
  /// **'Kind-hearted'**
  String get wf_pb_trait_kind;

  /// No description provided for @wf_pb_trait_honest.
  ///
  /// In en, this message translates to:
  /// **'Honest'**
  String get wf_pb_trait_honest;

  /// No description provided for @wf_pb_trait_humorous.
  ///
  /// In en, this message translates to:
  /// **'Humorous'**
  String get wf_pb_trait_humorous;

  /// No description provided for @wf_pb_trait_calm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get wf_pb_trait_calm;

  /// No description provided for @wf_pb_trait_cultured.
  ///
  /// In en, this message translates to:
  /// **'Well-read'**
  String get wf_pb_trait_cultured;

  /// No description provided for @wf_pb_trait_responsible.
  ///
  /// In en, this message translates to:
  /// **'Responsible'**
  String get wf_pb_trait_responsible;

  /// No description provided for @wf_pb_trait_patient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get wf_pb_trait_patient;

  /// No description provided for @wf_pb_communication.
  ///
  /// In en, this message translates to:
  /// **'Preferred communication'**
  String get wf_pb_communication;

  /// No description provided for @wf_pb_comm_messages.
  ///
  /// In en, this message translates to:
  /// **'Messages first'**
  String get wf_pb_comm_messages;

  /// No description provided for @wf_pb_comm_calls.
  ///
  /// In en, this message translates to:
  /// **'Phone calls'**
  String get wf_pb_comm_calls;

  /// No description provided for @wf_pb_comm_meetings.
  ///
  /// In en, this message translates to:
  /// **'Family meetings'**
  String get wf_pb_comm_meetings;

  /// No description provided for @wf_pb_family_involvement.
  ///
  /// In en, this message translates to:
  /// **'Family involvement'**
  String get wf_pb_family_involvement;

  /// No description provided for @wf_pb_family_from_start.
  ///
  /// In en, this message translates to:
  /// **'From the start'**
  String get wf_pb_family_from_start;

  /// No description provided for @wf_pb_family_after.
  ///
  /// In en, this message translates to:
  /// **'After we agree'**
  String get wf_pb_family_after;

  /// No description provided for @wf_pb_family_private.
  ///
  /// In en, this message translates to:
  /// **'Keep it private for now'**
  String get wf_pb_family_private;

  /// No description provided for @wf_pb_partner_family.
  ///
  /// In en, this message translates to:
  /// **'Family and marriage'**
  String get wf_pb_partner_family;

  /// No description provided for @wf_pb_partner_appearance.
  ///
  /// In en, this message translates to:
  /// **'Age and appearance'**
  String get wf_pb_partner_appearance;

  /// No description provided for @wf_pb_partner_location.
  ///
  /// In en, this message translates to:
  /// **'Location and nationality'**
  String get wf_pb_partner_location;

  /// No description provided for @wf_pb_partner_age_range.
  ///
  /// In en, this message translates to:
  /// **'Age range'**
  String get wf_pb_partner_age_range;

  /// No description provided for @wf_pb_partner_height_range.
  ///
  /// In en, this message translates to:
  /// **'Height range'**
  String get wf_pb_partner_height_range;

  /// No description provided for @wf_pb_partner_nationality.
  ///
  /// In en, this message translates to:
  /// **'Preferred nationality'**
  String get wf_pb_partner_nationality;

  /// No description provided for @wf_pb_partner_city.
  ///
  /// In en, this message translates to:
  /// **'Preferred city'**
  String get wf_pb_partner_city;

  /// No description provided for @wf_pb_guardian_note.
  ///
  /// In en, this message translates to:
  /// **'Your guardian is only contacted with your approval.'**
  String get wf_pb_guardian_note;

  /// No description provided for @wf_pb_guardian_off_note.
  ///
  /// In en, this message translates to:
  /// **'You can add a guardian at any time from your profile settings.'**
  String get wf_pb_guardian_off_note;

  /// No description provided for @wf_pb_photos_title.
  ///
  /// In en, this message translates to:
  /// **'Add your photos'**
  String get wf_pb_photos_title;

  /// No description provided for @wf_pb_photos_hint.
  ///
  /// In en, this message translates to:
  /// **'Up to 6 photos. The first is your main photo.'**
  String get wf_pb_photos_hint;

  /// No description provided for @wf_pb_add_photo.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get wf_pb_add_photo;

  /// No description provided for @wf_pb_photo_main.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get wf_pb_photo_main;

  /// No description provided for @wf_pb_photo_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get wf_pb_photo_remove;

  /// No description provided for @wf_pb_photo_permission.
  ///
  /// In en, this message translates to:
  /// **'Photo library access is needed to add photos.'**
  String get wf_pb_photo_permission;

  /// No description provided for @wf_pb_photo_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not add the photo'**
  String get wf_pb_photo_failed;

  /// No description provided for @wf_pb_max_photos.
  ///
  /// In en, this message translates to:
  /// **'You can add up to 6 photos'**
  String get wf_pb_max_photos;

  /// No description provided for @wf_pb_identity_type.
  ///
  /// In en, this message translates to:
  /// **'Identity document'**
  String get wf_pb_identity_type;

  /// No description provided for @wf_pb_identity_national.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get wf_pb_identity_national;

  /// No description provided for @wf_pb_identity_iqama.
  ///
  /// In en, this message translates to:
  /// **'Iqama'**
  String get wf_pb_identity_iqama;

  /// No description provided for @wf_pb_identity_passport.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get wf_pb_identity_passport;

  /// No description provided for @wf_pb_identity_number.
  ///
  /// In en, this message translates to:
  /// **'Document number'**
  String get wf_pb_identity_number;

  /// No description provided for @wf_pb_identity_front.
  ///
  /// In en, this message translates to:
  /// **'Document photo'**
  String get wf_pb_identity_front;

  /// No description provided for @wf_pb_identity_selfie.
  ///
  /// In en, this message translates to:
  /// **'Selfie with the document'**
  String get wf_pb_identity_selfie;

  /// No description provided for @wf_pb_upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get wf_pb_upload;

  /// No description provided for @wf_pb_replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get wf_pb_replace;

  /// No description provided for @wf_pb_identity_note.
  ///
  /// In en, this message translates to:
  /// **'Your documents are private and reviewed only by the Wefaq team.'**
  String get wf_pb_identity_note;

  /// No description provided for @wf_pb_review_hint.
  ///
  /// In en, this message translates to:
  /// **'Make sure everything looks right before publishing.'**
  String get wf_pb_review_hint;

  /// No description provided for @wf_pb_review_about.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get wf_pb_review_about;

  /// No description provided for @wf_pb_review_education.
  ///
  /// In en, this message translates to:
  /// **'Education and work'**
  String get wf_pb_review_education;

  /// No description provided for @wf_pb_review_lifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get wf_pb_review_lifestyle;

  /// No description provided for @wf_pb_review_values.
  ///
  /// In en, this message translates to:
  /// **'Values and faith'**
  String get wf_pb_review_values;

  /// No description provided for @wf_pb_review_partner.
  ///
  /// In en, this message translates to:
  /// **'Life partner'**
  String get wf_pb_review_partner;

  /// No description provided for @wf_pb_review_guardian.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get wf_pb_review_guardian;

  /// No description provided for @wf_pb_review_photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get wf_pb_review_photos;

  /// No description provided for @wf_pb_review_identity.
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get wf_pb_review_identity;

  /// No description provided for @wf_pb_status_file.
  ///
  /// In en, this message translates to:
  /// **'Profile status'**
  String get wf_pb_status_file;

  /// No description provided for @wf_pb_status_draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get wf_pb_status_draft;

  /// No description provided for @wf_pb_status_draft_body.
  ///
  /// In en, this message translates to:
  /// **'Your profile is still a draft. Finish the steps to send it for review.'**
  String get wf_pb_status_draft_body;

  /// No description provided for @wf_pb_status_review.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get wf_pb_status_review;

  /// No description provided for @wf_pb_status_review_body.
  ///
  /// In en, this message translates to:
  /// **'Your profile was sent successfully and is waiting for review. You can keep browsing the app meanwhile.'**
  String get wf_pb_status_review_body;

  /// No description provided for @wf_pb_status_published.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get wf_pb_status_published;

  /// No description provided for @wf_pb_status_published_body.
  ///
  /// In en, this message translates to:
  /// **'Your profile is live. Members can now find you.'**
  String get wf_pb_status_published_body;

  /// No description provided for @wf_pb_status_rejected.
  ///
  /// In en, this message translates to:
  /// **'Changes requested'**
  String get wf_pb_status_rejected;

  /// No description provided for @wf_pb_status_rejected_body.
  ///
  /// In en, this message translates to:
  /// **'We need a small update before your profile can go live.'**
  String get wf_pb_status_rejected_body;

  /// No description provided for @wf_pb_status_complete.
  ///
  /// In en, this message translates to:
  /// **'Profile complete'**
  String get wf_pb_status_complete;

  /// No description provided for @wf_pb_status_sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get wf_pb_status_sent;

  /// No description provided for @wf_pb_status_decision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get wf_pb_status_decision;

  /// No description provided for @wf_pb_timeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get wf_pb_timeline;

  /// No description provided for @wf_pb_explore_app.
  ///
  /// In en, this message translates to:
  /// **'Explore the app'**
  String get wf_pb_explore_app;

  /// No description provided for @wf_pb_resume.
  ///
  /// In en, this message translates to:
  /// **'Continue my profile'**
  String get wf_pb_resume;

  /// No description provided for @wf_pb_status_preview.
  ///
  /// In en, this message translates to:
  /// **'Status previews'**
  String get wf_pb_status_preview;

  /// No description provided for @wf_pb_status_demo_note.
  ///
  /// In en, this message translates to:
  /// **'Statuses are shown to preview the design.'**
  String get wf_pb_status_demo_note;

  /// No description provided for @wf_pb_status_rejection_reason.
  ///
  /// In en, this message translates to:
  /// **'Reviewer note: {reason}'**
  String wf_pb_status_rejection_reason(String reason);

  /// No description provided for @wf_edit_photos_count.
  ///
  /// In en, this message translates to:
  /// **'{count} of 6 photos'**
  String wf_edit_photos_count(String count);

  /// No description provided for @wf_edit_photos_review.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get wf_edit_photos_review;

  /// No description provided for @wf_saved_searches_empty.
  ///
  /// In en, this message translates to:
  /// **'No saved searches yet'**
  String get wf_saved_searches_empty;

  /// No description provided for @wf_favorites_empty.
  ///
  /// In en, this message translates to:
  /// **'No saved profiles yet'**
  String get wf_favorites_empty;

  /// No description provided for @wf_interest_sent.
  ///
  /// In en, this message translates to:
  /// **'Interest sent'**
  String get wf_interest_sent;

  /// No description provided for @wf_present.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get wf_present;

  /// No description provided for @wf_removed_from_saved.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites'**
  String get wf_removed_from_saved;

  /// No description provided for @wf_view_contact.
  ///
  /// In en, this message translates to:
  /// **'View contact details'**
  String get wf_view_contact;

  /// No description provided for @wf_contact_unlocked.
  ///
  /// In en, this message translates to:
  /// **'Contact details unlocked'**
  String get wf_contact_unlocked;

  /// No description provided for @wf_gallery_request.
  ///
  /// In en, this message translates to:
  /// **'Request gallery view'**
  String get wf_gallery_request;

  /// No description provided for @wf_gallery_requested.
  ///
  /// In en, this message translates to:
  /// **'Gallery view requested'**
  String get wf_gallery_requested;

  /// No description provided for @wf_gallery_locked.
  ///
  /// In en, this message translates to:
  /// **'Protected gallery'**
  String get wf_gallery_locked;

  /// No description provided for @wf_block_confirm.
  ///
  /// In en, this message translates to:
  /// **'Block this member? You will no longer see their profile.'**
  String get wf_block_confirm;

  /// No description provided for @wf_blocked.
  ///
  /// In en, this message translates to:
  /// **'Member blocked'**
  String get wf_blocked;

  /// No description provided for @wf_age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get wf_age;

  /// No description provided for @wf_mahr.
  ///
  /// In en, this message translates to:
  /// **'Mahr'**
  String get wf_mahr;

  /// No description provided for @wf_father_occupation.
  ///
  /// In en, this message translates to:
  /// **'Father\'s occupation'**
  String get wf_father_occupation;

  /// No description provided for @wf_mother_occupation.
  ///
  /// In en, this message translates to:
  /// **'Mother\'s occupation'**
  String get wf_mother_occupation;

  /// No description provided for @wf_about_parents.
  ///
  /// In en, this message translates to:
  /// **'About parents'**
  String get wf_about_parents;

  /// No description provided for @wf_about_siblings.
  ///
  /// In en, this message translates to:
  /// **'About siblings'**
  String get wf_about_siblings;

  /// No description provided for @wf_about_relatives.
  ///
  /// In en, this message translates to:
  /// **'About relatives'**
  String get wf_about_relatives;

  /// No description provided for @wf_religious_level.
  ///
  /// In en, this message translates to:
  /// **'Religious level'**
  String get wf_religious_level;

  /// No description provided for @wf_brothers.
  ///
  /// In en, this message translates to:
  /// **'Brothers'**
  String get wf_brothers;

  /// No description provided for @wf_sisters.
  ///
  /// In en, this message translates to:
  /// **'Sisters'**
  String get wf_sisters;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
