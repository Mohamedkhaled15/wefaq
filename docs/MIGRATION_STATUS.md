# Migration status — Redux → feature-first / BLoC

Last updated: 2026-11-18

The app (`wesall_app`) is being migrated incrementally from the legacy Redux tree
(`lib/screens`, `lib/redux`, `lib/repository`) to the skill architecture under
`lib/features`. Legacy screens remain reachable through GoRouter bridges until
their replacement ships.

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
| Registration | `features/auth` | `SignUpPage` (email/phone channel + social placeholders), `OtpPage` (6-digit `pinput`, resend), `ConsentPage` (age/terms/privacy gates), `CovenantPage`; reuses `registration/verification-code-*` endpoints through `RegistrationCubit`. |
| Profile onboarding | `features/profile_builder` | `ProfileBuilderPage` — 11-step wizard with step-by-step draft autosave (`SharedPreferences` key `wefaq_profile_draft_v1`) and resume, Figma progress header, review step, and local "send for review" (`underReview`). `ProfileStatusPage` shows the review timeline, demo status previews and next actions. |
| Edit profile | `features/profile` | Full-screen editor (`/account/edit-profile`) reading and writing the same `ProfileDraft` through `EditProfileCubit`, with per-section pages. |
| Shell | `core/router` | Five Figma tabs (Discover, Likes, Chats, Stories, Account) in a `StatefulShellRoute`; account routes (`/notifications`, `/packages`, `/invoices`, `/settings`, `/support`) stay inside the account branch. |
| Discover | `features/discover` | Match card, protected photo, trait/segment filters, member detail sheet (`ProfileDetailPage`). |
| Likes | `features/likes` | Received / viewed segments, Wefaq Plus upsell, interest actions. |
| Chats | `features/chat` | Restyled inbox (search, skeletons, polls every 20s) and the conversation screen (`screens/chat/chat.dart`) rebuilt in the Wefaq language while keeping its Redux transport. |
| Stories | `features/stories` | Success-story cards with numbering and locale-aware years. |
| Account | `features/account` | Profile, plans (`PackagesPage`), invoices, settings; four-way `WefaqAccountTabs`. |
| Notifications | `features/notifications` | Paginated list with skeleton, unread filter and mark-all-read. |
| Support | `features/support` | Demo support conversation. |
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
- `/interests`, `/interests/requests`, `/profile/picture-requests`,
  `/gallery/picture-requests`, `/user/:id`

## Next targets

1. Connect profile publishing to the backend once the submission contract is
   known — today `submitProfile()` only flips the draft to `underReview` and
   `ProfileStatusCubit` reads the same local draft.
2. Change password.
3. Social sign-in for `SignUpPage` (`wf_reg_google` / `wf_reg_apple` are
   presentational).
4. Interests and interest requests.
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
