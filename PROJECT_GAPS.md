# Duosy — প্রজেক্টের গ্যাপ নোট

_চেক করা হয়েছে: ৬ ডিসেম্বর ২০২৬ · ব্রাঞ্চ `main` @ 8b45649 (তার উপরে commit না করা পরিবর্তন আছে)_

## সংক্ষেপে

অ্যাপ এখন **আসল Firebase backend-এ চলে** (প্রজেক্ট `duosy-f5bc2`, Blaze প্ল্যান)।
৫১টা Cloud Function, Firestore আর Storage rules, indexes আর Hosting সব deploy করা।
দুইটা emulator-এ দুই ইউজার দিয়ে chat, audio call (Agora), game, capsule আর
notification পরীক্ষা করা হয়েছে।

বাকি আছে মূলত **Play Store-এর কাজ** (নিচে ২ নম্বর), **আসল ফোনে পরীক্ষা**, আর
monetization বা অনুবাদের মতো পরের ফিচার।

---

## ✅ ১. Backend: সব কানেক্ট আর deploy করা

| # | বিষয় | অবস্থা |
|---|-----|--------|
| ১ | Firebase প্রজেক্ট | ✅ `duosy-f5bc2`, Blaze প্ল্যান |
| ২–৫ | `firebase_options.dart`, `google-services.json`, Gradle plugin, `initializeApp` | ✅ |
| ৬ | ডিফল্ট backend | ✅ এখন `firebase` (`lib/core/data/backend_factory.dart`)। ডেমো চালাতে `--dart-define=CLOSER_BACKEND=local` |
| ৭ | Cloud Functions | ✅ ৫১টা function deploy করা (চারটা hourly job এখন একটা: `hourlyPairJobs`), `firebase-functions` 7.4। লাইভ লিস্ট আর `functions/src/index.ts` মেলে। Deploy-এর আগে `npm --prefix functions ci` চালান: লোকাল `node_modules` পুরনো থাকলে (যেমন archiver 7) build ফেল করে |
| ৮ | Functions-এ lint script নেই | ঐচ্ছিক: eslint যোগ করা |
| ৯ | Rules, indexes, Hosting | ✅ সব deploy করা। লাইভ rules repo-র সাথে মেলে |
| ১০ | SHA key | Debug আর team keystore-এর SHA যোগ করা ✅। **Play App Signing-এর SHA-1/SHA-256 এখনো বাকি** (Play Console-এ অ্যাপ বানানোর পরে পাওয়া যায়) |
| ১১ | RevenueCat webhook secret | শুধু monetization চালু করলে লাগবে |
| ১২ | Agora (audio call) | ✅ `AGORA_APP_ID` আর `AGORA_APP_CERTIFICATE` secret সেট করা। ফ্রি প্ল্যানে মাসে ১০,০০০ মিনিট। **লঞ্চে কল বন্ধ** (`AppConfig.callsEnabled`, `CALLS_ENABLED`): পরে ভিডিও কলসহ আনা হবে। আবার চালু করতে AndroidManifest-এর call permission, পেওয়ালের লাইন আর privacy/terms-এ কলের কথা ফেরাতে হবে |

### টেস্ট

| কী | কীভাবে চালাবেন |
|---|---|
| Flutter unit/widget test (২১৭টা) | `flutter test` |
| Firestore আর Storage rules test (৪০টা, emulator-এ) | `tool/test_rules.sh` |
| Cloud Functions test (৮৯টা, emulator-এ) | `tool/test_functions.sh` |
| App আর server-এর push type মেলে কিনা | `test/push_types_test.dart` (`flutter test`-এর মধ্যেই চলে) |

এই সবগুলো প্রতিটা push আর pull request-এ GitHub Actions-এ নিজে থেকে চলে (`.github/workflows/tests.yml`)।

Live Firebase repo-র সাথে মেলে কিনা (rules, কোন function deploy করা, সব ACTIVE কিনা, আর deploy করা function-এর কোড `functions/src`-এর সাথে হুবহু এক কিনা): `tool/check_live.sh`। এটা এখন Windows-এও ঠিকমতো চলে (আগে `src/content/`-এর ফাইলগুলো ভুল করে "differs" দেখাত)।

Emulator টেস্টের জন্য Java 21+ লাগে। Windows-এ PATH-এ Java না থাকলে Android Studio-র Java দিয়ে চালান: `JAVA_HOME="/c/Program Files/Android/Android Studio/jbr"`।

### ৬ ডিসেম্বরের পুরো কোড চেক

`flutter analyze` পরিষ্কার, সব টেস্ট পাস। কোডে দুটো সমস্যা পাওয়া গেছে, দুটোই ঠিক করে deploy করা ✅:
- Goodnight reminder শুধু pair-এর timezone ধরে রাত ৯টায় যেত। এখন প্রত্যেকে নিজের timezone-এ রাত ৯টায় পায় (`functions/src/chat.ts`, `remindGoodnight`)। প্রত্যেকের timezone pair doc-এর `memberTimezones`-এ রাখা থাকে (নতুন trigger `onUserTimezone` রাখে), তাই প্রতি ঘণ্টায় profile পড়তে হয় না: শুধু যাকে reminder পাঠানো হয় তার profile পড়া হয়। এতে pair প্রতি দিনে profile read ৪৮ থেকে নেমে সাধারণত ৪-এ এসেছে। Trigger লেখার আগে profile-এর বর্তমান মান পড়ে নেয়, যাতে trigger ক্রম ভেঙে চললেও পুরনো timezone না থেকে যায়। পুরনো pair-এ `memberTimezones` না থাকলে প্রথম reminder-এর সময় একবার profile পড়ে মান রেখে দেয়
- Account delete করার পরেও সঙ্গীর reply-তে মুছে ফেলা message-এর লেখা আর সঙ্গীর message-এ তার reaction থেকে যেত। এখন দুটোই মুছে যায় (`functions/src/account.ts`)

---

## 🟠 ২. Play Store-এ দেওয়ার আগে লাগবে

| # | সমস্যা | কোথায় |
|---|-----|--------|
| ১২ | ~~রিলিজ build debug key দিয়ে sign হয়~~ ✅ | এখন প্রজেক্ট root-এর `key.properties`-এর team keystore দিয়ে sign হয়। Play-তে এটাই upload key হবে |
| ১৩ | ~~Privacy policy-তে placeholder~~ ✅ | `web/privacy.html`, `web/terms.html`, `web/delete-account.html` পূরণ করা (৯ ডিসেম্বর ২০২৬): যোগাযোগ iriduo.studio@gmail.com, বাংলাদেশের একক ডেভেলপার, Duosy Plus, RevenueCat, microphone (ভয়েস মেসেজ) সব আছে। লঞ্চে কল নেই, তাই Agora আর কলের কথা বাদ। Live করতে Hosting deploy বাকি |
| ১৪ | ~~Terms-এ placeholder~~ ✅ | পূরণ করা, সাথে সাবস্ক্রিপশন, auto-renew, বাতিল আর refund-এর নিয়ম |
| ১৫ | App Links-এ Play App Signing-এর SHA-256 নেই | `web/.well-known/assetlinks.json` | টিম keystore আর পুরনো debug key-এর SHA-256 আছে ✅। Play Console-এ App Signing চালু হলে Google-এর দেওয়া signing key-এর SHA-256-ও যোগ করতে হবে, আর Hosting deploy করতে হবে |
| ১৬ | ~~ইনভাইট ডোমেইন `closer.app`~~ ✅ | `functions/src/pairing.ts`, `AndroidManifest.xml`, `lib/core/models/models.dart`, `settings_screens.dart` | এখন `duosy-f5bc2.web.app`। Hosting আর Functions deploy হলে তবেই লিঙ্ক কাজ করবে। `privacy@`/`support@closer.app` ইমেইল এখনো বদলানো বাকি (#১৩) |
| ১৭ | ~~প্যাকেজ নাম `app.closer.widget`~~ ✅ | `android/app/build.gradle.kts` | এখন `com.duosy.app`, Firebase-এ এই নামেই রেজিস্টার করা |
| ১৮ | Play Console অ্যাকাউন্ট, store listing, Data safety form | কোডের বাইরের কাজ। Data safety-তে microphone (ভয়েস মেসেজ) আর ছবি বা ভয়েস আপলোডের কথা বলতে হবে |
| ১৮ক | ~~App Check enforcement বন্ধ~~ ✅ | Firestore, Storage, Auth আর Functions-এ চালু (২৫ ডিসেম্বর ২০২৬)। Debug token (`app_check.env.json`) এখনো বৈধ, তাই public repo থেকে কেউ সেটা নিলে App Check পেরোতে পারবে |
| ১৮খ | Public repo-তে secret | Agora certificate সহ সব secret public GitHub repo-তে আছে (মালিকের সিদ্ধান্ত)। Store-এ যাওয়ার আগে certificate বদলানো বা repo private করার কথা ভাবুন |

---

## 🟡 ৩. কোড আছে, কিন্তু **আসল কাজ হয় না** (নকল বা simulated)

| # | ফিচার | এখন কী হয় | কোথায় |
|---|---------|--------------|--------|
| ১৯ | **সাবস্ক্রিপশন (Duosy Plus)** | `purchases_flutter` প্যাকেজই নেই। Firebase মোডে "Subscribe" চাপলে `UnsupportedError('RevenueCat is not configured yet')` আসে | `lib/features/premium/paywall_screen.dart:53-54` |
| ২০ | **Restore purchases** | Firebase মোডে শুধু "Restoring purchases…" মেসেজ দেখায়, আর কিছু করে না | `lib/features/premium/paywall_screen.dart:158` |
| ২১ | **বিজ্ঞাপন (AdMob)** | `google_mobile_ads` নেই। Rewarded ad আসলে ৫ সেকেন্ডের একটা নকল ডায়ালগ। Banner-টা নিজের "house" বিজ্ঞাপন। UMP consent-ও নেই | `lib/core/services/ads.dart` |
| ২২ | **Rewarded ad-এর সার্ভার যাচাই** | ইউজার সত্যিই বিজ্ঞাপন দেখেছে কিনা সার্ভার যাচাই করে না, তাই যে কেউ বোনাস পেতে পারে (`TODO(prod)` SSV) | `functions/src/items.ts:379` |
| ২৩ | Monetization **বন্ধ** | দুইটা flag আর তিন জায়গায় বদলাতে হবে | `lib/core/config.dart` (`monetizationEnabled`), `functions/src/common.ts` (`MONETIZATION_ENABLED`), `firestore.rules` (`monetizationEnabled()`) |
| ২৪ | ~~**টাইমজোন** অনুমান করা হত~~ ✅ | এখন `flutter_timezone` দিয়ে ফোনের আসল IANA zone (যেমন `Europe/Berlin`) পাঠানো হয়, লগইনে আর FCM token রেজিস্ট্রেশনে আপডেট হয় | `lib/core/services/device_timezone.dart` |
| ২৫ | ~~**অফলাইনে পাঠানো**~~ ✅ | নেট না থাকলে ছবি/note/doodle/location, chat-এর ছবি/snap/ভয়েস আর heart tap ফোনে জমা থাকে, Home-এ "N waiting to send" দেখায়, নেট ফিরলে, অ্যাপ খুললে বা প্রতি মিনিটে নিজে থেকে পাঠায়। চ্যাটের লেখা Firestore নিজেই অফলাইনে রাখে। স্থায়ীভাবে পাঠানো না গেলে (সীমা শেষ, pair নেই) Home-এ কারণসহ "couldn't be sent" দেখায়, OK চাপলে সরে যায় | `lib/core/data/firebase/send_queue.dart` |

---

## 🔵 ৪. সেটআপ করা আছে, কিন্তু কাজ করে না বা শুরুই হয়নি

| # | সমস্যা | বিস্তারিত |
|---|-----|---------|
| ২৬ | **অনুবাদ** | ৭টা ভাষা চালু: ইংরেজি, বাংলা, স্প্যানিশ, পর্তুগিজ (ব্রাজিল), ইন্দোনেশীয়, ফরাসি, জার্মান। সব পাতা, প্রশ্নের প্যাক, গেম, নোটিফিকেশন আর Android উইজেট ✅। বাকি: functions deploy (না হলে অ্যাপ বন্ধ থাকলে push ইংরেজিতে আসে), মাতৃভাষীর চোখে যাচাই, আসল ফোনে দেখা, iOS-এর চ্যাট push। পরের ভাষা: হিন্দি, জাপানি, কোরীয়, তুর্কি, ভিয়েতনামি, ইতালীয়, শেষে আরবি (ডান থেকে বাঁয়ে) |
| ২৭ | **Analytics / Remote Config** | Crashlytics ✅ আর App Check ✅ (চালু, #১৮ক) যোগ করা। Analytics আর Remote Config এখনো নেই |
| ২৮ | **লগইনের অপশন** | শুধু Google sign-in। Email, phone বা Apple sign-in নেই |
| ২৯ | **ভিডিও** | Snap-এ ছোট ভিডিও (১৫ সেকেন্ড) পাঠানো যায় ✅। Video call নেই (Agora-র video module ইচ্ছা করে APK থেকে বাদ দেওয়া, `android/app/build.gradle.kts`) |
| ৩০ | ডেমো মোডে chat head আর মূল অ্যাপের ডেটা মেলে না | শুধু ডেমো মোডের সমস্যা, Firebase মোডে হবে না |

---

## ⚪ ৫. iOS (শুধু iPhone সাপোর্ট করলে)

| # | সমস্যা |
|---|-----|
| ৩১ | `ios/Runner/GoogleService-Info.plist` নেই |
| ৩২ | APNs key আপলোড করা নেই, তাই iPhone-এ নোটিফিকেশন আসবে না |
| ৩৩ | Google Sign-In-এর reversed client ID URL scheme `Info.plist`-এ নেই |
| ৩৪ | **Sign in with Apple** নেই। এটা ছাড়া App Store review অ্যাপ রিজেক্ট করবে |
| ৩৫ | **iOS home-screen widget (WidgetKit) একদমই নেই**। Android-এ ৪টা Glance widget আছে (Photo, Countdown, Plant, Always With Me) |
| ৩৬ | Chat heads শুধু Android-এ চলে, আর iOS-এ screenshot আটকানো যায় না (প্ল্যাটফর্মের সীমাবদ্ধতা) |

---

## 🛠 ৬. যা এখনো যাচাই হয়নি

| # | বিষয় |
|---|-----|
| ৩৭ | **আসল ফোনে পরীক্ষা:** battery saver, Bluetooth headset, আর Samsung/Xiaomi-র মতো ফোন যারা background অ্যাপ বন্ধ করে দেয়। এখন পর্যন্ত সব পরীক্ষা emulator-এ |
| ৩৮ | Chat head বন্ধ থাকলে বা Android ১০ ও তার আগের ফোনে unsend-এর সাধারণ notification মুছে যায় কিনা |
| ৩৯ | Chat বাটন একবার কাজ করেনি (২ ডিসেম্বর)। এরপর ২০ বারের বেশি চেষ্টায় আবার ঘটানো যায়নি |
| ৪০ | আসল ফোনে timezone বদলালে (যেমন ভ্রমণে) pair doc-এর `memberTimezones` আপডেট হয় কিনা। `onUserTimezone`-এর ক্রম ভেঙে চলার অবস্থা emulator-এ ঘটানো যায় না, তাই এর আলাদা টেস্ট নেই |

---

## 💰 ৭. Firebase-এর ফ্রি লিমিট

| জিনিস | ফ্রি লিমিট |
|---|---|
| Google login (Authentication) | প্রতি মাসে ৫০,০০০ সক্রিয় ইউজার |
| ফোন নম্বর login (SMS OTP) | ফ্রি লিমিট খুব কম। প্রতিটা SMS-এর দাম দেশ অনুযায়ী, বাংলাদেশে তুলনামূলক দামি। **সঠিক সংখ্যা যাচাই করা হয়নি**, যোগ করার আগে অফিসিয়াল পেজ দেখুন |
| Firestore-এ ডেটা রাখা | মোট ১ GB |
| Firestore read | দিনে ৫০,০০০ |
| Firestore write | দিনে ২০,০০০ |
| ডেটা ডাউনলোড | মাসে ১০ GB |

- লিমিটগুলো পুরো প্রজেক্টের জন্য একসাথে, প্রতি ইউজারের আলাদা না।
- এই অ্যাপ Cloud Functions ব্যবহার করে, তাই **Blaze প্ল্যান লাগবেই**।
- একটা গাইড অনুযায়ী, ফেব্রুয়ারি ২০২৬ থেকে Cloud Storage-এর জন্যও Blaze লাগে (অফিসিয়ালি যাচাই করা হয়নি)।
- **Blaze-এও উপরের ফ্রি লিমিট থাকে**। লিমিট পার না হলে টাকা লাগে না। ছোট পরিসরে সাধারণত মাসে $০ থেকে $২।
- Blaze চালু করলে অবশ্যই **budget alert** সেট করুন।
- সূত্র: [Firebase Pricing](https://firebase.google.com/pricing/?hl=en), [Firebase pricing plans](https://firebase.google.com/docs/projects/billing/firebase-pricing-plans)

---

## ✅ কোন কাজ আগে করবেন

১. দুইটা আসল ফোনে পুরো অ্যাপ পরীক্ষা (#৩৭)
২. Privacy policy, terms আর ইমেইল ঠিক করা (#১৩, #১৪)
৩. Play Console-এ অ্যাপ বানানো → Play App Signing-এর SHA Firebase আর `assetlinks.json`-এ যোগ (#১০, #১৫)
৪. App Check-এর debug token বাতিল, secret-এর সিদ্ধান্ত (#১৮ক, #১৮খ)
৫. Store listing আর Data safety form (#১৮)
৬. পরে: RevenueCat + AdMob + SSV (#১৯–২৩), অনুবাদ, iOS

> বিস্তারিত ধাপের জন্য `SETUP_CHECKLIST.md` আর `README.md`-র "Not wired yet" অংশ দেখুন।
