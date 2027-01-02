# Duosy

Your favourite person, right on your home screen. A Flutter app for two people (a couple or two best friends). Photos, notes and doodles appear on the partner's Android home-screen widget, alongside a daily question, a thinking-of-you tap, a shared streak plant, countdowns, memories and a "How well do you know me?" game.

The full product plan is in `Duosy — Design & Development Plan (Flutter, Android Google Play).md`.

## Run it

```
flutter run --dart-define-from-file=app_check.env.json   # real Firebase backend (the default)
flutter run --dart-define=CLOSER_BACKEND=local           # demo mode, fully on device
```

`app_check.env.json` holds the team's App Check debug token (see [App Check](#app-check)). Debug builds use the same token by default, so a fresh clone works as is from any IDE or a plain `flutter run`.

**Demo mode** needs no cloud setup. Data is stored on the device, and a simulated partner ("Sam" in couple mode, "Alex" in best-friends mode) joins your invite after a few seconds. They also:
- send notes back and tap your heart,
- answer the daily question and take their turn in games.

This lets you exercise the whole loop on one emulator, including widget updates and notifications. In demo mode, "Duosy Plus" can be switched on and off from the paywall without a real charge. The rewarded ad is a 5-second simulation.

## Layout

| Path | What |
| --- | --- |
| `lib/core/models` | Data models (mirror the Firestore model, plan §6) |
| `lib/core/data/closer_backend.dart` | The backend interface the app uses |
| `lib/core/data/local` | On-device backend + simulated partner |
| `lib/core/data/firebase` | Firebase backend + FCM background handler |
| `lib/core/services` | Widget bridge (`home_widget`), notifications, live sync, ads |
| `lib/core/services/widget_contract.dart` | Keys shared with the Kotlin widgets |
| `lib/app` | Router (`go_router` with onboarding redirects), providers (Riverpod), theme setup |
| `lib/features` | Screens: onboarding, home, send, together, memories, me, premium |
| `android/app/src/main/kotlin/com/duosy/app` | Glance widgets (photo, countdown, plant) + WorkManager refresh |
| `functions/` | Cloud Functions (TypeScript) |
| `firestore.rules`, `storage.rules`, `firestore.indexes.json` | Security rules + indexes |
| `schema/` | JSON Schemas shared by app and functions |
| `web/` | Hosting: landing, privacy, terms, delete-account, invite fallback, assetlinks |

## Firebase setup (to switch off demo mode)

Done so far (project `duosy-f5bc2`, still on the Spark plan): Google sign-in enabled, Firestore in **eur3**, Android app `com.duosy.app` registered with the debug SHA-1/SHA-256, `flutterfire configure` run, Firestore rules and indexes deployed.

1. Upgrade to the Blaze plan, then create the Storage bucket in `europe-west1`.
2. Add the upload and Play signing SHA-1/SHA-256 fingerprints once the release keystore exists, then re-download `google-services.json`.
3. Re-run `flutterfire configure` only if apps or fingerprints change.
4. Deploy the `taps.expireAt` TTL policy with the indexes (needs billing).
5. Install Node 22 and the Firebase CLI, then:
   ```
   cd functions && npm install && npm run build
   ```
6. Set the RevenueCat secret: `firebase functions:secrets:set REVENUECAT_WEBHOOK_AUTH`.
   Audio calls use Agora (console.agora.io, "Default Project", free plan
   10,000 minutes a month). Its keys are already set on duosy-f5bc2; for
   another project:
   ```
   printf 2945881325d24fe3a2ac3b422e6696b7 | firebase functions:secrets:set AGORA_APP_ID --data-file=-
   printf 32d7599e493f4d3ab3f89e9608b01a13 | firebase functions:secrets:set AGORA_APP_CERTIFICATE --data-file=-
   ```
7. Deploy:
   ```
   firebase deploy --only firestore:rules,firestore:indexes,storage,functions,hosting
   ```
8. Put the Play signing SHA-256 into `web/.well-known/assetlinks.json` (invite links and the web pages use `https://duosy-f5bc2.web.app`).

## App Check

App Check proves requests come from the real app. Release builds use Play Integrity (registered for `com.duosy.app`). Debug builds use the debug provider with the shared token committed in `app_check.env.json`, registered in Firebase Console > App Check > Apps > Manage debug tokens as `team-shared`. The same token is the default in `lib/core/data/firebase/firebase_setup.dart`, so no run argument is needed. If you replace the team token, change it in both places.

- This repo is public, so anyone can read the token and pass App Check with it. Until `team-shared` is deleted in the Console (or the repo is private), enforcement only stops callers who don't use that token.
- To use a personal token instead: delete `app_check.env.json`, run `dart run tool/app_check_token.dart`, register the token it prints, and run with `--dart-define-from-file=app_check.env.json` (VS Code already does; in Android Studio add it under Run > Edit Configurations > Additional run args).
- A debug build with an unregistered token can't sign in or load anything: its requests are rejected, and logcat says "Debug token was rejected by server".
- Enforcement is **on** since 25 Dec 2026. Firestore, Storage and Auth: Console > App Check > APIs (**Unenforce** there turns it off again, and a change can take 15 minutes). Functions: `ENFORCE_APP_CHECK` in `functions/src/common.ts`, then deploy every callable function. The local emulators don't check tokens.
- Release APKs installed by hand: since 27 Dec 2026 **Require app integrity label PLAY_RECOGNIZED** is off (Console > App Check > Apps > Play Integrity > Advanced settings), so builds that didn't come from Play aren't refused for that reason. The cost is that a copy from outside Play can pass too; tick it again to allow only builds Play knows. Not yet confirmed on an ordinary phone.
- The Firebase project is linked in Play Console (Protected with Play > Play Integrity API) since 27 Dec 2026, as Google's setup asks. Linking alone didn't change any result.
- Every signing key's SHA-256 must be in Firebase (Project settings) and `web/.well-known/assetlinks.json`: the upload key and all keys in Play Console > App signing. Play's current key (`04:F6:F9…`) was missing until 27 Dec 2026. Check again after a key change.
- A release build can't sign in on the Android emulator or on Firebase Test Lab phones ("App attestation failed", 403), whatever the settings. Google doesn't trust those devices: the Test Lab Pixel 8 has an unlocked bootloader. Use a debug build there, and an ordinary phone for release builds.
- To see how real phones do: Google Cloud Console > APIs & Services > Firebase App Check API > Metrics, method `ExchangePlayIntegrityToken`. In the 14 days to 27 Dec 2026, all 21 calls before the last two days passed; the 10 failures came in the last two days, when release builds were being tried on those untrusted devices.
- Photo links that carry their own download token open without App Check, so widgets and notifications can fetch them.
- Play Integrity allows 10,000 calls a day by default. Past that, phones can't get a token and are rejected, so raise the limit in Play Console or the token lifetime (Console > App Check > Apps, 1 hour by default, up to 7 days) before the app grows to a few thousand people a day.

## Local backend (Firebase Emulator Suite)

Runs the real backend (Auth, Firestore, Functions, Storage, rules) on your PC.
No billing needed: the app keeps the real project's id (`duosy-f5bc2`) but every service points at your PC.

Needs Node, the Firebase CLI (`npm install -g firebase-tools`) and Java 25+
(Android Studio's bundled JBR works).

1. Build the functions once (again after each change in `functions/src`):
   ```
   cd functions && npm install && npm run build
   ```
2. Start the emulators from the project root. PowerShell:
   ```
   $env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
   firebase emulators:start --project duosy-f5bc2
   ```
   The Emulator UI (users, Firestore data, files, function logs) is at http://127.0.0.1:4000.
3. Run the app against them:
   ```
   flutter run --dart-define=CLOSER_BACKEND=firebase --dart-define=CLOSER_EMULATOR_HOST=<host>
   ```
   `<host>` is `10.0.2.2` on the Android emulator, or your PC's Wi-Fi IPv4
   address (`ipconfig`) on a real phone on the same network. Allow Node and
   Java through Windows Firewall on private networks when asked.

How it differs from a real project:
- "Continue with Google" signs in a test account (`Tester XXXX`) without a
  Google prompt. Each install is its own person, so two phones can pair.
- No push notifications or home-screen widget updates from the partner (FCM
  has no emulator). Open the app to see new items.
- Scheduled functions (daily question, streaks, reminders, capsule unlocks,
  cleanup) don't run on their own. Call one by hand from
  `firebase functions:shell --project duosy-f5bc2`.
- Data is wiped when the emulators stop. Add
  `--import=.emulator-data --export-on-exit` to keep it.
- Cleartext HTTP is allowed in debug builds only (`android/app/src/debug/AndroidManifest.xml`).

## Demo account for Play reviewers

A reviewer is alone, and Duosy needs two people. So one account signs in with
an email and password (**Sign in with email** on the first screen) and is
always connected to a made-up partner with photos, chat and plans in it.

- `functions/src/demo.ts`: `openDemo` builds the pair at sign-in, and builds it
  again after a disconnect, an account deletion or a day. Deleting this account
  keeps its sign-in, so the next reviewer still gets in.
- The account is made by hand in Firebase Console > Authentication (see
  `docs/play-store-listing.md`, "Sign in details"). Its password is never in
  this repo. Email accounts that aren't the demo one just sign in; the app has
  no email sign-up.

## Pairing and relationship

One person taps **Invite your person** and sends the 6-character code (or link). The other taps **I have a code** and enters it, and the two are connected as a couple or as best friends, whichever the inviter chose. During onboarding each person can also say what the other is to them (girlfriend, boyfriend, partner, wife, husband, fiancé(e), best friend, BFF, bestie, sibling).

**Settings → Relationship** lets each person change:
- the relationship type (shared by both),
- what they call their partner,
- a private nickname that replaces the partner's name in their own app and widget,
- the "together since" date, which can also become a yearly anniversary countdown.

Pairing two real phones needs the Firebase backend. In demo mode the partner is simulated.

## Notification previews

Notification preview privacy is described in [notification-previews.md](docs/notification-previews.md),
including the required server-before-app release order.

## Monetization (switched off)

Subscriptions, the paywall, free-tier limits and ads are **off** for now: everything is free and unlimited. The code is still there. To turn it back on, set:
- `AppConfig.monetizationEnabled = true` in `lib/core/config.dart`,
- `MONETIZATION_ENABLED = true` in `functions/src/common.ts`,
- `monetizationEnabled()` to `true` in `firestore.rules`.

Then wire RevenueCat and AdMob.

## Not wired yet

- **RevenueCat** (`purchases_flutter`) and **AdMob** (`google_mobile_ads` + UMP consent). Both need real API keys and ad unit ids. The paywall and ad slots exist behind `lib/core/services/ads.dart` and `paywall_screen.dart`.
- **More languages.** The app speaks English, Bangla, Spanish, Portuguese (Brazil), Indonesian, French, German, Hindi, Japanese, Korean, Turkish, Vietnamese, Thai, Italian and Arabic: pages, question packs, games, notifications and Android widgets. Texts are in `lib/l10n/app_<language>.arb`, `lib/core/l10n/content_<language>.dart` and `questions_<language>.dart`, `android/app/src/main/res/values-<language>/` (Indonesian is `values-in`) and `functions/src/languages/<language>.ts`; a new one is registered in `lib/core/l10n/l10n.dart`, `functions/src/language.ts` and `ios/Runner/Info.plist`. Push texts need a functions deploy. Arabic is read from right to left: lay pages out with `EdgeInsetsDirectional`, `AlignmentDirectional` and `PositionedDirectional` (pictures put together by hand, like the intro, stay as they are), and give icons that point somewhere `matchTextDirection`. Turkish and Vietnamese headings use Nunito, as Fredoka lacks their letters. No native speaker has read the translations yet, and the iOS chat push title is still English.
- **Remote Config.** Optional usage/performance measurement is implemented (see [measurement setup](docs/usage-metrics.md)); it is off until each user opts in. App Check is enforced (see [App Check](#app-check)). Crashlytics is on: release builds report Flutter and native crashes (`crash_reporting.dart`); debug and emulator runs don't.

## Tests

```
flutter test
flutter analyze
tool/test_rules.sh       # Firestore security rules, on the emulator (Java 25+)
tool/test_functions.sh   # Cloud Functions, on the emulators (Java 25+)
bash tool/check_layout_languages.sh  # Full 15-language UI audit, no emulator
```

All of them run on GitHub Actions on every push to `main` and every pull request
(`.github/workflows/tests.yml`).

The **UI layout (15 languages)** CI job runs every supported language with
Android fallback fonts, including Bangla, Hindi, Thai, Arabic, Japanese and
Korean. It checks the expanded screen matrix in light mode at 411 px and dark
mode at 320 px with 1.5× text, plus navigation, the language picker and streak
summaries. Text overflow, clipped app labels and squeezed text fail the job.
The existing English 360 px check also runs.

The audit downloads pinned AOSP Noto fonts and their license notices, verifies
SHA-256 checksums and caches them in `build/layout-fonts`. Python 3 and internet
access are needed for the first run; subsequent runs reuse verified files.
Versions and checksums are in `tool/layout_fonts.json`. To update fonts, update
the pinned revision and checksums together and rerun the complete audit.
Fonts are test fixtures and are not bundled into the app.

Each CI run uploads the `ui-layout-audit` artifact with JSON test results and
screenshots, retained for 14 days even when layout tests fail. Locally these
files are written to `build/layout-audit`.

## Is the live project up to date?

```
tool/check_live.sh
```

Compares the live Firebase project with this repo: the Firestore and
Storage rules, which functions are deployed, that all of them are ACTIVE,
and that `functions/src` is exactly the code last deployed (Firebase keeps
each deploy's source). Run it after a deploy, or when you're not sure one
happened. It uses your Firebase CLI login.
