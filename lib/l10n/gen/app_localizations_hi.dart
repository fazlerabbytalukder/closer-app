// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get navHome => 'होम';

  @override
  String get navTogether => 'साथ में';

  @override
  String get navSend => 'भेजें';

  @override
  String get navSendHint => 'उनके विजेट पर भेजें';

  @override
  String get navMemories => 'यादें';

  @override
  String get navMe => 'मैं';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonOk => 'ठीक है';

  @override
  String get commonSomethingWrong => 'कुछ गड़बड़ हो गई। फिर से कोशिश करें।';

  @override
  String get commonOn => 'चालू';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'आपका साथी';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'यह चिट्ठी हटा दें?',
      'surprise': 'यह सरप्राइज़ हटा दें?',
      'changes': 'आपके बदलाव हटा दें?',
      'question': 'यह सवाल हटा दें?',
      'other': 'इसे हटा दें?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'यहाँ लिखा हुआ सब मिट जाएगा।';

  @override
  String get discardOk => 'हटा दें';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'गर्लफ्रेंड',
      'boyfriend': 'बॉयफ्रेंड',
      'partner': 'पार्टनर',
      'wife': 'पत्नी',
      'husband': 'पति',
      'fiance': 'मंगेतर',
      'best_friend': 'पक्का दोस्त',
      'bff': 'BFF',
      'bestie': 'बेस्टी',
      'sibling': 'भाई/बहन',
      'other': 'पार्टनर',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'जुड़े नहीं हैं';

  @override
  String meIsYour(String name, String label) {
    return '$name: आपके $label';
  }

  @override
  String meCoupleWith(String name) {
    return '$name के साथ कपल';
  }

  @override
  String meFriendsWith(String name) {
    return '$name के साथ पक्की दोस्ती';
  }

  @override
  String get meSinceToday => 'आज से';

  @override
  String meSinceDate(String date) {
    return '$date से';
  }

  @override
  String get meSetMood => 'अपना मूड बताएँ';

  @override
  String meAddStatus(String name) {
    return '$name के लिए स्टेटस डालें';
  }

  @override
  String get meWidgets => 'विजेट';

  @override
  String get meWidgetsThemes => 'मेरे विजेट और थीम';

  @override
  String get widgetHelpTitle => 'विजेट अपडेट नहीं हो रहा?';

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String mePartnerProfile(String name) {
    return '$name की प्रोफ़ाइल';
  }

  @override
  String get settingsRelationship => 'रिश्ता';

  @override
  String get meInsights => 'हमारे आँकड़े';

  @override
  String get meNotificationsAppearance => 'नोटिफ़िकेशन और रूप';

  @override
  String get privacyTitle => 'प्राइवेसी और डेटा';

  @override
  String get helpTitle => 'मदद और सुझाव';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get meDemoMode => 'डेमो मोड (इसी फ़ोन पर)';

  @override
  String get meEditProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get mePlusActive => 'Duosy Plus चालू है';

  @override
  String get mePlusGet => 'Duosy Plus लें';

  @override
  String mePlusShared(String name) {
    return '$name के साथ साझा';
  }

  @override
  String get mePlusPitch =>
      'जितना चाहें भेजें, सारे पैक, हर याद — आप दोनों के लिए';

  @override
  String get settingsRelationshipRow => 'रिश्ते का प्रकार, नाम और सालगिरह';

  @override
  String get settingsCouple => 'कपल';

  @override
  String get settingsBestFriends => 'पक्के दोस्त';

  @override
  String get settingsNicknameFriends => 'निकनेम, कब से दोस्त हैं';

  @override
  String get settingsNicknameCouple => 'निकनेम, कब से साथ हैं';

  @override
  String get settingsNotifications => 'नोटिफ़िकेशन';

  @override
  String get settingsTaps => 'याद आने वाले टैप';

  @override
  String get settingsDailyQuestion => 'रोज़ का सवाल';

  @override
  String get settingsChat => 'चैट और गुड नाइट';

  @override
  String get settingsReminders => 'पौधे और कैलेंडर के रिमाइंडर';

  @override
  String get settingsPhotos => 'फ़ोटो, नोट और डूडल';

  @override
  String get settingsPhotosHint =>
      'हमेशा आपके विजेट पर आते हैं। आवाज़ Android सेटिंग में बदलें।';

  @override
  String get settingsAlwaysOn => 'हमेशा चालू';

  @override
  String get settingsQuietHours => 'शांत समय';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · विजेट चुपचाप अपडेट होता रहेगा';
  }

  @override
  String get settingsQuietOff => 'रात में नोटिफ़िकेशन रोकें';

  @override
  String get settingsFrom => 'शुरू';

  @override
  String get settingsTo => 'खत्म';

  @override
  String get settingsQuietStartSame =>
      'शुरू का समय खत्म होने के समय से अलग चुनें';

  @override
  String get settingsQuietEndSame =>
      'खत्म होने का समय शुरू के समय से अलग चुनें';

  @override
  String get settingsAllowNotifications => 'नोटिफ़िकेशन की अनुमति दें';

  @override
  String get settingsAndroidPermission => 'Android की अनुमति';

  @override
  String get settingsNotificationsOn => 'नोटिफ़िकेशन चालू हैं';

  @override
  String get settingsNotificationsOff =>
      'नोटिफ़िकेशन बंद हैं। इन्हें यहाँ कभी भी चालू कर सकते हैं।';

  @override
  String get settingsTurnOnAllow =>
      'Duosy के लिए “नोटिफ़िकेशन की अनुमति दें” चालू करें';

  @override
  String get settingsEnableInAndroid =>
      'Android सेटिंग में नोटिफ़िकेशन चालू करें';

  @override
  String get settingsCallPopup => 'आने वाली कॉल का पॉप-अप';

  @override
  String get settingsCallPopupHint => 'कॉल को स्क्रीन के ऊपर दिखने दें';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageSheetHint =>
      'इस फ़ोन के Duosy के लिए। आपके साथी की भाषा वही रहेगी।';

  @override
  String get settingsLanguagePhone => 'फ़ोन जैसी';

  @override
  String get settingsAppearance => 'रूप';

  @override
  String get settingsThemeSystem => 'सिस्टम';

  @override
  String get settingsThemeLight => 'लाइट';

  @override
  String get settingsThemeDark => 'डार्क';

  @override
  String get settingsTextSize =>
      'टेक्स्ट का साइज़ आपके Android के फ़ॉन्ट साइज़ के हिसाब से रहता है।';

  @override
  String get signOutTitle => 'साइन आउट करें?';

  @override
  String get signOutBody =>
      'दोबारा साइन इन करने तक आपके विजेट पर “जुड़ने के लिए Duosy खोलें” दिखेगा।';

  @override
  String get deleteTitle => 'अपना अकाउंट मिटाएँ?';

  @override
  String get deleteBody =>
      'इससे आपकी प्रोफ़ाइल, आपका भेजा सब कुछ और आपकी जोड़ी हमेशा के लिए मिट जाएगी। इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteOk => 'हमेशा के लिए मिटाएँ';

  @override
  String get deleteProgress =>
      'आपका अकाउंट मिटाया जा रहा है… इसमें कुछ मिनट लग सकते हैं।';

  @override
  String get exportBusy =>
      'आपका एक्सपोर्ट अभी बन रहा है। तैयार होते ही खुल जाएगा।';

  @override
  String get exportStarted =>
      'आपका एक्सपोर्ट बन रहा है… इसमें कुछ मिनट लग सकते हैं। तैयार होते ही खुल जाएगा।';

  @override
  String get exportEmpty => 'अभी एक्सपोर्ट करने को कुछ नहीं है';

  @override
  String get exportShareText => 'Duosy की यादों का एक्सपोर्ट';

  @override
  String get privacyOnPhone => 'इस फ़ोन पर';

  @override
  String get privacyAppLock => 'ऐप लॉक';

  @override
  String get privacyAppLockHint => 'Duosy खोलने पर PIN माँगें';

  @override
  String get privacyYourMemories => 'आपकी यादें';

  @override
  String get privacyExport => 'हमारी यादें एक्सपोर्ट करें';

  @override
  String get privacyExportHint => 'फ़ोटो + एक JSON फ़ाइल';

  @override
  String privacyUnpair(String name) {
    return '$name से जोड़ी तोड़ें';
  }

  @override
  String get privacyUnpairHint => 'साझा यादें 7 दिन बाद मिट जाती हैं';

  @override
  String privacyUnpairTitle(String name) {
    return '$name से जोड़ी तोड़ें?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'आपकी साझा यादें, सवाल, काउंटडाउन और पौधा 7 दिन बाद मिट जाएँगे। तब तक आप दोनों उन्हें एक्सपोर्ट कर सकते हैं, या सब कुछ बचाने के लिए फिर से आपस में जुड़ सकते हैं। $name को इसकी सूचना मिलेगी।';
  }

  @override
  String get privacyUnpairOk => 'जोड़ी तोड़ें';

  @override
  String get privacyAccount => 'अकाउंट';

  @override
  String get privacyDelete => 'मेरा अकाउंट मिटाएँ';

  @override
  String get privacyDeleteHint => 'हमेशा के लिए, आपके भेजे हर चीज़ के साथ';

  @override
  String get privacyLegal => 'कानूनी';

  @override
  String get privacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get privacyTerms => 'इस्तेमाल की शर्तें';

  @override
  String get privacyByDesign => 'शुरू से ही प्राइवेट';

  @override
  String privacyPromise(String name) {
    return 'न पब्लिक प्रोफ़ाइल, न सर्च, न अजनबी। जो आप शेयर करते हैं, उसे सिर्फ़ आप और $name देख सकते हैं। फ़ोटो से लोकेशन हटा दी जाती है। डेटा भेजते और रखते समय एन्क्रिप्ट रहता है (एंड-टू-एंड नहीं)।';
  }

  @override
  String get privacyNoStrangers => 'कोई अजनबी नहीं';

  @override
  String get privacyNoLocation => 'फ़ोटो में लोकेशन नहीं';

  @override
  String get privacyEncrypted => 'एन्क्रिप्टेड';

  @override
  String get helpCommon => 'आम सवाल';

  @override
  String get helpFastQ => 'फ़ोटो कितनी जल्दी पहुँचती है?';

  @override
  String get helpFastA =>
      'आम तौर पर कुछ ही सेकंड में। कुछ फ़ोन बैटरी बचाने के लिए पीछे के काम देर से करते हैं — “विजेट अपडेट नहीं हो रहा?” देखें।';

  @override
  String get helpPlusQ => 'क्या Duosy Plus दोनों के लिए है?';

  @override
  String get helpPlusA =>
      'हाँ। एक सब्सक्रिप्शन आप दोनों के लिए है। जोड़ी टूटने पर Plus उसके पास रहता है जिसने खरीदा था।';

  @override
  String get helpConnectQ => 'हम कैसे जुड़ें?';

  @override
  String get helpConnectA =>
      'आप में से एक “अपने साथी को बुलाएँ” दबाकर 6 अक्षरों का कोड (या लिंक) भेजे। दूसरा “मेरे पास कोड है” दबाकर उसे लिखे। कोड मान्य होते ही आप जुड़ जाते हैं, कपल या पक्के दोस्त के रूप में, जो बुलाने वाले ने चुना हो। रिश्ते का प्रकार बाद में सेटिंग → रिश्ता में बदल सकते हैं।';

  @override
  String get helpStreakQ => 'स्ट्रीक में क्या गिना जाता है?';

  @override
  String get helpStreakA =>
      'कुछ भेजना, दिल वाला टैप या रोज़ के सवाल का जवाब। दिन तब गिना जाता है जब आप दोनों कुछ करें।';

  @override
  String get helpChangeQ => 'क्या मैं अपना साथी बदल सकता/सकती हूँ?';

  @override
  String get helpChangeA =>
      'प्राइवेसी और डेटा में जाकर जोड़ी तोड़ें, फिर किसी और को बुलाएँ।';

  @override
  String get helpTouch => 'संपर्क करें';

  @override
  String get helpReport => 'समस्या बताएँ';

  @override
  String get helpReportHint => 'बताएँ क्या गड़बड़ हुई';

  @override
  String get helpRate => 'Duosy को रेटिंग दें';

  @override
  String get helpRateHint => 'इससे हमें आगे बढ़ने में सच में मदद मिलती है';

  @override
  String get helpHeroTitle => 'हम कैसे मदद करें?';

  @override
  String get helpHeroBody =>
      'नीचे झटपट जवाब हैं, या हमें लिखें। हम हर संदेश पढ़ते हैं।';

  @override
  String get widgetHelpRefresh => 'मेरे विजेट अभी रीफ़्रेश करें';

  @override
  String get widgetHelpRefreshed => 'विजेट रीफ़्रेश हो गए';

  @override
  String get widgetHelpStuck =>
      'अब भी अटका है? विजेट हटाकर फिर से लगाएँ, या फ़ोन रीस्टार्ट करें। Duosy खोलने से विजेट हमेशा रीफ़्रेश होता है।';

  @override
  String get widgetHelpNote =>
      'कुछ फ़ोन बैटरी बचाने के लिए पीछे चल रहे ऐप रोक देते हैं, जिससे विजेट देर से अपडेट हो सकता है। ज़्यादातर फ़ोन में ये तरीके काम करते हैं:';

  @override
  String get chatHeads => 'चैट हेड';

  @override
  String get chatHeadsOff =>
      'संदेश दूसरे ऐप के ऊपर तैरते हैं, Messenger की तरह';

  @override
  String get chatHeadsOn =>
      'संदेश दूसरे ऐप के ऊपर तैरते हैं · चैट के लिए टैप करें';

  @override
  String get chatHeadsBlocked =>
      'Duosy के लिए बबल बंद हैं · “अनुमति दें” दबाएँ';

  @override
  String get chatHeadsAllow => 'अनुमति दें';

  @override
  String get bubbleNotPaired =>
      'पहले अपने साथी से जुड़ने के लिए Duosy खोलें 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'सेटिंग → बैटरी → बैकग्राउंड उपयोग सीमाएँ → “स्लीपिंग ऐप” से Duosy हटाएँ';

  @override
  String get widgetHelpXiaomiLock =>
      'हाल के ऐप में Duosy को देर तक दबाएँ → लॉक करें';

  @override
  String get widgetHelpHuaweiManual =>
      'सेटिंग → बैटरी → ऐप लॉन्च → Duosy → खुद मैनेज करें, तीनों चालू करें';

  @override
  String get widgetHelpPixel => 'Google Pixel और दूसरे';

  @override
  String get homeFindWidgets => 'विजेट आपको “मैं” टैब में मिलेंगे';

  @override
  String homeLatestFrom(String name) {
    return '$name की ओर से सबसे नया';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString भेजने बाकी · ऑनलाइन आते ही चले जाएँगे';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'आपकी फ़ोटो नहीं भेजी जा सकी',
      'note': 'आपका नोट नहीं भेजा जा सका',
      'doodle': 'आपका डूडल नहीं भेजा जा सका',
      'voice_message': 'आपका वॉइस मैसेज नहीं भेजा जा सका',
      'heart_tap': 'आपका दिल वाला टैप नहीं भेजा जा सका',
      'letter': 'आपकी चिट्ठी नहीं भेजी जा सकी',
      'surprise': 'आपका सरप्राइज़ नहीं भेजा जा सका',
      'answer': 'आपका जवाब नहीं भेजा जा सका',
      'snap': 'आपका स्नैप नहीं भेजा जा सका',
      'tap': 'आपका टैप नहीं भेजा जा सका',
      'other': 'आपका संदेश नहीं भेजा जा सका',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString चीज़ें नहीं भेजी जा सकीं';
  }

  @override
  String get homeMorning => 'सुप्रभात';

  @override
  String get homeHey => 'नमस्ते';

  @override
  String get homeEvening => 'शुभ संध्या';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name का मूड: $mood';
  }

  @override
  String homeReady(String name) {
    return '$name के साथ अच्छे दिन के लिए तैयार?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'खुश',
      'Loved': 'प्यार भरा',
      'Sleepy': 'नींद में',
      'Sick': 'बीमार',
      'Stressed': 'तनाव में',
      'Excited': 'उत्साहित',
      'Sad': 'उदास',
      'Busy': 'व्यस्त',
      'Calm': 'शांत',
      'Hungry': 'भूख लगी',
      'Cold': 'ठंड लग रही',
      'Tired': 'थकान',
      'other': 'खुश',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'स्ट्रीक';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन',
      one: 'दिन',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'पौधा';

  @override
  String get homePlantWilted => 'प्यार चाहिए';

  @override
  String get homePlantOf => '8 में से बढ़ा';

  @override
  String get homeCountdown => 'काउंटडाउन';

  @override
  String get homeNextUp => 'अगला';

  @override
  String get homeNextDate => 'अगली डेट';

  @override
  String get homeToday => 'आज';

  @override
  String get homeAddOne => 'जोड़ें';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन बाकी',
      one: 'दिन बाकी',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'आप और $name';
  }

  @override
  String get homeSendPhoto => 'फ़ोटो भेजें';

  @override
  String homeSendPhotoHint(String name) {
    return '$name की होम स्क्रीन पर पहुँचेगी';
  }

  @override
  String get homeAnswerToday => 'आज के सवाल का जवाब दें';

  @override
  String get homeNewQuestion => 'हर सुबह एक नया सवाल';

  @override
  String get homeSendTap => 'दिल वाला टैप भेजें';

  @override
  String get homeSendTapHint => 'एक हल्का सा कंपन जो कहे “याद आ रही है”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name को महसूस होगा $emoji';
  }

  @override
  String get homeProgress => 'आज की प्रगति';

  @override
  String get homeAllDone => 'सब हो गया 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString बाकी';
  }

  @override
  String homeNext(String title) {
    return 'अगला: $title';
  }

  @override
  String get homeRituals => 'आज के छोटे-छोटे काम';

  @override
  String get homeWidgetNudge =>
      'होम स्क्रीन पर Duosy विजेट लगाएँ ताकि कुछ भी न छूटे';

  @override
  String homeWaitingPhoto(String name) {
    return '$name की पहली फ़ोटो का इंतज़ार';
  }

  @override
  String get homeSendFirst => 'क्यों न पहले आप भेजें?';

  @override
  String get homeSecret => 'गुप्त चाहने वाला';

  @override
  String homeLatestSpoken(String name, String caption) {
    return '$name की ओर से सबसे नया। $caption। जवाब देने के लिए खोलें';
  }

  @override
  String get homeReply => 'जवाब दें';

  @override
  String homeTapSent(String label, String emoji) {
    return '“$label” भेजा $emoji';
  }

  @override
  String get homeHeartTap => 'दिल वाला टैप';

  @override
  String get homeLoveTap => 'प्यार वाला टैप';

  @override
  String homeThinkingOf(String name) {
    return '$name की याद आ रही है?';
  }

  @override
  String get homeTapHint => 'दिल दबाएँ, या एक छोटा सा संदेश भेजें';

  @override
  String homeTapSpoken(String name) {
    return '$name को याद वाला टैप भेजें';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'दिल',
      'thinking': 'तुम्हारा ख़याल',
      'miss': 'याद आ रही है',
      'hug': 'झप्पी',
      'kiss': 'किस',
      'proud': 'तुम पर गर्व है',
      'love': 'प्यार है तुमसे',
      'other': 'दिल',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name के मन में बस आप ही हैं',
      'miss': '$name को आपकी बहुत याद आ रही है',
      'hug': '$name ने आपको प्यार भरी झप्पी भेजी',
      'kiss': '$name ने आपको किस भेजा',
      'proud': '$name को आप पर बहुत गर्व है',
      'love': '$name को आपसे प्यार है',
      'other': '$name को आपकी याद आ रही है',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered =>
      'दोनों ने जवाब दिया — देखने के लिए टैप करें! 👀';

  @override
  String homeWaitingFor(String name) {
    return '$name का इंतज़ार है…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name ने जवाब दिया। अब आपकी बारी!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return '$name का जवाब देखने के लिए अपना जवाब दें';
  }

  @override
  String get homeQuestionOfDay => 'आज का सवाल';

  @override
  String get homeChat => 'चैट';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'चैट, $countString नहीं पढ़े';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name ने गुड नाइट कहा 💤';
  }

  @override
  String get homeGoodnight => 'गुड नाइट की रस्म';

  @override
  String get homeGoodnightHint => 'अपने दिन का सबसे अच्छा पल बताएँ';

  @override
  String homeLetterOpened(String name) {
    return '$name की एक चिट्ठी अभी खुली है';
  }

  @override
  String homeSurprise(String name) {
    return '$name ने आपको सरप्राइज़ भेजा';
  }

  @override
  String homeReason(String name) {
    return '$name की ओर से आज की वजह आ गई';
  }

  @override
  String get homeTapOpen => 'खोलने के लिए टैप करें';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'खोलने के लिए टैप करें · $countString और बाकी';
  }

  @override
  String get homeOnThisDay => 'आज ही के दिन';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString साल पहले',
      one: '1 साल पहले',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'अभी-अभी';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString मिनट पहले';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString घंटे पहले';
  }

  @override
  String get agoYesterday => 'कल';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString दिन पहले';
  }

  @override
  String get popupShow => 'इवेंट को अपनी स्क्रीन पर दिखाएँ';

  @override
  String get popupShowHint =>
      'ताकि हर इवेंट अपने समय पर खुद खुले, लॉक स्क्रीन पर भी। अनुमति देने के लिए टैप करें।';

  @override
  String get popupAlarms => 'अलार्म की अनुमति दें';

  @override
  String get popupAlarmsHint =>
      'ताकि इस फ़ोन पर आपके इवेंट ठीक समय पर खुलें और बजें। अनुमति देने के लिए टैप करें।';

  @override
  String get popupLater => 'आप इसे बाद में कैलेंडर से चालू कर सकते हैं';

  @override
  String get popupAlarmTitle => 'अलार्म बजने पर स्क्रीन पर देखें';

  @override
  String get popupMissTitle => 'कभी न चूकें';

  @override
  String get popupAlarmBody =>
      'फ़ोन लॉक होने पर भी यह स्क्रीन पर खुल सकता है, ताकि आप इसे बंद करें या थोड़ी देर बाद फिर बजने दें।';

  @override
  String get popupMissBody =>
      'समय होने पर Duosy इसे आपकी स्क्रीन पर खोल सकता है, दूसरे ऐप के ऊपर या लॉक फ़ोन पर भी। कोई आवाज़ नहीं।';

  @override
  String get popupOverlayStep =>
      'अब आपके फ़ोन की सेटिंग खुलेगी: Duosy ढूँढें, “दूसरे ऐप के ऊपर दिखाने की अनुमति” चालू करें, फिर वापस आएँ।';

  @override
  String get popupExactTitle => 'बिल्कुल समय पर';

  @override
  String get popupExactBody =>
      'ताकि आपके इवेंट ठीक उसी मिनट पर खुलें और बजें। अब आपके फ़ोन की सेटिंग खुलेगी: Duosy के लिए “अलार्म और रिमाइंडर सेट करने की अनुमति” चालू करें, फिर वापस आएँ।';

  @override
  String get popupOpenSettings => 'सेटिंग खोलें';

  @override
  String get popupNoSettings =>
      'सेटिंग नहीं खुल सकी। उसे खुद खोलें और ऐप में Duosy ढूँढें।';

  @override
  String get introBadge => 'कपल और बेस्टी विजेट';

  @override
  String get introHomeTitle => 'सीधे उनकी होम स्क्रीन पर';

  @override
  String get introHomeBody =>
      'फ़ोटो, नोट या डूडल भेजें जो सीधे उनके विजेट पर पहुँचे।';

  @override
  String get introTwoTitle => 'कपल और बेस्टी के लिए';

  @override
  String get introTwoBody =>
      'काउंटडाउन, स्ट्रीक, एक साझा पौधा और रोज़ के सवाल, दो लोगों के लिए बने।';

  @override
  String get introPrivateTitle => 'प्राइवेट, सिर्फ़ दो के लिए';

  @override
  String get introPrivateBody =>
      'न अजनबी, न पब्लिक प्रोफ़ाइल। सिर्फ़ आप और आपका साथी।';

  @override
  String get introSkip => 'छोड़ें';

  @override
  String get introStart => 'शुरू करें';

  @override
  String get introNext => 'आगे';

  @override
  String get introNewNote => 'नया नोट';

  @override
  String get introThinking => 'तुम्हारी याद\nआ रही है';

  @override
  String get introSent => 'भेजा गया';

  @override
  String get introCountdown => 'काउंटडाउन';

  @override
  String get introDaysToGo => 'दिन बाकी';

  @override
  String get introStreak => 'स्ट्रीक';

  @override
  String get introDaysRow => 'दिन लगातार';

  @override
  String get introPlant => 'हमारा पौधा';

  @override
  String get introWatered => 'आज पानी\nदिया';

  @override
  String get introQuestion => 'रोज़ का सवाल';

  @override
  String get introQuestionSample => 'आज किस बात पर मुस्कुराए?';

  @override
  String get emailTypeFirst =>
      'पहले अपना ईमेल लिखें, फिर “पासवर्ड भूल गए?” दबाएँ';

  @override
  String get emailResetSent =>
      'अगर इस ईमेल का अकाउंट है, तो लिंक भेज दिया गया है। स्पैम भी देखें।';

  @override
  String get commonBack => 'वापस';

  @override
  String get emailCreateTitle => 'अपना अकाउंट बनाएँ';

  @override
  String get emailSignInTitle => 'ईमेल से साइन इन करें';

  @override
  String get emailCreateHint =>
      'ईमेल की पुष्टि के लिए हम आपको एक लिंक भेजेंगे। आप अभी शुरू कर सकते हैं।';

  @override
  String get emailSignInHint =>
      'पहले Google से आए थे? वापस जाकर “Google से जारी रखें” दबाएँ।';

  @override
  String get emailEmail => 'ईमेल';

  @override
  String get emailPassword => 'पासवर्ड';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'कम से कम $countString अक्षर';
  }

  @override
  String get emailShow => 'दिखाएँ';

  @override
  String get emailHide => 'छिपाएँ';

  @override
  String get emailCreate => 'अकाउंट बनाएँ';

  @override
  String get emailSignIn => 'साइन इन करें';

  @override
  String get emailBusy =>
      'आपका अकाउंट तैयार हो रहा है। इसमें एक मिनट तक लग सकता है।';

  @override
  String get emailHave => 'अकाउंट है? साइन इन करें';

  @override
  String get emailNew => 'नए हैं? अकाउंट बनाएँ';

  @override
  String get emailForgot => 'पासवर्ड भूल गए?';

  @override
  String get welcomeAddGoogle => 'Google अकाउंट जोड़ें';

  @override
  String get welcomeAddGoogleBody =>
      'इस फ़ोन पर अभी कोई Google अकाउंट नहीं है। फ़ोन की सेटिंग में एक जोड़ें, फिर वापस आकर “Google से जारी रखें” दबाएँ।';

  @override
  String get welcomeAddAccount => 'अकाउंट जोड़ें';

  @override
  String get welcomeOpenSettings =>
      'सेटिंग › अकाउंट › अकाउंट जोड़ें › Google खोलें';

  @override
  String get welcomeTitle =>
      'आपका सबसे प्यारा इंसान,\nसीधे आपकी होम\nस्क्रीन पर';

  @override
  String get welcomeBody =>
      'फ़ोटो, नोट और डूडल भेजें जो कुछ ही सेकंड में उनके विजेट पर दिखें। कपल और पक्के दोस्तों के लिए।';

  @override
  String get welcomeGoogle => 'Google से जारी रखें';

  @override
  String get welcomeDemo =>
      'डेमो मोड: आपका अकाउंट इसी फ़ोन पर रहता है और एक नकली साथी आपसे जुड़ता है।';

  @override
  String get welcomeAgree => 'जारी रखने का मतलब है आपकी सहमति: ';

  @override
  String get welcomeTerms => 'शर्तें';

  @override
  String get welcomeAnd => ' और ';

  @override
  String get welcomePrivacy => 'प्राइवेसी पॉलिसी';

  @override
  String get welcomeAge => '। सिर्फ़ 18+ के लिए।';

  @override
  String get welcomeEmail => 'ईमेल से साइन इन या साइन अप करें';

  @override
  String get welcomeMissYou => 'याद आ रही है!';

  @override
  String get profileName => 'आपका नाम';

  @override
  String get profileHint => 'जैसे रिया';

  @override
  String get profileSave => 'सेव करें';

  @override
  String get profileTitle => 'आपका साथी आपको क्या कहकर बुलाए?';

  @override
  String get profileShows => 'यह उनके विजेट पर दिखता है।';

  @override
  String get profileContinue => 'जारी रखें';

  @override
  String get profileDelete => 'अकाउंट मिटाएँ';

  @override
  String get profilePhoto => 'फ़ोटो बदलें';

  @override
  String get profileTapPhoto => 'बदलने के लिए फ़ोटो पर टैप करें';

  @override
  String get profileAge =>
      'मैं पुष्टि करता/करती हूँ कि मेरी उम्र 18 या उससे ज़्यादा है';

  @override
  String connectedTitle(String name) {
    return 'आप और $name जुड़ गए हैं!';
  }

  @override
  String get connectedBody =>
      'अब Duosy विजेट लगाएँ ताकि उनकी फ़ोटो सीधे आपकी होम स्क्रीन पर आएँ।';

  @override
  String get connectedSetUp => 'मेरा विजेट लगाएँ';

  @override
  String askNotifyTitle(String name) {
    return 'जानें कब $name को आपकी याद आ रही है';
  }

  @override
  String askNotifyBody(String name) {
    return 'हम सिर्फ़ $name से जुड़ी बातों की सूचना देते हैं: नई फ़ोटो, दिल वाले टैप, सवालों के जवाब और आपका पौधा। इसे कभी भी बदल सकते हैं।';
  }

  @override
  String get askNotifyOn => 'नोटिफ़िकेशन चालू करें';

  @override
  String get commonNotNow => 'अभी नहीं';

  @override
  String get askNotifySample => 'नई फ़ोटो 📸';

  @override
  String get pairWho => 'आप किससे जुड़ रहे हैं?';

  @override
  String get pairWhoHint =>
      'Duosy सिर्फ़ दो लोगों के लिए है। इसे बाद में बदल सकते हैं।';

  @override
  String get pairPartner => 'मेरा पार्टनर';

  @override
  String get pairPartnerHint => 'कपल मोड — प्यार भरे नोट, चटपटे सवाल, सालगिरह';

  @override
  String get pairFriend => 'मेरा पक्का दोस्त';

  @override
  String get pairFriendHint =>
      'दोस्त मोड — आपस के मज़ाक, BFF सवाल, घूमना-फिरना';

  @override
  String pairSaveMemories(String name) {
    return '$name के साथ अपनी यादें बचा लें';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'ये $date के बाद मिट जाएँगी। उससे पहले अपनी फ़ोटो और जवाब एक्सपोर्ट कर लें।';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'ये $date के बाद मिट जाएँगी। उससे पहले अपनी फ़ोटो और जवाब एक्सपोर्ट कर लें, या सब कुछ वापस पाने के लिए $name से फिर जुड़ें।';
  }

  @override
  String get pairExport => 'यादें एक्सपोर्ट करें';

  @override
  String get pairTheyAre => 'ये मेरे… (ज़रूरी नहीं)';

  @override
  String get pairHow =>
      'आप में से एक कोड भेजे, दूसरा उसे लिखे। बस, आप जुड़ गए।';

  @override
  String get pairInvite => 'अपने साथी को बुलाएँ';

  @override
  String get pairHaveCode => 'मेरे पास कोड है';

  @override
  String pairInviteYour(String label) {
    return 'बुलाएँ: $label';
  }

  @override
  String get pairInviteHint =>
      'उन्हें यह कोड (या लिंक) भेजें। Duosy में इसे लिखते ही आप जुड़ जाएँगे।';

  @override
  String get pairInviteFailed => 'आपका कोड नहीं बन सका';

  @override
  String get commonTryAgain => 'फिर कोशिश करें';

  @override
  String get pairYourCode => 'आपका कोड';

  @override
  String pairCodeSpoken(String code) {
    return 'बुलावे का कोड $code';
  }

  @override
  String get pairCodeCopied => 'कोड कॉपी हो गया';

  @override
  String get pairCopyCode => 'कोड कॉपी करें';

  @override
  String get pairNewCode => 'नया कोड लें';

  @override
  String get pairShareLink => 'बुलावे का लिंक शेयर करें';

  @override
  String pairShareText(String link, String code) {
    return 'Duosy पर मुझसे जुड़ो 👋 ताकि हम एक-दूसरे की होम स्क्रीन पर चीज़ें भेज सकें: $link (कोड $code)';
  }

  @override
  String get pairWaiting => 'उनके जुड़ने का इंतज़ार…';

  @override
  String get pairDemoJoin => 'डेमो मोड: कुछ सेकंड में एक नकली साथी जुड़ेगा।';

  @override
  String get pairEnterCode => 'उनका कोड लिखें';

  @override
  String get pairDemoCode =>
      'डेमो मोड: कोई भी 6 अक्षर आपको एक नकली साथी से जोड़ देंगे।';

  @override
  String get pairFindCode =>
      'यह उनके Duosy ऐप में “अपने साथी को बुलाएँ” में मिलेगा।';

  @override
  String get pairInviteCode => 'बुलावे का कोड';

  @override
  String get pairConnect => 'जुड़ें';

  @override
  String get pairExpired => 'इस कोड का समय खत्म हो गया है';

  @override
  String get pairExpiresMinute => 'एक मिनट में खत्म होगा';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString मिनट में खत्म होगा';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString घंटे में खत्म होगा';
  }

  @override
  String tutorialSpoken(String name) {
    return 'फ़ोन की होम स्क्रीन, जिसमें Duosy विजेट पर $name की फ़ोटो है';
  }

  @override
  String get tutorialSentPhoto => 'ने फ़ोटो भेजी';

  @override
  String get tutorialNow => 'अभी';

  @override
  String get tutorialPutBefore => 'रखें ';

  @override
  String get tutorialPutAfter => ' को अपनी होम स्क्रीन पर';

  @override
  String get tutorialSetBefore => 'सब तैयार! ';

  @override
  String get tutorialSetAfter => ' आपकी होम स्क्रीन पर है';

  @override
  String get tutorialSetBody =>
      'अब उनका भेजा सब कुछ वहीं दिखेगा, ऐप खोलने की ज़रूरत नहीं।';

  @override
  String get tutorialPutBody =>
      'विजेट ही Duosy का दिल है। उनका भेजा सब कुछ तुरंत यहाँ दिखता है।';

  @override
  String get tutorialOrPlace => 'या खुद लगाएँ';

  @override
  String get tutorialHow => 'कैसे लगाएँ';

  @override
  String get tutorialBigger => 'बड़ी फ़ोटो चाहिए?';

  @override
  String get tutorialBiggerHint =>
      'विजेट को देर तक दबाएँ और उसके किनारे खींचें।';

  @override
  String get tutorialAdd => 'होम स्क्रीन पर लगाएँ';

  @override
  String get commonDone => 'हो गया';

  @override
  String get tutorialLater => 'बाद में करूँगा/करूँगी';

  @override
  String get stepHold => 'दबाए रखें';

  @override
  String get stepHoldHint => 'होम स्क्रीन की खाली जगह';

  @override
  String get stepFind => 'ढूँढें';

  @override
  String get stepFindHint => 'विजेट में “Duosy”';

  @override
  String get stepDrop => 'छोड़ें';

  @override
  String get stepDropHint => 'फ़ोटो विजेट सही जगह पर';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'देखने के बाद',
      'day': '24 घंटे',
      'week': '7 दिन',
      'month': '1 महीना',
      'year': '1 साल',
      'other': 'कभी नहीं',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'देखा',
      'day': '24 घं',
      'week': '7 दिन',
      'month': '1 मही',
      'year': '1 साल',
      'other': 'बंद',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'देखने के बाद',
      'day': '24 घंटे',
      'week': '7 दिन',
      'month': '1 महीना',
      'year': '1 साल',
      'other': 'बंद',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (डिफ़ॉल्ट)';
  }

  @override
  String get chatYou => 'आप';

  @override
  String get chatTtlTitle => 'गायब होने वाले संदेश';

  @override
  String get chatTtlFirst =>
      'नए संदेश भेजने के इतने समय बाद मिट जाते हैं, आप दोनों के लिए। एक बार सेट करने पर सिर्फ़ आप इसे बदल सकते हैं।';

  @override
  String get chatTtlMine =>
      'नए संदेश भेजने के इतने समय बाद मिट जाते हैं, आप दोनों के लिए। इसे सिर्फ़ आप बदल सकते हैं।';

  @override
  String chatTtlTheirs(String name) {
    return 'यह $name ने सेट किया है, इसलिए सिर्फ़ $name इसे बदल सकते हैं। $name से माँगने के लिए कोई एक चुनें।';
  }

  @override
  String get chatTtlViewedHint =>
      'देखने के बाद: देख लेने और चैट बंद होने पर मिट जाता है।';

  @override
  String chatTtlAsked(String name) {
    return '$name से पूछा गया। $name के मानते ही बदल जाएगा।';
  }

  @override
  String get chatSendPhoto => 'फ़ोटो भेजें';

  @override
  String chatSendPhotoHint(String name) {
    return 'यह $name के साथ आपकी चैट में दिखेगी।';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$limit में से $countString बार खुला',
      one: '$limit में से एक बार खुला',
      zero: '$limit में से अभी एक बार भी नहीं खुला',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'यह स्नैप अब नहीं है';

  @override
  String get chatPhotoLocked => 'आप यह फ़ोटो देख चुके हैं। यह लॉक है 🔒';

  @override
  String get chatSavedPhotos => 'आपकी फ़ोटो में सेव हुई';

  @override
  String get chatMicOff => 'वॉइस मैसेज भेजने के लिए माइक्रोफ़ोन चालू करें';

  @override
  String get chatRecordFailed => 'रिकॉर्डिंग शुरू नहीं हो सकी';

  @override
  String get chatHoldLonger => 'रिकॉर्ड करने के लिए थोड़ा और दबाए रखें';

  @override
  String get chatSavedToast => 'सेव हुआ। यह संदेश नहीं मिटेगा';

  @override
  String chatUnsaved(String what) {
    return 'सेव हटाया। $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'यह $label में मिट जाएगा';
  }

  @override
  String get chatGoesSeen => 'देखते ही यह मिट जाएगा';

  @override
  String get chatStays => 'आपके मिटाने तक यह रहेगा';

  @override
  String chatDownloadNote(String name) {
    return 'फ़ोटो डाउनलोड करने पर $name को पता चलेगा';
  }

  @override
  String get chatReply => 'जवाब दें';

  @override
  String get chatCopy => 'कॉपी करें';

  @override
  String get chatDownload => 'डाउनलोड करें';

  @override
  String get chatSave => 'सेव करें';

  @override
  String get chatUnsave => 'सेव हटाएँ';

  @override
  String get chatDelete => 'मिटाएँ';

  @override
  String get chatCopied => 'कॉपी हुआ';

  @override
  String get chatMoreReactions => 'और रिएक्शन';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString संदेश मिटाएँ?';
  }

  @override
  String get chatRemoveLine => 'यह लाइन हटाएँ?';

  @override
  String get chatDeleteOne => 'यह संदेश मिटाएँ?';

  @override
  String get chatRemoveForMe => 'मेरे लिए हटाएँ';

  @override
  String get chatDeleteForMe => 'मेरे लिए मिटाएँ';

  @override
  String chatStillHasMany(String name) {
    return '$name के पास ये अब भी रहेंगे';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name के पास यह अब भी रहेगा';
  }

  @override
  String get chatDeleteBoth => 'हम दोनों के लिए मिटाएँ';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString संदेश आपके लिए मिटाए गए';
  }

  @override
  String get chatDeletedOne => 'आपके लिए मिटाया गया';

  @override
  String get chatUndo => 'वापस लाएँ';

  @override
  String get chatStopChoosing => 'चुनना बंद करें';

  @override
  String get chatDeleteMessages => 'संदेश मिटाएँ';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'मिटाएँ ($countString)';
  }

  @override
  String get chatTyping => 'लिख रहे हैं…';

  @override
  String get chatJustTwo => 'बस आप दोनों';

  @override
  String get chatAudioCall => 'ऑडियो कॉल';

  @override
  String get chatOpenInDuosy => 'Duosy में खोलें';

  @override
  String get chatReplyingSelf => 'खुद को जवाब';

  @override
  String chatReplyingTo(String name) {
    return '$name को जवाब';
  }

  @override
  String chatMessageHint(String name) {
    return '$name को लिखें';
  }

  @override
  String get chatRecordVoice => 'वॉइस मैसेज रिकॉर्ड करें';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'स्नैप',
      'other': 'फ़ोटो',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'आपने अपने $what का स्क्रीनशॉट लिया',
      'mineTheirs': 'आपने $name के $what का स्क्रीनशॉट लिया',
      'theirsOwn': '$name ने अपने $what का स्क्रीनशॉट लिया',
      'other': '$name ने आपके $what का स्क्रीनशॉट लिया',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'आपने अपने $what को रिकॉर्ड किया',
      'mineTheirs': 'आपने $name के $what को रिकॉर्ड किया',
      'theirsOwn': '$name ने अपने $what को रिकॉर्ड किया',
      'other': '$name ने आपके $what को रिकॉर्ड किया',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'आपने अपनी फ़ोटो सेव की',
      'mineTheirs': 'आपने $name की फ़ोटो सेव की',
      'theirsOwn': '$name ने अपनी फ़ोटो सेव की',
      'other': '$name ने आपकी फ़ोटो सेव की',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'आपने स्क्रीनशॉट लिया',
      'recording': 'आपने स्क्रीन रिकॉर्ड की',
      'saved': 'आपने एक फ़ोटो सेव की',
      'ttlOff': 'आपने अपने-आप मिटना बंद किया',
      'ttlAskOff': 'आपने अपने-आप मिटना बंद करने को कहा',
      'other': 'आपने अपने-आप मिटना वैसा ही रखा',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name ने स्क्रीनशॉट लिया',
      'recording': '$name ने स्क्रीन रिकॉर्ड की',
      'saved': '$name ने एक फ़ोटो सेव की',
      'ttlOff': '$name ने अपने-आप मिटना बंद किया',
      'ttlAskOff': '$name ने अपने-आप मिटना बंद करने को कहा',
      'other': '$name ने अपने-आप मिटना वैसा ही रखा',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'आपने अपने-आप मिटना सेट किया: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name ने अपने-आप मिटना सेट किया: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'आपने अपने-आप मिटना माँगा: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name ने अपने-आप मिटना माँगा: $choice';
  }

  @override
  String get chatCallNotConnected => 'कॉल नहीं लगी';

  @override
  String get chatCallNoAnswer => 'कॉल · जवाब नहीं मिला';

  @override
  String get chatCallMissed => 'मिस्ड कॉल';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name ने कॉल काट दी';
  }

  @override
  String get chatCallYouDeclined => 'आपने कॉल काट दी';

  @override
  String chatCallYou(String length) {
    return 'आपने कॉल की · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name ने कॉल की · $length';
  }

  @override
  String get chatUpdateApp => 'इसे देखने के लिए ऐप अपडेट करें';

  @override
  String get chatCallAgain => 'फिर कॉल करें';

  @override
  String get chatCallBack => 'वापस कॉल करें';

  @override
  String get chatView => 'देखें';

  @override
  String get chatTtlChanged => '✓ बदल गया';

  @override
  String chatTtlTheyKept(String name) {
    return '$name ने वैसा ही रखा';
  }

  @override
  String get chatTtlYouKept => 'आपने वैसा ही रखा';

  @override
  String chatTtlTheyOff(String name) {
    return '$name ने बंद किया';
  }

  @override
  String get chatTtlYouOff => 'आपने बंद किया';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name ने $choice चुना';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'आपने $choice चुना';
  }

  @override
  String get chatTtlReplaced => 'बदल दिया गया';

  @override
  String get chatDecline => 'मना करें';

  @override
  String get chatAccept => 'मान लें';

  @override
  String chatWaitingFor(String name) {
    return '$name का इंतज़ार है';
  }

  @override
  String get chatNotChanged => 'नहीं बदला';

  @override
  String get chatSnap => 'स्नैप';

  @override
  String get chatPhoto => 'फ़ोटो';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बार और देख सकते हैं',
      one: '1 बार और देख सकते हैं',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'भेजा जा रहा है…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बार',
      two: 'दो बार',
      one: 'एक बार',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'पहुँच गया';

  @override
  String chatDeliveredOpens(String times) {
    return 'पहुँच गया · $times खुलेगा';
  }

  @override
  String get chatOpened => 'खोला गया';

  @override
  String get chatSeenLocked => 'देखा · लॉक';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return '$seen/$limit बार देखा · लॉक';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return '$seen/$limit बार देखा · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit देखा · $left';
  }

  @override
  String get chatTapDownload => 'डाउनलोड के लिए टैप करें';

  @override
  String get chatDownloadsOnline => 'ऑनलाइन आने पर डाउनलोड होगा';

  @override
  String chatLoadingPct(String percent) {
    return 'लोड हो रहा है… $percent%';
  }

  @override
  String get chatLoading => 'लोड हो रहा है…';

  @override
  String get chatTapView => 'देखने के लिए टैप करें';

  @override
  String get chatTapViewPhoto => 'फ़ोटो देखने के लिए टैप करें';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString फ़ोटो नहीं गईं · फिर भेजने के लिए टैप करें',
      one: '1 फ़ोटो नहीं गई · फिर भेजने के लिए टैप करें',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'इंटरनेट का इंतज़ार';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString फ़ोटो भेजी जा रही हैं…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return '$total में से $number भेजी जा रही है…';
  }

  @override
  String get chatRemove => 'हटाएँ';

  @override
  String get chatStopSending => 'भेजना रोकें';

  @override
  String chatTapRetry(String error) {
    return '$error · फिर कोशिश के लिए टैप करें';
  }

  @override
  String get chatWaiting => 'इंतज़ार…';

  @override
  String chatPreparing(String percent) {
    return 'तैयार हो रहा है… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'भेजा जा रहा है… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 आवाज़ · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 फ़ोटो',
      'voice': '🎤 वॉइस मैसेज',
      'other': '🎥 स्नैप',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 संदेश मिटाया गया';

  @override
  String get chatSaved => 'सेव है';

  @override
  String get chatSeen => 'देखा';

  @override
  String chatTtlTip(String label) {
    return 'गायब होने वाले संदेश: $label';
  }

  @override
  String get chatCancelReply => 'जवाब रद्द करें';

  @override
  String get chatSendSnapTip => 'गायब होने वाला स्नैप भेजें';

  @override
  String callLengthSec(String s) {
    return '$s सेकंड';
  }

  @override
  String callLengthMin(String m) {
    return '$m मिनट';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m मिनट $s सेकंड';
  }

  @override
  String callLengthHr(String h) {
    return '$h घंटे';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h घंटे $m मिनट';
  }

  @override
  String get chatSaveToPhone => 'फ़ोन में सेव करें';

  @override
  String get chatKept => 'संदेश रखे जाते हैं। गायब करने के लिए टैप करें।';

  @override
  String get chatGoViewed => 'देख लेने और चैट बंद होने पर संदेश मिट जाते हैं।';

  @override
  String chatGoAfter(String label) {
    return 'संदेश $label बाद मिट जाते हैं।';
  }

  @override
  String get chatStarterHeyCouple => 'सुनो ना 💜';

  @override
  String get chatStarterThinking => 'तुम्हारी याद आ रही है 🥰';

  @override
  String get chatStarterDay => 'दिन कैसा जा रहा है?';

  @override
  String get chatStarterHeyFriend => 'और बताओ 👋';

  @override
  String get chatStarterGuess => 'सोचो क्या हुआ 😄';

  @override
  String chatSayHi(String name) {
    return '$name को हाय कहें';
  }

  @override
  String get chatOnlyTwo => 'बस आप दोनों। यह चैट कोई और नहीं देख सकता।';

  @override
  String get chatNewest => 'सबसे नए संदेश';

  @override
  String get snapNoCamera => 'इस फ़ोन में कैमरा नहीं है';

  @override
  String get snapAllowCamera =>
      'स्नैप भेजने के लिए सेटिंग में कैमरे की अनुमति दें';

  @override
  String get snapAllowMic =>
      'स्नैप भेजने के लिए सेटिंग में माइक्रोफ़ोन की अनुमति दें';

  @override
  String get snapCameraFailed => 'कैमरा शुरू नहीं हो सका';

  @override
  String get snapTapStart =>
      'शुरू करने के लिए टैप करें, रोकने के लिए फिर टैप करें';

  @override
  String get commonOpenSettings => 'सेटिंग खोलें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String snapSeconds(String seconds) {
    return '$seconds सेकंड का स्नैप';
  }

  @override
  String get snapStop => 'रिकॉर्डिंग रोकें';

  @override
  String get snapStart => 'रिकॉर्डिंग शुरू करें';

  @override
  String get snapSwitch => 'कैमरा बदलें';

  @override
  String get snapTapStop => 'रोकने के लिए टैप करें';

  @override
  String snapTapRecord(String seconds) {
    return 'रिकॉर्ड के लिए टैप करें, $seconds सेकंड तक';
  }

  @override
  String get photoCamera => 'कैमरा';

  @override
  String get photoGallery => 'गैलरी';

  @override
  String get photoStaysHint => 'यह दूसरे संदेशों की तरह चैट में रहती है।';

  @override
  String photoViewsHint(String name, String times) {
    return '$name इसे $times खोल सकते हैं, फिर यह लॉक हो जाती है। इसे सेव नहीं किया जा सकता, और स्क्रीनशॉट लेने पर आपको पता चलेगा।';
  }

  @override
  String get photoNoLimit => 'कोई सीमा नहीं';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बार',
      one: 'बार',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return '$times देखें';
  }

  @override
  String get photoSend => 'फ़ोटो भेजें';

  @override
  String get snapSendTitle => 'स्नैप भेजें';

  @override
  String snapSendHint(String name, String times) {
    return '$name इसे $times देख सकते हैं, फिर यह मिट जाता है। इसे सेव नहीं किया जा सकता, और स्क्रीनशॉट लेने पर आपको पता चलेगा।';
  }

  @override
  String get snapSend => 'स्नैप भेजें';

  @override
  String get snapOpenFailed => 'यह नहीं खुल सका। फिर कोशिश करें।';

  @override
  String snapFrom(String name) {
    return '🎥 $name का स्नैप';
  }

  @override
  String photoFrom(String name) {
    return '📷 $name की फ़ोटो';
  }

  @override
  String get snapLast => 'आख़िरी बार, फिर यह मिट जाएगा';

  @override
  String get photoLast => 'आख़िरी बार, फिर यह लॉक हो जाएगी 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इसके बाद $countString बार और देख सकते हैं',
      one: 'इसके बाद 1 बार और देख सकते हैं',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · बंद करने के लिए टैप करें';
  }

  @override
  String get voiceCancel => 'रिकॉर्डिंग रद्द करें';

  @override
  String get voiceSend => 'वॉइस मैसेज भेजें';

  @override
  String get voiceFailed => 'यह वॉइस मैसेज नहीं चल सका';

  @override
  String get voicePause => 'रोकें';

  @override
  String get voicePlay => 'वॉइस मैसेज चलाएँ';

  @override
  String voiceSpeed(String speed) {
    return 'चलाने की गति $speed';
  }

  @override
  String get cameraOffTitle => 'Duosy के लिए कैमरा बंद है';

  @override
  String get cameraOffBody =>
      'फ़ोटो लेने के लिए सेटिंग में Duosy का कैमरा चालू करें।';

  @override
  String reactedOne(String name, String emoji) {
    return '$name ने $emoji रिएक्ट किया';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name ने भी $emoji रिएक्ट किया';
  }

  @override
  String reactRemove(String emoji) {
    return 'रिएक्शन $emoji हटाएँ';
  }

  @override
  String reactWith(String emoji) {
    return '$emoji रिएक्ट करें';
  }

  @override
  String get replyLove => 'बहुत प्यारा 😍';

  @override
  String get replyMissFriend => 'याद आ रही है 🤗';

  @override
  String get replyMissCouple => 'याद आ रही है 💕';

  @override
  String get replyHaha => 'हाहा 😂';

  @override
  String get replyCallMe => 'कॉल करो? 📞';

  @override
  String get replyAww => 'अरे वाह 🥺';

  @override
  String get replySame => 'मैं भी! ✨';

  @override
  String get sendQueued =>
      'इंटरनेट नहीं है। ऑनलाइन आते ही अपने-आप चला जाएगा 📶';

  @override
  String replySent(String name, String emoji) {
    return '$name को भेजा $emoji';
  }

  @override
  String get replyFromSecret => 'एक गुप्त चाहने वाले की ओर से 🕵️';

  @override
  String replyFrom(String name) {
    return '$name की ओर से';
  }

  @override
  String get replyNothing => 'अभी कुछ नहीं';

  @override
  String get replyNothingHint =>
      'जब वे कुछ भेजेंगे, वह यहाँ और आपके विजेट पर दिखेगा।';

  @override
  String get replyQuick => 'झटपट जवाब';

  @override
  String get replyHeart => 'दिल भेजें';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'दोस्त',
      'Love': 'प्यार',
      'Fun': 'मस्ती',
      'Cozy': 'सुकून',
      'other': 'मौसमी',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'दूसरी फ़ोटो';

  @override
  String get sendAnotherHint => 'स्टिकर और कैप्शन वैसे ही रहेंगे।';

  @override
  String get sendLocationBuild =>
      'इस बिल्ड में लोकेशन तैयार नहीं है — ऐप बंद करके फिर चलाएँ।';

  @override
  String sendLocationOpenFailed(String error) {
    return 'कैमरा या लोकेशन नहीं खुल सका ($error)।';
  }

  @override
  String get sendLocationNotFound => 'आपकी लोकेशन नहीं मिली। फिर कोशिश करें।';

  @override
  String get sendAnonymous =>
      'गुप्त रूप से भेजा 🕵️ जब मन हो, यादें में जाकर बता दें';

  @override
  String sendDone(String name, String emoji) {
    return '$name के विजेट पर भेजा $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'आज आपने $countString भेजे हैं';
  }

  @override
  String sendLimitAd(String number) {
    return 'Duosy Plus के साथ जितना चाहें भेजें — आप दोनों के लिए। या आज +$number और के लिए एक छोटा विज्ञापन देखें।';
  }

  @override
  String get sendLimitTomorrow =>
      'Duosy Plus के साथ जितना चाहें भेजें — आप दोनों के लिए। या कल और भेजें।';

  @override
  String sendWatchAd(String number) {
    return '+$number के लिए विज्ञापन देखें';
  }

  @override
  String sendUnlocked(String number) {
    return 'आज के लिए +$number और मिल गए';
  }

  @override
  String get sendSaveMemories => 'यादों में भी सेव करें';

  @override
  String get sendSecret => 'गुप्त चाहने वाले बनकर भेजें 🕵️';

  @override
  String sendSecretHint(String name) {
    return 'जब तक आप न बताएँ, $name को नहीं पता चलेगा कि यह आपने भेजा';
  }

  @override
  String sendToWidget(String name) {
    return '$name के विजेट पर भेजें';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'आज $total में से $left बाकी';
  }

  @override
  String get sendNote => 'नोट';

  @override
  String get sendDoodle => 'डूडल';

  @override
  String get sendLocation => 'लोकेशन';

  @override
  String get sendPhotoHint =>
      'साइज़ के लिए पिंच करें, हिलाने के लिए खींचें, फ़िट करने के लिए दो बार टैप करें';

  @override
  String get sendStickerHint =>
      'स्टिकर खींचकर हिलाएँ, पिंच से साइज़ बदलें, हटाने के लिए देर तक दबाएँ';

  @override
  String get sendShareMoment => 'एक पल शेयर करें';

  @override
  String get sendRotate => 'घुमाएँ';

  @override
  String get sendAddSticker => 'स्टिकर लगाएँ';

  @override
  String get sendOtherPhoto => 'दूसरी फ़ोटो चुनें';

  @override
  String get sendPenSize => 'पेन का साइज़';

  @override
  String get sendEraser => 'इरेज़र';

  @override
  String get sendDrawOver => 'फ़ोटो पर बनाएँ';

  @override
  String get sendRemovePhoto => 'फ़ोटो हटाएँ';

  @override
  String get sendWhere => 'दिखाएँ आप कहाँ हैं';

  @override
  String get sendWhereHint =>
      'एक फ़ोटो लें — हम उस पर आपकी जगह और समय लिख देंगे।';

  @override
  String get sendOpenCamera => 'कैमरा खोलें';

  @override
  String get sendUpdateLocation => 'लोकेशन अपडेट करें';

  @override
  String get sendRetake => 'फिर से फ़ोटो लें';

  @override
  String get sendFinding => 'आपकी लोकेशन ढूँढी जा रही है…';

  @override
  String get sendNoLocation => 'लोकेशन नहीं मिली';

  @override
  String get sendHere => 'अभी यहाँ';

  @override
  String get sendPenColour => 'पेन का रंग';

  @override
  String get sendCaption => 'कैप्शन लिखें';

  @override
  String get sendWriteSweet => 'कुछ प्यारा सा लिखें…';

  @override
  String sendBackground(String name) {
    return 'बैकग्राउंड $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'गोल',
      'serif': 'सेरिफ़',
      'other': 'मोनो',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'यादें';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'फ़ोटो',
      'note': 'नोट',
      'doodle': 'डूडल',
      'location': 'लोकेशन',
      'other': 'याद',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'हाहा, बहुत पसंद आया 😂';

  @override
  String get memStart => 'आपकी यादों की किताब यहाँ से शुरू होती है';

  @override
  String get memStartBody =>
      'आप दोनों का भेजा सब कुछ महीने-दर-महीने यहाँ सेव होता है।';

  @override
  String get memSend => 'कुछ भेजें';

  @override
  String get memAdmirer => 'एक गुप्त चाहने वाला 🕵️';

  @override
  String get commonShare => 'शेयर करें';

  @override
  String get memTakeBack => 'वापस लें';

  @override
  String get memTakeBackTitle => 'इसे वापस लें?';

  @override
  String memTakeBackBody(String name) {
    return 'यह आप दोनों के लिए और $name के विजेट से मिट जाएगा।';
  }

  @override
  String get memTakenBack => 'वापस ले लिया';

  @override
  String get memNotFound => 'नहीं मिला';

  @override
  String get memYouRevealed => 'आपने खुद को ज़ाहिर कर दिया 💘';

  @override
  String memAdmirerWas(String name) {
    return 'आपका गुप्त चाहने वाला: $name 💘';
  }

  @override
  String get memGuess => 'एक गुप्त चाहने वाले की ओर से… कोई अंदाज़ा? 👀';

  @override
  String get memSentSecret => 'गुप्त रूप से भेजा · बताएँ कि यह आप थे';

  @override
  String get memRevealTitle => 'खुद को ज़ाहिर करें?';

  @override
  String memRevealBody(String name) {
    return '$name को पता चल जाएगा कि यह आपने भेजा था।';
  }

  @override
  String get memReveal => 'ज़ाहिर करें';

  @override
  String get memRevealed => 'ज़ाहिर कर दिया! 💘';

  @override
  String get calTitle => 'हमारा कैलेंडर';

  @override
  String get commonAdd => 'जोड़ें';

  @override
  String get calComingUp => 'आने वाला';

  @override
  String get calTodayBang => 'आज!';

  @override
  String get calNothing => 'कुछ तय नहीं';

  @override
  String get calNothingHint => 'साथ में कुछ तय करने के लिए टैप करें 💫';

  @override
  String get calPlanSomething => 'कुछ तय करें';

  @override
  String get calPrevMonth => 'पिछला महीना';

  @override
  String get calNextMonth => 'अगला महीना';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString इवेंट',
      one: '1 इवेंट',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$name के लिए $time';
  }

  @override
  String get calDeleteTitle => 'इसे मिटाएँ?';

  @override
  String calDeleteBody(String title) {
    return '“$title” आप दोनों के लिए हट जाएगा।';
  }

  @override
  String calUntilIn(String date) {
    return '$date तक';
  }

  @override
  String get calAllDay => 'पूरे दिन';

  @override
  String get calAllDayIn => 'पूरे दिन';

  @override
  String get calEveryYearIn => 'हर साल';

  @override
  String get calOnlineIn => 'ऑनलाइन';

  @override
  String get calInPersonIn => 'मिलकर';

  @override
  String calDaysShort(String days) {
    return '$days दिन';
  }

  @override
  String calDeleteNamed(String title) {
    return '$title मिटाएँ';
  }

  @override
  String get unitMin => 'मिनट';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'घंटे',
      one: 'घंटा',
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
      other: 'दिन',
      one: 'दिन',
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
      other: 'हफ़्ते',
      one: 'हफ़्ता',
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
      other: '$countString मिनट',
      one: '1 मिनट',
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
      other: '$countString घंटे',
      one: '1 घंटा',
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
      other: '$countString हफ़्ते',
      one: '1 हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'ठीक समय पर';

  @override
  String get remindOnDay => 'उसी दिन';

  @override
  String get remindAtTimeIn => 'ठीक समय पर';

  @override
  String get remindOnDayIn => 'उसी दिन';

  @override
  String remindBefore(String span) {
    return '$span पहले';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन पहले $time बजे',
      one: 'एक दिन पहले $time बजे',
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
      other: '$countString दिन पहले $time बजे',
      one: 'एक दिन पहले $time बजे',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when, $clock बजे';
  }

  @override
  String get remindTitle => 'हमें पहले याद दिलाएँ';

  @override
  String remindNow(String when, String again) {
    return 'अभी: $when, और फिर $again।';
  }

  @override
  String remindBoth(String again) {
    return 'आप दोनों को सूचना मिलेगी, और फिर $again।';
  }

  @override
  String get remindCustom => 'अपना समय';

  @override
  String remindWholeDays(String when) {
    return 'पूरे दिन के रिमाइंडर पूरे दिनों में होते हैं: $when';
  }

  @override
  String get calPickEmoji => 'इमोजी चुनें';

  @override
  String get calPickEmojiHint => 'यह कैलेंडर और काउंटडाउन पर दिखता है';

  @override
  String get calPlanWhat => 'क्या प्लान है?';

  @override
  String get calChangeEmoji => 'इमोजी बदलें';

  @override
  String get calPlaceOnline => 'कॉल का लिंक या ऐप (ज़रूरी नहीं)';

  @override
  String get calPlace => 'कहाँ (ज़रूरी नहीं)';

  @override
  String get calSetNotes => 'नोट';

  @override
  String get calSetYearly => 'हर साल';

  @override
  String get calSetCountdown => 'काउंटडाउन';

  @override
  String get calMoreDate => 'नोट, दोहराव, काउंटडाउन';

  @override
  String get calMoreAll => 'जगह, नोट, दोहराव, काउंटडाउन';

  @override
  String get calNameFirst => 'पहले इसे नाम दें';

  @override
  String get calHintDate => 'शर्मा ढाबे पर डिनर';

  @override
  String get calHintTrip => 'गोवा ट्रिप';

  @override
  String get calHintCall => 'लंबी कॉल';

  @override
  String get calHintBirthday => 'रिया का जन्मदिन';

  @override
  String get calHintOther => 'क्या होने वाला है?';

  @override
  String get calAddOurs => 'हमारे कैलेंडर में जोड़ें';

  @override
  String get commonEdit => 'बदलें';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'मिलने का प्लान बनाएँ',
      'other': 'डेट प्लान करें',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'कैलेंडर में जोड़ें';

  @override
  String get calPassed => 'यह समय निकल चुका है। बदलने के लिए टैप करें।';

  @override
  String calTheirsNote(String theirs) {
    return 'यानी $theirs। रिमाइंडर आप दोनों को एक ही पल में मिलते हैं।';
  }

  @override
  String get calInPerson => 'मिलकर';

  @override
  String get calOnline => 'ऑनलाइन';

  @override
  String get calRemindUs => 'हमें याद दिलाएँ';

  @override
  String get calAlarm => 'अलार्म की तरह बजे';

  @override
  String get calAlarmHint => 'रोकने तक दोनों फ़ोन बजते हैं';

  @override
  String calRings(String when) {
    return 'आपके फ़ोन $when बजेंगे, इंटरनेट न हो तब भी।';
  }

  @override
  String calNotified(String when) {
    return 'आप दोनों को $when सूचना मिलेगी।';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'आप दोनों को $when सूचना मिलेगी, और फिर $again।';
  }

  @override
  String calOpensDay(String clock) {
    return 'उस दिन $clock बजे यह आप दोनों की स्क्रीन पर भी खुलेगा, बिना आवाज़ के।';
  }

  @override
  String get calOpensTime =>
      'अपने समय पर यह आप दोनों की स्क्रीन पर भी खुलेगा, बिना आवाज़ के।';

  @override
  String get calMore => 'और विकल्प';

  @override
  String get calRepeats => 'हर साल दोहराएँ';

  @override
  String get calRepeatsHint => 'जन्मदिन, सालगिरह';

  @override
  String get calShowCountdown => 'काउंटडाउन के रूप में दिखाएँ';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मुफ़्त प्लान में $countString काउंटडाउन हैं',
      one: 'मुफ़्त प्लान में 1 काउंटडाउन है',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'होम और काउंटडाउन विजेट पर बड़ा दिखेगा';

  @override
  String get calNotesHint => 'नोट (ज़रूरी नहीं)';

  @override
  String get remindTooClose =>
      'समय बहुत कम है: आप दोनों को उसी दिन याद दिलाया जाएगा';

  @override
  String get remindPassed => 'यह बीत चुका है';

  @override
  String get remindHelpOn => 'हमें इस दिन याद दिलाएँ';

  @override
  String get remindHelpAt => 'हमें इस समय याद दिलाएँ';

  @override
  String get remindErrBefore => 'इवेंट से पहले का समय चुनें';

  @override
  String get remindErrMax => '60 दिन पहले तक का समय चुनें';

  @override
  String get remindErrPassed => 'वह समय बीत चुका है';

  @override
  String get remindErrMidnight => 'आधी रात के बाद का समय चुनें';

  @override
  String get remindAskDays => 'कितने दिन पहले आप दोनों को याद दिलाएँ?';

  @override
  String get remindAskLong => 'कितनी देर पहले आप दोनों को याद दिलाएँ?';

  @override
  String get remindLongHint => 'कितनी देर पहले';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'मिनट',
      'hours': 'घंटे',
      'other': 'दिन',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => '60 दिन तक का समय चुनें';

  @override
  String get remindOrDay => 'या दिन और समय चुनें';

  @override
  String get remindOrDate => 'या तारीख और समय चुनें';

  @override
  String get commonSet => 'सेट करें';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'डेट',
      'hangout': 'मिलना-जुलना',
      'meetup': 'मुलाकात',
      'trip': 'ट्रिप',
      'call': 'कॉल',
      'birthday': 'जन्मदिन',
      'anniversary': 'सालगिरह',
      'other': 'कुछ और',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'यह कब है?';

  @override
  String get whenTime => 'एक समय पर';

  @override
  String get whenDays => 'कई दिन';

  @override
  String whenFrom(String date) {
    return '$date से';
  }

  @override
  String whenUntil(String date) {
    return '$date तक';
  }

  @override
  String get whenHour => 'घंटा';

  @override
  String get whenMinute => 'मिनट';

  @override
  String get opensReady => 'खोलने के लिए तैयार';

  @override
  String opensWhen(String when) {
    return '$when खुलेगा';
  }

  @override
  String opensForWhen(String name, String when) {
    return '$name के लिए $when खुलेगा';
  }

  @override
  String opensMin(String minutes) {
    return '$minutes मिनट में';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन में',
      one: '1 दिन में',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'आज $time बजे';
  }

  @override
  String opensTomorrow(String time) {
    return 'कल $time बजे';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day को $time बजे';
  }

  @override
  String timeTheirs(String time) {
    return 'उनके समय से $time';
  }

  @override
  String get photoAdd => 'फ़ोटो जोड़ें';

  @override
  String get photoChange => 'फ़ोटो बदलें';

  @override
  String get capsuleFailed => 'यह नहीं खुल सका। बाद में फिर कोशिश करें।';

  @override
  String get lettersTitle => 'भविष्य की चिट्ठियाँ';

  @override
  String get lettersEmpty => 'भविष्य को लिखें';

  @override
  String lettersEmptyBody(String name) {
    return '$name के लिए एक चिट्ठी, फ़ोटो या वादा बंद करके रखें। यह आपके चुने दिन खुलेगा: सालगिरह, कोई ट्रिप, या यूँ ही कोई मंगलवार।';
  }

  @override
  String get lettersWrite => 'चिट्ठी लिखें';

  @override
  String lettersForYou(String name) {
    return 'आपके लिए, $name की ओर से';
  }

  @override
  String letterFrom(String name) {
    return '$name की चिट्ठी';
  }

  @override
  String letterFor(String name) {
    return '$name के लिए चिट्ठी';
  }

  @override
  String letterOpened(String date) {
    return '$date को खोली';
  }

  @override
  String get lettersByYou => 'आपकी लिखी';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name ने $date को पढ़ी $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'पहुँच गई — $name के खोलने का इंतज़ार';
  }

  @override
  String get letterTitleMiss => 'जब मेरी याद आए तब खोलना';

  @override
  String get letterTitleSad => 'जब उदास हो तब खोलना';

  @override
  String get letterTitleSleep => 'जब नींद न आए तब खोलना';

  @override
  String get letterTitleFriends => 'हमारी दोस्ती की सालगिरह पर खोलना';

  @override
  String get letterTitleCouple => 'हमारी सालगिरह पर खोलना';

  @override
  String get letterTitleLaugh => 'जब हँसने का मन हो तब खोलना';

  @override
  String get letterTitleBirthday => 'अपने जन्मदिन पर खोलना';

  @override
  String get letterTomorrow => 'कल';

  @override
  String get letterInWeek => 'एक हफ़्ते में';

  @override
  String get letterInMonth => 'एक महीने में';

  @override
  String get letterInYear => 'एक साल में';

  @override
  String get letterOurFriends => 'हमारी दोस्ती की सालगिरह 👯';

  @override
  String get letterOurCouple => 'हमारी सालगिरह 💞';

  @override
  String get letterWhenHelp => 'यह कब खुले?';

  @override
  String get letterFuture => 'भविष्य का कोई पल चुनें';

  @override
  String get letterChoose => 'चुनें कि कब खुले';

  @override
  String letterSealed(String emoji, String when) {
    return 'बंद कर दी $emoji $when खुलेगी';
  }

  @override
  String get letterEnvelope => 'लिफ़ाफ़े पर';

  @override
  String get letterYours => 'आपकी चिट्ठी';

  @override
  String letterDear(String name) {
    return 'प्यारे $name,';
  }

  @override
  String get letterPhoto => 'अंदर एक फ़ोटो रखें';

  @override
  String get letterWhen => 'यह कब खुलेगी?';

  @override
  String get letterPickDate => 'तारीख चुनें';

  @override
  String get letterSeal => 'चिट्ठी बंद करें';

  @override
  String letterSealHint(String name) {
    return 'खुलने तक $name को लिफ़ाफ़ा दिखेगा, पर अंदर क्या है यह नहीं।';
  }

  @override
  String get letterTitle => 'चिट्ठी';

  @override
  String get letterGone => 'यह चिट्ठी अब नहीं है';

  @override
  String get letterGoneBody =>
      'इसे मिटा दिया गया, इसलिए यहाँ खोलने को कुछ नहीं है।';

  @override
  String get letterMe => 'मैं';

  @override
  String letterYoursFor(String name) {
    return '$name के लिए आपकी चिट्ठी';
  }

  @override
  String get letterDelete => 'चिट्ठी मिटाएँ';

  @override
  String get letterDeleteTitle => 'यह चिट्ठी मिटाएँ?';

  @override
  String letterDeleteBody(String name) {
    return '$name को यह नहीं मिलेगी।';
  }

  @override
  String get letterYou => 'आप';

  @override
  String get letterShare => 'यह चिट्ठी शेयर करें';

  @override
  String get letterNoPeek => 'झाँकना मना है! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n दिन';
  }

  @override
  String letterLeftHours(String n) {
    return '$n घं';
  }

  @override
  String letterLeftMin(String n) {
    return '$n मि';
  }

  @override
  String letterSealedUntil(String date) {
    return '$date तक बंद';
  }

  @override
  String letterToGo(String left) {
    return '$left बाकी';
  }

  @override
  String letterWritten(String date) {
    return '$date को लिखी';
  }

  @override
  String get letterOpen => 'चिट्ठी खोलें';

  @override
  String letterShareText(String emoji, String url) {
    return 'एक चिट्ठी जिसने अपने दिन का इंतज़ार किया $emoji\nDuosy कपल और पक्के दोस्तों का ऐप है: अभी चिट्ठी लिखो, वह तुम्हारे चुने दिन खुलेगी। अपने साथी के साथ आज़माओ: $url';
  }

  @override
  String get letterSharePicture => 'लोगों को यही तस्वीर दिखेगी';

  @override
  String get plusBanner =>
      'Duosy Plus के साथ जितना चाहें भेजें और बहुत कुछ — आप दोनों के लिए ✨';

  @override
  String get todoNewList => 'नई सूची';

  @override
  String get todoEditList => 'सूची बदलें';

  @override
  String get todoNewListHint =>
      'राशन, ट्रिप की तैयारी, घर… हर एक के लिए एक सूची';

  @override
  String get todoEditListHint => 'नाम बदलें या नया इमोजी चुनें';

  @override
  String get todoListExample => 'राशन, ट्रिप की तैयारी…';

  @override
  String get commonEmoji => 'इमोजी';

  @override
  String get todoSaveList => 'सूची सेव करें';

  @override
  String get todoDeleteList => 'सूची मिटाएँ';

  @override
  String commonDeleteNamed(String title) {
    return '“$title” मिटाएँ?';
  }

  @override
  String get todoDeleteListBody => 'इसके काम भी आप दोनों के लिए मिट जाएँगे।';

  @override
  String get todoTitle => 'हमारे काम';

  @override
  String get todoNewTask => 'नया काम';

  @override
  String get todoEditTask => 'काम बदलें';

  @override
  String get todoForWho => 'आपके लिए, उनके लिए, या आप दोनों के लिए';

  @override
  String get todoShowAll => 'सब दिखाएँ';

  @override
  String get todoShowMine => 'सिर्फ़ मेरे दिखाएँ';

  @override
  String get commonAll => 'सब';

  @override
  String get todoToDo => 'करने हैं';

  @override
  String todoForYou(String num) {
    return 'आपके $num';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num का समय निकल गया';
  }

  @override
  String get todoAllDone => 'सब हो गया!';

  @override
  String todoLeft(String num) {
    return '$num करने हैं';
  }

  @override
  String get todoTeamwork => 'यहाँ कुछ बाकी नहीं। बढ़िया टीमवर्क 💜';

  @override
  String get todoJustYours => 'सिर्फ़ आपके काम';

  @override
  String get todoTogether => 'साथ मिलकर पूरे करें';

  @override
  String get todoNoneYou => 'आपके लिए कुछ नहीं!';

  @override
  String get todoNone => 'करने को कुछ नहीं!';

  @override
  String get todoNoneBody =>
      'अपने लिए, उनके लिए, या आप दोनों के लिए काम जोड़ें।';

  @override
  String get todoBoth => 'दोनों';

  @override
  String get todoFirst => 'पहला काम जोड़ें';

  @override
  String get commonAllDoneHere => 'यहाँ सब हो गया';

  @override
  String get todoTicked => 'इस सूची के सब काम हो गए';

  @override
  String todoDoneCount(String num) {
    return 'हो गए ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'समय निकल गया · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$name ने पूरा किया';
  }

  @override
  String get todoMarkUndone => 'अधूरा करें';

  @override
  String get todoMarkDone => 'पूरा हुआ';

  @override
  String get todoAdd => 'काम जोड़ें';

  @override
  String get todoWeekend => 'यह वीकेंड';

  @override
  String get todoWhat => 'क्या करना है?';

  @override
  String get todoList => 'सूची';

  @override
  String get todoWho => 'कौन करेगा?';

  @override
  String get commonWhen => 'कब?';

  @override
  String get todoNoDate => 'कोई तारीख नहीं';

  @override
  String get todoAddTask => 'काम जोड़ें';

  @override
  String get todoDeleteTask => 'काम मिटाएँ';

  @override
  String get wishTitle => 'विशलिस्ट';

  @override
  String get wishTogether => 'साथ में';

  @override
  String get wishGifts => 'तोहफ़े';

  @override
  String get wishIdeas => 'आज़माने के आइडिया';

  @override
  String get wishNothing => 'यहाँ अभी कुछ नहीं';

  @override
  String get wishAddBelow => 'नीचे के बटन से जोड़ें';

  @override
  String get wishAllDone => 'आपने इस सूची का सब कुछ साथ में कर लिया';

  @override
  String wishTheirs(String name) {
    return '$name की चाहतें';
  }

  @override
  String get wishHint => 'इशारा कर दें कि यह सूची मौजूद है 😉';

  @override
  String get wishYours => 'आपकी चाहतें';

  @override
  String get wishAddLove => 'वे चीज़ें जोड़ें जो आपको पाना अच्छा लगे';

  @override
  String wishOnlyYou(String name) {
    return 'इन्हें सिर्फ़ आप बदल सकते हैं। $name को सूची दिखती है।';
  }

  @override
  String get wishDreamsDone => 'सारे सपने पूरे!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज़माने को $countString आइडिया',
      one: 'आज़माने को 1 आइडिया',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'एक चुनें और सच कर दिखाएँ 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'अब तक साथ में $num पूरे $emoji';
  }

  @override
  String get wishSecretTitle => 'गुप्त तोहफ़ों की सूची 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name चुपके से किसी तोहफ़े पर “यह मैं लाऊँगा/लाऊँगी” लगा सकते हैं। आपको कभी पता नहीं चलेगा कि किस पर।';
  }

  @override
  String get wishDream => 'करने लायक चीज़ों के सपने देखें';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'आज़माने के लिए रेस्टोरेंट, घूमने की जगहें, मिलने के आइडिया, नए अनुभव। इन्हें यहाँ जोड़ें और साथ मिलकर पूरे करें।',
      'other': 'आज़माने के लिए रेस्टोरेंट, घूमने की जगहें, डेट के आइडिया, नए अनुभव। इन्हें यहाँ जोड़ें और साथ मिलकर पूरे करें।',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'इच्छा जोड़ें';

  @override
  String get wishOrStart => 'या यहाँ से शुरू करें…';

  @override
  String wishDoneTogether(String num) {
    return 'साथ में पूरे ($num)';
  }

  @override
  String get wishClaimed => 'यह आप ला रहे हैं 🤫';

  @override
  String get wishClaim => 'यह मैं लाऊँगा/लाऊँगी';

  @override
  String get wishGot => 'मिल गया 🎉';

  @override
  String get wishDone => 'हो गया ✓';

  @override
  String get wishIGot => 'मुझे मिल गया';

  @override
  String get wishWeDid => 'हमने कर दिखाया!';

  @override
  String get commonOpenLink => 'लिंक खोलें';

  @override
  String get wishAddGift => 'तोहफ़े की इच्छा जोड़ें';

  @override
  String get wishDeleteTitle => 'यह इच्छा मिटाएँ?';

  @override
  String get commonRemovedBoth => 'यह आप दोनों के लिए हट जाएगी।';

  @override
  String get wishNewGift => 'तोहफ़े की नई इच्छा';

  @override
  String get wishNew => 'नई इच्छा';

  @override
  String get wishGiftIdea => 'तोहफ़े का आइडिया';

  @override
  String get wishEdit => 'इच्छा बदलें';

  @override
  String get wishKind => 'किस तरह की?';

  @override
  String get wishGiftForMe => 'मेरे लिए तोहफ़ा';

  @override
  String get wishOnlyYouTitle => 'इसे सिर्फ़ आप बदल सकते हैं';

  @override
  String wishCanSay(String name) {
    return '$name चुपके से “यह मैं लाऊँगा/लाऊँगी” कह सकते हैं।';
  }

  @override
  String get wishWhatGift => 'आपको क्या पाना अच्छा लगेगा?';

  @override
  String get wishWhichRestaurant => 'कौन सा रेस्टोरेंट?';

  @override
  String get wishWhereTo => 'कहाँ जाना है?';

  @override
  String get wishWhatIsIt => 'यह क्या है?';

  @override
  String get wishNotes => 'नोट (साइज़, रंग, क्यों…)';

  @override
  String get wishLink => 'लिंक (ज़रूरी नहीं)';

  @override
  String get wishPrice => 'कीमत (ज़रूरी नहीं)';

  @override
  String get wishAddTo => 'विशलिस्ट में जोड़ें';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'किस तरह मिलना है?',
      'other': 'कैसी डेट?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'कोई आइडिया चुनें, या अपना प्लान बनाएँ';

  @override
  String get dateGoalHangout => 'आपके मिलने का लक्ष्य';

  @override
  String get dateGoalDate => 'आपकी डेट का लक्ष्य';

  @override
  String get dateOftenHangout => 'आप कितनी बार मिलना चाहते हैं?';

  @override
  String get dateOftenDate => 'आप कितनी बार साथ में डेट नाइट चाहते हैं?';

  @override
  String get datePerWeek => 'हर हफ़्ते';

  @override
  String get datePerMonth => 'हर महीने';

  @override
  String get dateFewer => 'कम';

  @override
  String get dateMore => 'ज़्यादा';

  @override
  String get dateSaveGoal => 'लक्ष्य सेव करें';

  @override
  String get dateRemoveGoal => 'लक्ष्य हटाएँ';

  @override
  String get dateHangouts => 'मुलाकातें';

  @override
  String get dateNight => 'डेट नाइट';

  @override
  String get dateThisMonth => 'इस महीने';

  @override
  String get dateHangoutsIn => 'मुलाकातें';

  @override
  String get dateDatesIn => 'डेट';

  @override
  String get dateSoFar => 'अब तक की डेट';

  @override
  String get dateAvg => 'औसत रेटिंग';

  @override
  String get dateHow => 'कैसा रहा?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'अपनी मुलाकात को रेटिंग दें, सिर्फ़ आप दोनों के लिए',
      'other': 'अपनी डेट को रेटिंग दें, सिर्फ़ आप दोनों के लिए',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'कैलेंडर';

  @override
  String get dateOurHangouts => 'हमारी मुलाकातें';

  @override
  String get dateOurDates => 'हमारी डेट';

  @override
  String get datePlanHangout => 'मिलने का प्लान बनाएँ';

  @override
  String get datePlanDate => 'डेट प्लान करें';

  @override
  String get dateSetHangout => 'मिलने का लक्ष्य रखें';

  @override
  String get dateSetDate => 'डेट नाइट का लक्ष्य रखें';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'जैसे हफ़्ते में एक मुलाकात। हिसाब हम रखेंगे।',
      'other': 'जैसे हफ़्ते में एक डेट। हिसाब हम रखेंगे।',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'लक्ष्य रखें';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'इस महीने का लक्ष्य पूरा! $emoji',
      'other': 'इस हफ़्ते का लक्ष्य पूरा! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'इस महीने $n और तय',
      'other': 'इस हफ़्ते $n और तय',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'इस महीने $n बाकी',
      'other': 'इस हफ़्ते $n बाकी',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 लगातार $n महीने',
      'other': '🔥 लगातार $n हफ़्ते',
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
      other: 'महीने में $countString मुलाकातें',
      one: 'महीने में 1 मुलाकात',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हफ़्ते में $countString मुलाकातें',
      one: 'हफ़्ते में 1 मुलाकात',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'महीने में $countString डेट',
      one: 'महीने में 1 डेट',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हफ़्ते में $countString डेट',
      one: 'हफ़्ते में 1 डेट',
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
      other: '$countString दिल',
      one: '1 दिल',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'लगता है बहुत बढ़िया रही $emoji';
  }

  @override
  String get dateNoted => 'शुक्रिया! अगली बार याद रखेंगे';

  @override
  String get dateNoneHangout => 'अभी कोई मुलाकात तय नहीं';

  @override
  String get dateNoneDate => 'अभी कोई डेट तय नहीं';

  @override
  String get datePutIn => 'एक आइडिया चुनें और कैलेंडर में डालें 💫';

  @override
  String get dateFromWish => 'आपकी विशलिस्ट से';

  @override
  String get dateIdeas => 'आइडिया';

  @override
  String get dateOwn => 'मेरा अपना आइडिया';

  @override
  String get surTitle => 'सरप्राइज़ दें';

  @override
  String surFor(String name) {
    return '$name को सरप्राइज़ दें';
  }

  @override
  String get surForYou => 'आपके लिए';

  @override
  String get surUnwrapped => 'खोले हुए';

  @override
  String get surSent => 'आपके भेजे';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name ने खोला $emoji';
  }

  @override
  String surDelivered(String date) {
    return '$date को पहुँचा';
  }

  @override
  String surArrives(String when) {
    return 'सरप्राइज़ बनकर $when पहुँचेगा';
  }

  @override
  String get surCallOffTitle => 'यह सरप्राइज़ रद्द करें?';

  @override
  String surCallOffBody(String name) {
    return 'यह नहीं पहुँचेगा। $name को पता भी नहीं चलेगा कि यह आने वाला था।';
  }

  @override
  String get surCallOff => 'रद्द करें';

  @override
  String get surCalledOff => 'रद्द हो गया';

  @override
  String surSentYou(String name) {
    return '$name ने आपको सरप्राइज़ भेजा!';
  }

  @override
  String get surTap => 'खोलने के लिए टैप करें';

  @override
  String surFrom(String name, String emoji) {
    return '$name की ओर से $emoji';
  }

  @override
  String get surHeartBack => 'बदले में दिल भेजें';

  @override
  String get surScheduled => 'तय हो गया 🤫 उन्हें भनक भी नहीं लगेगी';

  @override
  String get surSentToast => 'सरप्राइज़ भेजा गया 🎁';

  @override
  String surNoteFor(String name) {
    return '$name के लिए एक गुप्त नोट…';
  }

  @override
  String get surPickPhoto => 'फ़ोटो चुनें';

  @override
  String get surMessage => 'संदेश जोड़ें (ज़रूरी नहीं)';

  @override
  String get surCompliment => 'तारीफ़ लिखें';

  @override
  String get surOrPick => 'या इनमें से चुनें';

  @override
  String get surNow => 'अभी';

  @override
  String get surThem => 'चौंका दें';

  @override
  String surRandom(String name) {
    return 'यह अगले 24 घंटों में किसी भी पल पहुँचेगा। $name को नहीं पता होगा कब।';
  }

  @override
  String surStraight(String name) {
    return '$name को तुरंत मिलेगा।';
  }

  @override
  String get surSchedule => 'सरप्राइज़ तय करें';

  @override
  String get surSend => 'सरप्राइज़ भेजें';

  @override
  String get timeFriends => 'हमारी दोस्ती की कहानी';

  @override
  String get timeLove => 'हमारे प्यार की कहानी';

  @override
  String get timeFriendsHint =>
      'खास पल जोड़ें: जिस दिन आप मिले, पहली ट्रिप, वे रातें जिन पर आज भी हँसी आती है। आप दोनों जोड़ और बदल सकते हैं।';

  @override
  String get timeLoveHint =>
      'खास पल जोड़ें: पहली बातचीत, पहली डेट, ट्रिप, वह दिन जिसने सब बदल दिया। आप दोनों जोड़ और बदल सकते हैं।';

  @override
  String get timeAdd => 'पल जोड़ें';

  @override
  String get timeDelete => 'यह पल मिटाएँ?';

  @override
  String get commonGoneBoth => 'यह आप दोनों के लिए मिट जाएगा।';

  @override
  String get timeEdit => 'पल बदलें';

  @override
  String get timeNew => 'नया पल';

  @override
  String get timeWhat => 'क्या हुआ था?';

  @override
  String get timeStory => 'कहानी (ज़रूरी नहीं)';

  @override
  String get timeAddOurs => 'हमारी कहानी में जोड़ें';

  @override
  String get timeTapDate => 'तारीख बदलने के लिए टैप करें';

  @override
  String get togTitle => 'साथ में';

  @override
  String get togQuestion => 'आज का सवाल';

  @override
  String get togNewEvery => 'हर सुबह एक नया सवाल';

  @override
  String get togRevealedAnswers => 'खुल गया — दोनों के जवाब देखें';

  @override
  String commonWaitingFor(String name) {
    return '$name का इंतज़ार है';
  }

  @override
  String get togKnowMe => 'तुम मुझे कितना जानते हो?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString खेल आपका इंतज़ार कर रहे हैं',
      one: '1 खेल आपका इंतज़ार कर रहा है',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'अपने बारे में जवाब दें, $name अंदाज़ा लगाएँगे';
  }

  @override
  String get togAdmirer => 'गुप्त चाहने वाला';

  @override
  String togAdmirerBody(String name) {
    return '$name को बिना नाम के नोट या फ़ोटो भेजें, बाद में खुद को ज़ाहिर करें';
  }

  @override
  String get togPast => 'पुराने सवाल';

  @override
  String get commonSeeAll => 'सब देखें';

  @override
  String get togChat => 'चैट';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name के $countString नए संदेश',
      one: '$name का 1 नया संदेश',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'संदेश, फ़ोटो और वॉइस नोट, सिर्फ़ आप दोनों के लिए';

  @override
  String get togNightRitual => 'गुड नाइट की रस्म';

  @override
  String get togBothSaid => 'आप दोनों ने गुड नाइट कह दिया 💫';

  @override
  String togSaidTurn(String name) {
    return '$name ने गुड नाइट कहा। अब आपकी बारी!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'गुड नाइट संदेश, सबसे अच्छे पल और एक झप्पी',
      'other': 'गुड नाइट संदेश, सबसे अच्छे पल और एक किस',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => 'तुमसे प्यार करने की 100 वजहें';

  @override
  String get reasonsSpecial => 'तुम्हारे खास होने की 100 वजहें';

  @override
  String togNewReason(String name) {
    return '$name की एक नई वजह आपका इंतज़ार कर रही है!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$name की 100 में से $num · हर दिन एक खुलती है';
  }

  @override
  String get togLetters => 'भविष्य की चिट्ठियाँ';

  @override
  String get togLetterOpened => 'आपके लिए अभी एक चिट्ठी खुली है!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बंद चिट्ठियाँ आपका इंतज़ार कर रही हैं',
      one: '1 बंद चिट्ठी आपका इंतज़ार कर रही है',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'कुछ लिखें जो $name बाद में खोल सकें';
  }

  @override
  String get togToUnwrap => 'आपके लिए एक सरप्राइज़ है, खोलिए!';

  @override
  String get togSurBody => 'गुप्त नोट, फ़ोटो, तारीफ़ें और तोहफ़े';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'पहली चैट, पहली ट्रिप, हर बड़ा पल',
      'other': 'पहली चैट, पहली डेट, हर बड़ा पल',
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
      other: 'अब तक $countString पल',
      one: 'अब तक 1 पल',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'दोस्ती का कोना';

  @override
  String get shrineLove => 'प्यार का कोना';

  @override
  String togShrineBuilt(String name) {
    return '$name ने आपके लिए एक कोना सजाया ✨';
  }

  @override
  String togShrineBody(String name) {
    return '$name के नाम एक छोटी सी जगह';
  }

  @override
  String get alwaysTitle => 'हमेशा मेरे साथ';

  @override
  String get togCalendar => 'हमारा कैलेंडर';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'मुलाकातें, ट्रिप, जन्मदिन और काउंटडाउन',
      'other': 'डेट, ट्रिप, जन्मदिन और काउंटडाउन',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'आज';

  @override
  String get lowTomorrow => 'कल';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन में',
      one: '1 दिन में',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · इस महीने अब तक $n',
      'other': '$goal · इस हफ़्ते अब तक $n',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'अगला: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '$name से मिलने का प्लान बनाएँ, मिलकर या ऑनलाइन',
      'other': '$name के साथ डेट प्लान करें, मिलकर या ऑनलाइन',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'काम, ट्रिप और प्लान की साझा सूचियाँ';

  @override
  String togOpen(String num) {
    return '$num बाकी';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num बाकी · आपके $num2';
  }

  @override
  String get insightsTitle => 'हमारे आँकड़े';

  @override
  String get togInsightsBody => 'खास मुकाम, मूड और कौन क्या करता है';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'तोहफ़े, रेस्टोरेंट, ट्रिप और मिलने के आइडिया',
      'other': 'तोहफ़े, रेस्टोरेंट, ट्रिप और डेट के आइडिया',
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
      other: '$countString इच्छाएँ पूरी करनी हैं',
      one: '1 इच्छा पूरी करनी है',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'आपका पौधा';

  @override
  String togStreak(String num, String num2) {
    return '🔥 $num दिन की स्ट्रीक · सबसे अच्छी $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString नए संदेश',
      one: '1 नया संदेश',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return '$name की ओर से';
  }

  @override
  String get togReadLetter => 'अपनी चिट्ठी पढ़ें';

  @override
  String togLetterFrom(String name) {
    return '$name की एक चिट्ठी अभी खुली है';
  }

  @override
  String get togUnwrap => 'अपना सरप्राइज़ खोलें';

  @override
  String get togIsToday => 'आज ही है';

  @override
  String get togYourTurn => 'खेलने की आपकी बारी';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name के साथ $countString खेल बाकी',
      one: '$name के साथ 1 खेल बाकी',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'आज के सवाल का जवाब दें';

  @override
  String get togNightBack => 'आप भी गुड नाइट कहें';

  @override
  String togAlready(String name) {
    return '$name कह चुके हैं';
  }

  @override
  String get togOpenReason => 'आज की वजह खोलें';

  @override
  String togNewOne(String name) {
    return '$name की एक नई वजह';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके लिए $countString काम',
      one: 'आपके लिए 1 काम',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'आपकी साझा सूची में';

  @override
  String togSayMiss(String name) {
    return 'बताएँ $name की कितनी याद आ रही है';
  }

  @override
  String get togSecond => 'बस एक सेकंड लगेगा';

  @override
  String get togForToday => 'आज के लिए';

  @override
  String get togPlay => 'खेल';

  @override
  String get togLove => 'प्यार';

  @override
  String get togPlan => 'प्लान';

  @override
  String get togBothPick => 'दोनों चुनें कितना, फिर साथ में देखें';

  @override
  String get togWhoMore => 'खुल गया — देखें किसे ज़्यादा याद आ रही है';

  @override
  String togWaitDots(String name) {
    return '$name का इंतज़ार है…';
  }

  @override
  String togAnswered(String name) {
    return '$name ने जवाब दिया। अब आपकी बारी!';
  }

  @override
  String get togHowMiss => 'मेरी कितनी याद आ रही है?';

  @override
  String get togCollect => 'जवाब दिए हुए सवाल यहाँ जमा होंगे।';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन की स्ट्रीक',
      one: '1 दिन की स्ट्रीक',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'स्ट्रीक शुरू करें';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सबसे अच्छी $best · $countString फ़्रीज़ बाकी',
      one: 'सबसे अच्छी $best · 1 फ़्रीज़ बाकी',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'शुरू करने के लिए आज दोनों कुछ भेजें';

  @override
  String togFreezeCovered(String days) {
    return '❄️ फ़्रीज़ ने $days बचा लिया';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a और $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, फ़्रीज़ से बचा';
  }

  @override
  String plantStreak(String num) {
    return '🔥 $num दिन की स्ट्रीक';
  }

  @override
  String get plantBest => 'सबसे अच्छी स्ट्रीक';

  @override
  String get plantStage => 'चरण';

  @override
  String get plantFreezes => 'बाकी फ़्रीज़';

  @override
  String get plantToday => 'आज';

  @override
  String get plantYou => 'आपने कुछ किया';

  @override
  String plantThem(String name) {
    return '$name ने कुछ किया';
  }

  @override
  String get plantCounts =>
      'कुछ भेजना, दिल वाला टैप या रोज़ के सवाल का जवाब, सब गिने जाते हैं। दिन तब गिना जाता है जब आप दोनों आधी रात से पहले आएँ।';

  @override
  String get plantFreezesTitle => 'स्ट्रीक फ़्रीज़';

  @override
  String plantRefills(String date) {
    return '$date को फिर भरेंगे';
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
          'आपको महीने में $countString फ़्रीज़ मिलते हैं$extra। कोई दिन छूटने पर एक अपने-आप लग जाता है और आपकी स्ट्रीक बनी रहती है। बचे हुए फ़्रीज़ अगले महीने नहीं जुड़ते।',
      one:
          'आपको महीने में 1 फ़्रीज़ मिलता है$extra। कोई दिन छूटने पर एक अपने-आप लग जाता है और आपकी स्ट्रीक बनी रहती है। बचे हुए फ़्रीज़ अगले महीने नहीं जुड़ते।',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (Plus के साथ 3)';

  @override
  String get plantGetMore => 'Plus के साथ ज़्यादा फ़्रीज़ पाएँ';

  @override
  String get plantMilestones => 'मुकाम';

  @override
  String get commonYear1 => '1 साल';

  @override
  String plantYears(String num) {
    return '🌸 $num साल';
  }

  @override
  String get plantHow => 'पौधा कैसे काम करता है?';

  @override
  String get plantThirsty =>
      'आपका पौधा प्यासा है। इसे फिर से हरा करने के लिए आज आप दोनों कुछ करें 💧';

  @override
  String get plantBloomKeep => 'पूरा खिल गया 🌸 साथ में स्ट्रीक बनाए रखें';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'खिलने का साल $year: $countString दिन और 🌸',
      one: 'खिलने का साल $year: 1 दिन और 🌸',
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
      other: '$countString दिन और, फिर यह बनेगा: $stage',
      one: '1 दिन और, फिर यह बनेगा: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'कल';

  @override
  String plantEnded(String num, String day) {
    return 'आपकी $num दिन की स्ट्रीक $day टूट गई';
  }

  @override
  String get plantEndedBody =>
      'कोई फ़्रीज़ नहीं बचा था। आपके पौधे का आकार और सबसे अच्छी स्ट्रीक सुरक्षित है। इसे फिर से हरा करने के लिए आज दोनों आएँ।';

  @override
  String plantCovered(String day) {
    return 'फ़्रीज़ ने $day को बचा लिया';
  }

  @override
  String plantCoveredBody(String num) {
    return 'किसी का कुछ नहीं गया: आपकी $num दिन की स्ट्रीक सुरक्षित है।';
  }

  @override
  String get plantTodayCounts => 'आज का दिन गिना गया!';

  @override
  String plantComeBack(String num) {
    return 'इसे $num दिन बनाने के लिए कल फिर आएँ।';
  }

  @override
  String get plantBothNeed => 'अभी आप दोनों का आना बाकी है।';

  @override
  String plantTheyIn(String name) {
    return '$name आ चुके हैं। अब आपकी बारी!';
  }

  @override
  String plantYouIn(String name) {
    return 'आप आ चुके हैं। $name का इंतज़ार है।';
  }

  @override
  String get plantRevive => 'आज अपने पौधे को फिर से हरा करें';

  @override
  String get plantStart => 'आज अपनी स्ट्रीक शुरू करें';

  @override
  String plantTimeLeft(String time) {
    return 'आज $time बाकी';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num घं $num2 मि';
  }

  @override
  String plantM(String num) {
    return '$num मि';
  }

  @override
  String plantRisky(String who) {
    return '$who कोई फ़्रीज़ नहीं बचा: आज का दिन छूटा तो स्ट्रीक टूट जाएगी।';
  }

  @override
  String plantSafe(String who) {
    return '$who आज का दिन छूटा तो फ़्रीज़ अपने-आप लग जाएगा।';
  }

  @override
  String get plantG1 => 'हर दिन आएँ, आप दोनों';

  @override
  String plantG1b(String name) {
    return 'फ़ोटो, नोट या आवाज़ भेजें, दिल दबाएँ, या रोज़ के सवाल का जवाब दें। दिन तब गिना जाता है जब आप और $name दोनों आधी रात से पहले इनमें से कुछ कर लें।';
  }

  @override
  String get plantG2 => 'आपकी स्ट्रीक हर दिन एक बढ़ती है';

  @override
  String get plantG2b =>
      'एक ही दिन में ज़्यादा करने से ज़्यादा नहीं बढ़ती। साथ का एक दिन = +1।';

  @override
  String get plantG3 => 'पौधा हर मुकाम पर बढ़ता है';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 और 100 दिन, फिर 1 साल (365 दिन) पर पूरा खिलता है। यह कभी छोटा नहीं होता।';

  @override
  String get plantG4 => 'रात 8 बजे याद दिलाना';

  @override
  String get plantG4b =>
      'अगर आपकी स्ट्रीक चल रही है और कोई अब तक नहीं आया, तो उसे हल्का सा इशारा मिलता है।';

  @override
  String get plantG5 => 'एक दिन छूट गया? फ़्रीज़ बचा लेगा';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'फ़्रीज़ अपने-आप लग जाता है और आपकी स्ट्रीक बनी रहती है (बस उस दिन बढ़ती नहीं)। आपको हर महीने 3 फ़्रीज़ मिलते हैं। ये 1 तारीख को फिर भरते हैं और अगले महीने नहीं जुड़ते।',
      'other': 'फ़्रीज़ अपने-आप लग जाता है और आपकी स्ट्रीक बनी रहती है (बस उस दिन बढ़ती नहीं)। आपको हर महीने 1 फ़्रीज़ (Plus के साथ 3) मिलता है। ये 1 तारीख को फिर भरते हैं और अगले महीने नहीं जुड़ते।',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'फ़्रीज़ नहीं बचा? पौधा प्यासा हो जाता है';

  @override
  String get plantG6b =>
      'स्ट्रीक फिर 0 हो जाती है और पौधा मुरझा जाता है। यह कभी मरता नहीं, इसका आकार वही रहता है और आपकी सबसे अच्छी स्ट्रीक सेव रहती है। इसे फिर से हरा करने के लिए अगले दिन साथ में आएँ। नई स्ट्रीक के अगले मुकाम पर यह फिर बढ़ता है।';

  @override
  String get plantG7 => 'एक साल के बाद: खिलने के साल';

  @override
  String get plantG7b =>
      '365 दिन पर पौधा पूरा खिल जाता है। आगे बढ़ते रहें, साथ का हर और साल एक खिलने का साल बनता है: 730 दिन पर 2 साल, 1,095 दिन पर 3 साल, और ऐसे ही आगे। हर बार आप दोनों को सूचना मिलती है।';

  @override
  String get plantHowTitle => 'आपका पौधा कैसे काम करता है';

  @override
  String get plantHowBody => 'इसे आप साथ में उगाते हैं, एक-एक दिन करके।';

  @override
  String get commonGotIt => 'समझ गए';

  @override
  String plantThirstyStage(String stage) {
    return '💧 प्यासा $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 पूरा खिला · साल $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'चरण $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'अंदाज़ा: $guess';
  }

  @override
  String get gameAnswer5 => 'अपने बारे में 5 सवालों के जवाब दें';

  @override
  String gameSwap(String name) {
    return '$name आपके जवाबों का अंदाज़ा लगाएँगे। फिर बारी बदलें!';
  }

  @override
  String get gameStart => 'नया खेल शुरू करें';

  @override
  String get gameMine => 'मेरे सवाल';

  @override
  String get gameWriteOwn => 'अपने सवाल लिखें';

  @override
  String gameWritten(String num) {
    return '$num लिखे';
  }

  @override
  String get gameSchedule => 'शेड्यूल';

  @override
  String get gameNone => 'अभी कोई खेल नहीं।';

  @override
  String get gameAboutYou => 'आपके बारे में';

  @override
  String gameAbout(String name) {
    return '$name के बारे में';
  }

  @override
  String get gameYourTurn => 'आपकी बारी';

  @override
  String get gameScores => 'आपके स्कोर';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString खेल',
      one: '1 खेल',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num पूरे सही';
  }

  @override
  String gameYouKnow(String name) {
    return 'आप $name को जानते हैं';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name आपको जानते हैं';
  }

  @override
  String get gameSAnswer => 'अपने बारे में जवाब दें';

  @override
  String gameSWaitAnswer(String name) {
    return '$name के जवाब का इंतज़ार';
  }

  @override
  String gameSGuess(String name) {
    return '$name के जवाबों का अंदाज़ा लगाएँ';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$name के अंदाज़े का इंतज़ार';
  }

  @override
  String gameSScore(String num, String total) {
    return 'स्कोर $num/$total';
  }

  @override
  String get gameSExpired => 'समय खत्म · 2 दिन किसी ने नहीं खेला';

  @override
  String get gameSYou => 'आपने रद्द किया';

  @override
  String gameSThey(String name) {
    return '$name ने रद्द किया';
  }

  @override
  String get commonOff => 'बंद';

  @override
  String get commonSoon => 'जल्द';

  @override
  String get commonTomorrow => 'कल';

  @override
  String gameNext(String when) {
    return 'अगला: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'अगला: $when · आपके बारे में';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'अगला: $when · $name के बारे में';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 तुम मुझे कितना जानते हो? $name के बारे में मेरा स्कोर $num/$total। $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 तुम मुझे कितना जानते हो? मेरे बारे में $name का स्कोर $num/$total। $verdict';
  }

  @override
  String get gameSent => 'चैट में भेजा';

  @override
  String get gameCancelTitle => 'यह खेल रद्द करें?';

  @override
  String get gameCancelBody =>
      'किसी को स्कोर नहीं मिलेगा। आप कभी भी नया शुरू कर सकते हैं।';

  @override
  String get gameCancel => 'खेल रद्द करें';

  @override
  String get gameKeep => 'खेलते रहें';

  @override
  String get gameNotFound => 'खेल नहीं मिला';

  @override
  String get gameNotFoundBody => 'शायद यह किसी पुरानी जोड़ी का था।';

  @override
  String get gameExpired => 'इस खेल का समय खत्म हो गया';

  @override
  String get gameCancelled => 'खेल रद्द हुआ';

  @override
  String get commonSending => 'भेजा जा रहा है…';

  @override
  String get gameGuessesSent => 'अंदाज़े भेजे गए';

  @override
  String get gameGetting => 'आपका स्कोर आ रहा है…';

  @override
  String get gameAllAnswered => 'सब जवाब दे दिए';

  @override
  String get gameSendThem => 'इन्हें भेजें, या वापस जाकर आख़िरी जवाब बदलें।';

  @override
  String get gameSendMine => 'मेरे जवाब भेजें';

  @override
  String get gameChangeLast => 'आख़िरी जवाब बदलें';

  @override
  String gameAsked(String name) {
    return '$name ने आपसे पूछा ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$name क्या कहेंगे?';
  }

  @override
  String get gamePrev => 'पिछला सवाल';

  @override
  String gameLeaveGuess(String name) {
    return 'आप जा सकते हैं, खेल खुला रहेगा। $name के अंदाज़ा लगाते ही हम आपको बताएँगे।';
  }

  @override
  String get gameLeaveTurn =>
      'आप जा सकते हैं, खेल खुला रहेगा। अंदाज़ा लगाने की आपकी बारी आते ही हम बताएँगे।';

  @override
  String get gameLeave => 'अभी जाएँ';

  @override
  String gameV1(String emoji) {
    return 'एकदम हमसफ़र! $emoji';
  }

  @override
  String get gameV2 => 'लगभग पूरा सही ✨';

  @override
  String get gameV3 => 'काफ़ी करीब 😊';

  @override
  String get gameV4 => 'अभी जानना बाकी है 😅';

  @override
  String get gameV5 => 'दिल की बातें करने का वक्त 🙈';

  @override
  String get gameYouScored => 'आपका स्कोर';

  @override
  String gameTheyScored(String name) {
    return '$name का स्कोर';
  }

  @override
  String get gameAnswers => 'जवाब';

  @override
  String get gameShare => 'नतीजा शेयर करें';

  @override
  String gameShareText(String link) {
    return 'हम एक-दूसरे को कितना जानते हैं? हमने Duosy पर खेला, जो कपल और पक्के दोस्तों का ऐप है। अपने साथी के साथ आज़माओ: $link';
  }

  @override
  String get gameToChat => 'चैट में भेजें';

  @override
  String get gameAgain => 'फिर खेलें — जवाब देने की आपकी बारी';

  @override
  String get gsWhich => 'कौन से सवाल?';

  @override
  String get gsGuesses => 'आपका साथी आपके जवाबों का अंदाज़ा लगाएगा।';

  @override
  String get gs5of100 => 'हमारे 100 सवालों में से 5, हर बार नए';

  @override
  String get gsWriteFirst => 'पहले अपने सवाल लिखें';

  @override
  String get gsUpTo5 => 'अपने 5 तक चुनें। बाकी हम भर देंगे';

  @override
  String get gs2plus3 => 'आपके 2 + हमारे 3';

  @override
  String get gsWriteOne => 'पहले अपना एक सवाल लिखें';

  @override
  String gsPickUpTo(String num) {
    return '$num तक चुनें';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num चुने · हमारे $num2 मिलाकर 5';
  }

  @override
  String get gsPicked5 => '5 चुने · सब आपके';

  @override
  String get gsPickOne => 'कम से कम एक चुनें';

  @override
  String get gsStart => 'खेल शुरू करें';

  @override
  String get gsNew => 'नया सवाल';

  @override
  String get gsAskSelf => 'अपने बारे में पूछें';

  @override
  String gsAskSelfBody(String name) {
    return 'ऐसे सवाल लिखें जिनका जवाब सिर्फ़ आपको पता हो। खेल में $name उनका अंदाज़ा लगाएँगे।';
  }

  @override
  String gsOnlyYou(String name) {
    return 'इन्हें सिर्फ़ आप देख सकते हैं। $name को ये खेल में मिलेंगे।';
  }

  @override
  String get gsTapTrue => 'अब वह जवाब दबाएँ जो आपके लिए सच है';

  @override
  String get gsWriteQ => 'सवाल लिखें';

  @override
  String get gsFillAll => 'सारे विकल्प भरें';

  @override
  String get gsTapAnswer => 'वह जवाब दबाएँ जो आपके लिए सच है';

  @override
  String get gsDelete => 'यह सवाल मिटाएँ?';

  @override
  String get gsDeleteBody => 'यह अब खेलों में नहीं आएगा।';

  @override
  String get gsEdit => 'सवाल बदलें';

  @override
  String get gsIdea => 'आइडिया चाहिए? एक दबाएँ';

  @override
  String get gsQuestion => 'सवाल';

  @override
  String get gsOptions => 'विकल्प · जो आपके लिए सच है उसे दबाएँ';

  @override
  String gsHasToGuess(String name) {
    return '$name को इसका अंदाज़ा लगाना होगा।';
  }

  @override
  String get gsAddOption => 'विकल्प जोड़ें';

  @override
  String get gsAdd => 'सवाल जोड़ें';

  @override
  String get gsPickDay => 'कम से कम एक दिन चुनें';

  @override
  String gsWillArrive(String days, String time) {
    return 'खेल $days को $time बजे आएँगे';
  }

  @override
  String get gsOff => 'शेड्यूल बंद किया';

  @override
  String get gsTitle => 'खेल का शेड्यूल';

  @override
  String get gsAuto => 'खेल अपने-आप भेजें';

  @override
  String gsTurns(String name) {
    return 'बारी-बारी से: पहले आपके बारे में, फिर $name के बारे में।';
  }

  @override
  String get gsDays => 'दिन';

  @override
  String get gsEveryDay => 'हर दिन';

  @override
  String get gsTime => 'समय';

  @override
  String get commonChange => 'बदलें';

  @override
  String get gsQuestions => 'सवाल';

  @override
  String get gs5short => 'हमारे 100 सवालों में से 5';

  @override
  String get gsEach => 'हर एक के अपने सवाल (न हों तो हमारे)';

  @override
  String get gs2their => 'उनके 2 + हमारे 3';

  @override
  String get gsWaits => 'पिछला खेल खत्म होने तक नया खेल इंतज़ार करता है।';

  @override
  String get gsMyAnswer => 'यह मेरा जवाब है';

  @override
  String gsOption(String num) {
    return 'विकल्प $num';
  }

  @override
  String get gsRemoveOption => 'विकल्प हटाएँ';

  @override
  String get missTitle => 'याद-मीटर';

  @override
  String get missPast => 'पिछले दिन';

  @override
  String missHow(String name) {
    return 'आज $name की कितनी याद आ रही है?';
  }

  @override
  String missAlready(String name) {
    return '$name जवाब दे चुके हैं 👀 अब आपकी बारी!';
  }

  @override
  String missSecret(String name) {
    return 'जब तक $name भी जवाब न दें, आपका जवाब गुप्त रहेगा';
  }

  @override
  String get missLock => 'मेरा जवाब पक्का करें';

  @override
  String missLocked(String num, String emoji) {
    return 'पक्का हुआ: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return '$name के जवाब का इंतज़ार। आप दोनों को नतीजा एक साथ दिखेगा।';
  }

  @override
  String missSync(String emoji) {
    return 'एकदम एक जैसा $emoji आप दोनों को एक-दूसरे की बराबर याद आ रही है।';
  }

  @override
  String missWin(String name) {
    return 'यह बाज़ी आपकी — $name की याद आपको ज़्यादा आ रही है 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'आज $name को आपकी याद ज़्यादा आ रही है 🥺';
  }

  @override
  String get missIn => 'नतीजे आ गए!';

  @override
  String get missTomorrow => 'नई बाज़ी के लिए कल फिर आएँ';

  @override
  String missPillYou(String num, String emoji) {
    return 'आप $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'साल $num';
  }

  @override
  String qDay(String num) {
    return 'दिन $num';
  }

  @override
  String qDayOf(String num, String total) {
    return '$total में से दिन $num';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'साल $num · $total में से दिन $num2';
  }

  @override
  String qCount(String num) {
    return '$num सवाल';
  }

  @override
  String get qUpdated => 'जवाब अपडेट हुआ';

  @override
  String qShare(String emoji, String link) {
    return 'Duosy पर हमारा आज का सवाल $emoji\nयह कपल और पक्के दोस्तों का ऐप है: हर दिन एक नया सवाल, और दोनों के जवाब देने पर एक-दूसरे के जवाब दिखते हैं। अपने साथी के साथ आज़माओ: $link';
  }

  @override
  String get qChangePack => 'सवालों का पैक बदलें';

  @override
  String get qStillOpen => 'कल का सवाल अभी खुला है';

  @override
  String get qOfDay => 'आज का सवाल';

  @override
  String qEarlier(String name) {
    return '$name इसका जवाब पहले दे चुके हैं — देखने के लिए जवाब दें';
  }

  @override
  String qAnswered(String name) {
    return '$name ने जवाब दिया — देखने के लिए जवाब दें';
  }

  @override
  String get qHint => 'आपका जवाब… दोनों के जवाब देने पर ही दिखेगा';

  @override
  String get qUpdate => 'मेरा जवाब अपडेट करें';

  @override
  String get qEditMine => 'मेरा जवाब बदलें';

  @override
  String qNudge(String name) {
    return '$name को याद दिलाएँ';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$name को याद दिलाया $emoji';
  }

  @override
  String qReacted(String emoji) {
    return '$emoji रिएक्ट किया';
  }

  @override
  String get qShareCard => 'यह कार्ड शेयर करें';

  @override
  String get qStayOpen =>
      'जिन सवालों का जवाब नहीं दिया, वे कुछ दिन खुले रहते हैं।';

  @override
  String get qArrives => 'हर सुबह एक नया सवाल आता है।';

  @override
  String qReact(String emoji) {
    return '$emoji रिएक्ट करें';
  }

  @override
  String get qNoPast => 'अभी कोई पुराना सवाल नहीं';

  @override
  String get qNoPastBody => 'अपना संग्रह बनाने के लिए हर दिन साथ में जवाब दें।';

  @override
  String get q18 => 'क्या आपकी उम्र 18 या उससे ज़्यादा है?';

  @override
  String get q18Body => 'चटपटे पैक में बड़ों के लिए सवाल हैं।';

  @override
  String get q18Ok => 'मैं 18+ हूँ';

  @override
  String qConfirmToo(String name) {
    return '$name को भी पुष्टि करनी होगी';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack बड़ों के लिए है, इसलिए आप दोनों पुष्टि करें कि आप 18+ हैं। हम $name से भी इसे चुनने को कहेंगे।';
  }

  @override
  String qAsk(String name) {
    return '$name से पूछें';
  }

  @override
  String qAskedNow(String name) {
    return '$name से पूछा 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name ने पुष्टि कर दी। $pack फिर से चुनें।';
  }

  @override
  String qNight(String name) {
    return '$name के यहाँ रात है। उनकी सुबह में फिर कोशिश करें।';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'आप आज $name से पूछ चुके हैं।';
  }

  @override
  String qPackNext(String pack) {
    return '$pack आपके अगले सवाल से शुरू होगा';
  }

  @override
  String qPackOn(String pack) {
    return '$pack पैक चुना गया';
  }

  @override
  String get qPacks => 'सवालों के पैक';

  @override
  String get qPacksBody => 'आप दोनों को किस तरह के सवाल मिलें';

  @override
  String get gnTitle => 'गुड नाइट';

  @override
  String get gnSweet => 'आप दोनों को मीठे सपने 💫';

  @override
  String get gnTime => 'गुड नाइट कहने का समय';

  @override
  String get gnBoth => 'आज रात आप दोनों ने गुड नाइट कह दिया।';

  @override
  String gnShare(String name) {
    return '$name को अपने दिन का सबसे अच्छा हिस्सा बताएँ।';
  }

  @override
  String get gnEarly =>
      'यह रस्म शाम के लिए है, पर आप पहले भी गुड नाइट कह सकते हैं।';

  @override
  String gnNotYet(String name) {
    return '$name ने अभी गुड नाइट नहीं कहा';
  }

  @override
  String gnWaiting(String name) {
    return '$name के गुड नाइट का इंतज़ार…';
  }

  @override
  String get gnPast => 'बीती रातें';

  @override
  String get gnP1 => 'मीठे सपने देखना 💤';

  @override
  String get gnP2 => 'गुड नाइट, मेरे दोस्त 🌙';

  @override
  String get gnP3 => 'गुड नाइट, लव यू 🌙';

  @override
  String get gnP4 => 'कल का इंतज़ार है ✨';

  @override
  String get gnP5 => 'आराम से सोना 🧸';

  @override
  String get gnMic => 'वॉइस नोट रिकॉर्ड करने के लिए माइक्रोफ़ोन की अनुमति दें';

  @override
  String get gnNoRecord => 'रिकॉर्डिंग शुरू नहीं हो सकी';

  @override
  String get gnSent => 'गुड नाइट भेजा 🌙';

  @override
  String get gnYours => 'आपका गुड नाइट';

  @override
  String gnFor(String name) {
    return '$name के लिए गुड नाइट संदेश';
  }

  @override
  String get gnBest => 'मेरे दिन का सबसे अच्छा पल';

  @override
  String get gnSmile => 'कुछ जिसने आज आपको मुस्कुराया';

  @override
  String get gnRemoveVoice => 'वॉइस नोट हटाएँ';

  @override
  String get gnVoice => 'वॉइस नोट';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'झप्पी साथ में $emoji',
      'other': 'किस साथ में $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'गुड नाइट झप्पी जोड़ें',
      'other': 'गुड नाइट किस जोड़ें',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'गुड नाइट कहें';

  @override
  String get gnBestMoment => '✨ सबसे अच्छा पल';

  @override
  String get rsByYou => 'आपकी लिखी';

  @override
  String get rsNone => 'अभी कोई वजह नहीं';

  @override
  String rsNoneBody(String name) {
    return 'जब $name आपके लिए वजहें लिखेंगे, हर दिन यहाँ एक खुलेगी।';
  }

  @override
  String get rsSoFar => 'अब तक की आपकी वजहें';

  @override
  String rsOf(String num, String total) {
    return '$total में से $num वजहें';
  }

  @override
  String rsMore(String name) {
    return '$name को अभी और लिखना है ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num बाकी · अगली $when';
  }

  @override
  String rsHere(String num) {
    return 'वजह #$num आ गई!';
  }

  @override
  String get rsTap => 'खोलने के लिए टैप करें';

  @override
  String get rsI1 => 'तुम्हारा वो अंदाज़ जब…';

  @override
  String get rsI2 => 'तुम हमेशा…';

  @override
  String get rsI3 => 'मुझे अच्छा लगता है जब तुम…';

  @override
  String get rsI4 => 'तुम्हारे साथ मुझे लगता है…';

  @override
  String get rsI5 => 'और कोई नहीं जो…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when, $name के लिए $emoji';
  }

  @override
  String get rsFirst => 'अपनी पहली वजह लिखें';

  @override
  String rsFirstBody(String name) {
    return 'जितनी चाहें जोड़ें, 100 तक। $name को हर सुबह एक मिलेगी।';
  }

  @override
  String get rsAdd => 'वजह जोड़ें';

  @override
  String get rsDelete => 'यह वजह मिटाएँ?';

  @override
  String rsDeleteBody(String name) {
    return '$name को यह नहीं मिलेगी।';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$total में से $num लिखीं · $name ने $num2 पढ़ीं';
  }

  @override
  String rsRead(String name) {
    return '$name ने पढ़ी ✓';
  }

  @override
  String get rsDelivered => 'पहुँच गई, अभी पढ़ी नहीं';

  @override
  String rsNumber(String num) {
    return 'वजह #$num';
  }

  @override
  String get rsWhy => 'वे खास क्यों हैं?';

  @override
  String get rsAddBtn => 'वजह जोड़ें';

  @override
  String shFor(String name) {
    return '$name के लिए';
  }

  @override
  String shMade(String name) {
    return '$name ने आपके लिए बनाया';
  }

  @override
  String shBestie(String name) {
    return 'मेरी बेस्टी $name के लिए';
  }

  @override
  String shWithLove(String name) {
    return '$name के लिए, प्यार से';
  }

  @override
  String shNotBuilt(String name) {
    return '$name ने अभी आपका कोना नहीं बनाया';
  }

  @override
  String get shBuildHint => 'पहले आप उनके लिए बनाएँ। शायद वे इशारा समझ जाएँ 😉';

  @override
  String get shBuild => 'उनका कोना बनाएँ';

  @override
  String get shFavTitle => 'एक पसंदीदा चीज़';

  @override
  String get shFavSub => 'उनकी कौन सी बात?';

  @override
  String shFav(String thing) {
    return 'पसंद: $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'उनकी पसंद: $thing';
  }

  @override
  String get shWriteHere => 'यहाँ लिखें';

  @override
  String get shMessage => 'उनके लिए संदेश';

  @override
  String get shHeart => 'दिल से कुछ';

  @override
  String get shName => 'अपने कोने को नाम दें';

  @override
  String get shRemovePhoto => 'यह फ़ोटो हटाएँ?';

  @override
  String get shLeaves => 'यह कोने से हट जाएगी।';

  @override
  String get commonRemove => 'हटाएँ';

  @override
  String get commonPhotos => 'फ़ोटो';

  @override
  String shAddUpTo(String num) {
    return 'उनकी $num तक फ़ोटो जोड़ें';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$total में से $num फ़ोटो';
  }

  @override
  String get shFavs => 'पसंदीदा चीज़ें';

  @override
  String get shFavsBody => 'उनका पसंदीदा गाना, खाना, जगह…';

  @override
  String get shMessages => 'संदेश';

  @override
  String get shMessagesBody => 'छोटे-छोटे संदेश छोड़ें, जो कभी भी पढ़े जा सकें';

  @override
  String get shMemories => 'साझा यादें';

  @override
  String get shMemoriesBody => 'एक-दूसरे को भेजी पसंदीदा यादें पिन करें';

  @override
  String get shLongPress =>
      'हटाने के लिए किसी चीज़ को देर तक दबाएँ। आपका साथी यह कोना अपने “आपकी ओर से” टैब में देखता है।';

  @override
  String get shNoPhotos => 'अभी कोई फ़ोटो नहीं';

  @override
  String get shNoMessages => 'अभी कोई संदेश नहीं';

  @override
  String get shNoPinned => 'अभी कोई याद पिन नहीं';

  @override
  String get commonRename => 'नाम बदलें';

  @override
  String shTheme(String name) {
    return '$name थीम';
  }

  @override
  String get shPin => 'याद पिन करें';

  @override
  String get shPinBody => 'एक-दूसरे को भेजी कोई एक चुनें';

  @override
  String get shNoMemories => 'अभी कोई याद नहीं';

  @override
  String get inOnDuosy => 'Duosy पर';

  @override
  String get inTogether => 'साथ';

  @override
  String get inFriendship => 'दोस्ती के';

  @override
  String get tallyTogether => 'साथ';

  @override
  String get tallyFriends => 'दोस्ती के';

  @override
  String get inWeeks => 'साथ बिताया समय, हफ़्ते-दर-हफ़्ते';

  @override
  String get inWho => 'कौन क्या करता है';

  @override
  String get inMood => 'मूड, पिछले 2 हफ़्ते';

  @override
  String get inNumbers => 'आँकड़ों में';

  @override
  String get inMoments => 'यादगार पल';

  @override
  String inStreak(String num, String num2) {
    return '$num दिन की स्ट्रीक · सबसे अच्छी $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिल वाले टैप',
      one: '1 दिल वाला टैप',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString प्यार वाले टैप',
      one: '1 प्यार वाला टैप',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Duosy पर जुड़े';

  @override
  String get inFirstPhoto => 'पहली फ़ोटो';

  @override
  String get inSendOne => 'एक भेजें!';

  @override
  String get in7 => '7 दिन की स्ट्रीक';

  @override
  String get in30 => '30 दिन की स्ट्रीक';

  @override
  String get in100 => '100 दिन की स्ट्रीक';

  @override
  String get inYear => 'पूरा एक साल';

  @override
  String get inBloom => 'पूरा खिल गया!';

  @override
  String get in100Mem => '100 साझा यादें';

  @override
  String get inFirstHang => 'पहली मुलाकात तय की और हुई';

  @override
  String get inFirstDate => 'पहली डेट तय की और हुई';

  @override
  String get inPlanOne => 'एक प्लान करें';

  @override
  String get inFirstLetter => 'पहली चिट्ठी खुली';

  @override
  String get inWriteOne => 'एक लिखें';

  @override
  String get in25 => '25 वजहें खुलीं';

  @override
  String get in50 => '50 रोज़ के सवाल';

  @override
  String inReached(String num, String total) {
    return '$total में से $num पूरे';
  }

  @override
  String get inOffline =>
      'इसके लिए इंटरनेट चाहिए। अपना कनेक्शन देखें, फिर टैप करके कोशिश करें।';

  @override
  String get inCounting => 'गिनती हो रही है';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '8 हफ़्तों में $countString चीज़ें साझा कीं',
      one: '8 हफ़्तों में 1 चीज़ साझा की',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'फ़ोटो, नोट, संदेश, चिट्ठियाँ, गुड नाइट और पूरे किए काम',
      'other': 'फ़ोटो, नोट, संदेश, प्यार भरे नोट, गुड नाइट और पूरे किए काम',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'फ़ोटो और नोट';

  @override
  String get inW2 => 'चैट के संदेश';

  @override
  String get inW3 => 'वजहें, चिट्ठियाँ और सरप्राइज़';

  @override
  String get inW4 => 'गुड नाइट';

  @override
  String get inW5 => 'पूरे किए काम';

  @override
  String get inWNone =>
      'शेयर करना शुरू करें, फिर यहाँ दिखेगा कि कौन क्या करता है।';

  @override
  String get inMoodNone => 'हर दिन अपना मूड बताएँ, आपका रुझान यहाँ दिखेगा 😊';

  @override
  String inCommonYou(String mood) {
    return 'आपका सबसे आम मूड: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return '$name का सबसे आम मूड: $mood';
  }

  @override
  String get inN1 => 'फ़ोटो, नोट और डूडल';

  @override
  String get inN2 => 'दिल वाले टैप';

  @override
  String get inN3 => 'प्यार वाले टैप';

  @override
  String get inN4 => 'साथ में दिए गए जवाब';

  @override
  String get inN5 => 'क्विज़ का औसत स्कोर';

  @override
  String inN6(String name) {
    return 'याद-मीटर (आप · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · औसत $avg ❤️';
  }

  @override
  String get inN7 => 'रातें जब आप दोनों ने गुड नाइट कहा';

  @override
  String get inN8 => 'वजहें, चिट्ठियाँ और सरप्राइज़';

  @override
  String get inMomentsNone =>
      'फ़ोटो पर रिएक्ट करें और अपनी कहानी में पल जोड़ें, वे यहाँ दिखेंगे।';

  @override
  String get clSpeaker => 'स्पीकर';

  @override
  String get clPhone => 'फ़ोन';

  @override
  String get clHeadphones => 'हेडफ़ोन';

  @override
  String clBusy(String name) {
    return '$name व्यस्त हैं';
  }

  @override
  String clLeft(String time) {
    return 'आज $time बाकी';
  }

  @override
  String get clGoChat => 'चैट पर जाएँ (कॉल चलती रहेगी)';

  @override
  String clOffline(String name) {
    return 'शायद $name का फ़ोन ऑफ़लाइन है';
  }

  @override
  String clMuted(String name) {
    return '$name ने म्यूट किया है';
  }

  @override
  String get clWeakYou => 'आपका कनेक्शन कमज़ोर है';

  @override
  String clWeak(String name) {
    return '$name का कनेक्शन कमज़ोर है';
  }

  @override
  String get clSettings => 'सेटिंग खोलें';

  @override
  String get clPath => 'अनुमतियाँ › माइक्रोफ़ोन › अनुमति दें';

  @override
  String get clUnmute => 'अनम्यूट करें';

  @override
  String get clMute => 'म्यूट करें';

  @override
  String get clEnd => 'खत्म करें';

  @override
  String get haOff =>
      'Duosy के नोटिफ़िकेशन बंद हैं, इसलिए कॉल की घंटी नहीं बज सकती। इन्हें चालू करें, फिर कॉल ऊपर दिखेगी।';

  @override
  String get haFull =>
      'कॉल को स्क्रीन के ऊपर और लॉक स्क्रीन पर दिखाने के लिए Android को आपकी मंज़ूरी चाहिए। Duosy के लिए “फ़ुल स्क्रीन नोटिफ़िकेशन की अनुमति दें” चालू करें।';

  @override
  String get haQuiet =>
      'कॉल अभी चुपचाप आने पर सेट हैं। “आने वाली कॉल” में पॉप-अप चालू करें (या इसे ज़रूरी पर सेट करें)।';

  @override
  String get haFloat =>
      'इस फ़ोन में नए ऐप आपकी अनुमति के बिना पॉप-अप नहीं दिखा सकते। “आने वाली कॉल” में “फ़्लोटिंग नोटिफ़िकेशन” / “बैनर” (और लॉक स्क्रीन) चालू करें, ताकि कॉल ऊपर दिखे।';

  @override
  String get haFine =>
      'कॉल को पहले से ऊपर दिखना चाहिए। अगर कोई नहीं दिखी, तो Duosy की नोटिफ़िकेशन सेटिंग में “आने वाली कॉल” देखें।';

  @override
  String get haTitle => 'कॉल को पॉप-अप होने दें';

  @override
  String get haHint => 'सेटिंग › नोटिफ़िकेशन › Duosy › आने वाली कॉल खोलें';

  @override
  String ocSemantics(String name, String status) {
    return '$name के साथ कॉल, $status। कॉल पर लौटने के लिए टैप करें।';
  }

  @override
  String get ocTap => 'लौटने के लिए टैप करें';

  @override
  String get pwCalls => 'हर दिन 1 घंटे की कॉल';

  @override
  String get pwPhotos => 'जितने चाहें फ़ोटो, नोट और डूडल';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'सवालों के सारे पैक — गहरी बातें, दूर का रिश्ता, चटपटे',
      'other': 'सवालों के सारे पैक — गहरी बातें, दूर का रिश्ता',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'जितने चाहें काउंटडाउन';

  @override
  String get pwMemories => 'हर याद, हमेशा के लिए';

  @override
  String get pwThemes => 'विजेट की सारी थीम और स्टिकर पैक';

  @override
  String get pwFreezes => 'महीने में 3 स्ट्रीक फ़्रीज़';

  @override
  String get pwH1 => 'हर दिन एक-दूसरे की आवाज़ सुनें';

  @override
  String get pwH2 => 'प्यार बहता रहे';

  @override
  String get pwH3 => 'हर चीज़ की गिनती करें';

  @override
  String get pwH4 => 'हर याद सँजोएँ';

  @override
  String get pwH5 => 'सवालों का हर पैक खोलें';

  @override
  String get pwH6 => 'विजेट को अपना बनाएँ';

  @override
  String pwWelcome(String name) {
    return 'Duosy Plus में आपका स्वागत है ✨ — $name के पास भी है';
  }

  @override
  String pwOne(String name) {
    return 'आपके और $name दोनों के लिए एक सब्सक्रिप्शन।';
  }

  @override
  String get pwYearly => 'सालाना';

  @override
  String get pwPerYear => '/ साल';

  @override
  String pwNote(String price) {
    return '$price / महीना · 50% की बचत';
  }

  @override
  String get pwBest => 'सबसे किफ़ायती';

  @override
  String get pwMonthly => 'मासिक';

  @override
  String get pwPerMonth => '/ महीना';

  @override
  String get pwCancel => 'कभी भी रद्द करें';

  @override
  String pwHave(String name, String emoji) {
    return 'आपके और $name के पास Duosy Plus है $emoji';
  }

  @override
  String get pwManage => 'सब्सक्रिप्शन मैनेज करें';

  @override
  String get pwDemoTurnOff => 'डेमो: Plus बंद करें';

  @override
  String get pwSubscribe => 'सब्सक्राइब करें';

  @override
  String pwPriceYear(String price) {
    return '$price/साल। Google Play में कभी भी रद्द करें।';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/महीना। Google Play में कभी भी रद्द करें।';
  }

  @override
  String get pwRestoring => 'खरीदारी वापस लाई जा रही है…';

  @override
  String get pwRestore => 'खरीदारी वापस लाएँ';

  @override
  String get pwOn => 'Plus चालू है';

  @override
  String get lkOffPin => 'लॉक बंद करने के लिए अपना PIN लिखें';

  @override
  String get lkOff => 'ऐप लॉक बंद है';

  @override
  String get lkOn => 'ऐप लॉक चालू है';

  @override
  String get lkNow => 'अपना अभी का PIN लिखें';

  @override
  String get lkChanged => 'PIN बदल गया';

  @override
  String get lkTitle => 'ऐप लॉक';

  @override
  String get lkLock => 'Duosy लॉक करें';

  @override
  String get lkAsk => 'इस फ़ोन पर खोलने के लिए PIN माँगें';

  @override
  String get lkFinger => 'फ़िंगरप्रिंट या चेहरा';

  @override
  String get lkQuicker => 'PIN से तेज़, PIN फिर भी चलता रहेगा';

  @override
  String get lkChange => 'PIN बदलें';

  @override
  String get lkAgain => 'छोड़ने के कितनी देर बाद फिर पूछें';

  @override
  String get lkRight => 'तुरंत';

  @override
  String get lkWidgets =>
      'विजेट और नोटिफ़िकेशन आपकी होम और लॉक स्क्रीन पर फिर भी दिखते हैं। PIN भूल गए? दोबारा साइन इन करने से लॉक बंद हो जाता है।';

  @override
  String lkTooMany(String time) {
    return 'बहुत बार कोशिश हुई। $time में फिर कोशिश करें।';
  }

  @override
  String get lkWrong => 'यह आपका PIN नहीं है';

  @override
  String get lkChoose => 'PIN चुनें';

  @override
  String get lkOnce => 'इसे एक बार और लिखें';

  @override
  String get lk4 => '4 अंक जो आपको याद रहें';

  @override
  String get lkSure => 'ताकि पक्का हो जाए कि सही है';

  @override
  String get lkNoMatch => 'दोनों मेल नहीं खाए। फिर से PIN चुनें।';

  @override
  String get lkOpen => 'Duosy खोलें';

  @override
  String get lkLocked => 'Duosy लॉक है';

  @override
  String get lkEnter => 'अपना PIN लिखें';

  @override
  String get lkForgot => 'PIN भूल गए?';

  @override
  String get lkForgotYour => 'अपना PIN भूल गए?';

  @override
  String get lkForgotBody =>
      'साइन आउट करें, फिर अपने अकाउंट से दोबारा साइन इन करें। इससे लॉक बंद हो जाता है, और आपका साझा किया कुछ भी नहीं खोता।';

  @override
  String lkTyped(String num, String total) {
    return '$total में से $num अंक लिखे';
  }

  @override
  String get lkUseFinger => 'फ़िंगरप्रिंट या चेहरे का इस्तेमाल करें';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString सेकंड',
      one: 'एक सेकंड',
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
      other: '$countString मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'दिन 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन $what',
      one: 'दिन $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'पौधा, चरण $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'पौधा, चरण $num, मुरझाया हुआ';
  }

  @override
  String get relToCouple => 'कपल में बदलें?';

  @override
  String get relToFriends => 'पक्के दोस्त में बदलें?';

  @override
  String relSwitchBody(String name) {
    return 'यह आप दोनों के लिए बदलेगा: रंग, सवालों के पैक और ऐप आप दोनों के बारे में कैसे बात करता है। $name को भी बदलाव दिखेगा।';
  }

  @override
  String get relSwitch => 'बदलें';

  @override
  String get relNowCouple => 'अब आप कपल हैं 💑';

  @override
  String get relNowFriends => 'अब आप पक्के दोस्त हैं 👯';

  @override
  String get relTogetherSince => 'कब से साथ';

  @override
  String get relFriendsSince => 'कब से दोस्त';

  @override
  String get relDateSaved => 'तारीख सेव हुई';

  @override
  String get relAnniversary => 'हमारी सालगिरह';

  @override
  String get relFriendiversary => 'हमारी दोस्ती की सालगिरह';

  @override
  String get relAdded => 'आपके काउंटडाउन में जुड़ गया 📅';

  @override
  String get relTitle => 'रिश्ता';

  @override
  String relYouAnd(String name) {
    return 'आप और $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'आज से साथ',
      'other': 'आज से दोस्त',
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
      other: '$countString दिन से साथ',
      one: '1 दिन से साथ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString दिन से दोस्त',
      one: '1 दिन से दोस्त',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return '$date को जुड़े';
  }

  @override
  String get relType => 'रिश्ते का प्रकार';

  @override
  String get relCouple => 'कपल';

  @override
  String get relBestFriends => 'पक्के दोस्त';

  @override
  String relShared(String name) {
    return '$name के साथ साझा। इससे रंग, सवालों के पैक और Duosy आप दोनों के बारे में कैसे बात करता है, यह तय होता है।';
  }

  @override
  String relIsMy(String name) {
    return '$name मेरे…';
  }

  @override
  String relNotPicked(String name) {
    return '$name ने अभी नहीं चुना कि आप उनके क्या हैं।';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name के लिए आप हैं: $label $emoji';
  }

  @override
  String get relNickname => 'निकनेम';

  @override
  String get relTheirNick => 'उनका निकनेम';

  @override
  String get relRemoveNick => 'निकनेम हटाएँ';

  @override
  String get relNickRemoved => 'निकनेम हटाया';

  @override
  String get relNickSaved => 'निकनेम सेव हुआ';

  @override
  String get relSaveNick => 'निकनेम सेव करें';

  @override
  String get relOnlyYou =>
      'यह सिर्फ़ आपको दिखता है। आपके ऐप और विजेट में उनके नाम की जगह यही दिखेगा।';

  @override
  String get relAddDate => 'वह तारीख जोड़ें जब आप साथ आए';

  @override
  String get relRemoveDate => 'तारीख हटाएँ';

  @override
  String get relDateRemoved => 'तारीख हटाई';

  @override
  String get relCountAnn => 'हमारी सालगिरह की गिनती करें';

  @override
  String get relCountFr => 'हमारी दोस्ती की सालगिरह की गिनती करें';

  @override
  String relConnectedOn(String date) {
    return 'Duosy में $date को जुड़े।';
  }

  @override
  String get relConnection => 'जुड़ाव';

  @override
  String relUnpairQ(String name) {
    return '$name से जोड़ी तोड़ें?';
  }

  @override
  String relUnpairBody(String name) {
    return 'आपकी साझा यादें, सवाल, काउंटडाउन और पौधा 7 दिन बाद मिट जाएँगे। तब तक आप दोनों उन्हें एक्सपोर्ट कर सकते हैं, या सब कुछ बचाने के लिए फिर से आपस में जुड़ सकते हैं। $name को इसकी सूचना मिलेगी।';
  }

  @override
  String get relUnpair => 'जोड़ी तोड़ें';

  @override
  String relUnpairFrom(String name) {
    return '$name से जोड़ी तोड़ें';
  }

  @override
  String get relUnpairWhat =>
      'आपकी साझा यादें, सवाल, काउंटडाउन और पौधा मिट जाते हैं';

  @override
  String get ppProfile => 'प्रोफ़ाइल';

  @override
  String get ppNot => 'जुड़े नहीं हैं';

  @override
  String get ppNotBody => 'अपने साथी की प्रोफ़ाइल देखने के लिए उनसे जुड़ें।';

  @override
  String get ppPhoto => 'प्रोफ़ाइल फ़ोटो';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji आपके $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'उनके लिए आप: $label';
  }

  @override
  String get ppCoupleChip => '💞 कपल';

  @override
  String get ppFriendsChip => '✨ पक्के दोस्त';

  @override
  String get ppMessage => 'संदेश';

  @override
  String get ppCall => 'कॉल';

  @override
  String get ppSnap => 'स्नैप भेजें';

  @override
  String get ppLove => 'प्यार भेजें';

  @override
  String ppHow(String name) {
    return '$name कैसे हैं';
  }

  @override
  String get ppNoMood => 'आज कोई मूड नहीं';

  @override
  String get ppNotSet => 'अभी नहीं बताया';

  @override
  String ppSet(String when) {
    return '$when बताया';
  }

  @override
  String get ppYouTwo => 'आप दोनों';

  @override
  String ppSince(String date) {
    return '$date से';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return '$num दिन की स्ट्रीक · सबसे अच्छी $num2';
  }

  @override
  String ppStreakYet(String num) {
    return '$num दिन की स्ट्रीक · अब तक की सबसे अच्छी';
  }

  @override
  String ppLast(String date) {
    return 'पिछली बार $date को साथ थे';
  }

  @override
  String get ppNick => 'निकनेम और आप एक-दूसरे को क्या कहते हैं';

  @override
  String get ppInSettings => 'रिश्ते की सेटिंग में';

  @override
  String get ppSameTime => 'आपके जैसा ही समय';

  @override
  String ppH(String num) {
    return '$num घं';
  }

  @override
  String ppMin(String num) {
    return '$num मि';
  }

  @override
  String ppAhead(String span) {
    return 'आपसे $span आगे';
  }

  @override
  String ppBehind(String span) {
    return 'आपसे $span पीछे';
  }

  @override
  String ppIts(String time) {
    return 'वहाँ $time बजे हैं';
  }

  @override
  String ppStatus(String when) {
    return 'स्टेटस · $when';
  }

  @override
  String mdSee(String name) {
    return '$name अब इसे देख सकते हैं';
  }

  @override
  String get mdTitle => 'मूड और स्टेटस';

  @override
  String mdTheirs(String name, String mood) {
    return '$name का मूड: $mood';
  }

  @override
  String get mdHow => 'आप कैसा महसूस कर रहे हैं?';

  @override
  String get mdStatus => 'स्टेटस';

  @override
  String get mdUpTo => 'आप क्या कर रहे हैं?';

  @override
  String get commonClear => 'साफ़ करें';

  @override
  String mdShare(String name) {
    return '$name को बताएँ';
  }

  @override
  String get alWhen => 'आप आख़िरी बार कब मिले थे?';

  @override
  String alSaved(String emoji) {
    return 'सेव हुआ $emoji';
  }

  @override
  String alTell(String name) {
    return 'Duosy को बताएँ कि आप $name से आख़िरी बार कब मिले थे, फिर विजेट समय गिनता रहेगा।';
  }

  @override
  String alLast(String when) {
    return 'आख़िरी बार मिले $when';
  }

  @override
  String alNow(String emoji) {
    return 'हम अभी साथ हैं $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'हर पल का आनंद लें $emoji';
  }

  @override
  String get alPick => 'चुनें कि आख़िरी बार कब मिले';

  @override
  String get alShows => 'यह क्या दिखाता है';

  @override
  String get alS1 => 'आप दोनों की सेव की यादों में से हर दिन एक अलग फ़ोटो';

  @override
  String alS2(String name) {
    return 'दिन की एक प्यारी सी लाइन, या $name का सबसे नया वन-टैप संदेश';
  }

  @override
  String get alS3 => 'आपको मिले कितना समय हुआ';

  @override
  String get wdAdd => 'होम स्क्रीन पर लगाएँ';

  @override
  String get alPath =>
      'होम स्क्रीन को देर तक दबाएँ → विजेट → Duosy → हमेशा मेरे साथ';

  @override
  String alChip(String emoji) {
    return '$emoji हमेशा मेरे साथ';
  }

  @override
  String get asNever => 'पिछली मुलाकात कब?';

  @override
  String asNow(String emoji) {
    return 'अभी साथ में $emoji';
  }

  @override
  String asHours(String num) {
    return '$num घं पहले मिले';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मिले $countString दिन हुए',
      one: 'मिले 1 दिन हुआ',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title आपकी होम स्क्रीन पर है $emoji';
  }

  @override
  String get wdTheme => 'थीम';

  @override
  String wdUnlock(String name) {
    return 'Plus के साथ $name खोलें';
  }

  @override
  String get wdAd => '24 घंटे आज़माने के लिए विज्ञापन देखें';

  @override
  String wdTrying(String name, String emoji) {
    return '24 घंटे के लिए $name आज़मा रहे हैं $emoji';
  }

  @override
  String wdUse(String name) {
    return 'मेरे विजेट पर $name लगाएँ';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'आपके विजेट अब $name हैं $emoji';
  }

  @override
  String get wdHelp => 'विजेट में मदद';

  @override
  String wdOnYour(String name) {
    return '$name, आपकी होम स्क्रीन पर';
  }

  @override
  String get wdTapSizes =>
      'साइज़ देखने के लिए विजेट पर टैप करें, या जोड़ने के लिए + दबाएँ';

  @override
  String get wdLatest => 'सबसे नई फ़ोटो';

  @override
  String get wdLove => 'प्यार वाली फ़ोटो';

  @override
  String wdLatestBody(String name) {
    return '$name की सबसे नई फ़ोटो, नोट या डूडल';
  }

  @override
  String get wdCountdown => 'काउंटडाउन';

  @override
  String get wdCountBody => 'आपके साथ होने में कितने दिन';

  @override
  String get wdStreakPlant => 'स्ट्रीक पौधा';

  @override
  String get wdLovePlant => 'प्यार का पौधा';

  @override
  String get wdPlantBody => 'आपका साझा पौधा और स्ट्रीक';

  @override
  String get wdAlwaysBody => 'एक याद, एक प्यारी लाइन, दूर रहने का समय';

  @override
  String get wdAdded => 'लगाया हुआ';

  @override
  String wdSizes(String num) {
    return '$num साइज़';
  }

  @override
  String wdIsAdded(String title) {
    return '$title लगा हुआ है';
  }

  @override
  String wdAddNamed(String title) {
    return '$title लगाएँ';
  }

  @override
  String wdWaiting(String name) {
    return '$name की पहली फ़ोटो का इंतज़ार';
  }

  @override
  String get wdAddDate => 'तारीख जोड़ें';

  @override
  String get wdToday => 'आज!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दिन, $title तक',
      one: 'दिन, $title तक',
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
      other: 'दिन',
      one: 'दिन',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 दिन 1';

  @override
  String get wdThinking => 'तुम्हारी याद आ रही है 💭';

  @override
  String get wdNextUp => '🎉 अगला';

  @override
  String get wdNextDate => '💕 अगली डेट';

  @override
  String get wdOurStreak => '🌱 हमारी स्ट्रीक का पौधा';

  @override
  String get wdOurLove => '🌱 हमारे प्यार का पौधा';

  @override
  String get wdStartStreak => 'आज अपनी स्ट्रीक शुरू करें 🌱';

  @override
  String get wdNeeds => 'थोड़ा प्यार चाहिए 💧';

  @override
  String get wdAtSize =>
      'इसी साइज़ में लगा है। साइज़ बदलने के लिए वहाँ देर तक दबाएँ।';

  @override
  String wdAddedSize(String size) {
    return '$size लगा दिया। देर तक दबाएँ और किनारे खींचें।';
  }

  @override
  String get wdAnother => 'एक और लगाएँ';

  @override
  String get wdHow => 'कैसे लगाएँ';

  @override
  String wdDrop(String title) {
    return '“$title” सही जगह पर';
  }

  @override
  String get wdSetMet => 'बताएँ आख़िरी बार कब मिले';

  @override
  String get ugTime => 'अपडेट का समय आ गया';

  @override
  String get ugBody =>
      'Duosy का यह वर्शन इतना पुराना है कि आपके साथी के साथ नहीं चल सकता। जारी रखने के लिए अपडेट करें — आपका साझा किया सब कुछ सुरक्षित है।';

  @override
  String get ugUpdate => 'Duosy अपडेट करें';

  @override
  String get uiLoading => 'लोड हो रहा है';

  @override
  String get uiOffline => 'इंटरनेट नहीं है · लौटते ही आपका भेजा चला जाएगा';

  @override
  String get uiOnline => 'फिर से ऑनलाइन';

  @override
  String get uiHide => 'इसे छिपाएँ';

  @override
  String get uiNotNow => 'अभी नहीं';

  @override
  String uiOf(String num, String total) {
    return '$total में से $num पूरे';
  }

  @override
  String get wdOnHomeShort => 'आपकी होम स्क्रीन पर';

  @override
  String get appTagline => 'कपल और बेस्टी का ऐप';

  @override
  String get ntPerson => 'आपका साथी';

  @override
  String ntCallWith(String name) {
    return '$name के साथ कॉल';
  }

  @override
  String get ntMissedCall => 'मिस्ड कॉल';

  @override
  String get ntCallBack => 'वापस कॉल करें';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString नए संदेश',
      one: '1 नया संदेश',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'गुप्त चाहने वाला 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name ने आपको नोट भेजा',
      'doodle': '$name ने आपको डूडल भेजा',
      'location': '$name ने बताया कि वे कहाँ हैं',
      'other': '$name ने आपको फ़ोटो भेजी',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'गुप्त चाहने वाले ने आपको नोट भेजा 🕵️',
      'doodle': 'गुप्त चाहने वाले ने आपको डूडल भेजा 🕵️',
      'location': 'गुप्त चाहने वाले ने बताया कि वे कहाँ हैं 🕵️',
      'other': 'गुप्त चाहने वाले ने आपको फ़ोटो भेजी 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'यह अब आपकी होम स्क्रीन पर है';

  @override
  String get ntTapOneBack => 'बदले में भेजने के लिए टैप करें';

  @override
  String get ntTapBack => 'उन्हें बताने के लिए आप भी टैप करें।';

  @override
  String get ntRevealed => 'जवाब खुल गए! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'देखें $name ने “$question” पर क्या कहा';
  }

  @override
  String get ntMissRevealed => 'याद-मीटर खुल गया 🥺';

  @override
  String ntMissHow(String name) {
    return '$name की कितनी याद आ रही है?';
  }

  @override
  String get ntMissWho => 'देखें किसे ज़्यादा याद आ रही है';

  @override
  String ntMissAnswered(String name) {
    return '$name जवाब दे चुके हैं। उनका जवाब देखने के लिए अपना दें 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return '$name की ओर से एक नई वजह $emoji';
  }

  @override
  String get ntReasonReady => 'आज की वजह तैयार है। पढ़ने के लिए टैप करें।';

  @override
  String ntLetter(String name, String emoji) {
    return '$name की एक चिट्ठी अभी खुली है $emoji';
  }

  @override
  String get ntRead => 'पढ़ने के लिए टैप करें';

  @override
  String ntSurprise(String name) {
    return '$name ने आपको सरप्राइज़ भेजा 🎁';
  }

  @override
  String get ntUnwrap => 'खोलने के लिए टैप करें';

  @override
  String ntGoodnight(String name) {
    return '$name ने गुड नाइट कहा 🌙';
  }

  @override
  String get ntSweet => 'आप दोनों को मीठे सपने 💫';

  @override
  String get ntSayBack => 'आप भी गुड नाइट कहें';

  @override
  String ntGuessed(String name) {
    return '$name ने अंदाज़ा लगा लिया 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name ने आपको खेल भेजा — आपकी बारी!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name ने पूरा किया — आपकी बारी!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'उनका स्कोर $num/$total। नतीजे देखें';
  }

  @override
  String get ntGameHow => 'आप उन्हें कितना जानते हैं?';

  @override
  String ntBegan(String time) {
    return 'यह $time बजे शुरू हुआ';
  }

  @override
  String get ntOnline => 'ऑनलाइन';

  @override
  String get ntInPerson => 'मिलकर';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'मिलने का समय हो गया!',
      'romantic': 'आपकी डेट का समय हो गया!',
      'meetup': 'मुलाकात का समय हो गया!',
      'trip': 'आपकी ट्रिप का समय हो गया!',
      'call': 'आपकी कॉल का समय हो गया!',
      'birthday': 'आज जन्मदिन है!',
      'anniversary': 'आज आपकी सालगिरह है!',
      'other': 'समय हो गया!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'आज आप मिल रहे हैं!',
      'romantic': 'आज आपकी डेट है!',
      'meetup': 'आज आपकी मुलाकात है!',
      'trip': 'आज आपकी ट्रिप शुरू है!',
      'call': 'आज आपकी कॉल है!',
      'birthday': 'आज जन्मदिन है!',
      'anniversary': 'आज आपकी सालगिरह है!',
      'other': 'आज ही है!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date को';
  }

  @override
  String get adSponsored => 'प्रायोजित';

  @override
  String adRewardCountdown(String seconds) {
    return 'टेस्ट विज्ञापन — $seconds सेकंड में आपका इनाम अनलॉक होगा';
  }

  @override
  String get adSkipNoReward => 'छोड़ें (बिना इनाम के)';

  @override
  String get pwDemoNoCharge => 'डेमो मोड: कोई असली भुगतान नहीं।';

  @override
  String get pwDemoNothingRestore =>
      'डेमो मोड में बहाल करने के लिए कोई खरीदारी नहीं है';

  @override
  String get widgetHelpSamsungBattery =>
      'सेटिंग → ऐप्लिकेशन → Duosy → बैटरी → बिना पाबंदी';

  @override
  String get widgetHelpXiaomiAutostart =>
      'सेटिंग → ऐप्लिकेशन → ऐप्लिकेशन प्रबंधन → Duosy → अपने-आप शुरू: चालू';

  @override
  String get widgetHelpXiaomiBattery => 'बैटरी सेवर → कोई पाबंदी नहीं';

  @override
  String get widgetHelpOppoBattery =>
      'सेटिंग → बैटरी → Duosy → बैकग्राउंड गतिविधि की अनुमति दें';

  @override
  String get widgetHelpOppoAutostart =>
      'सेटिंग → ऐप्लिकेशन → Duosy → अपने-आप लॉन्च: चालू';

  @override
  String get widgetHelpVivoBattery =>
      'सेटिंग → बैटरी → बैकग्राउंड में बिजली की खपत → Duosy: अनुमति दें';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → ऐप्लिकेशन प्रबंधक → अपने-आप शुरू → Duosy: चालू';

  @override
  String get widgetHelpPixelBattery =>
      'सेटिंग → ऐप्लिकेशन → Duosy → ऐप्लिकेशन का बैटरी इस्तेमाल → बिना पाबंदी';

  @override
  String get startupTitle => 'फिर से कोशिश करें';

  @override
  String get startupErrorBody =>
      'Duosy शुरू नहीं हो सका। कृपया फिर से कोशिश करें।';

  @override
  String get startupTimeoutBody =>
      'Duosy को शुरू होने में उम्मीद से ज़्यादा समय लग रहा है। कृपया फिर से कोशिश करें।';

  @override
  String get diagTitle => 'विजेट की स्थिति';

  @override
  String get diagIntro =>
      'जानें कि होम स्क्रीन के विजेट अपडेट में देरी क्यों हो सकती है।';

  @override
  String get diagLastUpdate => 'विजेट डेटा का पिछला अपडेट';

  @override
  String get diagNever => 'अभी कोई अपडेट दर्ज नहीं है';

  @override
  String get diagSyncHint =>
      'इस फ़ोन पर सहेजा गया; होम स्क्रीन बाद में अपडेट हो सकती है।';

  @override
  String get diagPending => 'लंबित संदेश';

  @override
  String get diagQueueHint =>
      'सहेजे गए संदेश इंटरनेट का इंतज़ार करते हैं। असफल चैट संदेश दोबारा भेजने के लिए चैट खोलें।';

  @override
  String get diagNotifications => 'नोटिफ़िकेशन की अनुमति';

  @override
  String get diagAllowed => 'अनुमति है';

  @override
  String get diagBlocked => 'बंद हैं';

  @override
  String get diagUnknown => 'जाँच नहीं हो सकी';

  @override
  String get diagBattery => 'बैकग्राउंड गतिविधि';

  @override
  String get diagBatteryRestricted => 'बैकग्राउंड इस्तेमाल सीमित है';

  @override
  String get diagBatterySaver => 'बैटरी सेवर चालू है';

  @override
  String get diagBatteryExempt => 'बैटरी ऑप्टिमाइज़ेशन से छूट है';

  @override
  String get diagBatteryOptimized => 'बैटरी ऑप्टिमाइज़ेशन चालू है';

  @override
  String get diagBatteryHint =>
      'फ़ोन की बैटरी या ऑटोस्टार्ट सेटिंग से भी अपडेट में देरी हो सकती है।';

  @override
  String get diagRefresh => 'फिर जाँचें';

  @override
  String get diagChecking => 'जाँच जारी है…';

  @override
  String get diagSettingsFailed =>
      'सेटिंग नहीं खुल सकीं। अपने फ़ोन के लिए दी गई मदद देखें।';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending प्रतीक्षा में · $failed असफल';
  }

  @override
  String get metricsTitle => 'इस्तेमाल और परफ़ॉर्मेंस';

  @override
  String get metricsBody =>
      'पेयरिंग, विजेट सेटअप और गति का वैकल्पिक Firebase मापन। इसमें ऐप इंस्टेंस आईडी इस्तेमाल होती है, आपके संदेश, फ़ोटो, नाम या आमंत्रण कोड नहीं। शुरुआत में बंद है; कभी भी बदलें।';

  @override
  String get metricsSaveFailed => 'आपकी पसंद सेव नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get previewTitle => 'नोटिफ़िकेशन प्रीव्यू';

  @override
  String get previewHint =>
      'इस फ़ोन पर लॉक और अनलॉक दोनों स्थितियों में लागू। निजी मोड में फ़ोटो और चैट हेड छिपेंगे। Android और जानकारी छिपा सकता है। विजेट और अलार्म स्क्रीन अलग हैं।';

  @override
  String get previewFull => 'पूरा कॉन्टेंट';

  @override
  String get previewFullHint => 'भेजने वाले का नाम, संदेश और फ़ोटो दिखाएँ।';

  @override
  String get previewName => 'सिर्फ़ नाम';

  @override
  String get previewNameHint =>
      'नाम के साथ सामान्य संदेश दिखाएँ। भेजने वाला अज्ञात हो तो Duosy दिखेगा।';

  @override
  String get previewGeneric => 'सामान्य संदेश';

  @override
  String get previewGenericHint =>
      'नाम, निजी टेक्स्ट या फ़ोटो के बिना Duosy और सामान्य संदेश दिखाएँ।';

  @override
  String get previewSaving => 'सेव हो रहा है…';

  @override
  String get previewSaveFailed =>
      'सेव नहीं हो सका। इंटरनेट से जुड़कर फिर कोशिश करें।';

  @override
  String get ntPrivatePreview => 'नोटिफ़िकेशन देखने के लिए Duosy खोलें।';

  @override
  String get libraryTitle => 'चैट में खोजें';

  @override
  String get libraryRefresh => 'रीफ़्रेश करें';

  @override
  String get librarySearch => 'मैसेज और कैप्शन खोजें';

  @override
  String get libraryAll => 'सभी';

  @override
  String get libraryStarred => 'तारांकित';

  @override
  String get libraryText => 'टेक्स्ट';

  @override
  String get libraryPhotos => 'फ़ोटो';

  @override
  String get libraryVoice => 'आवाज़';

  @override
  String get libraryPrivateHint =>
      'सितारे आपके खाते में निजी रूप से सिंक होते हैं। इससे गायब होने वाले मैसेज सुरक्षित नहीं रहते।';

  @override
  String get libraryHint =>
      'खोज इसी डिवाइस पर होती है। और पीछे खोजने के लिए पुराने मैसेज लोड करें।';

  @override
  String get libraryError => 'मैसेज लोड नहीं हुए। रीफ़्रेश करें।';

  @override
  String get libraryStarEmpty => 'कोई उपलब्ध तारांकित मैसेज नहीं।';

  @override
  String get libraryEmpty => 'लोड किए इतिहास में कोई मेल नहीं।';

  @override
  String get libraryOffline =>
      'कैश किया इतिहास दिख रहा है। नए नतीजों के लिए कनेक्ट करके रीफ़्रेश करें।';

  @override
  String get libraryStop => 'रोकें';

  @override
  String get libraryOlder => 'पुराने मैसेज खोजें';

  @override
  String get librarySearching => 'पुराने मैसेज खोजे जा रहे हैं…';

  @override
  String get libraryUnstar => 'सितारा हटाएँ';

  @override
  String get libraryStar => 'निजी सितारा लगाएँ';

  @override
  String get libraryStarFailed => 'सितारा अपडेट नहीं हुआ। फिर कोशिश करें।';

  @override
  String get libraryUnavailable => 'यह मैसेज या चैट अब उपलब्ध नहीं है।';
}
