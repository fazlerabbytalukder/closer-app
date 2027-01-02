// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navTogether => 'معًا';

  @override
  String get navSend => 'إرسال';

  @override
  String get navSendHint => 'إرسال إلى الأداة على هاتف شخصك المفضل';

  @override
  String get navMemories => 'الذكريات';

  @override
  String get navMe => 'أنا';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonOk => 'حسنًا';

  @override
  String get commonSomethingWrong => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get commonOn => 'مفعّل';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString يوم',
      many: '$countString يومًا',
      few: '$countString أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'شخصك المفضل';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'تجاهل هذه الرسالة؟',
      'surprise': 'تجاهل هذه المفاجأة؟',
      'changes': 'تجاهل التغييرات؟',
      'question': 'تجاهل هذا السؤال؟',
      'other': 'تجاهل هذا؟',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'ستفقد ما كتبته هنا.';

  @override
  String get discardOk => 'تجاهل';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'حبيبتي',
      'boyfriend': 'حبيبي',
      'partner': 'شريك الحياة',
      'wife': 'زوجتي',
      'husband': 'زوجي',
      'fiance': 'خطوبة',
      'best_friend': 'أعز صديق',
      'bff': 'أصدقاء للأبد',
      'bestie': 'الأقرب إلى قلبي',
      'sibling': 'مثل الإخوة',
      'other': 'شريك الحياة',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'غير متصل بأحد';

  @override
  String meIsYour(String name, String label) {
    return '$name بالنسبة لك: $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'أنت و$name حبيبان';
  }

  @override
  String meFriendsWith(String name) {
    return 'أنت و$name أعز صديقين';
  }

  @override
  String get meSinceToday => 'منذ اليوم';

  @override
  String meSinceDate(String date) {
    return 'منذ $date';
  }

  @override
  String get meSetMood => 'اختر مزاجك';

  @override
  String meAddStatus(String name) {
    return 'أضف حالة ليراها $name';
  }

  @override
  String get meWidgets => 'الأدوات';

  @override
  String get meWidgetsThemes => 'أدواتي وسماتي';

  @override
  String get widgetHelpTitle => 'الأداة لا تتحدّث؟';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String mePartnerProfile(String name) {
    return 'ملف $name';
  }

  @override
  String get settingsRelationship => 'العلاقة';

  @override
  String get meInsights => 'قصتنا بالأرقام';

  @override
  String get meNotificationsAppearance => 'الإشعارات والمظهر';

  @override
  String get privacyTitle => 'الخصوصية والبيانات';

  @override
  String get helpTitle => 'المساعدة والملاحظات';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get meDemoMode => 'الوضع التجريبي (على هذا الهاتف)';

  @override
  String get meEditProfile => 'تعديل الملف الشخصي';

  @override
  String get mePlusActive => 'Duosy Plus مفعّل';

  @override
  String get mePlusGet => 'احصل على Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'مشترك مع $name';
  }

  @override
  String get mePlusPitch => 'إرسال بلا حدود، كل الحزم، وكل ذكرى، لكما معًا';

  @override
  String get settingsRelationshipRow => 'نوع العلاقة والألقاب والذكرى السنوية';

  @override
  String get settingsCouple => 'حبيبان';

  @override
  String get settingsBestFriends => 'أعز الأصدقاء';

  @override
  String get settingsNicknameFriends => 'اللقب، أصدقاء منذ';

  @override
  String get settingsNicknameCouple => 'اللقب، معًا منذ';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsTaps => 'نقرات «أفكر فيك»';

  @override
  String get settingsDailyQuestion => 'سؤال اليوم';

  @override
  String get settingsChat => 'الدردشة وتصبح على خير';

  @override
  String get settingsReminders => 'تذكيرات النبتة والتقويم';

  @override
  String get settingsPhotos => 'الصور والملاحظات والرسومات';

  @override
  String get settingsPhotosHint =>
      'تصل دائمًا إلى أداتك. يمكنك تغيير الصوت من إعدادات Android.';

  @override
  String get settingsAlwaysOn => 'مفعّل دائمًا';

  @override
  String get settingsQuietHours => 'ساعات الهدوء';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · تتحدّث الأداة بصمت رغم ذلك';
  }

  @override
  String get settingsQuietOff => 'إيقاف الإشعارات مؤقتًا في الليل';

  @override
  String get settingsFrom => 'من';

  @override
  String get settingsTo => 'إلى';

  @override
  String get settingsQuietStartSame => 'اختر بداية مختلفة عن النهاية';

  @override
  String get settingsQuietEndSame => 'اختر نهاية مختلفة عن البداية';

  @override
  String get settingsAllowNotifications => 'السماح بالإشعارات';

  @override
  String get settingsAndroidPermission => 'إذن Android';

  @override
  String get settingsNotificationsOn => 'الإشعارات مفعّلة';

  @override
  String get settingsNotificationsOff =>
      'الإشعارات متوقفة. يمكنك تفعيلها هنا في أي وقت.';

  @override
  String get settingsTurnOnAllow => 'فعّل «السماح بالإشعارات» لتطبيق Duosy';

  @override
  String get settingsEnableInAndroid => 'فعّل الإشعارات من إعدادات Android';

  @override
  String get settingsCallPopup => 'نافذة المكالمة الواردة';

  @override
  String get settingsCallPopupHint => 'اسمح للمكالمات بالظهور فوق الشاشة';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSheetHint =>
      'لتطبيق Duosy على هذا الهاتف. لغة شخصك المفضل لا تتغيّر.';

  @override
  String get settingsLanguagePhone => 'مثل لغة الهاتف';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsThemeSystem => 'حسب النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsTextSize => 'حجم النص يتبع إعداد حجم الخط في Android.';

  @override
  String get signOutTitle => 'تسجيل الخروج؟';

  @override
  String get signOutBody =>
      'ستعرض أدواتك «افتح Duosy للاتصال» حتى تسجّل الدخول من جديد.';

  @override
  String get deleteTitle => 'حذف حسابك؟';

  @override
  String get deleteBody =>
      'سيُحذف نهائيًا ملفك وكل ما أرسلته والربط بينكما. لا يمكن التراجع عن ذلك.';

  @override
  String get deleteOk => 'حذف نهائي';

  @override
  String get deleteProgress => 'جارٍ حذف حسابك… قد يستغرق ذلك بضع دقائق.';

  @override
  String get exportBusy =>
      'ما زال التصدير قيد التجهيز. سيُفتح عندما يصبح جاهزًا.';

  @override
  String get exportStarted =>
      'جارٍ التصدير… قد يستغرق ذلك بضع دقائق. سيُفتح عندما يصبح جاهزًا.';

  @override
  String get exportEmpty => 'لا يوجد ما يمكن تصديره بعد';

  @override
  String get exportShareText => 'تصدير ذكريات Duosy';

  @override
  String get privacyOnPhone => 'على هذا الهاتف';

  @override
  String get privacyAppLock => 'قفل التطبيق';

  @override
  String get privacyAppLockHint => 'طلب رمز PIN لفتح Duosy';

  @override
  String get privacyYourMemories => 'ذكرياتك';

  @override
  String get privacyExport => 'تصدير ذكرياتنا';

  @override
  String get privacyExportHint => 'الصور + ملف JSON';

  @override
  String privacyUnpair(String name) {
    return 'فك الربط مع $name';
  }

  @override
  String get privacyUnpairHint => 'تُحذف الذكريات المشتركة بعد 7 أيام';

  @override
  String privacyUnpairTitle(String name) {
    return 'فك الربط مع $name؟';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'ستُحذف ذكرياتكما وأسئلتكما والعد التنازلي والنبتة بعد 7 أيام. حتى ذلك الحين يمكنكما تصديرها، أو الربط معًا من جديد للاحتفاظ بكل شيء. سيصل إشعار إلى $name.';
  }

  @override
  String get privacyUnpairOk => 'فك الربط';

  @override
  String get privacyAccount => 'الحساب';

  @override
  String get privacyDelete => 'حذف حسابي';

  @override
  String get privacyDeleteHint => 'نهائيًا، مع كل ما أرسلته';

  @override
  String get privacyLegal => 'الشؤون القانونية';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get privacyTerms => 'شروط الاستخدام';

  @override
  String get privacyByDesign => 'خصوصية من الأساس';

  @override
  String privacyPromise(String name) {
    return 'لا ملفات عامة ولا بحث ولا غرباء. وحدكما أنت و$name تريان ما تشاركانه. تُزال بيانات الموقع من الصور. البيانات مشفّرة أثناء النقل وعند التخزين (وليس من طرف إلى طرف).';
  }

  @override
  String get privacyNoStrangers => 'لا غرباء';

  @override
  String get privacyNoLocation => 'بلا موقع في الصور';

  @override
  String get privacyEncrypted => 'مشفّر';

  @override
  String get helpCommon => 'أسئلة شائعة';

  @override
  String get helpFastQ => 'ما سرعة وصول الصور؟';

  @override
  String get helpFastA =>
      'عادةً خلال ثوانٍ قليلة. بعض الهواتف تؤخّر العمل في الخلفية لتوفير البطارية، راجع «الأداة لا تتحدّث؟».';

  @override
  String get helpPlusQ => 'هل Duosy Plus مشترك بيننا؟';

  @override
  String get helpPlusA =>
      'نعم. اشتراك واحد يكفيكما معًا. إذا فككتما الربط، يبقى Plus لمن اشتراه.';

  @override
  String get helpConnectQ => 'كيف نتصل ببعضنا؟';

  @override
  String get helpConnectA =>
      'ينقر أحدكما على «ادعُ شخصك المفضل» ويرسل الرمز المكوّن من 6 خانات (أو الرابط). وينقر الآخر على «لديّ رمز» ويُدخله. تتصلان فور قبول الرمز، كحبيبين أو كأعز صديقين، حسب اختيار صاحب الدعوة. يمكنكما تغيير نوع العلاقة لاحقًا من الإعدادات ← العلاقة.';

  @override
  String get helpStreakQ => 'ما الذي يُحسب في السلسلة؟';

  @override
  String get helpStreakA =>
      'إرسال أي شيء، أو نقرة قلب، أو الإجابة عن سؤال اليوم. يُحسب اليوم عندما يفعل كلاكما شيئًا.';

  @override
  String get helpChangeQ => 'هل يمكنني تغيير شخصي المفضل؟';

  @override
  String get helpChangeA =>
      'فك الربط من الخصوصية والبيانات، ثم ادعُ شخصًا آخر.';

  @override
  String get helpTouch => 'تواصل معنا';

  @override
  String get helpReport => 'الإبلاغ عن مشكلة';

  @override
  String get helpReportHint => 'أخبرنا بما حدث';

  @override
  String get helpRate => 'قيّم Duosy';

  @override
  String get helpRateHint => 'هذا يساعدنا كثيرًا على النمو';

  @override
  String get helpHeroTitle => 'كيف يمكننا المساعدة؟';

  @override
  String get helpHeroBody =>
      'إجابات سريعة في الأسفل، أو اكتب لنا. نقرأ كل رسالة.';

  @override
  String get widgetHelpRefresh => 'تحديث أدواتي الآن';

  @override
  String get widgetHelpRefreshed => 'تم تحديث الأدوات';

  @override
  String get widgetHelpStuck =>
      'ما زالت المشكلة قائمة؟ أزل الأداة وأضفها من جديد، أو أعد تشغيل هاتفك. فتح Duosy يحدّث الأداة دائمًا.';

  @override
  String get widgetHelpNote =>
      'بعض الهواتف توقف التطبيقات في الخلفية لتوفير البطارية، فتتأخر الأداة. هذه الخطوات تحل المشكلة على معظم الأجهزة:';

  @override
  String get chatHeads => 'فقاعات الدردشة';

  @override
  String get chatHeadsOff =>
      'تظهر الرسائل فوق التطبيقات الأخرى، كما في Messenger';

  @override
  String get chatHeadsOn => 'تظهر الرسائل فوق التطبيقات الأخرى · انقر للدردشة';

  @override
  String get chatHeadsBlocked =>
      'الفقاعات متوقفة لتطبيق Duosy · انقر على «سماح»';

  @override
  String get chatHeadsAllow => 'سماح';

  @override
  String get bubbleNotPaired => 'افتح Duosy أولًا للاتصال بشخصك المفضل 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'الإعدادات ← البطارية ← حدود الاستخدام في الخلفية ← أزل Duosy من «التطبيقات النائمة»';

  @override
  String get widgetHelpXiaomiLock =>
      'في التطبيقات الأخيرة، اضغط مطولًا على Duosy ← اقفله';

  @override
  String get widgetHelpHuaweiManual =>
      'الإعدادات ← البطارية ← تشغيل التطبيقات ← Duosy ← الإدارة يدويًا، وفعّل الخيارات الثلاثة';

  @override
  String get widgetHelpPixel => 'Google Pixel وغيرها';

  @override
  String get homeFindWidgets => 'ستجد الأدوات في تبويب «أنا»';

  @override
  String homeLatestFrom(String name) {
    return 'آخر ما وصل من $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString بانتظار الإرسال · ستُرسل عند عودة الاتصال';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'تعذّر إرسال صورتك',
      'note': 'تعذّر إرسال ملاحظتك',
      'doodle': 'تعذّر إرسال رسمتك',
      'voice_message': 'تعذّر إرسال رسالتك الصوتية',
      'heart_tap': 'تعذّر إرسال نقرة القلب',
      'letter': 'تعذّر إرسال رسالتك',
      'surprise': 'تعذّر إرسال مفاجأتك',
      'answer': 'تعذّر إرسال إجابتك',
      'snap': 'تعذّر إرسال السناب',
      'tap': 'تعذّر إرسال نقرتك',
      'other': 'تعذّر إرسال رسالتك',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'عدد ما تعذّر إرساله: $countString';
  }

  @override
  String get homeMorning => 'صباح الخير';

  @override
  String get homeHey => 'أهلًا';

  @override
  String get homeEvening => 'مساء الخير';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting، $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return 'مزاج $name: $mood';
  }

  @override
  String homeReady(String name) {
    return 'ما رأيك بيوم جميل مع $name؟';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'سعادة',
      'Loved': 'حب',
      'Sleepy': 'نعاس',
      'Sick': 'مرض',
      'Stressed': 'توتر',
      'Excited': 'حماس',
      'Sad': 'حزن',
      'Busy': 'انشغال',
      'Calm': 'هدوء',
      'Hungry': 'جوع',
      'Cold': 'برد',
      'Tired': 'تعب',
      'other': 'سعادة',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'السلسلة';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يوم',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'النبتة';

  @override
  String get homePlantWilted => 'تحتاج إلى حب';

  @override
  String get homePlantOf => 'من 8 نمت';

  @override
  String get homeCountdown => 'العد التنازلي';

  @override
  String get homeNextUp => 'القادم';

  @override
  String get homeNextDate => 'الموعد القادم';

  @override
  String get homeToday => 'اليوم';

  @override
  String get homeAddOne => 'أضف واحدًا';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم متبقٍ',
      many: 'يومًا متبقيًا',
      few: 'أيام متبقية',
      two: 'يوم متبقٍ',
      one: 'يوم متبقٍ',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'أنت و$name';
  }

  @override
  String get homeSendPhoto => 'أرسل صورة';

  @override
  String homeSendPhotoHint(String name) {
    return 'تظهر على الشاشة الرئيسية لدى $name';
  }

  @override
  String get homeAnswerToday => 'أجب عن سؤال اليوم';

  @override
  String get homeNewQuestion => 'سؤال جديد كل صباح';

  @override
  String get homeSendTap => 'أرسل نقرة قلب';

  @override
  String get homeSendTapHint => 'اهتزاز خفيف يقول «أفكر فيك»';

  @override
  String homeWillFeel(String name, String emoji) {
    return 'سيصل هذا الإحساس إلى $name $emoji';
  }

  @override
  String get homeProgress => 'تقدّم اليوم';

  @override
  String get homeAllDone => 'تم كل شيء 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'بقي $countString';
  }

  @override
  String homeNext(String title) {
    return 'التالي: $title';
  }

  @override
  String get homeRituals => 'طقوس اليوم';

  @override
  String get homeWidgetNudge =>
      'أضف أداة Duosy إلى شاشتك الرئيسية حتى لا يفوتك شيء';

  @override
  String homeWaitingPhoto(String name) {
    return 'بانتظار أول صورة من $name';
  }

  @override
  String get homeSendFirst => 'لمَ لا تبدأ أنت وترسل صورة؟';

  @override
  String get homeSecret => 'معجب سري';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'آخر ما وصل من $name. $caption. افتح للرد';
  }

  @override
  String get homeReply => 'رد';

  @override
  String homeTapSent(String label, String emoji) {
    return 'تم إرسال «$label» $emoji';
  }

  @override
  String get homeHeartTap => 'نقرة قلب';

  @override
  String get homeLoveTap => 'نقرة حب';

  @override
  String homeThinkingOf(String name) {
    return 'تفكر في $name؟';
  }

  @override
  String get homeTapHint => 'انقر على القلب، أو أرسل رسالة صغيرة';

  @override
  String homeTapSpoken(String name) {
    return 'أرسل نقرة «أفكر فيك» إلى $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'قلب',
      'thinking': 'أفكر فيك',
      'miss': 'أشتاق إليك',
      'hug': 'عناق',
      'kiss': 'قبلة',
      'proud': 'فخر بك',
      'love': 'أحبك',
      'other': 'قلب',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': 'من $name: أفكر فيك طوال الوقت',
      'miss': 'من $name: أشتاق إليك كثيرًا',
      'hug': 'وصلك عناق دافئ كبير من $name',
      'kiss': 'وصلتك قبلة من $name',
      'proud': 'من $name: كم أنا فخور بك',
      'love': 'من $name: أحبك',
      'other': 'من $name: أفكر فيك',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'أجبتما معًا، انقر لترى! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'بانتظار $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return 'وصلت إجابة $name. حان دورك!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'أجب لتفتح إجابة $name';
  }

  @override
  String get homeQuestionOfDay => 'سؤال اليوم';

  @override
  String get homeChat => 'الدردشة';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'الدردشة، غير مقروء: $countString';
  }

  @override
  String homeSaidGoodnight(String name) {
    return 'وصلتك تصبح على خير من $name 💤';
  }

  @override
  String get homeGoodnight => 'طقس تصبح على خير';

  @override
  String get homeGoodnightHint => 'شارك أجمل لحظة في يومك';

  @override
  String homeLetterOpened(String name) {
    return 'فُتحت للتو رسالة من $name';
  }

  @override
  String homeSurprise(String name) {
    return 'وصلتك مفاجأة من $name';
  }

  @override
  String homeReason(String name) {
    return 'وصل سبب اليوم من $name';
  }

  @override
  String get homeTapOpen => 'انقر للفتح';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'انقر للفتح · في الانتظار أيضًا: $countString';
  }

  @override
  String get homeOnThisDay => 'في مثل هذا اليوم';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $countString سنة',
      many: 'قبل $countString سنة',
      few: 'قبل $countString سنوات',
      two: 'قبل سنتين',
      one: 'قبل سنة',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'الآن';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'قبل $countString د';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'قبل $countString س';
  }

  @override
  String get agoYesterday => 'أمس';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'قبل $countString ي';
  }

  @override
  String get popupShow => 'إظهار المناسبات على شاشتك';

  @override
  String get popupShowHint =>
      'ليُفتح كل منها وحده في وقته، حتى على شاشة القفل. انقر للسماح.';

  @override
  String get popupAlarms => 'السماح بالمنبهات';

  @override
  String get popupAlarmsHint =>
      'لتُفتح مناسباتك وترن في وقتها على هذا الهاتف. انقر للسماح.';

  @override
  String get popupLater => 'يمكنك تفعيل هذا لاحقًا من التقويم';

  @override
  String get popupAlarmTitle => 'شاهد المنبه عندما يرن';

  @override
  String get popupMissTitle => 'لا تفوّت أي مناسبة';

  @override
  String get popupAlarmBody =>
      'يمكن أن يُفتح على شاشتك حتى والهاتف مقفل، لتوقفه أو تجعله يرن لاحقًا.';

  @override
  String get popupMissBody =>
      'عندما يحين الوقت، يستطيع Duosy فتحه على شاشتك، حتى فوق التطبيقات الأخرى أو والهاتف مقفل. بلا صوت.';

  @override
  String get popupOverlayStep =>
      'ستُفتح إعدادات هاتفك الآن: ابحث عن Duosy، وفعّل «السماح بالعرض فوق التطبيقات الأخرى»، ثم عُد.';

  @override
  String get popupExactTitle => 'في الموعد تمامًا';

  @override
  String get popupExactBody =>
      'لتُفتح مناسباتك وترن في دقيقتها. ستُفتح إعدادات هاتفك الآن: فعّل «السماح بضبط المنبهات والتذكيرات» لتطبيق Duosy، ثم عُد.';

  @override
  String get popupOpenSettings => 'فتح الإعدادات';

  @override
  String get popupNoSettings =>
      'تعذّر فتح الإعدادات. افتحها بنفسك وابحث عن Duosy ضمن التطبيقات.';

  @override
  String get introBadge => 'أداة للحبيبين ولأعز الأصدقاء';

  @override
  String get introHomeTitle => 'على الشاشة الرئيسية مباشرة';

  @override
  String get introHomeBody =>
      'أرسل صورة أو ملاحظة أو رسمة لتظهر فورًا على أداة شخصك المفضل.';

  @override
  String get introTwoTitle => 'للحبيبين ولأعز الأصدقاء';

  @override
  String get introTwoBody =>
      'عد تنازلي وسلاسل ونبتة مشتركة وأسئلة يومية، لشخصين فقط.';

  @override
  String get introPrivateTitle => 'خاص، لكما أنتما فقط';

  @override
  String get introPrivateBody =>
      'لا غرباء ولا ملفات عامة. فقط أنت وشخصك المفضل.';

  @override
  String get introSkip => 'تخطٍّ';

  @override
  String get introStart => 'لنبدأ';

  @override
  String get introNext => 'التالي';

  @override
  String get introNewNote => 'ملاحظة جديدة';

  @override
  String get introThinking => 'أفكر\nفيك';

  @override
  String get introSent => 'تم الإرسال';

  @override
  String get introCountdown => 'العد التنازلي';

  @override
  String get introDaysToGo => 'يومًا متبقيًا';

  @override
  String get introStreak => 'السلسلة';

  @override
  String get introDaysRow => 'يومًا متتاليًا';

  @override
  String get introPlant => 'نبتتنا';

  @override
  String get introWatered => 'سُقيت\nاليوم';

  @override
  String get introQuestion => 'سؤال اليوم';

  @override
  String get introQuestionSample => 'ما الذي جعلك تبتسم اليوم؟';

  @override
  String get emailTypeFirst =>
      'اكتب بريدك الإلكتروني أولًا، ثم انقر على «نسيت كلمة المرور؟»';

  @override
  String get emailResetSent =>
      'إذا كان لهذا البريد حساب، فالرابط في الطريق. تفقّد الرسائل غير المرغوبة أيضًا.';

  @override
  String get commonBack => 'رجوع';

  @override
  String get emailCreateTitle => 'أنشئ حسابك';

  @override
  String get emailSignInTitle => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get emailCreateHint =>
      'سنرسل لك رابطًا لتأكيد بريدك. يمكنك البدء فورًا.';

  @override
  String get emailSignInHint =>
      'استخدمت Google من قبل؟ ارجع وانقر على «المتابعة باستخدام Google».';

  @override
  String get emailEmail => 'البريد الإلكتروني';

  @override
  String get emailPassword => 'كلمة المرور';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'الحد الأدنى لعدد الأحرف: $countString';
  }

  @override
  String get emailShow => 'إظهار';

  @override
  String get emailHide => 'إخفاء';

  @override
  String get emailCreate => 'إنشاء حساب';

  @override
  String get emailSignIn => 'تسجيل الدخول';

  @override
  String get emailBusy => 'جارٍ تجهيز حسابك. قد يستغرق ذلك دقيقة.';

  @override
  String get emailHave => 'لديك حساب؟ سجّل الدخول';

  @override
  String get emailNew => 'جديد هنا؟ أنشئ حسابًا';

  @override
  String get emailForgot => 'نسيت كلمة المرور؟';

  @override
  String get welcomeAddGoogle => 'إضافة حساب Google';

  @override
  String get welcomeAddGoogleBody =>
      'لا يوجد حساب Google على هذا الهاتف بعد. أضف حسابًا من إعدادات هاتفك، ثم عُد وانقر على «المتابعة باستخدام Google».';

  @override
  String get welcomeAddAccount => 'إضافة حساب';

  @override
  String get welcomeOpenSettings =>
      'افتح الإعدادات › الحسابات › إضافة حساب › Google';

  @override
  String get welcomeTitle => 'شخصك المفضل،\nعلى شاشتك\nالرئيسية';

  @override
  String get welcomeBody =>
      'أرسل صورًا وملاحظات ورسومات تظهر على أداة شخصك المفضل خلال ثوانٍ. للحبيبين ولأعز الأصدقاء.';

  @override
  String get welcomeGoogle => 'المتابعة باستخدام Google';

  @override
  String get welcomeDemo =>
      'الوضع التجريبي: يبقى حسابك على هذا الجهاز وينضم إليك شريك افتراضي.';

  @override
  String get welcomeAgree => 'بالمتابعة فإنك توافق على ';

  @override
  String get welcomeTerms => 'الشروط';

  @override
  String get welcomeAnd => ' وعلى ';

  @override
  String get welcomePrivacy => 'سياسة الخصوصية';

  @override
  String get welcomeAge => '. لمن هم فوق 18 عامًا فقط.';

  @override
  String get welcomeEmail => 'تسجيل الدخول أو إنشاء حساب بالبريد';

  @override
  String get welcomeMissYou => 'أشتاق إليك!';

  @override
  String get profileName => 'اسمك';

  @override
  String get profileHint => 'مثلًا: نور';

  @override
  String get profileSave => 'حفظ';

  @override
  String get profileTitle => 'بماذا يناديك شخصك المفضل؟';

  @override
  String get profileShows => 'يظهر هذا الاسم على أداته.';

  @override
  String get profileContinue => 'متابعة';

  @override
  String get profileDelete => 'حذف الحساب';

  @override
  String get profilePhoto => 'تغيير الصورة';

  @override
  String get profileTapPhoto => 'انقر على الصورة لتغييرها';

  @override
  String get profileAge => 'أؤكد أن عمري 18 عامًا أو أكثر';

  @override
  String connectedTitle(String name) {
    return 'أنت و$name متصلان الآن!';
  }

  @override
  String get connectedBody =>
      'أضف الآن أداة Duosy لتصل صوره مباشرة إلى شاشتك الرئيسية.';

  @override
  String get connectedSetUp => 'إعداد الأداة';

  @override
  String askNotifyTitle(String name) {
    return 'اعرف متى يفكر فيك $name';
  }

  @override
  String askNotifyBody(String name) {
    return 'نرسل إليك إشعارات عن $name فقط: الصور الجديدة ونقرات القلب وكشف الإجابات ونبتتكما. يمكنك ضبط ذلك في أي وقت.';
  }

  @override
  String get askNotifyOn => 'تفعيل الإشعارات';

  @override
  String get commonNotNow => 'ليس الآن';

  @override
  String get askNotifySample => 'صورة جديدة 📸';

  @override
  String get pairWho => 'مع من تريد الاتصال؟';

  @override
  String get pairWhoHint => 'Duosy لشخصين فقط. يمكنك تغيير ذلك لاحقًا.';

  @override
  String get pairPartner => 'شريك حياتي';

  @override
  String get pairPartnerHint =>
      'وضع الحبيبين: ملاحظات حب وأسئلة جريئة وذكريات سنوية';

  @override
  String get pairFriend => 'أعز أصدقائي';

  @override
  String get pairFriendHint => 'وضع الأصدقاء: نكات خاصة وأسئلة الأصدقاء ورحلات';

  @override
  String pairSaveMemories(String name) {
    return 'احفظ ذكرياتك مع $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'ستُحذف بعد $date. صدّر صورك وإجاباتك قبل ذلك.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'ستُحذف بعد $date. صدّر صورك وإجاباتك قبل ذلك، أو اتصل بـ$name من جديد لاستعادة كل شيء.';
  }

  @override
  String get pairExport => 'تصدير الذكريات';

  @override
  String get pairTheyAre => 'بالنسبة لي… (اختياري)';

  @override
  String get pairHow =>
      'يرسل أحدكما رمز دعوة ويُدخله الآخر. هذا كل شيء، أنتما متصلان.';

  @override
  String get pairInvite => 'ادعُ شخصك المفضل';

  @override
  String get pairHaveCode => 'لديّ رمز';

  @override
  String pairInviteYour(String label) {
    return 'دعوة: $label';
  }

  @override
  String get pairInviteHint =>
      'أرسل هذا الرمز (أو الرابط). عند إدخاله في Duosy تصبحان متصلين.';

  @override
  String get pairInviteFailed => 'تعذّر إنشاء رمز الدعوة';

  @override
  String get commonTryAgain => 'حاول مرة أخرى';

  @override
  String get pairYourCode => 'رمزك';

  @override
  String pairCodeSpoken(String code) {
    return 'رمز الدعوة $code';
  }

  @override
  String get pairCodeCopied => 'تم نسخ الرمز';

  @override
  String get pairCopyCode => 'نسخ الرمز';

  @override
  String get pairNewCode => 'الحصول على رمز جديد';

  @override
  String get pairShareLink => 'مشاركة رابط الدعوة';

  @override
  String pairShareText(String link, String code) {
    return 'انضم إليّ على Duosy 👋 لنرسل أشياء إلى شاشتينا الرئيسيتين: $link (الرمز $code)';
  }

  @override
  String get pairWaiting => 'بانتظار الانضمام…';

  @override
  String get pairDemoJoin => 'الوضع التجريبي: سينضم شريك افتراضي خلال ثوانٍ.';

  @override
  String get pairEnterCode => 'أدخل رمز الدعوة';

  @override
  String get pairDemoCode => 'الوضع التجريبي: أي 6 خانات تصلك بشريك افتراضي.';

  @override
  String get pairFindCode =>
      'تجده في تطبيق Duosy على هاتف شخصك المفضل ضمن «ادعُ شخصك المفضل».';

  @override
  String get pairInviteCode => 'رمز الدعوة';

  @override
  String get pairConnect => 'اتصال';

  @override
  String get pairExpired => 'انتهت صلاحية هذا الرمز';

  @override
  String get pairExpiresMinute => 'ينتهي خلال دقيقة';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ينتهي خلال $countString د';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ينتهي خلال $countString س';
  }

  @override
  String tutorialSpoken(String name) {
    return 'الشاشة الرئيسية لهاتف وعليها صورة من $name في أداة Duosy';
  }

  @override
  String get tutorialSentPhoto => 'أرسل صورة';

  @override
  String get tutorialNow => 'الآن';

  @override
  String get tutorialPutBefore => 'ضع ';

  @override
  String get tutorialPutAfter => ' على شاشتك الرئيسية';

  @override
  String get tutorialSetBefore => 'تم كل شيء! ';

  @override
  String get tutorialSetAfter => ' على شاشتك الرئيسية الآن';

  @override
  String get tutorialSetBody =>
      'كل ما يُرسل إليك يظهر هناك الآن، دون فتح أي تطبيق.';

  @override
  String get tutorialPutBody =>
      'الأداة هي قلب Duosy. كل ما يُرسل إليك يظهر هنا فورًا.';

  @override
  String get tutorialOrPlace => 'أو ضعها بنفسك';

  @override
  String get tutorialHow => 'طريقة الإضافة';

  @override
  String get tutorialBigger => 'تريد صورًا أكبر؟';

  @override
  String get tutorialBiggerHint => 'اضغط مطولًا على الأداة واسحب أطرافها.';

  @override
  String get tutorialAdd => 'إضافة إلى الشاشة الرئيسية';

  @override
  String get commonDone => 'تم';

  @override
  String get tutorialLater => 'سأفعل ذلك لاحقًا';

  @override
  String get stepHold => 'اضغط مطولًا';

  @override
  String get stepHoldHint => 'على مكان فارغ في الشاشة الرئيسية';

  @override
  String get stepFind => 'ابحث';

  @override
  String get stepFindHint => 'عن «Duosy» ضمن الأدوات المصغّرة';

  @override
  String get stepDrop => 'أفلت';

  @override
  String get stepDropHint => 'أداة الصور في مكانها';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'بعد المشاهدة',
      'day': '24 ساعة',
      'week': '7 أيام',
      'month': 'شهر واحد',
      'year': 'سنة واحدة',
      'other': 'أبدًا',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'شوهدت',
      'day': '24 س',
      'week': '7 أيام',
      'month': 'شهر',
      'year': 'سنة',
      'other': 'إيقاف',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'بعد المشاهدة',
      'day': '24 ساعة',
      'week': '7 أيام',
      'month': 'شهر واحد',
      'year': 'سنة واحدة',
      'other': 'إيقاف',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (افتراضي)';
  }

  @override
  String get chatYou => 'أنت';

  @override
  String get chatTtlTitle => 'الرسائل المختفية';

  @override
  String get chatTtlFirst =>
      'تختفي الرسائل الجديدة بعد هذه المدة من إرسالها، لكما معًا. بعد أن تضبطها، أنت وحدك من يغيّرها.';

  @override
  String get chatTtlMine =>
      'تختفي الرسائل الجديدة بعد هذه المدة من إرسالها، لكما معًا. أنت وحدك من يغيّرها.';

  @override
  String chatTtlTheirs(String name) {
    return 'هذا الإعداد من $name، ولا يغيّره إلا $name. اختر مدة لتطلبها من $name.';
  }

  @override
  String get chatTtlViewedHint =>
      'بعد المشاهدة: تختفي بعد رؤيتها وإغلاق الدردشة.';

  @override
  String chatTtlAsked(String name) {
    return 'تم إرسال الطلب إلى $name. يتغيّر الإعداد عند موافقة $name.';
  }

  @override
  String get chatSendPhoto => 'أرسل صورة';

  @override
  String chatSendPhotoHint(String name) {
    return 'تظهر في دردشتك مع $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فُتحت $countString مرة من $limit',
      many: 'فُتحت $countString مرة من $limit',
      few: 'فُتحت $countString مرات من $limit',
      two: 'فُتحت مرتين من $limit',
      one: 'فُتحت مرة من $limit',
      zero: 'لم تُفتح بعد من $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'هذا السناب لم يعد موجودًا';

  @override
  String get chatPhotoLocked => 'لقد رأيت هذه الصورة. إنها مقفلة 🔒';

  @override
  String get chatSavedPhotos => 'تم الحفظ في صورك';

  @override
  String get chatMicOff => 'فعّل الميكروفون لإرسال رسائل صوتية';

  @override
  String get chatRecordFailed => 'تعذّر بدء التسجيل';

  @override
  String get chatHoldLonger => 'استمر بالضغط قليلًا للتسجيل';

  @override
  String get chatSavedToast => 'تم الحفظ. لن تختفي هذه الرسالة';

  @override
  String chatUnsaved(String what) {
    return 'أُلغي الحفظ. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'تختفي خلال $label';
  }

  @override
  String get chatGoesSeen => 'تختفي بعد مشاهدتها';

  @override
  String get chatStays => 'تبقى حتى تحذفها';

  @override
  String chatDownloadNote(String name) {
    return 'سيعرف $name إذا نزّلت الصورة';
  }

  @override
  String get chatReply => 'رد';

  @override
  String get chatCopy => 'نسخ';

  @override
  String get chatDownload => 'تنزيل';

  @override
  String get chatSave => 'حفظ';

  @override
  String get chatUnsave => 'إلغاء الحفظ';

  @override
  String get chatDelete => 'حذف';

  @override
  String get chatCopied => 'تم النسخ';

  @override
  String get chatMoreReactions => 'تفاعلات أخرى';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حذف الرسائل المحددة ($countString)؟';
  }

  @override
  String get chatRemoveLine => 'إزالة هذا السطر؟';

  @override
  String get chatDeleteOne => 'حذف هذه الرسالة؟';

  @override
  String get chatRemoveForMe => 'إزالة من عندي';

  @override
  String get chatDeleteForMe => 'حذف من عندي';

  @override
  String chatStillHasMany(String name) {
    return 'ستبقى لدى $name';
  }

  @override
  String chatStillHasOne(String name) {
    return 'ستبقى لدى $name';
  }

  @override
  String get chatDeleteBoth => 'حذف من عندنا معًا';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'رسائل حُذفت من عندك: $countString';
  }

  @override
  String get chatDeletedOne => 'حُذفت من عندك';

  @override
  String get chatUndo => 'تراجع';

  @override
  String get chatStopChoosing => 'إنهاء التحديد';

  @override
  String get chatDeleteMessages => 'حذف الرسائل';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'حذف ($countString)';
  }

  @override
  String get chatTyping => 'يكتب الآن…';

  @override
  String get chatJustTwo => 'أنتما فقط';

  @override
  String get chatAudioCall => 'مكالمة صوتية';

  @override
  String get chatOpenInDuosy => 'فتح في Duosy';

  @override
  String get chatReplyingSelf => 'رد على رسالتك';

  @override
  String chatReplyingTo(String name) {
    return 'رد على $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'رسالة إلى $name';
  }

  @override
  String get chatRecordVoice => 'تسجيل رسالة صوتية';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'السناب',
      'other': 'الصورة',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'أخذت لقطة شاشة: $what من إرسالك',
      'mineTheirs': 'أخذت لقطة شاشة: $what من $name',
      'theirsOwn': 'لقطة شاشة من $name: $what من إرسال $name',
      'other': 'لقطة شاشة من $name: $what من إرسالك',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'سجّلت الشاشة: $what من إرسالك',
      'mineTheirs': 'سجّلت الشاشة: $what من $name',
      'theirsOwn': 'تسجيل شاشة من $name: $what من إرسال $name',
      'other': 'تسجيل شاشة من $name: $what من إرسالك',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'حفظت صورتك',
      'mineTheirs': 'حفظت صورة $name',
      'theirsOwn': 'حفظ $name صورته',
      'other': 'حفظ $name صورتك',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'أخذت لقطة شاشة',
      'recording': 'سجّلت الشاشة',
      'saved': 'حفظت صورة',
      'ttlOff': 'أوقفت الحذف التلقائي',
      'ttlAskOff': 'طلبت إيقاف الحذف التلقائي',
      'other': 'أبقيت الحذف التلقائي كما هو',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'أخذ $name لقطة شاشة',
      'recording': 'سجّل $name الشاشة',
      'saved': 'حفظ $name صورة',
      'ttlOff': 'أوقف $name الحذف التلقائي',
      'ttlAskOff': 'طلب $name إيقاف الحذف التلقائي',
      'other': 'أبقى $name الحذف التلقائي كما هو',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'ضبطت الحذف التلقائي: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return 'ضبط $name الحذف التلقائي: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'طلبت الحذف التلقائي: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return 'طلب $name الحذف التلقائي: $choice';
  }

  @override
  String get chatCallNotConnected => 'لم تتصل المكالمة';

  @override
  String get chatCallNoAnswer => 'مكالمة · لا رد';

  @override
  String get chatCallMissed => 'مكالمة فائتة';

  @override
  String chatCallTheyDeclined(String name) {
    return 'رفض $name المكالمة';
  }

  @override
  String get chatCallYouDeclined => 'رفضت المكالمة';

  @override
  String chatCallYou(String length) {
    return 'مكالمة منك · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return 'مكالمة من $name · $length';
  }

  @override
  String get chatUpdateApp => 'حدّث التطبيق لرؤية هذا';

  @override
  String get chatCallAgain => 'اتصل مرة أخرى';

  @override
  String get chatCallBack => 'معاودة الاتصال';

  @override
  String get chatView => 'عرض';

  @override
  String get chatTtlChanged => '✓ تم التغيير';

  @override
  String chatTtlTheyKept(String name) {
    return 'أبقاه $name كما هو';
  }

  @override
  String get chatTtlYouKept => 'أبقيته كما هو';

  @override
  String chatTtlTheyOff(String name) {
    return 'أوقفه $name';
  }

  @override
  String get chatTtlYouOff => 'أوقفته';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return 'اختار $name: $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'اخترت: $choice';
  }

  @override
  String get chatTtlReplaced => 'تم الاستبدال';

  @override
  String get chatDecline => 'رفض';

  @override
  String get chatAccept => 'قبول';

  @override
  String chatWaitingFor(String name) {
    return 'بانتظار $name';
  }

  @override
  String get chatNotChanged => 'لم يتغيّر';

  @override
  String get chatSnap => 'سناب';

  @override
  String get chatPhoto => 'صورة';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $countString مشاهدة',
      many: 'بقيت $countString مشاهدة',
      few: 'بقيت $countString مشاهدات',
      two: 'بقيت مشاهدتان',
      one: 'بقيت مشاهدة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'جارٍ الإرسال…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مرة',
      many: '$countString مرة',
      few: '$countString مرات',
      two: 'مرتين',
      one: 'مرة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'تم التسليم';

  @override
  String chatDeliveredOpens(String times) {
    return 'تم التسليم · تُفتح $times';
  }

  @override
  String get chatOpened => 'فُتحت';

  @override
  String get chatSeenLocked => 'شوهدت · مقفلة';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'شوهدت $seen/$limit · مقفلة';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'شوهدت $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return 'شاهدت $seen/$limit · $left';
  }

  @override
  String get chatTapDownload => 'انقر للتنزيل';

  @override
  String get chatDownloadsOnline => 'تُنزّل عند عودة الاتصال';

  @override
  String chatLoadingPct(String percent) {
    return 'جارٍ التحميل… $percent%';
  }

  @override
  String get chatLoading => 'جارٍ التحميل…';

  @override
  String get chatTapView => 'انقر للعرض';

  @override
  String get chatTapViewPhoto => 'انقر لعرض الصورة';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم تُرسل $countString صورة · انقر للمحاولة مجددًا',
      many: 'لم تُرسل $countString صورة · انقر للمحاولة مجددًا',
      few: 'لم تُرسل $countString صور · انقر للمحاولة مجددًا',
      two: 'لم تُرسل صورتان · انقر للمحاولة مجددًا',
      one: 'لم تُرسل صورة واحدة · انقر للمحاولة مجددًا',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'بانتظار الإنترنت';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'جارٍ إرسال الصور ($countString)…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'جارٍ إرسال $number من $total…';
  }

  @override
  String get chatRemove => 'إزالة';

  @override
  String get chatStopSending => 'إيقاف الإرسال';

  @override
  String chatTapRetry(String error) {
    return '$error · انقر للمحاولة مجددًا';
  }

  @override
  String get chatWaiting => 'في الانتظار…';

  @override
  String chatPreparing(String percent) {
    return 'جارٍ التجهيز… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'جارٍ الإرسال… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 صوت · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 صورة',
      'voice': '🎤 رسالة صوتية',
      'other': '🎥 سناب',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 رسالة محذوفة';

  @override
  String get chatSaved => 'محفوظة';

  @override
  String get chatSeen => 'شوهدت';

  @override
  String chatTtlTip(String label) {
    return 'الرسائل المختفية: $label';
  }

  @override
  String get chatCancelReply => 'إلغاء الرد';

  @override
  String get chatSendSnapTip => 'أرسل سناب يختفي';

  @override
  String callLengthSec(String s) {
    return '$s ث';
  }

  @override
  String callLengthMin(String m) {
    return '$m د';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m د $s ث';
  }

  @override
  String callLengthHr(String h) {
    return '$h س';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h س $m د';
  }

  @override
  String get chatSaveToPhone => 'حفظ على الهاتف';

  @override
  String get chatKept => 'الرسائل محفوظة. انقر لجعلها تختفي.';

  @override
  String get chatGoViewed => 'تختفي الرسائل بعد رؤيتها وإغلاق الدردشة.';

  @override
  String chatGoAfter(String label) {
    return 'تختفي الرسائل بعد $label.';
  }

  @override
  String get chatStarterHeyCouple => 'أهلًا حبيبي 💜';

  @override
  String get chatStarterThinking => 'أفكر فيك 🥰';

  @override
  String get chatStarterDay => 'كيف يومك؟';

  @override
  String get chatStarterHeyFriend => 'أهلًا 👋';

  @override
  String get chatStarterGuess => 'احزر ماذا حدث 😄';

  @override
  String chatSayHi(String name) {
    return 'ألقِ التحية على $name';
  }

  @override
  String get chatOnlyTwo => 'أنتما فقط. لا أحد غيركما يرى هذه الدردشة.';

  @override
  String get chatNewest => 'أحدث الرسائل';

  @override
  String get snapNoCamera => 'لا توجد كاميرا في هذا الهاتف';

  @override
  String get snapAllowCamera => 'اسمح بالكاميرا من الإعدادات لإرسال سناب';

  @override
  String get snapAllowMic => 'اسمح بالميكروفون من الإعدادات لإرسال سناب';

  @override
  String get snapCameraFailed => 'تعذّر تشغيل الكاميرا';

  @override
  String get snapTapStart => 'انقر للبدء، وانقر مجددًا للإيقاف';

  @override
  String get commonOpenSettings => 'فتح الإعدادات';

  @override
  String get commonClose => 'إغلاق';

  @override
  String snapSeconds(String seconds) {
    return 'سناب $seconds ث';
  }

  @override
  String get snapStop => 'إيقاف التسجيل';

  @override
  String get snapStart => 'بدء التسجيل';

  @override
  String get snapSwitch => 'تبديل الكاميرا';

  @override
  String get snapTapStop => 'انقر للإيقاف';

  @override
  String snapTapRecord(String seconds) {
    return 'انقر للتسجيل، حتى $seconds ثانية';
  }

  @override
  String get photoCamera => 'الكاميرا';

  @override
  String get photoGallery => 'المعرض';

  @override
  String get photoStaysHint => 'تبقى في الدردشة مثل أي رسالة أخرى.';

  @override
  String photoViewsHint(String name, String times) {
    return 'يمكن لـ$name فتحها $times، ثم تُقفل. لا يمكن حفظها، وستعرف إذا أُخذت لقطة شاشة لها.';
  }

  @override
  String get photoNoLimit => 'بلا حد';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مرة',
      many: 'مرة',
      few: 'مرات',
      two: 'مرتان',
      one: 'مرة',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'عرض $times';
  }

  @override
  String get photoSend => 'إرسال الصورة';

  @override
  String get snapSendTitle => 'أرسل سناب';

  @override
  String snapSendHint(String name, String times) {
    return 'يمكن لـ$name مشاهدته $times، ثم يختفي. لا يمكن حفظه، وستعرف إذا أُخذت لقطة شاشة له.';
  }

  @override
  String get snapSend => 'إرسال السناب';

  @override
  String get snapOpenFailed => 'تعذّر الفتح. حاول مرة أخرى.';

  @override
  String snapFrom(String name) {
    return '🎥 سناب من $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 صورة من $name';
  }

  @override
  String get snapLast => 'آخر مرة، ثم يختفي';

  @override
  String get photoLast => 'آخر مشاهدة، ثم تُقفل 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تبقى بعدها $countString مشاهدة',
      many: 'تبقى بعدها $countString مشاهدة',
      few: 'تبقى بعدها $countString مشاهدات',
      two: 'تبقى بعدها مشاهدتان',
      one: 'تبقى بعدها مشاهدة واحدة',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · انقر للإغلاق';
  }

  @override
  String get voiceCancel => 'إلغاء التسجيل';

  @override
  String get voiceSend => 'إرسال الرسالة الصوتية';

  @override
  String get voiceFailed => 'تعذّر تشغيل الرسالة الصوتية';

  @override
  String get voicePause => 'إيقاف مؤقت';

  @override
  String get voicePlay => 'تشغيل الرسالة الصوتية';

  @override
  String voiceSpeed(String speed) {
    return 'سرعة التشغيل $speed';
  }

  @override
  String get cameraOffTitle => 'الكاميرا متوقفة لتطبيق Duosy';

  @override
  String get cameraOffBody =>
      'فعّل الكاميرا لتطبيق Duosy من الإعدادات لالتقاط صورة.';

  @override
  String reactedOne(String name, String emoji) {
    return 'تفاعل $name $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return 'تفاعل $name أيضًا $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'إزالة التفاعل $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'تفاعل بـ$emoji';
  }

  @override
  String get replyLove => 'أحببتها 😍';

  @override
  String get replyMissFriend => 'أشتاق إليك 🤗';

  @override
  String get replyMissCouple => 'أشتاق إليك 💕';

  @override
  String get replyHaha => 'هههه 😂';

  @override
  String get replyCallMe => 'تتصل بي؟ 📞';

  @override
  String get replyAww => 'ما ألطفها 🥺';

  @override
  String get replySame => 'وأنا أيضًا! ✨';

  @override
  String get sendQueued => 'لا يوجد اتصال. ستُرسل وحدها عند عودة الاتصال 📶';

  @override
  String replySent(String name, String emoji) {
    return 'تم الإرسال إلى $name $emoji';
  }

  @override
  String get replyFromSecret => 'من معجب سري 🕵️';

  @override
  String replyFrom(String name) {
    return 'من $name';
  }

  @override
  String get replyNothing => 'لا شيء بعد';

  @override
  String get replyNothingHint => 'عندما يصلك شيء، يظهر هنا وعلى أداتك.';

  @override
  String get replyQuick => 'رد سريع';

  @override
  String get replyHeart => 'إرسال قلب';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'الأصدقاء',
      'Love': 'الحب',
      'Fun': 'المرح',
      'Cozy': 'الدفء',
      'other': 'المواسم',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'صورة أخرى';

  @override
  String get sendAnotherHint => 'تبقى الملصقات والتعليق.';

  @override
  String get sendLocationBuild =>
      'الموقع غير جاهز في هذه النسخة، أوقف التطبيق وشغّله من جديد.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'تعذّر فتح الكاميرا أو الموقع ($error).';
  }

  @override
  String get sendLocationNotFound => 'تعذّر العثور على موقعك. حاول مرة أخرى.';

  @override
  String get sendAnonymous => 'أُرسلت دون اسم 🕵️ اكشفها من الذكريات متى أردت';

  @override
  String sendDone(String name, String emoji) {
    return 'تم الإرسال إلى أداة $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'أرسلت $countString اليوم';
  }

  @override
  String sendLimitAd(String number) {
    return 'إرسال بلا حدود مع Duosy Plus، لكما معًا. أو شاهد إعلانًا قصيرًا لتحصل على +$number اليوم.';
  }

  @override
  String get sendLimitTomorrow =>
      'إرسال بلا حدود مع Duosy Plus، لكما معًا. أو أرسل المزيد غدًا.';

  @override
  String sendWatchAd(String number) {
    return 'شاهد إعلانًا واحصل على +$number';
  }

  @override
  String sendUnlocked(String number) {
    return 'أُضيف +$number إلى إرسالات اليوم';
  }

  @override
  String get sendSaveMemories => 'حفظ في الذكريات أيضًا';

  @override
  String get sendSecret => 'إرسال كمعجب سري 🕵️';

  @override
  String sendSecretHint(String name) {
    return 'لن يعرف $name أنها منك حتى تكشف ذلك';
  }

  @override
  String sendToWidget(String name) {
    return 'إرسال إلى أداة $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'بقي $left من $total اليوم';
  }

  @override
  String get sendNote => 'ملاحظة';

  @override
  String get sendDoodle => 'رسمة';

  @override
  String get sendLocation => 'الموقع';

  @override
  String get sendPhotoHint =>
      'اقرص لتغيير الحجم، واسحب للتحريك، وانقر مرتين للملاءمة أو الملء';

  @override
  String get sendStickerHint =>
      'اسحب الملصقات لتحريكها، واقرص لتغيير حجمها، واضغط مطولًا لإزالتها';

  @override
  String get sendShareMoment => 'شارك لحظة';

  @override
  String get sendRotate => 'تدوير';

  @override
  String get sendAddSticker => 'إضافة ملصق';

  @override
  String get sendOtherPhoto => 'اختر صورة أخرى';

  @override
  String get sendPenSize => 'حجم القلم';

  @override
  String get sendEraser => 'ممحاة';

  @override
  String get sendDrawOver => 'الرسم فوق صورة';

  @override
  String get sendRemovePhoto => 'إزالة الصورة';

  @override
  String get sendWhere => 'أظهر أين أنت';

  @override
  String get sendWhereHint => 'التقط صورة، وسنضيف إليها مكانك ووقتك.';

  @override
  String get sendOpenCamera => 'فتح الكاميرا';

  @override
  String get sendUpdateLocation => 'تحديث الموقع';

  @override
  String get sendRetake => 'إعادة التقاط الصورة';

  @override
  String get sendFinding => 'جارٍ تحديد موقعك…';

  @override
  String get sendNoLocation => 'الموقع غير متاح';

  @override
  String get sendHere => 'أنا هنا الآن';

  @override
  String get sendPenColour => 'لون القلم';

  @override
  String get sendCaption => 'إضافة تعليق';

  @override
  String get sendWriteSweet => 'اكتب شيئًا لطيفًا…';

  @override
  String sendBackground(String name) {
    return 'الخلفية $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'مستدير',
      'serif': 'كلاسيكي',
      'other': 'ثابت العرض',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'الذكريات';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'صورة',
      'note': 'ملاحظة',
      'doodle': 'رسمة',
      'location': 'موقع',
      'other': 'ذكرى',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'هههه أعجبتني 😂';

  @override
  String get memStart => 'ألبومكما يبدأ هنا';

  @override
  String get memStartBody => 'كل ما ترسلانه محفوظ هنا، شهرًا بعد شهر.';

  @override
  String get memSend => 'أرسل شيئًا';

  @override
  String get memAdmirer => 'معجب سري 🕵️';

  @override
  String get commonShare => 'مشاركة';

  @override
  String get memTakeBack => 'سحب';

  @override
  String get memTakeBackTitle => 'سحب هذه الذكرى؟';

  @override
  String memTakeBackBody(String name) {
    return 'ستختفي من عندكما معًا، ومن أداة $name.';
  }

  @override
  String get memTakenBack => 'تم السحب';

  @override
  String get memNotFound => 'غير موجود';

  @override
  String get memYouRevealed => 'كشفت عن نفسك 💘';

  @override
  String memAdmirerWas(String name) {
    return 'معجبك السري كان $name 💘';
  }

  @override
  String get memGuess => 'من معجب سري… هل تحزر من؟ 👀';

  @override
  String get memSentSecret => 'أُرسلت دون اسم · اكشف أنها منك';

  @override
  String get memRevealTitle => 'الكشف عن نفسك؟';

  @override
  String memRevealBody(String name) {
    return 'سيعرف $name أنها كانت منك.';
  }

  @override
  String get memReveal => 'كشف';

  @override
  String get memRevealed => 'تم الكشف! 💘';

  @override
  String get calTitle => 'تقويمنا';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get calComingUp => 'قريبًا';

  @override
  String get calTodayBang => 'اليوم!';

  @override
  String get calNothing => 'لا شيء مخطط له';

  @override
  String get calNothingHint => 'انقر لتخططا لشيء معًا 💫';

  @override
  String get calPlanSomething => 'خطط لشيء';

  @override
  String get calPrevMonth => 'الشهر السابق';

  @override
  String get calNextMonth => 'الشهر التالي';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مناسبة',
      many: '$countString مناسبة',
      few: '$countString مناسبات',
      two: 'مناسبتان',
      one: 'مناسبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time عند $name';
  }

  @override
  String get calDeleteTitle => 'حذفها؟';

  @override
  String calDeleteBody(String title) {
    return 'ستُزال «$title» من عندكما معًا.';
  }

  @override
  String calUntilIn(String date) {
    return 'حتى $date';
  }

  @override
  String get calAllDay => 'طوال اليوم';

  @override
  String get calAllDayIn => 'طوال اليوم';

  @override
  String get calEveryYearIn => 'كل سنة';

  @override
  String get calOnlineIn => 'عبر الإنترنت';

  @override
  String get calInPersonIn => 'وجهًا لوجه';

  @override
  String calDaysShort(String days) {
    return '$days ي';
  }

  @override
  String calDeleteNamed(String title) {
    return 'حذف $title';
  }

  @override
  String get unitMin => 'د';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ساعة',
      many: 'ساعة',
      few: 'ساعات',
      two: 'ساعتان',
      one: 'ساعة',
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
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يومان',
      one: 'يوم',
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
      other: 'أسبوع',
      many: 'أسبوعًا',
      few: 'أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع',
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
      other: '$countString دقيقة',
      many: '$countString دقيقة',
      few: '$countString دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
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
      other: '$countString ساعة',
      many: '$countString ساعة',
      few: '$countString ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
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
      other: '$countString أسبوع',
      many: '$countString أسبوعًا',
      few: '$countString أسابيع',
      two: 'أسبوعان',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'في وقتها';

  @override
  String get remindOnDay => 'في اليوم نفسه';

  @override
  String get remindAtTimeIn => 'في وقتها';

  @override
  String get remindOnDayIn => 'في اليوم نفسه';

  @override
  String remindBefore(String span) {
    return 'قبلها بـ$span';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبلها بـ$countString يوم عند $time',
      many: 'قبلها بـ$countString يومًا عند $time',
      few: 'قبلها بـ$countString أيام عند $time',
      two: 'قبلها بيومين عند $time',
      one: 'قبلها بيوم عند $time',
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
      other: 'قبلها بـ$countString يوم عند $time',
      many: 'قبلها بـ$countString يومًا عند $time',
      few: 'قبلها بـ$countString أيام عند $time',
      two: 'قبلها بيومين عند $time',
      one: 'قبلها بيوم عند $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when عند $clock';
  }

  @override
  String get remindTitle => 'ذكّرنا قبلها';

  @override
  String remindNow(String when, String again) {
    return 'الآن: $when، ثم مجددًا $again.';
  }

  @override
  String remindBoth(String again) {
    return 'يصل إشعار إلى كليكما، ثم مجددًا $again.';
  }

  @override
  String get remindCustom => 'مخصص';

  @override
  String remindWholeDays(String when) {
    return 'تذكيرات اليوم الكامل تكون بالأيام: $when';
  }

  @override
  String get calPickEmoji => 'اختر رمزًا تعبيريًا';

  @override
  String get calPickEmojiHint => 'يظهر في التقويم وفي العد التنازلي';

  @override
  String get calPlanWhat => 'ما الخطة؟';

  @override
  String get calChangeEmoji => 'تغيير الرمز التعبيري';

  @override
  String get calPlaceOnline => 'رابط المكالمة أو التطبيق (اختياري)';

  @override
  String get calPlace => 'المكان (اختياري)';

  @override
  String get calSetNotes => 'ملاحظات';

  @override
  String get calSetYearly => 'كل سنة';

  @override
  String get calSetCountdown => 'عد تنازلي';

  @override
  String get calMoreDate => 'ملاحظات، تكرار، عد تنازلي';

  @override
  String get calMoreAll => 'المكان، ملاحظات، تكرار، عد تنازلي';

  @override
  String get calNameFirst => 'أعطها اسمًا أولًا';

  @override
  String get calHintDate => 'عشاء في مطعمنا المفضل';

  @override
  String get calHintTrip => 'رحلة إلى باريس';

  @override
  String get calHintCall => 'مكالمة طويلة';

  @override
  String get calHintBirthday => 'عيد ميلاد سارة';

  @override
  String get calHintOther => 'ما المناسبة؟';

  @override
  String get calAddOurs => 'إضافة إلى تقويمنا';

  @override
  String get commonEdit => 'تعديل';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'خططا لطلعة',
      'other': 'خططا لموعد',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'إضافة إلى التقويم';

  @override
  String get calPassed => 'لقد مضى هذا الوقت. انقر لتغييره.';

  @override
  String calTheirsNote(String theirs) {
    return 'عند الطرف الآخر: $theirs. تصل التذكيرات إليكما في اللحظة نفسها.';
  }

  @override
  String get calInPerson => 'وجهًا لوجه';

  @override
  String get calOnline => 'عبر الإنترنت';

  @override
  String get calRemindUs => 'ذكّرنا';

  @override
  String get calAlarm => 'الرنين كمنبه';

  @override
  String get calAlarmHint => 'يرن الهاتفان حتى يوقفه أحدكما';

  @override
  String calRings(String when) {
    return 'يرن هاتفاكما $when، حتى دون إنترنت.';
  }

  @override
  String calNotified(String when) {
    return 'يصل إشعار إلى كليكما $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'يصل إشعار إلى كليكما $when، ثم مجددًا $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'في ذلك اليوم عند $clock تُفتح أيضًا على شاشتيكما، بلا صوت.';
  }

  @override
  String get calOpensTime => 'في وقتها تُفتح أيضًا على شاشتيكما، بلا صوت.';

  @override
  String get calMore => 'خيارات أخرى';

  @override
  String get calRepeats => 'تتكرر كل سنة';

  @override
  String get calRepeatsHint => 'أعياد الميلاد والذكريات السنوية';

  @override
  String get calShowCountdown => 'العرض كعد تنازلي';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تشمل الخطة المجانية $countString عد تنازلي',
      many: 'تشمل الخطة المجانية $countString عدًا تنازليًا',
      few: 'تشمل الخطة المجانية $countString عدّات تنازلية',
      two: 'تشمل الخطة المجانية عدّين تنازليين',
      one: 'تشمل الخطة المجانية عدًا تنازليًا واحدًا',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'بحجم كبير في الرئيسية وعلى أداة العد التنازلي';

  @override
  String get calNotesHint => 'ملاحظات (اختياري)';

  @override
  String get remindTooClose => 'الوقت قريب جدًا: سيصلكما التذكير في اليوم نفسه';

  @override
  String get remindPassed => 'لقد مضى هذا الوقت';

  @override
  String get remindHelpOn => 'ذكّرنا يوم';

  @override
  String get remindHelpAt => 'ذكّرنا عند';

  @override
  String get remindErrBefore => 'اختر وقتًا قبل المناسبة';

  @override
  String get remindErrMax => 'اختر ما لا يزيد على 60 يومًا قبلها';

  @override
  String get remindErrPassed => 'لقد مضى ذلك الوقت';

  @override
  String get remindErrMidnight => 'اختر وقتًا بعد منتصف الليل';

  @override
  String get remindAskDays => 'قبل كم يوم نذكّركما؟';

  @override
  String get remindAskLong => 'قبل كم من الوقت نذكّركما؟';

  @override
  String get remindLongHint => 'المدة قبلها';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'دقائق',
      'hours': 'ساعات',
      'other': 'أيام',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'اختر ما لا يزيد على 60 يومًا';

  @override
  String get remindOrDay => 'أو اختر يومًا ووقتًا';

  @override
  String get remindOrDate => 'أو اختر تاريخًا ووقتًا';

  @override
  String get commonSet => 'ضبط';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'موعد',
      'hangout': 'طلعة',
      'meetup': 'لقاء',
      'trip': 'رحلة',
      'call': 'مكالمة',
      'birthday': 'عيد ميلاد',
      'anniversary': 'ذكرى سنوية',
      'other': 'غير ذلك',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'متى؟';

  @override
  String get whenTime => 'في وقت محدد';

  @override
  String get whenDays => 'عدة أيام';

  @override
  String whenFrom(String date) {
    return 'من $date';
  }

  @override
  String whenUntil(String date) {
    return 'حتى $date';
  }

  @override
  String get whenHour => 'الساعة';

  @override
  String get whenMinute => 'الدقيقة';

  @override
  String get opensReady => 'جاهزة للفتح';

  @override
  String opensWhen(String when) {
    return 'تُفتح $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'تُفتح لـ$name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'خلال $minutes د';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $countString يوم',
      many: 'بعد $countString يومًا',
      few: 'بعد $countString أيام',
      two: 'بعد يومين',
      one: 'بعد يوم',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'اليوم عند $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'غدًا عند $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day عند $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time بتوقيت الطرف الآخر';
  }

  @override
  String get photoAdd => 'إضافة صورة';

  @override
  String get photoChange => 'تغيير الصورة';

  @override
  String get capsuleFailed => 'تعذّر فتحها. حاول لاحقًا.';

  @override
  String get lettersTitle => 'رسائل من المستقبل';

  @override
  String get lettersEmpty => 'اكتب إلى المستقبل';

  @override
  String lettersEmptyBody(String name) {
    return 'اختم رسالة أو صورة أو وعدًا لـ$name. تُفتح في اليوم الذي تختاره: ذكرى سنوية أو رحلة أو يوم ثلاثاء عادي.';
  }

  @override
  String get lettersWrite => 'اكتب رسالة';

  @override
  String lettersForYou(String name) {
    return 'لك من $name';
  }

  @override
  String letterFrom(String name) {
    return 'رسالة من $name';
  }

  @override
  String letterFor(String name) {
    return 'رسالة إلى $name';
  }

  @override
  String letterOpened(String date) {
    return 'فُتحت $date';
  }

  @override
  String get lettersByYou => 'كتبتها أنت';

  @override
  String letterRead(String name, String date, String emoji) {
    return 'قرأها $name $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'وصلت، بانتظار أن يفتحها $name';
  }

  @override
  String get letterTitleMiss => 'افتحها عندما تشتاق إليّ';

  @override
  String get letterTitleSad => 'افتحها عندما تحزن';

  @override
  String get letterTitleSleep => 'افتحها عندما لا تستطيع النوم';

  @override
  String get letterTitleFriends => 'افتحها في ذكرى صداقتنا';

  @override
  String get letterTitleCouple => 'افتحها في ذكرانا السنوية';

  @override
  String get letterTitleLaugh => 'افتحها عندما تحتاج إلى ضحكة';

  @override
  String get letterTitleBirthday => 'افتحها في عيد ميلادك';

  @override
  String get letterTomorrow => 'غدًا';

  @override
  String get letterInWeek => 'بعد أسبوع';

  @override
  String get letterInMonth => 'بعد شهر';

  @override
  String get letterInYear => 'بعد سنة';

  @override
  String get letterOurFriends => 'ذكرى صداقتنا 👯';

  @override
  String get letterOurCouple => 'ذكرانا السنوية 💞';

  @override
  String get letterWhenHelp => 'متى تُفتح؟';

  @override
  String get letterFuture => 'اختر وقتًا في المستقبل';

  @override
  String get letterChoose => 'اختر موعد فتحها';

  @override
  String letterSealed(String emoji, String when) {
    return 'خُتمت $emoji تُفتح $when';
  }

  @override
  String get letterEnvelope => 'على الظرف';

  @override
  String get letterYours => 'رسالتك';

  @override
  String letterDear(String name) {
    return 'عزيزي $name،';
  }

  @override
  String get letterPhoto => 'ضع صورة في الداخل';

  @override
  String get letterWhen => 'متى تُفتح؟';

  @override
  String get letterPickDate => 'اختر تاريخًا';

  @override
  String get letterSeal => 'اختم الرسالة';

  @override
  String letterSealHint(String name) {
    return 'سيرى $name الظرف، لكن ليس ما بداخله، حتى تُفتح.';
  }

  @override
  String get letterTitle => 'رسالة';

  @override
  String get letterGone => 'هذه الرسالة لم تعد موجودة';

  @override
  String get letterGoneBody => 'لقد حُذفت، فلا شيء يُفتح هنا.';

  @override
  String get letterMe => 'أنا';

  @override
  String letterYoursFor(String name) {
    return 'رسالتك إلى $name';
  }

  @override
  String get letterDelete => 'حذف الرسالة';

  @override
  String get letterDeleteTitle => 'حذف هذه الرسالة؟';

  @override
  String letterDeleteBody(String name) {
    return 'لن تصل إلى $name.';
  }

  @override
  String get letterYou => 'أنت';

  @override
  String get letterShare => 'مشاركة هذه الرسالة';

  @override
  String get letterNoPeek => 'ممنوع التلصص! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n ي';
  }

  @override
  String letterLeftHours(String n) {
    return '$n س';
  }

  @override
  String letterLeftMin(String n) {
    return '$n د';
  }

  @override
  String letterSealedUntil(String date) {
    return 'مختومة حتى $date';
  }

  @override
  String letterToGo(String left) {
    return 'بقي $left';
  }

  @override
  String letterWritten(String date) {
    return 'كُتبت $date';
  }

  @override
  String get letterOpen => 'افتح الرسالة';

  @override
  String letterShareText(String emoji, String url) {
    return 'رسالة انتظرت يومها $emoji\nDuosy تطبيق للحبيبين ولأعز الأصدقاء: اكتب رسالة الآن لتُفتح في اليوم الذي تختاره. جرّبه مع شخصك المفضل: $url';
  }

  @override
  String get letterSharePicture => 'هذه هي الصورة التي سيراها الناس';

  @override
  String get plusBanner => 'إرسال بلا حدود والمزيد مع Duosy Plus، لكما معًا ✨';

  @override
  String get todoNewList => 'قائمة جديدة';

  @override
  String get todoEditList => 'تعديل القائمة';

  @override
  String get todoNewListHint => 'المشتريات، الرحلة، البيت… قائمة لكل شيء';

  @override
  String get todoEditListHint => 'غيّر الاسم أو اختر رمزًا جديدًا';

  @override
  String get todoListExample => 'المشتريات، تجهيز الرحلة…';

  @override
  String get commonEmoji => 'رمز تعبيري';

  @override
  String get todoSaveList => 'حفظ القائمة';

  @override
  String get todoDeleteList => 'حذف القائمة';

  @override
  String commonDeleteNamed(String title) {
    return 'حذف «$title»؟';
  }

  @override
  String get todoDeleteListBody => 'ستُحذف مهامها أيضًا، من عندكما معًا.';

  @override
  String get todoTitle => 'مهامنا';

  @override
  String get todoNewTask => 'مهمة جديدة';

  @override
  String get todoEditTask => 'تعديل المهمة';

  @override
  String get todoForWho => 'لك، أو للطرف الآخر، أو لكما معًا';

  @override
  String get todoShowAll => 'عرض الكل';

  @override
  String get todoShowMine => 'عرض مهامي فقط';

  @override
  String get commonAll => 'الكل';

  @override
  String get todoToDo => 'للإنجاز';

  @override
  String todoForYou(String num) {
    return 'لك: $num';
  }

  @override
  String todoOverdueCount(String num) {
    return 'متأخرة: $num';
  }

  @override
  String get todoAllDone => 'أُنجز كل شيء!';

  @override
  String todoLeft(String num) {
    return 'للإنجاز: $num';
  }

  @override
  String get todoTeamwork => 'لم يبقَ شيء هنا. عمل جماعي رائع 💜';

  @override
  String get todoJustYours => 'مهامك فقط';

  @override
  String get todoTogether => 'أنجزاها معًا';

  @override
  String get todoNoneYou => 'لا شيء عليك!';

  @override
  String get todoNone => 'لا توجد مهام!';

  @override
  String get todoNoneBody => 'أضف مهمة لك، أو للطرف الآخر، أو لكما معًا.';

  @override
  String get todoBoth => 'كلانا';

  @override
  String get todoFirst => 'أضف أول مهمة';

  @override
  String get commonAllDoneHere => 'كل شيء منجز هنا';

  @override
  String get todoTicked => 'أُنجز كل ما في هذه القائمة';

  @override
  String todoDoneCount(String num) {
    return 'منجزة ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'متأخرة · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'أنجزها $name';
  }

  @override
  String get todoMarkUndone => 'تحديد كغير منجزة';

  @override
  String get todoMarkDone => 'تحديد كمنجزة';

  @override
  String get todoAdd => 'إضافة مهمة';

  @override
  String get todoWeekend => 'نهاية هذا الأسبوع';

  @override
  String get todoWhat => 'ما المطلوب؟';

  @override
  String get todoList => 'القائمة';

  @override
  String get todoWho => 'من يتولاها؟';

  @override
  String get commonWhen => 'متى؟';

  @override
  String get todoNoDate => 'بلا تاريخ';

  @override
  String get todoAddTask => 'إضافة المهمة';

  @override
  String get todoDeleteTask => 'حذف المهمة';

  @override
  String get wishTitle => 'الأمنيات';

  @override
  String get wishTogether => 'معًا';

  @override
  String get wishGifts => 'الهدايا';

  @override
  String get wishIdeas => 'أفكار للتجربة';

  @override
  String get wishNothing => 'لا شيء هنا بعد';

  @override
  String get wishAddBelow => 'أضف واحدة بالزر في الأسفل';

  @override
  String get wishAllDone => 'فعلتما معًا كل ما في هذه القائمة';

  @override
  String wishTheirs(String name) {
    return 'أمنيات $name';
  }

  @override
  String get wishHint => 'لمّح إلى وجود هذه القائمة 😉';

  @override
  String get wishYours => 'أمنياتك';

  @override
  String get wishAddLove => 'أضف أشياء تحب أن تحصل عليها';

  @override
  String wishOnlyYou(String name) {
    return 'أنت وحدك من يعدّلها. $name يرى القائمة.';
  }

  @override
  String get wishDreamsDone => 'تحققت كل الأحلام!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString فكرة للتجربة',
      many: '$countString فكرة للتجربة',
      few: '$countString أفكار للتجربة',
      two: 'فكرتان للتجربة',
      one: 'فكرة واحدة للتجربة',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'اختارا واحدة وحققاها 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'أنجزتما معًا حتى الآن: $num $emoji';
  }

  @override
  String get wishSecretTitle => 'قائمة هدايا سرية 🤫';

  @override
  String wishSecretBody(String name) {
    return 'يستطيع $name سرًا وضع علامة «سأحضرها أنا» على هدية. لن تعرف أبدًا أيّها.';
  }

  @override
  String get wishDream => 'احلما بأشياء تفعلانها';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'مطاعم للتجربة، أماكن للزيارة، أفكار للطلعات، تجارب. أضيفاها هنا وأنجزاها معًا.',
      'other': 'مطاعم للتجربة، أماكن للزيارة، أفكار للمواعيد، تجارب. أضيفاها هنا وأنجزاها معًا.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'إضافة أمنية';

  @override
  String get wishOrStart => 'أو ابدأ بـ…';

  @override
  String wishDoneTogether(String num) {
    return 'أنجزتماها معًا ($num)';
  }

  @override
  String get wishClaimed => 'أنت من سيحضرها 🤫';

  @override
  String get wishClaim => 'سأحضرها أنا';

  @override
  String get wishGot => 'وصلت 🎉';

  @override
  String get wishDone => 'تم ✓';

  @override
  String get wishIGot => 'حصلت عليها';

  @override
  String get wishWeDid => 'لقد فعلناها!';

  @override
  String get commonOpenLink => 'فتح الرابط';

  @override
  String get wishAddGift => 'إضافة هدية تتمناها';

  @override
  String get wishDeleteTitle => 'حذف هذه الأمنية؟';

  @override
  String get commonRemovedBoth => 'ستُزال من عندكما معًا.';

  @override
  String get wishNewGift => 'هدية جديدة تتمناها';

  @override
  String get wishNew => 'أمنية جديدة';

  @override
  String get wishGiftIdea => 'فكرة هدية';

  @override
  String get wishEdit => 'تعديل الأمنية';

  @override
  String get wishKind => 'ما نوعها؟';

  @override
  String get wishGiftForMe => 'هدية لي';

  @override
  String get wishOnlyYouTitle => 'أنت وحدك من يعدّلها';

  @override
  String wishCanSay(String name) {
    return 'يستطيع $name أن يقول سرًا «سأحضرها أنا».';
  }

  @override
  String get wishWhatGift => 'ما الذي تحب أن تحصل عليه؟';

  @override
  String get wishWhichRestaurant => 'أي مطعم؟';

  @override
  String get wishWhereTo => 'إلى أين؟';

  @override
  String get wishWhatIsIt => 'ما هي؟';

  @override
  String get wishNotes => 'ملاحظات (المقاس، اللون، السبب…)';

  @override
  String get wishLink => 'رابط (اختياري)';

  @override
  String get wishPrice => 'السعر (اختياري)';

  @override
  String get wishAddTo => 'إضافة إلى الأمنيات';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'ما نوع الطلعة؟',
      'other': 'ما نوع الموعد؟',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'اختر فكرة، أو خطط لفكرة من عندك';

  @override
  String get dateGoalHangout => 'هدف طلعاتكما';

  @override
  String get dateGoalDate => 'هدف مواعيدكما';

  @override
  String get dateOftenHangout => 'كم مرة تريدان الخروج معًا؟';

  @override
  String get dateOftenDate => 'كم مرة تريدان موعدًا معًا؟';

  @override
  String get datePerWeek => 'في الأسبوع';

  @override
  String get datePerMonth => 'في الشهر';

  @override
  String get dateFewer => 'أقل';

  @override
  String get dateMore => 'أكثر';

  @override
  String get dateSaveGoal => 'حفظ الهدف';

  @override
  String get dateRemoveGoal => 'إزالة الهدف';

  @override
  String get dateHangouts => 'الطلعات';

  @override
  String get dateNight => 'المواعيد';

  @override
  String get dateThisMonth => 'هذا الشهر';

  @override
  String get dateHangoutsIn => 'طلعات';

  @override
  String get dateDatesIn => 'مواعيد';

  @override
  String get dateSoFar => 'مواعيد حتى الآن';

  @override
  String get dateAvg => 'متوسط التقييم';

  @override
  String get dateHow => 'كيف كان؟';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'قيّما طلعتكما، لكما فقط',
      'other': 'قيّما موعدكما، لكما فقط',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'التقويم';

  @override
  String get dateOurHangouts => 'طلعاتنا';

  @override
  String get dateOurDates => 'مواعيدنا';

  @override
  String get datePlanHangout => 'خططا لطلعة';

  @override
  String get datePlanDate => 'خططا لموعد';

  @override
  String get dateSetHangout => 'حددا هدفًا للطلعات';

  @override
  String get dateSetDate => 'حددا هدفًا للمواعيد';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'مثل طلعة كل أسبوع. سنتابع ذلك معًا.',
      'other': 'مثل موعد كل أسبوع. سنتابع ذلك معًا.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'تحديد الهدف';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'تحقق هدف هذا الشهر! $emoji',
      'other': 'تحقق هدف هذا الأسبوع! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'مخطط أيضًا هذا الشهر: $n',
      'other': 'مخطط أيضًا هذا الأسبوع: $n',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'المتبقي هذا الشهر: $n',
      'other': 'المتبقي هذا الأسبوع: $n',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 أشهر متتالية: $n',
      'other': '🔥 أسابيع متتالية: $n',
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
      other: '$countString طلعة في الشهر',
      many: '$countString طلعة في الشهر',
      few: '$countString طلعات في الشهر',
      two: 'طلعتان في الشهر',
      one: 'طلعة واحدة في الشهر',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString طلعة في الأسبوع',
      many: '$countString طلعة في الأسبوع',
      few: '$countString طلعات في الأسبوع',
      two: 'طلعتان في الأسبوع',
      one: 'طلعة واحدة في الأسبوع',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString موعد في الشهر',
      many: '$countString موعدًا في الشهر',
      few: '$countString مواعيد في الشهر',
      two: 'موعدان في الشهر',
      one: 'موعد واحد في الشهر',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString موعد في الأسبوع',
      many: '$countString موعدًا في الأسبوع',
      few: '$countString مواعيد في الأسبوع',
      two: 'موعدان في الأسبوع',
      one: 'موعد واحد في الأسبوع',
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
      other: '$countString قلب',
      many: '$countString قلبًا',
      few: '$countString قلوب',
      two: 'قلبان',
      one: 'قلب واحد',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'يبدو أنه كان رائعًا $emoji';
  }

  @override
  String get dateNoted => 'شكرًا! سنتذكر ذلك في المرة القادمة';

  @override
  String get dateNoneHangout => 'لا طلعات مخطط لها بعد';

  @override
  String get dateNoneDate => 'لا مواعيد مخطط لها بعد';

  @override
  String get datePutIn => 'اختر فكرة وضعها في التقويم 💫';

  @override
  String get dateFromWish => 'من أمنياتكما';

  @override
  String get dateIdeas => 'أفكار';

  @override
  String get dateOwn => 'فكرة من عندي';

  @override
  String get surTitle => 'فاجئني';

  @override
  String surFor(String name) {
    return 'فاجئ $name';
  }

  @override
  String get surForYou => 'لك';

  @override
  String get surUnwrapped => 'فُتحت';

  @override
  String get surSent => 'أرسلتها أنت';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return 'فتحها $name $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'وصلت $date';
  }

  @override
  String surArrives(String when) {
    return 'تصل كمفاجأة $when';
  }

  @override
  String get surCallOffTitle => 'إلغاء هذه المفاجأة؟';

  @override
  String surCallOffBody(String name) {
    return 'لن تصل. لم يعرف $name أنها كانت قادمة.';
  }

  @override
  String get surCallOff => 'إلغاء المفاجأة';

  @override
  String get surCalledOff => 'أُلغيت';

  @override
  String surSentYou(String name) {
    return 'وصلتك مفاجأة من $name!';
  }

  @override
  String get surTap => 'انقر لفتح الهدية';

  @override
  String surFrom(String name, String emoji) {
    return 'من $name $emoji';
  }

  @override
  String get surHeartBack => 'رد بقلب';

  @override
  String get surScheduled => 'تمت الجدولة 🤫 لن تخطر على البال';

  @override
  String get surSentToast => 'أُرسلت المفاجأة 🎁';

  @override
  String surNoteFor(String name) {
    return 'ملاحظة سرية إلى $name…';
  }

  @override
  String get surPickPhoto => 'اختر صورة';

  @override
  String get surMessage => 'إضافة رسالة (اختياري)';

  @override
  String get surCompliment => 'اكتب مجاملة لطيفة';

  @override
  String get surOrPick => 'أو اختر واحدة';

  @override
  String get surNow => 'الآن';

  @override
  String get surThem => 'وقت مفاجئ';

  @override
  String surRandom(String name) {
    return 'تصل في لحظة عشوائية خلال 24 ساعة القادمة. لن يعرف $name متى.';
  }

  @override
  String surStraight(String name) {
    return 'تصل إلى $name فورًا.';
  }

  @override
  String get surSchedule => 'جدولة المفاجأة';

  @override
  String get surSend => 'إرسال المفاجأة';

  @override
  String get timeFriends => 'خط زمن صداقتنا';

  @override
  String get timeLove => 'خط زمن حبنا';

  @override
  String get timeFriendsHint =>
      'أضيفا اللحظات المهمة: يوم تعارفكما، أول رحلة، السهرات التي ما زالت تضحككما. يمكن لكليكما الإضافة والتعديل.';

  @override
  String get timeLoveHint =>
      'أضيفا اللحظات المهمة: أول حديث، أول موعد، الرحلات، اليوم الذي تغيّر فيه كل شيء. يمكن لكليكما الإضافة والتعديل.';

  @override
  String get timeAdd => 'إضافة لحظة';

  @override
  String get timeDelete => 'حذف هذه اللحظة؟';

  @override
  String get commonGoneBoth => 'ستختفي من عندكما معًا.';

  @override
  String get timeEdit => 'تعديل اللحظة';

  @override
  String get timeNew => 'لحظة جديدة';

  @override
  String get timeWhat => 'ماذا حدث؟';

  @override
  String get timeStory => 'القصة (اختياري)';

  @override
  String get timeAddOurs => 'إضافة إلى خط زمننا';

  @override
  String get timeTapDate => 'انقر لتغيير التاريخ';

  @override
  String get togTitle => 'معًا';

  @override
  String get togQuestion => 'سؤال اليوم';

  @override
  String get togNewEvery => 'سؤال جديد كل صباح';

  @override
  String get togRevealedAnswers => 'كُشفت، شاهد الإجابتين';

  @override
  String commonWaitingFor(String name) {
    return 'بانتظار $name';
  }

  @override
  String get togKnowMe => 'كم تعرفني؟';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لعبة بانتظارك',
      many: '$countString لعبة بانتظارك',
      few: '$countString ألعاب بانتظارك',
      two: 'لعبتان بانتظارك',
      one: 'لعبة واحدة بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'أجب عن نفسك، و$name يحزر';
  }

  @override
  String get togAdmirer => 'معجب سري';

  @override
  String togAdmirerBody(String name) {
    return 'أرسل إلى $name ملاحظة أو صورة دون اسم، واكشف عن نفسك لاحقًا';
  }

  @override
  String get togPast => 'أسئلة سابقة';

  @override
  String get commonSeeAll => 'عرض الكل';

  @override
  String get togChat => 'الدردشة';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString رسالة جديدة من $name',
      many: '$countString رسالة جديدة من $name',
      few: '$countString رسائل جديدة من $name',
      two: 'رسالتان جديدتان من $name',
      one: 'رسالة جديدة من $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'رسائل وصور وتسجيلات صوتية، لكما فقط';

  @override
  String get togNightRitual => 'طقس تصبح على خير';

  @override
  String get togBothSaid => 'قال كل منكما تصبح على خير 💫';

  @override
  String togSaidTurn(String name) {
    return 'وصلتك تصبح على خير من $name. حان دورك!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'رسائل المساء وأجمل اللحظات وعناق',
      'other': 'رسائل المساء وأجمل اللحظات وقبلة',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 سبب يجعلني أحبك';

  @override
  String get reasonsSpecial => '100 سبب يجعلك مميزًا';

  @override
  String togNewReason(String name) {
    return 'سبب جديد من $name بانتظارك!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num من 100 من $name · يُفتح واحد كل يوم';
  }

  @override
  String get togLetters => 'رسائل من المستقبل';

  @override
  String get togLetterOpened => 'فُتحت لك رسالة للتو!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString رسالة مختومة بانتظارك',
      many: '$countString رسالة مختومة بانتظارك',
      few: '$countString رسائل مختومة بانتظارك',
      two: 'رسالتان مختومتان بانتظارك',
      one: 'رسالة مختومة واحدة بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'اكتب شيئًا يفتحه $name لاحقًا';
  }

  @override
  String get togToUnwrap => 'لديك مفاجأة لتفتحها!';

  @override
  String get togSurBody => 'ملاحظات سرية وصور ومجاملات وهدايا';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'أول دردشة، أول رحلة، كل لحظة كبيرة',
      'other': 'أول دردشة، أول موعد، كل لحظة كبيرة',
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
      other: '$countString لحظة حتى الآن',
      many: '$countString لحظة حتى الآن',
      few: '$countString لحظات حتى الآن',
      two: 'لحظتان حتى الآن',
      one: 'لحظة واحدة حتى الآن',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'ركن الصداقة';

  @override
  String get shrineLove => 'ركن الحب';

  @override
  String togShrineBuilt(String name) {
    return 'صنع $name ركنًا لك ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'مساحة صغيرة مخصصة لـ$name';
  }

  @override
  String get alwaysTitle => 'معي دائمًا';

  @override
  String get togCalendar => 'تقويمنا';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'طلعات ورحلات وأعياد ميلاد وعد تنازلي',
      'other': 'مواعيد ورحلات وأعياد ميلاد وعد تنازلي',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'اليوم';

  @override
  String get lowTomorrow => 'غدًا';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $countString يوم',
      many: 'بعد $countString يومًا',
      few: 'بعد $countString أيام',
      two: 'بعد يومين',
      one: 'بعد يوم',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n حتى الآن هذا الشهر',
      'other': '$goal · $n حتى الآن هذا الأسبوع',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'التالي: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'خطط لطلعة مع $name، وجهًا لوجه أو عبر الإنترنت',
      'other': 'خطط لموعد مع $name، وجهًا لوجه أو عبر الإنترنت',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'قوائم مشتركة للأعمال والرحلات والخطط';

  @override
  String togOpen(String num) {
    return 'مفتوحة: $num';
  }

  @override
  String togOpenMine(String num, String num2) {
    return 'مفتوحة: $num · لك: $num2';
  }

  @override
  String get insightsTitle => 'قصتنا بالأرقام';

  @override
  String get togInsightsBody => 'الإنجازات والمزاج ومن يفعل ماذا';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'هدايا ومطاعم ورحلات وأفكار للطلعات',
      'other': 'هدايا ومطاعم ورحلات وأفكار للمواعيد',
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
      other: '$countString أمنية لتحققاها',
      many: '$countString أمنية لتحققاها',
      few: '$countString أمنيات لتحققاها',
      two: 'أمنيتان لتحققاهما',
      one: 'أمنية واحدة لتحققاها',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'نبتتكما';

  @override
  String togStreak(String num, String num2) {
    return '🔥 سلسلة الأيام: $num · الأفضل $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString رسالة جديدة',
      many: '$countString رسالة جديدة',
      few: '$countString رسائل جديدة',
      two: 'رسالتان جديدتان',
      one: 'رسالة جديدة',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'من $name';
  }

  @override
  String get togReadLetter => 'اقرأ رسالتك';

  @override
  String togLetterFrom(String name) {
    return 'فُتحت للتو رسالة من $name';
  }

  @override
  String get togUnwrap => 'افتح مفاجأتك';

  @override
  String get togIsToday => 'اليوم هو اليوم';

  @override
  String get togYourTurn => 'حان دورك في اللعب';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لعبة مع $name بالانتظار',
      many: '$countString لعبة مع $name بالانتظار',
      few: '$countString ألعاب مع $name بالانتظار',
      two: 'لعبتان مع $name بالانتظار',
      one: 'لعبة واحدة مع $name بالانتظار',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'أجب عن سؤال اليوم';

  @override
  String get togNightBack => 'رد بتصبح على خير';

  @override
  String togAlready(String name) {
    return 'سبقك $name';
  }

  @override
  String get togOpenReason => 'افتح سبب اليوم';

  @override
  String togNewOne(String name) {
    return 'سبب جديد من $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مهمة لك',
      many: '$countString مهمة لك',
      few: '$countString مهام لك',
      two: 'مهمتان لك',
      one: 'مهمة واحدة لك',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'في قائمتكما المشتركة';

  @override
  String togSayMiss(String name) {
    return 'قل كم تشتاق إلى $name';
  }

  @override
  String get togSecond => 'لن يستغرق سوى ثانية';

  @override
  String get togForToday => 'لليوم';

  @override
  String get togPlay => 'العب';

  @override
  String get togLove => 'حب';

  @override
  String get togPlan => 'خطط';

  @override
  String get togBothPick => 'يختار كل منكما المقدار، ثم تكشفان معًا';

  @override
  String get togWhoMore => 'كُشف، شاهد من يشتاق أكثر';

  @override
  String togWaitDots(String name) {
    return 'بانتظار $name…';
  }

  @override
  String togAnswered(String name) {
    return 'وصلت إجابة $name. حان دورك!';
  }

  @override
  String get togHowMiss => 'كم تشتاق إليّ؟';

  @override
  String get togCollect => 'ستتجمع الأسئلة المُجابة هنا.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة من $countString يوم',
      many: 'سلسلة من $countString يومًا',
      few: 'سلسلة من $countString أيام',
      two: 'سلسلة من يومين',
      one: 'سلسلة من يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'ابدآ سلسلة';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الأفضل $best · بقيت $countString تجميدة',
      many: 'الأفضل $best · بقيت $countString تجميدة',
      few: 'الأفضل $best · بقيت $countString تجميدات',
      two: 'الأفضل $best · بقيت تجميدتان',
      one: 'الأفضل $best · بقيت تجميدة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'أرسلا شيئًا اليوم، كلاكما، لتبدآ';

  @override
  String togFreezeCovered(String days) {
    return '❄️ غطّت تجميدة $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a و$b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num، غطّتها تجميدة';
  }

  @override
  String plantStreak(String num) {
    return '🔥 سلسلة الأيام: $num';
  }

  @override
  String get plantBest => 'أفضل سلسلة';

  @override
  String get plantStage => 'المرحلة';

  @override
  String get plantFreezes => 'التجميدات المتبقية';

  @override
  String get plantToday => 'اليوم';

  @override
  String get plantYou => 'أنت شاركت';

  @override
  String plantThem(String name) {
    return 'شارك $name';
  }

  @override
  String get plantCounts =>
      'إرسال أي شيء أو نقرة قلب أو الإجابة عن سؤال اليوم، كلها تُحسب. يُحسب اليوم عندما تشاركان معًا قبل منتصف الليل.';

  @override
  String get plantFreezesTitle => 'تجميدات السلسلة';

  @override
  String plantRefills(String date) {
    return 'تتجدد $date';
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
          'لكما $countString تجميدة في الشهر$extra. إذا فات يوم، تُستخدم واحدة تلقائيًا وتبقى سلسلتكما. غير المستخدم لا يُرحّل.',
      few:
          'لكما $countString تجميدات في الشهر$extra. إذا فات يوم، تُستخدم واحدة تلقائيًا وتبقى سلسلتكما. غير المستخدم لا يُرحّل.',
      two:
          'لكما تجميدتان في الشهر$extra. إذا فات يوم، تُستخدم واحدة تلقائيًا وتبقى سلسلتكما. غير المستخدم لا يُرحّل.',
      one:
          'لكما تجميدة واحدة في الشهر$extra. إذا فات يوم، تُستخدم واحدة تلقائيًا وتبقى سلسلتكما. غير المستخدم لا يُرحّل.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 مع Plus)';

  @override
  String get plantGetMore => 'تجميدات أكثر مع Plus';

  @override
  String get plantMilestones => 'الإنجازات';

  @override
  String get commonYear1 => 'سنة واحدة';

  @override
  String plantYears(String num) {
    return '🌸 السنوات: $num';
  }

  @override
  String get plantHow => 'كيف تعمل النبتة؟';

  @override
  String get plantThirsty => 'نبتتكما عطشى. شاركا اليوم كلاكما لإنعاشها 💧';

  @override
  String get plantBloomKeep => 'إزهار كامل 🌸 حافظا على سلسلتكما معًا';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سنة الإزهار $year: بقي $countString يوم 🌸',
      many: 'سنة الإزهار $year: بقي $countString يومًا 🌸',
      few: 'سنة الإزهار $year: بقيت $countString أيام 🌸',
      two: 'سنة الإزهار $year: بقي يومان 🌸',
      one: 'سنة الإزهار $year: بقي يوم واحد 🌸',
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
      other: 'بقي $countString يوم على المرحلة التالية: $stage',
      many: 'بقي $countString يومًا على المرحلة التالية: $stage',
      few: 'بقيت $countString أيام على المرحلة التالية: $stage',
      two: 'بقي يومان على المرحلة التالية: $stage',
      one: 'بقي يوم واحد على المرحلة التالية: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'أمس';

  @override
  String plantEnded(String num, String day) {
    return 'انتهت سلسلتكما $day (الأيام: $num)';
  }

  @override
  String get plantEndedBody =>
      'لم تبقَ أي تجميدة. احتفظت نبتتكما بحجمها وأفضل سلسلة محفوظة. شاركا اليوم كلاكما لإنعاشها.';

  @override
  String plantCovered(String day) {
    return 'غطّت تجميدة $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'لم يخسر أحد شيئًا: سلسلتكما بأمان (الأيام: $num).';
  }

  @override
  String get plantTodayCounts => 'اليوم يُحسب!';

  @override
  String plantComeBack(String num) {
    return 'عودا غدًا لتصلا إلى اليوم $num.';
  }

  @override
  String get plantBothNeed => 'ما زال عليكما المشاركة كلاكما.';

  @override
  String plantTheyIn(String name) {
    return 'شارك $name. حان دورك!';
  }

  @override
  String plantYouIn(String name) {
    return 'شاركت أنت. بانتظار $name.';
  }

  @override
  String get plantRevive => 'أنعشا نبتتكما اليوم';

  @override
  String get plantStart => 'ابدآ سلسلتكما اليوم';

  @override
  String plantTimeLeft(String time) {
    return 'بقي $time اليوم';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num س $num2 د';
  }

  @override
  String plantM(String num) {
    return '$num د';
  }

  @override
  String plantRisky(String who) {
    return '$who لا تجميدات متبقية: إذا فات اليوم تنتهي السلسلة.';
  }

  @override
  String plantSafe(String who) {
    return '$who إذا فات اليوم، تُستخدم تجميدة تلقائيًا.';
  }

  @override
  String get plantG1 => 'شاركا كل يوم، كلاكما';

  @override
  String plantG1b(String name) {
    return 'أرسل صورة أو ملاحظة أو تسجيلًا صوتيًا، أو انقر على القلب، أو أجب عن سؤال اليوم. يُحسب اليوم عندما تفعل أنت و$name أحد هذه الأشياء قبل منتصف الليل.';
  }

  @override
  String get plantG2 => 'تكبر سلسلتكما يومًا بعد يوم';

  @override
  String get plantG2b =>
      'فعل المزيد في اليوم نفسه لا يضيف شيئًا. يوم واحد معًا = +1.';

  @override
  String get plantG3 => 'تكبر النبتة عند كل إنجاز';

  @override
  String get plantG3b =>
      '1 و3 و7 و14 و30 و60 و100 يوم، ثم الإزهار الكامل عند سنة (365 يومًا). ولا تصغر أبدًا.';

  @override
  String get plantG4 => 'تذكير عند الثامنة مساءً';

  @override
  String get plantG4b =>
      'إذا كانت السلسلة مستمرة ولم يشارك أحدكما بعد، يصله تذكير لطيف.';

  @override
  String get plantG5 => 'فاتكما يوم؟ تنقذكما تجميدة';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'تُستخدم تجميدة تلقائيًا وتبقى سلسلتكما (لكنها لا تكبر في ذلك اليوم). لكما 3 تجميدات كل شهر. تتجدد في اليوم الأول ولا تُرحّل.',
      'other': 'تُستخدم تجميدة تلقائيًا وتبقى سلسلتكما (لكنها لا تكبر في ذلك اليوم). لكما تجميدة واحدة (3 مع Plus) كل شهر. تتجدد في اليوم الأول ولا تُرحّل.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'نفدت التجميدات؟ تعطش النبتة';

  @override
  String get plantG6b =>
      'تعود السلسلة إلى 0 وتذبل النبتة. لكنها لا تموت أبدًا وتحتفظ بحجمها، وأفضل سلسلة محفوظة. شاركا معًا في اليوم التالي لإنعاشها. وتكبر من جديد عندما تصل السلسلة الجديدة إلى الإنجاز التالي.';

  @override
  String get plantG7 => 'بعد سنة: سنوات الإزهار';

  @override
  String get plantG7b =>
      'عند 365 يومًا تكون النبتة في إزهار كامل. استمرا، وكل سنة إضافية معًا تمنحكما سنة إزهار: سنتان عند 730 يومًا، و3 سنوات عند 1,095 يومًا، وهكذا. يصلكما إشعار عند كل منها.';

  @override
  String get plantHowTitle => 'كيف تعمل نبتتكما';

  @override
  String get plantHowBody => 'تكبر بكما معًا، يومًا بعد يوم.';

  @override
  String get commonGotIt => 'فهمت';

  @override
  String plantThirstyStage(String stage) {
    return '💧 عطشى · $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 إزهار كامل · السنة $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'المرحلة $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'الإجابة المتوقعة: $guess';
  }

  @override
  String get gameAnswer5 => 'أجب عن 5 أسئلة عن نفسك';

  @override
  String gameSwap(String name) {
    return 'يحاول $name أن يحزر إجاباتك. ثم تتبادلان!';
  }

  @override
  String get gameStart => 'ابدأ لعبة جديدة';

  @override
  String get gameMine => 'أسئلتي';

  @override
  String get gameWriteOwn => 'اكتب أسئلتك';

  @override
  String gameWritten(String num) {
    return 'كتبت $num';
  }

  @override
  String get gameSchedule => 'الجدول';

  @override
  String get gameNone => 'لا ألعاب بعد.';

  @override
  String get gameAboutYou => 'عنك';

  @override
  String gameAbout(String name) {
    return 'عن $name';
  }

  @override
  String get gameYourTurn => 'حان دورك';

  @override
  String get gameScores => 'نتائجكما';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString لعبة',
      many: '$countString لعبة',
      few: '$countString ألعاب',
      two: 'لعبتان',
      one: 'لعبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return 'كاملة: $num';
  }

  @override
  String gameYouKnow(String name) {
    return 'معرفتك بـ$name';
  }

  @override
  String gameKnowsYou(String name) {
    return 'معرفة $name بك';
  }

  @override
  String get gameSAnswer => 'أجب عن نفسك';

  @override
  String gameSWaitAnswer(String name) {
    return 'بانتظار إجابة $name';
  }

  @override
  String gameSGuess(String name) {
    return 'احزر إجابات $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'بانتظار أن يحزر $name';
  }

  @override
  String gameSScore(String num, String total) {
    return 'النتيجة $num/$total';
  }

  @override
  String get gameSExpired => 'انتهت · لم يلعب أحد منذ يومين';

  @override
  String get gameSYou => 'ألغيتها أنت';

  @override
  String gameSThey(String name) {
    return 'ألغاها $name';
  }

  @override
  String get commonOff => 'إيقاف';

  @override
  String get commonSoon => 'قريبًا';

  @override
  String get commonTomorrow => 'غدًا';

  @override
  String gameNext(String when) {
    return 'التالية: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'التالية: $when · عنك';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'التالية: $when · عن $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 كم تعرفني؟ نتيجتي $num/$total عن $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 كم تعرفني؟ نتيجة $name هي $num/$total عني. $verdict';
  }

  @override
  String get gameSent => 'أُرسلت إلى الدردشة';

  @override
  String get gameCancelTitle => 'إلغاء هذه اللعبة؟';

  @override
  String get gameCancelBody =>
      'لن يحصل أحد على نتيجة. يمكنك بدء لعبة جديدة في أي وقت.';

  @override
  String get gameCancel => 'إلغاء اللعبة';

  @override
  String get gameKeep => 'متابعة اللعب';

  @override
  String get gameNotFound => 'اللعبة غير موجودة';

  @override
  String get gameNotFoundBody => 'ربما كانت من ربط سابق.';

  @override
  String get gameExpired => 'انتهت هذه اللعبة';

  @override
  String get gameCancelled => 'أُلغيت اللعبة';

  @override
  String get commonSending => 'جارٍ الإرسال…';

  @override
  String get gameGuessesSent => 'أُرسلت التخمينات';

  @override
  String get gameGetting => 'جارٍ حساب نتيجتك…';

  @override
  String get gameAllAnswered => 'أجبت عن كل شيء';

  @override
  String get gameSendThem => 'أرسلها، أو ارجع لتغيير آخر إجابة.';

  @override
  String get gameSendMine => 'إرسال إجاباتي';

  @override
  String get gameChangeLast => 'تغيير آخر إجابة';

  @override
  String gameAsked(String name) {
    return 'سؤال لك من $name ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'ماذا سيقول $name؟';
  }

  @override
  String get gamePrev => 'السؤال السابق';

  @override
  String gameLeaveGuess(String name) {
    return 'يمكنك المغادرة، تبقى اللعبة مفتوحة. سنخبرك عندما يحزر $name.';
  }

  @override
  String get gameLeaveTurn =>
      'يمكنك المغادرة، تبقى اللعبة مفتوحة. سنخبرك عندما يحين دورك لتحزر.';

  @override
  String get gameLeave => 'المغادرة الآن';

  @override
  String gameV1(String emoji) {
    return 'توأم الروح! $emoji';
  }

  @override
  String get gameV2 => 'شبه مثالي ✨';

  @override
  String get gameV3 => 'قريب جدًا 😊';

  @override
  String get gameV4 => 'ما زال هناك ما نتعلمه 😅';

  @override
  String get gameV5 => 'حان وقت حديث عميق 🙈';

  @override
  String get gameYouScored => 'نتيجتك';

  @override
  String gameTheyScored(String name) {
    return 'نتيجة $name';
  }

  @override
  String get gameAnswers => 'الإجابات';

  @override
  String get gameShare => 'مشاركة النتيجة';

  @override
  String gameShareText(String link) {
    return 'كم نعرف بعضنا؟ لعبنا على Duosy، تطبيق للحبيبين ولأعز الأصدقاء. جرّبه مع شخصك المفضل: $link';
  }

  @override
  String get gameToChat => 'إرسال إلى الدردشة';

  @override
  String get gameAgain => 'العب مجددًا، دورك في الإجابة';

  @override
  String get gsWhich => 'أي أسئلة؟';

  @override
  String get gsGuesses => 'يحزر الطرف الآخر إجاباتك.';

  @override
  String get gs5of100 => '5 من أسئلتنا المئة، جديدة كل مرة';

  @override
  String get gsWriteFirst => 'اكتب أسئلتك أولًا';

  @override
  String get gsUpTo5 => 'اختر حتى 5 من أسئلتك. ونكمل نحن الباقي';

  @override
  String get gs2plus3 => '2 من أسئلتك + 3 من أسئلتنا';

  @override
  String get gsWriteOne => 'اكتب سؤالًا من عندك أولًا';

  @override
  String gsPickUpTo(String num) {
    return 'اختر $num على الأكثر';
  }

  @override
  String gsPicked(String num, String num2) {
    return 'اخترت $num · نكمل بـ$num2 لتصبح 5';
  }

  @override
  String get gsPicked5 => 'اخترت 5 · كلها لك';

  @override
  String get gsPickOne => 'اختر واحدًا على الأقل';

  @override
  String get gsStart => 'بدء اللعبة';

  @override
  String get gsNew => 'سؤال جديد';

  @override
  String get gsAskSelf => 'اسأل عن نفسك';

  @override
  String gsAskSelfBody(String name) {
    return 'اكتب أسئلة لا يعرف إجابتها سواك. يحزرها $name في لعبة.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'أنت وحدك من يراها. تظهر لـ$name في لعبة.';
  }

  @override
  String get gsTapTrue => 'انقر الآن على الإجابة الصحيحة عنك';

  @override
  String get gsWriteQ => 'اكتب السؤال';

  @override
  String get gsFillAll => 'املأ كل الخيارات';

  @override
  String get gsTapAnswer => 'انقر على الإجابة الصحيحة عنك';

  @override
  String get gsDelete => 'حذف هذا السؤال؟';

  @override
  String get gsDeleteBody => 'لن يظهر في الألعاب بعد الآن.';

  @override
  String get gsEdit => 'تعديل السؤال';

  @override
  String get gsIdea => 'تحتاج إلى فكرة؟ انقر على واحدة';

  @override
  String get gsQuestion => 'السؤال';

  @override
  String get gsOptions => 'الخيارات · انقر على الصحيح عنك';

  @override
  String gsHasToGuess(String name) {
    return 'على $name أن يحزرها.';
  }

  @override
  String get gsAddOption => 'إضافة خيار';

  @override
  String get gsAdd => 'إضافة السؤال';

  @override
  String get gsPickDay => 'اختر يومًا واحدًا على الأقل';

  @override
  String gsWillArrive(String days, String time) {
    return 'ستصل الألعاب $days عند $time';
  }

  @override
  String get gsOff => 'أُوقف الجدول';

  @override
  String get gsTitle => 'جدول الألعاب';

  @override
  String get gsAuto => 'إرسال الألعاب تلقائيًا';

  @override
  String gsTurns(String name) {
    return 'بالتناوب: عنك، ثم عن $name.';
  }

  @override
  String get gsDays => 'الأيام';

  @override
  String get gsEveryDay => 'كل يوم';

  @override
  String get gsTime => 'الوقت';

  @override
  String get commonChange => 'تغيير';

  @override
  String get gsQuestions => 'الأسئلة';

  @override
  String get gs5short => '5 من أسئلتنا المئة';

  @override
  String get gsEach => 'أسئلة كل طرف (وأسئلتنا إن لم توجد)';

  @override
  String get gs2their => '2 من أسئلته + 3 من أسئلتنا';

  @override
  String get gsWaits => 'تنتظر اللعبة الجديدة حتى تنتهي السابقة.';

  @override
  String get gsMyAnswer => 'هذه إجابتي';

  @override
  String gsOption(String num) {
    return 'الخيار $num';
  }

  @override
  String get gsRemoveOption => 'إزالة الخيار';

  @override
  String get missTitle => 'مقياس الشوق';

  @override
  String get missPast => 'الأيام السابقة';

  @override
  String missHow(String name) {
    return 'كم تشتاق إلى $name اليوم؟';
  }

  @override
  String missAlready(String name) {
    return 'وصلت إجابة $name 👀 حان دورك!';
  }

  @override
  String missSecret(String name) {
    return 'تبقى إجابتك سرية حتى يجيب $name أيضًا';
  }

  @override
  String get missLock => 'تثبيت إجابتي';

  @override
  String missLocked(String num, String emoji) {
    return 'تم التثبيت: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'بانتظار إجابة $name. سترى النتيجة معه في الوقت نفسه.';
  }

  @override
  String missSync(String emoji) {
    return 'انسجام تام $emoji شوقكما متساوٍ.';
  }

  @override
  String missWin(String name) {
    return 'فزت بهذه الجولة: شوقك إلى $name أكبر 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'شوق $name إليك أكبر اليوم 🥺';
  }

  @override
  String get missIn => 'ظهرت النتائج!';

  @override
  String get missTomorrow => 'عُد غدًا لجولة جديدة';

  @override
  String missPillYou(String num, String emoji) {
    return 'أنت $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'السنة $num';
  }

  @override
  String qDay(String num) {
    return 'اليوم $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'اليوم $num من $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'السنة $num · اليوم $num2 من $total';
  }

  @override
  String qCount(String num) {
    return 'الأسئلة: $num';
  }

  @override
  String get qUpdated => 'تم تحديث الإجابة';

  @override
  String qShare(String emoji, String link) {
    return 'سؤال يومنا على Duosy $emoji\nإنه تطبيق للحبيبين ولأعز الأصدقاء: سؤال جديد كل يوم، وتريان الإجابتين بعد أن تجيبا معًا. جرّبه مع شخصك المفضل: $link';
  }

  @override
  String get qChangePack => 'تغيير حزمة الأسئلة';

  @override
  String get qStillOpen => 'ما زال مفتوحًا من أمس';

  @override
  String get qOfDay => 'سؤال اليوم';

  @override
  String qEarlier(String name) {
    return 'أجاب $name من قبل، أجب لتفتح الإجابة';
  }

  @override
  String qAnswered(String name) {
    return 'أجاب $name، أجب لتفتح الإجابة';
  }

  @override
  String get qHint => 'إجابتك… لا تُكشف إلا عندما تجيبان معًا';

  @override
  String get qUpdate => 'تحديث إجابتي';

  @override
  String get qEditMine => 'تعديل إجابتي';

  @override
  String qNudge(String name) {
    return 'تذكير $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'وصل التذكير إلى $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'تفاعلت $emoji';
  }

  @override
  String get qShareCard => 'مشاركة هذه البطاقة';

  @override
  String get qStayOpen => 'تبقى الأسئلة بلا إجابة مفتوحة بضعة أيام.';

  @override
  String get qArrives => 'يصل سؤال جديد كل صباح.';

  @override
  String qReact(String emoji) {
    return 'تفاعل $emoji';
  }

  @override
  String get qNoPast => 'لا أسئلة سابقة بعد';

  @override
  String get qNoPastBody => 'أجيبا معًا كل يوم لتكوين مجموعتكما.';

  @override
  String get q18 => 'هل عمرك 18 عامًا أو أكثر؟';

  @override
  String get q18Body => 'حزمة «جريء» تحتوي على أسئلة للبالغين.';

  @override
  String get q18Ok => 'عمري 18 أو أكثر';

  @override
  String qConfirmToo(String name) {
    return 'يجب أن يؤكد $name أيضًا';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack للبالغين، لذا على كل منكما تأكيد أن عمره 18 عامًا أو أكثر. سنطلب من $name اختيارها أيضًا.';
  }

  @override
  String qAsk(String name) {
    return 'اطلب من $name';
  }

  @override
  String qAskedNow(String name) {
    return 'وصل الطلب إلى $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return 'أكّد $name. اختر $pack من جديد.';
  }

  @override
  String qNight(String name) {
    return 'الوقت ليل عند $name. حاول مجددًا في الصباح عنده.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'لقد طلبت من $name اليوم.';
  }

  @override
  String qPackNext(String pack) {
    return 'تبدأ $pack مع سؤالك القادم';
  }

  @override
  String qPackOn(String pack) {
    return 'اختيرت حزمة $pack';
  }

  @override
  String get qPacks => 'حزم الأسئلة';

  @override
  String get qPacksBody => 'نوع الأسئلة التي تصلكما';

  @override
  String get gnTitle => 'تصبح على خير';

  @override
  String get gnSweet => 'أحلامًا سعيدة لكما 💫';

  @override
  String get gnTime => 'حان وقت تصبح على خير';

  @override
  String get gnBoth => 'قال كل منكما تصبح على خير الليلة.';

  @override
  String gnShare(String name) {
    return 'شارك $name أجمل ما في يومك.';
  }

  @override
  String get gnEarly => 'الطقس للمساء، لكن يمكنك قول تصبح على خير مبكرًا.';

  @override
  String gnNotYet(String name) {
    return 'لم تصل تصبح على خير من $name بعد';
  }

  @override
  String gnWaiting(String name) {
    return 'بانتظار تصبح على خير من $name…';
  }

  @override
  String get gnPast => 'ليالٍ سابقة';

  @override
  String get gnP1 => 'أحلامًا سعيدة 💤';

  @override
  String get gnP2 => 'تصبح على خير يا صديقي 🌙';

  @override
  String get gnP3 => 'تصبح على خير، أحبك 🌙';

  @override
  String get gnP4 => 'لا أطيق انتظار الغد ✨';

  @override
  String get gnP5 => 'نومًا هانئًا 🧸';

  @override
  String get gnMic => 'اسمح بالميكروفون لتسجيل رسالة صوتية';

  @override
  String get gnNoRecord => 'تعذّر بدء التسجيل';

  @override
  String get gnSent => 'أُرسلت تصبح على خير 🌙';

  @override
  String get gnYours => 'تصبح على خير منك';

  @override
  String gnFor(String name) {
    return 'رسالة تصبح على خير إلى $name';
  }

  @override
  String get gnBest => 'أجمل لحظة في يومي';

  @override
  String get gnSmile => 'شيء جعلك تبتسم اليوم';

  @override
  String get gnRemoveVoice => 'إزالة التسجيل الصوتي';

  @override
  String get gnVoice => 'تسجيل صوتي';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'مع عناق $emoji',
      'other': 'مع قبلة $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'أضف عناق المساء',
      'other': 'أضف قبلة المساء',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'قل تصبح على خير';

  @override
  String get gnBestMoment => '✨ أجمل لحظة';

  @override
  String get rsByYou => 'كتبتها أنت';

  @override
  String get rsNone => 'لا أسباب بعد';

  @override
  String rsNoneBody(String name) {
    return 'عندما يكتب $name أسبابًا لك، يُفتح واحد هنا كل يوم.';
  }

  @override
  String get rsSoFar => 'أسبابك حتى الآن';

  @override
  String rsOf(String num, String total) {
    return '$num من $total من الأسباب';
  }

  @override
  String rsMore(String name) {
    return 'ما زال لدى $name المزيد ليكتبه ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return 'بالانتظار: $num · التالي $when';
  }

  @override
  String rsHere(String num) {
    return 'وصل السبب رقم $num!';
  }

  @override
  String get rsTap => 'انقر لفتحه';

  @override
  String get rsI1 => 'طريقتك في…';

  @override
  String get rsI2 => 'أنت دائمًا…';

  @override
  String get rsI3 => 'أحب عندما…';

  @override
  String get rsI4 => 'تجعلني أشعر…';

  @override
  String get rsI5 => 'لا أحد غيرك يستطيع…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when لـ$name $emoji';
  }

  @override
  String get rsFirst => 'اكتب أول سبب';

  @override
  String rsFirstBody(String name) {
    return 'أضف ما تشاء، حتى 100. يصل إلى $name واحد كل صباح.';
  }

  @override
  String get rsAdd => 'إضافة سبب';

  @override
  String get rsDelete => 'حذف هذا السبب؟';

  @override
  String rsDeleteBody(String name) {
    return 'لن يصل إلى $name.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return 'كُتب $num من $total · قرأ $name منها $num2';
  }

  @override
  String rsRead(String name) {
    return 'قرأه $name ✓';
  }

  @override
  String get rsDelivered => 'وصل، لم يُقرأ بعد';

  @override
  String rsNumber(String num) {
    return 'السبب رقم $num';
  }

  @override
  String get rsWhy => 'ما الذي يميز شخصك المفضل؟';

  @override
  String get rsAddBtn => 'إضافة السبب';

  @override
  String shFor(String name) {
    return 'إلى $name';
  }

  @override
  String shMade(String name) {
    return 'صُنع لك من $name';
  }

  @override
  String shBestie(String name) {
    return 'إلى $name، الأقرب إلى قلبي';
  }

  @override
  String shWithLove(String name) {
    return 'إلى $name، مع حبي';
  }

  @override
  String shNotBuilt(String name) {
    return 'لم يصنع $name ركنك بعد';
  }

  @override
  String get shBuildHint => 'ابدأ أنت واصنع ركنًا له. لعله يفهم التلميح 😉';

  @override
  String get shBuild => 'اصنع ركنه';

  @override
  String get shFavTitle => 'شيء مفضل';

  @override
  String get shFavSub => 'ما الذي يخصه؟';

  @override
  String shFav(String thing) {
    return 'المفضل لديك: $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'المفضل لديه: $thing';
  }

  @override
  String get shWriteHere => 'اكتبه هنا';

  @override
  String get shMessage => 'رسالة لشخصك المفضل';

  @override
  String get shHeart => 'شيء من القلب';

  @override
  String get shName => 'سمِّ ركنك';

  @override
  String get shRemovePhoto => 'إزالة هذه الصورة؟';

  @override
  String get shLeaves => 'ستُزال من الركن.';

  @override
  String get commonRemove => 'إزالة';

  @override
  String get commonPhotos => 'الصور';

  @override
  String shAddUpTo(String num) {
    return 'أضف حتى $num صور له';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num من $total من الصور';
  }

  @override
  String get shFavs => 'الأشياء المفضلة';

  @override
  String get shFavsBody => 'أغنيته وطعامه ومكانه المفضل…';

  @override
  String get shMessages => 'الرسائل';

  @override
  String get shMessagesBody => 'اترك رسائل صغيرة تُقرأ في أي وقت';

  @override
  String get shMemories => 'ذكريات مشتركة';

  @override
  String get shMemoriesBody => 'ثبّت ذكرياتكما المفضلة التي أرسلتماها';

  @override
  String get shLongPress =>
      'اضغط مطولًا على أي شيء لإزالته. يرى شخصك المفضل هذا الركن في تبويب «منك».';

  @override
  String get shNoPhotos => 'لا صور بعد';

  @override
  String get shNoMessages => 'لا رسائل بعد';

  @override
  String get shNoPinned => 'لا ذكريات مثبتة بعد';

  @override
  String get commonRename => 'إعادة تسمية';

  @override
  String shTheme(String name) {
    return 'سمة $name';
  }

  @override
  String get shPin => 'تثبيت ذكرى';

  @override
  String get shPinBody => 'اختر واحدة مما أرسلتماه';

  @override
  String get shNoMemories => 'لا ذكريات بعد';

  @override
  String get inOnDuosy => 'على Duosy';

  @override
  String get inTogether => 'معًا';

  @override
  String get inFriendship => 'من الصداقة';

  @override
  String get tallyTogether => 'معًا';

  @override
  String get tallyFriends => 'كأصدقاء';

  @override
  String get inWeeks => 'وقتكما معًا، أسبوعًا بعد أسبوع';

  @override
  String get inWho => 'من يفعل ماذا';

  @override
  String get inMood => 'المزاج، آخر أسبوعين';

  @override
  String get inNumbers => 'بالأرقام';

  @override
  String get inMoments => 'لحظات لا تُنسى';

  @override
  String inStreak(String num, String num2) {
    return 'سلسلة الأيام: $num · الأفضل $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نقرة قلب',
      many: '$countString نقرة قلب',
      few: '$countString نقرات قلب',
      two: 'نقرتا قلب',
      one: 'نقرة قلب واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString نقرة حب',
      many: '$countString نقرة حب',
      few: '$countString نقرات حب',
      two: 'نقرتا حب',
      one: 'نقرة حب واحدة',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'اتصلتما على Duosy';

  @override
  String get inFirstPhoto => 'أول صورة';

  @override
  String get inSendOne => 'أرسل واحدة!';

  @override
  String get in7 => 'سلسلة 7 أيام';

  @override
  String get in30 => 'سلسلة 30 يومًا';

  @override
  String get in100 => 'سلسلة 100 يوم';

  @override
  String get inYear => 'سنة كاملة';

  @override
  String get inBloom => 'إزهار كامل!';

  @override
  String get in100Mem => '100 ذكرى مشتركة';

  @override
  String get inFirstHang => 'أول طلعة خُطط لها وتمت';

  @override
  String get inFirstDate => 'أول موعد خُطط له وتم';

  @override
  String get inPlanOne => 'خطط لواحد';

  @override
  String get inFirstLetter => 'أول رسالة مفتوحة';

  @override
  String get inWriteOne => 'اكتب واحدة';

  @override
  String get in25 => 'كُشف 25 سببًا';

  @override
  String get in50 => '50 من أسئلة اليوم';

  @override
  String inReached(String num, String total) {
    return 'تحقق $num من $total';
  }

  @override
  String get inOffline =>
      'هذا يحتاج إلى الإنترنت. تحقق من اتصالك، ثم انقر للمحاولة مجددًا.';

  @override
  String get inCounting => 'جارٍ العد';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString شيء مشترك في 8 أسابيع',
      many: '$countString شيئًا مشتركًا في 8 أسابيع',
      few: '$countString أشياء مشتركة في 8 أسابيع',
      two: 'شيئان مشتركان في 8 أسابيع',
      one: 'شيء واحد مشترك في 8 أسابيع',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'صور وملاحظات ورسائل وتحيات مساء ومهام منجزة',
      'other': 'صور وملاحظات ورسائل حب وتحيات مساء ومهام منجزة',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'الصور والملاحظات';

  @override
  String get inW2 => 'رسائل الدردشة';

  @override
  String get inW3 => 'الأسباب والرسائل والمفاجآت';

  @override
  String get inW4 => 'تصبح على خير';

  @override
  String get inW5 => 'المهام المنجزة';

  @override
  String get inWNone => 'ابدآ بالمشاركة وسترى هنا من يفعل ماذا.';

  @override
  String get inMoodNone => 'اختر مزاجك كل يوم ليظهر تغيّره هنا 😊';

  @override
  String inCommonYou(String mood) {
    return 'مزاجك الأكثر تكرارًا: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'مزاج $name الأكثر تكرارًا: $mood';
  }

  @override
  String get inN1 => 'صور وملاحظات ورسومات';

  @override
  String get inN2 => 'نقرات قلب';

  @override
  String get inN3 => 'نقرات حب';

  @override
  String get inN4 => 'أسئلة أجبتما عنها معًا';

  @override
  String get inN5 => 'متوسط نتيجة الألعاب';

  @override
  String inN6(String name) {
    return 'مقياس الشوق (أنت · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · المتوسط $avg ❤️';
  }

  @override
  String get inN7 => 'ليالٍ قلتما فيها تصبح على خير';

  @override
  String get inN8 => 'أسباب ورسائل ومفاجآت';

  @override
  String get inMomentsNone =>
      'تفاعل مع الصور وأضف لحظات إلى خط الزمن لتراها هنا.';

  @override
  String get clSpeaker => 'مكبر الصوت';

  @override
  String get clPhone => 'الهاتف';

  @override
  String get clHeadphones => 'السماعات';

  @override
  String clBusy(String name) {
    return 'خط $name مشغول';
  }

  @override
  String clLeft(String time) {
    return 'بقي $time اليوم';
  }

  @override
  String get clGoChat => 'الذهاب إلى الدردشة (تستمر المكالمة)';

  @override
  String clOffline(String name) {
    return 'قد يكون هاتف $name غير متصل';
  }

  @override
  String clMuted(String name) {
    return 'كتم $name الصوت';
  }

  @override
  String get clWeakYou => 'اتصالك ضعيف';

  @override
  String clWeak(String name) {
    return 'اتصال $name ضعيف';
  }

  @override
  String get clSettings => 'فتح الإعدادات';

  @override
  String get clPath => 'الأذونات › الميكروفون › سماح';

  @override
  String get clUnmute => 'إلغاء الكتم';

  @override
  String get clMute => 'كتم';

  @override
  String get clEnd => 'إنهاء';

  @override
  String get haOff =>
      'الإشعارات متوقفة لتطبيق Duosy، فلا يمكن للمكالمات أن ترن. فعّلها لتظهر المكالمات فوق الشاشة.';

  @override
  String get haFull =>
      'يحتاج Android إلى موافقتك لعرض المكالمة فوق الشاشة وعلى شاشة القفل. فعّل «السماح بإشعارات ملء الشاشة» لتطبيق Duosy.';

  @override
  String get haQuiet =>
      'المكالمات مضبوطة على الوصول بصمت. في «المكالمات الواردة» فعّل النافذة المنبثقة (أو اضبطها على عاجل).';

  @override
  String get haFloat =>
      'على هذا الهاتف لا تظهر التطبيقات الجديدة فوق الشاشة حتى تسمح بذلك. في «المكالمات الواردة» فعّل «الإشعارات العائمة» / «البانر» (وشاشة القفل) لتظهر المكالمات.';

  @override
  String get haFine =>
      'يُفترض أن تظهر المكالمات فوق الشاشة. إذا لم تظهر إحداها، فراجع «المكالمات الواردة» في إعدادات إشعارات Duosy.';

  @override
  String get haTitle => 'السماح بظهور المكالمات';

  @override
  String get haHint => 'افتح الإعدادات › الإشعارات › Duosy › المكالمات الواردة';

  @override
  String ocSemantics(String name, String status) {
    return 'مكالمة مع $name، $status. انقر للعودة إلى المكالمة.';
  }

  @override
  String get ocTap => 'انقر للعودة';

  @override
  String get pwCalls => 'ساعة من المكالمات كل يوم';

  @override
  String get pwPhotos => 'صور وملاحظات ورسومات بلا حدود';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'كل حزم الأسئلة: حديث عميق، المسافات البعيدة، جريء',
      'other': 'كل حزم الأسئلة: حديث عميق، المسافات البعيدة',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'عد تنازلي بلا حدود';

  @override
  String get pwMemories => 'كل ذكرى، إلى الأبد';

  @override
  String get pwThemes => 'كل سمات الأدوات وحزم الملصقات';

  @override
  String get pwFreezes => '3 تجميدات للسلسلة كل شهر';

  @override
  String get pwH1 => 'اسمعا بعضكما كل يوم';

  @override
  String get pwH2 => 'ليبقَ الحب متدفقًا';

  @override
  String get pwH3 => 'عد تنازلي لكل شيء';

  @override
  String get pwH4 => 'احتفظا بكل ذكرى';

  @override
  String get pwH5 => 'افتحا كل حزم الأسئلة';

  @override
  String get pwH6 => 'أداة على ذوقكما';

  @override
  String pwWelcome(String name) {
    return 'أهلًا بكما في Duosy Plus ✨ وهو لدى $name أيضًا';
  }

  @override
  String pwOne(String name) {
    return 'اشتراك واحد لك ولـ$name.';
  }

  @override
  String get pwYearly => 'سنوي';

  @override
  String get pwPerYear => '/ سنة';

  @override
  String pwNote(String price) {
    return '$price / شهر · وفّر 50%';
  }

  @override
  String get pwBest => 'أفضل قيمة';

  @override
  String get pwMonthly => 'شهري';

  @override
  String get pwPerMonth => '/ شهر';

  @override
  String get pwCancel => 'الإلغاء في أي وقت';

  @override
  String pwHave(String name, String emoji) {
    return 'أنت و$name لديكما Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'إدارة الاشتراك';

  @override
  String get pwDemoTurnOff => 'العرض التجريبي: إيقاف Plus';

  @override
  String get pwSubscribe => 'اشتراك';

  @override
  String pwPriceYear(String price) {
    return '$price/سنة. يمكن الإلغاء في أي وقت من Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/شهر. يمكن الإلغاء في أي وقت من Google Play.';
  }

  @override
  String get pwRestoring => 'جارٍ استعادة المشتريات…';

  @override
  String get pwRestore => 'استعادة المشتريات';

  @override
  String get pwOn => 'Plus مفعّل';

  @override
  String get lkOffPin => 'أدخل رمز PIN لإيقاف القفل';

  @override
  String get lkOff => 'قفل التطبيق متوقف';

  @override
  String get lkOn => 'قفل التطبيق مفعّل';

  @override
  String get lkNow => 'أدخل رمز PIN الحالي';

  @override
  String get lkChanged => 'تم تغيير رمز PIN';

  @override
  String get lkTitle => 'قفل التطبيق';

  @override
  String get lkLock => 'قفل Duosy';

  @override
  String get lkAsk => 'طلب رمز PIN لفتحه على هذا الهاتف';

  @override
  String get lkFinger => 'البصمة أو الوجه';

  @override
  String get lkQuicker => 'أسرع من رمز PIN الذي يبقى صالحًا';

  @override
  String get lkChange => 'تغيير رمز PIN';

  @override
  String get lkAgain => 'الطلب مجددًا بعد المغادرة';

  @override
  String get lkRight => 'فورًا';

  @override
  String get lkWidgets =>
      'تبقى الأدوات والإشعارات ظاهرة على الشاشة الرئيسية وشاشة القفل. نسيت رمز PIN؟ تسجيل الدخول من جديد يوقف القفل.';

  @override
  String lkTooMany(String time) {
    return 'محاولات كثيرة. حاول مجددًا بعد $time.';
  }

  @override
  String get lkWrong => 'رمز PIN غير صحيح';

  @override
  String get lkChoose => 'اختر رمز PIN';

  @override
  String get lkOnce => 'اكتبه مرة أخرى';

  @override
  String get lk4 => '4 أرقام يسهل عليك تذكرها';

  @override
  String get lkSure => 'للتأكد من صحته';

  @override
  String get lkNoMatch => 'الرمزان غير متطابقين. اختر رمز PIN من جديد.';

  @override
  String get lkOpen => 'فتح Duosy';

  @override
  String get lkLocked => 'تطبيق Duosy مقفل';

  @override
  String get lkEnter => 'أدخل رمز PIN';

  @override
  String get lkForgot => 'نسيت الرمز؟';

  @override
  String get lkForgotYour => 'نسيت رمز PIN؟';

  @override
  String get lkForgotBody =>
      'سجّل الخروج، ثم سجّل الدخول بحسابك من جديد. يوقف ذلك القفل، ولا يضيع شيء مما شاركتماه.';

  @override
  String lkTyped(String num, String total) {
    return 'أُدخل $num من $total من الأرقام';
  }

  @override
  String get lkUseFinger => 'استخدام البصمة أو الوجه';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ثانية',
      many: '$countString ثانية',
      few: '$countString ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية',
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
      other: '$countString دقيقة',
      many: '$countString دقيقة',
      few: '$countString دقائق',
      two: 'دقيقتين',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'اليوم 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم $what',
      many: 'يومًا $what',
      few: 'أيام $what',
      two: 'يوم $what',
      one: 'يوم $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'النبتة في المرحلة $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'النبتة في المرحلة $num، ذابلة';
  }

  @override
  String get relToCouple => 'التبديل إلى حبيبين؟';

  @override
  String get relToFriends => 'التبديل إلى أعز الأصدقاء؟';

  @override
  String relSwitchBody(String name) {
    return 'يتغيّر هذا لكما معًا: الألوان وحزم الأسئلة وطريقة حديث التطبيق عنكما. سيرى $name التغيير أيضًا.';
  }

  @override
  String get relSwitch => 'تبديل';

  @override
  String get relNowCouple => 'أنتما الآن حبيبان 💑';

  @override
  String get relNowFriends => 'أنتما الآن أعز صديقين 👯';

  @override
  String get relTogetherSince => 'معًا منذ';

  @override
  String get relFriendsSince => 'أصدقاء منذ';

  @override
  String get relDateSaved => 'تم حفظ التاريخ';

  @override
  String get relAnniversary => 'ذكرانا السنوية';

  @override
  String get relFriendiversary => 'ذكرى صداقتنا';

  @override
  String get relAdded => 'أُضيفت إلى العد التنازلي 📅';

  @override
  String get relTitle => 'العلاقة';

  @override
  String relYouAnd(String name) {
    return 'أنت و$name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'معًا منذ اليوم',
      'other': 'أصدقاء منذ اليوم',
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
      other: 'معًا منذ $countString يوم',
      many: 'معًا منذ $countString يومًا',
      few: 'معًا منذ $countString أيام',
      two: 'معًا منذ يومين',
      one: 'معًا منذ يوم',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أصدقاء منذ $countString يوم',
      many: 'أصدقاء منذ $countString يومًا',
      few: 'أصدقاء منذ $countString أيام',
      two: 'أصدقاء منذ يومين',
      one: 'أصدقاء منذ يوم',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'متصلان منذ $date';
  }

  @override
  String get relType => 'نوع العلاقة';

  @override
  String get relCouple => 'حبيبان';

  @override
  String get relBestFriends => 'أعز الأصدقاء';

  @override
  String relShared(String name) {
    return 'مشترك مع $name. يحدد الألوان وحزم الأسئلة وطريقة حديث Duosy عنكما.';
  }

  @override
  String relIsMy(String name) {
    return '$name بالنسبة لي…';
  }

  @override
  String relNotPicked(String name) {
    return 'لم يختر $name بعد ماذا تكون بالنسبة له.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return 'أنت بالنسبة لـ$name: $label $emoji';
  }

  @override
  String get relNickname => 'اللقب';

  @override
  String get relTheirNick => 'لقب شخصك المفضل';

  @override
  String get relRemoveNick => 'إزالة اللقب';

  @override
  String get relNickRemoved => 'أُزيل اللقب';

  @override
  String get relNickSaved => 'تم حفظ اللقب';

  @override
  String get relSaveNick => 'حفظ اللقب';

  @override
  String get relOnlyYou =>
      'أنت وحدك من يراه. يحل محل الاسم في تطبيقك وعلى أداتك.';

  @override
  String get relAddDate => 'أضف تاريخ بداية علاقتكما';

  @override
  String get relRemoveDate => 'إزالة التاريخ';

  @override
  String get relDateRemoved => 'أُزيل التاريخ';

  @override
  String get relCountAnn => 'عد تنازلي لذكرانا السنوية';

  @override
  String get relCountFr => 'عد تنازلي لذكرى صداقتنا';

  @override
  String relConnectedOn(String date) {
    return 'متصلان على Duosy منذ $date.';
  }

  @override
  String get relConnection => 'الاتصال';

  @override
  String relUnpairQ(String name) {
    return 'فك الربط مع $name؟';
  }

  @override
  String relUnpairBody(String name) {
    return 'ستُحذف ذكرياتكما وأسئلتكما والعد التنازلي والنبتة بعد 7 أيام. حتى ذلك الحين يمكنكما تصديرها، أو الربط معًا من جديد للاحتفاظ بكل شيء. سيصل إشعار إلى $name.';
  }

  @override
  String get relUnpair => 'فك الربط';

  @override
  String relUnpairFrom(String name) {
    return 'فك الربط مع $name';
  }

  @override
  String get relUnpairWhat => 'يحذف ذكرياتكما وأسئلتكما والعد التنازلي والنبتة';

  @override
  String get ppProfile => 'الملف الشخصي';

  @override
  String get ppNot => 'غير متصل بأحد';

  @override
  String get ppNotBody => 'اتصل بشخصك المفضل لرؤية ملفه.';

  @override
  String get ppPhoto => 'صورة الملف الشخصي';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji بالنسبة لك: $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'أنت بالنسبة له: $label';
  }

  @override
  String get ppCoupleChip => '💞 حبيبان';

  @override
  String get ppFriendsChip => '✨ أعز الأصدقاء';

  @override
  String get ppMessage => 'رسالة';

  @override
  String get ppCall => 'اتصال';

  @override
  String get ppSnap => 'إرسال سناب';

  @override
  String get ppLove => 'إرسال حب';

  @override
  String ppHow(String name) {
    return 'كيف حال $name';
  }

  @override
  String get ppNoMood => 'لا مزاج اليوم';

  @override
  String get ppNotSet => 'لم يُحدد بعد';

  @override
  String ppSet(String when) {
    return 'حُدد $when';
  }

  @override
  String get ppYouTwo => 'أنتما';

  @override
  String ppSince(String date) {
    return 'منذ $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'سلسلة الأيام: $num · الأفضل $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'سلسلة الأيام: $num · أفضل ما وصلتما إليه';
  }

  @override
  String ppLast(String date) {
    return 'آخر لقاء $date';
  }

  @override
  String get ppNick => 'اللقب وبماذا تناديان بعضكما';

  @override
  String get ppInSettings => 'في إعدادات العلاقة';

  @override
  String get ppSameTime => 'التوقيت نفسه لديكما';

  @override
  String ppH(String num) {
    return '$num س';
  }

  @override
  String ppMin(String num) {
    return '$num د';
  }

  @override
  String ppAhead(String span) {
    return 'متقدم عنك $span';
  }

  @override
  String ppBehind(String span) {
    return 'متأخر عنك $span';
  }

  @override
  String ppIts(String time) {
    return 'الساعة هناك $time';
  }

  @override
  String ppStatus(String when) {
    return 'الحالة · $when';
  }

  @override
  String mdSee(String name) {
    return 'يستطيع $name رؤيتها الآن';
  }

  @override
  String get mdTitle => 'المزاج والحالة';

  @override
  String mdTheirs(String name, String mood) {
    return 'مزاج $name: $mood';
  }

  @override
  String get mdHow => 'كيف تشعر؟';

  @override
  String get mdStatus => 'الحالة';

  @override
  String get mdUpTo => 'ماذا تفعل الآن؟';

  @override
  String get commonClear => 'مسح';

  @override
  String mdShare(String name) {
    return 'مشاركة مع $name';
  }

  @override
  String get alWhen => 'متى التقيتما آخر مرة؟';

  @override
  String alSaved(String emoji) {
    return 'تم الحفظ $emoji';
  }

  @override
  String alTell(String name) {
    return 'أخبر Duosy متى رأيت $name آخر مرة، وستحسب الأداة الوقت لك.';
  }

  @override
  String alLast(String when) {
    return 'آخر لقاء $when';
  }

  @override
  String alNow(String emoji) {
    return 'نحن معًا الآن $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'استمتعا بكل دقيقة $emoji';
  }

  @override
  String get alPick => 'اختر وقت آخر لقاء';

  @override
  String get alShows => 'ماذا تعرض';

  @override
  String get alS1 => 'صورة ذكرى مختلفة كل يوم، مما حفظتماه';

  @override
  String alS2(String name) {
    return 'عبارة لطيفة لليوم، أو آخر نقرة وصلت من $name';
  }

  @override
  String get alS3 => 'كم مضى على آخر لقاء بينكما';

  @override
  String get wdAdd => 'إضافة إلى الشاشة الرئيسية';

  @override
  String get alPath =>
      'اضغط مطولًا على الشاشة الرئيسية ← الأدوات المصغّرة ← Duosy ← معي دائمًا';

  @override
  String alChip(String emoji) {
    return '$emoji معي دائمًا';
  }

  @override
  String get asNever => 'متى كان آخر لقاء؟';

  @override
  String asNow(String emoji) {
    return 'معًا الآن $emoji';
  }

  @override
  String asHours(String num) {
    return 'التقيتما قبل $num س';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مضى $countString يوم على لقائنا',
      many: 'مضى $countString يومًا على لقائنا',
      few: 'مضت $countString أيام على لقائنا',
      two: 'مضى يومان على لقائنا',
      one: 'مضى يوم على لقائنا',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title على شاشتك الرئيسية $emoji';
  }

  @override
  String get wdTheme => 'السمة';

  @override
  String wdUnlock(String name) {
    return 'افتح $name مع Plus';
  }

  @override
  String get wdAd => 'شاهد إعلانًا لتجربتها 24 س';

  @override
  String wdTrying(String name, String emoji) {
    return 'تجرّب $name لمدة 24 ساعة $emoji';
  }

  @override
  String wdUse(String name) {
    return 'استخدام $name على أدواتي';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'أدواتك الآن بسمة $name $emoji';
  }

  @override
  String get wdHelp => 'مساعدة الأدوات';

  @override
  String wdOnYour(String name) {
    return '$name، على شاشتك الرئيسية';
  }

  @override
  String get wdTapSizes => 'انقر على أداة لرؤية أحجامها، أو على + لإضافتها';

  @override
  String get wdLatest => 'آخر صورة';

  @override
  String get wdLove => 'صورة حب';

  @override
  String wdLatestBody(String name) {
    return 'آخر صورة أو ملاحظة أو رسمة من $name';
  }

  @override
  String get wdCountdown => 'العد التنازلي';

  @override
  String get wdCountBody => 'الأيام المتبقية حتى لقائكما';

  @override
  String get wdStreakPlant => 'نبتة السلسلة';

  @override
  String get wdLovePlant => 'نبتة الحب';

  @override
  String get wdPlantBody => 'نبتتكما المشتركة وسلسلتكما';

  @override
  String get wdAlwaysBody => 'ذكرى، عبارة لطيفة، ووقت الفراق';

  @override
  String get wdAdded => 'أُضيفت';

  @override
  String wdSizes(String num) {
    return 'الأحجام: $num';
  }

  @override
  String wdIsAdded(String title) {
    return 'أُضيفت $title';
  }

  @override
  String wdAddNamed(String title) {
    return 'إضافة $title';
  }

  @override
  String wdWaiting(String name) {
    return 'بانتظار أول صورة من $name';
  }

  @override
  String get wdAddDate => 'أضف تاريخًا';

  @override
  String get wdToday => 'اليوم!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم حتى $title',
      many: 'يومًا حتى $title',
      few: 'أيام حتى $title',
      two: 'يوم حتى $title',
      one: 'يوم حتى $title',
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
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يوم',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 اليوم 1';

  @override
  String get wdThinking => 'أفكر فيك 💭';

  @override
  String get wdNextUp => '🎉 القادم';

  @override
  String get wdNextDate => '💕 الموعد القادم';

  @override
  String get wdOurStreak => '🌱 نبتة سلسلتنا';

  @override
  String get wdOurLove => '🌱 نبتة حبنا';

  @override
  String get wdStartStreak => 'ابدآ سلسلتكما اليوم 🌱';

  @override
  String get wdNeeds => 'تحتاج إلى بعض الحب 💧';

  @override
  String get wdAtSize =>
      'أُضيفت بهذا الحجم. اضغط عليها مطولًا هناك لتغيير حجمها.';

  @override
  String wdAddedSize(String size) {
    return 'أُضيفت بحجم $size. اضغط عليها مطولًا واسحب أطرافها.';
  }

  @override
  String get wdAnother => 'إضافة واحدة أخرى';

  @override
  String get wdHow => 'طريقة الإضافة';

  @override
  String wdDrop(String title) {
    return '«$title» في مكانها';
  }

  @override
  String get wdSetMet => 'حدد وقت آخر لقاء';

  @override
  String get ugTime => 'حان وقت التحديث';

  @override
  String get ugBody =>
      'هذه النسخة من Duosy قديمة ولا تواكب نسخة الطرف الآخر. حدّث للمتابعة، وكل ما شاركتماه بأمان.';

  @override
  String get ugUpdate => 'تحديث Duosy';

  @override
  String get uiLoading => 'جارٍ التحميل';

  @override
  String get uiOffline => 'لا إنترنت · ما ترسله يصل عند عودة الاتصال';

  @override
  String get uiOnline => 'عاد الاتصال';

  @override
  String get uiHide => 'إخفاء';

  @override
  String get uiNotNow => 'ليس الآن';

  @override
  String uiOf(String num, String total) {
    return 'أُنجز $num من $total';
  }

  @override
  String get wdOnHomeShort => 'على شاشتك الرئيسية';

  @override
  String get appTagline => 'تطبيق للحبيبين ولأعز الأصدقاء';

  @override
  String get ntPerson => 'شخصك المفضل';

  @override
  String ntCallWith(String name) {
    return 'مكالمة مع $name';
  }

  @override
  String get ntMissedCall => 'مكالمة فائتة';

  @override
  String get ntCallBack => 'معاودة الاتصال';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString رسالة جديدة',
      many: '$countString رسالة جديدة',
      few: '$countString رسائل جديدة',
      two: 'رسالتان جديدتان',
      one: 'رسالة جديدة',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'معجب سري 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'وصلتك ملاحظة من $name',
      'doodle': 'وصلتك رسمة من $name',
      'location': 'وصلك موقع $name',
      'other': 'وصلتك صورة من $name',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'وصلتك ملاحظة من معجب سري 🕵️',
      'doodle': 'وصلتك رسمة من معجب سري 🕵️',
      'location': 'وصلك موقع معجب سري 🕵️',
      'other': 'وصلتك صورة من معجب سري 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'إنها على شاشتك الرئيسية الآن';

  @override
  String get ntTapOneBack => 'انقر لترد بواحدة';

  @override
  String get ntTapBack => 'رد بنقرة ليصل إحساسك.';

  @override
  String get ntRevealed => 'كُشفت الإجابات! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'شاهد ماذا قال $name عن «$question»';
  }

  @override
  String get ntMissRevealed => 'كُشف مقياس الشوق 🥺';

  @override
  String ntMissHow(String name) {
    return 'كم تشتاق إلى $name؟';
  }

  @override
  String get ntMissWho => 'شاهد من يشتاق أكثر';

  @override
  String ntMissAnswered(String name) {
    return 'أجاب $name. أجب لترى إجابته 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'سبب جديد من $name $emoji';
  }

  @override
  String get ntReasonReady => 'سبب اليوم جاهز. انقر لقراءته.';

  @override
  String ntLetter(String name, String emoji) {
    return 'فُتحت للتو رسالة من $name $emoji';
  }

  @override
  String get ntRead => 'انقر لقراءتها';

  @override
  String ntSurprise(String name) {
    return 'وصلتك مفاجأة من $name 🎁';
  }

  @override
  String get ntUnwrap => 'انقر لفتحها';

  @override
  String ntGoodnight(String name) {
    return 'تصبح على خير من $name 🌙';
  }

  @override
  String get ntSweet => 'أحلامًا سعيدة لكما 💫';

  @override
  String get ntSayBack => 'رد بتصبح على خير';

  @override
  String ntGuessed(String name) {
    return 'انتهى $name من التخمين 🎯';
  }

  @override
  String ntGameSent(String name) {
    return 'وصلتك لعبة من $name، حان دورك!';
  }

  @override
  String ntGameTurn(String name) {
    return 'انتهى $name، حان دورك!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'النتيجة $num/$total. شاهد التفاصيل';
  }

  @override
  String get ntGameHow => 'كم تعرف الطرف الآخر؟';

  @override
  String ntBegan(String time) {
    return 'بدأت عند $time';
  }

  @override
  String get ntOnline => 'عبر الإنترنت';

  @override
  String get ntInPerson => 'وجهًا لوجه';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'حان وقت الطلعة!',
      'romantic': 'حان وقت موعدكما!',
      'meetup': 'حان وقت اللقاء!',
      'trip': 'حان وقت رحلتكما!',
      'call': 'حان وقت مكالمتكما!',
      'birthday': 'اليوم عيد ميلاد!',
      'anniversary': 'إنها ذكراكما السنوية!',
      'other': 'حان الوقت!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'طلعتكما اليوم!',
      'romantic': 'موعدكما اليوم!',
      'meetup': 'لقاؤكما اليوم!',
      'trip': 'تبدأ رحلتكما اليوم!',
      'call': 'مكالمتكما اليوم!',
      'birthday': 'اليوم عيد ميلاد!',
      'anniversary': 'إنها ذكراكما السنوية!',
      'other': 'إنه اليوم!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'في $date';
  }

  @override
  String get adSponsored => 'إعلان ممول';

  @override
  String adRewardCountdown(String seconds) {
    return 'إعلان تجريبي — تُفتح مكافأتك بعد $seconds ث';
  }

  @override
  String get adSkipNoReward => 'تخطي (دون مكافأة)';

  @override
  String get pwDemoNoCharge => 'الوضع التجريبي: لا توجد رسوم فعلية.';

  @override
  String get pwDemoNothingRestore =>
      'لا توجد مشتريات لاستعادتها في الوضع التجريبي';

  @override
  String get widgetHelpSamsungBattery =>
      'الإعدادات → التطبيقات → Duosy → البطارية → غير مقيّد';

  @override
  String get widgetHelpXiaomiAutostart =>
      'الإعدادات → التطبيقات → إدارة التطبيقات → Duosy → التشغيل التلقائي: مفعّل';

  @override
  String get widgetHelpXiaomiBattery => 'توفير البطارية → بلا قيود';

  @override
  String get widgetHelpOppoBattery =>
      'الإعدادات → البطارية → Duosy → السماح بالنشاط في الخلفية';

  @override
  String get widgetHelpOppoAutostart =>
      'الإعدادات → التطبيقات → Duosy → التشغيل التلقائي: مفعّل';

  @override
  String get widgetHelpVivoBattery =>
      'الإعدادات → البطارية → استهلاك الطاقة في الخلفية → Duosy: السماح';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → مدير التطبيقات → التشغيل التلقائي → Duosy: مفعّل';

  @override
  String get widgetHelpPixelBattery =>
      'الإعدادات → التطبيقات → Duosy → استخدام بطارية التطبيق → غير مقيّد';

  @override
  String get startupTitle => 'لنحاول مرة أخرى';

  @override
  String get startupErrorBody => 'تعذّر بدء Duosy. يُرجى المحاولة مرة أخرى.';

  @override
  String get startupTimeoutBody =>
      'يستغرق بدء Duosy وقتًا أطول من المتوقع. يُرجى المحاولة مرة أخرى.';

  @override
  String get diagTitle => 'حالة الأدوات';

  @override
  String get diagIntro => 'تحقّق مما قد يؤخر أدوات الشاشة الرئيسية.';

  @override
  String get diagLastUpdate => 'آخر تحديث لبيانات الأداة';

  @override
  String get diagNever => 'لم يُسجَّل أي تحديث بعد';

  @override
  String get diagSyncHint =>
      'حُفظت على هذا الهاتف؛ قد تتحدّث الشاشة الرئيسية لاحقًا.';

  @override
  String get diagPending => 'الإرسالات المعلّقة';

  @override
  String get diagQueueHint =>
      'تنتظر الإرسالات المحفوظة اتصال الإنترنت. أعد محاولة رسائل الدردشة الفاشلة من الدردشة.';

  @override
  String get diagNotifications => 'إذن الإشعارات';

  @override
  String get diagAllowed => 'مسموح';

  @override
  String get diagBlocked => 'محظور';

  @override
  String get diagUnknown => 'تعذّر التحقّق';

  @override
  String get diagBattery => 'النشاط في الخلفية';

  @override
  String get diagBatteryRestricted => 'استخدام الخلفية مقيّد';

  @override
  String get diagBatterySaver => 'توفير البطارية مفعّل';

  @override
  String get diagBatteryExempt => 'مستثنى من تحسين البطارية';

  @override
  String get diagBatteryOptimized => 'تحسين البطارية مفعّل';

  @override
  String get diagBatteryHint =>
      'قد تؤخر إعدادات البطارية أو التشغيل التلقائي الخاصة بالهاتف التحديثات أيضًا.';

  @override
  String get diagRefresh => 'تحقّق مجددًا';

  @override
  String get diagChecking => 'جارٍ التحقّق…';

  @override
  String get diagSettingsFailed =>
      'تعذّر فتح الإعدادات. راجع المساعدة الخاصة بهاتفك.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending قيد الانتظار · $failed فشل';
  }

  @override
  String get metricsTitle => 'الاستخدام والأداء';

  @override
  String get metricsBody =>
      'قياس اختياري عبر Firebase للاقتران وإعداد الأدوات والسرعة. يستخدم معرّف نسخة التطبيق، ولا يستخدم رسائلك أو صورك أو اسمك أو رمز الدعوة. متوقف افتراضيًا ويمكن تغييره في أي وقت.';

  @override
  String get metricsSaveFailed => 'تعذّر حفظ اختيارك. حاول مجددًا.';

  @override
  String get previewTitle => 'معاينة الإشعارات';

  @override
  String get previewHint =>
      'لهذا الهاتف، مقفلاً أو مفتوحًا. تخفي الأوضاع الخاصة الصور وفقاعات الدردشة. قد يخفي Android المزيد. الأدوات وشاشات المنبّه منفصلة.';

  @override
  String get previewFull => 'المحتوى الكامل';

  @override
  String get previewFullHint => 'عرض المرسل ونص الرسالة والصور.';

  @override
  String get previewName => 'الاسم فقط';

  @override
  String get previewNameHint =>
      'عرض الاسم مع رسالة عامة. إذا كان المرسل مجهولًا، يظهر Duosy.';

  @override
  String get previewGeneric => 'رسالة عامة';

  @override
  String get previewGenericHint =>
      'عرض Duosy ورسالة عامة دون اسم أو نص خاص أو صورة.';

  @override
  String get previewSaving => 'جارٍ الحفظ…';

  @override
  String get previewSaveFailed => 'تعذّر الحفظ. اتصل بالإنترنت وحاول مجددًا.';

  @override
  String get ntPrivatePreview => 'افتح Duosy لرؤية إشعارك.';

  @override
  String get libraryTitle => 'البحث في الدردشة';

  @override
  String get libraryRefresh => 'تحديث';

  @override
  String get librarySearch => 'ابحث في الرسائل والتعليقات';

  @override
  String get libraryAll => 'الكل';

  @override
  String get libraryStarred => 'المميزة بنجمة';

  @override
  String get libraryText => 'نصوص';

  @override
  String get libraryPhotos => 'صور';

  @override
  String get libraryVoice => 'صوت';

  @override
  String get libraryPrivateHint =>
      'تتزامن النجوم بشكل خاص مع حسابك. ولا تحتفظ بالرسائل ذاتية الاختفاء.';

  @override
  String get libraryHint =>
      'يتم البحث على هذا الجهاز. حمّل الرسائل الأقدم للبحث فيها.';

  @override
  String get libraryError => 'تعذر تحميل الرسائل. يرجى التحديث.';

  @override
  String get libraryStarEmpty => 'لا توجد رسائل مميزة متاحة.';

  @override
  String get libraryEmpty => 'لا توجد نتائج في الرسائل المحمّلة.';

  @override
  String get libraryOffline =>
      'يُعرض السجل المخزن مؤقتًا. اتصل وحدّث للنتائج الحالية.';

  @override
  String get libraryStop => 'إيقاف';

  @override
  String get libraryOlder => 'البحث في الرسائل الأقدم';

  @override
  String get librarySearching => 'جارٍ البحث في الرسائل الأقدم…';

  @override
  String get libraryUnstar => 'إزالة النجمة';

  @override
  String get libraryStar => 'تمييز بنجمة خاصة';

  @override
  String get libraryStarFailed => 'تعذر تحديث النجمة. حاول مجددًا.';

  @override
  String get libraryUnavailable => 'لم تعد هذه الرسالة أو الدردشة متاحة.';
}
