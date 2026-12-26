# Registration flow — backend API handoff

**App:** Wefaq (`wesall_app`)
**Date:** 2026-12-01
**Base URL:** `https://mithaq-marriage.com/api` (`lib/app_config.dart`)
**Status:** two contact-verification calls and the gender selection are wired.
Account creation, consent persistence, profile submission and profile status are
**not** wired yet.

This is the contract for the backend team. It records:

- what the app actually does today (no assumptions),
- the target registration flow,
- request/response shapes for every endpoint the flow needs,
- the profile payload produced by the 11-step builder,
- the blocking product decisions that must be settled before the backend can
  finish.

There is no OpenAPI/Postman file in the repository. Everything below is derived
from the current app code. Paths and field names marked **new** are proposed;
confirm them before implementation.

---

## 1. Flow at a glance

```
/auth/register            contact (phone or email) + gender
      │                   POST registration/verification-code-send      ✅ wired
      │                   GET  registration/options (one bundle)         ❌ missing
      ▼
/auth/verify              6-digit OTP
      │                   POST registration/verification-code-confirmation ✅ wired
      ▼
/auth/consent             18+ / Terms / Privacy checkboxes
      │                   no call today                                ❌ missing
      ▼
/auth/covenant            covenant acceptance
      │                   no call today                                ❌ missing
      ▼
/auth/signup (new step)   account fields + verified contact + consent
      │                   POST signup                                   ❌ not called by app
      ▼
/profile-builder          11 steps (profile, photos, identity)
      │                   no call today                                ❌ missing
      ▼
/profile-builder/status   review status
                          no call today                                ❌ missing
```

### Screen inventory

| Route | Screen | What the user enters | Current API | Backend needed |
| --- | --- | --- | --- | --- |
| `/auth/register` | `SignUpPage` | Phone + dial code **or** email, plus gender | `POST registration/verification-code-send` | Code delivery, duplicate-contact check, rate limit, gender-aware option bundle (§4.9) |
| `/auth/verify` | `OtpPage` | 6-digit code, resend after 30 s | `POST registration/verification-code-confirmation` | Code validation, expiry/attempt limits, short-lived `verification_token` |
| `/auth/consent` | `ConsentPage` | Adult confirmation, Terms, Privacy | — | Persist acceptance |
| `/auth/covenant` | `CovenantPage` | Covenant acceptance | — | Persist acceptance |
| `/auth/signup` (new) | — (called from the flow) | Name, DOB, password, contact, gender (already collected) | — | Create account, return session |
| `/profile-builder` | `ProfileBuilderPage` | 11 steps of profile data, photos, identity | — | Save draft / submit profile |
| `/profile-builder/status` | `ProfileStatusPage` | — | — | Fetch review status |

The register flow is public until the account is created. The app's router
currently also marks `/profile-builder` as public
(`lib/core/router/app_routes.dart`); once the backend returns a token, that
route must require a session.

---

## 2. What is implemented today

The entire new registration flow lives in `lib/features/auth` and calls only
two endpoints, both through `AuthRemoteDataSourceImpl`.

| Call | Endpoint | Auth | Request body | Response handling |
| --- | --- | --- | --- | --- |
| Send code | `POST registration/verification-code-send` | public | phone: `country_code` + `phone`; email: `email` | `result`/`success` must not be false; success message from `message`/`msg` |
| Confirm code | `POST registration/verification-code-confirmation` | public | phone: `code` + `phone` (full international); email: `code` + `email` | same as above |

Both calls are in `AuthInterceptor.publicPaths`, so no bearer token is sent.

Important current behaviour:

- `RegistrationCubit` sends the code, then pushes `/auth/verify` with a
  `RegistrationStart` object (contact + gender). A successful confirmation
  only pushes `/auth/consent`; the response is reduced to a message and
  **discarded**. The gender survives through consent and covenant but is not
  sent anywhere yet.
- Gender is required on `/auth/register` (male/female segmented control). It is
  stored as `MemberGender` and mapped to the legacy `/signup` integers `1`/`2`.
- All wizard select lists are hardcoded in
  `lib/features/profile_builder/presentation/widgets/profile_options.dart`.
  Several Arabic labels are gender-inflected and currently have only one form;
  see §4.9 and Appendix A.
- Consent and covenant are local checkboxes only. No call is made.
- The covenant screen navigates straight to `/profile-builder`.
- The profile builder reads/writes a `SharedPreferences` draft
  (`wefaq_profile_draft_v1`). "Send for review" only flips the local status to
  `underReview`; no profile data is sent.
- `ProfileStatusPage` reads the same local draft. There is no server status.
- Photos and identity documents remain local file paths. Nothing is uploaded.

### Why this matters

The flow currently **cannot create a login-capable account**:

- it now collects gender, but still no first name, last name, date of birth or
  password;
- no endpoint returns an access token for the new member;
- the profile builder therefore cannot call authenticated endpoints.

These are the blocking items in §7.

---

## 3. Target call sequence

Recommended order. It matches the existing screen order and keeps the account
creation behind the legal gates.

| # | Call | Auth | Purpose |
| --- | --- | --- | --- |
| 1 | `POST registration/verification-code-send` | public | Send OTP to phone or email |
| 2 | `POST registration/verification-code-confirmation` | public | Verify OTP; return a short-lived `verification_token` |
| 3 | `GET registration/options?gender=…&locale=…` | public | Fetch **all** select lists, ranges and gender policies in one cacheable response (§4.9) |
| 4 | `POST signup` | public, requires `verification_token` | Create the member, persist consent, return `access_token` + `user` |
| 5 | `POST member/profile/submit` | Bearer | Submit the 11-step profile for review |
| 6 | `GET member/profile/status` | Bearer | Read review status / rejection reason |

Call #3 replaces roughly fifteen per-dropdown calls. It can start as soon as the
user picks a gender (before OTP), and the result is cached by `gender + locale`
until `version` changes. The profile builder then renders every step from that
bundle; see §4.9 for the contract.

Resend is call #1 again with the same contact, subject to the backend cooldown.

**Why `signup` is after consent/covenant:** the two screens collect the legal
acceptance flags the backend must store. Sending them in the same call that
creates the account guarantees no account exists without acceptance. The
`verification_token` from step 2 is valid long enough to survive these two
screens (recommend 15–30 minutes).

If the product prefers to create the account immediately after OTP, then add a
separate consent endpoint (see §4.4) and call it after covenant. Do not create
an account without a way to record acceptance.

---

## 4. Endpoint contracts

### 4.1 Send the registration code — existing

```
POST /api/registration/verification-code-send
Auth: none
Content-Type: application/json
Accept-Language: ar | en
```

Phone request:

```json
{
  "country_code": "966",
  "phone": "551234821"
}
```

Email request:

```json
{
  "email": "user@example.com"
}
```

Success response:

```json
{
  "result": true,
  "status": 1,
  "message": "Verification code sent"
}
```

Failure response (HTTP 200 or 4xx):

```json
{
  "result": false,
  "status": 0,
  "message": "This phone number is already registered",
  "errors": {
    "phone": ["This phone number is already registered"]
  }
}
```

Rules:

- `country_code` is digits only, no `+` (e.g. `966`).
- `phone` is the national number. The app strips all non-digits; a user may
  type a leading `0` (`0551234821`). **Normalise to E.164 before storing or
  checking duplicates.** The same contact must resolve to the same account
  whether the user types `551234821` or `0551234821`.
- `email` is lower-cased and trimmed before the duplicate check.
- Enforce a resend cooldown. The UI timer is 30 seconds; it is not a security
  control.
- Reject contacts that already belong to an account with a clear message and a
  machine-readable code if possible (e.g. `code: "already_registered"`).
- OTP lifetime: recommended 5–10 minutes. Maximum attempts: 5. Both should be
  configurable.
- Never return the code in the response, even in debug builds.

The app shows the backend `message` in a toast and stays on the sign-up screen
when `result`/`success` is false.

---

### 4.2 Confirm the registration code — existing, response extended

```
POST /api/registration/verification-code-confirmation
Auth: none
Content-Type: application/json
```

Phone request:

```json
{
  "code": "123456",
  "phone": "+966551234821"
}
```

Email request:

```json
{
  "code": "123456",
  "email": "user@example.com"
}
```

Success response:

```json
{
  "result": true,
  "status": 1,
  "message": "Contact verified",
  "verification_token": "eyJhbGciOi...",
  "verified_contact": {
    "type": "phone",
    "value": "+966551234821"
  },
  "is_registered": false
}
```

Failure examples:

```json
{
  "result": false,
  "status": 0,
  "message": "The verification code has expired"
}
```

```json
{
  "result": false,
  "status": 0,
  "message": "Too many attempts. Request a new code.",
  "code": "too_many_attempts"
}
```

Rules:

- The phone is sent in **full international format** with a leading `+`; the
  send call uses `country_code` + national number. Join the two calls on the
  canonical E.164 number.
- On success, mark the contact verified for a short window and issue
  `verification_token` (JWT or opaque). It must be scoped to this contact and
  single-purpose (signup only).
- `is_registered` lets the app tell the user to sign in instead of continuing
  registration.
- Do **not** create the member here under the recommended contract. This step
  only proves ownership of the contact.
- The app currently ignores `verification_token`; this is a required app change
  before `/signup` can be secured.

---

### 4.3 Create the account — new app call, legacy-compatible endpoint

```
POST /api/signup
Auth: none (requires verification_token)
Content-Type: application/json
```

This endpoint already exists in the legacy app
(`lib/repository/auth_repository.dart` → `postSignUp`), but the new flow never
calls it. Keep the path and make the new fields optional/backward compatible.

#### Option A — recommended: reuse the legacy signup contract

Gender is now collected on `/auth/register`. The registration UI still must
collect the remaining account fields: first name, last name, date of birth and
password. Add them to `/auth/register` (before sending the code) or to a new
"account details" step after OTP:

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `first_name` | string | yes | 1–80 chars |
| `last_name` | string | yes | 1–80 chars |
| `gender` | integer | yes | `1` = male, `2` = female (legacy convention); **collected by the app today** as `MemberGender` |
| `date_of_birth` | string `Y-m-d` | yes | must satisfy the backend minimum age |
| `password` | string | yes | min 8 chars |
| `password_confirmation` | string | yes | must match |
| `on_behalf` | integer | no | legacy "registered on behalf of" id; default the self option |
| `referral_code` | string | no | empty/omitted when referral is off |
| `g-recaptcha-response` | string | no | only if captcha is enabled |
| `verification_token` | string | yes | from §4.2 |
| `consent` | object | yes | see below |
| `locale` | string | no | `ar` or `en`; server can also read `Accept-Language` |

Exactly one of `phone` or `email` is sent, matching the verified contact:

```json
{
  "first_name": "Ahmed",
  "last_name": "Ali",
  "gender": 1,
  "date_of_birth": "1995-04-12",
  "phone": "+966551234821",
  "password": "secret123",
  "password_confirmation": "secret123",
  "on_behalf": 1,
  "referral_code": "",
  "g-recaptcha-response": "",
  "verification_token": "eyJhbGciOi...",
  "consent": {
    "confirm_adult": true,
    "accept_terms": true,
    "accept_privacy": true,
    "accept_covenant": true,
    "terms_version": "2026-01",
    "privacy_version": "2026-01",
    "covenant_version": "2026-01"
  },
  "locale": "ar"
}
```

Email variant replaces `phone` with `"email": "user@example.com"`.

Success response — **identical envelope to `/signin`**:

```json
{
  "result": true,
  "message": "Account created",
  "access_token": "1|abc...",
  "token_type": "Bearer",
  "expires_at": "2027-01-01T00:00:00Z",
  "user": {
    "id": 123,
    "name": "Ahmed Ali",
    "email": "user@example.com",
    "phone": "+966551234821",
    "avatar": null,
    "membership": "free",
    "email_verified_at": "2026-12-01T12:00:00Z",
    "approved": 0,
    "blocked": 0,
    "deactivated": 0,
    "profile_status": "draft"
  }
}
```

Rules:

- `verification_token` must match the contact and must not be reusable after a
  successful signup.
- Reject a contact that already has an account with HTTP `409` and a clear
  message (`is_registered: true`).
- Store the consent flags, versions, locale, IP and timestamp. The app does not
  currently display Terms/Privacy links; the backend should return the current
  versions in `/app-info` or a registration config endpoint so the app can send
  them.
- Enforce minimum age server-side. The legacy app reads `male_min_age` /
  `female_min_age` from `/feature-check` (and exposes them through `/app-info`);
  the same values should govern signup and be returned by the options bundle
  (§4.9).
- On success return the session token. The app must save it before opening the
  profile builder.
- Do not return the password or any identity data.

#### Option B — not recommended for the current UI: contact-only account

Create the member at code confirmation with only the verified phone/email, then
fill name/DOB in the profile builder. This requires:

- an OTP-based login (the current `/signin` screen expects a password);
- a "set password" or "complete account" step later;
- placeholder names, which will leak into matches, chat and notifications.

Only choose this if the product is ready to move login to OTP. Otherwise use
Option A.

---

### 4.4 Persist consent separately — optional alternative

Use only if the account is created before consent/covenant (Option B), or if
the product wants acceptance recorded even when signup fails.

```
POST /api/registration/consent
Auth: Bearer <verification_token | access_token>
Content-Type: application/json
```

```json
{
  "confirm_adult": true,
  "accept_terms": true,
  "accept_privacy": true,
  "accept_covenant": true,
  "terms_version": "2026-01",
  "privacy_version": "2026-01",
  "covenant_version": "2026-01"
}
```

Response:

```json
{
  "result": true,
  "message": "Consent recorded",
  "data": {
    "accepted_at": "2026-12-01T12:00:00Z",
    "terms_version": "2026-01",
    "privacy_version": "2026-01",
    "covenant_version": "2026-01"
  }
}
```

If consent is bundled into `/signup` (recommended), this endpoint is not needed
for the first release.

---

### 4.5 Sign in — existing, needed after registration

```
POST /api/signin
Auth: none
Content-Type: application/json
```

```json
{
  "email_or_phone": "+966551234821",
  "password": "secret123",
  "identity_matrix": "your_purchase_code"
}
```

Success response is the same session envelope shown in §4.3. The app saves
`access_token` and uses `Authorization: Bearer <token>` for all later calls.

`identity_matrix` is sent only on `/signin` today. Confirm whether the new
backend still requires it; if not, the app can stop sending it.

---

### 4.6 Submit the profile — new

```
POST /api/member/profile/submit
Auth: Bearer <access_token>
Content-Type: multipart/form-data
```

The app has a single 11-step wizard, so a single submission is the smallest
contract. It avoids mapping the wizard to the 40 legacy section endpoints.

Multipart parts:

| Part | Type | Required | Notes |
| --- | --- | --- | --- |
| `data` | JSON string | yes | all text fields from §5 |
| `photos[]` | file, repeated | yes (1–6) | order = display order; first is the main photo |
| `identity_front` | file | yes | front of the identity document |
| `identity_selfie` | file | product decision | label says required, but the app's completion check does not enforce it |

Example `data` value:

```json
{
  "nationality": "saudi",
  "marital_status": "never",
  "housing": "family",
  "contact_owner": "mine",
  "contact_phone": "+966551234821",
  "health_note": "",
  "degree": "bachelor",
  "major": "Computer Science",
  "university": "King Saud University",
  "job_title": "Engineer",
  "sector": "private",
  "employment": "employed",
  "height_cm": 175,
  "weight_min_kg": 65,
  "weight_max_kg": 80,
  "build": "average",
  "skin_tone": "wheat",
  "eye_color": "brown",
  "smoking": "no",
  "hobbies": ["sport", "reading"],
  "travel": "sometimes",
  "sport": "3x",
  "daily_routine": "",
  "traits": ["honest", "kind", "responsible"],
  "communication": "messages",
  "readiness": "soon",
  "children_plan": "yes",
  "family_involvement": "fromStart",
  "religion": "muslim",
  "show_sect": false,
  "sect": "",
  "partner_marital_status": "never",
  "partner_children": "flexible",
  "partner_readiness": "open",
  "partner_age_min": 25,
  "partner_age_max": 35,
  "partner_height_min": 155,
  "partner_height_max": 180,
  "partner_nationality": "",
  "partner_city": "",
  "has_guardian": true,
  "guardian_name": "Ali",
  "guardian_relation": "father",
  "guardian_phone": "+966500000000",
  "photo_visibility": "blurred",
  "allow_photo_requests": true,
  "show_in_public": true,
  "identity_type": "nationalId",
  "identity_number": "1234567890"
}
```

Success response:

```json
{
  "result": true,
  "message": "Profile sent for review",
  "data": {
    "profile_id": 45,
    "status": "underReview",
    "submitted_at": "2026-12-01T12:00:00Z",
    "completion_percent": 90
  }
}
```

Rules:

- `data` is a JSON **string** inside multipart; do not send it as a JSON body.
- Validate the text fields on the server. The app marks some fields required but
  does not block navigation on empty values, so server-side validation is the
  only guarantee.
- `photos[]` max 6. Reject more with `422`.
- `identity_front` and `photos` must be private uploads; never expose the
  identity document on the public profile.
- Strip EXIF metadata, enforce a max file size (recommend 10 MB per file), and
  accept at least `image/jpeg`, `image/png`, `image/webp`. iOS may produce HEIC;
  either accept/normalise it or reject with a clear message.
- A rejected profile can be resubmitted; a profile already `underReview` can be
  submitted again only if the product allows replacing the pending submission.
  Use `409` with a clear message otherwise.
- Return `status: "underReview"` so the app can show the review timeline.

**Alternative** if the backend insists on the legacy section endpoints:
`member/basic-info/update`, `member/introduction-update`,
`member/physical-attributes/update`, `member/career`, `member/education`,
`member/family-info/update`, `member/hobbies/update`, `member/language/update`,
`member/life-style/update`, `member/partner-expectation/update`,
`member/spiritual-background/update`, `member/attitude-behavior/update`,
`member/astronomic/update`, `member/residency-info/update`,
`member/contact-info/update`, `member/gallery-image`. This is much more work on
both sides and is not recommended for the single-wizard flow.

---

### 4.7 Read the profile status — new

```
GET /api/member/profile/status
Auth: Bearer <access_token>
```

Success response:

```json
{
  "result": true,
  "data": {
    "status": "underReview",
    "completion_percent": 90,
    "submitted_at": "2026-12-01T12:00:00Z",
    "reviewed_at": null,
    "rejection_reason": null,
    "can_edit": true
  }
}
```

Status values must be exactly:

| Value | App meaning |
| --- | --- |
| `draft` | not submitted (also the fallback for unknown values) |
| `underReview` | waiting for admin review |
| `published` | approved and visible |
| `rejected` | changes requested |

`rejection_reason` is required when `status` is `rejected`. The app currently
has no field to display it; add it to the status page when the endpoint is
wired.

Optional companion for edit-profile:

```
GET /api/member/profile
```

Return the same text fields as §5 plus photo URLs and status. This is not used
by the register flow yet.

---

### 4.8 Countries / dial codes — existing, currently hardcoded

```
GET /api/countries
Auth: none
```

```json
{
  "data": [
    { "id": 1, "name": "Saudi Arabia", "code": "966" },
    { "id": 2, "name": "United Arab Emirates", "code": "971" }
  ]
}
```

`code` is the dial code digits without `+`. `SignUpPage` now loads the phone
picker from this endpoint through `CountryDialCodesCubit` (with loading, error
and retry states); the old hardcoded eight-country list is gone. If the endpoint
fails, the email channel remains usable.

---

### 4.9 Gender-aware selections — one aggregate lookup (new)

> **Status (2026-12-22):** the live `GET registration/options` endpoint exists
> but returns a legacy numeric-ID payload (`{id, name}` lists, mostly Arabic
> labels, covering only part of the wizard fields), not the contract below.
> `GET member/profile-options` is missing, and the wizard draft/submit contract
> uses the stable string codes documented in §5. The app therefore still ships
> localized enum option lists in `profile_options.dart`; adopting this endpoint
> requires the backend to return code-compatible options (or a server-side
> mapping from these codes).

The create-account flow now collects gender, and the wizard has **26 hardcoded
option sets** in
`lib/features/profile_builder/presentation/widgets/profile_options.dart`.
Gender changes more than the partner list:

1. **Arabic wording.** Many labels are gender-inflected adjectives or nouns
   (`سعودية`, `موظفة`, `طالبة`, `منفتحة`, `طيبة القلب`). The current Arabic
   strings are one form only, with a feminine bias in several labels because
   the Figma persona is female. A male member would see the wrong wording for
   those, and partner labels are never switched to the opposite gender
   (`شريك الحياة` vs `شريكة الحياة`).
2. **Policy and defaults.** Minimum age (`male_min_age` / `female_min_age`),
   whether a guardian is required, and the default photo visibility can differ.
3. **Value dependencies.** Sects depend on religion; identity-document types
   depend on nationality/residency; cities depend on country.
4. **Ranges.** Height, weight, partner age and partner height are steppers whose
   bounds should be server-configurable per gender.

Fetching each list separately would add **15+ requests** to an 11-step wizard.
Instead, fetch everything once and cache it.

#### Recommended endpoint

```
GET /api/registration/options?gender=male|female&locale=ar|en
Auth: none (public registration)
Cache-Control: public, max-age=86400
ETag: "<version>"
```

For a logged-in member editing the profile, expose the same payload under an
authenticated route and take the gender from the token instead of the query:

```
GET /api/member/profile-options
Auth: Bearer <access_token>
```

Both routes may share one controller. If the backend prefers a single route,
`GET /api/profile-options` with optional Bearer auth is also acceptable; the
public call must be allowed before an account exists.

#### Response contract

Every list uses the same item shape: `{"value": "<stable code>", "label":
"<localized label>"}`. `label` is already resolved for the request gender;
`partner_options` labels are resolved for the **opposite** gender. The client
must not re-inflect labels.

```json
{
  "result": true,
  "message": "OK",
  "data": {
    "version": "2026-12-01T10:00:00Z",
    "locale": "ar",
    "gender": "female",
    "settings": {
      "min_age": 18,
      "max_age": 70,
      "height_cm": { "min": 120, "max": 210 },
      "weight_kg": { "min": 30, "max": 200 },
      "partner_age": { "min": 18, "max": 80 },
      "partner_height_cm": { "min": 140, "max": 200 },
      "photos": { "min": 1, "max": 6 }
    },
    "policies": {
      "guardian": { "mode": "required", "allow_optional": false },
      "photo_visibility": { "default": "blurred", "allow_public": true },
      "identity": { "required": true }
    },
    "options": {
      "gender": [
        { "value": "male", "label": "ذكر" },
        { "value": "female", "label": "أنثى" }
      ],
      "nationality": [
        { "value": "saudi", "label": "سعودية" },
        { "value": "emirati", "label": "إماراتية" }
      ],
      "marital_status": [],
      "housing": [],
      "contact_owner": [],
      "degree": [],
      "sector": [],
      "employment": [],
      "build": [],
      "skin_tone": [],
      "eye_color": [],
      "smoking": [],
      "hobbies": [],
      "travel": [],
      "sport": [],
      "traits": [],
      "communication": [],
      "readiness": [],
      "children_plan": [],
      "family_involvement": [],
      "religion": [],
      "sect": [],
      "guardian_relation": [],
      "photo_visibility": [],
      "identity_type": []
    },
    "partner_options": {
      "partner_marital_status": [],
      "partner_children": [],
      "partner_readiness": [],
      "partner_nationality": []
    },
    "dependencies": {
      "sects_by_religion": {
        "muslim": [ { "value": "sunni", "label": "سنّية" } ],
        "christian": [],
        "other": []
      },
      "identity_types_by_nationality": {
        "saudi": [ { "value": "nationalId", "label": "الهوية الوطنية" } ],
        "default": [ { "value": "passport", "label": "جواز السفر" } ]
      }
    }
  }
}
```

Notes:

- `options.gender` is fixed today (`male`, `female`). Return it from the server
  only if the product may add values; otherwise the app keeps its two-item
  control.
- `policies.guardian.mode` is `required`, `optional` or `disabled`. It is the
  single source of truth for Step 8; the app currently always shows the toggle.
- `policies.photo_visibility.default` replaces the hardcoded `blurred` default.
- `options.identity_type` is the flat fallback; prefer
  `dependencies.identity_types_by_nationality` when the nationality is known.
- `options.sect` is the flat fallback; prefer `dependencies.sects_by_religion`.
- Country dial codes stay on the existing `GET /countries` (§4.8). Cities stay
  on `GET /member/states/{country}` + `GET /member/cities/{state}` when the
  free-text city is promoted to a select.
- Use `version` (or the ETag) as the cache key together with `gender` and
  `locale`. Return `304 Not Modified` for a matching `If-None-Match`.

#### Performance and caching

- One request, roughly 20–40 KB, replaces ~15 dropdown requests.
- The app should call it once after the user chooses a gender, store it in
  memory and on disk, and reuse it for all 11 steps.
- For a logged-in member, call the authenticated variant on app start and keep
  the same cache. Never fetch per step.
- If the call fails, the app keeps the bundled hardcoded lists as an offline
  fallback and retries on the next launch. Unknown server codes fall back to
  `other`, never to a blank field.
- Localization: send `Accept-Language` as usual; `locale` is an explicit
  override. The response must be localized in one of the app's two languages.

#### What is missing

| Capability | Endpoint | Status |
| --- | --- | --- |
| All registration selection content, ranges and gender policies | `GET registration/options?gender=` | **new — recommended, one call** |
| Same payload for profile editing | `GET member/profile-options` (Bearer) | **new — same schema** |
| Country dial codes | `GET countries` | exists; wired into `SignUpPage` (`CountryDialCodesCubit`) |
| States / cities | `GET member/states/{country}`, `GET member/cities/{state}` | exists; not used by the wizard |
| Legacy dropdowns (marital, religion, language, family values, on-behalf, countries) | `GET member/profile-dropdown` | exists but partial; extend or deprecate |
| Minimum age / feature flags | `GET feature-check` (also exposed by `app-info`) | exists; fold the relevant values into the options bundle |
| Religion → sect values | included in `options` / `dependencies` | **new** |
| Nationality → identity-document types | included in `dependencies` | **new** |
| Profile submit / status | §4.6 / §4.7 | **new** |
| Consent persistence | §4.4 | optional |

If the backend cannot ship the aggregate route, the minimum viable fallback is
to extend the existing `GET member/profile-dropdown` with the missing lists and
accept a `gender` parameter. That still requires several calls for policies and
dependencies, so the aggregate is both simpler and faster.

#### Gender dependency matrix

The matrix describes the **current app values**. The endpoint may return a
different value set per gender (for example, different body-build or trait
lists); the app renders whatever arrives under each key, so no client change is
needed. The backend must also validate that a member cannot select a
same-gender partner preference where the product requires the opposite gender.

| Selection | Same values for both genders? | Localized label depends on gender? | Other dependency | Notes |
| --- | --- | --- | --- | --- |
| Gender | yes (`male`/`female`) | no | — | Fixed two-value control today |
| Nationality | yes | **yes** | — | Member label + partner label (opposite gender) |
| Marital status | yes | **yes** | — | `مطلق` vs `مطلقة`, `أرمل` vs `أرملة` |
| Housing | yes | **yes** | — | `مستقل` vs `مستقلة` |
| Contact owner | yes | no | guardian policy | Hide/disable `guardian` when policy is `disabled` |
| Degree | yes | no | — | — |
| Sector | yes | no | — | — |
| Employment | yes | **yes** | — | `موظف` vs `موظفة`, `طالب` vs `طالبة` |
| Build | yes | **yes** | — | `نحيف` vs `نحيفة`, `رياضي` vs `رياضية` |
| Skin tone | yes | **yes** | — | Adjective inflection |
| Eye colour | yes | **yes** | — | Adjective inflection |
| Smoking | yes | no | — | First-person wording |
| Hobbies | yes | no | — | Nouns |
| Travel frequency | yes | no | — | Adverbs |
| Sport frequency | yes | no | — | Adverbs |
| Traits | yes | **yes** | — | Most are adjectives (`طموح`/`طموحة`) |
| Communication | yes | no | — | — |
| Readiness | yes | **yes** | — | `منفتح` vs `منفتحة` |
| Children plan | yes | no | — | — |
| Family involvement | yes | no | — | — |
| Religion | yes | **yes** | — | `مسلم` vs `مسلمة`, `مسيحي` vs `مسيحية` |
| Sect | **no** | **yes** | religion | Christian/other should not show Islamic sects |
| Guardian relation | yes | no | gender policy | Step 8 required/optional/disabled |
| Photo visibility | yes | no | gender policy | Default may differ |
| Identity type | yes | no | nationality/residency | National ID, Iqama, passport |
| Partner marital status | yes | **yes** | opposite gender | Labels describe the partner |
| Partner children | yes | no | — | — |
| Partner readiness | yes | **yes** | opposite gender | Labels describe the partner |
| Partner nationality | yes | **yes** | opposite gender | Labels describe the partner |
| Partner age range | configurable | no | member gender | Backend bounds |
| Partner height range | configurable | no | member gender | Backend bounds |
| Member age rule | **no** | no | gender | `male_min_age` / `female_min_age` |

The full current content of every list — codes and both languages — is in
**Appendix A**.

---

## 5. Profile field dictionary

Values are the app's **stable codes**, not translated labels. The app stores
these codes in the local draft. If the backend wants different values, document
the mapping and the app will translate at submit time.

### Step 1 — About you

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `nationality` | `nationality` | string | `saudi`, `emirati`, `egyptian`, `jordanian`, `syrian`, `other` | yes |
| `marital_status` | `maritalStatus` | string | `never`, `divorced`, `widowed` | yes |
| `housing` | `housing` | string | `family`, `alone`, `other` | yes |
| `contact_owner` | `contactOwner` | string | `mine`, `guardian` | no (default `mine`) |
| `contact_phone` | `contactPhone` | string | phone number | yes |
| `health_note` | `healthNote` | string | free text, max 1000 | no |

### Step 2 — Education and work

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `degree` | `degree` | string | `diploma`, `bachelor`, `master`, `phd` | no |
| `major` | `major` | string | max 120 | no |
| `university` | `university` | string | max 160 | no |
| `job_title` | `jobTitle` | string | max 120 | no |
| `sector` | `sector` | string | `private`, `public`, `nonprofit` | no |
| `employment` | `employment` | string | `employed`, `freelance`, `student`, `other` | no |

### Step 3 — Optional appearance details

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `height_cm` | `height` | integer | 120–210; omit or `0` when unset | no |
| `weight_min_kg` | `weightMin` | integer | 30–200 | no |
| `weight_max_kg` | `weightMax` | integer | 30–200; must be ≥ min | no |
| `build` | `build` | string | `slim`, `average`, `athletic`, `full` | no |
| `skin_tone` | `skinTone` | string | `fair`, `wheat`, `tan`, `brown` | no |
| `eye_color` | `eyeColor` | string | `brown`, `hazel`, `green`, `blue` | no |

### Step 4 — Lifestyle

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `smoking` | `smoking` | string | `no`, `yes`, `quit` | no |
| `hobbies` | `hobbies` | string[] | `sport`, `travel`, `reading`, `cooking`, `nature`, `art` | no |
| `travel` | `travel` | string | `often`, `sometimes`, `rarely` | no |
| `sport` | `sport` | string | `3x`, `daily`, `rarely` | no |
| `daily_routine` | `routine` | string | free text, max 1000 | no |

### Step 5 — What sets you apart

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `traits` | `traits` | string[] | `faith`, `family`, `ambitious`, `kind`, `honest`, `humorous`, `calm`, `cultured`, `responsible`, `patient`; max 5 | no |
| `communication` | `communication` | string | `messages`, `calls`, `meetings` | no |
| `readiness` | `readiness` | string | `soon`, `open`, `unsure` | no |
| `children_plan` | `children` | string | `yes`, `later`, `flexible` | no |
| `family_involvement` | `familyInvolvement` | string | `fromStart`, `afterAgreement`, `private` | no |

### Step 6 — Values and faith

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `religion` | `religion` | string | `muslim`, `christian`, `other` | yes |
| `show_sect` | `showSect` | boolean | `true` / `false` | no |
| `sect` | `sect` | string | `sunni`, `shia`, `ibadi`, `private`; only when `show_sect` is true | no |

### Step 7 — Life partner preferences

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `partner_marital_status` | `partnerMaritalStatus` | string | `never`, `divorced`, `widowed` | no |
| `partner_children` | `partnerChildren` | string | `yes`, `later`, `flexible` | no |
| `partner_readiness` | `partnerReadiness` | string | `soon`, `open`, `unsure` | no |
| `partner_age_min` | `partnerAgeMin` | integer | 18–80 | no |
| `partner_age_max` | `partnerAgeMax` | integer | 18–80; ≥ min | no |
| `partner_height_min` | `partnerHeightMin` | integer | 140–200 cm | no |
| `partner_height_max` | `partnerHeightMax` | integer | 140–200 cm; ≥ min | no |
| `partner_nationality` | `partnerNationality` | string | empty = no preference; otherwise the nationality codes above | no |
| `partner_city` | `partnerCity` | string | free text | no |

### Step 8 — Guardian or companion

| API key | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `has_guardian` | `hasGuardian` | boolean | `true` / `false` | no |
| `guardian_name` | `guardianName` | string | required when `has_guardian` is true | conditional |
| `guardian_relation` | `guardianRelation` | string | `father`, `mother`, `brother`, `other`; required when `has_guardian` is true | conditional |
| `guardian_phone` | `guardianPhone` | string | required when `has_guardian` is true | conditional |

### Step 9 — Photos and privacy

| API key / part | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `photos[]` | `photoPaths` | file[] | 1–6 images; order = display order; first = main | yes |
| `photo_visibility` | `photoVisibility` | string | `public`, `blurred`, `hidden` | yes (default `blurred`) |
| `allow_photo_requests` | `allowPhotoRequests` | boolean | default `true` | no |
| `show_in_public` | `showInPublic` | boolean | default `true` | no |

One visibility setting applies to all photos in the current UI. If the product
later wants per-photo visibility, the contract must change.

### Step 10 — Identity verification

| API key / part | App field | Type | Allowed values / range | Required |
| --- | --- | --- | --- | --- |
| `identity_type` | `identityType` | string | `nationalId`, `iqama`, `passport` | yes |
| `identity_number` | `identityNumber` | string | digits/letters, 5–30 | yes |
| `identity_front` | `identityFrontPath` | file | image | yes |
| `identity_selfie` | `identitySelfiePath` | file | image | label says required; not enforced by the app |

### Step 11 — Review

No new fields. The app shows the collected values and lets the user jump back
to any step. Submission is the action described in §4.6.

---

## 6. Backend conventions expected by the app

### Headers

All requests already send:

```
Accept: application/json
Accept-Language: ar | en
lang: ar | en
```

`Content-Type` is `application/json` by default; profile submission uses
`multipart/form-data`.

Authenticated requests add:

```
Authorization: Bearer <access_token>
```

The app treats a `401` on a protected call as an expired session and clears the
stored token.

### Response envelope

The app understands both Aiz-style and conventional envelopes:

```json
{
  "result": true,
  "message": "Human-readable message",
  "data": {}
}
```

or

```json
{
  "success": true,
  "message": "Human-readable message",
  "data": {}
}
```

Rules:

- Always include `result` **or** `success`. If neither is present, any HTTP
  2xx is treated as success; a `status: 0`-only failure would be missed.
- Put the user-facing text in `message` (fallback `msg`).
- Put field validation errors in `errors` as an object keyed by field name.
- Keep `data` as an object; the app's safe parser also accepts `payload`,
  `body` and `result` as nested payload keys, but new endpoints should use
  `data`.

### HTTP status codes

| Code | Use |
| --- | --- |
| `200` | success, including business failures in Aiz style |
| `201` | account/profile created (also fine) |
| `400` | malformed request |
| `401` | missing/invalid token |
| `403` | blocked or deactivated member |
| `404` | unknown resource |
| `409` | contact already registered, or profile already under review |
| `410` | OTP expired |
| `413` | upload too large |
| `415` | unsupported image type |
| `422` | validation errors; include `message` and `errors` |
| `429` | too many OTP requests/attempts |
| `5xx` | server error |

### Other conventions

- Dates: ISO 8601 for timestamps; `Y-m-d` for `date_of_birth`.
- IDs: numeric is fine (the app converts to string).
- Booleans: send JSON booleans, not `0`/`1`, for the new profile contract. The
  app's parser accepts both, but booleans are clearer.
- Rate-limit OTP send and confirm per contact and per IP.
- Make `signup` idempotent for the same `verification_token`; a retry after a
  timeout must not create two accounts.
- Store consent with version, timestamp and IP. Do not rely on the client flag
  alone for audit.
- Log a correlation id on both sides and return it in error responses. The app
  does not display it yet, but support will need it.

---

## 7. Blocking gaps and decisions

These must be settled before the backend work can be considered complete.

### 7.1 No password, first name, last name or date of birth in the UI

`SignUpPage` now collects phone/email **and gender**. `ProfileDraft` collects
nationality, marital status and the rest, but there is still **no first name,
last name or date of birth**, and the flow never asks for a password.
Consequences:

- `/signup` cannot populate the member record;
- `/signin` expects a password that registration never asks for;
- age filters and the minimum-age rule cannot be enforced from the app.

**Recommendation:** add the remaining fields from §4.3 Option A (first name,
last name, DOB, password + confirmation) to the register screen or a new
account-details step, and keep the legacy `/signup` contract. This is the
smallest backend change and keeps `/signin` working.

### 7.2 No session token after registration

The current confirmation response is reduced to a message. The profile builder
therefore cannot call authenticated endpoints.

**Recommendation:** return `verification_token` from confirmation and
`access_token` + `user` from signup. The app must save the token before routing
to `/profile-builder`.

### 7.3 Consent and covenant are not persisted

The three consent checkboxes and the covenant acceptance exist only in widget
state. There is no audit trail.

**Recommendation:** send them in the signup payload (recommended) or add
`registration/consent`. Store versions, timestamps, locale and IP server-side.

### 7.4 The profile builder is local-only

"Send for review" flips a local enum. Nothing is uploaded. The backend has no
profile to review and `ProfileStatusPage` can never show a real decision.

**Recommendation:** implement §4.6 and §4.7. Keep the local draft as an offline
cache, but the source of truth after submission must be the server.

### 7.5 Phone number normalisation is ambiguous

- send: `country_code` + national digits (leading zero possible);
- confirm: full international number with `+`;
- the local draft contact number is free text.

**Recommendation:** make E.164 the canonical stored value. Normalise on every
entry point; reject numbers that cannot be normalised with a clear error.

### 7.6 Photos and identity are unprotected local files

The wizard stores local paths in `SharedPreferences`. There is no upload,
privacy enforcement or deletion.

**Recommendation:** upload only on submit, keep identity files private, strip
EXIF, enforce size/type limits, and return only signed/authorised URLs. Add a
delete path for rejected or abandoned accounts.

### 7.7 OTP security is client-side only

The 30-second resend timer and the 6-digit length are UI rules. The backend
must enforce expiry, max attempts, resend cooldown and per-IP/contact rate
limits.

### 7.8 Social registration is out of scope

The Google and Apple buttons show "coming soon". Do not implement social signup
for this flow until the app has a real provider integration and the backend has
a `social-login` contract.

### 7.9 Required-field labels are not validation

The wizard marks many fields required but always allows "Next". The backend
must validate and return field-level `errors`; the app should display them
instead of only a toast.

### 7.10 The router allows the builder without a session

`/profile-builder` and `/profile-builder/status` are in `AppRoutes.publicPaths`.
After the backend returns a token, move them to the authenticated routes and
handle deep links without a token by returning to `/auth/register`.

### 7.11 Option lists are hardcoded and the Arabic labels are not gender-aware

All 26 selects are compiled into the app
(`lib/features/profile_builder/presentation/widgets/profile_options.dart`).
This means:

- content changes require an app release;
- the Arabic labels currently exist in one grammatical form only — several are
  feminine (`سعودية`, `موظفة`, `طالبة`, `منفتحة`, `طيبة القلب`) — so a male
  member sees the wrong wording;
- partner labels are not switched to the opposite gender;
- the nationality list has only six entries, while `GET /countries` already
  returns the full list;
- sects are shown for every religion, although they only apply to Islam;
- identity-document types are not filtered by nationality;
- minimum age, height/weight bounds and guardian policy cannot be configured
  without a release.

**Recommendation:** implement the aggregate lookup in §4.9 and make the server
the source of truth for values, labels, ranges and policies. The hardcoded
lists remain only as an offline fallback.

---

## 8. Test matrix

| Area | Case | Expected |
| --- | --- | --- |
| Send code | Valid new phone | `200`, `result: true`, code delivered |
| Send code | Valid new email | `200`, `result: true`, code delivered |
| Send code | Registered contact | `409` or `200` + `result: false`, clear message |
| Send code | Missing contact | `422`, `errors` keyed by field |
| Send code | Malformed phone | `422`, human-readable message |
| Send code | Resend before cooldown | `429`, retry-after available |
| Confirm | Correct code | `200`, `verification_token`, `is_registered: false` |
| Confirm | Wrong code | `200`/`4xx` + `result: false`, attempts decremented |
| Confirm | Expired code | `410` or `200` + `result: false`, clear message |
| Confirm | Too many attempts | `429`/`410`, "request a new code" |
| Confirm | Already registered | `result: false`, `is_registered: true` |
| Register | No gender selected | Inline error, no verification code sent |
| Register | Gender selected | Exact value reaches signup as `1`/`2` |
| Options | `gender=female`, `locale=ar` | Feminine labels, guardian policy, female minimum age |
| Options | `gender=male`, `locale=ar` | Masculine labels, male minimum age |
| Options | `gender=male`, `locale=en` | English labels, same codes |
| Options | Cached `version` + `If-None-Match` | `304`, app reuses the cached bundle |
| Options | Options call fails | Hardcoded fallback lists, retry on next launch |
| Signup | Valid payload + token | `200`, `access_token`, `user`, profile status `draft` |
| Signup | Reused/expired token | `401`/`403`, no account |
| Signup | Password mismatch | `422`, `errors.password_confirmation` |
| Signup | Under minimum age for that gender | `422`, clear message |
| Signup | Duplicate contact | `409`, no second account |
| Signup | Consent flag false | `422`, no account |
| Profile submit | Valid payload + 1–6 photos | `200`, `status: underReview` |
| Profile submit | Missing required text field | `422`, field-level errors |
| Profile submit | 7 photos | `422` |
| Profile submit | Oversized/unsupported image | `413`/`415` |
| Profile submit | Expired token | `401`; app returns to login |
| Profile submit | Resubmit after rejection | `200`, status `underReview` |
| Profile submit | Resubmit while under review | `409` or documented replace behaviour |
| Status | Draft / underReview / published / rejected | exact codes, `rejection_reason` on rejection |
| Localisation | `Accept-Language: ar` and `en` | messages and dropdown labels in the requested language |
| Localisation | Arabic + male / female | labels use the correct grammatical gender, including partner labels |

---

## 9. App integration map

| File | Role |
| --- | --- |
| `lib/features/auth/presentation/pages/sign_up_page.dart` | Phone/email channel, dial code, **required gender**, validation, sends code |
| `lib/features/auth/domain/entities/member_gender.dart` | `male`/`female` + legacy `1`/`2` mapping |
| `lib/features/auth/domain/entities/registration_start.dart` | Contact + gender carried through OTP/consent/covenant |
| `lib/features/auth/presentation/pages/otp_page.dart` | 6-digit input, auto-verify, 30 s resend |
| `lib/features/auth/presentation/pages/consent_page.dart` | Adult/Terms/Privacy gates (local) |
| `lib/features/auth/presentation/pages/covenant_page.dart` | Covenant acceptance (local) |
| `lib/features/auth/presentation/controllers/registration_cubit.dart` | Send/confirm orchestration |
| `lib/features/auth/data/datasources/auth_remote_data_source.dart` | The two current network calls |
| `lib/core/network/api_endpoints.dart` | Endpoint registry; add new paths here |
| `lib/features/profile_builder/presentation/widgets/profile_options.dart` | Hardcoded option content; replace with §4.9 payload |
| `lib/repository/drop_down_repository.dart` | Legacy dropdown calls (partial); reuse or retire |
| `lib/repository/feature_repository.dart` | `feature-check` (minimum ages, feature flags) |
| `lib/features/profile_builder/domain/entities/profile_draft.dart` | Canonical profile fields and codes |
| `lib/features/profile_builder/data/models/profile_draft_model.dart` | Local draft JSON (camelCase) |
| `lib/features/profile_builder/presentation/pages/profile_builder_page.dart` | 11-step wizard and submit action |
| `lib/features/profile_builder/presentation/pages/profile_status_page.dart` | Local status timeline |
| `lib/core/router/app_routes.dart` | Route constants and public-path list |
| `lib/app_config.dart` | Base URL configuration |

Existing related documentation:

- `docs/API_ENDPOINTS_GAP_REPORT.md` — full endpoint inventory and priorities.
- `docs/MIGRATION_STATUS.md` — what is migrated and what is still local.

---

## 10. Open questions for product/backend

1. **Account model:** password-based (legacy `/signin`) or OTP-only? This
   decides whether §4.3 Option A or Option B is used.
2. **Where are first name, last name and DOB collected?** Gender is now on the
   register screen; the other identity fields have no UI yet.
3. **Is `on_behalf` required by the new backend?** The new UI has no picker;
   default to the self option or drop the field.
4. **Is the referral system enabled?** If not, remove `referral_code` from the
   contract.
5. **Is Google reCAPTCHA required for signup?** The new screen does not load
   it. If required, add the WebView/keys or exempt the app.
6. **What are the exact consent/covenant versions** to store, and where does
   the app read them from?
7. **Who reviews identity documents**, how long are they retained, and what is
   the deletion policy?
8. **Can a member edit and resubmit while `underReview`**, or must they wait
   for a decision?
9. **What is the minimum age per gender**, and should it live in
   `/feature-check`, `/app-info` or the §4.9 options bundle? The app must not
   hardcode it.
10. **Which environments exist?** Confirm dev/staging/prod base URLs; the app
    currently points at `mithaq-marriage.com`.
11. **What is the expected media retention** for rejected/abandoned
    registrations?
12. **Should a verified contact be reusable** if the user abandons the flow and
    returns later, or must they request a new code every time?
13. **Is gender limited to `male`/`female`** for this product, or should the
    options endpoint be able to return more values later?
14. **What is the guardian policy per gender?** Required for female members,
    optional for male, or configurable per country? The app currently shows the
    same optional toggle to everyone.
15. **Should photo-visibility defaults differ by gender**, and who can see
    public photos before approval?
16. **Who owns the option wording?** Should the backend return final localized
    labels (including masculine/feminine forms), or should the app keep owning
    translations and only receive codes?
17. **Which lists must be changeable without an app release?** At minimum
    nationalities, sects, identity types, ranges and policies should be
    server-driven; cosmetic lists (hobbies, traits) can stay bundled if the
    product prefers.

---

## Appendix A — Selection content (current app)

Everything below is the **current hardcoded content** from
`profile_options.dart` and the ARB files. Values are stable codes; labels are
the current single-form strings. The “Gender form” column states whether the
label must be inflected when the server returns the §4.9 payload.

### A.1 Registration and contact

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `gender` | `male` | Male | ذكر |
| `gender` | `female` | Female | أنثى |
| `contact_owner` | `mine` | My personal number | رقمي الشخصي |
| `contact_owner` | `guardian` | Guardian's number | رقم ولي الأمر |

Gender form: `gender` no; `contact_owner` no (guardian visibility is policy).

Current dial codes (should come from `GET /countries`): `SA +966`, `AE +971`,
`KW +965`, `QA +974`, `BH +973`, `OM +968`, `JO +962`, `EG +20`.

### A.2 Step 1 — About you

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `nationality` | `saudi` | Saudi | سعودية |
| `nationality` | `emirati` | United Arab Emirates | الإمارات |
| `nationality` | `egyptian` | Egyptian | مصرية |
| `nationality` | `jordanian` | Jordanian | أردنية |
| `nationality` | `syrian` | Syrian | سورية |
| `nationality` | `other` | Other | أخرى |
| `marital_status` | `never` | Never married | لم يسبق الزواج |
| `marital_status` | `divorced` | Divorced | مطلق |
| `marital_status` | `widowed` | Widowed | أرمل |
| `housing` | `family` | With family | مع الأهل |
| `housing` | `alone` | Independent | مستقلة |
| `housing` | `other` | Other | أخرى |

Gender form: `nationality` **yes** (member and partner); `marital_status`
**yes** (`مطلق/مطلقة`, `أرمل/أرملة`); `housing` **yes** (`مستقل/مستقلة`).

### A.3 Step 2 — Education and work

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `degree` | `diploma` | Diploma | دبلوم |
| `degree` | `bachelor` | Bachelor | بكالوريوس |
| `degree` | `master` | Master | ماجستير |
| `degree` | `phd` | Doctorate | دكتوراه |
| `sector` | `private` | Private sector | قطاع خاص |
| `sector` | `public` | Public sector | قطاع حكومي |
| `sector` | `nonprofit` | Non-profit | غير ربحي |
| `employment` | `employed` | Employed | موظفة |
| `employment` | `freelance` | Freelance | عمل حر |
| `employment` | `student` | Student | طالبة |
| `employment` | `other` | Other | أخرى |

Gender form: `degree` and `sector` no; `employment` **yes**
(`موظف/موظفة`, `طالب/طالبة`).

### A.4 Step 3 — Optional appearance

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `build` | `slim` | Slim | نحيف |
| `build` | `average` | Average | متوسط |
| `build` | `athletic` | Athletic | رياضي |
| `build` | `full` | Full | ممتلئ |
| `skin_tone` | `fair` | Fair | فاتح |
| `skin_tone` | `wheat` | Wheat | قمحي |
| `skin_tone` | `tan` | Tan | أسمر |
| `skin_tone` | `brown` | Brown | بني |
| `eye_color` | `brown` | Brown | بني |
| `eye_color` | `hazel` | Hazel | عسلي |
| `eye_color` | `green` | Green | أخضر |
| `eye_color` | `blue` | Blue | أزرق |

Gender form: all three sets **yes** (`نحيف/نحيفة`, `رياضي/رياضية`,
`فاتح/فاتحة`, `أسمر/سمراء`).

### A.5 Step 4 — Lifestyle

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `smoking` | `no` | Non-smoker | لا أدخن |
| `smoking` | `yes` | Smoker | أدخن |
| `smoking` | `quit` | Quit smoking | أقلعت |
| `hobbies` | `sport` | Sports | الرياضة |
| `hobbies` | `travel` | Travel | السفر |
| `hobbies` | `reading` | Reading | القراءة |
| `hobbies` | `cooking` | Cooking | الطبخ |
| `hobbies` | `nature` | Nature | الطبيعة |
| `hobbies` | `art` | Arts | الفنون |
| `travel` | `often` | Often | كثيراً |
| `travel` | `sometimes` | Sometimes | أحياناً |
| `travel` | `rarely` | Rarely | نادراً |
| `sport` | `3x` | 3 times a week | ٣ مرات أسبوعياً |
| `sport` | `daily` | Daily | يومياً |
| `sport` | `rarely` | Occasionally | أحياناً |

Gender form: no (first-person or neutral wording).

### A.6 Step 5 — What sets you apart

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `traits` | `faith` | Committed to faith | ملتزم بديني |
| `traits` | `family` | Family first | العائلة أولًا |
| `traits` | `ambitious` | Ambitious | طموح |
| `traits` | `kind` | Kind-hearted | طيبة القلب |
| `traits` | `honest` | Honest | صادق |
| `traits` | `humorous` | Humorous | خفيف الظل |
| `traits` | `calm` | Calm | هادئ |
| `traits` | `cultured` | Well-read | مثقف |
| `traits` | `responsible` | Responsible | مسؤول |
| `traits` | `patient` | Patient | صبور |
| `communication` | `messages` | Messages first | الرسائل أولًا |
| `communication` | `calls` | Phone calls | المكالمات الهاتفية |
| `communication` | `meetings` | Family meetings | لقاءات عائلية |
| `readiness` | `soon` | Within 6–12 months | خلال ٦–١٢ شهراً |
| `readiness` | `open` | Open to the right time | منفتحة على الوقت المناسب |
| `readiness` | `unsure` | Not decided yet | لم أحدد بعد |
| `children_plan` | `yes` | Yes, God willing | نعم، بإذن الله |
| `children_plan` | `later` | Later | لاحقاً |
| `children_plan` | `flexible` | Flexible | مرن |
| `family_involvement` | `fromStart` | From the start | من البداية |
| `family_involvement` | `afterAgreement` | After we agree | بعد الاتفاق |
| `family_involvement` | `private` | Keep it private for now | أبقها خاصة حاليًا |

Gender form: `traits` **yes** (most are adjectives); `communication`,
`children_plan`, `family_involvement` no; `readiness` **yes**
(`منفتح/منفتحة`).

### A.7 Step 6 — Values and faith

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `religion` | `muslim` | Muslim | مسلم |
| `religion` | `christian` | Christian | مسيحية |
| `religion` | `other` | Other | أخرى |
| `sect` | `sunni` | Sunni | سنّي |
| `sect` | `shia` | Shia | شيعي |
| `sect` | `ibadi` | Ibadi | إباضي |
| `sect` | `private` | Prefer not to say | أفضل عدم الإفصاح |

Gender form: `religion` **yes** (`مسلم/مسلمة`, `مسيحي/مسيحية`); `sect`
**yes** (`سنّي/سنّية`, `شيعي/شيعية`, `إباضي/إباضية`). The sect list must be
empty for non-Muslim religions.

### A.8 Step 7 — Life partner preferences

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `partner_marital_status` | `never` | Never married | لم يسبق الزواج |
| `partner_marital_status` | `divorced` | Divorced | مطلق |
| `partner_marital_status` | `widowed` | Widowed | أرمل |
| `partner_children` | `yes` | Yes, God willing | نعم، بإذن الله |
| `partner_children` | `later` | Later | لاحقاً |
| `partner_children` | `flexible` | Flexible | مرن |
| `partner_readiness` | `soon` | Within 6–12 months | خلال ٦–١٢ شهراً |
| `partner_readiness` | `open` | Open to the right time | منفتحة على الوقت المناسب |
| `partner_readiness` | `unsure` | Not decided yet | لم أحدد بعد |
| `partner_nationality` | *(empty)* | No preference | لا تفضيل |
| `partner_nationality` | `saudi` … `other` | Same list as `nationality` | Same list as `nationality` |

Gender form: `partner_marital_status`, `partner_readiness` and
`partner_nationality` **yes**, resolved for the opposite gender;
`partner_children` no.

### A.9 Step 8 — Guardian or companion

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `guardian_relation` | `father` | Father | الأب |
| `guardian_relation` | `mother` | Mother | الأم |
| `guardian_relation` | `brother` | Brother | الأخ |
| `guardian_relation` | `other` | Other | أخرى |

Gender form: no. Whether the step is required, optional or hidden comes from
`policies.guardian` in §4.9.

### A.10 Step 9 — Photos and privacy

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `photo_visibility` | `public` | Visible to everyone | ظاهرة للجميع |
| `photo_visibility` | `blurred` | Blurred until I approve | مموّهة حتى أوافق |
| `photo_visibility` | `hidden` | Hidden | مخفية |

Gender form: no. The default and whether `public` is allowed come from
`policies.photo_visibility`.

### A.11 Step 10 — Identity verification

| Set | Value | EN | AR |
| --- | --- | --- | --- |
| `identity_type` | `nationalId` | National ID | الهوية الوطنية |
| `identity_type` | `iqama` | Iqama | الإقامة |
| `identity_type` | `passport` | Passport | جواز السفر |

Gender form: no. Values depend on nationality/residency, not gender; see
`dependencies.identity_types_by_nationality`.

### A.12 Steppers and ranges

| Control | Current bounds | Unit | Gender dependency |
| --- | --- | --- | --- |
| Member height | 120–210 | cm | Bounds may be configured per gender |
| Member weight min/max | 30–200 | kg | Bounds may be configured per gender |
| Partner age min/max | 18–80 | years | Bounds may be configured per member gender |
| Partner height min/max | 140–200 | cm | Bounds may be configured per member gender |
| Photos | 1–6 | files | Count may be configured |

These are currently hardcoded in the step widgets; `settings` in §4.9 should
drive them.

### A.13 Arabic gender-form examples

The following pairs illustrate the wording the server must resolve (or the app
must receive as two label variants):

| Masculine | Feminine |
| --- | --- |
| سعودي | سعودية |
| مصري | مصرية |
| أردني | أردنية |
| سوري | سورية |
| مطلق | مطلقة |
| أرمل | أرملة |
| مستقل | مستقلة |
| موظف | موظفة |
| طالب | طالبة |
| نحيف | نحيفة |
| رياضي | رياضية |
| ممتلئ | ممتلئة |
| فاتح | فاتحة |
| أسمر | سمراء |
| طموح | طموحة |
| طيب القلب | طيبة القلب |
| صادق | صادقة |
| هادئ | هادئة |
| مثقف | مثقفة |
| مسؤول | مسؤولة |
| صبور | صبورة |
| منفتح | منفتحة |
| مسلم | مسلمة |
| مسيحي | مسيحية |
| سنّي | سنّية |
| شيعي | شيعية |
| إباضي | إباضية |
