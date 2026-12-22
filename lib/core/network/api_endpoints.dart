import '../../app_config.dart';

/// Every backend path in one place.
///
/// Paths are relative to [baseUrl]; `/api` is already part of
/// [AppConfig.BASE_URL]. Endpoints that carry a path parameter use a builder
/// method so callers never concatenate URLs by hand.
abstract final class ApiEndpoints {
  static const String baseUrl = '${AppConfig.BASE_URL}/';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 60);

  /// Sent as `identity_matrix` on authentication calls.
  static final String identityMatrix = AppConfig.purshase_code;

  static String _withId(String path, Object id) =>
      '$path/${Uri.encodeComponent('$id')}';

  // ── Auth & account ──────────────────────────────────────────────────────
  /// `POST signin`
  static const String signIn = 'signin';

  /// `POST signup`
  static const String signUp = 'signup';

  /// `POST logout`
  static const String logout = 'logout';

  /// `POST social-login`
  static const String socialLogin = 'social-login';

  /// `GET user-by-token`
  static const String userByToken = 'user-by-token';

  /// `POST forgot/password`
  static const String forgotPassword = 'forgot/password';

  /// `POST reset/password`
  static const String resetPassword = 'reset/password';

  /// `POST verify/code`
  static const String verifyCode = 'verify/code';

  /// `GET resend-verify/code`
  static const String resendVerifyCode = 'resend-verify/code';

  /// `POST member/change/password`
  static const String changePassword = 'member/change/password';

  /// `POST member/account/deactivate` — sends `deacticvation_status`.
  static const String deactivateAccount = 'member/account/deactivate';

  /// `POST member/account/delete`
  static const String deleteAccount = 'member/account/delete';

  // ── Registration flow ───────────────────────────────────────────────────
  /// `POST registration/verification-code-send`
  static const String registrationSendCode =
      'registration/verification-code-send';

  /// `POST registration/verification-code-confirmation`
  static const String registrationConfirmCode =
      'registration/verification-code-confirmation';

  /// `GET registration/options?gender=&locale=` — aggregate option bundle.
  static const String registrationOptions = 'registration/options';

  /// `POST registration/consent` — optional when consent is not bundled into
  /// `signup`.
  static const String registrationConsent = 'registration/consent';

  // ── Legacy verification gates ───────────────────────────────────────────
  /// `GET member/verification_form`
  static const String verificationForm = 'member/verification_form';

  /// `POST member/verification-info-store` (multipart)
  static const String verificationInfoStore = 'member/verification-info-store';

  /// `GET member/is-approved`
  static const String isApproved = 'member/is-approved';

  // ── App & content ───────────────────────────────────────────────────────
  /// `GET app-check`
  static const String appCheck = 'app-check';

  /// `POST update-device-token`
  static const String deviceToken = 'update-device-token';

  /// `GET app-info`
  static const String appInfo = 'app-info';

  /// `GET addon-check`
  static const String addonCheck = 'addon-check';

  /// `GET feature-check`
  static const String featureCheck = 'feature-check';

  /// `GET static-page`
  static const String staticPage = 'static-page';

  /// `GET blogs`
  static const String blogs = 'blogs';

  /// `POST contact-us`
  static const String contactUs = 'contact-us';

  /// `GET countries` — dial codes and nationalities.
  static const String countries = 'countries';

  /// `GET google-recaptcha` (WebView)
  static const String googleRecaptcha = 'google-recaptcha';

  // ── Profile overview & submission ───────────────────────────────────────
  /// `GET member/profile` — editable profile snapshot (optional companion).
  static const String profile = 'member/profile';

  /// `GET member/dashboard` — account stats and membership card.
  static const String dashboard = 'member/dashboard';

  /// `GET member/profile-dropdown` — legacy dropdown bundle.
  static const String profileDropdown = 'member/profile-dropdown';

  /// `GET member/profile-options` — option bundle for authenticated editing.
  static const String profileOptions = 'member/profile-options';

  /// `POST member/profile/submit` — multipart: `data` JSON string,
  /// `photos[]`, `identity_front`, `identity_selfie`.
  static const String profileSubmit = 'member/profile/submit';

  /// `GET member/profile/status` — review status and rejection reason.
  static const String profileStatus = 'member/profile/status';

  /// `GET member/public-profile/{userId}`
  static String publicProfile(Object userId) =>
      _withId('member/public-profile', userId);

  /// `GET member/member-info/{userId}`
  static String memberInfo(Object userId) =>
      _withId('member/member-info', userId);

  /// `POST member/report-member`
  static const String reportMember = 'member/report-member';

  /// `POST member/view-contact-store`
  static const String viewContactStore = 'member/view-contact-store';

  /// `GET on-behalf` — "registered on behalf of" picker.
  static const String onBehalf = 'on-behalf';

  // ── Manage-profile sections ─────────────────────────────────────────────
  /// `GET member/basic-info`
  static const String basicInfo = 'member/basic-info';

  /// `POST member/basic-info/update` (multipart)
  static const String basicInfoUpdate = 'member/basic-info/update';

  /// `GET member/introduction`
  static const String introduction = 'member/introduction';

  /// `POST member/introduction-update`
  static const String introductionUpdate = 'member/introduction-update';

  /// `GET member/get-email`
  static const String getEmail = 'member/get-email';

  /// `POST member/contact-info/update`
  static const String contactInfoUpdate = 'member/contact-info/update';

  /// `GET member/present/address`
  static const String presentAddress = 'member/present/address';

  /// `GET member/permanent/address`
  static const String permanentAddress = 'member/permanent/address';

  /// `POST member/address/update`
  static const String addressUpdate = 'member/address/update';

  /// `GET member/astronomic`
  static const String astronomic = 'member/astronomic';

  /// `POST member/astronomic/update`
  static const String astronomicUpdate = 'member/astronomic/update';

  /// `GET member/attitude-behavior`
  static const String attitudeBehavior = 'member/attitude-behavior';

  /// `POST member/attitude-behavior/update`
  static const String attitudeBehaviorUpdate = 'member/attitude-behavior/update';

  /// `GET member/career`, `POST member/career`
  static const String career = 'member/career';

  /// `PUT` / `DELETE member/career/{id}`
  static String careerItem(Object id) => _withId(career, id);

  /// `POST member/career-status/update`
  static const String careerStatusUpdate = 'member/career-status/update';

  /// `GET member/education`, `POST member/education`
  static const String education = 'member/education';

  /// `PUT` / `DELETE member/education/{id}`
  static String educationItem(Object id) => _withId(education, id);

  /// `POST member/education-status/update`
  static const String educationStatusUpdate = 'member/education-status/update';

  /// `GET member/family-info`
  static const String familyInfo = 'member/family-info';

  /// `POST member/family-info/update`
  static const String familyInfoUpdate = 'member/family-info/update';

  /// `GET member/hobbies-interests`
  static const String hobbiesInterests = 'member/hobbies-interests';

  /// `POST member/hobbies/update`
  static const String hobbiesUpdate = 'member/hobbies/update';

  /// `GET member/language`
  static const String language = 'member/language';

  /// `POST member/language/update`
  static const String languageUpdate = 'member/language/update';

  /// `GET member/life-style`
  static const String lifeStyle = 'member/life-style';

  /// `POST member/life-style/update`
  static const String lifeStyleUpdate = 'member/life-style/update';

  /// `GET member/partner-expectation`
  static const String partnerExpectation = 'member/partner-expectation';

  /// `POST member/partner-expectation/update`
  static const String partnerExpectationUpdate =
      'member/partner-expectation/update';

  /// `GET member/physical-attributes`
  static const String physicalAttributes = 'member/physical-attributes';

  /// `POST member/physical-attributes/update`
  static const String physicalAttributesUpdate =
      'member/physical-attributes/update';

  /// `GET member/residency-info`
  static const String residencyInfo = 'member/residency-info';

  /// `POST member/residency-info/update`
  static const String residencyInfoUpdate = 'member/residency-info/update';

  /// `GET member/spiritual-background`
  static const String spiritualBackground = 'member/spiritual-background';

  /// `POST member/spiritual-background/update`
  static const String spiritualBackgroundUpdate =
      'member/spiritual-background/update';

  // ── Pickers ─────────────────────────────────────────────────────────────
  /// `GET member/states/{country}`
  static String states(Object country) => _withId('member/states', country);

  /// `GET member/cities/{state}`
  static String cities(Object state) => _withId('member/cities', state);

  /// `GET member/casts/{religion}`
  static String casts(Object religion) => _withId('member/casts', religion);

  /// `GET member/sub-casts/{caste}`
  static String subCasts(Object caste) => _withId('member/sub-casts', caste);

  // ── Discovery, home, search & stories ───────────────────────────────────
  /// `GET member/home-with-login` — signed-in Discover feed.
  static const String homeWithLogin = 'member/home-with-login';

  /// `POST member/member-listing` — search with filters.
  static const String memberListing = 'member/member-listing';

  /// `GET member/matched-profile`
  static const String matchedProfile = 'member/matched-profile';

  /// `GET home/slider` — landing slides.
  static const String landingSlider = 'home/slider';

  /// `GET home/premium-members`
  static const String homePremiumMembers = 'home/premium-members';

  /// `GET home/banner`
  static const String homeBanner = 'home/banner';

  /// `GET home/trusted-by-millions`
  static const String homeTrustedByMillions = 'home/trusted-by-millions';

  /// `GET home/new-members`
  static const String homeNewMembers = 'home/new-members';

  /// `GET home/happy-stories`
  static const String homeHappyStories = 'home/happy-stories';

  /// `GET home/packages`
  static const String homePackages = 'home/packages';

  /// `GET home/reviews`
  static const String homeReviews = 'home/reviews';

  /// `GET home/blogs`
  static const String homeBlogs = 'home/blogs';

  /// `GET happy-stories` — paginated success stories.
  static const String happyStories = 'happy-stories';

  /// `GET member/check-happy-story`
  static const String checkHappyStory = 'member/check-happy-story';

  /// `POST member/happy-story` (multipart)
  static const String createHappyStory = 'member/happy-story';

  // ── Interests, shortlist & ignore ───────────────────────────────────────
  /// `GET member/interest-requests` — members who liked the current member.
  static const String interestRequests = 'member/interest-requests';

  /// `GET member/my-interests` — interests sent by the current member.
  static const String myInterests = 'member/my-interests';

  /// `POST member/express-interest`
  static const String expressInterest = 'member/express-interest';

  /// `POST member/interest-accept`
  static const String interestAccept = 'member/interest-accept';

  /// `POST member/interest-reject`
  static const String interestReject = 'member/interest-reject';

  /// `GET member/my-shortlists`
  static const String myShortlists = 'member/my-shortlists';

  /// `POST member/add-to-shortlist`
  static const String addToShortlist = 'member/add-to-shortlist';

  /// `POST member/remove-from-shortlist`
  static const String removeFromShortlist = 'member/remove-from-shortlist';

  /// `GET member/ignored-user-list`
  static const String ignoredUserList = 'member/ignored-user-list';

  /// `POST member/add-to-ignore-list`
  static const String addToIgnoreList = 'member/add-to-ignore-list';

  /// `POST member/remove-from-ignored-list`
  static const String removeFromIgnoredList = 'member/remove-from-ignored-list';

  // ── Gallery & picture-view requests ─────────────────────────────────────
  /// `GET member/gallery-image`, `POST member/gallery-image` (multipart)
  static const String galleryImage = 'member/gallery-image';

  /// `DELETE member/gallery-image/{id}`
  static String galleryImageItem(Object id) => _withId(galleryImage, id);

  /// `GET` / `POST member/profile-picture-view-request`
  static const String profilePictureViewRequest =
      'member/profile-picture-view-request';

  /// `POST member/profile-picture-view-request/accept`
  static const String profilePictureViewRequestAccept =
      'member/profile-picture-view-request/accept';

  /// `POST member/profile-picture-view-request/reject`
  static const String profilePictureViewRequestReject =
      'member/profile-picture-view-request/reject';

  /// `GET` / `POST member/gallery-image-view-request`
  static const String galleryImageViewRequest =
      'member/gallery-image-view-request';

  /// `POST member/gallery-image-view-request/accept`
  static const String galleryImageViewRequestAccept =
      'member/gallery-image-view-request/accept';

  /// `POST member/gallery-image-view-request/reject`
  static const String galleryImageViewRequestReject =
      'member/gallery-image-view-request/reject';

  // ── Chat & notifications ────────────────────────────────────────────────
  /// `GET member/chat-list`
  static const String chatList = 'member/chat-list';

  /// `GET member/chat-view/{chatId}`
  static String chatView(Object chatId) => _withId('member/chat-view', chatId);

  /// `POST member/chat-reply`
  static const String chatReply = 'member/chat-reply';

  /// `GET member/notifications`
  static const String memberNotifications = 'member/notifications';

  /// `GET member/mark-all-as-read`
  static const String markAllNotificationsRead = 'member/mark-all-as-read';

  // ── Packages, payments, wallet & referral ───────────────────────────────
  /// `GET packages`
  static const String packages = 'packages';

  /// `POST package-details`
  static const String packageDetails = 'package-details';

  /// `POST member/package-purchase` (multipart)
  static const String packagePurchase = 'member/package-purchase';

  /// `GET member/package-purchase-history`
  static const String packagePurchaseHistory = 'member/package-purchase-history';

  /// `GET payment-types`
  static const String paymentTypes = 'payment-types';

  /// `GET member/my-wallet-balance`
  static const String myWalletBalance = 'member/my-wallet-balance';

  /// `GET member/wallet`
  static const String wallet = 'member/wallet';

  /// `POST member/wallet-recharge` (multipart)
  static const String walletRecharge = 'member/wallet-recharge';

  /// `GET member/my-referral-earnings`
  static const String myReferralEarnings = 'member/my-referral-earnings';

  /// `GET member/referral-code`
  static const String referralCode = 'member/referral-code';

  /// `GET member/referred-users`
  static const String referredUsers = 'member/referred-users';

  /// `GET member/wallet-withdraw-request-history`
  static const String walletWithdrawRequestHistory =
      'member/wallet-withdraw-request-history';

  /// `POST member/wallet-withdraw-request-store`
  static const String walletWithdrawRequestStore =
      'member/wallet-withdraw-request-store';

  /// `POST paypal/payment/pay`
  static const String paypalPay = 'paypal/payment/pay';

  /// `POST pay-with-instamojo`
  static const String payWithInstamojo = 'pay-with-instamojo';

  /// `GET phonepe-credentials`
  static const String phonepeCredentials = 'phonepe-credentials';

  /// `POST pay-with-phonepe`
  static const String payWithPhonepe = 'pay-with-phonepe';

  /// `POST phonepe/callbackUrl`
  static const String phonepeCallbackUrl = 'phonepe/callbackUrl';

  /// `POST stripe` (hosted checkout WebView)
  static const String stripe = 'stripe';

  /// `POST razorpay/pay-with-razorpay` (hosted checkout WebView)
  static const String razorpayPay = 'razorpay/pay-with-razorpay';

  /// `POST paytm/index` (hosted checkout WebView)
  static const String paytmIndex = 'paytm/index';

  // ── Support ─────────────────────────────────────────────────────────────
  /// `GET member/my-tickets`
  static const String myTickets = 'member/my-tickets';

  /// `GET member/support-ticket/categories`
  static const String supportTicketCategories =
      'member/support-ticket/categories';

  /// `POST member/support-ticket/store` (multipart)
  static const String supportTicketStore = 'member/support-ticket/store';

  /// `POST member/ticket-reply` (multipart)
  static const String ticketReply = 'member/ticket-reply';

  // ── Guardian ────────────────────────────────────────────────────────────
  /// `GET guardian`
  static const String guardian = 'guardian';

  /// `GET guardian/wards`
  static const String guardianWards = 'guardian/wards';

  /// `GET guardian/incoming-requests`
  static const String guardianIncomingRequests = 'guardian/incoming-requests';

  /// `GET guardian/my-requests`
  static const String guardianMyRequests = 'guardian/my-requests';

  /// `POST guardian/request`
  static const String guardianRequest = 'guardian/request';

  /// `DELETE guardian/request/{id}` — cancel a request.
  static String guardianRequestItem(Object id) =>
      _withId(guardianRequest, id);

  /// `POST guardian/request/{id}/respond`
  static String guardianRequestRespond(Object id) =>
      '${guardianRequestItem(id)}/respond';

  /// `POST guardian/remove`
  static const String guardianRemove = 'guardian/remove';

  // ── Consultations ───────────────────────────────────────────────────────
  /// `GET consultants`
  static const String consultants = 'consultants';

  /// `GET consultants/{id}`
  static String consultantItem(Object id) => _withId(consultants, id);

  /// `POST consultants/{id}/book`
  static String consultantBook(Object id) => '${consultantItem(id)}/book';

  /// `GET consultation-categories`
  static const String consultationCategories = 'consultation-categories';

  /// `GET member/my-consultations`
  static const String myConsultations = 'member/my-consultations';

  /// `GET member/consultations/{id}`
  static String consultationItem(Object id) =>
      _withId('member/consultations', id);

  /// `GET member/consultations/{id}/messages`
  static String consultationMessages(Object id) =>
      '${consultationItem(id)}/messages';

  /// `POST member/consultations/{id}/message`
  static String consultationMessage(Object id) =>
      '${consultationItem(id)}/message';

  /// `POST member/consultations/{id}/cancel`
  static String consultationCancel(Object id) =>
      '${consultationItem(id)}/cancel';

  /// `POST member/consultations/{id}/review`
  static String consultationReview(Object id) =>
      '${consultationItem(id)}/review';
}
