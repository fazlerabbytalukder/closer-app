// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get navHome => 'হোম';

  @override
  String get navTogether => 'একসাথে';

  @override
  String get navSend => 'পাঠান';

  @override
  String get navSendHint => 'ওর উইজেটে পাঠান';

  @override
  String get navMemories => 'স্মৃতি';

  @override
  String get navMe => 'আমি';

  @override
  String get commonCancel => 'বাতিল';

  @override
  String get commonOk => 'ঠিক আছে';

  @override
  String get commonSomethingWrong =>
      'কিছু একটা সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get commonOn => 'চালু';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'আপনার মানুষ';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'চিঠিটা বাদ দেবেন?',
      'surprise': 'সারপ্রাইজটা বাদ দেবেন?',
      'changes': 'পরিবর্তনগুলো বাদ দেবেন?',
      'question': 'প্রশ্নটা বাদ দেবেন?',
      'other': 'এটা বাদ দেবেন?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'এখানে যা লিখেছেন তা মুছে যাবে।';

  @override
  String get discardOk => 'বাদ দিন';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'গার্লফ্রেন্ড',
      'boyfriend': 'বয়ফ্রেন্ড',
      'partner': 'সঙ্গী',
      'wife': 'স্ত্রী',
      'husband': 'স্বামী',
      'fiance': 'হবু জীবনসঙ্গী',
      'best_friend': 'সেরা বন্ধু',
      'bff': 'প্রাণের বন্ধু',
      'bestie': 'বেস্টি',
      'sibling': 'ভাই বা বোন',
      'other': 'সঙ্গী',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'এখনো কারও সাথে যুক্ত নন';

  @override
  String meIsYour(String name, String label) {
    return '$name আপনার $label';
  }

  @override
  String meCoupleWith(String name) {
    return '$name-এর সাথে জুটি';
  }

  @override
  String meFriendsWith(String name) {
    return '$name-এর সাথে সেরা বন্ধু';
  }

  @override
  String get meSinceToday => 'আজ থেকে';

  @override
  String meSinceDate(String date) {
    return '$date থেকে';
  }

  @override
  String get meSetMood => 'মুড জানান';

  @override
  String meAddStatus(String name) {
    return '$name-এর জন্য স্ট্যাটাস দিন';
  }

  @override
  String get meWidgets => 'উইজেট';

  @override
  String get meWidgetsThemes => 'আমার উইজেট ও থিম';

  @override
  String get widgetHelpTitle => 'উইজেট আপডেট হচ্ছে না?';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String mePartnerProfile(String name) {
    return '$name-এর প্রোফাইল';
  }

  @override
  String get settingsRelationship => 'সম্পর্ক';

  @override
  String get meInsights => 'আমাদের হিসাব-নিকাশ';

  @override
  String get meNotificationsAppearance => 'নোটিফিকেশন ও চেহারা';

  @override
  String get privacyTitle => 'গোপনীয়তা ও ডেটা';

  @override
  String get helpTitle => 'সাহায্য ও মতামত';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get meDemoMode => 'ডেমো মোড (শুধু এই ফোনে)';

  @override
  String get meEditProfile => 'প্রোফাইল বদলান';

  @override
  String get mePlusActive => 'Duosy Plus চালু আছে';

  @override
  String get mePlusGet => 'Duosy Plus নিন';

  @override
  String mePlusShared(String name) {
    return '$name-এর সাথে শেয়ার করা';
  }

  @override
  String get mePlusPitch => 'যত খুশি পাঠানো, সব প্যাক, সব স্মৃতি, দুজনের জন্যই';

  @override
  String get settingsRelationshipRow => 'সম্পর্কের ধরন, ডাকনাম ও বার্ষিকী';

  @override
  String get settingsCouple => 'জুটি';

  @override
  String get settingsBestFriends => 'সেরা বন্ধু';

  @override
  String get settingsNicknameFriends => 'ডাকনাম, কবে থেকে বন্ধু';

  @override
  String get settingsNicknameCouple => 'ডাকনাম, কবে থেকে একসাথে';

  @override
  String get settingsNotifications => 'নোটিফিকেশন';

  @override
  String get settingsTaps => 'মনে পড়ার ট্যাপ';

  @override
  String get settingsDailyQuestion => 'প্রতিদিনের প্রশ্ন';

  @override
  String get settingsChat => 'চ্যাট ও শুভরাত্রি';

  @override
  String get settingsReminders => 'গাছ ও ক্যালেন্ডারের রিমাইন্ডার';

  @override
  String get settingsPhotos => 'ছবি, নোট ও আঁকিবুঁকি';

  @override
  String get settingsPhotosHint =>
      'সবসময় আপনার উইজেটে আসবে। শব্দ বদলাতে Android সেটিংসে যান।';

  @override
  String get settingsAlwaysOn => 'সবসময় চালু';

  @override
  String get settingsQuietHours => 'নীরব সময়';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · উইজেট নীরবে আপডেট হতে থাকবে';
  }

  @override
  String get settingsQuietOff => 'রাতে নোটিফিকেশন বন্ধ রাখুন';

  @override
  String get settingsFrom => 'শুরু';

  @override
  String get settingsTo => 'শেষ';

  @override
  String get settingsQuietStartSame => 'শুরু আর শেষের সময় আলাদা দিন';

  @override
  String get settingsQuietEndSame => 'শেষ আর শুরুর সময় আলাদা দিন';

  @override
  String get settingsAllowNotifications => 'নোটিফিকেশনের অনুমতি দিন';

  @override
  String get settingsAndroidPermission => 'Android-এর অনুমতি';

  @override
  String get settingsNotificationsOn => 'নোটিফিকেশন চালু হয়েছে';

  @override
  String get settingsNotificationsOff =>
      'নোটিফিকেশন বন্ধ আছে। যেকোনো সময় এখান থেকে চালু করতে পারবেন।';

  @override
  String get settingsTurnOnAllow =>
      'Duosy-র জন্য নোটিফিকেশনের অনুমতি চালু করুন';

  @override
  String get settingsEnableInAndroid =>
      'Android সেটিংসে গিয়ে নোটিফিকেশন চালু করুন';

  @override
  String get settingsCallPopup => 'কল এলে পপ-আপ';

  @override
  String get settingsCallPopupHint => 'কল এলে স্ক্রিনের উপরে দেখাতে দিন';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get settingsLanguageSheetHint =>
      'শুধু এই ফোনের Duosy-র জন্য। আপনার মানুষের ভাষা আগের মতোই থাকবে।';

  @override
  String get settingsLanguagePhone => 'ফোনের ভাষা';

  @override
  String get settingsAppearance => 'চেহারা';

  @override
  String get settingsThemeSystem => 'সিস্টেম';

  @override
  String get settingsThemeLight => 'লাইট';

  @override
  String get settingsThemeDark => 'ডার্ক';

  @override
  String get settingsTextSize =>
      'লেখার আকার আপনার Android-এর ফন্ট সেটিং অনুযায়ী হয়।';

  @override
  String get signOutTitle => 'সাইন আউট করবেন?';

  @override
  String get signOutBody =>
      'আবার সাইন ইন না করা পর্যন্ত উইজেটে শুধু Duosy খোলার কথা লেখা থাকবে।';

  @override
  String get deleteTitle => 'অ্যাকাউন্ট মুছে ফেলবেন?';

  @override
  String get deleteBody =>
      'আপনার প্রোফাইল, পাঠানো সবকিছু আর জোড়া চিরতরে মুছে যাবে। এটা আর ফেরানো যাবে না।';

  @override
  String get deleteOk => 'চিরতরে মুছুন';

  @override
  String get deleteProgress => 'অ্যাকাউন্ট মোছা হচ্ছে… কয়েক মিনিট লাগতে পারে।';

  @override
  String get exportBusy => 'এক্সপোর্ট এখনো তৈরি হচ্ছে। হয়ে গেলে নিজেই খুলবে।';

  @override
  String get exportStarted =>
      'এক্সপোর্ট তৈরি হচ্ছে… কয়েক মিনিট লাগতে পারে। হয়ে গেলে নিজেই খুলবে।';

  @override
  String get exportEmpty => 'এক্সপোর্ট করার মতো এখনো কিছু নেই';

  @override
  String get exportShareText => 'Duosy স্মৃতির এক্সপোর্ট';

  @override
  String get privacyOnPhone => 'এই ফোনে';

  @override
  String get privacyAppLock => 'অ্যাপ লক';

  @override
  String get privacyAppLockHint => 'Duosy খুলতে পিন চাইবে';

  @override
  String get privacyYourMemories => 'আপনাদের স্মৃতি';

  @override
  String get privacyExport => 'আমাদের স্মৃতি এক্সপোর্ট করুন';

  @override
  String get privacyExportHint => 'ছবি আর একটা JSON ফাইল';

  @override
  String privacyUnpair(String name) {
    return '$name-এর সাথে জোড়া খুলুন';
  }

  @override
  String get privacyUnpairHint => '৭ দিন পর দুজনের স্মৃতি মুছে যাবে';

  @override
  String privacyUnpairTitle(String name) {
    return '$name-এর সাথে জোড়া খুলবেন?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'দুজনের স্মৃতি, প্রশ্ন, কাউন্টডাউন আর গাছ ৭ দিন পর মুছে যাবে। তার আগে দুজনেই সেগুলো এক্সপোর্ট করতে পারবেন, অথবা আবার একে অপরের সাথে জোড়া বেঁধে সব রেখে দিতে পারবেন। $name-কে জানানো হবে।';
  }

  @override
  String get privacyUnpairOk => 'জোড়া খুলুন';

  @override
  String get privacyAccount => 'অ্যাকাউন্ট';

  @override
  String get privacyDelete => 'আমার অ্যাকাউন্ট মুছুন';

  @override
  String get privacyDeleteHint => 'চিরতরে, পাঠানো সবকিছু সহ';

  @override
  String get privacyLegal => 'আইনি তথ্য';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get privacyTerms => 'ব্যবহারের শর্ত';

  @override
  String get privacyByDesign => 'শুরু থেকেই ব্যক্তিগত';

  @override
  String privacyPromise(String name) {
    return 'কোনো পাবলিক প্রোফাইল নেই, সার্চ নেই, অচেনা কেউ নেই। যা শেয়ার করবেন তা শুধু আপনি আর $name দেখতে পাবেন। ছবি থেকে লোকেশনের তথ্য মুছে ফেলা হয়। পাঠানোর সময় আর সার্ভারে রাখার সময় ডেটা এনক্রিপ্ট করা থাকে (এন্ড-টু-এন্ড নয়)।';
  }

  @override
  String get privacyNoStrangers => 'অচেনা কেউ নেই';

  @override
  String get privacyNoLocation => 'ছবিতে লোকেশন নেই';

  @override
  String get privacyEncrypted => 'এনক্রিপ্ট করা';

  @override
  String get helpCommon => 'সাধারণ প্রশ্ন';

  @override
  String get helpFastQ => 'ছবি কত তাড়াতাড়ি পৌঁছায়?';

  @override
  String get helpFastA =>
      'সাধারণত কয়েক সেকেন্ডে। কিছু ফোন ব্যাটারি বাঁচাতে পেছনের কাজ দেরিতে করে। “উইজেট আপডেট হচ্ছে না?” পাতাটা দেখুন।';

  @override
  String get helpPlusQ => 'Duosy Plus কি দুজনের জন্য?';

  @override
  String get helpPlusA =>
      'হ্যাঁ। একটা সাবস্ক্রিপশনেই দুজনের চলবে। জোড়া খুললে যিনি কিনেছেন, Plus তাঁর কাছেই থাকবে।';

  @override
  String get helpConnectQ => 'আমরা কীভাবে যুক্ত হব?';

  @override
  String get helpConnectA =>
      'একজন “আপনার মানুষকে ডাকুন” চেপে ৬ অক্ষরের কোড (বা লিংক) পাঠাবেন। অন্যজন “আমার কাছে কোড আছে” চেপে সেটা লিখবেন। কোড ঠিক হলেই আপনারা যুক্ত, জুটি বা সেরা বন্ধু হিসেবে, যিনি ডেকেছেন তিনি যেটা বেছেছেন। পরে সেটিংস → সম্পর্ক থেকে ধরন বদলাতে পারবেন।';

  @override
  String get helpStreakQ => 'স্ট্রিকে কী কী ধরা হয়?';

  @override
  String get helpStreakA =>
      'কিছু পাঠানো, হার্ট ট্যাপ করা, বা প্রতিদিনের প্রশ্নের উত্তর দেওয়া। দুজনেই কিছু করলে তবেই দিনটা গোনা হয়।';

  @override
  String get helpChangeQ => 'আমি কি আমার মানুষ বদলাতে পারি?';

  @override
  String get helpChangeA =>
      'গোপনীয়তা ও ডেটা থেকে জোড়া খুলুন, তারপর নতুন কাউকে ডাকুন।';

  @override
  String get helpTouch => 'যোগাযোগ করুন';

  @override
  String get helpReport => 'সমস্যা জানান';

  @override
  String get helpReportHint => 'কী সমস্যা হয়েছে আমাদের বলুন';

  @override
  String get helpRate => 'Duosy-কে রেটিং দিন';

  @override
  String get helpRateHint => 'এতে আমাদের সত্যিই উপকার হয়';

  @override
  String get helpHeroTitle => 'কীভাবে সাহায্য করতে পারি?';

  @override
  String get helpHeroBody =>
      'নিচে চটজলদি উত্তর আছে, অথবা আমাদের লিখুন। আমরা প্রতিটা মেসেজ পড়ি।';

  @override
  String get widgetHelpRefresh => 'এখনই উইজেট রিফ্রেশ করুন';

  @override
  String get widgetHelpRefreshed => 'উইজেট রিফ্রেশ হয়েছে';

  @override
  String get widgetHelpStuck =>
      'এখনো হচ্ছে না? উইজেটটা সরিয়ে আবার বসান, অথবা ফোন রিস্টার্ট করুন। Duosy খুললেই উইজেট রিফ্রেশ হয়।';

  @override
  String get widgetHelpNote =>
      'কিছু ফোন ব্যাটারি বাঁচাতে পেছনে চলা অ্যাপ থামিয়ে রাখে, তাই উইজেট আপডেট হতে দেরি হতে পারে। বেশির ভাগ ফোনে এই ধাপগুলোতেই ঠিক হয়ে যায়:';

  @override
  String get chatHeads => 'চ্যাট হেড';

  @override
  String get chatHeadsOff => 'মেসেঞ্জারের মতো অন্য অ্যাপের উপরে মেসেজ ভাসবে';

  @override
  String get chatHeadsOn =>
      'অন্য অ্যাপের উপরে মেসেজ ভাসছে · চ্যাট করতে ট্যাপ করুন';

  @override
  String get chatHeadsBlocked =>
      'Duosy-র জন্য বাবল বন্ধ আছে · “অনুমতি দিন” চাপুন';

  @override
  String get chatHeadsAllow => 'অনুমতি দিন';

  @override
  String get bubbleNotPaired =>
      'আগে Duosy খুলে আপনার মানুষের সাথে যুক্ত হোন 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Settings → Battery → Background usage limits → “Sleeping apps” থেকে Duosy সরিয়ে দিন';

  @override
  String get widgetHelpXiaomiLock => 'Recents-এ Duosy চেপে ধরে রাখুন → লক করুন';

  @override
  String get widgetHelpHuaweiManual =>
      'Settings → Battery → App launch → Duosy → Manage manually, তিনটাই চালু করুন';

  @override
  String get widgetHelpPixel => 'Google Pixel ও অন্যান্য';

  @override
  String get homeFindWidgets => 'উইজেটগুলো “আমি” ট্যাবে পাবেন';

  @override
  String homeLatestFrom(String name) {
    return '$name-এর পাঠানো সর্বশেষ';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countStringটা পাঠানো বাকি · ইন্টারনেট এলেই চলে যাবে';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'আপনার ছবিটা পাঠানো যায়নি',
      'note': 'আপনার নোটটা পাঠানো যায়নি',
      'doodle': 'আপনার আঁকাটা পাঠানো যায়নি',
      'voice_message': 'আপনার ভয়েস মেসেজটা পাঠানো যায়নি',
      'heart_tap': 'আপনার হার্ট ট্যাপটা পাঠানো যায়নি',
      'letter': 'আপনার চিঠিটা পাঠানো যায়নি',
      'surprise': 'আপনার সারপ্রাইজটা পাঠানো যায়নি',
      'answer': 'আপনার উত্তরটা পাঠানো যায়নি',
      'snap': 'আপনার স্ন্যাপটা পাঠানো যায়নি',
      'tap': 'আপনার ট্যাপটা পাঠানো যায়নি',
      'other': 'আপনার মেসেজটা পাঠানো যায়নি',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countStringটা জিনিস পাঠানো যায়নি';
  }

  @override
  String get homeMorning => 'শুভ সকাল';

  @override
  String get homeHey => 'কী খবর';

  @override
  String get homeEvening => 'শুভ সন্ধ্যা';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name-এর মন এখন $mood';
  }

  @override
  String homeReady(String name) {
    return '$name-এর সাথে সুন্দর একটা দিনের জন্য তৈরি?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'খুশি',
      'Loved': 'ভালোবাসায় ভরা',
      'Sleepy': 'ঘুম ঘুম',
      'Sick': 'অসুস্থ',
      'Stressed': 'চাপে আছি',
      'Excited': 'দারুণ উত্তেজিত',
      'Sad': 'মন খারাপ',
      'Busy': 'ব্যস্ত',
      'Calm': 'শান্ত',
      'Hungry': 'ক্ষুধার্ত',
      'Cold': 'ঠান্ডা লাগছে',
      'Tired': 'ক্লান্ত',
      'other': 'খুশি',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'স্ট্রিক';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'গাছ';

  @override
  String get homePlantWilted => 'যত্ন দরকার';

  @override
  String get homePlantOf => '৮ ধাপের মধ্যে';

  @override
  String get homeCountdown => 'কাউন্টডাউন';

  @override
  String get homeNextUp => 'এরপর';

  @override
  String get homeNextDate => 'পরের ডেট';

  @override
  String get homeToday => 'আজ';

  @override
  String get homeAddOne => 'যোগ করুন';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন বাকি',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'আপনি ও $name';
  }

  @override
  String get homeSendPhoto => 'একটা ছবি পাঠান';

  @override
  String homeSendPhotoHint(String name) {
    return '$name-এর হোম স্ক্রিনে পৌঁছে যাবে';
  }

  @override
  String get homeAnswerToday => 'আজকের প্রশ্নের উত্তর দিন';

  @override
  String get homeNewQuestion => 'প্রতিদিন সকালে নতুন একটা';

  @override
  String get homeSendTap => 'একটা হার্ট ট্যাপ পাঠান';

  @override
  String get homeSendTapHint => 'হালকা একটা কাঁপুনি, মানে “তোমার কথা ভাবছি”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name সেটা টের পাবে $emoji';
  }

  @override
  String get homeProgress => 'আজকের অগ্রগতি';

  @override
  String get homeAllDone => 'সব শেষ 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countStringটা বাকি';
  }

  @override
  String homeNext(String title) {
    return 'এরপর: $title';
  }

  @override
  String get homeRituals => 'আজকের ছোট ছোট কাজ';

  @override
  String get homeWidgetNudge =>
      'হোম স্ক্রিনে Duosy উইজেট বসান, কিছুই চোখ এড়াবে না';

  @override
  String homeWaitingPhoto(String name) {
    return '$name-এর প্রথম ছবির অপেক্ষায়';
  }

  @override
  String get homeSendFirst => 'আগে আপনিই একটা পাঠান না?';

  @override
  String get homeSecret => 'গোপন ভক্ত';

  @override
  String homeLatestSpoken(String name, String caption) {
    return '$name-এর পাঠানো সর্বশেষ। $caption। উত্তর দিতে খুলুন';
  }

  @override
  String get homeReply => 'উত্তর দিন';

  @override
  String homeTapSent(String label, String emoji) {
    return '“$label” পাঠানো হয়েছে $emoji';
  }

  @override
  String get homeHeartTap => 'হার্ট ট্যাপ';

  @override
  String get homeLoveTap => 'ভালোবাসার ট্যাপ';

  @override
  String homeThinkingOf(String name) {
    return '$name-এর কথা ভাবছেন?';
  }

  @override
  String get homeTapHint => 'হার্টে ট্যাপ করুন, অথবা ছোট্ট একটা মেসেজ পাঠান';

  @override
  String homeTapSpoken(String name) {
    return '$name-কে মনে পড়ার ট্যাপ পাঠান';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'হার্ট',
      'thinking': 'তোমার কথা ভাবছি',
      'miss': 'তোমাকে মিস করছি',
      'hug': 'আলিঙ্গন',
      'kiss': 'চুমু',
      'proud': 'তোমাকে নিয়ে গর্বিত',
      'love': 'ভালোবাসি',
      'other': 'হার্ট',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name বারবার আপনার কথাই ভাবছে',
      'miss': '$name আপনাকে খুব মিস করছে',
      'hug': '$name আপনাকে জড়িয়ে ধরেছে',
      'kiss': '$name আপনাকে একটা চুমু পাঠিয়েছে',
      'proud': '$name আপনাকে নিয়ে খুব গর্বিত',
      'love': '$name আপনাকে ভালোবাসে',
      'other': '$name আপনার কথা ভাবছে',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'দুজনেই উত্তর দিয়েছেন, দেখতে ট্যাপ করুন! 👀';

  @override
  String homeWaitingFor(String name) {
    return '$name-এর অপেক্ষায়…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name উত্তর দিয়েছে। এবার আপনার পালা!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'উত্তর দিলে $name-এর উত্তর দেখতে পাবেন';
  }

  @override
  String get homeQuestionOfDay => 'আজকের প্রশ্ন';

  @override
  String get homeChat => 'চ্যাট';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'চ্যাট, $countStringটা না পড়া';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name শুভরাত্রি বলেছে 💤';
  }

  @override
  String get homeGoodnight => 'শুভরাত্রি বলা';

  @override
  String get homeGoodnightHint => 'দিনের সেরা মুহূর্তটা শেয়ার করুন';

  @override
  String homeLetterOpened(String name) {
    return '$name-এর একটা চিঠি এখনই খুলেছে';
  }

  @override
  String homeSurprise(String name) {
    return '$name আপনাকে একটা সারপ্রাইজ পাঠিয়েছে';
  }

  @override
  String homeReason(String name) {
    return '$name-এর আজকের কারণটা এসে গেছে';
  }

  @override
  String get homeTapOpen => 'খুলতে ট্যাপ করুন';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'খুলতে ট্যাপ করুন · আরও $countStringটা অপেক্ষায়';
  }

  @override
  String get homeOnThisDay => 'আজকের এই দিনে';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString বছর আগে',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'এইমাত্র';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString মিনিট আগে';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ঘণ্টা আগে';
  }

  @override
  String get agoYesterday => 'গতকাল';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString দিন আগে';
  }

  @override
  String get popupShow => 'ইভেন্ট স্ক্রিনে দেখান';

  @override
  String get popupShowHint =>
      'তাহলে সময় হলে লক স্ক্রিনেও নিজে থেকে খুলবে। অনুমতি দিতে ট্যাপ করুন।';

  @override
  String get popupAlarms => 'অ্যালার্মের অনুমতি দিন';

  @override
  String get popupAlarmsHint =>
      'তাহলে এই ফোনে ইভেন্ট ঠিক সময়ে খুলবে আর বাজবে। অনুমতি দিতে ট্যাপ করুন।';

  @override
  String get popupLater => 'পরে ক্যালেন্ডার থেকেও এটা চালু করতে পারবেন';

  @override
  String get popupAlarmTitle => 'অ্যালার্ম বাজলে স্ক্রিনে দেখুন';

  @override
  String get popupMissTitle => 'কিছুই মিস হবে না';

  @override
  String get popupAlarmBody =>
      'ফোন লক থাকলেও এটা স্ক্রিনে খুলতে পারে, যাতে বন্ধ করতে বা পরে আবার বাজাতে পারেন।';

  @override
  String get popupMissBody =>
      'সময় হলে Duosy এটা স্ক্রিনে খুলতে পারে, অন্য অ্যাপের উপরে বা ফোন লক থাকলেও। কোনো শব্দ হবে না।';

  @override
  String get popupOverlayStep =>
      'এরপর ফোনের সেটিংস খুলবে: Duosy খুঁজে “Allow display over other apps” চালু করুন, তারপর ফিরে আসুন।';

  @override
  String get popupExactTitle => 'একদম ঠিক সময়ে';

  @override
  String get popupExactBody =>
      'তাহলে ইভেন্ট ঠিক মিনিটে খুলবে আর বাজবে। এরপর ফোনের সেটিংস খুলবে: Duosy-র জন্য “Allow setting alarms and reminders” চালু করুন, তারপর ফিরে আসুন।';

  @override
  String get popupOpenSettings => 'সেটিংস খুলুন';

  @override
  String get popupNoSettings =>
      'সেটিংস খোলা যায়নি। নিজে খুলে Apps-এর ভেতরে Duosy খুঁজুন।';

  @override
  String get introBadge => 'জুটি ও বন্ধুদের উইজেট';

  @override
  String get introHomeTitle => 'সোজা ওর হোম স্ক্রিনে';

  @override
  String get introHomeBody =>
      'ছবি, নোট বা আঁকা পাঠান, সোজা ওর উইজেটে পৌঁছে যাবে।';

  @override
  String get introTwoTitle => 'জুটি আর প্রিয় বন্ধুদের জন্য';

  @override
  String get introTwoBody =>
      'কাউন্টডাউন, স্ট্রিক, দুজনের একটা গাছ আর প্রতিদিনের প্রশ্ন, শুধু দুজনের জন্য।';

  @override
  String get introPrivateTitle => 'একান্ত, শুধু দুজনের';

  @override
  String get introPrivateBody =>
      'অচেনা কেউ নেই, পাবলিক প্রোফাইল নেই। শুধু আপনি আর আপনার মানুষ।';

  @override
  String get introSkip => 'বাদ দিন';

  @override
  String get introStart => 'শুরু করুন';

  @override
  String get introNext => 'পরেরটা';

  @override
  String get introNewNote => 'নতুন নোট';

  @override
  String get introThinking => 'তোমার\nকথা ভাবছি';

  @override
  String get introSent => 'পাঠানো হয়েছে';

  @override
  String get introCountdown => 'কাউন্টডাউন';

  @override
  String get introDaysToGo => 'দিন বাকি';

  @override
  String get introStreak => 'স্ট্রিক';

  @override
  String get introDaysRow => 'দিন টানা';

  @override
  String get introPlant => 'আমাদের গাছ';

  @override
  String get introWatered => 'আজ পানি\nপেয়েছে';

  @override
  String get introQuestion => 'আজকের প্রশ্ন';

  @override
  String get introQuestionSample => 'আজ কীসে হাসি পেয়েছে?';

  @override
  String get emailTypeFirst =>
      'আগে ইমেইল লিখুন, তারপর “পাসওয়ার্ড ভুলে গেছেন?” চাপুন';

  @override
  String get emailResetSent =>
      'এই ইমেইলে অ্যাকাউন্ট থাকলে একটা লিংক যাচ্ছে। স্প্যামও দেখুন।';

  @override
  String get commonBack => 'ফিরে যান';

  @override
  String get emailCreateTitle => 'অ্যাকাউন্ট খুলুন';

  @override
  String get emailSignInTitle => 'ইমেইল দিয়ে সাইন ইন';

  @override
  String get emailCreateHint =>
      'ইমেইল নিশ্চিত করতে একটা লিংক পাঠাব। আপনি এখনই শুরু করতে পারেন।';

  @override
  String get emailSignInHint =>
      'আগে Google দিয়ে ঢুকেছিলেন? ফিরে গিয়ে “Google দিয়ে এগিয়ে যান” চাপুন।';

  @override
  String get emailEmail => 'ইমেইল';

  @override
  String get emailPassword => 'পাসওয়ার্ড';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'অন্তত $countString অক্ষর';
  }

  @override
  String get emailShow => 'দেখান';

  @override
  String get emailHide => 'লুকান';

  @override
  String get emailCreate => 'অ্যাকাউন্ট খুলুন';

  @override
  String get emailSignIn => 'সাইন ইন';

  @override
  String get emailBusy =>
      'আপনার অ্যাকাউন্ট তৈরি হচ্ছে। এক মিনিট পর্যন্ত লাগতে পারে।';

  @override
  String get emailHave => 'অ্যাকাউন্ট আছে? সাইন ইন করুন';

  @override
  String get emailNew => 'নতুন এসেছেন? অ্যাকাউন্ট খুলুন';

  @override
  String get emailForgot => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get welcomeAddGoogle => 'একটা Google অ্যাকাউন্ট যোগ করুন';

  @override
  String get welcomeAddGoogleBody =>
      'এই ফোনে এখনো কোনো Google অ্যাকাউন্ট নেই। ফোনের সেটিংসে একটা যোগ করুন, তারপর ফিরে এসে “Google দিয়ে এগিয়ে যান” চাপুন।';

  @override
  String get welcomeAddAccount => 'অ্যাকাউন্ট যোগ করুন';

  @override
  String get welcomeOpenSettings =>
      'খুলুন: Settings › Accounts › Add account › Google';

  @override
  String get welcomeTitle => 'আপনার প্রিয় মানুষ,\nএকদম আপনার\nহোম স্ক্রিনে';

  @override
  String get welcomeBody =>
      'ছবি, নোট আর আঁকা পাঠান, কয়েক সেকেন্ডেই ওর উইজেটে দেখা যাবে। জুটি আর সেরা বন্ধুদের জন্য।';

  @override
  String get welcomeGoogle => 'Google দিয়ে এগিয়ে যান';

  @override
  String get welcomeDemo =>
      'ডেমো মোড: অ্যাকাউন্ট শুধু এই ফোনে থাকবে, আর একজন সাজানো সঙ্গী যুক্ত হবে।';

  @override
  String get welcomeAgree => 'এগিয়ে গেলে আপনি আমাদের ';

  @override
  String get welcomeTerms => 'শর্ত';

  @override
  String get welcomeAnd => ' ও ';

  @override
  String get welcomePrivacy => 'গোপনীয়তা নীতি';

  @override
  String get welcomeAge => ' মেনে নিচ্ছেন। শুধু ১৮+ বয়সীদের জন্য।';

  @override
  String get welcomeEmail => 'ইমেইল দিয়ে সাইন ইন বা সাইন আপ';

  @override
  String get welcomeMissYou => 'মিস করছি!';

  @override
  String get profileName => 'আপনার নাম';

  @override
  String get profileHint => 'যেমন, মিতু';

  @override
  String get profileSave => 'সেভ করুন';

  @override
  String get profileTitle => 'আপনার মানুষ আপনাকে কী নামে ডাকবে?';

  @override
  String get profileShows => 'এটা ওর উইজেটে দেখা যাবে।';

  @override
  String get profileContinue => 'এগিয়ে যান';

  @override
  String get profileDelete => 'অ্যাকাউন্ট মুছুন';

  @override
  String get profilePhoto => 'ছবি বদলান';

  @override
  String get profileTapPhoto => 'বদলাতে ছবিতে ট্যাপ করুন';

  @override
  String get profileAge => 'আমার বয়স ১৮ বা তার বেশি';

  @override
  String connectedTitle(String name) {
    return 'আপনি আর $name এখন যুক্ত!';
  }

  @override
  String get connectedBody =>
      'এবার Duosy উইজেট বসান, ওর ছবি সোজা আপনার হোম স্ক্রিনে আসবে।';

  @override
  String get connectedSetUp => 'আমার উইজেট বসান';

  @override
  String askNotifyTitle(String name) {
    return '$name আপনার কথা ভাবলেই জানুন';
  }

  @override
  String askNotifyBody(String name) {
    return 'শুধু $name-এর দিক থেকে কিছু এলে জানাব: নতুন ছবি, হার্ট ট্যাপ, প্রশ্নের উত্তর আর আপনাদের গাছ। যেকোনো সময় এটা বদলাতে পারবেন।';
  }

  @override
  String get askNotifyOn => 'নোটিফিকেশন চালু করুন';

  @override
  String get commonNotNow => 'এখন না';

  @override
  String get askNotifySample => 'নতুন ছবি 📸';

  @override
  String get pairWho => 'কার সাথে যুক্ত হচ্ছেন?';

  @override
  String get pairWhoHint => 'Duosy শুধু দুজনের জন্য। এটা পরে বদলাতে পারবেন।';

  @override
  String get pairPartner => 'আমার সঙ্গী';

  @override
  String get pairPartnerHint =>
      'জুটি মোড: ভালোবাসার নোট, দুষ্টু প্রশ্ন, বার্ষিকী';

  @override
  String get pairFriend => 'আমার সেরা বন্ধু';

  @override
  String get pairFriendHint =>
      'সেরা বন্ধু মোড: নিজেদের মজা, বন্ধুত্বের প্রশ্ন, ঘোরাঘুরি';

  @override
  String pairSaveMemories(String name) {
    return '$name-এর সাথের স্মৃতিগুলো রেখে দিন';
  }

  @override
  String pairDeletedAfter(String date) {
    return '$date-এর পর এগুলো মুছে যাবে। তার আগেই ছবি আর উত্তরগুলো এক্সপোর্ট করুন।';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return '$date-এর পর এগুলো মুছে যাবে। তার আগেই ছবি আর উত্তরগুলো এক্সপোর্ট করুন, অথবা $name-এর সাথে আবার জোড়া বেঁধে সব ফিরে পান।';
  }

  @override
  String get pairExport => 'স্মৃতি এক্সপোর্ট করুন';

  @override
  String get pairTheyAre => 'সে আমার… (না দিলেও চলবে)';

  @override
  String get pairHow =>
      'একজন কোড পাঠাবেন, অন্যজন সেটা লিখবেন। ব্যস, আপনারা যুক্ত।';

  @override
  String get pairInvite => 'আপনার মানুষকে ডাকুন';

  @override
  String get pairHaveCode => 'আমার কাছে কোড আছে';

  @override
  String pairInviteYour(String label) {
    return 'আপনার $label-কে ডাকুন';
  }

  @override
  String get pairInviteHint =>
      'ওকে এই কোড (বা লিংক) পাঠান। Duosy-তে কোডটা লিখলেই আপনারা যুক্ত।';

  @override
  String get pairInviteFailed => 'আপনার কোড তৈরি করা যায়নি';

  @override
  String get commonTryAgain => 'আবার চেষ্টা করুন';

  @override
  String get pairYourCode => 'আপনার কোড';

  @override
  String pairCodeSpoken(String code) {
    return 'আমন্ত্রণ কোড $code';
  }

  @override
  String get pairCodeCopied => 'কোড কপি হয়েছে';

  @override
  String get pairCopyCode => 'কোড কপি করুন';

  @override
  String get pairNewCode => 'নতুন কোড নিন';

  @override
  String get pairShareLink => 'লিংক শেয়ার করুন';

  @override
  String pairShareText(String link, String code) {
    return 'Duosy-তে আমার সাথে যুক্ত হও 👋 একে অপরের হোম স্ক্রিনে জিনিস পাঠাতে পারব: $link (কোড $code)';
  }

  @override
  String get pairWaiting => 'ওর যোগ দেওয়ার অপেক্ষায়…';

  @override
  String get pairDemoJoin =>
      'ডেমো মোড: কয়েক সেকেন্ডে একজন সাজানো সঙ্গী যোগ দেবে।';

  @override
  String get pairEnterCode => 'ওর কোড লিখুন';

  @override
  String get pairDemoCode =>
      'ডেমো মোড: যেকোনো ৬টা অক্ষর দিলেই একজন সাজানো সঙ্গীর সাথে যুক্ত হবেন।';

  @override
  String get pairFindCode =>
      'ওর Duosy অ্যাপে “আপনার মানুষকে ডাকুন”-এর নিচে এটা পাবেন।';

  @override
  String get pairInviteCode => 'আমন্ত্রণ কোড';

  @override
  String get pairConnect => 'যুক্ত হোন';

  @override
  String get pairExpired => 'এই কোডের মেয়াদ শেষ';

  @override
  String get pairExpiresMinute => 'এক মিনিটে মেয়াদ শেষ হবে';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString মিনিটে মেয়াদ শেষ হবে';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ঘণ্টায় মেয়াদ শেষ হবে';
  }

  @override
  String tutorialSpoken(String name) {
    return 'ফোনের হোম স্ক্রিনে Duosy উইজেটে $name-এর পাঠানো ছবি';
  }

  @override
  String get tutorialSentPhoto => 'একটা ছবি পাঠিয়েছে';

  @override
  String get tutorialNow => 'এখন';

  @override
  String get tutorialPutBefore => 'এবার ';

  @override
  String get tutorialPutAfter => '-কে আপনার হোম স্ক্রিনে আনুন';

  @override
  String get tutorialSetBefore => 'হয়ে গেছে! ';

  @override
  String get tutorialSetAfter => ' এখন আপনার হোম স্ক্রিনে';

  @override
  String get tutorialSetBody =>
      'এখন থেকে ও যা পাঠাবে সব ওখানেই দেখা যাবে, অ্যাপ খুলতে হবে না।';

  @override
  String get tutorialPutBody =>
      'উইজেটই Duosy-র প্রাণ। ও যা পাঠাবে, সাথে সাথে এখানে দেখা যাবে।';

  @override
  String get tutorialOrPlace => 'অথবা নিজেই বসান';

  @override
  String get tutorialHow => 'যেভাবে বসাবেন';

  @override
  String get tutorialBigger => 'আরও বড় ছবি চান?';

  @override
  String get tutorialBiggerHint => 'উইজেট চেপে ধরে কিনারা টেনে বড় করুন।';

  @override
  String get tutorialAdd => 'হোম স্ক্রিনে বসান';

  @override
  String get commonDone => 'হয়ে গেছে';

  @override
  String get tutorialLater => 'পরে করব';

  @override
  String get stepHold => 'চেপে ধরুন';

  @override
  String get stepHoldHint => 'হোম স্ক্রিনের ফাঁকা জায়গা';

  @override
  String get stepFind => 'খুঁজুন';

  @override
  String get stepFindHint => 'Widgets-এর ভেতরে “Duosy”';

  @override
  String get stepDrop => 'বসান';

  @override
  String get stepDropHint => 'ছবির উইজেটটা জায়গামতো';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'দেখার পর',
      'day': '২৪ ঘণ্টা',
      'week': '৭ দিন',
      'month': '১ মাস',
      'year': '১ বছর',
      'other': 'কখনো না',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'দেখলে',
      'day': '২৪ ঘ.',
      'week': '৭ দিন',
      'month': '১ মাস',
      'year': '১ বছর',
      'other': 'বন্ধ',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'দেখার পর',
      'day': '২৪ ঘণ্টা',
      'week': '৭ দিন',
      'month': '১ মাস',
      'year': '১ বছর',
      'other': 'বন্ধ',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (ডিফল্ট)';
  }

  @override
  String get chatYou => 'আপনি';

  @override
  String get chatTtlTitle => 'নিজে মুছে যাওয়া মেসেজ';

  @override
  String get chatTtlFirst =>
      'নতুন মেসেজ পাঠানোর এতক্ষণ পর দুজনের কাছ থেকেই মুছে যাবে। আপনি একবার ঠিক করলে শুধু আপনিই বদলাতে পারবেন।';

  @override
  String get chatTtlMine =>
      'নতুন মেসেজ পাঠানোর এতক্ষণ পর দুজনের কাছ থেকেই মুছে যাবে। শুধু আপনিই এটা বদলাতে পারবেন।';

  @override
  String chatTtlTheirs(String name) {
    return '$name এটা ঠিক করেছে, তাই শুধু $name বদলাতে পারবে। অনুরোধ জানাতে একটা বেছে নিন।';
  }

  @override
  String get chatTtlViewedHint =>
      'দেখার পর: দেখা হলে আর চ্যাট বন্ধ করলে মুছে যাবে।';

  @override
  String chatTtlAsked(String name) {
    return '$name-কে অনুরোধ পাঠানো হয়েছে। $name রাজি হলে বদলাবে।';
  }

  @override
  String get chatSendPhoto => 'একটা ছবি পাঠান';

  @override
  String chatSendPhotoHint(String name) {
    return '$name-এর সাথে চ্যাটে দেখা যাবে।';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$limit বারের মধ্যে $countString বার খুলেছে',
      zero: '$limit বারের মধ্যে এখনো খোলেনি',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'এই স্ন্যাপটা আর নেই';

  @override
  String get chatPhotoLocked => 'ছবিটা আপনি দেখে ফেলেছেন। এটা লক হয়ে গেছে 🔒';

  @override
  String get chatSavedPhotos => 'আপনার ছবিতে সেভ হয়েছে';

  @override
  String get chatMicOff => 'ভয়েস মেসেজ পাঠাতে মাইক্রোফোন চালু করুন';

  @override
  String get chatRecordFailed => 'রেকর্ড শুরু করা যায়নি';

  @override
  String get chatHoldLonger => 'আরেকটু বেশি সময় রেকর্ড করুন';

  @override
  String get chatSavedToast => 'সেভ হয়েছে। মেসেজটা মুছে যাবে না';

  @override
  String chatUnsaved(String what) {
    return 'সেভ সরানো হয়েছে। $what';
  }

  @override
  String chatGoesIn(String label) {
    return '$label পর মুছে যাবে';
  }

  @override
  String get chatGoesSeen => 'দেখা হলেই মুছে যাবে';

  @override
  String get chatStays => 'আপনি না মোছা পর্যন্ত থাকবে';

  @override
  String chatDownloadNote(String name) {
    return 'ছবিটা ডাউনলোড করলে $name জানতে পারবে';
  }

  @override
  String get chatReply => 'উত্তর দিন';

  @override
  String get chatCopy => 'কপি';

  @override
  String get chatDownload => 'ডাউনলোড';

  @override
  String get chatSave => 'সেভ করুন';

  @override
  String get chatUnsave => 'সেভ সরান';

  @override
  String get chatDelete => 'মুছুন';

  @override
  String get chatCopied => 'কপি হয়েছে';

  @override
  String get chatMoreReactions => 'আরও রিঅ্যাকশন';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countStringটা মেসেজ মুছবেন?';
  }

  @override
  String get chatRemoveLine => 'এই লাইনটা সরাবেন?';

  @override
  String get chatDeleteOne => 'মেসেজটা মুছবেন?';

  @override
  String get chatRemoveForMe => 'আমার কাছ থেকে সরান';

  @override
  String get chatDeleteForMe => 'আমার কাছ থেকে মুছুন';

  @override
  String chatStillHasMany(String name) {
    return '$name-এর কাছে এগুলো থাকবে';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name-এর কাছে এটা থাকবে';
  }

  @override
  String get chatDeleteBoth => 'দুজনের কাছ থেকেই মুছুন';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'আপনার কাছ থেকে $countStringটা মেসেজ মোছা হয়েছে';
  }

  @override
  String get chatDeletedOne => 'আপনার কাছ থেকে মোছা হয়েছে';

  @override
  String get chatUndo => 'ফিরিয়ে আনুন';

  @override
  String get chatStopChoosing => 'বাছাই বন্ধ করুন';

  @override
  String get chatDeleteMessages => 'মেসেজ মুছুন';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'মুছুন ($countString)';
  }

  @override
  String get chatTyping => 'লিখছে…';

  @override
  String get chatJustTwo => 'শুধু আপনারা দুজন';

  @override
  String get chatAudioCall => 'অডিও কল';

  @override
  String get chatOpenInDuosy => 'Duosy-তে খুলুন';

  @override
  String get chatReplyingSelf => 'নিজের মেসেজের উত্তর';

  @override
  String chatReplyingTo(String name) {
    return '$name-কে উত্তর';
  }

  @override
  String chatMessageHint(String name) {
    return '$name-কে লিখুন';
  }

  @override
  String get chatRecordVoice => 'ভয়েস মেসেজ রেকর্ড করুন';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'স্ন্যাপের',
      'other': 'ছবির',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'আপনি নিজের $what স্ক্রিনশট নিয়েছেন',
      'mineTheirs': 'আপনি $name-এর $what স্ক্রিনশট নিয়েছেন',
      'theirsOwn': '$name নিজের $what স্ক্রিনশট নিয়েছে',
      'other': '$name আপনার $what স্ক্রিনশট নিয়েছে',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'আপনি নিজের $what স্ক্রিন রেকর্ড করেছেন',
      'mineTheirs': 'আপনি $name-এর $what স্ক্রিন রেকর্ড করেছেন',
      'theirsOwn': '$name নিজের $what স্ক্রিন রেকর্ড করেছে',
      'other': '$name আপনার $what স্ক্রিন রেকর্ড করেছে',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'আপনি নিজের ছবি সেভ করেছেন',
      'mineTheirs': 'আপনি $name-এর ছবি সেভ করেছেন',
      'theirsOwn': '$name নিজের ছবি সেভ করেছে',
      'other': '$name আপনার ছবি সেভ করেছে',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'আপনি স্ক্রিনশট নিয়েছেন',
      'recording': 'আপনি স্ক্রিন রেকর্ড করেছেন',
      'saved': 'আপনি একটা ছবি সেভ করেছেন',
      'ttlOff': 'আপনি অটো-ডিলিট বন্ধ করেছেন',
      'ttlAskOff': 'আপনি অটো-ডিলিট বন্ধ করতে বলেছেন',
      'other': 'আপনি অটো-ডিলিট আগের মতোই রেখেছেন',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name স্ক্রিনশট নিয়েছে',
      'recording': '$name স্ক্রিন রেকর্ড করেছে',
      'saved': '$name একটা ছবি সেভ করেছে',
      'ttlOff': '$name অটো-ডিলিট বন্ধ করেছে',
      'ttlAskOff': '$name অটো-ডিলিট বন্ধ করতে বলেছে',
      'other': '$name অটো-ডিলিট আগের মতোই রেখেছে',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'আপনি অটো-ডিলিট ঠিক করেছেন: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name অটো-ডিলিট ঠিক করেছে: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'আপনি অটো-ডিলিট চেয়েছেন: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name অটো-ডিলিট চেয়েছে: $choice';
  }

  @override
  String get chatCallNotConnected => 'কল সংযোগ হয়নি';

  @override
  String get chatCallNoAnswer => 'কল · কেউ ধরেনি';

  @override
  String get chatCallMissed => 'মিসড কল';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name কলটা কেটে দিয়েছে';
  }

  @override
  String get chatCallYouDeclined => 'আপনি কলটা কেটে দিয়েছেন';

  @override
  String chatCallYou(String length) {
    return 'আপনি কল করেছিলেন · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name কল করেছিল · $length';
  }

  @override
  String get chatUpdateApp => 'এটা দেখতে অ্যাপ আপডেট করুন';

  @override
  String get chatCallAgain => 'আবার কল করুন';

  @override
  String get chatCallBack => 'কল ব্যাক করুন';

  @override
  String get chatView => 'দেখুন';

  @override
  String get chatTtlChanged => '✓ বদলানো হয়েছে';

  @override
  String chatTtlTheyKept(String name) {
    return '$name আগেরটাই রেখেছে';
  }

  @override
  String get chatTtlYouKept => 'আপনি আগেরটাই রেখেছেন';

  @override
  String chatTtlTheyOff(String name) {
    return '$name বন্ধ করেছে';
  }

  @override
  String get chatTtlYouOff => 'আপনি বন্ধ করেছেন';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name বেছেছে: $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'আপনি বেছেছেন: $choice';
  }

  @override
  String get chatTtlReplaced => 'নতুন অনুরোধ এসেছে';

  @override
  String get chatDecline => 'না';

  @override
  String get chatAccept => 'রাজি';

  @override
  String chatWaitingFor(String name) {
    return '$name-এর অপেক্ষায়';
  }

  @override
  String get chatNotChanged => 'বদলানো হয়নি';

  @override
  String get chatSnap => 'স্ন্যাপ';

  @override
  String get chatPhoto => 'ছবি';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $countString বার দেখা যাবে',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'পাঠানো হচ্ছে…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString বার',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'পৌঁছেছে';

  @override
  String chatDeliveredOpens(String times) {
    return 'পৌঁছেছে · $times খোলা যাবে';
  }

  @override
  String get chatOpened => 'খুলেছে';

  @override
  String get chatSeenLocked => 'দেখা হয়েছে · লক';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return '$seen/$limit বার দেখেছে · লক';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return '$seen/$limit বার দেখেছে · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit বার দেখেছেন · $left';
  }

  @override
  String get chatTapDownload => 'ডাউনলোড করতে ট্যাপ করুন';

  @override
  String get chatDownloadsOnline => 'ইন্টারনেট এলে ডাউনলোড হবে';

  @override
  String chatLoadingPct(String percent) {
    return 'লোড হচ্ছে… $percent%';
  }

  @override
  String get chatLoading => 'লোড হচ্ছে…';

  @override
  String get chatTapView => 'দেখতে ট্যাপ করুন';

  @override
  String get chatTapViewPhoto => 'ছবি দেখতে ট্যাপ করুন';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা ছবি যায়নি · আবার পাঠাতে ট্যাপ করুন',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'ইন্টারনেটের অপেক্ষায়';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countStringটা ছবি পাঠানো হচ্ছে…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return '$totalটার মধ্যে $number নম্বরটা যাচ্ছে…';
  }

  @override
  String get chatRemove => 'সরান';

  @override
  String get chatStopSending => 'পাঠানো বন্ধ করুন';

  @override
  String chatTapRetry(String error) {
    return '$error · আবার চেষ্টা করতে ট্যাপ করুন';
  }

  @override
  String get chatWaiting => 'অপেক্ষায়…';

  @override
  String chatPreparing(String percent) {
    return 'তৈরি হচ্ছে… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'পাঠানো হচ্ছে… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 ভয়েস · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 ছবি',
      'voice': '🎤 ভয়েস মেসেজ',
      'other': '🎥 স্ন্যাপ',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 মেসেজ মোছা হয়েছে';

  @override
  String get chatSaved => 'সেভ করা';

  @override
  String get chatSeen => 'দেখেছে';

  @override
  String chatTtlTip(String label) {
    return 'নিজে মুছে যাওয়া মেসেজ: $label';
  }

  @override
  String get chatCancelReply => 'উত্তর বাতিল';

  @override
  String get chatSendSnapTip => 'মুছে যাওয়া স্ন্যাপ পাঠান';

  @override
  String callLengthSec(String s) {
    return '$s সেকেন্ড';
  }

  @override
  String callLengthMin(String m) {
    return '$m মিনিট';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m মিনিট $s সেকেন্ড';
  }

  @override
  String callLengthHr(String h) {
    return '$h ঘণ্টা';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h ঘণ্টা $m মিনিট';
  }

  @override
  String get chatSaveToPhone => 'ফোনে সেভ করুন';

  @override
  String get chatKept =>
      'মেসেজ থেকে যায়। নিজে মুছে যাওয়া চালু করতে ট্যাপ করুন।';

  @override
  String get chatGoViewed => 'দেখা হলে আর চ্যাট বন্ধ করলে মেসেজ মুছে যায়।';

  @override
  String chatGoAfter(String label) {
    return '$label পর মেসেজ মুছে যায়।';
  }

  @override
  String get chatStarterHeyCouple => 'এই যে তুমি 💜';

  @override
  String get chatStarterThinking => 'তোমার কথা ভাবছি 🥰';

  @override
  String get chatStarterDay => 'দিন কেমন যাচ্ছে?';

  @override
  String get chatStarterHeyFriend => 'এই যে 👋';

  @override
  String get chatStarterGuess => 'বলো তো কী হয়েছে 😄';

  @override
  String chatSayHi(String name) {
    return '$name-কে কিছু বলুন';
  }

  @override
  String get chatOnlyTwo => 'শুধু আপনারা দুজন। আর কেউ এই চ্যাট দেখতে পারে না।';

  @override
  String get chatNewest => 'সর্বশেষ মেসেজ';

  @override
  String get snapNoCamera => 'এই ফোনে ক্যামেরা নেই';

  @override
  String get snapAllowCamera => 'স্ন্যাপ পাঠাতে সেটিংসে ক্যামেরার অনুমতি দিন';

  @override
  String get snapAllowMic => 'স্ন্যাপ পাঠাতে সেটিংসে মাইক্রোফোনের অনুমতি দিন';

  @override
  String get snapCameraFailed => 'ক্যামেরা চালু করা যায়নি';

  @override
  String get snapTapStart => 'শুরু করতে ট্যাপ করুন, থামাতে আবার ট্যাপ করুন';

  @override
  String get commonOpenSettings => 'সেটিংস খুলুন';

  @override
  String get commonClose => 'বন্ধ করুন';

  @override
  String snapSeconds(String seconds) {
    return '$seconds সেকেন্ডের স্ন্যাপ';
  }

  @override
  String get snapStop => 'রেকর্ড থামান';

  @override
  String get snapStart => 'রেকর্ড শুরু করুন';

  @override
  String get snapSwitch => 'ক্যামেরা বদলান';

  @override
  String get snapTapStop => 'থামাতে ট্যাপ করুন';

  @override
  String snapTapRecord(String seconds) {
    return 'রেকর্ড করতে ট্যাপ করুন, সর্বোচ্চ $seconds সেকেন্ড';
  }

  @override
  String get photoCamera => 'ক্যামেরা';

  @override
  String get photoGallery => 'গ্যালারি';

  @override
  String get photoStaysHint => 'অন্য মেসেজের মতোই চ্যাটে থাকবে।';

  @override
  String photoViewsHint(String name, String times) {
    return '$name এটা $times খুলতে পারবে, তারপর লক হয়ে যাবে। সেভ করতে পারবে না, আর স্ক্রিনশট নিলে আপনি জানতে পারবেন।';
  }

  @override
  String get photoNoLimit => 'সীমা নেই';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'বার',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return '$times দেখা যাবে';
  }

  @override
  String get photoSend => 'ছবি পাঠান';

  @override
  String get snapSendTitle => 'একটা স্ন্যাপ পাঠান';

  @override
  String snapSendHint(String name, String times) {
    return '$name এটা $times দেখতে পারবে, তারপর আর থাকবে না। সেভ করতে পারবে না, আর স্ক্রিনশট নিলে আপনি জানতে পারবেন।';
  }

  @override
  String get snapSend => 'স্ন্যাপ পাঠান';

  @override
  String get snapOpenFailed => 'এটা খোলা যায়নি। আবার চেষ্টা করুন।';

  @override
  String snapFrom(String name) {
    return '🎥 $name-এর স্ন্যাপ';
  }

  @override
  String photoFrom(String name) {
    return '📷 $name-এর ছবি';
  }

  @override
  String get snapLast => 'এটাই শেষবার, তারপর আর থাকবে না';

  @override
  String get photoLast => 'এটাই শেষবার, তারপর লক হয়ে যাবে 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এর পর আরও $countString বার দেখা যাবে',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · বন্ধ করতে ট্যাপ করুন';
  }

  @override
  String get voiceCancel => 'রেকর্ড বাতিল';

  @override
  String get voiceSend => 'ভয়েস মেসেজ পাঠান';

  @override
  String get voiceFailed => 'ভয়েস মেসেজটা চালানো যায়নি';

  @override
  String get voicePause => 'থামান';

  @override
  String get voicePlay => 'ভয়েস মেসেজ চালান';

  @override
  String voiceSpeed(String speed) {
    return 'চালানোর গতি $speed';
  }

  @override
  String get cameraOffTitle => 'Duosy-র জন্য ক্যামেরা বন্ধ';

  @override
  String get cameraOffBody =>
      'ছবি তুলতে সেটিংসে Duosy-র জন্য ক্যামেরা চালু করুন।';

  @override
  String reactedOne(String name, String emoji) {
    return '$name রিঅ্যাক্ট করেছে $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name-ও রিঅ্যাক্ট করেছে $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'রিঅ্যাকশন সরান $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'রিঅ্যাক্ট করুন $emoji';
  }

  @override
  String get replyLove => 'দারুণ লেগেছে 😍';

  @override
  String get replyMissFriend => 'মিস করছি 🤗';

  @override
  String get replyMissCouple => 'মিস করছি 💕';

  @override
  String get replyHaha => 'হাহা 😂';

  @override
  String get replyCallMe => 'কল দেবে? 📞';

  @override
  String get replyAww => 'আহারে 🥺';

  @override
  String get replySame => 'আমারও! ✨';

  @override
  String get sendQueued => 'ইন্টারনেট নেই। সংযোগ ফিরলে নিজেই চলে যাবে 📶';

  @override
  String replySent(String name, String emoji) {
    return '$name-কে পাঠানো হয়েছে $emoji';
  }

  @override
  String get replyFromSecret => 'একজন গোপন ভক্তের কাছ থেকে 🕵️';

  @override
  String replyFrom(String name) {
    return '$name-এর কাছ থেকে';
  }

  @override
  String get replyNothing => 'এখনো কিছু নেই';

  @override
  String get replyNothingHint =>
      'ও কিছু পাঠালে এখানে আর আপনার উইজেটে দেখা যাবে।';

  @override
  String get replyQuick => 'চটজলদি উত্তর';

  @override
  String get replyHeart => 'একটা হার্ট পাঠান';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'প্রিয় বন্ধু',
      'Love': 'ভালোবাসা',
      'Fun': 'মজা',
      'Cozy': 'আরাম',
      'other': 'মৌসুমি',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'অন্য ছবি';

  @override
  String get sendAnotherHint => 'স্টিকার আর ক্যাপশন থেকে যাবে।';

  @override
  String get sendLocationBuild =>
      'এই বিল্ডে লোকেশন তৈরি নেই, অ্যাপ বন্ধ করে আবার চালান।';

  @override
  String sendLocationOpenFailed(String error) {
    return 'ক্যামেরা বা লোকেশন খোলা যায়নি ($error)।';
  }

  @override
  String get sendLocationNotFound =>
      'আপনার লোকেশন পাওয়া যায়নি। আবার চেষ্টা করুন।';

  @override
  String get sendAnonymous =>
      'নাম গোপন রেখে পাঠানো হয়েছে 🕵️ ইচ্ছা হলে স্মৃতি থেকে নাম জানিয়ে দিন';

  @override
  String sendDone(String name, String emoji) {
    return '$name-এর উইজেটে পাঠানো হয়েছে $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'আজ আপনি $countStringটা পাঠিয়েছেন';
  }

  @override
  String sendLimitAd(String number) {
    return 'Duosy Plus নিলে দুজনেই যত খুশি পাঠাতে পারবেন। অথবা ছোট একটা বিজ্ঞাপন দেখে আজ আরও $numberটা পান।';
  }

  @override
  String get sendLimitTomorrow =>
      'Duosy Plus নিলে দুজনেই যত খুশি পাঠাতে পারবেন। অথবা কাল আবার পাঠান।';

  @override
  String sendWatchAd(String number) {
    return 'বিজ্ঞাপন দেখে আরও $numberটা নিন';
  }

  @override
  String sendUnlocked(String number) {
    return 'আজকের জন্য আরও $numberটা পাঠাতে পারবেন';
  }

  @override
  String get sendSaveMemories => 'স্মৃতিতেও রাখুন';

  @override
  String get sendSecret => 'গোপন ভক্ত হয়ে পাঠান 🕵️';

  @override
  String sendSecretHint(String name) {
    return 'আপনি না জানানো পর্যন্ত $name বুঝবে না এটা আপনার পাঠানো';
  }

  @override
  String sendToWidget(String name) {
    return '$name-এর উইজেটে পাঠান';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'আজ বাকি $left/$total';
  }

  @override
  String get sendNote => 'নোট';

  @override
  String get sendDoodle => 'আঁকা';

  @override
  String get sendLocation => 'লোকেশন';

  @override
  String get sendPhotoHint =>
      'দুই আঙুলে ছোট-বড়, টেনে সরান, দুবার ট্যাপে মানিয়ে নিন';

  @override
  String get sendStickerHint =>
      'স্টিকার টেনে সরান, দুই আঙুলে ছোট-বড়, চেপে ধরে মুছুন';

  @override
  String get sendShareMoment => 'একটা মুহূর্ত শেয়ার করুন';

  @override
  String get sendRotate => 'ঘোরান';

  @override
  String get sendAddSticker => 'স্টিকার দিন';

  @override
  String get sendOtherPhoto => 'অন্য ছবি বাছুন';

  @override
  String get sendPenSize => 'কলমের মাপ';

  @override
  String get sendEraser => 'ইরেজার';

  @override
  String get sendDrawOver => 'ছবির উপর আঁকুন';

  @override
  String get sendRemovePhoto => 'ছবি সরান';

  @override
  String get sendWhere => 'আপনি কোথায় আছেন দেখান';

  @override
  String get sendWhereHint => 'একটা ছবি তুলুন, জায়গা আর সময় আমরা বসিয়ে দেব।';

  @override
  String get sendOpenCamera => 'ক্যামেরা খুলুন';

  @override
  String get sendUpdateLocation => 'লোকেশন আপডেট করুন';

  @override
  String get sendRetake => 'আবার ছবি তুলুন';

  @override
  String get sendFinding => 'আপনার লোকেশন খোঁজা হচ্ছে…';

  @override
  String get sendNoLocation => 'লোকেশন পাওয়া যাচ্ছে না';

  @override
  String get sendHere => 'এই মুহূর্তে এখানে';

  @override
  String get sendPenColour => 'কলমের রং';

  @override
  String get sendCaption => 'ক্যাপশন লিখুন';

  @override
  String get sendWriteSweet => 'মিষ্টি কিছু লিখুন…';

  @override
  String sendBackground(String name) {
    return 'ব্যাকগ্রাউন্ড $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'গোল',
      'serif': 'সেরিফ',
      'other': 'মনো',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'স্মৃতি';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'ছবি',
      'note': 'নোট',
      'doodle': 'আঁকা',
      'location': 'লোকেশন',
      'other': 'স্মৃতি',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'হাহা, দারুণ তো 😂';

  @override
  String get memStart => 'আপনাদের স্মৃতির খাতা এখান থেকে শুরু';

  @override
  String get memStartBody =>
      'দুজনে যা পাঠাবেন, সব মাস ধরে ধরে এখানে জমা থাকবে।';

  @override
  String get memSend => 'কিছু পাঠান';

  @override
  String get memAdmirer => 'একজন গোপন ভক্ত 🕵️';

  @override
  String get commonShare => 'শেয়ার করুন';

  @override
  String get memTakeBack => 'ফিরিয়ে নিন';

  @override
  String get memTakeBackTitle => 'এটা ফিরিয়ে নেবেন?';

  @override
  String memTakeBackBody(String name) {
    return 'দুজনের কাছ থেকেই মুছে যাবে, $name-এর উইজেট থেকেও।';
  }

  @override
  String get memTakenBack => 'ফিরিয়ে নেওয়া হয়েছে';

  @override
  String get memNotFound => 'পাওয়া যায়নি';

  @override
  String get memYouRevealed => 'আপনি নিজের নাম জানিয়েছেন 💘';

  @override
  String memAdmirerWas(String name) {
    return 'আপনার গোপন ভক্ত ছিল $name 💘';
  }

  @override
  String get memGuess => 'একজন গোপন ভক্ত পাঠিয়েছে… কে হতে পারে? 👀';

  @override
  String get memSentSecret => 'নাম গোপন রেখে পাঠানো · নিজের নাম জানান';

  @override
  String get memRevealTitle => 'নিজের নাম জানাবেন?';

  @override
  String memRevealBody(String name) {
    return '$name জেনে যাবে এটা আপনি পাঠিয়েছেন।';
  }

  @override
  String get memReveal => 'জানিয়ে দিন';

  @override
  String get memRevealed => 'জানিয়ে দেওয়া হয়েছে! 💘';

  @override
  String get calTitle => 'আমাদের ক্যালেন্ডার';

  @override
  String get commonAdd => 'যোগ করুন';

  @override
  String get calComingUp => 'সামনে যা আছে';

  @override
  String get calTodayBang => 'আজই!';

  @override
  String get calNothing => 'কোনো পরিকল্পনা নেই';

  @override
  String get calNothingHint => 'একসাথে কিছু ঠিক করতে ট্যাপ করুন 💫';

  @override
  String get calPlanSomething => 'পরিকল্পনা করুন';

  @override
  String get calPrevMonth => 'আগের মাস';

  @override
  String get calNextMonth => 'পরের মাস';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা ইভেন্ট',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$name-এর ঘড়িতে $time';
  }

  @override
  String get calDeleteTitle => 'মুছে ফেলবেন?';

  @override
  String calDeleteBody(String title) {
    return '“$title” দুজনের কাছ থেকেই মুছে যাবে।';
  }

  @override
  String calUntilIn(String date) {
    return '$date পর্যন্ত';
  }

  @override
  String get calAllDay => 'সারাদিন';

  @override
  String get calAllDayIn => 'সারাদিন';

  @override
  String get calEveryYearIn => 'প্রতি বছর';

  @override
  String get calOnlineIn => 'অনলাইনে';

  @override
  String get calInPersonIn => 'সামনাসামনি';

  @override
  String calDaysShort(String days) {
    return '$days দিন';
  }

  @override
  String calDeleteNamed(String title) {
    return '$title মুছুন';
  }

  @override
  String get unitMin => 'মিনিট';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String unitDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন',
    );
    return '$_temp0';
  }

  @override
  String unitWeeks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সপ্তাহ',
    );
    return '$_temp0';
  }

  @override
  String spanMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString মিনিট',
    );
    return '$_temp0';
  }

  @override
  String spanHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ঘণ্টা',
    );
    return '$_temp0';
  }

  @override
  String spanWeeks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString সপ্তাহ',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'ঠিক সময়ে';

  @override
  String get remindOnDay => 'সেই দিন';

  @override
  String get remindAtTimeIn => 'ঠিক সময়ে';

  @override
  String get remindOnDayIn => 'সেই দিন';

  @override
  String remindBefore(String span) {
    return '$span আগে';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন আগে $time-এ',
      one: 'আগের দিন $time-এ',
    );
    return '$_temp0';
  }

  @override
  String remindDayAtIn(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন আগে $time-এ',
      one: 'আগের দিন $time-এ',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when $clock-এ';
  }

  @override
  String get remindTitle => 'কতক্ষণ আগে মনে করাব';

  @override
  String remindNow(String when, String again) {
    return 'এখন: $when, আবার $again।';
  }

  @override
  String remindBoth(String again) {
    return 'দুজনেই নোটিফিকেশন পাবেন, আবার $again।';
  }

  @override
  String get remindCustom => 'নিজে ঠিক করি';

  @override
  String remindWholeDays(String when) {
    return 'সারাদিনের ইভেন্টে রিমাইন্ডার দিন হিসেবে হয়: $when';
  }

  @override
  String get calPickEmoji => 'একটা ইমোজি বাছুন';

  @override
  String get calPickEmojiHint => 'ক্যালেন্ডার আর কাউন্টডাউনে দেখা যাবে';

  @override
  String get calPlanWhat => 'পরিকল্পনা কী?';

  @override
  String get calChangeEmoji => 'ইমোজি বদলান';

  @override
  String get calPlaceOnline => 'কলের লিংক (ঐচ্ছিক)';

  @override
  String get calPlace => 'কোথায় (ঐচ্ছিক)';

  @override
  String get calSetNotes => 'নোট';

  @override
  String get calSetYearly => 'প্রতি বছর';

  @override
  String get calSetCountdown => 'কাউন্টডাউন';

  @override
  String get calMoreDate => 'নোট, প্রতি বছর, কাউন্টডাউন';

  @override
  String get calMoreAll => 'জায়গা, নোট, প্রতি বছর, কাউন্টডাউন';

  @override
  String get calNameFirst => 'আগে একটা নাম দিন';

  @override
  String get calHintDate => 'একসাথে রাতের খাবার';

  @override
  String get calHintTrip => 'প্যারিস ভ্রমণ';

  @override
  String get calHintCall => 'লম্বা কল';

  @override
  String get calHintBirthday => 'মিতুর জন্মদিন';

  @override
  String get calHintOther => 'কী হতে যাচ্ছে?';

  @override
  String get calAddOurs => 'আমাদের ক্যালেন্ডারে রাখুন';

  @override
  String get commonEdit => 'বদলান';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'আড্ডার পরিকল্পনা',
      'other': 'ডেটের পরিকল্পনা',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'ক্যালেন্ডারে রাখুন';

  @override
  String get calPassed => 'এই সময় পেরিয়ে গেছে। বদলাতে ট্যাপ করুন।';

  @override
  String calTheirsNote(String theirs) {
    return 'অর্থাৎ $theirs। রিমাইন্ডার দুজনে একই মুহূর্তে পাবেন।';
  }

  @override
  String get calInPerson => 'সামনাসামনি';

  @override
  String get calOnline => 'অনলাইনে';

  @override
  String get calRemindUs => 'মনে করিয়ে দিন';

  @override
  String get calAlarm => 'অ্যালার্ম বাজুক';

  @override
  String get calAlarmHint => 'না থামানো পর্যন্ত দুজনের ফোনই বাজবে';

  @override
  String calRings(String when) {
    return '$when আপনাদের ফোন বাজবে, ইন্টারনেট না থাকলেও।';
  }

  @override
  String calNotified(String when) {
    return '$when দুজনেই নোটিফিকেশন পাবেন।';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return '$when দুজনেই নোটিফিকেশন পাবেন, আবার $again।';
  }

  @override
  String calOpensDay(String clock) {
    return 'সেই দিন $clock-এ দুজনের পর্দাতেও ভেসে উঠবে, শব্দ ছাড়া।';
  }

  @override
  String get calOpensTime => 'ঠিক সময়ে দুজনের পর্দাতেও ভেসে উঠবে, শব্দ ছাড়া।';

  @override
  String get calMore => 'আরও অপশন';

  @override
  String get calRepeats => 'প্রতি বছর ফিরে আসবে';

  @override
  String get calRepeatsHint => 'জন্মদিন, বার্ষিকী';

  @override
  String get calShowCountdown => 'কাউন্টডাউন হিসেবে দেখান';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ফ্রি প্ল্যানে $countStringটা কাউন্টডাউন আছে',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'হোমে আর কাউন্টডাউন উইজেটে বড় করে দেখা যাবে';

  @override
  String get calNotesHint => 'নোট (ঐচ্ছিক)';

  @override
  String get remindTooClose => 'সময় খুব কাছে: দুজনকে সেই দিনই মনে করানো হবে';

  @override
  String get remindPassed => 'এটা পেরিয়ে গেছে';

  @override
  String get remindHelpOn => 'কোন দিন মনে করাব';

  @override
  String get remindHelpAt => 'কয়টায় মনে করাব';

  @override
  String get remindErrBefore => 'ইভেন্টের আগের কোনো সময় বাছুন';

  @override
  String get remindErrMax => 'সর্বোচ্চ ৬০ দিন আগের সময় বাছুন';

  @override
  String get remindErrPassed => 'ওই সময় পেরিয়ে গেছে';

  @override
  String get remindErrMidnight => 'রাত ১২টার পরের সময় বাছুন';

  @override
  String get remindAskDays => 'কত দিন আগে দুজনকে মনে করাব?';

  @override
  String get remindAskLong => 'কতক্ষণ আগে দুজনকে মনে করাব?';

  @override
  String get remindLongHint => 'কতক্ষণ আগে';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'মিনিট',
      'hours': 'ঘণ্টা',
      'other': 'দিন',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'সর্বোচ্চ ৬০ দিন দিতে পারবেন';

  @override
  String get remindOrDay => 'অথবা দিন আর সময় বাছুন';

  @override
  String get remindOrDate => 'অথবা তারিখ আর সময় বাছুন';

  @override
  String get commonSet => 'ঠিক করুন';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'ডেট',
      'hangout': 'আড্ডা',
      'meetup': 'দেখা করা',
      'trip': 'ভ্রমণ',
      'call': 'কল',
      'birthday': 'জন্মদিন',
      'anniversary': 'বার্ষিকী',
      'other': 'অন্য কিছু',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'কবে?';

  @override
  String get whenTime => 'নির্দিষ্ট সময়ে';

  @override
  String get whenDays => 'কয়েক দিন';

  @override
  String whenFrom(String date) {
    return '$date থেকে';
  }

  @override
  String whenUntil(String date) {
    return '$date পর্যন্ত';
  }

  @override
  String get whenHour => 'ঘণ্টা';

  @override
  String get whenMinute => 'মিনিট';

  @override
  String get opensReady => 'খোলার জন্য তৈরি';

  @override
  String opensWhen(String when) {
    return '$when খুলবে';
  }

  @override
  String opensForWhen(String name, String when) {
    return '$name-এর জন্য $when খুলবে';
  }

  @override
  String opensMin(String minutes) {
    return '$minutes মিনিট পর';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন পর',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'আজ $time-এ';
  }

  @override
  String opensTomorrow(String time) {
    return 'আগামীকাল $time-এ';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day $time-এ';
  }

  @override
  String timeTheirs(String time) {
    return 'ওর ঘড়িতে $time';
  }

  @override
  String get photoAdd => 'একটা ছবি দিন';

  @override
  String get photoChange => 'ছবি বদলান';

  @override
  String get capsuleFailed => 'এটা খোলা যায়নি। পরে আবার চেষ্টা করুন।';

  @override
  String get lettersTitle => 'ভবিষ্যতের চিঠি';

  @override
  String get lettersEmpty => 'ভবিষ্যতের জন্য লিখুন';

  @override
  String lettersEmptyBody(String name) {
    return '$name-এর জন্য একটা চিঠি, ছবি বা প্রতিশ্রুতি খামে ভরে রাখুন। আপনার বাছা দিনে খুলবে: বার্ষিকী, কোনো ভ্রমণ, কিংবা এমনিই এক মঙ্গলবার।';
  }

  @override
  String get lettersWrite => 'একটা চিঠি লিখুন';

  @override
  String lettersForYou(String name) {
    return 'আপনার জন্য, $name-এর লেখা';
  }

  @override
  String letterFrom(String name) {
    return '$name-এর চিঠি';
  }

  @override
  String letterFor(String name) {
    return '$name-এর জন্য চিঠি';
  }

  @override
  String letterOpened(String date) {
    return '$date খোলা হয়েছে';
  }

  @override
  String get lettersByYou => 'আপনার লেখা';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name পড়েছে $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'পৌঁছে গেছে, $name খোলার অপেক্ষায়';
  }

  @override
  String get letterTitleMiss => 'আমাকে মনে পড়লে খুলো';

  @override
  String get letterTitleSad => 'মন খারাপ হলে খুলো';

  @override
  String get letterTitleSleep => 'ঘুম না এলে খুলো';

  @override
  String get letterTitleFriends => 'আমাদের বন্ধুত্বের বার্ষিকীতে খুলো';

  @override
  String get letterTitleCouple => 'আমাদের বার্ষিকীতে খুলো';

  @override
  String get letterTitleLaugh => 'হাসতে ইচ্ছে হলে খুলো';

  @override
  String get letterTitleBirthday => 'তোমার জন্মদিনে খুলো';

  @override
  String get letterTomorrow => 'আগামীকাল';

  @override
  String get letterInWeek => 'এক সপ্তাহ পর';

  @override
  String get letterInMonth => 'এক মাস পর';

  @override
  String get letterInYear => 'এক বছর পর';

  @override
  String get letterOurFriends => 'আমাদের বন্ধুত্বের বার্ষিকী 👯';

  @override
  String get letterOurCouple => 'আমাদের বার্ষিকী 💞';

  @override
  String get letterWhenHelp => 'কবে খুলবে?';

  @override
  String get letterFuture => 'ভবিষ্যতের কোনো সময় বাছুন';

  @override
  String get letterChoose => 'কবে খুলবে তা বেছে নিন';

  @override
  String letterSealed(String emoji, String when) {
    return 'খামে ভরা হয়েছে $emoji $when খুলবে';
  }

  @override
  String get letterEnvelope => 'খামের উপরে';

  @override
  String get letterYours => 'আপনার চিঠি';

  @override
  String letterDear(String name) {
    return 'প্রিয় $name,';
  }

  @override
  String get letterPhoto => 'ভেতরে একটা ছবি দিন';

  @override
  String get letterWhen => 'কবে খুলবে?';

  @override
  String get letterPickDate => 'তারিখ বাছুন';

  @override
  String get letterSeal => 'চিঠিটা খামে ভরুন';

  @override
  String letterSealHint(String name) {
    return 'খোলার আগে $name শুধু খামটা দেখবে, ভেতরে কী আছে তা নয়।';
  }

  @override
  String get letterTitle => 'চিঠি';

  @override
  String get letterGone => 'চিঠিটা আর নেই';

  @override
  String get letterGoneBody =>
      'এটা মুছে ফেলা হয়েছে, তাই এখানে খোলার কিছু নেই।';

  @override
  String get letterMe => 'আমি';

  @override
  String letterYoursFor(String name) {
    return '$name-এর জন্য আপনার চিঠি';
  }

  @override
  String get letterDelete => 'চিঠি মুছুন';

  @override
  String get letterDeleteTitle => 'চিঠিটা মুছে ফেলবেন?';

  @override
  String letterDeleteBody(String name) {
    return '$name এটা পাবে না।';
  }

  @override
  String get letterYou => 'আপনি';

  @override
  String get letterShare => 'চিঠিটা শেয়ার করুন';

  @override
  String get letterNoPeek => 'উঁকি দেওয়া মানা! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n দিন';
  }

  @override
  String letterLeftHours(String n) {
    return '$n ঘণ্টা';
  }

  @override
  String letterLeftMin(String n) {
    return '$n মিনিট';
  }

  @override
  String letterSealedUntil(String date) {
    return '$date পর্যন্ত বন্ধ';
  }

  @override
  String letterToGo(String left) {
    return 'আর $left';
  }

  @override
  String letterWritten(String date) {
    return '$date লেখা';
  }

  @override
  String get letterOpen => 'চিঠিটা খুলুন';

  @override
  String letterShareText(String emoji, String url) {
    return 'একটা চিঠি, যে নিজের দিনের অপেক্ষায় ছিল $emoji\nDuosy জুটি আর প্রিয় বন্ধুদের অ্যাপ: এখন চিঠি লিখুন, আপনার বাছা দিনে খুলবে। প্রিয় মানুষটির সাথে ব্যবহার করে দেখুন: $url';
  }

  @override
  String get letterSharePicture => 'সবাই এই ছবিটাই দেখবে';

  @override
  String get plusBanner =>
      'Duosy Plus নিলে যত খুশি পাঠানো আর আরও অনেক কিছু, দুজনের জন্যই ✨';

  @override
  String get todoNewList => 'নতুন তালিকা';

  @override
  String get todoEditList => 'তালিকা বদলান';

  @override
  String get todoNewListHint =>
      'বাজার, ভ্রমণের প্রস্তুতি, ঘরের কাজ… প্রতিটার জন্য আলাদা তালিকা';

  @override
  String get todoEditListHint => 'নাম বা ইমোজি বদলান';

  @override
  String get todoListExample => 'বাজার, ভ্রমণের প্রস্তুতি…';

  @override
  String get commonEmoji => 'ইমোজি';

  @override
  String get todoSaveList => 'তালিকা সেভ করুন';

  @override
  String get todoDeleteList => 'তালিকা মুছুন';

  @override
  String commonDeleteNamed(String title) {
    return '“$title” মুছবেন?';
  }

  @override
  String get todoDeleteListBody => 'এর কাজগুলোও দুজনের কাছ থেকে মুছে যাবে।';

  @override
  String get todoTitle => 'আমাদের কাজের তালিকা';

  @override
  String get todoNewTask => 'নতুন কাজ';

  @override
  String get todoEditTask => 'কাজ বদলান';

  @override
  String get todoForWho => 'আপনার, ওর, বা দুজনের জন্য';

  @override
  String get todoShowAll => 'সব দেখান';

  @override
  String get todoShowMine => 'শুধু আমারগুলো দেখান';

  @override
  String get commonAll => 'সব';

  @override
  String get todoToDo => 'করতে হবে';

  @override
  String todoForYou(String num) {
    return 'আপনার $numটা';
  }

  @override
  String todoOverdueCount(String num) {
    return '$numটার সময় পেরিয়েছে';
  }

  @override
  String get todoAllDone => 'সব শেষ!';

  @override
  String todoLeft(String num) {
    return '$numটা বাকি';
  }

  @override
  String get todoTeamwork => 'আর কিছু বাকি নেই। দারুণ কাজ করেছেন দুজনে 💜';

  @override
  String get todoJustYours => 'শুধু আপনার কাজ';

  @override
  String get todoTogether => 'একসাথে সেরে ফেলুন';

  @override
  String get todoNoneYou => 'আপনার কোনো কাজ নেই!';

  @override
  String get todoNone => 'কোনো কাজ নেই!';

  @override
  String get todoNoneBody => 'নিজের, ওর বা দুজনের জন্য একটা কাজ যোগ করুন।';

  @override
  String get todoBoth => 'দুজন';

  @override
  String get todoFirst => 'প্রথম কাজ যোগ করুন';

  @override
  String get commonAllDoneHere => 'এখানে সব শেষ';

  @override
  String get todoTicked => 'এই তালিকার সব কাজ শেষ';

  @override
  String todoDoneCount(String num) {
    return 'শেষ ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'সময় পেরিয়েছে · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$name করেছে';
  }

  @override
  String get todoMarkUndone => 'শেষ হয়নি দেখান';

  @override
  String get todoMarkDone => 'শেষ হয়েছে দেখান';

  @override
  String get todoAdd => 'কাজ যোগ করুন';

  @override
  String get todoWeekend => 'এই সপ্তাহান্তে';

  @override
  String get todoWhat => 'কী করতে হবে?';

  @override
  String get todoList => 'তালিকা';

  @override
  String get todoWho => 'কে করবে?';

  @override
  String get commonWhen => 'কবে?';

  @override
  String get todoNoDate => 'তারিখ নেই';

  @override
  String get todoAddTask => 'কাজ যোগ করুন';

  @override
  String get todoDeleteTask => 'কাজ মুছুন';

  @override
  String get wishTitle => 'ইচ্ছের তালিকা';

  @override
  String get wishTogether => 'একসাথে';

  @override
  String get wishGifts => 'উপহার';

  @override
  String get wishIdeas => 'করে দেখার আইডিয়া';

  @override
  String get wishNothing => 'এখনো কিছু নেই';

  @override
  String get wishAddBelow => 'নিচের বোতামে একটা যোগ করুন';

  @override
  String get wishAllDone => 'এই তালিকার সব একসাথে করে ফেলেছেন';

  @override
  String wishTheirs(String name) {
    return '$name যা চায়';
  }

  @override
  String get wishHint => 'এই তালিকার কথা একটু মনে করিয়ে দিন 😉';

  @override
  String get wishYours => 'আপনি যা চান';

  @override
  String get wishAddLove => 'যা পেতে চান তা যোগ করুন';

  @override
  String wishOnlyYou(String name) {
    return 'শুধু আপনিই বদলাতে পারবেন। $name তালিকাটা দেখতে পাবে।';
  }

  @override
  String get wishDreamsDone => 'সব ইচ্ছে পূরণ!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা আইডিয়া বাকি',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'একটা বেছে নিয়ে করে ফেলুন 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'একসাথে $numটা হয়ে গেছে $emoji';
  }

  @override
  String get wishSecretTitle => 'গোপন উপহারের তালিকা 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name চুপিচুপি কোনো উপহারে “আমি দেব” চিহ্ন দিতে পারে। কোনটা, আপনি জানতে পারবেন না।';
  }

  @override
  String get wishDream => 'কী কী করবেন ভাবুন';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'রেস্টুরেন্ট, ঘোরার জায়গা, আড্ডার আইডিয়া, নতুন অভিজ্ঞতা। এখানে লিখে রাখুন, একসাথে করে ফেলুন।',
      'other': 'রেস্টুরেন্ট, ঘোরার জায়গা, ডেটের আইডিয়া, নতুন অভিজ্ঞতা। এখানে লিখে রাখুন, একসাথে করে ফেলুন।',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'একটা ইচ্ছে যোগ করুন';

  @override
  String get wishOrStart => 'অথবা শুরু করুন…';

  @override
  String wishDoneTogether(String num) {
    return 'একসাথে করেছেন ($num)';
  }

  @override
  String get wishClaimed => 'এটা আপনি দিচ্ছেন 🤫';

  @override
  String get wishClaim => 'আমি দেব';

  @override
  String get wishGot => 'পেয়েছি 🎉';

  @override
  String get wishDone => 'হয়েছে ✓';

  @override
  String get wishIGot => 'আমি পেয়েছি';

  @override
  String get wishWeDid => 'আমরা করেছি!';

  @override
  String get commonOpenLink => 'লিংক খুলুন';

  @override
  String get wishAddGift => 'উপহারের ইচ্ছে যোগ করুন';

  @override
  String get wishDeleteTitle => 'ইচ্ছেটা মুছবেন?';

  @override
  String get commonRemovedBoth => 'দুজনের কাছ থেকেই মুছে যাবে।';

  @override
  String get wishNewGift => 'নতুন উপহারের ইচ্ছে';

  @override
  String get wishNew => 'নতুন ইচ্ছে';

  @override
  String get wishGiftIdea => 'উপহারের আইডিয়া';

  @override
  String get wishEdit => 'ইচ্ছে বদলান';

  @override
  String get wishKind => 'কী ধরনের?';

  @override
  String get wishGiftForMe => 'আমার জন্য উপহার';

  @override
  String get wishOnlyYouTitle => 'শুধু আপনিই বদলাতে পারবেন';

  @override
  String wishCanSay(String name) {
    return '$name চুপিচুপি “আমি দেব” বলতে পারে।';
  }

  @override
  String get wishWhatGift => 'কী পেতে চান?';

  @override
  String get wishWhichRestaurant => 'কোন রেস্টুরেন্ট?';

  @override
  String get wishWhereTo => 'কোথায়?';

  @override
  String get wishWhatIsIt => 'এটা কী?';

  @override
  String get wishNotes => 'নোট (মাপ, রং, কেন…)';

  @override
  String get wishLink => 'লিংক (ঐচ্ছিক)';

  @override
  String get wishPrice => 'দাম (ঐচ্ছিক)';

  @override
  String get wishAddTo => 'তালিকায় যোগ করুন';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'কেমন আড্ডা?',
      'other': 'কেমন ডেট?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'একটা আইডিয়া বাছুন, বা নিজের মতো ঠিক করুন';

  @override
  String get dateGoalHangout => 'আড্ডার লক্ষ্য';

  @override
  String get dateGoalDate => 'ডেটের লক্ষ্য';

  @override
  String get dateOftenHangout => 'কত ঘন ঘন আড্ডা দিতে চান?';

  @override
  String get dateOftenDate => 'কত ঘন ঘন একসাথে ডেট চান?';

  @override
  String get datePerWeek => 'সপ্তাহে';

  @override
  String get datePerMonth => 'মাসে';

  @override
  String get dateFewer => 'কম';

  @override
  String get dateMore => 'বেশি';

  @override
  String get dateSaveGoal => 'লক্ষ্য সেভ করুন';

  @override
  String get dateRemoveGoal => 'লক্ষ্য সরান';

  @override
  String get dateHangouts => 'আড্ডা';

  @override
  String get dateNight => 'ডেট';

  @override
  String get dateThisMonth => 'এই মাসে';

  @override
  String get dateHangoutsIn => 'আড্ডা';

  @override
  String get dateDatesIn => 'ডেট';

  @override
  String get dateSoFar => 'এ পর্যন্ত ডেট';

  @override
  String get dateAvg => 'গড় রেটিং';

  @override
  String get dateHow => 'কেমন ছিল?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'আড্ডাকে রেটিং দিন, শুধু আপনাদের জন্য',
      'other': 'ডেটকে রেটিং দিন, শুধু আপনাদের জন্য',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'ক্যালেন্ডার';

  @override
  String get dateOurHangouts => 'আমাদের আড্ডা';

  @override
  String get dateOurDates => 'আমাদের ডেট';

  @override
  String get datePlanHangout => 'আড্ডা ঠিক করুন';

  @override
  String get datePlanDate => 'ডেট ঠিক করুন';

  @override
  String get dateSetHangout => 'আড্ডার লক্ষ্য ঠিক করুন';

  @override
  String get dateSetDate => 'ডেটের লক্ষ্য ঠিক করুন';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'যেমন সপ্তাহে একটা আড্ডা। হিসাব আমরা রাখব।',
      'other': 'যেমন সপ্তাহে একটা ডেট। হিসাব আমরা রাখব।',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'লক্ষ্য ঠিক করুন';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'এই মাসের লক্ষ্য পূরণ! $emoji',
      'other': 'এই সপ্তাহের লক্ষ্য পূরণ! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'এই মাসে আরও $nটা ঠিক করা আছে',
      'other': 'এই সপ্তাহে আরও $nটা ঠিক করা আছে',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'এই মাসে আরও $nটা বাকি',
      'other': 'এই সপ্তাহে আরও $nটা বাকি',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 টানা $n মাস',
      'other': '🔥 টানা $n সপ্তাহ',
    });
    return '$_temp0';
  }

  @override
  String dateGoalLabel(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'মাসে $countStringটা আড্ডা',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সপ্তাহে $countStringটা আড্ডা',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'মাসে $countStringটা ডেট',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সপ্তাহে $countStringটা ডেট',
    );
    String _temp4 = intl.Intl.selectLogic(kind, {
      'hangoutMonth': '$_temp0',
      'hangoutWeek': '$_temp1',
      'dateMonth': '$_temp2',
      'other': '$_temp3',
    });
    return '$_temp4';
  }

  @override
  String dateHearts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা হার্ট',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'দারুণ কেটেছে মনে হচ্ছে $emoji';
  }

  @override
  String get dateNoted => 'ধন্যবাদ! পরের বারের জন্য মনে রাখলাম';

  @override
  String get dateNoneHangout => 'এখনো কোনো আড্ডা ঠিক হয়নি';

  @override
  String get dateNoneDate => 'এখনো কোনো ডেট ঠিক হয়নি';

  @override
  String get datePutIn => 'একটা আইডিয়া বেছে ক্যালেন্ডারে রাখুন 💫';

  @override
  String get dateFromWish => 'আপনাদের ইচ্ছের তালিকা থেকে';

  @override
  String get dateIdeas => 'আইডিয়া';

  @override
  String get dateOwn => 'আমার নিজের আইডিয়া';

  @override
  String get surTitle => 'সারপ্রাইজ';

  @override
  String surFor(String name) {
    return '$name-কে চমকে দিন';
  }

  @override
  String get surForYou => 'আপনার জন্য';

  @override
  String get surUnwrapped => 'খোলা হয়েছে';

  @override
  String get surSent => 'আপনার পাঠানো';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name খুলেছে $emoji';
  }

  @override
  String surDelivered(String date) {
    return '$date পৌঁছেছে';
  }

  @override
  String surArrives(String when) {
    return '$when চমক হয়ে পৌঁছাবে';
  }

  @override
  String get surCallOffTitle => 'সারপ্রাইজটা বাতিল করবেন?';

  @override
  String surCallOffBody(String name) {
    return 'এটা আর পৌঁছাবে না। $name জানতই না যে আসছিল।';
  }

  @override
  String get surCallOff => 'বাতিল করুন';

  @override
  String get surCalledOff => 'বাতিল হয়েছে';

  @override
  String surSentYou(String name) {
    return '$name একটা সারপ্রাইজ পাঠিয়েছে!';
  }

  @override
  String get surTap => 'খুলতে ট্যাপ করুন';

  @override
  String surFrom(String name, String emoji) {
    return '$name-এর কাছ থেকে $emoji';
  }

  @override
  String get surHeartBack => 'ফিরতি হার্ট পাঠান';

  @override
  String get surScheduled => 'ঠিক করা হলো 🤫 ও টেরই পাবে না';

  @override
  String get surSentToast => 'সারপ্রাইজ পাঠানো হয়েছে 🎁';

  @override
  String surNoteFor(String name) {
    return '$name-এর জন্য গোপন নোট…';
  }

  @override
  String get surPickPhoto => 'একটা ছবি বাছুন';

  @override
  String get surMessage => 'কিছু লিখুন (ঐচ্ছিক)';

  @override
  String get surCompliment => 'একটা প্রশংসা লিখুন';

  @override
  String get surOrPick => 'অথবা একটা বাছুন';

  @override
  String get surNow => 'এখনই';

  @override
  String get surThem => 'হঠাৎ করে';

  @override
  String surRandom(String name) {
    return 'আগামী ২৪ ঘণ্টার যেকোনো সময় পৌঁছাবে। কখন, $name জানবে না।';
  }

  @override
  String surStraight(String name) {
    return '$name সাথে সাথে পাবে।';
  }

  @override
  String get surSchedule => 'সারপ্রাইজ ঠিক করে রাখুন';

  @override
  String get surSend => 'সারপ্রাইজ পাঠান';

  @override
  String get timeFriends => 'আমাদের বন্ধুত্বের গল্প';

  @override
  String get timeLove => 'আমাদের ভালোবাসার গল্প';

  @override
  String get timeFriendsHint =>
      'যে মুহূর্তগুলো আপন, সেগুলো রাখুন: যেদিন দেখা হলো, প্রথম ভ্রমণ, যে রাতের কথা মনে করে এখনো হাসেন। দুজনেই যোগ করতে ও বদলাতে পারবেন।';

  @override
  String get timeLoveHint =>
      'যে মুহূর্তগুলো আপন, সেগুলো রাখুন: প্রথম কথা, প্রথম ডেট, ভ্রমণ, যেদিন সব বদলে গেল। দুজনেই যোগ করতে ও বদলাতে পারবেন।';

  @override
  String get timeAdd => 'একটা মুহূর্ত রাখুন';

  @override
  String get timeDelete => 'মুহূর্তটা মুছবেন?';

  @override
  String get commonGoneBoth => 'দুজনের কাছ থেকেই মুছে যাবে।';

  @override
  String get timeEdit => 'মুহূর্ত বদলান';

  @override
  String get timeNew => 'নতুন মুহূর্ত';

  @override
  String get timeWhat => 'কী হয়েছিল?';

  @override
  String get timeStory => 'গল্পটা (ঐচ্ছিক)';

  @override
  String get timeAddOurs => 'আমাদের গল্পে রাখুন';

  @override
  String get timeTapDate => 'তারিখ বদলাতে ট্যাপ করুন';

  @override
  String get togTitle => 'একসাথে';

  @override
  String get togQuestion => 'আজকের প্রশ্ন';

  @override
  String get togNewEvery => 'প্রতি সকালে নতুন প্রশ্ন';

  @override
  String get togRevealedAnswers => 'খোলা হয়েছে, দুজনের উত্তর দেখুন';

  @override
  String commonWaitingFor(String name) {
    return '$name-এর অপেক্ষায়';
  }

  @override
  String get togKnowMe => 'আমাকে কতটা চেনো?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা খেলা আপনার অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'নিজের সম্পর্কে উত্তর দিন, $name আন্দাজ করবে';
  }

  @override
  String get togAdmirer => 'গোপন ভক্ত';

  @override
  String togAdmirerBody(String name) {
    return 'নাম লুকিয়ে $name-কে নোট বা ছবি পাঠান, পরে নিজেকে চেনান';
  }

  @override
  String get togPast => 'আগের প্রশ্ন';

  @override
  String get commonSeeAll => 'সব দেখুন';

  @override
  String get togChat => 'চ্যাট';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name-এর $countStringটা নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'মেসেজ, ছবি আর ভয়েস নোট, শুধু আপনাদের দুজনের';

  @override
  String get togNightRitual => 'শুভ রাত্রির রীতি';

  @override
  String get togBothSaid => 'দুজনেই শুভ রাত্রি বলেছেন 💫';

  @override
  String togSaidTurn(String name) {
    return '$name শুভ রাত্রি বলেছে। এবার আপনি!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'শুভ রাত্রির কথা, সেরা মুহূর্ত আর একটা আলিঙ্গন',
      'other': 'শুভ রাত্রির কথা, সেরা মুহূর্ত আর একটা চুমু',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => 'তোমাকে ভালোবাসার ১০০ কারণ';

  @override
  String get reasonsSpecial => 'তুমি বিশেষ, তার ১০০ কারণ';

  @override
  String togNewReason(String name) {
    return '$name-এর নতুন একটা কারণ অপেক্ষা করছে!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$name-এর ১০০টার $numটা · প্রতিদিন একটা খোলে';
  }

  @override
  String get togLetters => 'ভবিষ্যতের চিঠি';

  @override
  String get togLetterOpened => 'আপনার জন্য একটা চিঠি খুলেছে!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা বন্ধ চিঠি আপনার অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'এমন কিছু লিখুন যা $name পরে খুলবে';
  }

  @override
  String get togToUnwrap => 'খোলার মতো একটা সারপ্রাইজ আছে!';

  @override
  String get togSurBody => 'গোপন নোট, ছবি, প্রশংসা আর উপহার';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'প্রথম কথা, প্রথম ভ্রমণ, বড় সব মুহূর্ত',
      'other': 'প্রথম কথা, প্রথম ডেট, বড় সব মুহূর্ত',
    });
    return '$_temp0';
  }

  @override
  String togMoments(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'এ পর্যন্ত $countStringটা মুহূর্ত',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'বন্ধুত্বের আঙিনা';

  @override
  String get shrineLove => 'ভালোবাসার আঙিনা';

  @override
  String togShrineBuilt(String name) {
    return '$name আপনার জন্য একটা আঙিনা সাজিয়েছে ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'শুধু $name-এর জন্য ছোট্ট একটা জায়গা';
  }

  @override
  String get alwaysTitle => 'সবসময় আমার সাথে';

  @override
  String get togCalendar => 'আমাদের ক্যালেন্ডার';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'আড্ডা, ভ্রমণ, জন্মদিন আর দিন গোনা',
      'other': 'ডেট, ভ্রমণ, জন্মদিন আর দিন গোনা',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'আজ';

  @override
  String get lowTomorrow => 'আগামীকাল';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন পরে',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · এই মাসে $nটা হয়েছে',
      'other': '$goal · এই সপ্তাহে $nটা হয়েছে',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'সামনে: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '$name-এর সাথে আড্ডা ঠিক করুন, সামনাসামনি বা অনলাইনে',
      'other': '$name-এর সাথে ডেট ঠিক করুন, সামনাসামনি বা অনলাইনে',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'ঘরের কাজ, ভ্রমণ আর পরিকল্পনার যৌথ তালিকা';

  @override
  String togOpen(String num) {
    return '$numটা বাকি';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$numটা বাকি · $num2টা আপনার';
  }

  @override
  String get insightsTitle => 'আমাদের হিসাব';

  @override
  String get togInsightsBody => 'মাইলফলক, মন আর কে কী করে';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'উপহার, রেস্টুরেন্ট, ভ্রমণ আর আড্ডার আইডিয়া',
      'other': 'উপহার, রেস্টুরেন্ট, ভ্রমণ আর ডেটের আইডিয়া',
    });
    return '$_temp0';
  }

  @override
  String togWishes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা ইচ্ছে পূরণের অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'আপনাদের গাছ';

  @override
  String togStreak(String num, String num2) {
    return '🔥 টানা $num দিন · সেরা $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return '$name-এর কাছ থেকে';
  }

  @override
  String get togReadLetter => 'চিঠিটা পড়ুন';

  @override
  String togLetterFrom(String name) {
    return '$name-এর একটা চিঠি খুলেছে';
  }

  @override
  String get togUnwrap => 'সারপ্রাইজটা খুলুন';

  @override
  String get togIsToday => 'আজই';

  @override
  String get togYourTurn => 'আপনার খেলার পালা';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name-এর সাথে $countStringটা খেলা অপেক্ষায়',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'আজকের প্রশ্নের উত্তর দিন';

  @override
  String get togNightBack => 'ফিরতি শুভ রাত্রি বলুন';

  @override
  String togAlready(String name) {
    return '$name বলে ফেলেছে';
  }

  @override
  String get togOpenReason => 'আজকের কারণটা খুলুন';

  @override
  String togNewOne(String name) {
    return '$name-এর নতুন একটা';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আপনার $countStringটা কাজ',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'আপনাদের যৌথ তালিকায়';

  @override
  String togSayMiss(String name) {
    return '$name-কে কতটা মনে পড়ছে জানান';
  }

  @override
  String get togSecond => 'এক মুহূর্তের ব্যাপার';

  @override
  String get togForToday => 'আজকের জন্য';

  @override
  String get togPlay => 'খেলা';

  @override
  String get togLove => 'ভালোবাসা';

  @override
  String get togPlan => 'পরিকল্পনা';

  @override
  String get togBothPick => 'দুজনেই বাছুন, তারপর একসাথে দেখুন';

  @override
  String get togWhoMore => 'খোলা হয়েছে, কে বেশি মনে করে দেখুন';

  @override
  String togWaitDots(String name) {
    return '$name-এর অপেক্ষায়…';
  }

  @override
  String togAnswered(String name) {
    return '$name উত্তর দিয়েছে। এবার আপনি!';
  }

  @override
  String get togHowMiss => 'আমাকে কতটা মনে পড়ে?';

  @override
  String get togCollect => 'উত্তর দেওয়া প্রশ্ন এখানে জমা হবে।';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $countString দিন',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'টানা দিন শুরু করুন';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'সেরা $best · $countStringটা ফ্রিজ বাকি',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'শুরু করতে আজ দুজনেই কিছু পাঠান';

  @override
  String togFreezeCovered(String days) {
    return '❄️ $days ফ্রিজে বেঁচে গেছে';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a ও $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, ফ্রিজে বেঁচেছে';
  }

  @override
  String plantStreak(String num) {
    return '🔥 টানা $num দিন';
  }

  @override
  String get plantBest => 'সেরা টানা';

  @override
  String get plantStage => 'ধাপ';

  @override
  String get plantFreezes => 'ফ্রিজ বাকি';

  @override
  String get plantToday => 'আজ';

  @override
  String get plantYou => 'আপনি এসেছেন';

  @override
  String plantThem(String name) {
    return '$name এসেছে';
  }

  @override
  String get plantCounts =>
      'কিছু পাঠানো, হার্ট ট্যাপ, বা আজকের প্রশ্নের উত্তর, সবই গোনা হয়। মাঝরাতের আগে দুজনেই এলে দিনটা গোনা হয়।';

  @override
  String get plantFreezesTitle => 'ফ্রিজ';

  @override
  String plantRefills(String date) {
    return '$date আবার ভরবে';
  }

  @override
  String plantFreezeBody(int count, String extra) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'মাসে $countStringটা ফ্রিজ পান$extra। কোনো দিন বাদ গেলে নিজেই একটা খরচ হয়, টানা দিন থেকে যায়। বেঁচে যাওয়া ফ্রিজ পরের মাসে যায় না।',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (Plus-এ ৩টা)';

  @override
  String get plantGetMore => 'Plus-এ আরও ফ্রিজ নিন';

  @override
  String get plantMilestones => 'মাইলফলক';

  @override
  String get commonYear1 => '১ বছর';

  @override
  String plantYears(String num) {
    return '🌸 $num বছর';
  }

  @override
  String get plantHow => 'গাছটা কীভাবে বাড়ে?';

  @override
  String get plantThirsty => 'গাছটা তৃষ্ণার্ত। আজ দুজনেই এসে বাঁচিয়ে তুলুন 💧';

  @override
  String get plantBloomKeep => 'ফুলে ভরা 🌸 একসাথে টানা দিন ধরে রাখুন';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ফুলের বছর $year: আর $countString দিন 🌸',
    );
    return '$_temp0';
  }

  @override
  String plantUntil(int count, String stage) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $countString দিনে হবে $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'গতকাল';

  @override
  String plantEnded(String num, String day) {
    return 'আপনাদের টানা $num দিন $day শেষ হয়েছে';
  }

  @override
  String get plantEndedBody =>
      'ফ্রিজ বাকি ছিল না। গাছ আগের মতোই বড় আছে, সেরা টানা দিনও সেভ আছে। আজ দুজনেই এসে বাঁচিয়ে তুলুন।';

  @override
  String plantCovered(String day) {
    return '$day ফ্রিজে বেঁচে গেছে';
  }

  @override
  String plantCoveredBody(String num) {
    return 'কিছুই হারায়নি: আপনাদের টানা $num দিন ঠিক আছে।';
  }

  @override
  String get plantTodayCounts => 'আজকের দিন গোনা হলো!';

  @override
  String plantComeBack(String num) {
    return 'কাল আবার আসুন, $num দিন হবে।';
  }

  @override
  String get plantBothNeed => 'দুজনেরই এখনো আসা বাকি।';

  @override
  String plantTheyIn(String name) {
    return '$name এসে গেছে। এবার আপনি!';
  }

  @override
  String plantYouIn(String name) {
    return 'আপনি এসেছেন। $name-এর অপেক্ষায়।';
  }

  @override
  String get plantRevive => 'আজ গাছটাকে বাঁচিয়ে তুলুন';

  @override
  String get plantStart => 'আজ টানা দিন শুরু করুন';

  @override
  String plantTimeLeft(String time) {
    return 'আজ আর $time বাকি';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num ঘণ্টা $num2 মিনিট';
  }

  @override
  String plantM(String num) {
    return '$num মিনিট';
  }

  @override
  String plantRisky(String who) {
    return '$who ফ্রিজ নেই: আজ বাদ গেলে টানা দিন শেষ।';
  }

  @override
  String plantSafe(String who) {
    return '$who আজ বাদ গেলে নিজেই একটা ফ্রিজ খরচ হবে।';
  }

  @override
  String get plantG1 => 'দুজনেই প্রতিদিন আসুন';

  @override
  String plantG1b(String name) {
    return 'ছবি, নোট বা ভয়েস পাঠান, হার্ট ট্যাপ করুন, বা আজকের প্রশ্নের উত্তর দিন। মাঝরাতের আগে আপনি আর $name দুজনেই এর একটা করলে দিনটা গোনা হয়।';
  }

  @override
  String get plantG2 => 'প্রতিদিন টানা দিন এক করে বাড়ে';

  @override
  String get plantG2b =>
      'একই দিনে বেশি করলে বেশি যোগ হয় না। একসাথে এক দিন = +১।';

  @override
  String get plantG3 => 'মাইলফলকে গাছ বড় হয়';

  @override
  String get plantG3b =>
      '১, ৩, ৭, ১৪, ৩০, ৬০ ও ১০০ দিনে, তারপর ১ বছরে (৩৬৫ দিন) ফুলে ভরে যায়। কখনো ছোট হয় না।';

  @override
  String get plantG4 => 'রাত ৮টায় মনে করিয়ে দেওয়া';

  @override
  String get plantG4b =>
      'টানা দিন চলছে আর কেউ এখনো আসেনি, তাকে আলতো করে মনে করানো হয়।';

  @override
  String get plantG5 => 'এক দিন বাদ গেছে? ফ্রিজ বাঁচাবে';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'নিজেই একটা ফ্রিজ খরচ হয়, টানা দিন থেকে যায় (শুধু সেদিন বাড়ে না)। মাসে ৩টা ফ্রিজ পান। ১ তারিখে আবার ভরে, জমা থাকে না।',
      'other': 'নিজেই একটা ফ্রিজ খরচ হয়, টানা দিন থেকে যায় (শুধু সেদিন বাড়ে না)। মাসে ১টা ফ্রিজ পান (Plus-এ ৩টা)। ১ তারিখে আবার ভরে, জমা থাকে না।',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'ফ্রিজ নেই? গাছ তৃষ্ণার্ত হয়';

  @override
  String get plantG6b =>
      'টানা দিন ০ হয়ে যায় আর গাছ নেতিয়ে পড়ে। গাছ মরে না, ছোটও হয় না, সেরা টানা দিনও সেভ থাকে। পরদিন দুজনে এসে বাঁচিয়ে তুলুন। নতুন টানা দিন পরের মাইলফলকে পৌঁছালে আবার বাড়বে।';

  @override
  String get plantG7 => 'এক বছর পরে: ফুলের বছর';

  @override
  String get plantG7b =>
      '৩৬৫ দিনে গাছ ফুলে ভরে যায়। চালিয়ে গেলে একসাথে প্রতি বছরে একটা ফুলের বছর: ৭৩০ দিনে ২ বছর, ১,০৯৫ দিনে ৩ বছর, এভাবে। প্রতিবার দুজনেই নোটিফিকেশন পাবেন।';

  @override
  String get plantHowTitle => 'গাছটা যেভাবে বাড়ে';

  @override
  String get plantHowBody => 'দুজনে মিলে বড় করেন, এক দিন এক দিন করে।';

  @override
  String get commonGotIt => 'বুঝেছি';

  @override
  String plantThirstyStage(String stage) {
    return '💧 তৃষ্ণার্ত $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 ফুলে ভরা · বছর $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'ধাপ $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'আন্দাজ: $guess';
  }

  @override
  String get gameAnswer5 => 'নিজের সম্পর্কে ৫টা প্রশ্নের উত্তর দিন';

  @override
  String gameSwap(String name) {
    return '$name আপনার উত্তর আন্দাজ করবে। তারপর পালা বদল!';
  }

  @override
  String get gameStart => 'নতুন খেলা শুরু করুন';

  @override
  String get gameMine => 'আমার প্রশ্ন';

  @override
  String get gameWriteOwn => 'নিজের প্রশ্ন লিখুন';

  @override
  String gameWritten(String num) {
    return '$numটা লেখা হয়েছে';
  }

  @override
  String get gameSchedule => 'সময়সূচি';

  @override
  String get gameNone => 'এখনো কোনো খেলা হয়নি।';

  @override
  String get gameAboutYou => 'আপনাকে নিয়ে';

  @override
  String gameAbout(String name) {
    return '$name-কে নিয়ে';
  }

  @override
  String get gameYourTurn => 'আপনার পালা';

  @override
  String get gameScores => 'আপনাদের স্কোর';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা খেলা',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$numটা নিখুঁত';
  }

  @override
  String gameYouKnow(String name) {
    return '$name-কে চেনেন';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name আপনাকে চেনে';
  }

  @override
  String get gameSAnswer => 'নিজের সম্পর্কে উত্তর দিন';

  @override
  String gameSWaitAnswer(String name) {
    return '$name-এর উত্তরের অপেক্ষায়';
  }

  @override
  String gameSGuess(String name) {
    return '$name-এর উত্তর আন্দাজ করুন';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$name-এর আন্দাজের অপেক্ষায়';
  }

  @override
  String gameSScore(String num, String total) {
    return 'স্কোর $num/$total';
  }

  @override
  String get gameSExpired => 'সময় শেষ · ২ দিন কেউ খেলেনি';

  @override
  String get gameSYou => 'আপনি বাতিল করেছেন';

  @override
  String gameSThey(String name) {
    return '$name বাতিল করেছে';
  }

  @override
  String get commonOff => 'বন্ধ';

  @override
  String get commonSoon => 'শীঘ্রই';

  @override
  String get commonTomorrow => 'আগামীকাল';

  @override
  String gameNext(String when) {
    return 'এরপর: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'এরপর: $when · আপনাকে নিয়ে';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'এরপর: $when · $name-কে নিয়ে';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 আমাকে কতটা চেনো? $name-কে নিয়ে আমি পেলাম $num/$total। $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 আমাকে কতটা চেনো? আমাকে নিয়ে $name পেল $num/$total। $verdict';
  }

  @override
  String get gameSent => 'চ্যাটে পাঠানো হয়েছে';

  @override
  String get gameCancelTitle => 'খেলাটা বাতিল করবেন?';

  @override
  String get gameCancelBody =>
      'কেউ স্কোর পাবে না। যেকোনো সময় নতুন করে শুরু করতে পারবেন।';

  @override
  String get gameCancel => 'খেলা বাতিল';

  @override
  String get gameKeep => 'খেলতে থাকুন';

  @override
  String get gameNotFound => 'খেলাটা পাওয়া যায়নি';

  @override
  String get gameNotFoundBody => 'হয়তো আগের কোনো জোড়ার খেলা ছিল।';

  @override
  String get gameExpired => 'খেলার সময় শেষ';

  @override
  String get gameCancelled => 'খেলা বাতিল হয়েছে';

  @override
  String get commonSending => 'পাঠানো হচ্ছে…';

  @override
  String get gameGuessesSent => 'আন্দাজ পাঠানো হয়েছে';

  @override
  String get gameGetting => 'স্কোর আনা হচ্ছে…';

  @override
  String get gameAllAnswered => 'সব উত্তর দেওয়া হয়েছে';

  @override
  String get gameSendThem => 'পাঠিয়ে দিন, বা ফিরে গিয়ে শেষেরটা বদলান।';

  @override
  String get gameSendMine => 'আমার উত্তর পাঠান';

  @override
  String get gameChangeLast => 'শেষ উত্তর বদলান';

  @override
  String gameAsked(String name) {
    return '$name আপনাকে জিজ্ঞেস করেছে ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$name কী বলবে?';
  }

  @override
  String get gamePrev => 'আগের প্রশ্ন';

  @override
  String gameLeaveGuess(String name) {
    return 'চলে যেতে পারেন, খেলা খোলা থাকবে। $name আন্দাজ করলে জানাব।';
  }

  @override
  String get gameLeaveTurn =>
      'চলে যেতে পারেন, খেলা খোলা থাকবে। আপনার আন্দাজের পালা এলে জানাব।';

  @override
  String get gameLeave => 'আপাতত যাই';

  @override
  String gameV1(String emoji) {
    return 'এক আত্মা! $emoji';
  }

  @override
  String get gameV2 => 'প্রায় নিখুঁত ✨';

  @override
  String get gameV3 => 'বেশ কাছাকাছি 😊';

  @override
  String get gameV4 => 'আরও চেনার আছে 😅';

  @override
  String get gameV5 => 'মন খুলে কথা বলার সময় 🙈';

  @override
  String get gameYouScored => 'আপনার স্কোর';

  @override
  String gameTheyScored(String name) {
    return '$name-এর স্কোর';
  }

  @override
  String get gameAnswers => 'উত্তরগুলো';

  @override
  String get gameShare => 'ফল শেয়ার করুন';

  @override
  String gameShareText(String link) {
    return 'আমরা একে অপরকে কতটা চিনি? জুটি আর প্রিয় বন্ধুদের অ্যাপ Duosy-তে খেললাম। আপনার মানুষটার সাথে খেলে দেখুন: $link';
  }

  @override
  String get gameToChat => 'চ্যাটে পাঠান';

  @override
  String get gameAgain => 'আবার খেলুন, এবার আপনি উত্তর দেবেন';

  @override
  String get gsWhich => 'কোন প্রশ্ন?';

  @override
  String get gsGuesses => 'আপনার সঙ্গী আপনার উত্তর আন্দাজ করবে।';

  @override
  String get gs5of100 => 'আমাদের ১০০ প্রশ্নের ৫টা, প্রতিবার নতুন';

  @override
  String get gsWriteFirst => 'আগে নিজের প্রশ্ন লিখুন';

  @override
  String get gsUpTo5 => 'আপনার ৫টা পর্যন্ত বাছুন। বাকিটা আমাদের';

  @override
  String get gs2plus3 => 'আপনার ২টা + আমাদের ৩টা';

  @override
  String get gsWriteOne => 'আগে নিজের একটা প্রশ্ন লিখুন';

  @override
  String gsPickUpTo(String num) {
    return '$numটা পর্যন্ত বাছুন';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$numটা বাছা · আমাদের $num2টা মিলে ৫টা';
  }

  @override
  String get gsPicked5 => '৫টা বাছা · সব আপনার';

  @override
  String get gsPickOne => 'অন্তত একটা বাছুন';

  @override
  String get gsStart => 'খেলা শুরু';

  @override
  String get gsNew => 'নতুন প্রশ্ন';

  @override
  String get gsAskSelf => 'নিজের সম্পর্কে জিজ্ঞেস করুন';

  @override
  String gsAskSelfBody(String name) {
    return 'এমন প্রশ্ন লিখুন যার উত্তর শুধু আপনি জানেন। খেলায় $name আন্দাজ করবে।';
  }

  @override
  String gsOnlyYou(String name) {
    return 'এগুলো শুধু আপনি দেখতে পান। $name খেলার সময় দেখবে।';
  }

  @override
  String get gsTapTrue => 'এবার আপনার জন্য যেটা সত্যি সেটায় ট্যাপ করুন';

  @override
  String get gsWriteQ => 'প্রশ্নটা লিখুন';

  @override
  String get gsFillAll => 'সব উত্তর পূরণ করুন';

  @override
  String get gsTapAnswer => 'আপনার জন্য যেটা সত্যি সেটায় ট্যাপ করুন';

  @override
  String get gsDelete => 'প্রশ্নটা মুছবেন?';

  @override
  String get gsDeleteBody => 'এটা আর খেলায় আসবে না।';

  @override
  String get gsEdit => 'প্রশ্ন বদলান';

  @override
  String get gsIdea => 'আইডিয়া চাই? একটায় ট্যাপ করুন';

  @override
  String get gsQuestion => 'প্রশ্ন';

  @override
  String get gsOptions => 'উত্তর · যেটা সত্যি সেটায় ট্যাপ করুন';

  @override
  String gsHasToGuess(String name) {
    return '$name-কে এটা আন্দাজ করতে হবে।';
  }

  @override
  String get gsAddOption => 'উত্তর যোগ করুন';

  @override
  String get gsAdd => 'প্রশ্ন যোগ করুন';

  @override
  String get gsPickDay => 'অন্তত একটা দিন বাছুন';

  @override
  String gsWillArrive(String days, String time) {
    return '$days $time-এ খেলা আসবে';
  }

  @override
  String get gsOff => 'সময়সূচি বন্ধ';

  @override
  String get gsTitle => 'খেলার সময়সূচি';

  @override
  String get gsAuto => 'খেলা নিজে থেকেই আসুক';

  @override
  String gsTurns(String name) {
    return 'পালা করে: আপনাকে নিয়ে, তারপর $name-কে নিয়ে।';
  }

  @override
  String get gsDays => 'দিন';

  @override
  String get gsEveryDay => 'প্রতিদিন';

  @override
  String get gsTime => 'সময়';

  @override
  String get commonChange => 'বদলান';

  @override
  String get gsQuestions => 'প্রশ্ন';

  @override
  String get gs5short => 'আমাদের ১০০ প্রশ্নের ৫টা';

  @override
  String get gsEach => 'যার যার নিজের প্রশ্ন (না থাকলে আমাদের)';

  @override
  String get gs2their => 'নিজের ২টা + আমাদের ৩টা';

  @override
  String get gsWaits => 'আগের খেলা শেষ না হলে নতুনটা আসে না।';

  @override
  String get gsMyAnswer => 'এটাই আমার উত্তর';

  @override
  String gsOption(String num) {
    return 'উত্তর $num';
  }

  @override
  String get gsRemoveOption => 'উত্তর সরান';

  @override
  String get missTitle => 'মনে পড়ার মিটার';

  @override
  String get missPast => 'আগের দিনগুলো';

  @override
  String missHow(String name) {
    return 'আজ $name-কে কতটা মনে পড়ছে?';
  }

  @override
  String missAlready(String name) {
    return '$name উত্তর দিয়ে দিয়েছে 👀 এবার আপনি!';
  }

  @override
  String missSecret(String name) {
    return '$name উত্তর না দেওয়া পর্যন্ত আপনার উত্তর গোপন থাকবে';
  }

  @override
  String get missLock => 'আমার উত্তর পাকা করুন';

  @override
  String missLocked(String num, String emoji) {
    return 'পাকা: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return '$name-এর উত্তরের অপেক্ষায়। দুজনে একসাথে ফল দেখবেন।';
  }

  @override
  String missSync(String emoji) {
    return 'একদম সমান $emoji দুজনকে দুজনের সমান মনে পড়ছে।';
  }

  @override
  String missWin(String name) {
    return 'এবার আপনি জিতলেন, $name-কে আপনার বেশি মনে পড়ে 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'আজ $name-এর আপনাকে বেশি মনে পড়ছে 🥺';
  }

  @override
  String get missIn => 'ফল এসে গেছে!';

  @override
  String get missTomorrow => 'নতুন করে খেলতে কাল আবার আসুন';

  @override
  String missPillYou(String num, String emoji) {
    return 'আপনি $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'বছর $num';
  }

  @override
  String qDay(String num) {
    return 'দিন $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'দিন $num/$total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'বছর $num · দিন $num2/$total';
  }

  @override
  String qCount(String num) {
    return '$numটা প্রশ্ন';
  }

  @override
  String get qUpdated => 'উত্তর বদলানো হয়েছে';

  @override
  String qShare(String emoji, String link) {
    return 'Duosy-তে আমাদের আজকের প্রশ্ন $emoji\nজুটি আর প্রিয় বন্ধুদের অ্যাপ: প্রতিদিন নতুন প্রশ্ন, দুজনেই উত্তর দিলে একে অপরের উত্তর দেখা যায়। আপনার মানুষটার সাথে দেখুন: $link';
  }

  @override
  String get qChangePack => 'প্রশ্নের ধরন বদলান';

  @override
  String get qStillOpen => 'গতকাল থেকে বাকি';

  @override
  String get qOfDay => 'আজকের প্রশ্ন';

  @override
  String qEarlier(String name) {
    return '$name আগেই উত্তর দিয়েছে, দেখতে উত্তর দিন';
  }

  @override
  String qAnswered(String name) {
    return '$name উত্তর দিয়েছে, দেখতে উত্তর দিন';
  }

  @override
  String get qHint => 'আপনার উত্তর… দুজনেই দিলে তবেই দেখা যাবে';

  @override
  String get qUpdate => 'উত্তর বদলান';

  @override
  String get qEditMine => 'উত্তর সম্পাদনা';

  @override
  String qNudge(String name) {
    return '$name-কে মনে করান';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$name-কে মনে করানো হলো $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'রিঅ্যাকশন দিলেন $emoji';
  }

  @override
  String get qShareCard => 'কার্ডটা শেয়ার করুন';

  @override
  String get qStayOpen => 'উত্তর না দেওয়া প্রশ্ন কয়েক দিন খোলা থাকে।';

  @override
  String get qArrives => 'প্রতি সকালে নতুন প্রশ্ন আসে।';

  @override
  String qReact(String emoji) {
    return 'রিঅ্যাকশন $emoji';
  }

  @override
  String get qNoPast => 'আগের কোনো প্রশ্ন নেই';

  @override
  String get qNoPastBody => 'প্রতিদিন একসাথে উত্তর দিয়ে সংগ্রহ বানান।';

  @override
  String get q18 => 'আপনার বয়স কি ১৮ বা তার বেশি?';

  @override
  String get q18Body => 'এই প্যাকে প্রাপ্তবয়স্কদের প্রশ্ন আছে।';

  @override
  String get q18Ok => 'আমি ১৮+';

  @override
  String qConfirmToo(String name) {
    return '$name-কেও নিশ্চিত করতে হবে';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack প্রাপ্তবয়স্কদের জন্য, তাই দুজনকেই ১৮+ নিশ্চিত করতে হয়। $name-কেও বাছতে বলব।';
  }

  @override
  String qAsk(String name) {
    return '$name-কে বলুন';
  }

  @override
  String qAskedNow(String name) {
    return '$name-কে বলা হলো 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name নিশ্চিত করেছে। আবার $pack বাছুন।';
  }

  @override
  String qNight(String name) {
    return '$name-এর ওখানে এখন রাত। ওর সকালে আবার চেষ্টা করুন।';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'আজ আগেই $name-কে বলেছেন।';
  }

  @override
  String qPackNext(String pack) {
    return 'পরের প্রশ্ন থেকে $pack শুরু হবে';
  }

  @override
  String qPackOn(String pack) {
    return '$pack প্যাক বাছা হয়েছে';
  }

  @override
  String get qPacks => 'প্রশ্নের প্যাক';

  @override
  String get qPacksBody => 'আপনারা কেমন প্রশ্ন পাবেন';

  @override
  String get gnTitle => 'শুভ রাত্রি';

  @override
  String get gnSweet => 'দুজনকেই মিষ্টি স্বপ্নের শুভেচ্ছা 💫';

  @override
  String get gnTime => 'শুভ রাত্রি বলার সময়';

  @override
  String get gnBoth => 'আজ রাতে দুজনেই শুভ রাত্রি বলেছেন।';

  @override
  String gnShare(String name) {
    return 'দিনের সেরা সময়টা $name-কে বলুন।';
  }

  @override
  String get gnEarly => 'রীতিটা সন্ধ্যার জন্য, তবে আগেও শুভ রাত্রি বলতে পারেন।';

  @override
  String gnNotYet(String name) {
    return '$name এখনো শুভ রাত্রি বলেনি';
  }

  @override
  String gnWaiting(String name) {
    return '$name-এর শুভ রাত্রির অপেক্ষায়…';
  }

  @override
  String get gnPast => 'আগের রাতগুলো';

  @override
  String get gnP1 => 'মিষ্টি স্বপ্ন দেখো 💤';

  @override
  String get gnP2 => 'শুভ রাত্রি, বন্ধু 🌙';

  @override
  String get gnP3 => 'শুভ রাত্রি, ভালোবাসি 🌙';

  @override
  String get gnP4 => 'কালকের অপেক্ষায় আছি ✨';

  @override
  String get gnP5 => 'আরাম করে ঘুমাও 🧸';

  @override
  String get gnMic => 'ভয়েস নোট রেকর্ড করতে মাইক্রোফোনের অনুমতি দিন';

  @override
  String get gnNoRecord => 'রেকর্ড শুরু করা যায়নি';

  @override
  String get gnSent => 'শুভ রাত্রি পাঠানো হয়েছে 🌙';

  @override
  String get gnYours => 'আপনার শুভ রাত্রি';

  @override
  String gnFor(String name) {
    return '$name-এর জন্য শুভ রাত্রির কথা';
  }

  @override
  String get gnBest => 'আমার দিনের সেরা মুহূর্ত';

  @override
  String get gnSmile => 'আজ যা আপনাকে হাসিয়েছে';

  @override
  String get gnRemoveVoice => 'ভয়েস নোট সরান';

  @override
  String get gnVoice => 'ভয়েস নোট';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'আলিঙ্গন সাথে যাচ্ছে $emoji',
      'other': 'চুমু সাথে যাচ্ছে $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'শুভ রাত্রির আলিঙ্গন দিন',
      'other': 'শুভ রাত্রির চুমু দিন',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'শুভ রাত্রি বলুন';

  @override
  String get gnBestMoment => '✨ সেরা মুহূর্ত';

  @override
  String get rsByYou => 'আপনার লেখা';

  @override
  String get rsNone => 'এখনো কোনো কারণ নেই';

  @override
  String rsNoneBody(String name) {
    return '$name আপনার জন্য কারণ লিখলে প্রতিদিন একটা করে এখানে খুলবে।';
  }

  @override
  String get rsSoFar => 'এ পর্যন্ত পাওয়া কারণ';

  @override
  String rsOf(String num, String total) {
    return '$totalটার মধ্যে $numটা কারণ';
  }

  @override
  String rsMore(String name) {
    return '$name-এর আরও লেখার আছে ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$numটা অপেক্ষায় · পরেরটা $when';
  }

  @override
  String rsHere(String num) {
    return 'কারণ #$num এসে গেছে!';
  }

  @override
  String get rsTap => 'খুলতে ট্যাপ করুন';

  @override
  String get rsI1 => 'তুমি যেভাবে…';

  @override
  String get rsI2 => 'তুমি সবসময়…';

  @override
  String get rsI3 => 'আমার ভালো লাগে যখন তুমি…';

  @override
  String get rsI4 => 'তোমার কাছে এলে মনে হয়…';

  @override
  String get rsI5 => 'আর কেউ পারে না…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$name-এর জন্য $when $emoji';
  }

  @override
  String get rsFirst => 'প্রথম কারণটা লিখুন';

  @override
  String rsFirstBody(String name) {
    return '১০০টা পর্যন্ত যত খুশি লিখুন। $name প্রতি সকালে একটা পাবে।';
  }

  @override
  String get rsAdd => 'একটা কারণ লিখুন';

  @override
  String get rsDelete => 'কারণটা মুছবেন?';

  @override
  String rsDeleteBody(String name) {
    return '$name এটা পাবে না।';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$totalটার $numটা লেখা · $name পড়েছে $num2টা';
  }

  @override
  String rsRead(String name) {
    return '$name পড়েছে ✓';
  }

  @override
  String get rsDelivered => 'পৌঁছেছে, এখনো পড়েনি';

  @override
  String rsNumber(String num) {
    return 'কারণ #$num';
  }

  @override
  String get rsWhy => 'কেন সে এত বিশেষ?';

  @override
  String get rsAddBtn => 'কারণ যোগ করুন';

  @override
  String shFor(String name) {
    return '$name-এর জন্য';
  }

  @override
  String shMade(String name) {
    return 'আপনার জন্য $name-এর বানানো';
  }

  @override
  String shBestie(String name) {
    return 'প্রিয় বন্ধু $name-এর জন্য';
  }

  @override
  String shWithLove(String name) {
    return 'ভালোবাসা নিয়ে $name-এর জন্য';
  }

  @override
  String shNotBuilt(String name) {
    return '$name এখনো আপনার আঙিনা সাজায়নি';
  }

  @override
  String get shBuildHint =>
      'আগে আপনি ওর জন্য একটা সাজান। হয়তো ইশারাটা বুঝবে 😉';

  @override
  String get shBuild => 'ওর জন্য সাজান';

  @override
  String get shFavTitle => 'প্রিয় একটা জিনিস';

  @override
  String get shFavSub => 'ওর কী?';

  @override
  String shFav(String thing) {
    return 'প্রিয় $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'ওর প্রিয় $thing';
  }

  @override
  String get shWriteHere => 'এখানে লিখুন';

  @override
  String get shMessage => 'ওর জন্য কিছু কথা';

  @override
  String get shHeart => 'মন থেকে কিছু';

  @override
  String get shName => 'আঙিনার নাম দিন';

  @override
  String get shRemovePhoto => 'ছবিটা সরাবেন?';

  @override
  String get shLeaves => 'এটা আঙিনা থেকে সরে যাবে।';

  @override
  String get commonRemove => 'সরান';

  @override
  String get commonPhotos => 'ছবি';

  @override
  String shAddUpTo(String num) {
    return 'ওর $numটা পর্যন্ত ছবি দিন';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$totalটার মধ্যে $numটা ছবি';
  }

  @override
  String get shFavs => 'প্রিয় জিনিস';

  @override
  String get shFavsBody => 'ওর প্রিয় গান, খাবার, জায়গা…';

  @override
  String get shMessages => 'কিছু কথা';

  @override
  String get shMessagesBody => 'ছোট ছোট কথা লিখে রাখুন, যখন খুশি পড়বে';

  @override
  String get shMemories => 'একসাথে স্মৃতি';

  @override
  String get shMemoriesBody => 'একে অপরকে পাঠানো প্রিয় স্মৃতি রাখুন';

  @override
  String get shLongPress =>
      'সরাতে যেকোনো কিছু চেপে ধরুন। আপনার মানুষটা তার “আপনার কাছ থেকে” ট্যাবে এটা দেখবে।';

  @override
  String get shNoPhotos => 'এখনো ছবি নেই';

  @override
  String get shNoMessages => 'এখনো কোনো কথা নেই';

  @override
  String get shNoPinned => 'এখনো কোনো স্মৃতি রাখা হয়নি';

  @override
  String get commonRename => 'নাম বদলান';

  @override
  String shTheme(String name) {
    return '$name থিম';
  }

  @override
  String get shPin => 'একটা স্মৃতি রাখুন';

  @override
  String get shPinBody => 'একে অপরকে পাঠানো একটা বাছুন';

  @override
  String get shNoMemories => 'এখনো কোনো স্মৃতি নেই';

  @override
  String get inOnDuosy => 'Duosy-তে';

  @override
  String get inTogether => 'একসাথে';

  @override
  String get inFriendship => 'বন্ধুত্বের';

  @override
  String get tallyTogether => 'একসাথে';

  @override
  String get tallyFriends => 'বন্ধু হিসেবে';

  @override
  String get inWeeks => 'সপ্তাহে সপ্তাহে একসাথে';

  @override
  String get inWho => 'কে কী করে';

  @override
  String get inMood => 'মন, গত ২ সপ্তাহ';

  @override
  String get inNumbers => 'সংখ্যায়';

  @override
  String get inMoments => 'মনে রাখার মুহূর্ত';

  @override
  String inStreak(String num, String num2) {
    return 'টানা $num দিন · সেরা $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা হার্ট ট্যাপ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা ভালোবাসার ট্যাপ',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Duosy-তে যুক্ত';

  @override
  String get inFirstPhoto => 'প্রথম ছবি';

  @override
  String get inSendOne => 'একটা পাঠান!';

  @override
  String get in7 => 'টানা ৭ দিন';

  @override
  String get in30 => 'টানা ৩০ দিন';

  @override
  String get in100 => 'টানা ১০০ দিন';

  @override
  String get inYear => 'পুরো এক বছর';

  @override
  String get inBloom => 'ফুলে ভরা!';

  @override
  String get in100Mem => '১০০টা একসাথের স্মৃতি';

  @override
  String get inFirstHang => 'প্রথম আড্ডা হয়ে গেছে';

  @override
  String get inFirstDate => 'প্রথম ডেট হয়ে গেছে';

  @override
  String get inPlanOne => 'একটা ঠিক করুন';

  @override
  String get inFirstLetter => 'প্রথম চিঠি খোলা';

  @override
  String get inWriteOne => 'একটা লিখুন';

  @override
  String get in25 => '২৫টা কারণ খোলা';

  @override
  String get in50 => '৫০টা দিনের প্রশ্ন';

  @override
  String inReached(String num, String total) {
    return '$totalটার মধ্যে $numটা হয়েছে';
  }

  @override
  String get inOffline =>
      'এর জন্য ইন্টারনেট লাগবে। সংযোগ দেখে আবার ট্যাপ করুন।';

  @override
  String get inCounting => 'গোনা হচ্ছে';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '৮ সপ্তাহে $countStringটা জিনিস শেয়ার',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'ছবি, নোট, মেসেজ, চিঠি, শুভ রাত্রি আর শেষ করা কাজ',
      'other': 'ছবি, নোট, মেসেজ, ভালোবাসার নোট, শুভ রাত্রি আর শেষ করা কাজ',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'ছবি ও নোট';

  @override
  String get inW2 => 'চ্যাটের মেসেজ';

  @override
  String get inW3 => 'কারণ, চিঠি ও সারপ্রাইজ';

  @override
  String get inW4 => 'শুভ রাত্রি';

  @override
  String get inW5 => 'শেষ করা কাজ';

  @override
  String get inWNone => 'শেয়ার করা শুরু করুন, কে কী করে এখানে দেখবেন।';

  @override
  String get inMoodNone => 'প্রতিদিন মনের অবস্থা দিন, এখানে ধারা দেখা যাবে 😊';

  @override
  String inCommonYou(String mood) {
    return 'আপনার সবচেয়ে বেশি মন: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return '$name-এর সবচেয়ে বেশি মন: $mood';
  }

  @override
  String get inN1 => 'ছবি, নোট ও আঁকা';

  @override
  String get inN2 => 'হার্ট ট্যাপ';

  @override
  String get inN3 => 'ভালোবাসার ট্যাপ';

  @override
  String get inN4 => 'একসাথে উত্তর দেওয়া প্রশ্ন';

  @override
  String get inN5 => 'খেলার গড় স্কোর';

  @override
  String inN6(String name) {
    return 'মনে পড়ার মিটার (আপনি · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · গড় $avg ❤️';
  }

  @override
  String get inN7 => 'যে রাতে দুজনেই শুভ রাত্রি বলেছেন';

  @override
  String get inN8 => 'কারণ, চিঠি ও সারপ্রাইজ';

  @override
  String get inMomentsNone =>
      'ছবিতে রিঅ্যাকশন দিন আর গল্পে মুহূর্ত রাখুন, এখানে দেখা যাবে।';

  @override
  String get clSpeaker => 'স্পিকার';

  @override
  String get clPhone => 'ফোন';

  @override
  String get clHeadphones => 'হেডফোন';

  @override
  String clBusy(String name) {
    return '$name ব্যস্ত';
  }

  @override
  String clLeft(String time) {
    return 'আজ আর $time বাকি';
  }

  @override
  String get clGoChat => 'চ্যাটে যান (কল চলতে থাকবে)';

  @override
  String clOffline(String name) {
    return '$name-এর ফোন হয়তো অফলাইন';
  }

  @override
  String clMuted(String name) {
    return '$name মাইক বন্ধ রেখেছে';
  }

  @override
  String get clWeakYou => 'আপনার সংযোগ দুর্বল';

  @override
  String clWeak(String name) {
    return '$name-এর সংযোগ দুর্বল';
  }

  @override
  String get clSettings => 'সেটিংস খুলুন';

  @override
  String get clPath => 'অনুমতি › মাইক্রোফোন › অনুমতি দিন';

  @override
  String get clUnmute => 'মাইক চালু';

  @override
  String get clMute => 'মাইক বন্ধ';

  @override
  String get clEnd => 'শেষ';

  @override
  String get haOff =>
      'Duosy-র নোটিফিকেশন বন্ধ, তাই কল বাজতে পারে না। চালু করুন, তাহলে কল ওপরে ভেসে উঠবে।';

  @override
  String get haFull =>
      'স্ক্রিনের ওপরে আর লক স্ক্রিনে কল দেখাতে Android-এর অনুমতি লাগবে। Duosy-র জন্য “Allow full screen notifications” চালু করুন।';

  @override
  String get haQuiet =>
      'কল নীরবে আসার জন্য ঠিক করা আছে। “Incoming calls”-এ পপ-আপ চালু করুন (বা Urgent করুন)।';

  @override
  String get haFloat =>
      'এই ফোনে অনুমতি না দিলে নতুন অ্যাপ ভেসে উঠতে পারে না। “Incoming calls”-এ “Floating notifications” / “Banners” (আর লক স্ক্রিন) চালু করুন, তাহলে কল ওপরে দেখাবে।';

  @override
  String get haFine =>
      'কল এমনিতেই ওপরে ভেসে ওঠার কথা। না উঠলে Duosy-র নোটিফিকেশন সেটিংসে “Incoming calls” দেখুন।';

  @override
  String get haTitle => 'কল ভেসে উঠতে দিন';

  @override
  String get haHint => 'খুলুন সেটিংস › নোটিফিকেশন › Duosy › Incoming calls';

  @override
  String ocSemantics(String name, String status) {
    return '$name-এর সাথে কল, $status। কলে ফিরতে ট্যাপ করুন।';
  }

  @override
  String get ocTap => 'ফিরতে ট্যাপ করুন';

  @override
  String get pwCalls => 'দিনে ১ ঘণ্টা কল';

  @override
  String get pwPhotos => 'যত খুশি ছবি, নোট ও আঁকা';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'সব প্রশ্নের প্যাক: মনের কথা, দূরে থাকা, একটু দুষ্টু',
      'other': 'সব প্রশ্নের প্যাক: মনের কথা, দূরে থাকা',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'যত খুশি দিন গোনা';

  @override
  String get pwMemories => 'সব স্মৃতি, চিরদিন';

  @override
  String get pwThemes => 'সব উইজেট থিম ও স্টিকার প্যাক';

  @override
  String get pwFreezes => 'মাসে ৩টা ফ্রিজ';

  @override
  String get pwH1 => 'প্রতিদিন একে অপরের গলা শুনুন';

  @override
  String get pwH2 => 'ভালোবাসা চলতে থাকুক';

  @override
  String get pwH3 => 'সবকিছুর দিন গুনুন';

  @override
  String get pwH4 => 'সব স্মৃতি রাখুন';

  @override
  String get pwH5 => 'সব প্রশ্নের প্যাক খুলুন';

  @override
  String get pwH6 => 'উইজেট সাজান নিজের মতো';

  @override
  String pwWelcome(String name) {
    return 'Duosy Plus-এ স্বাগতম ✨ $name-ও পেয়ে গেছে';
  }

  @override
  String pwOne(String name) {
    return 'আপনি আর $name, দুজনের জন্য এক সাবস্ক্রিপশন।';
  }

  @override
  String get pwYearly => 'বছরে';

  @override
  String get pwPerYear => '/ বছর';

  @override
  String pwNote(String price) {
    return 'মাসে $price · ৫০% সাশ্রয়';
  }

  @override
  String get pwBest => 'সবচেয়ে সাশ্রয়ী';

  @override
  String get pwMonthly => 'মাসে';

  @override
  String get pwPerMonth => '/ মাস';

  @override
  String get pwCancel => 'যখন খুশি বাতিল';

  @override
  String pwHave(String name, String emoji) {
    return 'আপনার আর $name-এর Duosy Plus আছে $emoji';
  }

  @override
  String get pwManage => 'সাবস্ক্রিপশন সামলান';

  @override
  String get pwDemoTurnOff => 'ডেমো: Plus বন্ধ করুন';

  @override
  String get pwSubscribe => 'সাবস্ক্রাইব করুন';

  @override
  String pwPriceYear(String price) {
    return 'বছরে $price। Google Play থেকে যখন খুশি বাতিল করুন।';
  }

  @override
  String pwPriceMonth(String price) {
    return 'মাসে $price। Google Play থেকে যখন খুশি বাতিল করুন।';
  }

  @override
  String get pwRestoring => 'আগের কেনা ফেরানো হচ্ছে…';

  @override
  String get pwRestore => 'আগের কেনা ফেরান';

  @override
  String get pwOn => 'Plus চালু আছে';

  @override
  String get lkOffPin => 'লক বন্ধ করতে পিন দিন';

  @override
  String get lkOff => 'অ্যাপ লক বন্ধ';

  @override
  String get lkOn => 'অ্যাপ লক চালু';

  @override
  String get lkNow => 'এখনকার পিন দিন';

  @override
  String get lkChanged => 'পিন বদলানো হয়েছে';

  @override
  String get lkTitle => 'অ্যাপ লক';

  @override
  String get lkLock => 'Duosy লক করুন';

  @override
  String get lkAsk => 'এই ফোনে খুলতে পিন চাইবে';

  @override
  String get lkFinger => 'আঙুলের ছাপ বা মুখ';

  @override
  String get lkQuicker => 'পিনের চেয়ে দ্রুত, পিনও কাজ করবে';

  @override
  String get lkChange => 'পিন বদলান';

  @override
  String get lkAgain => 'বের হওয়ার পরে আবার চাইবে';

  @override
  String get lkRight => 'সাথে সাথে';

  @override
  String get lkWidgets =>
      'উইজেট আর নোটিফিকেশন হোম ও লক স্ক্রিনে আগের মতোই দেখাবে। পিন ভুলে গেছেন? আবার সাইন ইন করলে লক বন্ধ হয়।';

  @override
  String lkTooMany(String time) {
    return 'অনেকবার চেষ্টা হয়েছে। $time পরে আবার চেষ্টা করুন।';
  }

  @override
  String get lkWrong => 'পিন ঠিক হয়নি';

  @override
  String get lkChoose => 'একটা পিন বাছুন';

  @override
  String get lkOnce => 'আরেকবার লিখুন';

  @override
  String get lk4 => 'মনে থাকবে এমন ৪টা সংখ্যা';

  @override
  String get lkSure => 'ঠিক আছে কি না নিশ্চিত হতে';

  @override
  String get lkNoMatch => 'দুটো মেলেনি। আবার একটা পিন বাছুন।';

  @override
  String get lkOpen => 'Duosy খুলুন';

  @override
  String get lkLocked => 'Duosy লক করা আছে';

  @override
  String get lkEnter => 'পিন দিন';

  @override
  String get lkForgot => 'পিন ভুলে গেছেন?';

  @override
  String get lkForgotYour => 'পিন ভুলে গেছেন?';

  @override
  String get lkForgotBody =>
      'সাইন আউট করে আবার নিজের অ্যাকাউন্ট দিয়ে সাইন ইন করুন। এতে লক বন্ধ হবে, শেয়ার করা কিছুই হারাবে না।';

  @override
  String lkTyped(String num, String total) {
    return '$totalটার মধ্যে $numটা সংখ্যা লেখা হয়েছে';
  }

  @override
  String get lkUseFinger => 'আঙুলের ছাপ বা মুখ ব্যবহার করুন';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString সেকেন্ড',
    );
    return '$_temp0';
  }

  @override
  String waitMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'দিন ১';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'গাছ, ধাপ $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'গাছ, ধাপ $num, নেতিয়ে পড়া';
  }

  @override
  String get relToCouple => 'জুটিতে বদলাবেন?';

  @override
  String get relToFriends => 'প্রিয় বন্ধুতে বদলাবেন?';

  @override
  String relSwitchBody(String name) {
    return 'দুজনের জন্যই বদলাবে: রং, প্রশ্নের প্যাক আর অ্যাপ আপনাদের নিয়ে যেভাবে কথা বলে। $name-ও বদলটা দেখবে।';
  }

  @override
  String get relSwitch => 'বদলান';

  @override
  String get relNowCouple => 'আপনারা এখন জুটি 💑';

  @override
  String get relNowFriends => 'আপনারা এখন প্রিয় বন্ধু 👯';

  @override
  String get relTogetherSince => 'একসাথে যেদিন থেকে';

  @override
  String get relFriendsSince => 'বন্ধু যেদিন থেকে';

  @override
  String get relDateSaved => 'তারিখ সেভ হয়েছে';

  @override
  String get relAnniversary => 'আমাদের বার্ষিকী';

  @override
  String get relFriendiversary => 'আমাদের বন্ধুত্বের বার্ষিকী';

  @override
  String get relAdded => 'দিন গোনায় যোগ হয়েছে 📅';

  @override
  String get relTitle => 'সম্পর্ক';

  @override
  String relYouAnd(String name) {
    return 'আপনি ও $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'আজ থেকে একসাথে',
      'other': 'আজ থেকে বন্ধু',
    });
    return '$_temp0';
  }

  @override
  String relForDays(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন ধরে একসাথে',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন ধরে বন্ধু',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return '$date থেকে যুক্ত';
  }

  @override
  String get relType => 'সম্পর্কের ধরন';

  @override
  String get relCouple => 'জুটি';

  @override
  String get relBestFriends => 'প্রিয় বন্ধু';

  @override
  String relShared(String name) {
    return '$name-এর সাথে একই। এতে রং, প্রশ্নের প্যাক আর Duosy আপনাদের নিয়ে যেভাবে কথা বলে তা ঠিক হয়।';
  }

  @override
  String relIsMy(String name) {
    return '$name আমার…';
  }

  @override
  String relNotPicked(String name) {
    return 'আপনি ওর কী, $name এখনো বাছেনি।';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name আপনাকে বলে তার $label $emoji';
  }

  @override
  String get relNickname => 'ডাকনাম';

  @override
  String get relTheirNick => 'ওর ডাকনাম';

  @override
  String get relRemoveNick => 'ডাকনাম সরান';

  @override
  String get relNickRemoved => 'ডাকনাম সরানো হয়েছে';

  @override
  String get relNickSaved => 'ডাকনাম সেভ হয়েছে';

  @override
  String get relSaveNick => 'ডাকনাম সেভ করুন';

  @override
  String get relOnlyYou =>
      'শুধু আপনি দেখবেন। আপনার অ্যাপ আর উইজেটে ওর নামের জায়গায় এটা থাকবে।';

  @override
  String get relAddDate => 'যেদিন একসাথে হলেন সেই তারিখ দিন';

  @override
  String get relRemoveDate => 'তারিখ সরান';

  @override
  String get relDateRemoved => 'তারিখ সরানো হয়েছে';

  @override
  String get relCountAnn => 'আমাদের বার্ষিকীর দিন গুনুন';

  @override
  String get relCountFr => 'বন্ধুত্বের বার্ষিকীর দিন গুনুন';

  @override
  String relConnectedOn(String date) {
    return 'Duosy-তে যুক্ত হয়েছেন $date।';
  }

  @override
  String get relConnection => 'সংযোগ';

  @override
  String relUnpairQ(String name) {
    return '$name-এর থেকে আলাদা হবেন?';
  }

  @override
  String relUnpairBody(String name) {
    return 'একসাথের স্মৃতি, প্রশ্ন, দিন গোনা আর গাছ ৭ দিন পরে মুছে যাবে। তার আগে দুজনেই সেগুলো নামিয়ে রাখতে পারেন, বা আবার জোড়া হয়ে সব রেখে দিতে পারেন। $name-কে জানানো হবে।';
  }

  @override
  String get relUnpair => 'আলাদা হোন';

  @override
  String relUnpairFrom(String name) {
    return '$name-এর থেকে আলাদা হোন';
  }

  @override
  String get relUnpairWhat =>
      'একসাথের স্মৃতি, প্রশ্ন, দিন গোনা আর গাছ মুছে যাবে';

  @override
  String get ppProfile => 'প্রোফাইল';

  @override
  String get ppNot => 'যুক্ত নন';

  @override
  String get ppNotBody => 'প্রোফাইল দেখতে আপনার মানুষটার সাথে যুক্ত হোন।';

  @override
  String get ppPhoto => 'প্রোফাইল ছবি';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji আপনার $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'আপনাকে বলে তার $label';
  }

  @override
  String get ppCoupleChip => '💞 জুটি';

  @override
  String get ppFriendsChip => '✨ প্রিয় বন্ধু';

  @override
  String get ppMessage => 'মেসেজ';

  @override
  String get ppCall => 'কল';

  @override
  String get ppSnap => 'স্ন্যাপ পাঠান';

  @override
  String get ppLove => 'ভালোবাসা পাঠান';

  @override
  String ppHow(String name) {
    return '$name কেমন আছে';
  }

  @override
  String get ppNoMood => 'আজ মনের খবর নেই';

  @override
  String get ppNotSet => 'এখনো দেয়নি';

  @override
  String ppSet(String when) {
    return '$when দিয়েছে';
  }

  @override
  String get ppYouTwo => 'আপনারা দুজন';

  @override
  String ppSince(String date) {
    return '$date থেকে';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'টানা $num দিন · সেরা $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'টানা $num দিন · এ পর্যন্ত সেরা';
  }

  @override
  String ppLast(String date) {
    return 'শেষ দেখা $date';
  }

  @override
  String get ppNick => 'ডাকনাম আর একে অপরকে কী বলেন';

  @override
  String get ppInSettings => 'সম্পর্কের সেটিংসে';

  @override
  String get ppSameTime => 'আপনার মতো একই সময়';

  @override
  String ppH(String num) {
    return '$num ঘণ্টা';
  }

  @override
  String ppMin(String num) {
    return '$num মিনিট';
  }

  @override
  String ppAhead(String span) {
    return 'আপনার চেয়ে $span এগিয়ে';
  }

  @override
  String ppBehind(String span) {
    return 'আপনার চেয়ে $span পিছিয়ে';
  }

  @override
  String ppIts(String time) {
    return 'ওখানে এখন $time';
  }

  @override
  String ppStatus(String when) {
    return 'স্ট্যাটাস · $when';
  }

  @override
  String mdSee(String name) {
    return '$name এখন দেখতে পাবে';
  }

  @override
  String get mdTitle => 'মন ও স্ট্যাটাস';

  @override
  String mdTheirs(String name, String mood) {
    return '$name-এর মন: $mood';
  }

  @override
  String get mdHow => 'আপনার কেমন লাগছে?';

  @override
  String get mdStatus => 'স্ট্যাটাস';

  @override
  String get mdUpTo => 'কী করছেন?';

  @override
  String get commonClear => 'মুছুন';

  @override
  String mdShare(String name) {
    return '$name-কে জানান';
  }

  @override
  String get alWhen => 'শেষ কবে দেখা হয়েছিল?';

  @override
  String alSaved(String emoji) {
    return 'সেভ হয়েছে $emoji';
  }

  @override
  String alTell(String name) {
    return '$name-কে শেষ কবে দেখেছেন বলুন, উইজেট আপনার হয়ে সময় গুনবে।';
  }

  @override
  String alLast(String when) {
    return 'শেষ দেখা $when';
  }

  @override
  String alNow(String emoji) {
    return 'আমরা এখন একসাথে $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'প্রতিটা মিনিট উপভোগ করুন $emoji';
  }

  @override
  String get alPick => 'শেষ দেখার সময় বাছুন';

  @override
  String get alShows => 'কী দেখাবে';

  @override
  String get alS1 => 'প্রতিদিন আলাদা একটা স্মৃতির ছবি, আপনাদের সেভ করা থেকে';

  @override
  String alS2(String name) {
    return 'দিনের একটা মিষ্টি কথা, বা $name-এর শেষ এক-ট্যাপ মেসেজ';
  }

  @override
  String get alS3 => 'শেষ দেখা হওয়ার পর কতটা সময়';

  @override
  String get wdAdd => 'হোম স্ক্রিনে যোগ করুন';

  @override
  String get alPath =>
      'হোম স্ক্রিন চেপে ধরুন → উইজেট → Duosy → সবসময় আমার সাথে';

  @override
  String alChip(String emoji) {
    return '$emoji সবসময় আমার সাথে';
  }

  @override
  String get asNever => 'শেষ কবে দেখা হয়েছিল?';

  @override
  String asNow(String emoji) {
    return 'এখন একসাথে $emoji';
  }

  @override
  String asHours(String num) {
    return 'দেখা হয়েছে $num ঘণ্টা আগে';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দেখা হয়েছে $countString দিন হলো',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title এখন হোম স্ক্রিনে $emoji';
  }

  @override
  String get wdTheme => 'থিম';

  @override
  String wdUnlock(String name) {
    return 'Plus দিয়ে $name খুলুন';
  }

  @override
  String get wdAd => 'বিজ্ঞাপন দেখে ২৪ ঘণ্টা ব্যবহার করুন';

  @override
  String wdTrying(String name, String emoji) {
    return '২৪ ঘণ্টার জন্য $name $emoji';
  }

  @override
  String wdUse(String name) {
    return 'আমার উইজেটে $name দিন';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'আপনার উইজেট এখন $name $emoji';
  }

  @override
  String get wdHelp => 'উইজেট সহায়তা';

  @override
  String wdOnYour(String name) {
    return 'হোম স্ক্রিনেই $name';
  }

  @override
  String get wdTapSizes => 'মাপ দেখতে উইজেটে ট্যাপ করুন, যোগ করতে +';

  @override
  String get wdLatest => 'সবশেষ ছবি';

  @override
  String get wdLove => 'ভালোবাসার ছবি';

  @override
  String wdLatestBody(String name) {
    return '$name-এর সবশেষ ছবি, নোট বা আঁকা';
  }

  @override
  String get wdCountdown => 'দিন গোনা';

  @override
  String get wdCountBody => 'দেখা হতে আর কত দিন';

  @override
  String get wdStreakPlant => 'টানা দিনের গাছ';

  @override
  String get wdLovePlant => 'ভালোবাসার গাছ';

  @override
  String get wdPlantBody => 'আপনাদের গাছ আর টানা দিন';

  @override
  String get wdAlwaysBody => 'একটা স্মৃতি, মিষ্টি কথা, দূরে থাকার সময়';

  @override
  String get wdAdded => 'যোগ হয়েছে';

  @override
  String wdSizes(String num) {
    return '$numটা মাপ';
  }

  @override
  String wdIsAdded(String title) {
    return '$title যোগ করা আছে';
  }

  @override
  String wdAddNamed(String title) {
    return '$title যোগ করুন';
  }

  @override
  String wdWaiting(String name) {
    return '$name-এর প্রথম ছবির অপেক্ষায়';
  }

  @override
  String get wdAddDate => 'একটা তারিখ দিন';

  @override
  String get wdToday => 'আজ!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন পরে $title',
    );
    return '$_temp0';
  }

  @override
  String wdDaysWord(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 দিন ১';

  @override
  String get wdThinking => 'তোমার কথা ভাবছি 💭';

  @override
  String get wdNextUp => '🎉 সামনে';

  @override
  String get wdNextDate => '💕 পরের ডেট';

  @override
  String get wdOurStreak => '🌱 আমাদের টানা দিনের গাছ';

  @override
  String get wdOurLove => '🌱 আমাদের ভালোবাসার গাছ';

  @override
  String get wdStartStreak => 'আজই টানা দিন শুরু করুন 🌱';

  @override
  String get wdNeeds => 'একটু যত্ন চাই 💧';

  @override
  String get wdAtSize => 'এই মাপে যোগ হবে। বদলাতে সেখানে চেপে ধরুন।';

  @override
  String wdAddedSize(String size) {
    return '$size মাপে যোগ হবে। চেপে ধরে কিনারা টানুন।';
  }

  @override
  String get wdAnother => 'আরেকটা যোগ করুন';

  @override
  String get wdHow => 'কীভাবে যোগ করবেন';

  @override
  String wdDrop(String title) {
    return '“$title” জায়গামতো';
  }

  @override
  String get wdSetMet => 'শেষ দেখার সময় দিন';

  @override
  String get ugTime => 'আপডেটের সময় হয়েছে';

  @override
  String get ugBody =>
      'Duosy-র এই সংস্করণ বেশ পুরনো, সঙ্গীর সাথে তাল মেলাতে পারছে না। আপডেট করে চালিয়ে যান, শেয়ার করা সবকিছু ঠিক আছে।';

  @override
  String get ugUpdate => 'Duosy আপডেট করুন';

  @override
  String get uiLoading => 'লোড হচ্ছে';

  @override
  String get uiOffline => 'ইন্টারনেট নেই · সংযোগ ফিরলে পাঠানো হবে';

  @override
  String get uiOnline => 'আবার অনলাইনে';

  @override
  String get uiHide => 'এটা লুকান';

  @override
  String get uiNotNow => 'এখন নয়';

  @override
  String uiOf(String num, String total) {
    return '$totalটার মধ্যে $numটা শেষ';
  }

  @override
  String get wdOnHomeShort => 'হোম স্ক্রিনে আছে';

  @override
  String get appTagline => 'জুটি আর প্রিয় বন্ধুদের অ্যাপ';

  @override
  String get ntPerson => 'আপনার মানুষটি';

  @override
  String ntCallWith(String name) {
    return '$name-এর সাথে কল';
  }

  @override
  String get ntMissedCall => 'মিসড কল';

  @override
  String get ntCallBack => 'কল ব্যাক করুন';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটা নতুন মেসেজ',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'গোপন ভক্ত 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name আপনাকে একটা নোট পাঠিয়েছে',
      'doodle': '$name আপনাকে একটা আঁকা পাঠিয়েছে',
      'location': '$name কোথায় আছে, আপনাকে জানিয়েছে',
      'other': '$name আপনাকে একটা ছবি পাঠিয়েছে',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'এক গোপন ভক্ত আপনাকে একটা নোট পাঠিয়েছে 🕵️',
      'doodle': 'এক গোপন ভক্ত আপনাকে একটা আঁকা পাঠিয়েছে 🕵️',
      'location': 'এক গোপন ভক্ত কোথায় আছে, আপনাকে জানিয়েছে 🕵️',
      'other': 'এক গোপন ভক্ত আপনাকে একটা ছবি পাঠিয়েছে 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'এখন আপনার হোম স্ক্রিনে আছে';

  @override
  String get ntTapOneBack => 'ট্যাপ করে আপনিও একটা পাঠান';

  @override
  String get ntTapBack => 'ট্যাপ করে সাড়া দিন।';

  @override
  String get ntRevealed => 'উত্তর খুলে গেছে! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return '“$question” প্রশ্নে $name কী বলেছে দেখুন';
  }

  @override
  String get ntMissRevealed => 'মনে পড়ার মিটার খুলে গেছে 🥺';

  @override
  String ntMissHow(String name) {
    return '$name-কে কতটা মনে পড়ছে?';
  }

  @override
  String get ntMissWho => 'কে কাকে বেশি মিস করছে দেখুন';

  @override
  String ntMissAnswered(String name) {
    return '$name উত্তর দিয়ে দিয়েছে। ওরটা দেখতে আপনিও দিন 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return '$name-এর কাছ থেকে নতুন একটা কারণ $emoji';
  }

  @override
  String get ntReasonReady => 'আজকের কারণটা তৈরি। পড়তে ট্যাপ করুন।';

  @override
  String ntLetter(String name, String emoji) {
    return '$name-এর একটা চিঠি এইমাত্র খুলেছে $emoji';
  }

  @override
  String get ntRead => 'পড়তে ট্যাপ করুন';

  @override
  String ntSurprise(String name) {
    return '$name আপনাকে একটা সারপ্রাইজ পাঠিয়েছে 🎁';
  }

  @override
  String get ntUnwrap => 'খুলতে ট্যাপ করুন';

  @override
  String ntGoodnight(String name) {
    return '$name শুভ রাত্রি বলেছে 🌙';
  }

  @override
  String get ntSweet => 'দুজনেরই মিষ্টি স্বপ্ন হোক 💫';

  @override
  String get ntSayBack => 'আপনিও শুভ রাত্রি বলুন';

  @override
  String ntGuessed(String name) {
    return '$name-এর আন্দাজ শেষ 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name আপনাকে খেলা পাঠিয়েছে — এবার আপনি!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name-এর শেষ — এবার আপনি!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'ও পেয়েছে $num/$total। ফল দেখুন';
  }

  @override
  String get ntGameHow => 'ওকে কতটা চেনেন?';

  @override
  String ntBegan(String time) {
    return 'শুরু হয়েছে $time-এ';
  }

  @override
  String get ntOnline => 'অনলাইনে';

  @override
  String get ntInPerson => 'সামনাসামনি';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'আড্ডার সময় হয়েছে!',
      'romantic': 'ডেটের সময় হয়েছে!',
      'meetup': 'দেখা করার সময় হয়েছে!',
      'trip': 'ঘুরতে যাওয়ার সময় হয়েছে!',
      'call': 'কলের সময় হয়েছে!',
      'birthday': 'আজ জন্মদিন!',
      'anniversary': 'আজ আপনাদের বার্ষিকী!',
      'other': 'সময় হয়েছে!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'আজ আপনাদের আড্ডা!',
      'romantic': 'আজ আপনাদের ডেট!',
      'meetup': 'আজ আপনাদের দেখা হচ্ছে!',
      'trip': 'আজ ঘুরতে যাওয়া শুরু!',
      'call': 'আজ আপনাদের কল!',
      'birthday': 'আজ জন্মদিন!',
      'anniversary': 'আজ আপনাদের বার্ষিকী!',
      'other': 'আজই!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get adSponsored => 'স্পনসর করা';

  @override
  String adRewardCountdown(String seconds) {
    return 'পরীক্ষামূলক বিজ্ঞাপন — $seconds সেকেন্ড পর পুরস্কার পাবেন';
  }

  @override
  String get adSkipNoReward => 'এড়িয়ে যান (পুরস্কার ছাড়া)';

  @override
  String get pwDemoNoCharge => 'ডেমো মোড: কোনো টাকা কাটা হবে না।';

  @override
  String get pwDemoNothingRestore =>
      'ডেমো মোডে ফিরিয়ে আনার মতো কোনো কেনাকাটা নেই';

  @override
  String get widgetHelpSamsungBattery =>
      'সেটিংস → অ্যাপস → Duosy → ব্যাটারি → সীমাহীন';

  @override
  String get widgetHelpXiaomiAutostart =>
      'সেটিংস → অ্যাপস → অ্যাপ পরিচালনা → Duosy → অটোস্টার্ট: চালু';

  @override
  String get widgetHelpXiaomiBattery => 'ব্যাটারি সেভার → কোনো সীমাবদ্ধতা নেই';

  @override
  String get widgetHelpOppoBattery =>
      'সেটিংস → ব্যাটারি → Duosy → ব্যাকগ্রাউন্ডে চলতে দিন';

  @override
  String get widgetHelpOppoAutostart =>
      'সেটিংস → অ্যাপস → Duosy → স্বয়ংক্রিয় চালু: চালু';

  @override
  String get widgetHelpVivoBattery =>
      'সেটিংস → ব্যাটারি → ব্যাকগ্রাউন্ডে ব্যাটারি ব্যবহার → Duosy: অনুমতি দিন';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → অ্যাপ ম্যানেজার → অটোস্টার্ট → Duosy: চালু';

  @override
  String get widgetHelpPixelBattery =>
      'সেটিংস → অ্যাপস → Duosy → অ্যাপের ব্যাটারি ব্যবহার → সীমাহীন';

  @override
  String get startupTitle => 'আবার চেষ্টা করা যাক';

  @override
  String get startupErrorBody => 'Duosy চালু করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get startupTimeoutBody =>
      'Duosy চালু হতে স্বাভাবিকের চেয়ে বেশি সময় লাগছে। আবার চেষ্টা করুন।';

  @override
  String get diagTitle => 'উইজেটের অবস্থা';

  @override
  String get diagIntro => 'হোম স্ক্রিনের উইজেট আপডেটে কী বাধা দিচ্ছে দেখুন।';

  @override
  String get diagLastUpdate => 'উইজেটের তথ্য সর্বশেষ আপডেট';

  @override
  String get diagNever => 'এখনও কোনো আপডেটের রেকর্ড নেই';

  @override
  String get diagSyncHint =>
      'এই ফোনে তথ্য সেভ হওয়ার সময়। হোম স্ক্রিনে দেখাতে কিছুটা সময় লাগতে পারে।';

  @override
  String get diagPending => 'অপেক্ষমাণ পাঠানো';

  @override
  String get diagQueueHint =>
      'সেভ করা বার্তা ইন্টারনেটের জন্য অপেক্ষা করে। ব্যর্থ চ্যাট বার্তা আবার পাঠাতে চ্যাট খুলুন।';

  @override
  String get diagNotifications => 'নোটিফিকেশনের অনুমতি';

  @override
  String get diagAllowed => 'অনুমতি আছে';

  @override
  String get diagBlocked => 'বন্ধ আছে';

  @override
  String get diagUnknown => 'যাচাই করা যায়নি';

  @override
  String get diagBattery => 'ব্যাকগ্রাউন্ডে কাজ';

  @override
  String get diagBatteryRestricted => 'ব্যাকগ্রাউন্ডে কাজ সীমিত';

  @override
  String get diagBatterySaver => 'ব্যাটারি সেভার চালু';

  @override
  String get diagBatteryExempt => 'ব্যাটারি অপ্টিমাইজেশন থেকে বাদ';

  @override
  String get diagBatteryOptimized => 'ব্যাটারি অপ্টিমাইজেশন চালু';

  @override
  String get diagBatteryHint =>
      'ফোনের নিজস্ব ব্যাটারি বা অটোস্টার্ট সেটিংয়ের কারণেও আপডেট দেরি হতে পারে।';

  @override
  String get diagRefresh => 'আবার যাচাই করুন';

  @override
  String get diagChecking => 'যাচাই হচ্ছে…';

  @override
  String get diagSettingsFailed =>
      'সেটিংস খোলা যায়নি। আপনার ফোনের জন্য দেওয়া সহায়তা দেখুন।';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pendingটি অপেক্ষমাণ · $failedটি ব্যর্থ';
  }

  @override
  String get metricsTitle => 'ব্যবহার ও পারফরম্যান্স';

  @override
  String get metricsBody =>
      'চাইলে Firebase দিয়ে পেয়ারিং, উইজেট সেটআপ ও গতি মাপতে দিন। অ্যাপ ইনস্ট্যান্সের আইডি ব্যবহার হয়, আপনার বার্তা, ছবি, নাম বা ইনভাইট কোড নয়। শুরুতে বন্ধ থাকে; যেকোনো সময় বদলাতে পারবেন।';

  @override
  String get metricsSaveFailed =>
      'আপনার পছন্দ সেভ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get previewTitle => 'নোটিফিকেশনের প্রিভিউ';

  @override
  String get previewHint =>
      'এই ফোনে লক স্ক্রিন ও আনলক—দুই অবস্থাতেই প্রযোজ্য। গোপন মোডে ছবি ও চ্যাট হেড দেখাবে না। Android আরও তথ্য লুকাতে পারে। উইজেট ও অ্যালার্ম স্ক্রিন আলাদা।';

  @override
  String get previewFull => 'পুরো তথ্য';

  @override
  String get previewFullHint => 'প্রেরকের নাম, বার্তার লেখা ও ছবি দেখান।';

  @override
  String get previewName => 'শুধু নাম';

  @override
  String get previewNameHint =>
      'নামের সঙ্গে সাধারণ বার্তা দেখান। প্রেরক জানা না থাকলে Duosy দেখাবে।';

  @override
  String get previewGeneric => 'সাধারণ বার্তা';

  @override
  String get previewGenericHint =>
      'নাম, ব্যক্তিগত লেখা বা ছবি ছাড়া Duosy ও সাধারণ বার্তা দেখান।';

  @override
  String get previewSaving => 'সেভ হচ্ছে…';

  @override
  String get previewSaveFailed =>
      'সেভ করা যায়নি। ইন্টারনেটে যুক্ত হয়ে আবার চেষ্টা করুন।';

  @override
  String get ntPrivatePreview => 'নোটিফিকেশন দেখতে Duosy খুলুন।';

  @override
  String get libraryTitle => 'চ্যাটে খুঁজুন';

  @override
  String get libraryRefresh => 'রিফ্রেশ';

  @override
  String get librarySearch => 'মেসেজ ও ছবির ক্যাপশন খুঁজুন';

  @override
  String get libraryAll => 'সব';

  @override
  String get libraryStarred => 'তারকাচিহ্নিত';

  @override
  String get libraryText => 'লেখা';

  @override
  String get libraryPhotos => 'ছবি';

  @override
  String get libraryVoice => 'ভয়েস';

  @override
  String get libraryPrivateHint =>
      'তারকাচিহ্ন শুধু আপনার অ্যাকাউন্টে সিঙ্ক হয়। এতে অদৃশ্য হওয়া মেসেজ থেকে যায় না।';

  @override
  String get libraryHint =>
      'এই ডিভাইসেই খোঁজা হয়। আরও আগে খুঁজতে পুরোনো মেসেজ লোড করুন।';

  @override
  String get libraryError => 'মেসেজ লোড হয়নি। আবার রিফ্রেশ করুন।';

  @override
  String get libraryStarEmpty => 'দেখার মতো তারকাচিহ্নিত মেসেজ নেই।';

  @override
  String get libraryEmpty => 'লোড হওয়া মেসেজে কোনো মিল নেই।';

  @override
  String get libraryOffline =>
      'ক্যাশে থাকা মেসেজ দেখানো হচ্ছে। সংযোগ দিয়ে রিফ্রেশ করুন।';

  @override
  String get libraryStop => 'থামান';

  @override
  String get libraryOlder => 'পুরোনো মেসেজ খুঁজুন';

  @override
  String get librarySearching => 'পুরোনো মেসেজ খোঁজা হচ্ছে…';

  @override
  String get libraryUnstar => 'তারকাচিহ্ন সরান';

  @override
  String get libraryStar => 'ব্যক্তিগত তারকাচিহ্ন দিন';

  @override
  String get libraryStarFailed => 'তারকাচিহ্ন বদলানো যায়নি। আবার চেষ্টা করুন।';

  @override
  String get libraryUnavailable => 'এই মেসেজ বা চ্যাট আর উপলভ্য নেই।';
}
