# API endpoints gap report — Wefaq (wesall_app)

Date: 2026-11-24
Base URL: `https://beta.elfnon.com/api/` (`AppConfig.BASE_URL`)
Registry under review: `lib/core/network/api_endpoints.dart` (39 endpoint constants)

> **Update 2026-12-22:** The registry was reconciled with the WEFAQ API reference
> and now covers all legacy-evidenced paths (see §10). The counts and tables in
> §1–§5 describe the pre-reconciliation state from 2026-11-24 and are kept for
> history.

## Scope and method

There is no OpenAPI/Postman file for this backend inside the repository, so the
**contract used here is the set of paths the app can actually call today**: every
`${AppConfig.BASE_URL}/…` literal in `lib/`, dominated by the legacy Aiz layer
(`lib/repository/*`, `lib/redux/libs/*`, `lib/middleware`, `lib/screens`) plus the
response models in `lib/models_response/*` that prove each payload is parsed.

"Missing" therefore means one of:

- **Not in the registry** — the path is called by the legacy app but has no
  constant in `ApiEndpoints`, so any migration of that screen has to invent one.
- **Not implemented** — the constant exists but no data source/cubit calls it
  (the screen is demo data or a legacy Redux bridge).
- **Suspect** — a constant exists whose path has no evidence anywhere in the app;
  most of these look guessed and will 404 if they are ever called.

Legacy caller paths in the tables are relative to `lib/`.

If the backend has been redesigned for Wefaq, drop the new spec in `docs/` and
this diff can be re-run against it.

## 1. At a glance

| Metric | Count |
| --- | --- |
| Distinct backend paths reachable from the app | 154 |
| Endpoint constants declared in `ApiEndpoints` | 39 |
| Legacy paths already covered by a constant | 25 |
| **Legacy paths missing from the registry** | **129** |
| Constants with no evidence in the app (likely wrong) | 13 |
| Constants declared but never referenced anywhere | 26 |
| Constants actually used by the new data sources | 11 |
| Migrated screens with no data layer (demo/local only) | 11 |
| Legacy screens still bridged in the router (endpoint work implied) | 7 |

Only four feature slices call the network today: `auth`, `chat` (inbox only),
`notifications`, `startup`; `profile_builder` persists a local draft.

## 2. What is wired today

| Feature | Endpoint(s) | State |
| --- | --- | --- |
| Startup session restore | `user-by-token` | wired (`AuthCubit.restoreSession`) |
| Landing | `home/slider` | wired (`LandingCubit`) |
| Login | `signin` | wired |
| Forgot / reset password | `forgot/password`, `reset/password` | wired |
| Register (contact verification) | `registration/verification-code-send`, `registration/verification-code-confirmation` | wired |
| Logout | `logout` | wired |
| Chat inbox | `member/chat-list` | wired |
| Notifications | `member/notifications`, `member/mark-all-as-read` | wired |
| Chat conversation | `member/chat-view/{id}`, `member/chat-reply` | declared, still legacy Redux |
| Profile builder / edit profile | — | local `SharedPreferences` draft only |
| Everything else in the shell | — | demo data |

## 3. Endpoints missing from `ApiEndpoints`

129 paths. Priorities: **P0** = a migrated Wefaq screen needs it, **P1** = needed
to retire a legacy bridge, **P2** = legacy-only feature (confirm it is in scope),
**P3** = parity/optional.

### 3.1 App, auth verification, content (10)

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `addon-check` | GET | `repository/app_info_repository.dart` | Startup parity — P2 |
| `feature-check` | GET | `repository/feature_repository.dart` | Feature flags (legacy only) — P2 |
| `static-page` | GET | `repository/app_info_repository.dart` | Terms / privacy / about in Settings — P1 |
| `blogs` | GET | `repository/blog_repository.dart` | Blog list/detail — P3 |
| `contact-us` | POST | `repository/contact_us_repository.dart` | Contact form — P1 |
| `countries` | GET | `repository/country_repository.dart` | Phone dial codes / residency pickers — P0 |
| `google-recaptcha` | GET (WebView) | `screens/auth/signup/signup.dart`, `screens/contact_us/contact_us.dart` | Signup + contact form captcha — P1 |
| `member/verification_form` | GET | `screens/auth/verify/verify_action.dart` | Legacy verification form — P2 |
| `member/verification-info-store` | POST (multipart) | `screens/auth/verify/verify_page.dart` | Legacy verification form — P2 |
| `member/is-approved` | GET | `screens/auth/verify/verify_action.dart` | Verification status gate — P2 |

### 3.2 Profile, manage-profile sections and pickers (42)

All are read/write pairs used by the legacy 18-section manage-profile editor.
The Wefaq profile builder (11 steps) and Edit profile both map onto these.

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `member/dashboard` | GET | `repository/profile_repository.dart` | Account stats card — P0 |
| `member/basic-info` | GET | `repository/manage_profile_repository.dart` | Builder step 1 / Edit profile — P0 |
| `member/basic-info/update` | POST (multipart) | `repository/manage_profile_repository.dart` | Builder step 1 (photo) — P0 |
| `member/introduction` | GET | `repository/manage_profile_repository.dart` | About step — P0 |
| `member/introduction-update` | POST | `repository/manage_profile_repository.dart` | About step — P0 |
| `member/get-email` | GET | `repository/manage_profile_repository.dart` | Contact section — P1 |
| `member/contact-info/update` | POST | `repository/manage_profile_repository.dart` | Contact section — P0 |
| `member/present/address` | GET | `repository/manage_profile_repository.dart` | Address section — P1 |
| `member/permanent/address` | GET | `repository/manage_profile_repository.dart` | Address section — P1 |
| `member/address/update` | POST | `repository/manage_profile_repository.dart` | Address section (both) — P1 |
| `member/astronomic` | GET | `repository/manage_profile_repository.dart` | Astrology section — P0 |
| `member/astronomic/update` | POST | `repository/manage_profile_repository.dart` | Astrology section — P0 |
| `member/attitude-behavior` | GET | `repository/manage_profile_repository.dart` | Values step — P0 |
| `member/attitude-behavior/update` | POST | `repository/manage_profile_repository.dart` | Values step — P0 |
| `member/career` | GET, POST | `repository/manage_profile_repository.dart` | Education & career step (list/create) — P0 |
| `member/career/{id}` | PUT, DELETE | `repository/manage_profile_repository.dart` | Education & career step (edit/remove) — P0 |
| `member/career-status/update` | POST | `repository/career_repository.dart` | Career status shortcut — P1 |
| `member/education` | GET, POST | `repository/manage_profile_repository.dart` | Education & career step — P0 |
| `member/education/{id}` | PUT, DELETE | `repository/manage_profile_repository.dart` | Education & career step — P0 |
| `member/education-status/update` | POST | `repository/education_repository.dart` | Education status shortcut — P1 |
| `member/family-info` | GET | `repository/manage_profile_repository.dart` | Family step — P0 |
| `member/family-info/update` | POST | `repository/manage_profile_repository.dart` | Family step — P0 |
| `member/hobbies-interests` | GET | `repository/manage_profile_repository.dart` | Lifestyle step — P0 |
| `member/hobbies/update` | POST | `repository/manage_profile_repository.dart` | Lifestyle step — P0 |
| `member/language` | GET | `repository/manage_profile_repository.dart` | Lifestyle step — P0 |
| `member/language/update` | POST | `repository/manage_profile_repository.dart` | Lifestyle step — P0 |
| `member/life-style` | GET | `repository/manage_profile_repository.dart` | Lifestyle step — P0 |
| `member/life-style/update` | POST | `repository/manage_profile_repository.dart` | Lifestyle step — P0 |
| `member/partner-expectation` | GET | `repository/manage_profile_repository.dart` | Partner step — P0 |
| `member/partner-expectation/update` | POST | `repository/manage_profile_repository.dart` | Partner step — P0 |
| `member/physical-attributes` | GET | `repository/manage_profile_repository.dart` | Identity step — P0 |
| `member/physical-attributes/update` | POST | `repository/manage_profile_repository.dart` | Identity step — P0 |
| `member/residency-info` | GET | `repository/manage_profile_repository.dart` | Residency section — P0 |
| `member/residency-info/update` | POST | `repository/manage_profile_repository.dart` | Residency section — P0 |
| `member/spiritual-background` | GET | `repository/manage_profile_repository.dart` | Values step — P0 |
| `member/spiritual-background/update` | POST | `repository/manage_profile_repository.dart` | Values step — P0 |
| `member/profile-dropdown` | GET | `repository/drop_down_repository.dart` | Every picker (religion, caste, marital status, …) — P0 |
| `member/states/{country}` | GET | `repository/drop_down_repository.dart` | Residency picker — P0 |
| `member/cities/{state}` | GET | `repository/drop_down_repository.dart` | Residency picker — P0 |
| `member/casts/{religion}` | GET | `repository/drop_down_repository.dart` | Religion → caste picker — P0 |
| `member/sub-casts/{caste}` | GET | `repository/drop_down_repository.dart` | Caste → sub-caste picker — P0 |
| `on-behalf` | GET | `repository/drop_down_repository.dart` | "Registering on behalf of" picker — P0 |

### 3.3 Discovery, home blocks, search, stories (14)

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `member/home-with-login` | GET | `repository/home_repository.dart` | Discover feed (all home sections) — P0 |
| `member/member-listing` | POST | `repository/search_repository.dart` | Search / filters (`/search` not routed yet); filter options come from `member/profile-dropdown` (§3.2) — P0 |
| `member/matched-profile` | GET | `repository/matched_profile_repository.dart` | Matches section — P1 |
| `home/premium-members` | GET | `repository/explore_repository.dart` | Public explore blocks (no Wefaq screen) — P2 |
| `home/banner` | GET | `repository/explore_repository.dart` | Public explore blocks — P2 |
| `home/trusted-by-millions` | GET | `repository/explore_repository.dart` | Public explore blocks — P2 |
| `home/new-members` | GET | `repository/explore_repository.dart` | "Newcomers" row on Discover — P1 |
| `home/happy-stories` | GET | `repository/explore_repository.dart` | Stories teaser — P1 |
| `home/packages` | GET | `repository/explore_repository.dart` | Plans teaser — P2 |
| `home/reviews` | GET | `repository/explore_repository.dart` | Reviews block — P2 |
| `home/blogs` | GET | `repository/explore_repository.dart` | Blog block — P3 |
| `happy-stories` | GET | `repository/happy_story_repository.dart` | Stories tab — P0 |
| `member/check-happy-story` | GET | `repository/happy_story_repository.dart` | Story eligibility — P1 |
| `member/happy-story` | POST (multipart) | `screens/happy_story/.../post_happy_story_middleware.dart` | Publish a story — P1 |

### 3.4 Interests, shortlist, ignore (11)

The Wefaq **Likes** tab has no backend call today.

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `member/interest-requests` | GET | `repository/interest_repository.dart` | "Liked me" — P0 |
| `member/my-interests` | GET | `repository/interest_repository.dart` | Sent interests — P0 |
| `member/express-interest` | POST | `repository/interest_repository.dart` | Like action — P0 |
| `member/interest-accept` | POST | `repository/interest_repository.dart` | Accept — P0 (bridge screen) |
| `member/interest-reject` | POST | `repository/interest_repository.dart` | Reject — P0 (bridge screen) |
| `member/my-shortlists` | GET | `repository/shortlist_repository.dart` | Shortlist / saved — P0 |
| `member/add-to-shortlist` | POST | `repository/shortlist_repository.dart` | Save action — P0 |
| `member/remove-from-shortlist` | POST | `repository/shortlist_repository.dart` | Unsave — P0 |
| `member/ignored-user-list` | GET | `repository/ignore_repository.dart` | Ignored list — P1 |
| `member/add-to-ignore-list` | POST | `repository/ignore_repository.dart` | Ignore action — P1 |
| `member/remove-from-ignored-list` | POST | `repository/ignore_repository.dart` | Un-ignore — P1 |

### 3.5 Gallery, public profile, picture-view requests (11)

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `member/public-profile/{userId}` | GET | `repository/public_profile_repository.dart` | Replace `UserPublicProfile` bridge, demo profile detail — P0 |
| `member/member-info/{userId}` | GET | `redux/libs/member_info/member_info.dart` | Member detail header — P0 |
| `member/report-member` | POST | `repository/report_repository.dart` | Report sheet is a toast today — P0 |
| `member/view-contact-store` | POST | `repository/contact_view_repository.dart` | "View contact" purchase — P1 |
| `member/gallery-image` | GET, POST (multipart) | `repository/gallery_repository.dart` | Gallery step / Edit profile — P0 |
| `member/gallery-image/{id}` | DELETE | `repository/gallery_repository.dart` | Remove photo — P0 |
| `member/profile-picture-view-request` | GET, POST | `repository/public_profile_and_gallery_view_request_repository.dart` | Photo privacy requests, bridge screen — P1 |
| `member/profile-picture-view-request/accept` | POST | same | Accept request — P1 |
| `member/profile-picture-view-request/reject` | POST | same | Reject request — P1 |
| `member/gallery-image-view-request` | GET, POST | same | Gallery privacy requests, bridge screen — P1 |
| `member/gallery-image-view-request/{accept,reject}` | POST | same | Respond to gallery request — P1 |

### 3.6 Packages, wallet, referral, payments (19)

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `package-details` | POST | `repository/package_repository.dart` | Plan detail / checkout — P1 |
| `member/package-purchase` | POST (multipart) | `repository/package_repository.dart`, `payment_repository.dart` | Buy plan / offline payment — P1 |
| `member/package-purchase-history` | GET | `repository/package_repository.dart` | Invoices screen — P1 |
| `member/my-wallet-balance` | GET | `repository/wallet_repository.dart` | Wallet card — P2 |
| `member/wallet` | GET | `repository/wallet_repository.dart` | Wallet history — P2 |
| `member/wallet-recharge` | POST (multipart) | `repository/wallet_repository.dart` | Recharge — P2 |
| `member/my-referral-earnings` | GET | `repository/referral_repository.dart` | Referral earnings — P2 |
| `member/referral-code` | GET | `repository/referral_repository.dart` | Invite code — P2 |
| `member/referred-users` | GET | `repository/referral_repository.dart` | Referred users — P2 |
| `member/wallet-withdraw-request-history` | GET | `repository/referral_repository.dart` | Withdrawals — P2 |
| `member/wallet-withdraw-request-store` | POST | `repository/referral_repository.dart` | Withdraw — P2 |
| `paypal/payment/pay` | POST | `repository/payment_repository.dart` | PayPal checkout — P2 |
| `pay-with-instamojo` | POST | `repository/payment_repository.dart` | Instamojo checkout — P2 |
| `phonepe-credentials` | GET | `screens/payment_methods/phonepe_screen.dart` | PhonePe — P2 |
| `pay-with-phonepe` | POST | `screens/payment_methods/phonepe_screen.dart` | PhonePe — P2 |
| `phonepe/callbackUrl` | POST | `screens/payment_methods/phonepe_screen.dart` | PhonePe callback — P2 |
| `stripe` | WebView | `screens/payment_methods/stripe_screen.dart` | Stripe — P2 |
| `razorpay/pay-with-razorpay` | WebView | `screens/payment_methods/razorpay_screen.dart` | Razorpay — P2 |
| `paytm/index` | WebView | `screens/payment_methods/paytm_screen.dart` | Paytm — P2 |

### 3.7 Support (4)

| Endpoint | Verb | Legacy caller | Needed by / priority |
| --- | --- | --- | --- |
| `member/my-tickets` | GET | `repository/support_ticket_repository.dart` | Support screen (demo today) — P1 |
| `member/support-ticket/categories` | GET | `repository/support_ticket_repository.dart` | New-ticket form — P1 |
| `member/support-ticket/store` | POST (multipart) | `repository/support_ticket_repository.dart` | Create ticket — P1 |
| `member/ticket-reply` | POST (multipart) | `repository/support_ticket_repository.dart` | Reply to ticket — P1 |

### 3.8 Guardian (8) — legacy-only feature

No Wefaq route; only a Guardian step exists in the profile builder. Confirm scope before wiring.

| Endpoint | Verb | Legacy caller |
| --- | --- | --- |
| `guardian` | GET | `repository/guardian_repository.dart` |
| `guardian/wards` | GET | same |
| `guardian/incoming-requests` | GET | same |
| `guardian/my-requests` | GET | same |
| `guardian/request` | POST | same |
| `guardian/request/{id}` | DELETE | same (cancel) |
| `guardian/request/{id}/respond` | POST | same |
| `guardian/remove` | POST | same |

### 3.9 Consultations (10) — legacy-only feature

`lib/screens/consultation` and `lib/models_response/consultation` exist, but no
Wefaq route. Decide keep/drop before adding constants.

| Endpoint | Verb | Legacy caller |
| --- | --- | --- |
| `consultants` | GET | `repository/consultation_repository.dart` |
| `consultants/{id}` | GET | same |
| `consultants/{id}/book` | POST | same |
| `consultation-categories` | GET | same |
| `member/my-consultations` | GET | same |
| `member/consultations/{id}` | GET | same |
| `member/consultations/{id}/messages` | GET | same |
| `member/consultations/{id}/message` | POST | same |
| `member/consultations/{id}/cancel` | POST | same |
| `member/consultations/{id}/review` | POST | same |

## 4. Constants with no backend evidence (fix or remove)

These 13 paths exist only in `api_endpoints.dart`. None of them appears anywhere
else in the app, and none matches the legacy contract. If one of them is ever
used it will 404. Either confirm them against the backend or replace them with
the real paths below.

| Constant | Current value | Real path(s) in the app |
| --- | --- | --- |
| `profile` | `member/profile` | `member/dashboard`, `member/basic-info`, `member/public-profile/{id}` |
| `gallery` | `member/gallery` | `member/gallery-image` |
| `shortlist` | `member/shortlist` | `member/my-shortlists`, `member/add-to-shortlist`, `member/remove-from-shortlist` |
| `ignore` | `member/ignore` | `member/ignored-user-list`, `member/add-to-ignore-list`, `member/remove-from-ignored-list` |
| `interest` | `member/interest` | `member/my-interests`, `member/express-interest`, `member/interest-accept`, `member/interest-reject` |
| `home` | `home` | `member/home-with-login` (+ the public `home/*` blocks) |
| `explore` | `explore` | no such endpoint; Explore was composed from `home/*` |
| `search` | `search` | `member/member-listing` (POST) |
| `matchedProfile` | `matched-profile` | `member/matched-profile` (missing `member/` prefix) |
| `chat` | `chat` | `member/chat-list`, `member/chat-view/{id}`, `member/chat-reply` |
| `notifications` | `notifications` | `member/notifications` (already declared as `memberNotifications`) |
| `wallet` | `wallet` | `member/wallet`, `member/my-wallet-balance` |
| `referral` | `referral` | `member/referral-code`, `member/my-referral-earnings`, `member/referred-users`, … |

## 5. Declared but never referenced (26)

No code reads these constants. Some are real endpoints waiting for their
feature; the rest are the guessed paths from section 4.

| Constant | Reality |
| --- | --- |
| `verifyCode`, `resendVerifyCode` | Real paths (`verify/code` POST, `resend-verify/code` GET) but the new flow uses `registration/*` instead. |
| `changePassword` | Real (`member/change/password`, POST); Settings opens the legacy screen. |
| `deactivateAccount`, `deleteAccount` | Real (both POST); no Wefaq UI or use case. |
| `appCheck` | Real (`app-check`); still called by `middleware/app_check_middleware.dart`, not by the new Dio client. |
| `deviceToken` | Real (`update-device-token`, POST); still called by `helpers/push_notification_service.dart`. |
| `appInfo` | Real (`app-info`, GET); still called by the legacy Redux middleware. |
| `publicProfile` | Path needs the id: `member/public-profile/{userId}`. |
| `chatView`, `chatReply` | Real; used by the legacy chat screen behind `/chat/:chatId`. |
| `packages`, `paymentTypes` | Real; no data layer yet (Packages screen is static). |

That is 13 constants. The other 13 in the count are the guessed paths in section
4. `signUp` and `socialLogin` are not in the 26 — they appear only in
`AuthInterceptor`'s skip-auth list, so they are equally unwired but technically
referenced; see section 7.

## 6. Feature readiness matrix

| Screen / flow | Route | Data today | Endpoints it still needs |
| --- | --- | --- | --- |
| Splash / session restore | `/` | `user-by-token` wired | `app-check`, `app-info` (parity, optional) |
| Onboarding | `/onboarding` | local flag | — |
| Landing | `/landing` | `home/slider` wired | — |
| Login | `/auth/login` | `signin` wired | — |
| Sign up | `/auth/register` | verification-code send only | **`signup`** (account creation), `countries`, `google-recaptcha`, `on-behalf` |
| OTP | `/auth/verify` | verification-code confirmation wired | — |
| Consent / covenant | `/auth/consent`, `/auth/covenant` | local | — |
| Profile builder (11 steps) | `/profile-builder` | local draft, submit only flips status | 3.2 endpoints (or one consolidated submit contract — see §7) |
| Edit profile | `/account/edit-profile` | local draft | same as builder + `member/gallery-image*` |
| Discover | `/discover` | `demoDiscoverProfiles` | `member/home-with-login`, `member/new-members`, `member/profile-dropdown`, `member/member-listing` |
| Profile detail sheet | `/profile` | demo entity passed as `extra` | `member/public-profile/{id}`, `member/member-info/{id}`, `express-interest`, `add-to-shortlist`, `report-member`, `view-contact-store` |
| Likes | `/likes` | `demoDiscoverProfiles` | `member/interest-requests`, `member/my-interests`, shortlist actions. **"Viewed me" has no endpoint in the contract.** |
| Stories | `/stories` | hard-coded demo journeys | `happy-stories`, `member/check-happy-story`, `member/happy-story` |
| Account | `/account` | demo membership/stats | `member/dashboard` |
| Packages | `/packages` | static plan cards | `packages`, `package-details`, `payment-types`, `member/package-purchase` |
| Invoices | `/invoices` | static rows | `member/package-purchase-history` |
| Wallet | `/wallet` — **no route registered** | — | `member/my-wallet-balance`, `member/wallet`, `member/wallet-recharge`, referral endpoints |
| Settings | `/settings` | placeholders + legacy change-password | `member/change/password`, `member/account/deactivate`, `member/account/delete`, `static-page`, `contact-us` |
| Support | `/support` | demo conversation | `member/my-tickets`, `member/support-ticket/*`, `member/ticket-reply` |
| Notifications | `/notifications` | wired | — |
| Chat inbox | `/chat` | wired | — |
| Chat conversation | `/chat/:chatId` | legacy Redux | `member/chat-view/{id}`, `member/chat-reply` (declared) |
| Interests (bridge) | `/interests`, `/interests/requests` | legacy screens | `member/my-interests`, `member/interest-requests`, accept/reject |
| Picture requests (bridge) | `/profile/picture-requests`, `/gallery/picture-requests` | legacy screens | `member/*-view-request*` |
| Public profile (bridge) | `/user/:id` | legacy screen | `member/public-profile/{id}`, `member/member-info/{id}` |
| Change password (bridge) | `/auth/change-password` | legacy screen | `member/change/password` (declared) |

## 7. Functional gaps that are not just missing constants

1. **Account creation is never called.** `SignUpPage` collects only a
   phone/email, sends a verification code and moves to consent; `ApiEndpoints.signUp`
   is never invoked. The legacy `signup` call also sends `first_name`,
   `last_name`, `on_behalf`, `gender`, `date_of_birth`, `password`,
   `password_confirmation`, `referral_code` and `g-recaptcha-response`, none of
   which the new flow collects. Registration currently cannot create an account.
2. **Social sign-in is presentational.** `social-login` is only in the
   interceptor skip-list.
3. **`app-check` is not wired into the new client.** Force-update/maintenance
   handling still lives in `middleware/app_check_middleware.dart`.
4. **App info / add-ons / feature flags are legacy-only.** The new startup never
   calls `app-info`, `addon-check` or `feature-check`.
5. **Push token registration is legacy-only** (`update-device-token` is called
   from `PushNotificationService` through the old repository).
6. **Profile submission is local.** `SubmitProfileUseCase` only sets the draft to
   `underReview`; no endpoint is called, and no Wefaq publish contract exists.
7. **Profile save is local.** `EditProfileCubit` writes the same
   `SharedPreferences` draft; no section endpoint is called.
8. **Profile-detail actions are toasts.** Save, report and the interest actions
   show feedback without calling anything.
9. **Two dead links.** `AppRoutes.search` is pushed by the Discover filter button
   but has no route, and `AppRoutes.wallet` has a constant but no route. Both
   fall into the router's 404 screen.
10. **"Viewed me" has no contract.** The Likes second tab cannot be backed by the
    legacy API (the only picture-related endpoints are privacy requests).
11. **`/verify/code` is unused by the new flow** while its constants remain in
    the registry; confirm which verification flow the backend expects.
12. **No verb/body documentation in the registry.** `ApiEndpoints` is paths-only,
    so the PATCH/POST/PUT/DELETE choice and multipart fields live in the legacy
    repositories. Consider documenting verb + key fields per constant (or a small
    `ApiRequest` record) before the legacy tree is deleted.

## 8. Suggested order of work

Conventions for any new endpoint: keep the path in `ApiEndpoints`, call it from a
feature `RemoteDataSource` through `ApiClient` (never Dio directly), pass a
`CancelToken` from the cubit, and follow the existing
`AuthRemoteDataSource` / `NotificationsRemoteDataSource` pattern for
`_ensureSuccess` and `PaginatedResponse`.

1. **Fix the registry first** — remove or correct the 13 guessed constants (§4),
   add `member/` where missing, and delete duplicates (`notifications`).
2. **Phase 1 — unblock migrated UI**: discovery (`member/home-with-login`,
   `member/member-listing`, `member/profile-dropdown`), profile builder/edit
   (§3.2), likes (§3.4), profile detail (§3.5), stories (§3.3), account
   (`member/dashboard`), packages/invoices (§3.6).
3. **Phase 2 — retire bridges**: interests, picture requests, public profile,
   change password, then delete those router entries from §6.
4. **Phase 3 — parity**: `signup` + recaptcha + countries, `app-check`,
   `app-info`, `addon-check`, `feature-check`, push token.
5. **Phase 4 — decide legacy-only scope**: guardian, consultations, referral,
   wallet, payment gateways, blogs. If they are out of scope, drop the legacy
   repositories and models instead of porting 50+ endpoints.
6. **Before deleting `lib/legacy`/`lib/repository`**: every endpoint in §3 must
   either be in `ApiEndpoints` and called from a feature data source, or be
   deliberately removed from product scope.

## 9. Reproduce the diff

PowerShell, from the repo root:

```powershell
$rx = [regex]'\$\{AppConfig\.BASE_URL\}(/[^"''\s]*)?'
$paths = [System.Collections.Generic.HashSet[string]]::new()
Get-ChildItem -Recurse lib -Include *.dart -File | ForEach-Object {
  $txt = Get-Content -LiteralPath $_.FullName -Raw
  foreach ($m in $rx.Matches($txt)) {
    $p = $m.Groups[1].Value -replace '\?.*$',''
    if ($p -and $p -ne '/') { [void]$paths.Add($p) }
  }
}
$paths | Sort-Object
```

Compare that list with the string values in
`lib/core/network/api_endpoints.dart`.

## 10. Reconciliation update — 2026-12-22

`lib/core/network/api_endpoints.dart` was rewritten after reconciling against
the WEFAQ API reference and the legacy inventory above.

- **Registry** — 143 constants / builder methods, grouped by feature. Every
  legacy-evidenced path in §3 is represented (parameterised paths are builder
  methods using `Uri.encodeComponent`, e.g. `careerItem(id)`,
  `publicProfile(id)`, `chatView(id)`). The 13 guessed constants in §4 were
  removed or corrected (`matchedProfile` is now `member/matched-profile`,
  `wallet` is now `member/wallet`, `profile` is documented as the editable
  snapshot, and the bare `home` / `explore` / `search` / `chat` /
  `notifications` / `referral` / `gallery` / `shortlist` / `ignore` /
  `interest` paths were dropped in favour of the real endpoints).
- **New WEFAQ endpoints added** — `registration/options`,
  `registration/consent`, `member/profile-options`, `member/profile/submit`,
  `member/profile/status`.
- **Wired in this pass**
  - **Profile builder submit / status** — `ProfileRemoteDataSource` sends the
    multipart `POST member/profile/submit` payload (`data` JSON string plus
    `photos[]`, `identity_front`, `identity_selfie`) and reads
    `GET member/profile/status`. `ProfileStatusCubit` / `ProfileStatusPage` now
    render the server review status, `can_edit` gating and the rejection reason;
    the `SharedPreferences` draft remains the offline cache.
  - **Stories** — `StoriesRepository` / `StoriesCubit` / `SuccessStoriesPage`
    load `GET happy-stories?page=` with skeleton loading, retry, empty state,
    pull-to-refresh and infinite scroll; story cards and the detail sheet use
    the server `title`, `details`, `date` and image fields.
- **Still remaining** — every other row in §6 stays as documented: Discover,
  Likes, Account dashboard, profile-detail actions, packages/invoices, support,
  settings actions, manage-profile section saves, guardian, consultations and
  the signup contract (`docs/REGISTER_FLOW_API.md` §5 lists the open product
  decisions).
