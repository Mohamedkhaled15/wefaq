# Migration status — Redux → feature-first / BLoC

Last updated: 2026-12-22

The app (`wesall_app`) is being migrated incrementally from the legacy Redux tree
(`lib/screens`, `lib/redux`, `lib/repository`) to the skill architecture under
`lib/features`. Legacy screens remain reachable through GoRouter bridges until
their replacement ships.

**Static-data audit (2026-12-22):** every migrated feature screen now renders
server data, with loading/error/empty states instead of demo content. The only
remaining `demoList` fixtures feed Skeletonizer shimmer placeholders while a
page loads, and the onboarding illustrations are bundled brand artwork.
Remaining deliberate exceptions are documented under
[Unresolved API gaps](#unresolved-api-gaps).

## Conventions

- Feature slice: `data/{datasources,models,repositories}`,
  `domain/{entities,repositories,usecases}`,
  `presentation/{controllers,pages,widgets,theme}`.
- Repositories return `Either<Failure, T>`; network failures are mapped with
  `ErrorHandler.handle(...)` after a `NetworkInfo` connectivity check.
- Cubits emit distinct, Equatable state classes and guard every emission with
  `isClosed`.
- HTTP goes through `ApiClient` (Dio); every path lives in
  `core/network/api_endpoints.dart`.
- Dependencies are registered in `core/di/injector.dart` (GetIt).
- Navigation is declarative in `core/router`; legacy screens get a `GoRoute`
  bridge until they are migrated.
- User-facing text comes only from `lib/l10n` through `context.l10n` or
  `AppStrings`; ARB changes require `flutter gen-l10n`.

## Brand

The product ships as **وفاق (Wefaq)**. The Wefaq design system lives in
`core/theme` (`AppColor`, `AppTextStyle`, `appThemeData`) and
`core/widgets/wefaq` (`WefaqScaffold`, `WefaqLogo`, `WefaqMainHeader`,
`WefaqCard`, `WefaqSegment`, `WefaqTextField`, `WefaqAvatar`, `WefaqBottomNav`,
`WefaqAccountTabs`, …). Fonts: IBM Plex Sans Arabic. Legacy screens inherit the
same palette through `MyTheme`, so no screen renders the old brand colours.

## Migrated UI

| Area | New code | Notes |
| --- | --- | --- |
| Startup | `features/startup` | `SplashPage` (prefs-aware routing) and the public `LandingPage` rebuilt from Figma. |
| Onboarding | `features/onboarding` | Three slides with exported brand artwork, step number, dots and the back/next rail; writes `wefaq_onboarding_seen`. |
| Auth | `features/auth` | `LoginPage`, `ForgotPasswordPage`, `ResetPasswordPage` (shared `AuthPageScaffold`), session restore, sign out. |
| Registration | `features/auth` | `SignUpPage` (email/phone channel, dial codes from `GET countries`, social placeholders), `OtpPage` (6-digit `pinput`, resend), `ConsentPage` (age/terms/privacy gates), `CovenantPage`; reuses `registration/verification-code-*` endpoints through `RegistrationCubit`. |
| Profile onboarding | `features/profile_builder` | `ProfileBuilderPage` — 11-step wizard with step-by-step draft autosave (`SharedPreferences` key `wefaq_profile_draft_v1`) and resume, Figma progress header, review step; `POST member/profile/submit` uploads the payload and photos/identity files, `GET member/profile/status` feeds `ProfileStatusCubit` / `ProfileStatusPage` (server review timeline, `can_edit` gating, rejection reason). |
| Edit profile | `features/profile` | Full-screen editor (`/account/edit-profile`) reading and writing the same `ProfileDraft` through `EditProfileCubit`, with per-section pages. |
| Shell | `core/router` | Five Figma tabs (Discover, Likes, Chats, Stories, Account) in a `StatefulShellRoute`; account routes (`/notifications`, `/packages`, `/invoices`, `/settings`, `/support`) stay inside the account branch. |
| Discover | `features/discover` | `GET member/home-with-login` / `member/new-members` / `member/member-listing` feed with Latest / Saved searches / Favorites segments, real `MemberCard` data, pagination and pull-to-refresh; `ProfileDetailPage` loads `GET member/public-profile/{id}` + `member/member-info/{id}` and calls express-interest, shortlist, report, block, photo/gallery-view request and view-contact endpoints. |
| Likes | `features/likes` | Received (`member/interest-requests`) and sent (`member/my-interests`) interest lists with pagination; accept/reject calls update the list; approved received requests show the green status pill (no action buttons), matching the legacy rule. **Viewed me** and saved-search suggestions have no endpoint and render truthful empty states. |
| Chats | `features/chat` | Restyled inbox (search, skeletons, polls every 20s) and the conversation screen (`screens/chat/chat.dart`) rebuilt in the Wefaq language while keeping its Redux transport. |
| Stories | `features/stories` | `GET happy-stories?page=` feed with skeleton loading, empty/error states, pull-to-refresh and pagination. |
| Account | `features/account` | `GET member/dashboard` profile/stats, plans (`PackagesPage`) from `GET packages` + `GET payment-types` + `POST member/package-purchase`, invoices from `GET member/package-purchase-history`, settings from `GET static-page`, `POST member/account/deactivate`, `POST member/account/delete`; four-way `WefaqAccountTabs`. Settings rows without an endpoint (devices, invite, rate app) were removed. |
| Notifications | `features/notifications` | Paginated `GET member/notifications` with skeleton, unread filter, mark-all-read and detail routing. The non-persistent "notification preferences" toggles were removed because no preferences endpoint exists. |
| Support | `features/support` | `GET member/my-tickets`, ticket categories, `POST member/support-ticket` creation, ticket detail with replies and `POST member/ticket-reply`. |
| Shared core | `core/*` | Theme + semantic colors, error handling, Dio/interceptors, DI, router, localization helpers, `AppButton`, `AppToast`, `AppImage`, empty/error states. |

## Native branding

- Android label → `@string/app_name` (`وفاق`), launcher mipmaps regenerated from
  `assets/images/wefaq/wefaq-mark-color.png` on cream.
- Launch window uses a cream canvas with the centred brand mark
  (`res/drawable*/launch_background.xml`).
- iOS `CFBundleDisplayName` / `CFBundleName` → `وفاق`, AppIcon set regenerated.

## Legacy bridges still in the router

- `/auth/change-password` → legacy `ChangePassword`
- `/chat/:chatId` → legacy `Chat` (Wefaq UI, Redux messaging; requires a
  `ChatThread` as `extra`)
- `/interests`, `/interests/requests` → legacy screens (notifications still
  point here; the new `/likes` tab handles both lists with server data)
- `/profile/picture-requests`, `/gallery/picture-requests` → legacy request
  screens (no replacement UI yet; their backend endpoints are declared)

`/user/:id` (`AppRoutes.publicProfile`) is no longer a legacy bridge: it renders
the new `ProfileDetailPage` with `sl<ProfileDetailCubit>()`.

## Unresolved API gaps

- **Profile option lists** — `lib/features/profile_builder/presentation/widgets/profile_options.dart`
  still bundles the wizard/edit select lists as localized enum content (codes
  such as `saudi`, `never`, `divorced`). Live `GET registration/options` returns
  a legacy numeric-ID payload with mostly Arabic labels covering only part of
  the wizard fields; `GET member/profile-options` does not exist and
  `GET member/profile-dropdown` requires auth and uses legacy typo keys
  (`maritial_status`). The submission contract (`GET/POST member/profile*` and
  `docs/REGISTER_FLOW_API.md` §5) uses the stable string codes, so switching to
  server numeric IDs would break saved drafts and submit payloads until the
  backend exposes a code-compatible options contract.
- **Viewed me / Saved searches** — no endpoint exists; the Likes "Viewed me"
  and Discover "Saved searches" tabs show empty states rather than demo data.
- **Notification preferences** — no endpoint; the local-only toggles were
  removed instead of showing non-persistent switches.
- **Support attachments** — the ticket entity has an `attachments` field, but
  the create/reply UI does not upload files yet.

## Next targets

1. Backend contract for a gender-aware, code-compatible options bundle (then
   move `profile_options.dart` lists to `GET registration/options` /
   `member/profile-options` and cache them). See
   `docs/API_ENDPOINTS_GAP_REPORT.md` §10.
2. Change password.
3. Social sign-in for `SignUpPage` (`wf_reg_google` / `wf_reg_apple` are
   presentational).
4. Picture/gallery-view request screens (replace the remaining legacy bridges)
   and route notification deep links to the new Likes tab.
5. Delete `lib/legacy/*` and the Redux dependencies once no legacy screen is
   reachable.

## Verification

```powershell
flutter gen-l10n
dart format lib
flutter analyze lib
flutter build apk --debug
```

Arabic ARB files are valid UTF-8 even when the Windows console renders them as
`?`; inspect them with the editor/read tool rather than shell output.
