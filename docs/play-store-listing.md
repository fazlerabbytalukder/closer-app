# Duosy — Play Console-এ যা যা দিতে হবে

Play Console-এর প্রতিটা পাতায় কী লিখবেন বা কী বাছবেন, সব এখানে। Store-এর লেখা ইংরেজিতে, কপি করে বসিয়ে দিন।

---

## ১. অ্যাপ বানানো (Create app)

| ঘর | কী দেবেন |
|---|---|
| App name | Duosy |
| Default language | English (United States) – en-US |
| App or game | App |
| Free or paid | Free (সাবস্ক্রিপশন অ্যাপের ভেতরে, তাই অ্যাপ নিজে Free) |

---

## ২. Store listing (Main store listing)

**App name** (৩০ অক্ষরের মধ্যে)

```
Duosy: Couples & Best Friends
```

**Short description** (৮০ অক্ষরের মধ্যে)

```
A private space for two: photos on their widget, daily questions, taps & more.
```

**Full description**

```
Duosy is a private little space for just the two of you — a couple, or best friends.

SEND IT STRAIGHT TO THEIR HOME SCREEN
Snap a photo, write a note or draw a doodle, and it appears on your person's home-screen widget. No opening apps, just a little surprise every time they pick up their phone.

ANSWER A DAILY QUESTION TOGETHER
Every day brings a new question. Answer it, and see their answer once they've answered too. Fun, deep, nostalgic or silly — get to know each other a little more each day.

SAY "THINKING OF YOU" IN ONE TAP
Send a heart, a hug or a kiss with a single tap. They feel it as a buzz on their phone.

STAY CLOSE, EVEN FROM FAR AWAY
• Private chat with photos, voice messages and snaps that disappear
• Countdowns to the next time you meet
• A shared calendar, to-do list and wishlist
• Letters and time capsules to open later
• Mini games, a miss-you meter, goodnight wishes and moods
• A streak and a plant you grow together
• A timeline of your memories

PRIVATE BY DESIGN
No public profiles, no strangers, no search, no ads. Only the two of you.

DUOSY PLUS
Duosy is free to use. Duosy Plus adds unlimited photos and notes, every question pack, all your memories forever, every widget theme and sticker pack, and more. One subscription covers both of you.

Questions or feedback? Write to iriduo.studio@gmail.com
```

**ছবি যা লাগবে**

| জিনিস | মাপ |
|---|---|
| App icon | 512 × 512 PNG (`web/icon-512.png` ব্যবহার করতে পারেন) |
| Feature graphic | 1024 × 500 PNG বা JPG |
| Phone screenshots | ৮টা, 1080 × 1920 (`docs/store/screens/`) |
| 7-inch tablet screenshots | ৪টা, 1080 × 1920 (`docs/store/tablet-7/`) |
| 10-inch tablet screenshots | ৪টা, 1440 × 2560 (`docs/store/tablet-10/`) |

সব ছবি `docs/store/`-এ আছে (আইকন, feature graphic সহ)। স্ক্রিনশটগুলো অ্যাপের ডেমো বিল্ড (`--dart-define=CLOSER_BACKEND=local`) থেকে নেওয়া আসল স্ক্রিন, উপরে ছোট লেখা।

---

## ৩. App content (Policy → App content)

### Privacy policy
```
https://duosy-f5bc2.web.app/privacy
```

### Ads
**No, my app does not contain ads.**

### Sign in details (আগের নাম App access)
**All or some functionality is restricted** বাছুন, তারপর এই তথ্যগুলো দিন। রিভিউয়ার একা, তাই তাঁর জন্য
আগে থেকে জোড়া বাঁধা একটা ডেমো অ্যাকাউন্ট আছে (`functions/src/demo.ts`)।

- Name: `Demo account`
- Username: `demo@duosy.test`
- Password: Firebase Console-এ যেটা দিয়েছেন। **এই repo-তে লিখবেন না**, repo public।
- Any other instructions:

```
Do not use Google sign-in. Use this demo account:
1. Tap "Skip" on the intro.
2. Tap "Sign in or sign up with email" (below the Google button).
3. Enter the username and password and tap "Sign in". It can take a minute.
4. Tap "Set up my widget", "I'll do it later", "Not now".

It is already connected to a demo partner, Maya, with photos, chat and plans, so one phone is enough. No code or 2-step check. Maya is not real and does not reply.
If you unpair or delete the account, sign out and in again: the demo is back.
```

একবারই করতে হবে, Firebase Console → Authentication-এ:
1. **Sign-in method → Email/Password** চালু করা ("Email link" বন্ধ থাকবে)।
2. **Users → Add user**: উপরের ইমেইল আর একটা লম্বা পাসওয়ার্ড। একই পাসওয়ার্ড Play Console-এ দিন।

পাসওয়ার্ড বদলালে দুই জায়গাতেই বদলান: Play Console-এর পাসওয়ার্ড কাজ না করলে অ্যাপ বাতিল হতে পারে।

### Content rating
প্রশ্নোত্তরে সৎভাবে উত্তর দিন। যেগুলো খেয়াল রাখতে হবে:
- Category: **Social / Communication**
- ইউজাররা একে অপরের সাথে কথা বলতে বা কিছু পাঠাতে পারে কি? **Yes** (শুধু জোড়া বাঁধা দুজনের মধ্যে)
- ইউজার নিজের লোকেশন শেয়ার করতে পারে কি? **Yes** (নিজে ট্যাপ করলে, শুধু পার্টনারকে)
- ডিজিটাল জিনিস কেনা যায় কি? **Yes** (Duosy Plus সাবস্ক্রিপশন)
- যৌন বিষয়: "Spicy" প্রশ্নের প্যাকে হালকা রোমান্টিক বা ইঙ্গিতপূর্ণ প্রশ্ন আছে, কোনো ছবি নেই। তাই "sexual innuendo / suggestive themes" প্রশ্নে **Yes** দিন।
- সহিংসতা, জুয়া, মাদক: **No**

### Target audience
- বয়স: **18 and over** (শুধু এটা বাছুন)
- শিশুদের আকর্ষণ করে কি? **No**

### Data safety
প্রথম প্রশ্নগুলো:
- Does your app collect or share any of the required user data types? **Yes**
- Is all of the user data collected by your app encrypted in transit? **Yes**
- Do you provide a way for users to request that their data is deleted? **Yes**
  - Delete account URL: `https://duosy-f5bc2.web.app/delete-account`

তারপর এই ডেটাগুলো টিক দিন। সবগুলোর জন্য **Shared = No** (পার্টনারকে পাঠানো ইউজার নিজে করে, Google এটাকে "shared" ধরে না), **Processed ephemerally = No**।

| ডেটা টাইপ | Collected | আবশ্যক নাকি ঐচ্ছিক | উদ্দেশ্য |
|---|---|---|---|
| Personal info → Name | Yes | Required | App functionality, Account management |
| Personal info → Email address | Yes | Required | Account management |
| Personal info → User IDs | Yes | Required | App functionality, Account management |
| Location → Approximate location | Yes | Optional | App functionality |
| Location → Precise location | Yes | Optional | App functionality |
| Messages → Other in-app messages | Yes | Optional | App functionality |
| Photos and videos → Photos | Yes | Optional | App functionality |
| Photos and videos → Videos | Yes | Optional | App functionality |
| Audio → Voice or sound recordings | Yes | Optional | App functionality |
| Financial info → Purchase history | Yes | Optional | App functionality |
| App activity → Other user-generated content | Yes | Optional | App functionality |
| App info and performance → Crash logs | Yes | Required | App functionality |
| App info and performance → Diagnostics | Yes | Required | App functionality |
| Device or other IDs → Device or other IDs | Yes | Required | App functionality, Fraud prevention, security, and compliance |

যা **টিক দেবেন না**: Contacts, Calendar (ফোনের ক্যালেন্ডার নয়, অ্যাপের নিজের), Health, Web browsing, Installed apps, Search history, Advertising ID।

### Usage & performance চালু করা build-এর জন্য

ঐচ্ছিক Firebase Analytics যুক্ত হয়েছে। Release প্রকাশের আগে Play Console-এর Data safety-তে
**App activity → App interactions** ও performance/diagnostics-এর **Analytics** উদ্দেশ্য যোগ করুন।
Analytics-এর app-instance/device identifier-ও disclosure-তে ধরুন; সেটি advertising ID নয়।
বিদ্যমান crash reporting ও app functionality-এর required সংগ্রহ এবং এই optional analytics আলাদাভাবে ব্যাখ্যা করুন।
Privacy policy-এর নতুন সংস্করণও প্রকাশ করতে হবে। Events, সীমা ও dashboard setup: [usage-metrics.md](usage-metrics.md)।

### আরো যা জিজ্ঞেস করতে পারে
- **Government app:** No
- **Financial features:** None
- **Health:** No
- **News app:** No
- **Exact alarm** নিয়ে জিজ্ঞেস করলে: অ্যাপ ইভেন্টের রিমাইন্ডার ঠিক সময়ে বাজাতে exact alarm ব্যবহার করে (ইউজার নিজে রিমাইন্ডার সেট করলে)।
- **Display over other apps (SYSTEM_ALERT_WINDOW)** নিয়ে জিজ্ঞেস করলে: দুটি কাজে লাগে, দুটিই ইউজারের নিজের ক্যালেন্ডারের জন্য। এক, ইভেন্টের সময় হলে অ্যাপ নিঃশব্দে একটি জানালা খোলে। দুই, ইউজার রিমাইন্ডারকে অ্যালার্ম হিসেবে সেট করলে অ্যালার্মের পর্দা খোলে, যেখানে সেটি বন্ধ করা বা কিছুক্ষণ পরে আবার বাজানো যায়। দুটিই লক স্ক্রিন বা অন্য অ্যাপের উপরেও খোলে। ইউজার নিজে সেটিংস থেকে অনুমতি না দিলে শুধু নোটিফিকেশন আসে। বিজ্ঞাপন বা অন্য কিছু এভাবে দেখানো হয় না।
- **Foreground service declaration** লাগার কথা না: লঞ্চের build-এ কোনো foreground service type নেই (কলের service সরানো)।

---

## ৪. Internal আর Closed testing

প্রথম build: **version 1.0.0 (code 1)**। দুই ট্র্যাকেই "Duosy testers" লিস্ট আর "1.0.0 (1)" নামের রিলিজ ড্রাফট বানানো আছে।

**Internal testing** (১০০ জন পর্যন্ত, Google-এর লম্বা রিভিউ ছাড়াই কয়েক মিনিটে পাওয়া যায়):
1. **Test and release → Internal testing →** ড্রাফট রিলিজটা খুলে AAB আপলোড করুন।
2. **Next → Save and publish**।
3. Testers ট্যাবের "Copy link" টেস্টারদের পাঠান।

**Closed testing** (Production-এ যেতে লাগবে):
1. **Testing → Closed testing → Alpha** (বানানো আছে)।
2. **Testers:** একটা email list বানিয়ে ১২ জন বা তার বেশি টেস্টারের Gmail দিন।
3. **Create new release:** `build/app/outputs/bundle/release/app-release.aab` আপলোড করুন (Internal-এ আগে আপলোড করলে এখানে **Add from library** দিয়ে একই AAB বাছুন)।
   - Play App Signing চালু করতে বললে **রাজি হোন** (Google-এর সুপারিশ)।
4. Release notes: `First test version of Duosy.`
5. **Review and roll out**।
6. টেস্টারদের opt-in লিংক পাঠান। তাঁরা লিংকে গিয়ে রাজি হলে Play Store থেকে ইনস্টল করতে পারবেন।
7. **১৪ দিন** অন্তত ১২ জন টেস্টারকে অ্যাপ ইনস্টল করা রাখতে হবে। তারপর Production access-এর আবেদন।

### Play App Signing-এর পর একটা জরুরি কাজ
Google Play অ্যাপটা নিজের key দিয়ে আবার সাইন করে। তাই Play থেকে নামানো অ্যাপে Google লগইন কাজ করাতে:

1. Play Console → **Test and release → App integrity → App signing** থেকে **App signing key certificate**-এর **SHA-1** আর **SHA-256** কপি করুন।
2. SHA-1 Firebase Console → Project settings → Android app (`com.duosy.app`) → **Add fingerprint**-এ যোগ করুন।
3. SHA-256 দুটো আমাকে দিন। আমি `web/.well-known/assetlinks.json`-এ যোগ করে আবার deploy করব (অ্যাপ লিংক আর App Check-এর জন্য)।

এটা না করলে টেস্টাররা Play Store থেকে নামানো অ্যাপে Google দিয়ে লগইন করতে পারবেন না।

---

## ৫. Keystore ব্যাকআপ
প্রজেক্ট root-এর `duosy-upload.jks` আর `key.properties` নিরাপদ জায়গায় (যেমন Google Drive-এ, আলাদা ফোল্ডারে) কপি রাখুন। এটা হারালে নতুন upload key-র জন্য Google-এর কাছে আবেদন করতে হয়।
