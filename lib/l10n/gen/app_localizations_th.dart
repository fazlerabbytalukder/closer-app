// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get navHome => 'หน้าหลัก';

  @override
  String get navTogether => 'ด้วยกัน';

  @override
  String get navSend => 'ส่ง';

  @override
  String get navSendHint => 'ส่งไปที่วิดเจ็ตของเขา';

  @override
  String get navMemories => 'ความทรงจำ';

  @override
  String get navMe => 'ฉัน';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get commonOk => 'ตกลง';

  @override
  String get commonSomethingWrong => 'เกิดข้อผิดพลาด โปรดลองอีกครั้ง';

  @override
  String get commonOn => 'เปิด';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString วัน',
      one: '$countString วัน',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'คนของคุณ';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'ทิ้งจดหมายนี้ไหม',
      'surprise': 'ทิ้งเซอร์ไพรส์นี้ไหม',
      'changes': 'ทิ้งการเปลี่ยนแปลงไหม',
      'question': 'ทิ้งคำถามนี้ไหม',
      'other': 'ทิ้งสิ่งนี้ไหม',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'สิ่งที่คุณเขียนไว้ตรงนี้จะหายไป';

  @override
  String get discardOk => 'ทิ้ง';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'แฟนสาว',
      'boyfriend': 'แฟนหนุ่ม',
      'partner': 'คนรัก',
      'wife': 'ภรรยา',
      'husband': 'สามี',
      'fiance': 'คู่หมั้น',
      'best_friend': 'เพื่อนสนิท',
      'bff': 'BFF',
      'bestie': 'เพื่อนซี้',
      'sibling': 'พี่น้อง',
      'other': 'คนรัก',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'ยังไม่ได้เชื่อมต่อ';

  @override
  String meIsYour(String name, String label) {
    return '$name คือ$labelของคุณ';
  }

  @override
  String meCoupleWith(String name) {
    return 'เป็นคู่รักกับ $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'เป็นเพื่อนสนิทกับ $name';
  }

  @override
  String get meSinceToday => 'ตั้งแต่วันนี้';

  @override
  String meSinceDate(String date) {
    return 'ตั้งแต่ $date';
  }

  @override
  String get meSetMood => 'ตั้งอารมณ์ของคุณ';

  @override
  String meAddStatus(String name) {
    return 'เพิ่มสถานะให้ $name';
  }

  @override
  String get meWidgets => 'วิดเจ็ต';

  @override
  String get meWidgetsThemes => 'วิดเจ็ตและธีมของฉัน';

  @override
  String get widgetHelpTitle => 'วิดเจ็ตไม่อัปเดตใช่ไหม';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String mePartnerProfile(String name) {
    return 'โปรไฟล์ของ $name';
  }

  @override
  String get settingsRelationship => 'ความสัมพันธ์';

  @override
  String get meInsights => 'เรื่องราวของเราสองคน';

  @override
  String get meNotificationsAppearance => 'การแจ้งเตือนและหน้าตา';

  @override
  String get privacyTitle => 'ความเป็นส่วนตัวและข้อมูล';

  @override
  String get helpTitle => 'ความช่วยเหลือและความเห็น';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get meDemoMode => 'โหมดทดลอง (ในเครื่องนี้)';

  @override
  String get meEditProfile => 'แก้ไขโปรไฟล์';

  @override
  String get mePlusActive => 'Duosy Plus ใช้งานอยู่';

  @override
  String get mePlusGet => 'รับ Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'ใช้ร่วมกับ $name';
  }

  @override
  String get mePlusPitch =>
      'ส่งไม่จำกัด ทุกชุดคำถาม ทุกความทรงจำ — สำหรับทั้งสองคน';

  @override
  String get settingsRelationshipRow =>
      'ประเภทความสัมพันธ์ คำเรียก และวันครบรอบ';

  @override
  String get settingsCouple => 'คู่รัก';

  @override
  String get settingsBestFriends => 'เพื่อนสนิท';

  @override
  String get settingsNicknameFriends => 'ชื่อเล่น เป็นเพื่อนกันตั้งแต่';

  @override
  String get settingsNicknameCouple => 'ชื่อเล่น คบกันตั้งแต่';

  @override
  String get settingsNotifications => 'การแจ้งเตือน';

  @override
  String get settingsTaps => 'แตะบอกว่าคิดถึง';

  @override
  String get settingsDailyQuestion => 'คำถามประจำวัน';

  @override
  String get settingsChat => 'แชตและคำบอกฝันดี';

  @override
  String get settingsReminders => 'เตือนเรื่องต้นไม้และปฏิทิน';

  @override
  String get settingsPhotos => 'รูป โน้ต และภาพวาด';

  @override
  String get settingsPhotosHint =>
      'ส่งถึงวิดเจ็ตของคุณเสมอ เปลี่ยนเสียงได้ในการตั้งค่า Android';

  @override
  String get settingsAlwaysOn => 'เปิดเสมอ';

  @override
  String get settingsQuietHours => 'ช่วงเวลาเงียบ';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · วิดเจ็ตยังอัปเดตแบบเงียบ ๆ';
  }

  @override
  String get settingsQuietOff => 'หยุดแจ้งเตือนตอนกลางคืน';

  @override
  String get settingsFrom => 'จาก';

  @override
  String get settingsTo => 'ถึง';

  @override
  String get settingsQuietStartSame => 'เลือกเวลาเริ่มให้ต่างจากเวลาสิ้นสุด';

  @override
  String get settingsQuietEndSame => 'เลือกเวลาสิ้นสุดให้ต่างจากเวลาเริ่ม';

  @override
  String get settingsAllowNotifications => 'อนุญาตการแจ้งเตือน';

  @override
  String get settingsAndroidPermission => 'สิทธิ์ของ Android';

  @override
  String get settingsNotificationsOn => 'การแจ้งเตือนเปิดอยู่';

  @override
  String get settingsNotificationsOff =>
      'การแจ้งเตือนปิดอยู่ เปิดได้ที่นี่ทุกเมื่อ';

  @override
  String get settingsTurnOnAllow => 'เปิด “อนุญาตการแจ้งเตือน” ให้ Duosy';

  @override
  String get settingsEnableInAndroid => 'เปิดการแจ้งเตือนในการตั้งค่า Android';

  @override
  String get settingsCallPopup => 'ป๊อปอัปสายเรียกเข้า';

  @override
  String get settingsCallPopupHint => 'ให้สายโทรแสดงบนสุดของหน้าจอ';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsLanguageSheetHint =>
      'สำหรับ Duosy ในเครื่องนี้ คนของคุณยังใช้ภาษาของเขาเอง';

  @override
  String get settingsLanguagePhone => 'ตามโทรศัพท์';

  @override
  String get settingsAppearance => 'หน้าตา';

  @override
  String get settingsThemeSystem => 'ตามระบบ';

  @override
  String get settingsThemeLight => 'สว่าง';

  @override
  String get settingsThemeDark => 'มืด';

  @override
  String get settingsTextSize =>
      'ขนาดตัวอักษรเป็นไปตามการตั้งค่าฟอนต์ของ Android';

  @override
  String get signOutTitle => 'ออกจากระบบไหม';

  @override
  String get signOutBody =>
      'วิดเจ็ตจะแสดง “เปิด Duosy เพื่อเชื่อมต่อ” จนกว่าคุณจะเข้าสู่ระบบอีกครั้ง';

  @override
  String get deleteTitle => 'ลบบัญชีของคุณไหม';

  @override
  String get deleteBody =>
      'การลบนี้จะลบโปรไฟล์ ทุกสิ่งที่คุณส่ง และการจับคู่ของคุณอย่างถาวร ย้อนกลับไม่ได้';

  @override
  String get deleteOk => 'ลบถาวร';

  @override
  String get deleteProgress => 'กำลังลบบัญชี… อาจใช้เวลาสองสามนาที';

  @override
  String get exportBusy => 'ไฟล์ส่งออกยังสร้างไม่เสร็จ จะเปิดเมื่อพร้อม';

  @override
  String get exportStarted =>
      'กำลังสร้างไฟล์ส่งออก… อาจใช้เวลาสองสามนาที จะเปิดเมื่อพร้อม';

  @override
  String get exportEmpty => 'ยังไม่มีอะไรให้ส่งออก';

  @override
  String get exportShareText => 'ไฟล์ส่งออกความทรงจำ Duosy';

  @override
  String get privacyOnPhone => 'ในเครื่องนี้';

  @override
  String get privacyAppLock => 'ล็อกแอป';

  @override
  String get privacyAppLockHint => 'ถาม PIN ก่อนเปิด Duosy';

  @override
  String get privacyYourMemories => 'ความทรงจำของคุณ';

  @override
  String get privacyExport => 'ส่งออกความทรงจำของเรา';

  @override
  String get privacyExportHint => 'รูป + ไฟล์ JSON';

  @override
  String privacyUnpair(String name) {
    return 'เลิกจับคู่กับ $name';
  }

  @override
  String get privacyUnpairHint => 'ความทรงจำร่วมจะถูกลบหลัง 7 วัน';

  @override
  String privacyUnpairTitle(String name) {
    return 'เลิกจับคู่กับ $name ไหม';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'ความทรงจำ คำถาม การนับถอยหลัง และต้นไม้ของทั้งคู่จะถูกลบหลัง 7 วัน ก่อนถึงตอนนั้นทั้งสองคนยังส่งออกได้ หรือจับคู่กันใหม่เพื่อเก็บทุกอย่างไว้ $name จะได้รับแจ้ง';
  }

  @override
  String get privacyUnpairOk => 'เลิกจับคู่';

  @override
  String get privacyAccount => 'บัญชี';

  @override
  String get privacyDelete => 'ลบบัญชีของฉัน';

  @override
  String get privacyDeleteHint => 'ลบถาวร พร้อมทุกสิ่งที่คุณส่ง';

  @override
  String get privacyLegal => 'ข้อกฎหมาย';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get privacyTerms => 'ข้อกำหนดการใช้งาน';

  @override
  String get privacyByDesign => 'เป็นส่วนตัวตั้งแต่แรก';

  @override
  String privacyPromise(String name) {
    return 'ไม่มีโปรไฟล์สาธารณะ ไม่มีการค้นหา ไม่มีคนแปลกหน้า มีแค่คุณกับ $name ที่เห็นสิ่งที่แชร์กัน ข้อมูลตำแหน่งในรูปจะถูกลบออก ข้อมูลถูกเข้ารหัสทั้งตอนส่งและตอนเก็บ (ไม่ใช่แบบต้นทางถึงปลายทาง)';
  }

  @override
  String get privacyNoStrangers => 'ไม่มีคนแปลกหน้า';

  @override
  String get privacyNoLocation => 'ไม่มีตำแหน่งในรูป';

  @override
  String get privacyEncrypted => 'เข้ารหัสแล้ว';

  @override
  String get helpCommon => 'คำถามที่พบบ่อย';

  @override
  String get helpFastQ => 'รูปส่งถึงเร็วแค่ไหน';

  @override
  String get helpFastA =>
      'ปกติภายในไม่กี่วินาที บางเครื่องหน่วงงานเบื้องหลังเพื่อประหยัดแบต — ดู “วิดเจ็ตไม่อัปเดตใช่ไหม”';

  @override
  String get helpPlusQ => 'Duosy Plus ใช้ร่วมกันได้ไหม';

  @override
  String get helpPlusA =>
      'ได้ แพ็กเกจเดียวใช้ได้ทั้งสองคน ถ้าเลิกจับคู่ Plus จะอยู่กับคนที่ซื้อ';

  @override
  String get helpConnectQ => 'เชื่อมต่อกันอย่างไร';

  @override
  String get helpConnectA =>
      'คนหนึ่งแตะ “เชิญคนของคุณ” แล้วส่งรหัส 6 ตัว (หรือลิงก์) อีกคนแตะ “ฉันมีรหัส” แล้วใส่รหัส พอรหัสผ่านก็เชื่อมต่อกันทันที เป็นคู่รักหรือเพื่อนสนิทตามที่คนเชิญเลือก เปลี่ยนประเภทความสัมพันธ์ทีหลังได้ใน การตั้งค่า → ความสัมพันธ์';

  @override
  String get helpStreakQ => 'อะไรบ้างที่นับเป็นสตรีค';

  @override
  String get helpStreakA =>
      'การส่งอะไรสักอย่าง การแตะหัวใจ หรือการตอบคำถามประจำวัน วันจะนับเมื่อทั้งสองคนทำอะไรสักอย่าง';

  @override
  String get helpChangeQ => 'เปลี่ยนคนของฉันได้ไหม';

  @override
  String get helpChangeA =>
      'เลิกจับคู่ในความเป็นส่วนตัวและข้อมูล แล้วเชิญคนใหม่';

  @override
  String get helpTouch => 'ติดต่อเรา';

  @override
  String get helpReport => 'รายงานปัญหา';

  @override
  String get helpReportHint => 'บอกเราว่าเกิดอะไรขึ้น';

  @override
  String get helpRate => 'ให้คะแนน Duosy';

  @override
  String get helpRateHint => 'ช่วยให้เราเติบโตได้มากจริง ๆ';

  @override
  String get helpHeroTitle => 'ให้เราช่วยอะไรดี';

  @override
  String get helpHeroBody =>
      'คำตอบสั้น ๆ อยู่ด้านล่าง หรือเขียนถึงเรา เราอ่านทุกข้อความ';

  @override
  String get widgetHelpRefresh => 'รีเฟรชวิดเจ็ตตอนนี้';

  @override
  String get widgetHelpRefreshed => 'รีเฟรชวิดเจ็ตแล้ว';

  @override
  String get widgetHelpStuck =>
      'ยังไม่หายใช่ไหม ลบวิดเจ็ตแล้วเพิ่มใหม่ หรือรีสตาร์ตเครื่อง การเปิด Duosy จะรีเฟรชวิดเจ็ตเสมอ';

  @override
  String get widgetHelpNote =>
      'บางเครื่องพักแอปเบื้องหลังเพื่อประหยัดแบต วิดเจ็ตจึงอาจช้า ขั้นตอนเหล่านี้แก้ได้ในเครื่องส่วนใหญ่:';

  @override
  String get chatHeads => 'บับเบิลแชต';

  @override
  String get chatHeadsOff => 'ข้อความลอยอยู่เหนือแอปอื่น เหมือน Messenger';

  @override
  String get chatHeadsOn => 'ข้อความลอยอยู่เหนือแอปอื่น · แตะเพื่อแชต';

  @override
  String get chatHeadsBlocked => 'บับเบิลของ Duosy ปิดอยู่ · แตะ “อนุญาต”';

  @override
  String get chatHeadsAllow => 'อนุญาต';

  @override
  String get bubbleNotPaired => 'เปิด Duosy เพื่อเชื่อมต่อกับคนของคุณก่อนนะ 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'การตั้งค่า → แบตเตอรี่ → ขีดจำกัดการใช้งานเบื้องหลัง → นำ Duosy ออกจาก “แอปที่พักการทำงาน”';

  @override
  String get widgetHelpXiaomiLock => 'ในหน้าล่าสุด กด Duosy ค้างไว้ → ล็อก';

  @override
  String get widgetHelpHuaweiManual =>
      'การตั้งค่า → แบตเตอรี่ → การเปิดแอป → Duosy → จัดการเอง แล้วเปิดทั้งสามรายการ';

  @override
  String get widgetHelpPixel => 'Google Pixel และรุ่นอื่น';

  @override
  String get homeFindWidgets => 'หาวิดเจ็ตได้ในแท็บ ฉัน';

  @override
  String homeLatestFrom(String name) {
    return 'ล่าสุดจาก $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'รอส่ง $countString รายการ · จะส่งเมื่อคุณออนไลน์อีกครั้ง';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'ส่งรูปของคุณไม่ได้',
      'note': 'ส่งโน้ตของคุณไม่ได้',
      'doodle': 'ส่งภาพวาดของคุณไม่ได้',
      'voice_message': 'ส่งข้อความเสียงของคุณไม่ได้',
      'heart_tap': 'ส่งแตะหัวใจของคุณไม่ได้',
      'letter': 'ส่งจดหมายของคุณไม่ได้',
      'surprise': 'ส่งเซอร์ไพรส์ของคุณไม่ได้',
      'answer': 'ส่งคำตอบของคุณไม่ได้',
      'snap': 'ส่งสแนปของคุณไม่ได้',
      'tap': 'ส่งการแตะของคุณไม่ได้',
      'other': 'ส่งข้อความของคุณไม่ได้',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ส่งไม่ได้ $countString รายการ';
  }

  @override
  String get homeMorning => 'สวัสดีตอนเช้า';

  @override
  String get homeHey => 'สวัสดี';

  @override
  String get homeEvening => 'สวัสดีตอนเย็น';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name รู้สึก$mood';
  }

  @override
  String homeReady(String name) {
    return 'พร้อมสำหรับวันดี ๆ กับ $name หรือยัง';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'มีความสุข',
      'Loved': 'เป็นที่รัก',
      'Sleepy': 'ง่วง',
      'Sick': 'ไม่สบาย',
      'Stressed': 'เครียด',
      'Excited': 'ตื่นเต้น',
      'Sad': 'เศร้า',
      'Busy': 'ยุ่ง',
      'Calm': 'สงบ',
      'Hungry': 'หิว',
      'Cold': 'หนาว',
      'Tired': 'เหนื่อย',
      'other': 'มีความสุข',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'สตรีค';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วัน',
      one: 'วัน',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'ต้นไม้';

  @override
  String get homePlantWilted => 'ต้องการความรัก';

  @override
  String get homePlantOf => 'จาก 8 โตแล้ว';

  @override
  String get homeCountdown => 'นับถอยหลัง';

  @override
  String get homeNextUp => 'ถัดไป';

  @override
  String get homeNextDate => 'เดตครั้งหน้า';

  @override
  String get homeToday => 'วันนี้';

  @override
  String get homeAddOne => 'เพิ่มเลย';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วันที่เหลือ',
      one: 'วันที่เหลือ',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'คุณกับ $name';
  }

  @override
  String get homeSendPhoto => 'ส่งรูป';

  @override
  String homeSendPhotoHint(String name) {
    return 'ไปโผล่บนหน้าจอหลักของ $name';
  }

  @override
  String get homeAnswerToday => 'ตอบคำถามวันนี้';

  @override
  String get homeNewQuestion => 'คำถามใหม่ทุกเช้า';

  @override
  String get homeSendTap => 'ส่งแตะหัวใจ';

  @override
  String get homeSendTapHint => 'สั่นเบา ๆ บอกว่า “คิดถึงนะ”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name จะรู้สึกได้ $emoji';
  }

  @override
  String get homeProgress => 'ความคืบหน้าวันนี้';

  @override
  String get homeAllDone => 'ครบแล้ว 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'เหลือ $countString';
  }

  @override
  String homeNext(String title) {
    return 'ต่อไป: $title';
  }

  @override
  String get homeRituals => 'กิจวัตรวันนี้';

  @override
  String get homeWidgetNudge =>
      'เพิ่มวิดเจ็ต Duosy ไว้บนหน้าจอหลัก จะได้ไม่พลาดอะไรเลย';

  @override
  String homeWaitingPhoto(String name) {
    return 'รอรูปแรกจาก $name';
  }

  @override
  String get homeSendFirst => 'ส่งไปก่อนเลยไหม';

  @override
  String get homeSecret => 'คนแอบปลื้ม';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'ล่าสุดจาก $name $caption เปิดเพื่อตอบกลับ';
  }

  @override
  String get homeReply => 'ตอบกลับ';

  @override
  String homeTapSent(String label, String emoji) {
    return 'ส่ง “$label” แล้ว $emoji';
  }

  @override
  String get homeHeartTap => 'แตะหัวใจ';

  @override
  String get homeLoveTap => 'แตะรัก';

  @override
  String homeThinkingOf(String name) {
    return 'คิดถึง $name อยู่ไหม';
  }

  @override
  String get homeTapHint => 'แตะหัวใจ หรือส่งข้อความเล็ก ๆ';

  @override
  String homeTapSpoken(String name) {
    return 'ส่งแตะบอกว่าคิดถึงไปให้ $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'หัวใจ',
      'thinking': 'นึกถึงเธออยู่',
      'miss': 'คิดถึงเธอ',
      'hug': 'กอด',
      'kiss': 'จูบ',
      'proud': 'ภูมิใจในตัวเธอ',
      'love': 'รักเธอ',
      'other': 'หัวใจ',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name หยุดคิดถึงคุณไม่ได้เลย',
      'miss': '$name คิดถึงคุณมาก',
      'hug': '$name ส่งกอดอุ่น ๆ มาให้คุณ',
      'kiss': '$name ส่งจูบมาให้คุณ',
      'proud': '$name ภูมิใจในตัวคุณมาก',
      'love': '$name รักคุณ',
      'other': '$name กำลังนึกถึงคุณ',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'ตอบครบทั้งคู่แล้ว — แตะเพื่อดู! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'กำลังรอ $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name ตอบแล้ว ถึงตาคุณ!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'ตอบเพื่อปลดล็อกคำตอบของ $name';
  }

  @override
  String get homeQuestionOfDay => 'คำถามประจำวัน';

  @override
  String get homeChat => 'แชต';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'แชต ยังไม่ได้อ่าน $countString';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name บอกฝันดีแล้ว 💤';
  }

  @override
  String get homeGoodnight => 'พิธีบอกฝันดี';

  @override
  String get homeGoodnightHint => 'แบ่งปันช่วงเวลาที่ดีที่สุดของวัน';

  @override
  String homeLetterOpened(String name) {
    return 'จดหมายจาก $name เพิ่งเปิด';
  }

  @override
  String homeSurprise(String name) {
    return '$name ส่งเซอร์ไพรส์มาให้คุณ';
  }

  @override
  String homeReason(String name) {
    return 'เหตุผลของวันนี้จาก $name มาแล้ว';
  }

  @override
  String get homeTapOpen => 'แตะเพื่อเปิด';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'แตะเพื่อเปิด · รออยู่อีก $countString';
  }

  @override
  String get homeOnThisDay => 'วันนี้ในอดีต';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ปีก่อน',
      one: '$countString ปีก่อน',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'เมื่อสักครู่';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString นาทีก่อน';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ชม.ก่อน';
  }

  @override
  String get agoYesterday => 'เมื่อวาน';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString วันก่อน';
  }

  @override
  String get popupShow => 'แสดงกิจกรรมบนหน้าจอ';

  @override
  String get popupShowHint =>
      'เพื่อให้แต่ละกิจกรรมเปิดเองเมื่อถึงเวลา แม้ตอนล็อกหน้าจอ แตะเพื่ออนุญาต';

  @override
  String get popupAlarms => 'อนุญาตการปลุก';

  @override
  String get popupAlarmsHint =>
      'เพื่อให้กิจกรรมเปิดและดังตรงเวลาในเครื่องนี้ แตะเพื่ออนุญาต';

  @override
  String get popupLater => 'เปิดทีหลังได้จากปฏิทิน';

  @override
  String get popupAlarmTitle => 'เห็นการปลุกเมื่อดัง';

  @override
  String get popupMissTitle => 'ไม่พลาดอีกต่อไป';

  @override
  String get popupAlarmBody =>
      'เปิดบนหน้าจอได้แม้เครื่องล็อกอยู่ คุณจึงปิดหรือให้ดังอีกทีทีหลังได้';

  @override
  String get popupMissBody =>
      'เมื่อถึงเวลา Duosy จะเปิดกิจกรรมบนหน้าจอได้ แม้ใช้แอปอื่นอยู่หรือเครื่องล็อกอยู่ ไม่มีเสียง';

  @override
  String get popupOverlayStep =>
      'ต่อไปหน้าการตั้งค่าของเครื่องจะเปิดขึ้น: หา Duosy เปิด “อนุญาตให้แสดงทับแอปอื่น” แล้วกลับมา';

  @override
  String get popupExactTitle => 'ตรงเวลาพอดี';

  @override
  String get popupExactBody =>
      'เพื่อให้กิจกรรมเปิดและดังตรงนาที ต่อไปหน้าการตั้งค่าของเครื่องจะเปิดขึ้น: เปิด “อนุญาตให้ตั้งปลุกและการเตือนความจำ” ให้ Duosy แล้วกลับมา';

  @override
  String get popupOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get popupNoSettings =>
      'เปิดการตั้งค่าไม่ได้ โปรดเปิดเองแล้วหา Duosy ในหัวข้อแอป';

  @override
  String get introBadge => 'วิดเจ็ตสำหรับคู่รักและเพื่อนซี้';

  @override
  String get introHomeTitle => 'บนหน้าจอหลักของเขาเลย';

  @override
  String get introHomeBody =>
      'ส่งรูป โน้ต หรือภาพวาด ไปโผล่บนวิดเจ็ตของเขาทันที';

  @override
  String get introTwoTitle => 'สำหรับคู่รักและเพื่อนซี้';

  @override
  String get introTwoBody =>
      'นับถอยหลัง สตรีค ต้นไม้ของเรา และคำถามทุกวัน ทำมาเพื่อสองคน';

  @override
  String get introPrivateTitle => 'ส่วนตัว แค่สองคน';

  @override
  String get introPrivateBody =>
      'ไม่มีคนแปลกหน้า ไม่มีโปรไฟล์สาธารณะ มีแค่คุณกับคนของคุณ';

  @override
  String get introSkip => 'ข้าม';

  @override
  String get introStart => 'เริ่มเลย';

  @override
  String get introNext => 'ถัดไป';

  @override
  String get introNewNote => 'โน้ตใหม่';

  @override
  String get introThinking => 'คิดถึง\nเธอนะ';

  @override
  String get introSent => 'ส่งแล้ว';

  @override
  String get introCountdown => 'นับถอยหลัง';

  @override
  String get introDaysToGo => 'วันที่เหลือ';

  @override
  String get introStreak => 'สตรีค';

  @override
  String get introDaysRow => 'วันติดต่อกัน';

  @override
  String get introPlant => 'ต้นไม้ของเรา';

  @override
  String get introWatered => 'รดน้ำแล้ว\nวันนี้';

  @override
  String get introQuestion => 'คำถามประจำวัน';

  @override
  String get introQuestionSample => 'วันนี้อะไรทำให้เธอยิ้มได้';

  @override
  String get emailTypeFirst => 'พิมพ์อีเมลก่อน แล้วแตะ “ลืมรหัสผ่านใช่ไหม”';

  @override
  String get emailResetSent =>
      'ถ้าอีเมลนั้นมีบัญชีอยู่ ลิงก์กำลังส่งไป ดูในสแปมด้วยนะ';

  @override
  String get commonBack => 'กลับ';

  @override
  String get emailCreateTitle => 'สร้างบัญชีของคุณ';

  @override
  String get emailSignInTitle => 'เข้าสู่ระบบด้วยอีเมล';

  @override
  String get emailCreateHint =>
      'เราจะส่งลิงก์ไปให้ยืนยันอีเมล คุณเริ่มใช้ได้ทันที';

  @override
  String get emailSignInHint =>
      'เคยใช้ Google ใช่ไหม กลับไปแตะ ดำเนินการต่อด้วย Google';

  @override
  String get emailEmail => 'อีเมล';

  @override
  String get emailPassword => 'รหัสผ่าน';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'อย่างน้อย $countString ตัวอักษร';
  }

  @override
  String get emailShow => 'แสดง';

  @override
  String get emailHide => 'ซ่อน';

  @override
  String get emailCreate => 'สร้างบัญชี';

  @override
  String get emailSignIn => 'เข้าสู่ระบบ';

  @override
  String get emailBusy => 'กำลังเตรียมบัญชี อาจใช้เวลาถึงหนึ่งนาที';

  @override
  String get emailHave => 'มีบัญชีแล้วใช่ไหม เข้าสู่ระบบ';

  @override
  String get emailNew => 'เพิ่งมาใหม่ใช่ไหม สร้างบัญชี';

  @override
  String get emailForgot => 'ลืมรหัสผ่านใช่ไหม';

  @override
  String get welcomeAddGoogle => 'เพิ่มบัญชี Google';

  @override
  String get welcomeAddGoogleBody =>
      'เครื่องนี้ยังไม่มีบัญชี Google เพิ่มในการตั้งค่าของเครื่อง แล้วกลับมาแตะ ดำเนินการต่อด้วย Google';

  @override
  String get welcomeAddAccount => 'เพิ่มบัญชี';

  @override
  String get welcomeOpenSettings =>
      'เปิด การตั้งค่า › บัญชี › เพิ่มบัญชี › Google';

  @override
  String get welcomeTitle => 'คนโปรดของคุณ\nอยู่บนหน้าจอหลัก\nของคุณเลย';

  @override
  String get welcomeBody =>
      'ส่งรูป โน้ต และภาพวาดที่ไปโผล่บนวิดเจ็ตของเขาในไม่กี่วินาที สำหรับคู่รักและเพื่อนสนิท';

  @override
  String get welcomeGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get welcomeDemo =>
      'โหมดทดลอง: บัญชีของคุณอยู่ในเครื่องนี้ และมีคู่จำลองมาร่วมกับคุณ';

  @override
  String get welcomeAgree => 'เมื่อดำเนินการต่อ คุณยอมรับ ';

  @override
  String get welcomeTerms => 'ข้อกำหนด';

  @override
  String get welcomeAnd => ' และ ';

  @override
  String get welcomePrivacy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get welcomeAge => '(สำหรับผู้มีอายุ 18 ปีขึ้นไป)';

  @override
  String get welcomeEmail => 'เข้าสู่ระบบหรือสมัครด้วยอีเมล';

  @override
  String get welcomeMissYou => 'คิดถึงเธอ!';

  @override
  String get profileName => 'ชื่อของคุณ';

  @override
  String get profileHint => 'เช่น มะลิ';

  @override
  String get profileSave => 'บันทึก';

  @override
  String get profileTitle => 'อยากให้คนของคุณเรียกคุณว่าอะไร';

  @override
  String get profileShows => 'ชื่อนี้จะแสดงบนวิดเจ็ตของเขา';

  @override
  String get profileContinue => 'ดำเนินการต่อ';

  @override
  String get profileDelete => 'ลบบัญชี';

  @override
  String get profilePhoto => 'เปลี่ยนรูป';

  @override
  String get profileTapPhoto => 'แตะรูปเพื่อเปลี่ยน';

  @override
  String get profileAge => 'ฉันยืนยันว่ามีอายุ 18 ปีขึ้นไป';

  @override
  String connectedTitle(String name) {
    return 'คุณกับ $name เชื่อมต่อกันแล้ว!';
  }

  @override
  String get connectedBody =>
      'ทีนี้เพิ่มวิดเจ็ต Duosy เพื่อให้รูปของเขามาอยู่บนหน้าจอหลักของคุณ';

  @override
  String get connectedSetUp => 'ตั้งค่าวิดเจ็ต';

  @override
  String askNotifyTitle(String name) {
    return 'รู้ทันทีที่ $name นึกถึงคุณ';
  }

  @override
  String askNotifyBody(String name) {
    return 'เราแจ้งเฉพาะเรื่องจาก $name: รูปใหม่ แตะหัวใจ การเฉลยคำตอบ และต้นไม้ของคุณ ปรับได้ทุกเมื่อ';
  }

  @override
  String get askNotifyOn => 'เปิดการแจ้งเตือน';

  @override
  String get commonNotNow => 'ไว้ทีหลัง';

  @override
  String get askNotifySample => 'รูปใหม่ 📸';

  @override
  String get pairWho => 'คุณกำลังเชื่อมต่อกับใคร';

  @override
  String get pairWhoHint => 'Duosy มีไว้สำหรับสองคนเท่านั้น เปลี่ยนทีหลังได้';

  @override
  String get pairPartner => 'คนรักของฉัน';

  @override
  String get pairPartnerHint => 'โหมดคู่รัก — โน้ตรัก คำถามแซ่บ ๆ วันครบรอบ';

  @override
  String get pairFriend => 'เพื่อนสนิทของฉัน';

  @override
  String get pairFriendHint => 'โหมดเพื่อนสนิท — มุกวงใน คำถาม BFF ทริป';

  @override
  String pairSaveMemories(String name) {
    return 'เก็บความทรงจำกับ $name ไว้';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'จะถูกลบหลัง $date ส่งออกรูปและคำตอบก่อนถึงวันนั้น';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'จะถูกลบหลัง $date ส่งออกรูปและคำตอบก่อนถึงวันนั้น หรือจับคู่กับ $name ใหม่เพื่อเอาทุกอย่างกลับมา';
  }

  @override
  String get pairExport => 'ส่งออกความทรงจำ';

  @override
  String get pairTheyAre => 'เขาเป็น…ของฉัน (ไม่บังคับ)';

  @override
  String get pairHow =>
      'คนหนึ่งส่งรหัสเชิญ อีกคนใส่รหัส แค่นี้ก็เชื่อมต่อกันแล้ว';

  @override
  String get pairInvite => 'เชิญคนของคุณ';

  @override
  String get pairHaveCode => 'ฉันมีรหัส';

  @override
  String pairInviteYour(String label) {
    return 'เชิญ$labelของคุณ';
  }

  @override
  String get pairInviteHint =>
      'ส่งรหัสนี้ (หรือลิงก์) ให้เขา เมื่อเขาใส่ใน Duosy ก็เชื่อมต่อกันเลย';

  @override
  String get pairInviteFailed => 'สร้างรหัสเชิญไม่ได้';

  @override
  String get commonTryAgain => 'ลองอีกครั้ง';

  @override
  String get pairYourCode => 'รหัสของคุณ';

  @override
  String pairCodeSpoken(String code) {
    return 'รหัสเชิญ $code';
  }

  @override
  String get pairCodeCopied => 'คัดลอกรหัสแล้ว';

  @override
  String get pairCopyCode => 'คัดลอกรหัส';

  @override
  String get pairNewCode => 'ขอรหัสใหม่';

  @override
  String get pairShareLink => 'แชร์ลิงก์เชิญ';

  @override
  String pairShareText(String link, String code) {
    return 'มาใช้ Duosy ด้วยกัน 👋 จะได้ส่งอะไรไปที่หน้าจอหลักของกันและกัน: $link (รหัส $code)';
  }

  @override
  String get pairWaiting => 'กำลังรอเขาเข้าร่วม…';

  @override
  String get pairDemoJoin => 'โหมดทดลอง: คู่จำลองจะเข้าร่วมในไม่กี่วินาที';

  @override
  String get pairEnterCode => 'ใส่รหัสของเขา';

  @override
  String get pairDemoCode =>
      'โหมดทดลอง: ตัวอักษร 6 ตัวใดก็ได้จะเชื่อมคุณกับคู่จำลอง';

  @override
  String get pairFindCode => 'หาได้ในแอป Duosy ของเขาที่ “เชิญคนของคุณ”';

  @override
  String get pairInviteCode => 'รหัสเชิญ';

  @override
  String get pairConnect => 'เชื่อมต่อ';

  @override
  String get pairExpired => 'รหัสนี้หมดอายุแล้ว';

  @override
  String get pairExpiresMinute => 'หมดอายุในหนึ่งนาที';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'หมดอายุใน $countString นาที';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'หมดอายุใน $countString ชั่วโมง';
  }

  @override
  String tutorialSpoken(String name) {
    return 'หน้าจอหลักของโทรศัพท์ที่มีรูปจาก $name บนวิดเจ็ต Duosy';
  }

  @override
  String get tutorialSentPhoto => 'ส่งรูปมา';

  @override
  String get tutorialNow => 'เมื่อสักครู่';

  @override
  String get tutorialPutBefore => 'วาง ';

  @override
  String get tutorialPutAfter => ' ไว้บนหน้าจอหลัก';

  @override
  String get tutorialSetBefore => 'เรียบร้อย! ';

  @override
  String get tutorialSetAfter => ' อยู่บนหน้าจอหลักแล้ว';

  @override
  String get tutorialSetBody =>
      'ตอนนี้ทุกอย่างที่เขาส่งจะโผล่ที่นั่น ไม่ต้องเปิดแอป';

  @override
  String get tutorialPutBody =>
      'วิดเจ็ตคือหัวใจของ Duosy ทุกอย่างที่เขาส่งจะโผล่ที่นี่ทันที';

  @override
  String get tutorialOrPlace => 'หรือวางเอง';

  @override
  String get tutorialHow => 'วิธีเพิ่ม';

  @override
  String get tutorialBigger => 'อยากให้รูปใหญ่ขึ้นไหม';

  @override
  String get tutorialBiggerHint => 'กดวิดเจ็ตค้างไว้แล้วลากขอบ';

  @override
  String get tutorialAdd => 'เพิ่มไปที่หน้าจอหลัก';

  @override
  String get commonDone => 'เสร็จ';

  @override
  String get tutorialLater => 'ไว้ทำทีหลัง';

  @override
  String get stepHold => 'กดค้าง';

  @override
  String get stepHoldHint => 'ที่ว่างบนหน้าจอหลัก';

  @override
  String get stepFind => 'หา';

  @override
  String get stepFindHint => '“Duosy” ในวิดเจ็ต';

  @override
  String get stepDrop => 'วาง';

  @override
  String get stepDropHint => 'วิดเจ็ตรูปลงในที่';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'หลังดู',
      'day': '24 ชั่วโมง',
      'week': '7 วัน',
      'month': '1 เดือน',
      'year': '1 ปี',
      'other': 'ไม่ลบ',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'ดูแล้ว',
      'day': '24 ชม.',
      'week': '7 ว.',
      'month': '1 ด.',
      'year': '1 ปี',
      'other': 'ปิด',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'หลังดูแล้ว',
      'day': '24 ชั่วโมง',
      'week': '7 วัน',
      'month': '1 เดือน',
      'year': '1 ปี',
      'other': 'ปิด',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (ค่าเริ่มต้น)';
  }

  @override
  String get chatYou => 'คุณ';

  @override
  String get chatTtlTitle => 'ข้อความที่หายไปเอง';

  @override
  String get chatTtlFirst =>
      'ข้อความใหม่จะหายไปหลังจากนี้ สำหรับทั้งสองคน เมื่อคุณตั้งแล้ว มีแค่คุณที่เปลี่ยนได้';

  @override
  String get chatTtlMine =>
      'ข้อความใหม่จะหายไปหลังจากนี้ สำหรับทั้งสองคน มีแค่คุณที่เปลี่ยนได้';

  @override
  String chatTtlTheirs(String name) {
    return '$name เป็นคนตั้ง จึงมีแค่ $name ที่เปลี่ยนได้ เลือกหนึ่งอย่างเพื่อขอ $name';
  }

  @override
  String get chatTtlViewedHint => 'หลังดู: หายไปเมื่อดูแล้วและปิดแชต';

  @override
  String chatTtlAsked(String name) {
    return 'ขอ $name แล้ว จะเปลี่ยนเมื่อ $name ตอบรับ';
  }

  @override
  String get chatSendPhoto => 'ส่งรูป';

  @override
  String chatSendPhotoHint(String name) {
    return 'รูปจะแสดงในแชตของคุณกับ $name';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เปิดแล้ว $countString จาก $limit ครั้ง',
      one: 'เปิดแล้ว 1 จาก $limit ครั้ง',
      zero: 'ยังไม่ได้เปิดจาก $limit ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'สแนปนี้หายไปแล้ว';

  @override
  String get chatPhotoLocked => 'คุณดูรูปนี้แล้ว รูปถูกล็อก 🔒';

  @override
  String get chatSavedPhotos => 'บันทึกลงรูปของคุณแล้ว';

  @override
  String get chatMicOff => 'เปิดไมโครโฟนเพื่อส่งข้อความเสียง';

  @override
  String get chatRecordFailed => 'เริ่มอัดเสียงไม่ได้';

  @override
  String get chatHoldLonger => 'กดค้างนานอีกนิดเพื่ออัด';

  @override
  String get chatSavedToast => 'บันทึกแล้ว ข้อความนี้จะไม่หายไป';

  @override
  String chatUnsaved(String what) {
    return 'ยกเลิกการบันทึกแล้ว $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'จะหายไปใน $label';
  }

  @override
  String get chatGoesSeen => 'จะหายไปเมื่อถูกดูแล้ว';

  @override
  String get chatStays => 'จะอยู่จนกว่าคุณจะลบ';

  @override
  String chatDownloadNote(String name) {
    return '$name จะเห็นถ้าคุณดาวน์โหลดรูป';
  }

  @override
  String get chatReply => 'ตอบกลับ';

  @override
  String get chatCopy => 'คัดลอก';

  @override
  String get chatDownload => 'ดาวน์โหลด';

  @override
  String get chatSave => 'บันทึก';

  @override
  String get chatUnsave => 'เลิกบันทึก';

  @override
  String get chatDelete => 'ลบ';

  @override
  String get chatCopied => 'คัดลอกแล้ว';

  @override
  String get chatMoreReactions => 'รีแอ็กชันเพิ่มเติม';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ลบ $countString ข้อความไหม';
  }

  @override
  String get chatRemoveLine => 'เอาบรรทัดนี้ออกไหม';

  @override
  String get chatDeleteOne => 'ลบข้อความนี้ไหม';

  @override
  String get chatRemoveForMe => 'เอาออกสำหรับฉัน';

  @override
  String get chatDeleteForMe => 'ลบสำหรับฉัน';

  @override
  String chatStillHasMany(String name) {
    return '$name ยังมีอยู่ทั้งหมด';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name ยังมีอยู่';
  }

  @override
  String get chatDeleteBoth => 'ลบสำหรับเราทั้งคู่';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ลบ $countString ข้อความสำหรับคุณแล้ว';
  }

  @override
  String get chatDeletedOne => 'ลบสำหรับคุณแล้ว';

  @override
  String get chatUndo => 'เลิกทำ';

  @override
  String get chatStopChoosing => 'หยุดเลือก';

  @override
  String get chatDeleteMessages => 'ลบข้อความ';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'ลบ ($countString)';
  }

  @override
  String get chatTyping => 'กำลังพิมพ์…';

  @override
  String get chatJustTwo => 'แค่คุณสองคน';

  @override
  String get chatAudioCall => 'โทรด้วยเสียง';

  @override
  String get chatOpenInDuosy => 'เปิดใน Duosy';

  @override
  String get chatReplyingSelf => 'กำลังตอบตัวเอง';

  @override
  String chatReplyingTo(String name) {
    return 'กำลังตอบ $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'ส่งข้อความถึง $name';
  }

  @override
  String get chatRecordVoice => 'อัดข้อความเสียง';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'สแนป',
      'other': 'รูป',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'คุณแคปหน้าจอ$whatของตัวเอง',
      'mineTheirs': 'คุณแคปหน้าจอ$whatของ $name',
      'theirsOwn': '$name แคปหน้าจอ$whatของตัวเอง',
      'other': '$name แคปหน้าจอ$whatของคุณ',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'คุณอัดหน้าจอ$whatของตัวเอง',
      'mineTheirs': 'คุณอัดหน้าจอ$whatของ $name',
      'theirsOwn': '$name อัดหน้าจอ$whatของตัวเอง',
      'other': '$name อัดหน้าจอ$whatของคุณ',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'คุณบันทึกรูปของตัวเอง',
      'mineTheirs': 'คุณบันทึกรูปของ $name',
      'theirsOwn': '$name บันทึกรูปของตัวเอง',
      'other': '$name บันทึกรูปของคุณ',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'คุณแคปหน้าจอ',
      'recording': 'คุณอัดหน้าจอ',
      'saved': 'คุณบันทึกรูป',
      'ttlOff': 'คุณปิดการลบอัตโนมัติ',
      'ttlAskOff': 'คุณขอปิดการลบอัตโนมัติ',
      'other': 'คุณคงการลบอัตโนมัติไว้เหมือนเดิม',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name แคปหน้าจอ',
      'recording': '$name อัดหน้าจอ',
      'saved': '$name บันทึกรูป',
      'ttlOff': '$name ปิดการลบอัตโนมัติ',
      'ttlAskOff': '$name ขอปิดการลบอัตโนมัติ',
      'other': '$name คงการลบอัตโนมัติไว้เหมือนเดิม',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'คุณตั้งลบอัตโนมัติ: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name ตั้งลบอัตโนมัติ: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'คุณขอให้ลบอัตโนมัติ: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name ขอให้ลบอัตโนมัติ: $choice';
  }

  @override
  String get chatCallNotConnected => 'โทรไม่ติด';

  @override
  String get chatCallNoAnswer => 'โทร · ไม่มีคนรับ';

  @override
  String get chatCallMissed => 'สายที่ไม่ได้รับ';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name ปฏิเสธสาย';
  }

  @override
  String get chatCallYouDeclined => 'คุณปฏิเสธสาย';

  @override
  String chatCallYou(String length) {
    return 'คุณโทร · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name โทรมา · $length';
  }

  @override
  String get chatUpdateApp => 'อัปเดตแอปเพื่อดูสิ่งนี้';

  @override
  String get chatCallAgain => 'โทรอีกครั้ง';

  @override
  String get chatCallBack => 'โทรกลับ';

  @override
  String get chatView => 'ดู';

  @override
  String get chatTtlChanged => '✓ เปลี่ยนแล้ว';

  @override
  String chatTtlTheyKept(String name) {
    return '$name คงไว้';
  }

  @override
  String get chatTtlYouKept => 'คุณคงไว้';

  @override
  String chatTtlTheyOff(String name) {
    return '$name ปิดแล้ว';
  }

  @override
  String get chatTtlYouOff => 'คุณปิดแล้ว';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name เลือก$choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'คุณเลือก$choice';
  }

  @override
  String get chatTtlReplaced => 'ถูกแทนที่แล้ว';

  @override
  String get chatDecline => 'ปฏิเสธ';

  @override
  String get chatAccept => 'ตอบรับ';

  @override
  String chatWaitingFor(String name) {
    return 'กำลังรอ $name';
  }

  @override
  String get chatNotChanged => 'ไม่ได้เปลี่ยน';

  @override
  String get chatSnap => 'สแนป';

  @override
  String get chatPhoto => 'รูป';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดูได้อีก $countString ครั้ง',
      one: 'ดูได้อีก $countString ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'กำลังส่ง…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ครั้ง',
      two: 'สองครั้ง',
      one: 'หนึ่งครั้ง',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'ส่งถึงแล้ว';

  @override
  String chatDeliveredOpens(String times) {
    return 'ส่งถึงแล้ว · เปิดได้$times';
  }

  @override
  String get chatOpened => 'เปิดแล้ว';

  @override
  String get chatSeenLocked => 'ดูแล้ว · ล็อกแล้ว';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'ดูแล้ว $seen/$limit · ล็อกแล้ว';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'ดูแล้ว $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit ดูแล้ว · $left';
  }

  @override
  String get chatTapDownload => 'แตะเพื่อดาวน์โหลด';

  @override
  String get chatDownloadsOnline => 'จะดาวน์โหลดเมื่อคุณออนไลน์';

  @override
  String chatLoadingPct(String percent) {
    return 'กำลังโหลด… $percent%';
  }

  @override
  String get chatLoading => 'กำลังโหลด…';

  @override
  String get chatTapView => 'แตะเพื่อดู';

  @override
  String get chatTapViewPhoto => 'แตะเพื่อดูรูป';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ส่งไม่ได้ $countString รูป · แตะเพื่อลองใหม่',
      one: 'ส่งไม่ได้ $countString รูป · แตะเพื่อลองใหม่',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'กำลังรออินเทอร์เน็ต';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'กำลังส่ง $countString รูป…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'กำลังส่ง $number จาก $total…';
  }

  @override
  String get chatRemove => 'เอาออก';

  @override
  String get chatStopSending => 'หยุดส่ง';

  @override
  String chatTapRetry(String error) {
    return '$error · แตะเพื่อลองใหม่';
  }

  @override
  String get chatWaiting => 'กำลังรอ…';

  @override
  String chatPreparing(String percent) {
    return 'กำลังเตรียม… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'กำลังส่ง… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 เสียง · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 รูป',
      'voice': '🎤 ข้อความเสียง',
      'other': '🎥 สแนป',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 ข้อความถูกลบแล้ว';

  @override
  String get chatSaved => 'บันทึกแล้ว';

  @override
  String get chatSeen => 'ดูแล้ว';

  @override
  String chatTtlTip(String label) {
    return 'ข้อความที่หายไปเอง: $label';
  }

  @override
  String get chatCancelReply => 'ยกเลิกการตอบกลับ';

  @override
  String get chatSendSnapTip => 'ส่งสแนปที่หายไปเอง';

  @override
  String callLengthSec(String s) {
    return '$s วินาที';
  }

  @override
  String callLengthMin(String m) {
    return '$m นาที';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m นาที $s วินาที';
  }

  @override
  String callLengthHr(String h) {
    return '$h ชม.';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h ชม. $m นาที';
  }

  @override
  String get chatSaveToPhone => 'บันทึกลงเครื่อง';

  @override
  String get chatKept => 'ข้อความถูกเก็บไว้ แตะเพื่อให้หายไปเอง';

  @override
  String get chatGoViewed => 'ข้อความจะหายไปเมื่อดูแล้วและปิดแชต';

  @override
  String chatGoAfter(String label) {
    return 'ข้อความจะหายไปหลัง $label';
  }

  @override
  String get chatStarterHeyCouple => 'ไงเธอ 💜';

  @override
  String get chatStarterThinking => 'คิดถึงเธออยู่ 🥰';

  @override
  String get chatStarterDay => 'วันนี้เป็นไงบ้าง';

  @override
  String get chatStarterHeyFriend => 'ไงแก 👋';

  @override
  String get chatStarterGuess => 'ทายสิเกิดอะไรขึ้น 😄';

  @override
  String chatSayHi(String name) {
    return 'ทักทาย $name สิ';
  }

  @override
  String get chatOnlyTwo => 'แค่คุณสองคน ไม่มีใครอื่นเห็นแชตนี้ได้';

  @override
  String get chatNewest => 'ข้อความล่าสุด';

  @override
  String get snapNoCamera => 'เครื่องนี้ไม่มีกล้อง';

  @override
  String get snapAllowCamera => 'อนุญาตกล้องในการตั้งค่าเพื่อส่งสแนป';

  @override
  String get snapAllowMic => 'อนุญาตไมโครโฟนในการตั้งค่าเพื่อส่งสแนป';

  @override
  String get snapCameraFailed => 'เปิดกล้องไม่ได้';

  @override
  String get snapTapStart => 'แตะเพื่อเริ่ม แตะอีกครั้งเพื่อหยุด';

  @override
  String get commonOpenSettings => 'เปิดการตั้งค่า';

  @override
  String get commonClose => 'ปิด';

  @override
  String snapSeconds(String seconds) {
    return 'สแนป $seconds วินาที';
  }

  @override
  String get snapStop => 'หยุดอัด';

  @override
  String get snapStart => 'เริ่มอัด';

  @override
  String get snapSwitch => 'สลับกล้อง';

  @override
  String get snapTapStop => 'แตะเพื่อหยุด';

  @override
  String snapTapRecord(String seconds) {
    return 'แตะเพื่ออัด ได้ถึง $seconds วินาที';
  }

  @override
  String get photoCamera => 'กล้อง';

  @override
  String get photoGallery => 'แกลเลอรี';

  @override
  String get photoStaysHint => 'รูปจะอยู่ในแชตเหมือนข้อความอื่น ๆ';

  @override
  String photoViewsHint(String name, String times) {
    return '$name เปิดได้$times แล้วรูปจะล็อก เขาบันทึกไม่ได้ และคุณจะรู้ถ้าเขาแคปหน้าจอ';
  }

  @override
  String get photoNoLimit => 'ไม่จำกัด';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ครั้ง',
      one: 'ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'ดูได้$times';
  }

  @override
  String get photoSend => 'ส่งรูป';

  @override
  String get snapSendTitle => 'ส่งสแนป';

  @override
  String snapSendHint(String name, String times) {
    return '$name ดูได้$times แล้วก็หายไป เขาบันทึกไม่ได้ และคุณจะรู้ถ้าเขาแคปหน้าจอ';
  }

  @override
  String get snapSend => 'ส่งสแนป';

  @override
  String get snapOpenFailed => 'เปิดไม่ได้ ลองอีกครั้ง';

  @override
  String snapFrom(String name) {
    return '🎥 สแนปจาก $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 รูปจาก $name';
  }

  @override
  String get snapLast => 'ครั้งสุดท้าย แล้วจะหายไป';

  @override
  String get photoLast => 'ดูได้ครั้งสุดท้าย แล้วจะล็อก 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'หลังจากนี้ดูได้อีก $countString ครั้ง',
      one: 'หลังจากนี้ดูได้อีก $countString ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · แตะเพื่อปิด';
  }

  @override
  String get voiceCancel => 'ยกเลิกการอัด';

  @override
  String get voiceSend => 'ส่งข้อความเสียง';

  @override
  String get voiceFailed => 'เล่นข้อความเสียงนั้นไม่ได้';

  @override
  String get voicePause => 'หยุดชั่วคราว';

  @override
  String get voicePlay => 'เล่นข้อความเสียง';

  @override
  String voiceSpeed(String speed) {
    return 'ความเร็วเล่น $speed';
  }

  @override
  String get cameraOffTitle => 'กล้องปิดอยู่สำหรับ Duosy';

  @override
  String get cameraOffBody => 'เปิดกล้องให้ Duosy ในการตั้งค่าเพื่อถ่ายรูป';

  @override
  String reactedOne(String name, String emoji) {
    return '$name รีแอ็ก $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name ก็รีแอ็ก $emoji ด้วย';
  }

  @override
  String reactRemove(String emoji) {
    return 'เอารีแอ็กชัน $emoji ออก';
  }

  @override
  String reactWith(String emoji) {
    return 'รีแอ็กด้วย $emoji';
  }

  @override
  String get replyLove => 'ชอบมาก 😍';

  @override
  String get replyMissFriend => 'คิดถึงนะ 🤗';

  @override
  String get replyMissCouple => 'คิดถึงเธอ 💕';

  @override
  String get replyHaha => 'ฮ่าๆ 😂';

  @override
  String get replyCallMe => 'โทรหาหน่อย 📞';

  @override
  String get replyAww => 'น่ารักจัง 🥺';

  @override
  String get replySame => 'เหมือนกันเลย! ✨';

  @override
  String get sendQueued =>
      'ไม่มีการเชื่อมต่อ จะส่งเองเมื่อคุณออนไลน์อีกครั้ง 📶';

  @override
  String replySent(String name, String emoji) {
    return 'ส่งถึง $name แล้ว $emoji';
  }

  @override
  String get replyFromSecret => 'จากคนแอบปลื้ม 🕵️';

  @override
  String replyFrom(String name) {
    return 'จาก $name';
  }

  @override
  String get replyNothing => 'ยังไม่มีอะไร';

  @override
  String get replyNothingHint =>
      'เมื่อเขาส่งอะไรมา จะแสดงที่นี่และบนวิดเจ็ตของคุณ';

  @override
  String get replyQuick => 'ตอบด่วน';

  @override
  String get replyHeart => 'ส่งหัวใจ';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'เพื่อนซี้',
      'Love': 'ความรัก',
      'Fun': 'สนุก',
      'Cozy': 'อบอุ่น',
      'other': 'ตามเทศกาล',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'อีกรูป';

  @override
  String get sendAnotherHint => 'สติกเกอร์และคำบรรยายยังอยู่';

  @override
  String get sendLocationBuild =>
      'ตำแหน่งยังไม่พร้อมในบิลด์นี้ — หยุดแอปแล้วเปิดใหม่';

  @override
  String sendLocationOpenFailed(String error) {
    return 'เปิดกล้องหรือตำแหน่งไม่ได้ ($error)';
  }

  @override
  String get sendLocationNotFound => 'หาตำแหน่งของคุณไม่พบ ลองอีกครั้ง';

  @override
  String get sendAnonymous =>
      'ส่งแบบไม่บอกชื่อแล้ว 🕵️ เปิดเผยได้จากความทรงจำเมื่อคุณพร้อม';

  @override
  String sendDone(String name, String emoji) {
    return 'ส่งไปที่วิดเจ็ตของ $name แล้ว $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'วันนี้คุณส่งไปแล้ว $countString';
  }

  @override
  String sendLimitAd(String number) {
    return 'ส่งได้ไม่จำกัดกับ Duosy Plus — สำหรับทั้งสองคน หรือดูโฆษณาสั้น ๆ เพื่อส่งได้อีก +$number วันนี้';
  }

  @override
  String get sendLimitTomorrow =>
      'ส่งได้ไม่จำกัดกับ Duosy Plus — สำหรับทั้งสองคน หรือส่งต่อพรุ่งนี้';

  @override
  String sendWatchAd(String number) {
    return 'ดูโฆษณารับ +$number';
  }

  @override
  String sendUnlocked(String number) {
    return 'ปลดล็อกส่งได้อีก +$number วันนี้';
  }

  @override
  String get sendSaveMemories => 'บันทึกลงความทรงจำด้วย';

  @override
  String get sendSecret => 'ส่งแบบคนแอบปลื้ม 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name จะไม่เห็นว่ามาจากคุณจนกว่าคุณจะเปิดเผย';
  }

  @override
  String sendToWidget(String name) {
    return 'ส่งไปที่วิดเจ็ตของ $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'วันนี้เหลือ $left จาก $total';
  }

  @override
  String get sendNote => 'โน้ต';

  @override
  String get sendDoodle => 'ภาพวาด';

  @override
  String get sendLocation => 'ตำแหน่ง';

  @override
  String get sendPhotoHint =>
      'จีบนิ้วเพื่อย่อขยาย ลากเพื่อย้าย แตะสองครั้งเพื่อพอดีหรือเต็มกรอบ';

  @override
  String get sendStickerHint =>
      'ลากสติกเกอร์เพื่อย้าย จีบนิ้วเพื่อย่อขยาย กดค้างเพื่อเอาออก';

  @override
  String get sendShareMoment => 'แชร์ช่วงเวลา';

  @override
  String get sendRotate => 'หมุน';

  @override
  String get sendAddSticker => 'เพิ่มสติกเกอร์';

  @override
  String get sendOtherPhoto => 'เลือกรูปอื่น';

  @override
  String get sendPenSize => 'ขนาดปากกา';

  @override
  String get sendEraser => 'ยางลบ';

  @override
  String get sendDrawOver => 'วาดบนรูป';

  @override
  String get sendRemovePhoto => 'เอารูปออก';

  @override
  String get sendWhere => 'บอกว่าคุณอยู่ที่ไหน';

  @override
  String get sendWhereHint => 'ถ่ายรูปสักใบ — เราจะประทับสถานที่และเวลาให้';

  @override
  String get sendOpenCamera => 'เปิดกล้อง';

  @override
  String get sendUpdateLocation => 'อัปเดตตำแหน่ง';

  @override
  String get sendRetake => 'ถ่ายใหม่';

  @override
  String get sendFinding => 'กำลังหาตำแหน่งของคุณ…';

  @override
  String get sendNoLocation => 'ไม่มีตำแหน่ง';

  @override
  String get sendHere => 'อยู่ที่นี่ตอนนี้';

  @override
  String get sendPenColour => 'สีปากกา';

  @override
  String get sendCaption => 'เพิ่มคำบรรยาย';

  @override
  String get sendWriteSweet => 'เขียนอะไรหวาน ๆ…';

  @override
  String sendBackground(String name) {
    return 'พื้นหลัง $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'มน',
      'serif': 'มีเชิง',
      'other': 'กว้างเท่ากัน',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'ความทรงจำ';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'รูป',
      'note': 'โน้ต',
      'doodle': 'ภาพวาด',
      'location': 'ตำแหน่ง',
      'other': 'ความทรงจำ',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'ฮ่าๆ ชอบอันนี้มาก 😂';

  @override
  String get memStart => 'สมุดความทรงจำของคุณเริ่มที่นี่';

  @override
  String get memStartBody =>
      'ทุกอย่างที่คุณสองคนส่งจะเก็บไว้ที่นี่ แยกเป็นเดือน ๆ';

  @override
  String get memSend => 'ส่งอะไรสักอย่าง';

  @override
  String get memAdmirer => 'คนแอบปลื้ม 🕵️';

  @override
  String get commonShare => 'แชร์';

  @override
  String get memTakeBack => 'เรียกคืน';

  @override
  String get memTakeBackTitle => 'เรียกคืนสิ่งนี้ไหม';

  @override
  String memTakeBackBody(String name) {
    return 'จะหายไปสำหรับทั้งสองคน และจากวิดเจ็ตของ $name';
  }

  @override
  String get memTakenBack => 'เรียกคืนแล้ว';

  @override
  String get memNotFound => 'ไม่พบ';

  @override
  String get memYouRevealed => 'คุณเปิดเผยตัวแล้ว 💘';

  @override
  String memAdmirerWas(String name) {
    return 'คนแอบปลื้มของคุณคือ $name 💘';
  }

  @override
  String get memGuess => 'จากคนแอบปลื้ม… ทายได้ไหมว่าใคร 👀';

  @override
  String get memSentSecret => 'ส่งแบบไม่บอกชื่อ · เปิดเผยว่าเป็นคุณ';

  @override
  String get memRevealTitle => 'เปิดเผยตัวไหม';

  @override
  String memRevealBody(String name) {
    return '$name จะรู้ว่านี่มาจากคุณ';
  }

  @override
  String get memReveal => 'เปิดเผย';

  @override
  String get memRevealed => 'เปิดเผยแล้ว! 💘';

  @override
  String get calTitle => 'ปฏิทินของเรา';

  @override
  String get commonAdd => 'เพิ่ม';

  @override
  String get calComingUp => 'กำลังจะมาถึง';

  @override
  String get calTodayBang => 'วันนี้!';

  @override
  String get calNothing => 'ยังไม่มีแผน';

  @override
  String get calNothingHint => 'แตะเพื่อวางแผนด้วยกัน 💫';

  @override
  String get calPlanSomething => 'วางแผนสักอย่าง';

  @override
  String get calPrevMonth => 'เดือนก่อน';

  @override
  String get calNextMonth => 'เดือนถัดไป';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString กิจกรรม',
      one: '$countString กิจกรรม',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time สำหรับ $name';
  }

  @override
  String get calDeleteTitle => 'ลบไหม';

  @override
  String calDeleteBody(String title) {
    return '“$title” จะถูกลบสำหรับทั้งสองคน';
  }

  @override
  String calUntilIn(String date) {
    return 'ถึง $date';
  }

  @override
  String get calAllDay => 'ทั้งวัน';

  @override
  String get calAllDayIn => 'ทั้งวัน';

  @override
  String get calEveryYearIn => 'ทุกปี';

  @override
  String get calOnlineIn => 'ออนไลน์';

  @override
  String get calInPersonIn => 'เจอตัว';

  @override
  String calDaysShort(String days) {
    return '$days วัน';
  }

  @override
  String calDeleteNamed(String title) {
    return 'ลบ $title';
  }

  @override
  String get unitMin => 'นาที';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ชั่วโมง',
      one: 'ชั่วโมง',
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
      other: 'วัน',
      one: 'วัน',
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
      other: 'สัปดาห์',
      one: 'สัปดาห์',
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
      other: '$countString นาที',
      one: '$countString นาที',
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
      other: '$countString ชั่วโมง',
      one: '$countString ชั่วโมง',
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
      other: '$countString สัปดาห์',
      one: '$countString สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'ตรงเวลา';

  @override
  String get remindOnDay => 'ในวันนั้น';

  @override
  String get remindAtTimeIn => 'ตรงเวลา';

  @override
  String get remindOnDayIn => 'ในวันนั้น';

  @override
  String remindBefore(String span) {
    return 'ก่อน $span';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ก่อน $countString วัน เวลา $time',
      one: 'ก่อน $countString วัน เวลา $time',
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
      other: 'ก่อน $countString วัน เวลา $time',
      one: 'ก่อน $countString วัน เวลา $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when เวลา $clock';
  }

  @override
  String get remindTitle => 'เตือนเราก่อน';

  @override
  String remindNow(String when, String again) {
    return 'ตอนนี้: $when และอีกครั้ง $again';
  }

  @override
  String remindBoth(String again) {
    return 'ทั้งสองคนจะได้รับแจ้ง และอีกครั้ง $again';
  }

  @override
  String get remindCustom => 'กำหนดเอง';

  @override
  String remindWholeDays(String when) {
    return 'การเตือนแบบทั้งวันนับเป็นวันเต็ม: $when';
  }

  @override
  String get calPickEmoji => 'เลือกอีโมจิ';

  @override
  String get calPickEmojiHint => 'จะแสดงบนปฏิทินและการนับถอยหลัง';

  @override
  String get calPlanWhat => 'แผนคืออะไร';

  @override
  String get calChangeEmoji => 'เปลี่ยนอีโมจิ';

  @override
  String get calPlaceOnline => 'ลิงก์หรือแอปโทร (ไม่บังคับ)';

  @override
  String get calPlace => 'ที่ไหน (ไม่บังคับ)';

  @override
  String get calSetNotes => 'โน้ต';

  @override
  String get calSetYearly => 'ทุกปี';

  @override
  String get calSetCountdown => 'นับถอยหลัง';

  @override
  String get calMoreDate => 'โน้ต ทำซ้ำ นับถอยหลัง';

  @override
  String get calMoreAll => 'สถานที่ โน้ต ทำซ้ำ นับถอยหลัง';

  @override
  String get calNameFirst => 'ตั้งชื่อก่อน';

  @override
  String get calHintDate => 'มื้อเย็นร้านโปรด';

  @override
  String get calHintTrip => 'ทริปเชียงใหม่';

  @override
  String get calHintCall => 'โทรคุยยาว ๆ';

  @override
  String get calHintBirthday => 'วันเกิดของฝน';

  @override
  String get calHintOther => 'มีอะไรเกิดขึ้น';

  @override
  String get calAddOurs => 'เพิ่มในปฏิทินของเรา';

  @override
  String get commonEdit => 'แก้ไข';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'วางแผนไปเที่ยว',
      'other': 'วางแผนเดต',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'เพิ่มในปฏิทิน';

  @override
  String get calPassed => 'เวลานี้ผ่านไปแล้ว แตะเพื่อเปลี่ยน';

  @override
  String calTheirsNote(String theirs) {
    return 'ตรงกับ $theirs การเตือนจะถึงทั้งสองคนพร้อมกัน';
  }

  @override
  String get calInPerson => 'เจอตัว';

  @override
  String get calOnline => 'ออนไลน์';

  @override
  String get calRemindUs => 'เตือนเรา';

  @override
  String get calAlarm => 'ดังแบบนาฬิกาปลุก';

  @override
  String get calAlarmHint => 'ทั้งสองเครื่องจะดังจนกว่าจะปิด';

  @override
  String calRings(String when) {
    return 'โทรศัพท์ของทั้งคู่จะดัง $when แม้ไม่มีอินเทอร์เน็ต';
  }

  @override
  String calNotified(String when) {
    return 'ทั้งสองคนจะได้รับแจ้ง $when';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'ทั้งสองคนจะได้รับแจ้ง $when และอีกครั้ง $again';
  }

  @override
  String calOpensDay(String clock) {
    return 'ในวันนั้นเวลา $clock จะเปิดบนหน้าจอของทั้งคู่ด้วย โดยไม่มีเสียง';
  }

  @override
  String get calOpensTime =>
      'เมื่อถึงเวลาจะเปิดบนหน้าจอของทั้งคู่ด้วย โดยไม่มีเสียง';

  @override
  String get calMore => 'ตัวเลือกเพิ่มเติม';

  @override
  String get calRepeats => 'ซ้ำทุกปี';

  @override
  String get calRepeatsHint => 'วันเกิด วันครบรอบ';

  @override
  String get calShowCountdown => 'แสดงแบบนับถอยหลัง';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แพ็กเกจฟรีมีนับถอยหลัง $countString รายการ',
      one: 'แพ็กเกจฟรีมีนับถอยหลัง $countString รายการ',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'แสดงใหญ่ในหน้าหลักและบนวิดเจ็ตนับถอยหลัง';

  @override
  String get calNotesHint => 'โน้ต (ไม่บังคับ)';

  @override
  String get remindTooClose => 'ใกล้เกินไปแล้ว: ทั้งคู่จะได้รับเตือนในวันนั้น';

  @override
  String get remindPassed => 'เวลานี้ผ่านไปแล้ว';

  @override
  String get remindHelpOn => 'เตือนเราวันที่';

  @override
  String get remindHelpAt => 'เตือนเราเวลา';

  @override
  String get remindErrBefore => 'เลือกเวลาก่อนกิจกรรม';

  @override
  String get remindErrMax => 'เลือกล่วงหน้าได้ไม่เกิน 60 วัน';

  @override
  String get remindErrPassed => 'เวลานั้นผ่านไปแล้ว';

  @override
  String get remindErrMidnight => 'เลือกเวลาหลังเที่ยงคืน';

  @override
  String get remindAskDays => 'ให้เตือนทั้งสองคนล่วงหน้ากี่วัน';

  @override
  String get remindAskLong => 'ให้เตือนทั้งสองคนล่วงหน้านานแค่ไหน';

  @override
  String get remindLongHint => 'ล่วงหน้านานแค่ไหน';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'นาที',
      'hours': 'ชั่วโมง',
      'other': 'วัน',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'เลือกได้ไม่เกิน 60 วัน';

  @override
  String get remindOrDay => 'หรือเลือกวันในสัปดาห์และเวลา';

  @override
  String get remindOrDate => 'หรือเลือกวันที่และเวลา';

  @override
  String get commonSet => 'ตั้ง';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'เดต',
      'hangout': 'ไปเที่ยว',
      'meetup': 'นัดเจอ',
      'trip': 'ทริป',
      'call': 'โทร',
      'birthday': 'วันเกิด',
      'anniversary': 'ครบรอบ',
      'other': 'อื่น ๆ',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'เมื่อไร';

  @override
  String get whenTime => 'ระบุเวลา';

  @override
  String get whenDays => 'หลายวัน';

  @override
  String whenFrom(String date) {
    return 'ตั้งแต่ $date';
  }

  @override
  String whenUntil(String date) {
    return 'ถึง $date';
  }

  @override
  String get whenHour => 'ชั่วโมง';

  @override
  String get whenMinute => 'นาที';

  @override
  String get opensReady => 'พร้อมเปิดแล้ว';

  @override
  String opensWhen(String when) {
    return 'เปิด $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'เปิดให้ $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'ในอีก $minutes นาที';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $countString วัน',
      one: 'ในอีก $countString วัน',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'วันนี้เวลา $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'พรุ่งนี้เวลา $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day เวลา $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time ตามเวลาของเขา';
  }

  @override
  String get photoAdd => 'เพิ่มรูป';

  @override
  String get photoChange => 'เปลี่ยนรูป';

  @override
  String get capsuleFailed => 'เปิดอันนี้ไม่ได้ ลองใหม่ทีหลัง';

  @override
  String get lettersTitle => 'จดหมายจากอนาคต';

  @override
  String get lettersEmpty => 'เขียนถึงอนาคต';

  @override
  String lettersEmptyBody(String name) {
    return 'ผนึกจดหมาย รูป หรือคำสัญญาให้ $name จะเปิดในวันที่คุณเลือก: วันครบรอบ ทริป หรือแค่วันอังคารธรรมดา ๆ';
  }

  @override
  String get lettersWrite => 'เขียนจดหมาย';

  @override
  String lettersForYou(String name) {
    return 'ถึงคุณจาก $name';
  }

  @override
  String letterFrom(String name) {
    return 'จดหมายจาก $name';
  }

  @override
  String letterFor(String name) {
    return 'จดหมายถึง $name';
  }

  @override
  String letterOpened(String date) {
    return 'เปิดเมื่อ $date';
  }

  @override
  String get lettersByYou => 'ที่คุณเขียน';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name อ่านเมื่อ $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'ส่งถึงแล้ว — รอ $name เปิด';
  }

  @override
  String get letterTitleMiss => 'เปิดเมื่อเธอคิดถึงฉัน';

  @override
  String get letterTitleSad => 'เปิดเมื่อเธอเศร้า';

  @override
  String get letterTitleSleep => 'เปิดเมื่อเธอนอนไม่หลับ';

  @override
  String get letterTitleFriends => 'เปิดในวันครบรอบมิตรภาพของเรา';

  @override
  String get letterTitleCouple => 'เปิดในวันครบรอบของเรา';

  @override
  String get letterTitleLaugh => 'เปิดเมื่อเธออยากหัวเราะ';

  @override
  String get letterTitleBirthday => 'เปิดในวันเกิดของเธอ';

  @override
  String get letterTomorrow => 'พรุ่งนี้';

  @override
  String get letterInWeek => 'อีกหนึ่งสัปดาห์';

  @override
  String get letterInMonth => 'อีกหนึ่งเดือน';

  @override
  String get letterInYear => 'อีกหนึ่งปี';

  @override
  String get letterOurFriends => 'ครบรอบมิตรภาพ 👯';

  @override
  String get letterOurCouple => 'วันครบรอบ 💞';

  @override
  String get letterWhenHelp => 'ให้เปิดเมื่อไรดี';

  @override
  String get letterFuture => 'เลือกเวลาในอนาคต';

  @override
  String get letterChoose => 'เลือกว่าจะเปิดเมื่อไร';

  @override
  String letterSealed(String emoji, String when) {
    return 'ผนึกแล้ว $emoji เปิด $when';
  }

  @override
  String get letterEnvelope => 'บนซองจดหมาย';

  @override
  String get letterYours => 'จดหมายของคุณ';

  @override
  String letterDear(String name) {
    return 'ถึง $name ที่รัก';
  }

  @override
  String get letterPhoto => 'แนบรูปไว้ข้างใน';

  @override
  String get letterWhen => 'จะเปิดเมื่อไร';

  @override
  String get letterPickDate => 'เลือกวันที่';

  @override
  String get letterSeal => 'ผนึกจดหมาย';

  @override
  String letterSealHint(String name) {
    return '$name จะเห็นซอง แต่ไม่เห็นข้างในจนกว่าจะเปิด';
  }

  @override
  String get letterTitle => 'จดหมาย';

  @override
  String get letterGone => 'จดหมายนี้ไม่มีแล้ว';

  @override
  String get letterGoneBody => 'ถูกลบไปแล้ว จึงไม่มีอะไรให้เปิดที่นี่';

  @override
  String get letterMe => 'ฉัน';

  @override
  String letterYoursFor(String name) {
    return 'จดหมายของคุณถึง $name';
  }

  @override
  String get letterDelete => 'ลบจดหมาย';

  @override
  String get letterDeleteTitle => 'ลบจดหมายนี้ไหม';

  @override
  String letterDeleteBody(String name) {
    return '$name จะไม่ได้รับ';
  }

  @override
  String get letterYou => 'คุณ';

  @override
  String get letterShare => 'แชร์จดหมายนี้';

  @override
  String get letterNoPeek => 'ห้ามแอบดูนะ! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n วัน';
  }

  @override
  String letterLeftHours(String n) {
    return '$n ชม.';
  }

  @override
  String letterLeftMin(String n) {
    return '$n นาที';
  }

  @override
  String letterSealedUntil(String date) {
    return 'ผนึกไว้จนถึง $date';
  }

  @override
  String letterToGo(String left) {
    return 'เหลืออีก $left';
  }

  @override
  String letterWritten(String date) {
    return 'เขียนเมื่อ $date';
  }

  @override
  String get letterOpen => 'เปิดจดหมาย';

  @override
  String letterShareText(String emoji, String url) {
    return 'จดหมายที่รอวันของมัน $emoji\nDuosy คือแอปสำหรับคู่รักและเพื่อนสนิท: เขียนจดหมายตอนนี้ แล้วเปิดในวันที่คุณเลือก ลองกับคนของคุณสิ: $url';
  }

  @override
  String get letterSharePicture => 'นี่คือภาพที่คนจะเห็น';

  @override
  String get plusBanner =>
      'ส่งไม่จำกัดและอีกมากกับ Duosy Plus — สำหรับทั้งสองคน ✨';

  @override
  String get todoNewList => 'รายการใหม่';

  @override
  String get todoEditList => 'แก้ไขรายการ';

  @override
  String get todoNewListHint =>
      'ของเข้าบ้าน เตรียมทริป งานบ้าน… อย่างละหนึ่งรายการ';

  @override
  String get todoEditListHint => 'เปลี่ยนชื่อหรือเลือกอีโมจิใหม่';

  @override
  String get todoListExample => 'ของเข้าบ้าน, เตรียมทริป…';

  @override
  String get commonEmoji => 'อีโมจิ';

  @override
  String get todoSaveList => 'บันทึกรายการ';

  @override
  String get todoDeleteList => 'ลบรายการ';

  @override
  String commonDeleteNamed(String title) {
    return 'ลบ “$title” ไหม';
  }

  @override
  String get todoDeleteListBody => 'งานในรายการจะถูกลบด้วย สำหรับทั้งสองคน';

  @override
  String get todoTitle => 'สิ่งที่ต้องทำของเรา';

  @override
  String get todoNewTask => 'งานใหม่';

  @override
  String get todoEditTask => 'แก้ไขงาน';

  @override
  String get todoForWho => 'ให้คุณ ให้เขา หรือให้ทั้งสองคน';

  @override
  String get todoShowAll => 'แสดงทั้งหมด';

  @override
  String get todoShowMine => 'แสดงเฉพาะของฉัน';

  @override
  String get commonAll => 'ทั้งหมด';

  @override
  String get todoToDo => 'ต้องทำ';

  @override
  String todoForYou(String num) {
    return '$num ของคุณ';
  }

  @override
  String todoOverdueCount(String num) {
    return 'เลยกำหนด $num';
  }

  @override
  String get todoAllDone => 'เสร็จหมดแล้ว!';

  @override
  String todoLeft(String num) {
    return 'เหลือ $num งาน';
  }

  @override
  String get todoTeamwork => 'ไม่เหลืออะไรแล้ว ทีมเวิร์กดีมาก 💜';

  @override
  String get todoJustYours => 'เฉพาะงานของคุณ';

  @override
  String get todoTogether => 'ช่วยกันติ๊กให้หมด';

  @override
  String get todoNoneYou => 'ไม่มีงานของคุณ!';

  @override
  String get todoNone => 'ไม่มีอะไรต้องทำ!';

  @override
  String get todoNoneBody => 'เพิ่มงานให้ตัวคุณ ให้เขา หรือให้ทั้งสองคน';

  @override
  String get todoBoth => 'ทั้งคู่';

  @override
  String get todoFirst => 'เพิ่มงานแรก';

  @override
  String get commonAllDoneHere => 'ตรงนี้เสร็จหมดแล้ว';

  @override
  String get todoTicked => 'ทุกอย่างในรายการนี้ติ๊กแล้ว';

  @override
  String todoDoneCount(String num) {
    return 'เสร็จแล้ว ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'เลยกำหนด · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$name ทำเสร็จ';
  }

  @override
  String get todoMarkUndone => 'ทำเครื่องหมายว่ายังไม่เสร็จ';

  @override
  String get todoMarkDone => 'ทำเครื่องหมายว่าเสร็จ';

  @override
  String get todoAdd => 'เพิ่มงาน';

  @override
  String get todoWeekend => 'สุดสัปดาห์นี้';

  @override
  String get todoWhat => 'ต้องทำอะไร';

  @override
  String get todoList => 'รายการ';

  @override
  String get todoWho => 'ใครทำ';

  @override
  String get commonWhen => 'เมื่อไร';

  @override
  String get todoNoDate => 'ไม่มีวันที่';

  @override
  String get todoAddTask => 'เพิ่มงาน';

  @override
  String get todoDeleteTask => 'ลบงาน';

  @override
  String get wishTitle => 'สิ่งที่อยากได้';

  @override
  String get wishTogether => 'ด้วยกัน';

  @override
  String get wishGifts => 'ของขวัญ';

  @override
  String get wishIdeas => 'ไอเดียที่อยากลอง';

  @override
  String get wishNothing => 'ยังไม่มีอะไรที่นี่';

  @override
  String get wishAddBelow => 'เพิ่มด้วยปุ่มด้านล่าง';

  @override
  String get wishAllDone => 'คุณทำครบทุกอย่างในรายการนี้ด้วยกันแล้ว';

  @override
  String wishTheirs(String name) {
    return '$name อยากได้';
  }

  @override
  String get wishHint => 'ลองใบ้ว่ามีรายการนี้อยู่สิ 😉';

  @override
  String get wishYours => 'คุณอยากได้';

  @override
  String get wishAddLove => 'เพิ่มสิ่งที่คุณอยากได้';

  @override
  String wishOnlyYou(String name) {
    return 'มีแค่คุณที่แก้ไขได้ $name เห็นรายการนี้';
  }

  @override
  String get wishDreamsDone => 'ทำตามฝันครบแล้ว!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ไอเดียที่อยากลอง',
      one: '$countString ไอเดียที่อยากลอง',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'เลือกสักอย่างแล้วทำให้เป็นจริง 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'ทำด้วยกันแล้ว $num อย่าง $emoji';
  }

  @override
  String get wishSecretTitle => 'รายการของขวัญลับ 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name ทำเครื่องหมายของขวัญแบบลับ ๆ ว่า “ฉันจะซื้ออันนี้” ได้ คุณจะไม่มีวันเห็นว่าอันไหน';
  }

  @override
  String get wishDream => 'ฝันถึงสิ่งที่จะทำ';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'ร้านที่อยากลอง ที่ที่อยากไป ไอเดียไปเที่ยว ประสบการณ์ เพิ่มไว้ที่นี่แล้วติ๊กไปด้วยกัน',
      'other': 'ร้านที่อยากลอง ที่ที่อยากไป ไอเดียเดต ประสบการณ์ เพิ่มไว้ที่นี่แล้วติ๊กไปด้วยกัน',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'เพิ่มสิ่งที่อยากได้';

  @override
  String get wishOrStart => 'หรือเริ่มจาก…';

  @override
  String wishDoneTogether(String num) {
    return 'ทำด้วยกันแล้ว ($num)';
  }

  @override
  String get wishClaimed => 'คุณจะซื้ออันนี้ 🤫';

  @override
  String get wishClaim => 'ฉันจะซื้ออันนี้';

  @override
  String get wishGot => 'ได้แล้ว 🎉';

  @override
  String get wishDone => 'เสร็จ ✓';

  @override
  String get wishIGot => 'ฉันได้แล้ว';

  @override
  String get wishWeDid => 'เราทำได้แล้ว!';

  @override
  String get commonOpenLink => 'เปิดลิงก์';

  @override
  String get wishAddGift => 'เพิ่มของขวัญที่อยากได้';

  @override
  String get wishDeleteTitle => 'ลบสิ่งที่อยากได้นี้ไหม';

  @override
  String get commonRemovedBoth => 'จะถูกลบสำหรับทั้งสองคน';

  @override
  String get wishNewGift => 'ของขวัญที่อยากได้ใหม่';

  @override
  String get wishNew => 'สิ่งที่อยากได้ใหม่';

  @override
  String get wishGiftIdea => 'ไอเดียของขวัญ';

  @override
  String get wishEdit => 'แก้ไขสิ่งที่อยากได้';

  @override
  String get wishKind => 'แบบไหน';

  @override
  String get wishGiftForMe => 'ของขวัญให้ฉัน';

  @override
  String get wishOnlyYouTitle => 'มีแค่คุณที่แก้ไขได้';

  @override
  String wishCanSay(String name) {
    return '$name บอกแบบลับ ๆ ว่า “ฉันจะซื้ออันนี้” ได้';
  }

  @override
  String get wishWhatGift => 'คุณอยากได้อะไร';

  @override
  String get wishWhichRestaurant => 'ร้านไหน';

  @override
  String get wishWhereTo => 'ไปไหน';

  @override
  String get wishWhatIsIt => 'มันคืออะไร';

  @override
  String get wishNotes => 'โน้ต (ขนาด สี เหตุผล…)';

  @override
  String get wishLink => 'ลิงก์ (ไม่บังคับ)';

  @override
  String get wishPrice => 'ราคา (ไม่บังคับ)';

  @override
  String get wishAddTo => 'เพิ่มในสิ่งที่อยากได้';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'ไปเที่ยวแบบไหนดี',
      'other': 'เดตแบบไหนดี',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'เลือกไอเดีย หรือคิดเอง';

  @override
  String get dateGoalHangout => 'เป้าหมายไปเที่ยวของคุณ';

  @override
  String get dateGoalDate => 'เป้าหมายเดตของคุณ';

  @override
  String get dateOftenHangout => 'อยากไปเที่ยวด้วยกันบ่อยแค่ไหน';

  @override
  String get dateOftenDate => 'อยากเดตกันบ่อยแค่ไหน';

  @override
  String get datePerWeek => 'ต่อสัปดาห์';

  @override
  String get datePerMonth => 'ต่อเดือน';

  @override
  String get dateFewer => 'น้อยลง';

  @override
  String get dateMore => 'มากขึ้น';

  @override
  String get dateSaveGoal => 'บันทึกเป้าหมาย';

  @override
  String get dateRemoveGoal => 'เอาเป้าหมายออก';

  @override
  String get dateHangouts => 'ไปเที่ยว';

  @override
  String get dateNight => 'เดต';

  @override
  String get dateThisMonth => 'เดือนนี้';

  @override
  String get dateHangoutsIn => 'ครั้งที่ไปเที่ยว';

  @override
  String get dateDatesIn => 'ครั้งที่เดต';

  @override
  String get dateSoFar => 'เดตจนถึงตอนนี้';

  @override
  String get dateAvg => 'คะแนนเฉลี่ย';

  @override
  String get dateHow => 'เป็นอย่างไรบ้าง';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'ให้คะแนนการไปเที่ยว รู้กันแค่สองคน',
      'other': 'ให้คะแนนเดต รู้กันแค่สองคน',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'ปฏิทิน';

  @override
  String get dateOurHangouts => 'การไปเที่ยวของเรา';

  @override
  String get dateOurDates => 'เดตของเรา';

  @override
  String get datePlanHangout => 'วางแผนไปเที่ยว';

  @override
  String get datePlanDate => 'วางแผนเดต';

  @override
  String get dateSetHangout => 'ตั้งเป้าไปเที่ยว';

  @override
  String get dateSetDate => 'ตั้งเป้าเดต';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'เช่น ไปเที่ยวสัปดาห์ละครั้ง เรามานับไปด้วยกัน',
      'other': 'เช่น เดตสัปดาห์ละครั้ง เรามานับไปด้วยกัน',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'ตั้งเป้าหมาย';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'ถึงเป้าหมายเดือนนี้แล้ว! $emoji',
      'other': 'ถึงเป้าหมายสัปดาห์นี้แล้ว! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'วางแผนไว้อีก $n เดือนนี้',
      'other': 'วางแผนไว้อีก $n สัปดาห์นี้',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'เหลืออีก $n เดือนนี้',
      'other': 'เหลืออีก $n สัปดาห์นี้',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n เดือนติดต่อกัน',
      'other': '🔥 $n สัปดาห์ติดต่อกัน',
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
      other: 'ไปเที่ยวเดือนละ $countString ครั้ง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไปเที่ยวสัปดาห์ละ $countString ครั้ง',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เดตเดือนละ $countString ครั้ง',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เดตสัปดาห์ละ $countString ครั้ง',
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
      other: '$countString หัวใจ',
      one: '$countString หัวใจ',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'ฟังดูดีมาก $emoji';
  }

  @override
  String get dateNoted => 'ขอบคุณ! จดไว้สำหรับครั้งหน้าแล้ว';

  @override
  String get dateNoneHangout => 'ยังไม่มีแผนไปเที่ยว';

  @override
  String get dateNoneDate => 'ยังไม่มีแผนเดต';

  @override
  String get datePutIn => 'เลือกไอเดียแล้วใส่ในปฏิทิน 💫';

  @override
  String get dateFromWish => 'จากสิ่งที่อยากได้';

  @override
  String get dateIdeas => 'ไอเดีย';

  @override
  String get dateOwn => 'ไอเดียของฉันเอง';

  @override
  String get surTitle => 'เซอร์ไพรส์ฉันหน่อย';

  @override
  String surFor(String name) {
    return 'เซอร์ไพรส์ $name';
  }

  @override
  String get surForYou => 'ถึงคุณ';

  @override
  String get surUnwrapped => 'แกะแล้ว';

  @override
  String get surSent => 'คุณส่ง';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name แกะแล้ว $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'ส่งถึงเมื่อ $date';
  }

  @override
  String surArrives(String when) {
    return 'จะไปถึงแบบเซอร์ไพรส์ $when';
  }

  @override
  String get surCallOffTitle => 'ยกเลิกเซอร์ไพรส์นี้ไหม';

  @override
  String surCallOffBody(String name) {
    return 'จะไม่ไปถึง $name ไม่เคยรู้ว่ากำลังจะมา';
  }

  @override
  String get surCallOff => 'ยกเลิกเซอร์ไพรส์';

  @override
  String get surCalledOff => 'ยกเลิกแล้ว';

  @override
  String surSentYou(String name) {
    return '$name ส่งเซอร์ไพรส์มาให้คุณ!';
  }

  @override
  String get surTap => 'แตะเพื่อแกะ';

  @override
  String surFrom(String name, String emoji) {
    return 'จาก $name $emoji';
  }

  @override
  String get surHeartBack => 'ส่งหัวใจกลับ';

  @override
  String get surScheduled => 'ตั้งเวลาแล้ว 🤫 เขาไม่ทันตั้งตัวแน่';

  @override
  String get surSentToast => 'ส่งเซอร์ไพรส์แล้ว 🎁';

  @override
  String surNoteFor(String name) {
    return 'โน้ตลับถึง $name…';
  }

  @override
  String get surPickPhoto => 'เลือกรูป';

  @override
  String get surMessage => 'เพิ่มข้อความ (ไม่บังคับ)';

  @override
  String get surCompliment => 'เขียนคำชม';

  @override
  String get surOrPick => 'หรือเลือกสักอัน';

  @override
  String get surNow => 'ตอนนี้เลย';

  @override
  String get surThem => 'เซอร์ไพรส์เขา';

  @override
  String surRandom(String name) {
    return 'จะไปถึงในช่วงเวลาสุ่มภายใน 24 ชั่วโมงข้างหน้า $name จะไม่รู้ว่าเมื่อไร';
  }

  @override
  String surStraight(String name) {
    return '$name ได้รับทันที';
  }

  @override
  String get surSchedule => 'ตั้งเวลาเซอร์ไพรส์';

  @override
  String get surSend => 'ส่งเซอร์ไพรส์';

  @override
  String get timeFriends => 'ไทม์ไลน์มิตรภาพของเรา';

  @override
  String get timeLove => 'ไทม์ไลน์ความรักของเรา';

  @override
  String get timeFriendsHint =>
      'เพิ่มช่วงเวลาที่สำคัญ: วันที่เจอกัน ทริปแรก คืนที่ยังขำกันอยู่ ทั้งสองคนเพิ่มและแก้ไขได้';

  @override
  String get timeLoveHint =>
      'เพิ่มช่วงเวลาที่สำคัญ: บทสนทนาแรก เดตแรก ทริปต่าง ๆ วันที่ทุกอย่างเปลี่ยนไป ทั้งสองคนเพิ่มและแก้ไขได้';

  @override
  String get timeAdd => 'เพิ่มช่วงเวลา';

  @override
  String get timeDelete => 'ลบช่วงเวลานี้ไหม';

  @override
  String get commonGoneBoth => 'จะหายไปสำหรับทั้งสองคน';

  @override
  String get timeEdit => 'แก้ไขช่วงเวลา';

  @override
  String get timeNew => 'ช่วงเวลาใหม่';

  @override
  String get timeWhat => 'เกิดอะไรขึ้น';

  @override
  String get timeStory => 'เรื่องราว (ไม่บังคับ)';

  @override
  String get timeAddOurs => 'เพิ่มในไทม์ไลน์ของเรา';

  @override
  String get timeTapDate => 'แตะเพื่อเปลี่ยนวันที่';

  @override
  String get togTitle => 'ด้วยกัน';

  @override
  String get togQuestion => 'คำถามประจำวัน';

  @override
  String get togNewEvery => 'คำถามใหม่ทุกเช้า';

  @override
  String get togRevealedAnswers => 'เฉลยแล้ว — ดูคำตอบทั้งคู่';

  @override
  String commonWaitingFor(String name) {
    return 'กำลังรอ $name';
  }

  @override
  String get togKnowMe => 'เธอรู้จักฉันดีแค่ไหน';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $countString เกมรอคุณอยู่',
      one: 'มี $countString เกมรอคุณอยู่',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'ตอบเรื่องตัวเอง แล้ว $name จะทาย';
  }

  @override
  String get togAdmirer => 'คนแอบปลื้ม';

  @override
  String togAdmirerBody(String name) {
    return 'ส่งโน้ตหรือรูปแบบไม่บอกชื่อให้ $name แล้วค่อยเปิดเผยทีหลัง';
  }

  @override
  String get togPast => 'คำถามที่ผ่านมา';

  @override
  String get commonSeeAll => 'ดูทั้งหมด';

  @override
  String get togChat => 'แชต';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ข้อความใหม่จาก $name',
      one: '$countString ข้อความใหม่จาก $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'ข้อความ รูป และข้อความเสียง แค่คุณสองคน';

  @override
  String get togNightRitual => 'พิธีบอกฝันดี';

  @override
  String get togBothSaid => 'คุณทั้งคู่บอกฝันดีแล้ว 💫';

  @override
  String togSaidTurn(String name) {
    return '$name บอกฝันดีแล้ว ถึงตาคุณ!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'คำบอกฝันดี ช่วงเวลาดี ๆ และอ้อมกอด',
      'other': 'คำบอกฝันดี ช่วงเวลาดี ๆ และจูบ',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 เหตุผลที่ฉันรักเธอ';

  @override
  String get reasonsSpecial => '100 เหตุผลที่เธอพิเศษ';

  @override
  String togNewReason(String name) {
    return 'เหตุผลใหม่จาก $name รออยู่!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num จาก 100 จาก $name · เปิดวันละหนึ่ง';
  }

  @override
  String get togLetters => 'จดหมายจากอนาคต';

  @override
  String get togLetterOpened => 'มีจดหมายเพิ่งเปิดให้คุณ!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีจดหมายผนึก $countString ฉบับรอคุณ',
      one: 'มีจดหมายผนึก $countString ฉบับรอคุณ',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'เขียนสิ่งที่ $name จะเปิดได้ทีหลัง';
  }

  @override
  String get togToUnwrap => 'คุณมีเซอร์ไพรส์ให้แกะ!';

  @override
  String get togSurBody => 'โน้ต รูป คำชม และของขวัญลับ';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'แชตแรก ทริปแรก ทุกช่วงเวลาสำคัญ',
      'other': 'แชตแรก เดตแรก ทุกช่วงเวลาสำคัญ',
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
      other: '$countString ช่วงเวลาจนถึงตอนนี้',
      one: '$countString ช่วงเวลาจนถึงตอนนี้',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'มุมมิตรภาพ';

  @override
  String get shrineLove => 'มุมความรัก';

  @override
  String togShrineBuilt(String name) {
    return '$name สร้างมุมพิเศษให้คุณ ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'พื้นที่เล็ก ๆ ที่อุทิศให้ $name';
  }

  @override
  String get alwaysTitle => 'อยู่กับฉันเสมอ';

  @override
  String get togCalendar => 'ปฏิทินของเรา';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'ไปเที่ยว ทริป วันเกิด และนับถอยหลัง',
      'other': 'เดต ทริป วันเกิด และนับถอยหลัง',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'วันนี้';

  @override
  String get lowTomorrow => 'พรุ่งนี้';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ในอีก $countString วัน',
      one: 'ในอีก $countString วัน',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n จนถึงตอนนี้ในเดือนนี้',
      'other': '$goal · $n จนถึงตอนนี้ในสัปดาห์นี้',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'ต่อไป: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'วางแผนไปเที่ยวกับ $name เจอตัวหรือออนไลน์',
      'other': 'วางแผนเดตกับ $name เจอตัวหรือออนไลน์',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'รายการร่วมสำหรับงานบ้าน ทริป และแผนต่าง ๆ';

  @override
  String togOpen(String num) {
    return 'ค้างอยู่ $num';
  }

  @override
  String togOpenMine(String num, String num2) {
    return 'ค้างอยู่ $num · ของคุณ $num2';
  }

  @override
  String get insightsTitle => 'เรื่องราวของเราสองคน';

  @override
  String get togInsightsBody => 'หมุดหมาย อารมณ์ และใครทำอะไร';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'ของขวัญ ร้านอาหาร ทริป และไอเดียไปเที่ยว',
      'other': 'ของขวัญ ร้านอาหาร ทริป และไอเดียเดต',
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
      other: '$countString สิ่งที่รอเป็นจริง',
      one: '$countString สิ่งที่รอเป็นจริง',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'ต้นไม้ของคุณ';

  @override
  String togStreak(String num, String num2) {
    return '🔥 สตรีค $num วัน · ดีที่สุด $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ข้อความใหม่',
      one: '$countString ข้อความใหม่',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'จาก $name';
  }

  @override
  String get togReadLetter => 'อ่านจดหมายของคุณ';

  @override
  String togLetterFrom(String name) {
    return 'ฉบับหนึ่งจาก $name เพิ่งเปิด';
  }

  @override
  String get togUnwrap => 'แกะเซอร์ไพรส์ของคุณ';

  @override
  String get togIsToday => 'วันนี้แล้ว';

  @override
  String get togYourTurn => 'ถึงตาคุณเล่น';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $countString เกมกับ $name รออยู่',
      one: 'มี $countString เกมกับ $name รออยู่',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'ตอบคำถามวันนี้';

  @override
  String get togNightBack => 'บอกฝันดีกลับ';

  @override
  String togAlready(String name) {
    return '$name บอกแล้ว';
  }

  @override
  String get togOpenReason => 'เปิดเหตุผลของวันนี้';

  @override
  String togNewOne(String name) {
    return 'อันใหม่จาก $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString งานของคุณ',
      one: '$countString งานของคุณ',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'ในรายการร่วมของคุณ';

  @override
  String togSayMiss(String name) {
    return 'บอกว่าคิดถึง $name แค่ไหน';
  }

  @override
  String get togSecond => 'ใช้เวลาแค่วินาทีเดียว';

  @override
  String get togForToday => 'สำหรับวันนี้';

  @override
  String get togPlay => 'เล่น';

  @override
  String get togLove => 'รัก';

  @override
  String get togPlan => 'แผน';

  @override
  String get togBothPick => 'เลือกทั้งคู่ว่ามากแค่ไหน แล้วเฉลยพร้อมกัน';

  @override
  String get togWhoMore => 'เฉลยแล้ว — ดูว่าใครคิดถึงใครมากกว่า';

  @override
  String togWaitDots(String name) {
    return 'กำลังรอ $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name ตอบแล้ว ถึงตาคุณ!';
  }

  @override
  String get togHowMiss => 'เธอคิดถึงฉันแค่ไหน';

  @override
  String get togCollect => 'คำถามที่ตอบแล้วจะรวมอยู่ที่นี่';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สตรีค $countString วัน',
      one: 'สตรีค $countString วัน',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'เริ่มสตรีค';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดีที่สุด $best · เหลือแช่แข็ง $countString',
      one: 'ดีที่สุด $best · เหลือแช่แข็ง $countString',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'ส่งอะไรสักอย่างวันนี้ทั้งคู่เพื่อเริ่ม';

  @override
  String togFreezeCovered(String days) {
    return '❄️ แช่แข็งช่วยไว้ $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a และ $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num แช่แข็งช่วยไว้';
  }

  @override
  String plantStreak(String num) {
    return '🔥 สตรีค $num วัน';
  }

  @override
  String get plantBest => 'สตรีคดีที่สุด';

  @override
  String get plantStage => 'ระยะ';

  @override
  String get plantFreezes => 'แช่แข็งที่เหลือ';

  @override
  String get plantToday => 'วันนี้';

  @override
  String get plantYou => 'คุณมีส่วนร่วมแล้ว';

  @override
  String plantThem(String name) {
    return '$name มีส่วนร่วมแล้ว';
  }

  @override
  String get plantCounts =>
      'การส่งอะไรสักอย่าง แตะหัวใจ หรือตอบคำถามประจำวัน นับทั้งหมด วันจะนับเมื่อทั้งคู่มาก่อนเที่ยงคืน';

  @override
  String get plantFreezesTitle => 'แช่แข็งสตรีค';

  @override
  String plantRefills(String date) {
    return 'เติมใหม่ $date';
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
          'คุณได้แช่แข็งเดือนละ $countString ครั้ง$extra ถ้าพลาดไปหนึ่งวัน ระบบจะใช้ให้เองและสตรีคยังอยู่ ที่ไม่ได้ใช้จะไม่ทบไปเดือนถัดไป',
      one:
          'คุณได้แช่แข็งเดือนละ $countString ครั้ง$extra ถ้าพลาดไปหนึ่งวัน ระบบจะใช้ให้เองและสตรีคยังอยู่ ที่ไม่ได้ใช้จะไม่ทบไปเดือนถัดไป',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 ครั้งกับ Plus)';

  @override
  String get plantGetMore => 'รับแช่แข็งเพิ่มกับ Plus';

  @override
  String get plantMilestones => 'หมุดหมาย';

  @override
  String get commonYear1 => '1 ปี';

  @override
  String plantYears(String num) {
    return '🌸 $num ปี';
  }

  @override
  String get plantHow => 'ต้นไม้ทำงานอย่างไร';

  @override
  String get plantThirsty =>
      'ต้นไม้ของคุณหิวน้ำ วันนี้มีส่วนร่วมทั้งคู่เพื่อฟื้นมัน 💧';

  @override
  String get plantBloomKeep => 'บานเต็มที่ 🌸 รักษาสตรีคไปด้วยกันต่อนะ';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ปีแห่งการบานที่ $year: เหลืออีก $countString วัน 🌸',
      one: 'ปีแห่งการบานที่ $year: เหลืออีก $countString วัน 🌸',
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
      other: 'อีก $countString วันจะโตเป็น$stage',
      one: 'อีก $countString วันจะโตเป็น$stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'เมื่อวาน';

  @override
  String plantEnded(String num, String day) {
    return 'สตรีค $num วันของคุณจบลง$day';
  }

  @override
  String get plantEndedBody =>
      'ไม่เหลือแช่แข็ง ต้นไม้ยังขนาดเท่าเดิมและสตรีคดีที่สุดถูกบันทึกไว้ วันนี้มาทั้งคู่เพื่อฟื้นมัน';

  @override
  String plantCovered(String day) {
    return 'แช่แข็งช่วยไว้$day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'ไม่มีใครเสียอะไร: สตรีค $num วันยังปลอดภัย';
  }

  @override
  String get plantTodayCounts => 'วันนี้นับแล้ว!';

  @override
  String plantComeBack(String num) {
    return 'กลับมาพรุ่งนี้ให้เป็น $num วัน';
  }

  @override
  String get plantBothNeed => 'ทั้งสองคนยังต้องมา';

  @override
  String plantTheyIn(String name) {
    return '$name มาแล้ว ถึงตาคุณ!';
  }

  @override
  String plantYouIn(String name) {
    return 'คุณมาแล้ว กำลังรอ $name';
  }

  @override
  String get plantRevive => 'ฟื้นต้นไม้ของคุณวันนี้';

  @override
  String get plantStart => 'เริ่มสตรีคของคุณวันนี้';

  @override
  String plantTimeLeft(String time) {
    return 'วันนี้เหลือ $time';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num ชม. $num2 นาที';
  }

  @override
  String plantM(String num) {
    return '$num นาที';
  }

  @override
  String plantRisky(String who) {
    return '$who ไม่เหลือแช่แข็ง: ถ้าพลาดวันนี้ สตรีคจะจบลง';
  }

  @override
  String plantSafe(String who) {
    return '$who ถ้าพลาดวันนี้ ระบบจะใช้แช่แข็งให้เอง';
  }

  @override
  String get plantG1 => 'มาทุกวัน ทั้งสองคน';

  @override
  String plantG1b(String name) {
    return 'ส่งรูป โน้ต หรือเสียง แตะหัวใจ หรือตอบคำถามประจำวัน วันจะนับเมื่อคุณและ $name ทำอย่างใดอย่างหนึ่งก่อนเที่ยงคืนทั้งคู่';
  }

  @override
  String get plantG2 => 'สตรีคเพิ่มขึ้นวันละหนึ่ง';

  @override
  String get plantG2b =>
      'ทำเพิ่มในวันเดียวกันไม่ได้นับเพิ่ม หนึ่งวันด้วยกัน = +1';

  @override
  String get plantG3 => 'ต้นไม้โตตามหมุดหมาย';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 และ 100 วัน แล้วบานเต็มที่เมื่อครบ 1 ปี (365 วัน) ไม่มีวันเล็กลง';

  @override
  String get plantG4 => 'เตือนตอน 2 ทุ่ม';

  @override
  String get plantG4b =>
      'ถ้าสตรีคยังเดินอยู่แต่มีคนยังไม่มา คนนั้นจะได้รับการเตือนเบา ๆ';

  @override
  String get plantG5 => 'พลาดไปวันหนึ่งใช่ไหม แช่แข็งช่วยคุณได้';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'ระบบจะใช้แช่แข็งให้เองและสตรีคยังอยู่ (แค่ไม่เพิ่มในวันนั้น) คุณได้แช่แข็ง 3 ครั้งต่อเดือน เติมใหม่ทุกวันที่ 1 และไม่ทบ',
      'other': 'ระบบจะใช้แช่แข็งให้เองและสตรีคยังอยู่ (แค่ไม่เพิ่มในวันนั้น) คุณได้แช่แข็ง 1 ครั้ง (3 ครั้งกับ Plus) ต่อเดือน เติมใหม่ทุกวันที่ 1 และไม่ทบ',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'แช่แข็งหมดใช่ไหม ต้นไม้จะหิวน้ำ';

  @override
  String get plantG6b =>
      'สตรีคกลับไปที่ 0 และต้นไม้เหี่ยว มันไม่มีวันตาย ขนาดเท่าเดิม และสตรีคดีที่สุดถูกบันทึกไว้ มาด้วยกันในวันถัดไปเพื่อฟื้นมัน จะโตอีกเมื่อสตรีคใหม่ถึงหมุดหมายถัดไป';

  @override
  String get plantG7 => 'หลังหนึ่งปี: ปีแห่งการบาน';

  @override
  String get plantG7b =>
      'ครบ 365 วันต้นไม้จะบานเต็มที่ ไปต่อแล้วทุกปีที่เพิ่มด้วยกันจะได้ปีแห่งการบาน: 2 ปีที่ 730 วัน 3 ปีที่ 1,095 วัน และต่อไปเรื่อย ๆ ทั้งสองคนได้รับแจ้งทุกครั้ง';

  @override
  String get plantHowTitle => 'ต้นไม้ของคุณทำงานอย่างไร';

  @override
  String get plantHowBody => 'คุณช่วยกันปลูก ทีละวัน';

  @override
  String get commonGotIt => 'เข้าใจแล้ว';

  @override
  String plantThirstyStage(String stage) {
    return '💧 $stageหิวน้ำ';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 บานเต็มที่ · ปีที่ $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'ระยะ $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'ทายว่า $guess';
  }

  @override
  String get gameAnswer5 => 'ตอบ 5 คำถามเกี่ยวกับตัวคุณ';

  @override
  String gameSwap(String name) {
    return '$name จะลองทายคำตอบของคุณ แล้วสลับกัน!';
  }

  @override
  String get gameStart => 'เริ่มเกมใหม่';

  @override
  String get gameMine => 'คำถามของฉัน';

  @override
  String get gameWriteOwn => 'เขียนคำถามเอง';

  @override
  String gameWritten(String num) {
    return 'เขียนแล้ว $num';
  }

  @override
  String get gameSchedule => 'ตารางเวลา';

  @override
  String get gameNone => 'ยังไม่มีเกม';

  @override
  String get gameAboutYou => 'เกี่ยวกับคุณ';

  @override
  String gameAbout(String name) {
    return 'เกี่ยวกับ $name';
  }

  @override
  String get gameYourTurn => 'ถึงตาคุณ';

  @override
  String get gameScores => 'คะแนนของคุณสองคน';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString เกม',
      one: '$countString เกม',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return 'เต็ม $num ครั้ง';
  }

  @override
  String gameYouKnow(String name) {
    return 'คุณรู้จัก $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name รู้จักคุณ';
  }

  @override
  String get gameSAnswer => 'ตอบเรื่องตัวเอง';

  @override
  String gameSWaitAnswer(String name) {
    return 'กำลังรอ $name ตอบ';
  }

  @override
  String gameSGuess(String name) {
    return 'ทายคำตอบของ $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'กำลังรอ $name ทาย';
  }

  @override
  String gameSScore(String num, String total) {
    return 'คะแนน $num/$total';
  }

  @override
  String get gameSExpired => 'หมดอายุ · ไม่มีใครเล่น 2 วัน';

  @override
  String get gameSYou => 'คุณยกเลิก';

  @override
  String gameSThey(String name) {
    return '$name ยกเลิก';
  }

  @override
  String get commonOff => 'ปิด';

  @override
  String get commonSoon => 'เร็ว ๆ นี้';

  @override
  String get commonTomorrow => 'พรุ่งนี้';

  @override
  String gameNext(String when) {
    return 'ต่อไป: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'ต่อไป: $when · เกี่ยวกับคุณ';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'ต่อไป: $when · เกี่ยวกับ $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 เธอรู้จักฉันดีแค่ไหน ฉันได้ $num/$total เรื่อง $name $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 เธอรู้จักฉันดีแค่ไหน $name ได้ $num/$total เรื่องฉัน $verdict';
  }

  @override
  String get gameSent => 'ส่งไปที่แชตแล้ว';

  @override
  String get gameCancelTitle => 'ยกเลิกเกมนี้ไหม';

  @override
  String get gameCancelBody => 'ไม่มีใครได้คะแนน เริ่มเกมใหม่ได้ทุกเมื่อ';

  @override
  String get gameCancel => 'ยกเลิกเกม';

  @override
  String get gameKeep => 'เล่นต่อ';

  @override
  String get gameNotFound => 'ไม่พบเกม';

  @override
  String get gameNotFoundBody => 'อาจมาจากการจับคู่ครั้งก่อน';

  @override
  String get gameExpired => 'เกมนี้หมดอายุแล้ว';

  @override
  String get gameCancelled => 'ยกเลิกเกมแล้ว';

  @override
  String get commonSending => 'กำลังส่ง…';

  @override
  String get gameGuessesSent => 'ส่งคำทายแล้ว';

  @override
  String get gameGetting => 'กำลังดูคะแนนของคุณ…';

  @override
  String get gameAllAnswered => 'ตอบครบแล้ว';

  @override
  String get gameSendThem => 'ส่งเลย หรือกลับไปเปลี่ยนข้อสุดท้าย';

  @override
  String get gameSendMine => 'ส่งคำตอบของฉัน';

  @override
  String get gameChangeLast => 'เปลี่ยนคำตอบสุดท้าย';

  @override
  String gameAsked(String name) {
    return '$name ถามคุณ ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$name จะตอบว่าอะไร';
  }

  @override
  String get gamePrev => 'คำถามก่อนหน้า';

  @override
  String gameLeaveGuess(String name) {
    return 'ออกไปก่อนได้ เกมยังเปิดอยู่ เราจะบอกเมื่อ $name ทายเสร็จ';
  }

  @override
  String get gameLeaveTurn =>
      'ออกไปก่อนได้ เกมยังเปิดอยู่ เราจะบอกเมื่อถึงตาคุณทาย';

  @override
  String get gameLeave => 'ออกไปก่อน';

  @override
  String gameV1(String emoji) {
    return 'คู่แท้! $emoji';
  }

  @override
  String get gameV2 => 'เกือบสมบูรณ์แบบ ✨';

  @override
  String get gameV3 => 'ใกล้เคียงมาก 😊';

  @override
  String get gameV4 => 'ยังต้องเรียนรู้กันอีก 😅';

  @override
  String get gameV5 => 'ได้เวลาคุยกันลึก ๆ แล้ว 🙈';

  @override
  String get gameYouScored => 'คุณได้';

  @override
  String gameTheyScored(String name) {
    return '$name ได้';
  }

  @override
  String get gameAnswers => 'คำตอบ';

  @override
  String get gameShare => 'แชร์ผล';

  @override
  String gameShareText(String link) {
    return 'เรารู้จักกันดีแค่ไหน เราเล่นกันบน Duosy แอปสำหรับคู่รักและเพื่อนสนิท ลองกับคนของคุณสิ: $link';
  }

  @override
  String get gameToChat => 'ส่งไปที่แชต';

  @override
  String get gameAgain => 'เล่นอีก — ถึงตาคุณตอบ';

  @override
  String get gsWhich => 'คำถามไหนดี';

  @override
  String get gsGuesses => 'อีกคนจะทายคำตอบของคุณ';

  @override
  String get gs5of100 => '5 จาก 100 คำถามของเรา ใหม่ทุกครั้ง';

  @override
  String get gsWriteFirst => 'เขียนคำถามของคุณเองก่อน';

  @override
  String get gsUpTo5 => 'เลือกของคุณได้ถึง 5 ข้อ ที่เหลือเราเติมให้';

  @override
  String get gs2plus3 => 'ของคุณ 2 + ของเรา 3';

  @override
  String get gsWriteOne => 'เขียนคำถามของคุณเองสักข้อก่อน';

  @override
  String gsPickUpTo(String num) {
    return 'เลือกได้ถึง $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return 'เลือกแล้ว $num · ของเราอีก $num2 รวมเป็น 5';
  }

  @override
  String get gsPicked5 => 'เลือกแล้ว 5 · ของคุณทั้งหมด';

  @override
  String get gsPickOne => 'เลือกอย่างน้อยหนึ่งข้อ';

  @override
  String get gsStart => 'เริ่มเกม';

  @override
  String get gsNew => 'คำถามใหม่';

  @override
  String get gsAskSelf => 'ถามเกี่ยวกับตัวคุณ';

  @override
  String gsAskSelfBody(String name) {
    return 'เขียนคำถามที่มีแค่คุณรู้คำตอบ แล้ว $name จะทายในเกม';
  }

  @override
  String gsOnlyYou(String name) {
    return 'มีแค่คุณที่เห็นคำถามเหล่านี้ $name จะเจอในเกม';
  }

  @override
  String get gsTapTrue => 'ทีนี้แตะคำตอบที่ตรงกับคุณ';

  @override
  String get gsWriteQ => 'เขียนคำถาม';

  @override
  String get gsFillAll => 'กรอกทุกตัวเลือก';

  @override
  String get gsTapAnswer => 'แตะคำตอบที่ตรงกับคุณ';

  @override
  String get gsDelete => 'ลบคำถามนี้ไหม';

  @override
  String get gsDeleteBody => 'จะไม่ขึ้นในเกมอีก';

  @override
  String get gsEdit => 'แก้ไขคำถาม';

  @override
  String get gsIdea => 'อยากได้ไอเดียไหม แตะสักอัน';

  @override
  String get gsQuestion => 'คำถาม';

  @override
  String get gsOptions => 'ตัวเลือก · แตะข้อที่ตรงกับคุณ';

  @override
  String gsHasToGuess(String name) {
    return '$name ต้องทายข้อนี้';
  }

  @override
  String get gsAddOption => 'เพิ่มตัวเลือก';

  @override
  String get gsAdd => 'เพิ่มคำถาม';

  @override
  String get gsPickDay => 'เลือกอย่างน้อยหนึ่งวัน';

  @override
  String gsWillArrive(String days, String time) {
    return 'เกมจะมา$days เวลา $time';
  }

  @override
  String get gsOff => 'ปิดตารางเวลาแล้ว';

  @override
  String get gsTitle => 'ตารางเกม';

  @override
  String get gsAuto => 'ส่งเกมอัตโนมัติ';

  @override
  String gsTurns(String name) {
    return 'ผลัดกัน: เรื่องคุณ แล้วก็เรื่อง $name';
  }

  @override
  String get gsDays => 'วัน';

  @override
  String get gsEveryDay => 'ทุกวัน';

  @override
  String get gsTime => 'เวลา';

  @override
  String get commonChange => 'เปลี่ยน';

  @override
  String get gsQuestions => 'คำถาม';

  @override
  String get gs5short => '5 จาก 100 คำถามของเรา';

  @override
  String get gsEach => 'คำถามของแต่ละคนเอง (ของเราถ้าเขายังไม่มี)';

  @override
  String get gs2their => 'ของเขาเอง 2 + ของเรา 3';

  @override
  String get gsWaits => 'เกมใหม่จะรอจนเกมก่อนจบ';

  @override
  String get gsMyAnswer => 'นี่คือคำตอบของฉัน';

  @override
  String gsOption(String num) {
    return 'ตัวเลือก $num';
  }

  @override
  String get gsRemoveOption => 'เอาตัวเลือกออก';

  @override
  String get missTitle => 'มาตรวัดความคิดถึง';

  @override
  String get missPast => 'วันที่ผ่านมา';

  @override
  String missHow(String name) {
    return 'วันนี้คุณคิดถึง $name แค่ไหน';
  }

  @override
  String missAlready(String name) {
    return '$name ตอบแล้ว 👀 ถึงตาคุณ!';
  }

  @override
  String missSecret(String name) {
    return 'คำตอบของคุณเป็นความลับจนกว่า $name จะตอบด้วย';
  }

  @override
  String get missLock => 'ล็อกคำตอบของฉัน';

  @override
  String missLocked(String num, String emoji) {
    return 'ล็อกแล้ว: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'กำลังรอ $name ตอบ ทั้งคู่จะเห็นผลพร้อมกัน';
  }

  @override
  String missSync(String emoji) {
    return 'ใจตรงกันเป๊ะ $emoji คิดถึงกันเท่ากันเลย';
  }

  @override
  String missWin(String name) {
    return 'รอบนี้คุณชนะ — คุณคิดถึง $name มากกว่า 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'วันนี้ $name คิดถึงคุณมากกว่า 🥺';
  }

  @override
  String get missIn => 'ผลออกแล้ว!';

  @override
  String get missTomorrow => 'กลับมาเล่นรอบใหม่พรุ่งนี้นะ';

  @override
  String missPillYou(String num, String emoji) {
    return 'คุณ $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'ปีที่ $num';
  }

  @override
  String qDay(String num) {
    return 'วันที่ $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'วันที่ $num จาก $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'ปีที่ $num · วันที่ $num2 จาก $total';
  }

  @override
  String qCount(String num) {
    return '$num คำถาม';
  }

  @override
  String get qUpdated => 'อัปเดตคำตอบแล้ว';

  @override
  String qShare(String emoji, String link) {
    return 'คำถามประจำวันของเราบน Duosy $emoji\nแอปสำหรับคู่รักและเพื่อนสนิท: คำถามใหม่ทุกวัน และเห็นคำตอบของกันเมื่อตอบครบทั้งคู่ ลองกับคนของคุณสิ: $link';
  }

  @override
  String get qChangePack => 'เปลี่ยนชุดคำถาม';

  @override
  String get qStillOpen => 'ค้างจากเมื่อวาน';

  @override
  String get qOfDay => 'คำถามประจำวัน';

  @override
  String qEarlier(String name) {
    return '$name ตอบข้อนี้ไว้ก่อนแล้ว — ตอบเพื่อปลดล็อก';
  }

  @override
  String qAnswered(String name) {
    return '$name ตอบแล้ว — ตอบเพื่อปลดล็อก';
  }

  @override
  String get qHint => 'คำตอบของคุณ… จะเฉลยเมื่อตอบครบทั้งคู่';

  @override
  String get qUpdate => 'อัปเดตคำตอบของฉัน';

  @override
  String get qEditMine => 'แก้ไขคำตอบของฉัน';

  @override
  String qNudge(String name) {
    return 'สะกิด $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'สะกิด $name แล้ว $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'รีแอ็ก $emoji แล้ว';
  }

  @override
  String get qShareCard => 'แชร์การ์ดนี้';

  @override
  String get qStayOpen => 'คำถามที่ยังไม่ตอบจะเปิดไว้อีกสองสามวัน';

  @override
  String get qArrives => 'คำถามใหม่มาทุกเช้า';

  @override
  String qReact(String emoji) {
    return 'รีแอ็ก $emoji';
  }

  @override
  String get qNoPast => 'ยังไม่มีคำถามที่ผ่านมา';

  @override
  String get qNoPastBody => 'ตอบด้วยกันทุกวันเพื่อสะสมคอลเลกชัน';

  @override
  String get q18 => 'คุณอายุ 18 ปีขึ้นไปไหม';

  @override
  String get q18Body => 'ชุดแซ่บมีคำถามสำหรับผู้ใหญ่';

  @override
  String get q18Ok => 'ฉันอายุ 18+';

  @override
  String qConfirmToo(String name) {
    return '$name ก็ต้องยืนยันด้วย';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack เป็นชุดสำหรับผู้ใหญ่ ทั้งสองคนจึงต้องยืนยันว่าอายุ 18+ เราจะขอให้ $name เลือกด้วย';
  }

  @override
  String qAsk(String name) {
    return 'ขอ $name';
  }

  @override
  String qAskedNow(String name) {
    return 'ขอ $name แล้ว 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name ยืนยันแล้ว เลือก$packอีกครั้ง';
  }

  @override
  String qNight(String name) {
    return 'ตอนนี้ที่นั่นเป็นกลางคืนของ $name ลองใหม่ตอนเช้าของเขา';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'วันนี้คุณขอ $name ไปแล้ว';
  }

  @override
  String qPackNext(String pack) {
    return '$packจะเริ่มในคำถามถัดไป';
  }

  @override
  String qPackOn(String pack) {
    return 'เลือกชุด$packแล้ว';
  }

  @override
  String get qPacks => 'ชุดคำถาม';

  @override
  String get qPacksBody => 'คุณสองคนจะได้คำถามแบบไหน';

  @override
  String get gnTitle => 'ฝันดี';

  @override
  String get gnSweet => 'ฝันดีนะทั้งสองคน 💫';

  @override
  String get gnTime => 'ได้เวลาบอกฝันดี';

  @override
  String get gnBoth => 'คืนนี้คุณทั้งคู่บอกฝันดีแล้ว';

  @override
  String gnShare(String name) {
    return 'แบ่งปันช่วงที่ดีที่สุดของวันกับ $name';
  }

  @override
  String get gnEarly => 'พิธีนี้มีไว้สำหรับตอนเย็น แต่จะบอกฝันดีก่อนก็ได้';

  @override
  String gnNotYet(String name) {
    return '$name ยังไม่ได้บอกฝันดี';
  }

  @override
  String gnWaiting(String name) {
    return 'กำลังรอคำบอกฝันดีของ $name…';
  }

  @override
  String get gnPast => 'คืนที่ผ่านมา';

  @override
  String get gnP1 => 'ฝันหวานนะ 💤';

  @override
  String get gnP2 => 'ฝันดีนะเพื่อน 🌙';

  @override
  String get gnP3 => 'ฝันดี รักเธอนะ 🌙';

  @override
  String get gnP4 => 'รอพรุ่งนี้แทบไม่ไหว ✨';

  @override
  String get gnP5 => 'หลับสบายนะ 🧸';

  @override
  String get gnMic => 'อนุญาตไมโครโฟนเพื่ออัดข้อความเสียง';

  @override
  String get gnNoRecord => 'เริ่มอัดเสียงไม่ได้';

  @override
  String get gnSent => 'ส่งคำบอกฝันดีแล้ว 🌙';

  @override
  String get gnYours => 'คำบอกฝันดีของคุณ';

  @override
  String gnFor(String name) {
    return 'ข้อความบอกฝันดีถึง $name';
  }

  @override
  String get gnBest => 'ช่วงเวลาที่ดีที่สุดของวัน';

  @override
  String get gnSmile => 'สิ่งที่ทำให้คุณยิ้มวันนี้';

  @override
  String get gnRemoveVoice => 'เอาข้อความเสียงออก';

  @override
  String get gnVoice => 'ข้อความเสียง';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'แนบกอดไปด้วย $emoji',
      'other': 'แนบจูบไปด้วย $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'เพิ่มกอดก่อนนอน',
      'other': 'เพิ่มจูบก่อนนอน',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'บอกฝันดี';

  @override
  String get gnBestMoment => '✨ ช่วงเวลาที่ดีที่สุด';

  @override
  String get rsByYou => 'ที่คุณเขียน';

  @override
  String get rsNone => 'ยังไม่มีเหตุผล';

  @override
  String rsNoneBody(String name) {
    return 'เมื่อ $name เขียนเหตุผลให้คุณ จะเปิดที่นี่วันละหนึ่งข้อ';
  }

  @override
  String get rsSoFar => 'เหตุผลของคุณจนถึงตอนนี้';

  @override
  String rsOf(String num, String total) {
    return '$num จาก $total เหตุผล';
  }

  @override
  String rsMore(String name) {
    return '$name ยังมีให้เขียนอีก ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return 'รออยู่ $num · ถัดไป $when';
  }

  @override
  String rsHere(String num) {
    return 'เหตุผลที่ $num มาแล้ว!';
  }

  @override
  String get rsTap => 'แตะเพื่อเปิด';

  @override
  String get rsI1 => 'วิธีที่เธอ…';

  @override
  String get rsI2 => 'เธอมักจะ…';

  @override
  String get rsI3 => 'ฉันชอบเวลาที่เธอ…';

  @override
  String get rsI4 => 'เธอทำให้ฉันรู้สึก…';

  @override
  String get rsI5 => 'ไม่มีใครอื่นทำได้…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when ถึง $name $emoji';
  }

  @override
  String get rsFirst => 'เขียนเหตุผลแรกของคุณ';

  @override
  String rsFirstBody(String name) {
    return 'เพิ่มกี่ข้อก็ได้ สูงสุด 100 $name จะได้ทุกเช้า วันละหนึ่งข้อ';
  }

  @override
  String get rsAdd => 'เพิ่มเหตุผล';

  @override
  String get rsDelete => 'ลบเหตุผลนี้ไหม';

  @override
  String rsDeleteBody(String name) {
    return '$name จะไม่ได้รับ';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return 'เขียนแล้ว $num จาก $total · $name อ่านแล้ว $num2';
  }

  @override
  String rsRead(String name) {
    return '$name อ่านแล้ว ✓';
  }

  @override
  String get rsDelivered => 'ส่งถึงแล้ว ยังไม่ได้อ่าน';

  @override
  String rsNumber(String num) {
    return 'เหตุผลที่ $num';
  }

  @override
  String get rsWhy => 'ทำไมเขาถึงพิเศษ';

  @override
  String get rsAddBtn => 'เพิ่มเหตุผล';

  @override
  String shFor(String name) {
    return 'ถึง $name';
  }

  @override
  String shMade(String name) {
    return '$name ทำให้คุณ';
  }

  @override
  String shBestie(String name) {
    return 'ถึง $name เพื่อนซี้ของฉัน';
  }

  @override
  String shWithLove(String name) {
    return 'ถึง $name ด้วยรัก';
  }

  @override
  String shNotBuilt(String name) {
    return '$name ยังไม่ได้สร้างมุมของคุณ';
  }

  @override
  String get shBuildHint => 'ลองสร้างให้เขาก่อน เผื่อเขาจะรู้ตัว 😉';

  @override
  String get shBuild => 'สร้างมุมของเขา';

  @override
  String get shFavTitle => 'สิ่งโปรด';

  @override
  String get shFavSub => 'เรื่องอะไรเกี่ยวกับเขา';

  @override
  String shFav(String thing) {
    return '$thingโปรด';
  }

  @override
  String shTheirFav(String thing) {
    return '$thingโปรดของเขา';
  }

  @override
  String get shWriteHere => 'เขียนที่นี่';

  @override
  String get shMessage => 'ข้อความถึงเขา';

  @override
  String get shHeart => 'อะไรสักอย่างจากใจ';

  @override
  String get shName => 'ตั้งชื่อมุมของคุณ';

  @override
  String get shRemovePhoto => 'เอารูปนี้ออกไหม';

  @override
  String get shLeaves => 'จะออกจากมุมนี้';

  @override
  String get commonRemove => 'เอาออก';

  @override
  String get commonPhotos => 'รูป';

  @override
  String shAddUpTo(String num) {
    return 'เพิ่มรูปของเขาได้ถึง $num รูป';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num จาก $total รูป';
  }

  @override
  String get shFavs => 'สิ่งโปรดต่าง ๆ';

  @override
  String get shFavsBody => 'เพลงโปรด อาหารโปรด ที่โปรด…';

  @override
  String get shMessages => 'ข้อความ';

  @override
  String get shMessagesBody => 'ฝากข้อความเล็ก ๆ ไว้อ่านเมื่อไรก็ได้';

  @override
  String get shMemories => 'ความทรงจำร่วมกัน';

  @override
  String get shMemoriesBody => 'ปักหมุดความทรงจำโปรดที่ส่งให้กัน';

  @override
  String get shLongPress =>
      'กดค้างที่อะไรก็ได้เพื่อเอาออก คนของคุณเห็นมุมนี้ในแท็บ “จากคุณ” ของเขา';

  @override
  String get shNoPhotos => 'ยังไม่มีรูป';

  @override
  String get shNoMessages => 'ยังไม่มีข้อความ';

  @override
  String get shNoPinned => 'ยังไม่ได้ปักหมุดความทรงจำ';

  @override
  String get commonRename => 'เปลี่ยนชื่อ';

  @override
  String shTheme(String name) {
    return 'ธีม $name';
  }

  @override
  String get shPin => 'ปักหมุดความทรงจำ';

  @override
  String get shPinBody => 'เลือกสักอันที่ส่งให้กัน';

  @override
  String get shNoMemories => 'ยังไม่มีความทรงจำ';

  @override
  String get inOnDuosy => 'บน Duosy';

  @override
  String get inTogether => 'ด้วยกัน';

  @override
  String get inFriendship => 'แห่งมิตรภาพ';

  @override
  String get tallyTogether => 'ด้วยกัน';

  @override
  String get tallyFriends => 'ที่เป็นเพื่อนกัน';

  @override
  String get inWeeks => 'เวลาด้วยกัน ทีละสัปดาห์';

  @override
  String get inWho => 'ใครทำอะไร';

  @override
  String get inMood => 'อารมณ์ 2 สัปดาห์ล่าสุด';

  @override
  String get inNumbers => 'ในตัวเลข';

  @override
  String get inMoments => 'ช่วงเวลาน่าจดจำ';

  @override
  String inStreak(String num, String num2) {
    return 'สตรีค $num วัน · ดีที่สุด $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แตะหัวใจ $countString ครั้ง',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แตะรัก $countString ครั้ง',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'เชื่อมต่อกันบน Duosy';

  @override
  String get inFirstPhoto => 'รูปแรก';

  @override
  String get inSendOne => 'ส่งสักรูป!';

  @override
  String get in7 => 'สตรีค 7 วัน';

  @override
  String get in30 => 'สตรีค 30 วัน';

  @override
  String get in100 => 'สตรีค 100 วัน';

  @override
  String get inYear => 'ครบหนึ่งปี';

  @override
  String get inBloom => 'บานเต็มที่!';

  @override
  String get in100Mem => 'ความทรงจำร่วมกัน 100 อย่าง';

  @override
  String get inFirstHang => 'ไปเที่ยวครั้งแรกตามแผนสำเร็จ';

  @override
  String get inFirstDate => 'เดตแรกตามแผนสำเร็จ';

  @override
  String get inPlanOne => 'วางแผนสักครั้ง';

  @override
  String get inFirstLetter => 'เปิดจดหมายฉบับแรก';

  @override
  String get inWriteOne => 'เขียนสักฉบับ';

  @override
  String get in25 => 'เปิดเหตุผลแล้ว 25 ข้อ';

  @override
  String get in50 => 'คำถามประจำวัน 50 ข้อ';

  @override
  String inReached(String num, String total) {
    return 'ถึงแล้ว $num จาก $total';
  }

  @override
  String get inOffline =>
      'ส่วนนี้ต้องใช้อินเทอร์เน็ต ตรวจการเชื่อมต่อแล้วแตะเพื่อลองอีกครั้ง';

  @override
  String get inCounting => 'กำลังนับ';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'แชร์กัน $countString อย่างใน 8 สัปดาห์',
      one: 'แชร์กัน $countString อย่างใน 8 สัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'รูป โน้ต ข้อความ จดหมาย คำบอกฝันดี และงานที่เสร็จ',
      'other': 'รูป โน้ต ข้อความ จดหมายรัก คำบอกฝันดี และงานที่เสร็จ',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'รูปและโน้ต';

  @override
  String get inW2 => 'ข้อความแชต';

  @override
  String get inW3 => 'เหตุผล จดหมาย และเซอร์ไพรส์';

  @override
  String get inW4 => 'คำบอกฝันดี';

  @override
  String get inW5 => 'งานที่เสร็จ';

  @override
  String get inWNone => 'เริ่มแชร์แล้วคุณจะเห็นว่าใครทำอะไรที่นี่';

  @override
  String get inMoodNone => 'ตั้งอารมณ์ทุกวันแล้วแนวโน้มจะแสดงที่นี่ 😊';

  @override
  String inCommonYou(String mood) {
    return 'อารมณ์ที่พบบ่อยของคุณ: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'อารมณ์ที่พบบ่อยของ $name: $mood';
  }

  @override
  String get inN1 => 'รูป โน้ต และภาพวาด';

  @override
  String get inN2 => 'แตะหัวใจ';

  @override
  String get inN3 => 'แตะรัก';

  @override
  String get inN4 => 'คำถามที่ตอบด้วยกัน';

  @override
  String get inN5 => 'คะแนนควิซเฉลี่ย';

  @override
  String inN6(String name) {
    return 'มาตรวัดความคิดถึง (คุณ · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · เฉลี่ย $avg ❤️';
  }

  @override
  String get inN7 => 'คืนที่บอกฝันดีทั้งคู่';

  @override
  String get inN8 => 'เหตุผล จดหมาย และเซอร์ไพรส์';

  @override
  String get inMomentsNone =>
      'รีแอ็กรูปและเพิ่มช่วงเวลาลงไทม์ไลน์เพื่อดูที่นี่';

  @override
  String get clSpeaker => 'ลำโพง';

  @override
  String get clPhone => 'โทรศัพท์';

  @override
  String get clHeadphones => 'หูฟัง';

  @override
  String clBusy(String name) {
    return '$name ไม่ว่าง';
  }

  @override
  String clLeft(String time) {
    return 'วันนี้เหลือ $time';
  }

  @override
  String get clGoChat => 'ไปที่แชต (สายยังดำเนินต่อ)';

  @override
  String clOffline(String name) {
    return 'โทรศัพท์ของ $name อาจออฟไลน์อยู่';
  }

  @override
  String clMuted(String name) {
    return '$name ปิดเสียงอยู่';
  }

  @override
  String get clWeakYou => 'การเชื่อมต่อของคุณอ่อน';

  @override
  String clWeak(String name) {
    return 'การเชื่อมต่อของ $name อ่อน';
  }

  @override
  String get clSettings => 'เปิดการตั้งค่า';

  @override
  String get clPath => 'สิทธิ์ › ไมโครโฟน › อนุญาต';

  @override
  String get clUnmute => 'เปิดเสียง';

  @override
  String get clMute => 'ปิดเสียง';

  @override
  String get clEnd => 'วางสาย';

  @override
  String get haOff =>
      'การแจ้งเตือนของ Duosy ปิดอยู่ สายจึงดังไม่ได้ เปิดเพื่อให้สายเด้งขึ้นบนสุด';

  @override
  String get haFull =>
      'Android ต้องให้คุณยินยอมก่อนจึงจะแสดงสายบนสุดของหน้าจอและบนหน้าจอล็อก เปิด “อนุญาตการแจ้งเตือนแบบเต็มหน้าจอ” ให้ Duosy';

  @override
  String get haQuiet =>
      'สายถูกตั้งให้มาแบบเงียบ ใน “สายเรียกเข้า” ให้เปิดป๊อปอัป (หรือตั้งเป็นเร่งด่วน)';

  @override
  String get haFloat =>
      'ในเครื่องนี้แอปใหม่เด้งขึ้นไม่ได้จนกว่าคุณจะอนุญาต ใน “สายเรียกเข้า” ให้เปิด “การแจ้งเตือนแบบลอย” / “แบนเนอร์” (และหน้าจอล็อก) เพื่อให้สายแสดงบนสุด';

  @override
  String get haFine =>
      'สายควรเด้งขึ้นบนสุดอยู่แล้ว ถ้าไม่เด้ง ให้ดู “สายเรียกเข้า” ในการตั้งค่าการแจ้งเตือนของ Duosy';

  @override
  String get haTitle => 'ให้สายเด้งขึ้นมา';

  @override
  String get haHint => 'เปิด การตั้งค่า › การแจ้งเตือน › Duosy › สายเรียกเข้า';

  @override
  String ocSemantics(String name, String status) {
    return 'สายกับ $name, $status แตะเพื่อกลับไปที่สาย';
  }

  @override
  String get ocTap => 'แตะเพื่อกลับ';

  @override
  String get pwCalls => 'โทรได้วันละ 1 ชั่วโมง';

  @override
  String get pwPhotos => 'รูป โน้ต และภาพวาดไม่จำกัด';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'ทุกชุดคำถาม — คุยลึก ๆ รักทางไกล แซ่บ',
      'other': 'ทุกชุดคำถาม — คุยลึก ๆ อยู่ไกลกัน',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'นับถอยหลังไม่จำกัด';

  @override
  String get pwMemories => 'ทุกความทรงจำ ตลอดไป';

  @override
  String get pwThemes => 'ทุกธีมวิดเจ็ตและชุดสติกเกอร์';

  @override
  String get pwFreezes => 'แช่แข็งสตรีคเดือนละ 3 ครั้ง';

  @override
  String get pwH1 => 'ได้ยินเสียงกันทุกวัน';

  @override
  String get pwH2 => 'ให้ความรักไหลต่อไป';

  @override
  String get pwH3 => 'นับถอยหลังสู่ทุกเรื่อง';

  @override
  String get pwH4 => 'เก็บทุกความทรงจำ';

  @override
  String get pwH5 => 'ปลดล็อกทุกชุดคำถาม';

  @override
  String get pwH6 => 'ทำวิดเจ็ตให้เป็นตัวคุณ';

  @override
  String pwWelcome(String name) {
    return 'ยินดีต้อนรับสู่ Duosy Plus ✨ — $name ก็ได้ด้วย';
  }

  @override
  String pwOne(String name) {
    return 'แพ็กเกจเดียวสำหรับทั้งคุณและ $name';
  }

  @override
  String get pwYearly => 'รายปี';

  @override
  String get pwPerYear => '/ ปี';

  @override
  String pwNote(String price) {
    return '$price / เดือน · ประหยัด 50%';
  }

  @override
  String get pwBest => 'คุ้มที่สุด';

  @override
  String get pwMonthly => 'รายเดือน';

  @override
  String get pwPerMonth => '/ เดือน';

  @override
  String get pwCancel => 'ยกเลิกได้ทุกเมื่อ';

  @override
  String pwHave(String name, String emoji) {
    return 'คุณกับ $name มี Duosy Plus แล้ว $emoji';
  }

  @override
  String get pwManage => 'จัดการแพ็กเกจ';

  @override
  String get pwDemoTurnOff => 'เดโม: ปิด Plus';

  @override
  String get pwSubscribe => 'สมัคร';

  @override
  String pwPriceYear(String price) {
    return '$price/ปี ยกเลิกได้ทุกเมื่อใน Google Play';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/เดือน ยกเลิกได้ทุกเมื่อใน Google Play';
  }

  @override
  String get pwRestoring => 'กำลังกู้คืนการซื้อ…';

  @override
  String get pwRestore => 'กู้คืนการซื้อ';

  @override
  String get pwOn => 'Plus เปิดอยู่';

  @override
  String get lkOffPin => 'ใส่ PIN เพื่อปิดการล็อก';

  @override
  String get lkOff => 'การล็อกแอปปิดอยู่';

  @override
  String get lkOn => 'การล็อกแอปเปิดอยู่';

  @override
  String get lkNow => 'ใส่ PIN ปัจจุบัน';

  @override
  String get lkChanged => 'เปลี่ยน PIN แล้ว';

  @override
  String get lkTitle => 'ล็อกแอป';

  @override
  String get lkLock => 'ล็อก Duosy';

  @override
  String get lkAsk => 'ถาม PIN เมื่อเปิดในเครื่องนี้';

  @override
  String get lkFinger => 'ลายนิ้วมือหรือใบหน้า';

  @override
  String get lkQuicker => 'เร็วกว่า PIN ซึ่งยังใช้ได้อยู่';

  @override
  String get lkChange => 'เปลี่ยน PIN';

  @override
  String get lkAgain => 'ถามอีกครั้งหลังออกไป';

  @override
  String get lkRight => 'ทันที';

  @override
  String get lkWidgets =>
      'วิดเจ็ตและการแจ้งเตือนยังแสดงบนหน้าจอหลักและหน้าจอล็อก ลืม PIN ใช่ไหม เข้าสู่ระบบใหม่จะปิดการล็อก';

  @override
  String lkTooMany(String time) {
    return 'ลองหลายครั้งเกินไป ลองใหม่ใน $time';
  }

  @override
  String get lkWrong => 'PIN ไม่ถูกต้อง';

  @override
  String get lkChoose => 'เลือก PIN';

  @override
  String get lkOnce => 'พิมพ์อีกครั้ง';

  @override
  String get lk4 => 'ตัวเลข 4 หลักที่คุณจำได้';

  @override
  String get lkSure => 'เพื่อให้แน่ใจว่าถูก';

  @override
  String get lkNoMatch => 'ไม่ตรงกัน เลือก PIN ใหม่';

  @override
  String get lkOpen => 'เปิด Duosy';

  @override
  String get lkLocked => 'Duosy ล็อกอยู่';

  @override
  String get lkEnter => 'ใส่ PIN ของคุณ';

  @override
  String get lkForgot => 'ลืม PIN ใช่ไหม';

  @override
  String get lkForgotYour => 'ลืม PIN ใช่ไหม';

  @override
  String get lkForgotBody =>
      'ออกจากระบบ แล้วเข้าสู่ระบบอีกครั้งด้วยบัญชีของคุณ การล็อกจะปิด และไม่มีอะไรที่แชร์ไว้หายไป';

  @override
  String lkTyped(String num, String total) {
    return 'พิมพ์แล้ว $num จาก $total หลัก';
  }

  @override
  String get lkUseFinger => 'ใช้ลายนิ้วมือหรือใบหน้า';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString วินาที',
      one: '$countString วินาที',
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
      other: '$countString นาที',
      one: '$countString นาที',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'วันที่ 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วัน$what',
      one: 'วัน$what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'ต้นไม้ในระยะ $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'ต้นไม้ในระยะ $num กำลังเหี่ยว';
  }

  @override
  String get relToCouple => 'เปลี่ยนเป็นคู่รักไหม';

  @override
  String get relToFriends => 'เปลี่ยนเป็นเพื่อนสนิทไหม';

  @override
  String relSwitchBody(String name) {
    return 'จะเปลี่ยนสำหรับทั้งสองคน: สี ชุดคำถาม และวิธีที่แอปพูดถึงคุณสองคน $name ก็จะเห็นการเปลี่ยนด้วย';
  }

  @override
  String get relSwitch => 'เปลี่ยน';

  @override
  String get relNowCouple => 'ตอนนี้คุณเป็นคู่รักกันแล้ว 💑';

  @override
  String get relNowFriends => 'ตอนนี้คุณเป็นเพื่อนสนิทกันแล้ว 👯';

  @override
  String get relTogetherSince => 'คบกันตั้งแต่';

  @override
  String get relFriendsSince => 'เป็นเพื่อนกันตั้งแต่';

  @override
  String get relDateSaved => 'บันทึกวันที่แล้ว';

  @override
  String get relAnniversary => 'วันครบรอบของเรา';

  @override
  String get relFriendiversary => 'วันครบรอบมิตรภาพของเรา';

  @override
  String get relAdded => 'เพิ่มในการนับถอยหลังแล้ว 📅';

  @override
  String get relTitle => 'ความสัมพันธ์';

  @override
  String relYouAnd(String name) {
    return 'คุณกับ $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'คบกันตั้งแต่วันนี้',
      'other': 'เป็นเพื่อนกันตั้งแต่วันนี้',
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
      other: 'คบกันมา $countString วัน',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เป็นเพื่อนกันมา $countString วัน',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'เชื่อมต่อเมื่อ $date';
  }

  @override
  String get relType => 'ประเภทความสัมพันธ์';

  @override
  String get relCouple => 'คู่รัก';

  @override
  String get relBestFriends => 'เพื่อนสนิท';

  @override
  String relShared(String name) {
    return 'ใช้ร่วมกับ $name กำหนดสี ชุดคำถาม และวิธีที่ Duosy พูดถึงคุณสองคน';
  }

  @override
  String relIsMy(String name) {
    return '$name คือ…ของฉัน';
  }

  @override
  String relNotPicked(String name) {
    return '$name ยังไม่ได้เลือกว่าคุณเป็นอะไรกับเขา';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name เรียกคุณว่า$labelของเขา $emoji';
  }

  @override
  String get relNickname => 'ชื่อเล่น';

  @override
  String get relTheirNick => 'ชื่อเล่นของเขา';

  @override
  String get relRemoveNick => 'เอาชื่อเล่นออก';

  @override
  String get relNickRemoved => 'เอาชื่อเล่นออกแล้ว';

  @override
  String get relNickSaved => 'บันทึกชื่อเล่นแล้ว';

  @override
  String get relSaveNick => 'บันทึกชื่อเล่น';

  @override
  String get relOnlyYou =>
      'มีแค่คุณที่เห็น จะใช้แทนชื่อของเขาในแอปและบนวิดเจ็ตของคุณ';

  @override
  String get relAddDate => 'เพิ่มวันที่เริ่มคบกัน';

  @override
  String get relRemoveDate => 'เอาวันที่ออก';

  @override
  String get relDateRemoved => 'เอาวันที่ออกแล้ว';

  @override
  String get relCountAnn => 'นับถอยหลังสู่วันครบรอบของเรา';

  @override
  String get relCountFr => 'นับถอยหลังสู่วันครบรอบมิตรภาพ';

  @override
  String relConnectedOn(String date) {
    return 'เชื่อมต่อใน Duosy เมื่อ $date';
  }

  @override
  String get relConnection => 'การเชื่อมต่อ';

  @override
  String relUnpairQ(String name) {
    return 'เลิกจับคู่กับ $name ไหม';
  }

  @override
  String relUnpairBody(String name) {
    return 'ความทรงจำ คำถาม การนับถอยหลัง และต้นไม้ของทั้งคู่จะถูกลบหลัง 7 วัน ก่อนถึงตอนนั้นทั้งสองคนยังส่งออกได้ หรือจับคู่กันใหม่เพื่อเก็บทุกอย่างไว้ $name จะได้รับแจ้ง';
  }

  @override
  String get relUnpair => 'เลิกจับคู่';

  @override
  String relUnpairFrom(String name) {
    return 'เลิกจับคู่กับ $name';
  }

  @override
  String get relUnpairWhat =>
      'ลบความทรงจำ คำถาม การนับถอยหลัง และต้นไม้ของทั้งคู่';

  @override
  String get ppProfile => 'โปรไฟล์';

  @override
  String get ppNot => 'ยังไม่ได้เชื่อมต่อ';

  @override
  String get ppNotBody => 'เชื่อมต่อกับคนของคุณเพื่อดูโปรไฟล์ของเขา';

  @override
  String get ppPhoto => 'รูปโปรไฟล์';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji $labelของคุณ';
  }

  @override
  String ppCallsYou(String label) {
    return 'เรียกคุณว่า$labelของเขา';
  }

  @override
  String get ppCoupleChip => '💞 คู่รัก';

  @override
  String get ppFriendsChip => '✨ เพื่อนสนิท';

  @override
  String get ppMessage => 'ข้อความ';

  @override
  String get ppCall => 'โทร';

  @override
  String get ppSnap => 'ส่งสแนป';

  @override
  String get ppLove => 'ส่งความรัก';

  @override
  String ppHow(String name) {
    return '$name เป็นอย่างไรบ้าง';
  }

  @override
  String get ppNoMood => 'วันนี้ยังไม่มีอารมณ์';

  @override
  String get ppNotSet => 'ยังไม่ได้ตั้ง';

  @override
  String ppSet(String when) {
    return 'ตั้งเมื่อ $when';
  }

  @override
  String get ppYouTwo => 'คุณสองคน';

  @override
  String ppSince(String date) {
    return 'ตั้งแต่ $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'สตรีค $num วัน · ดีที่สุด $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'สตรีค $num วัน · ดีที่สุดเท่าที่เคยมี';
  }

  @override
  String ppLast(String date) {
    return 'เจอกันครั้งล่าสุด $date';
  }

  @override
  String get ppNick => 'ชื่อเล่นและคำที่ใช้เรียกกัน';

  @override
  String get ppInSettings => 'ในการตั้งค่าความสัมพันธ์';

  @override
  String get ppSameTime => 'เวลาเดียวกับคุณ';

  @override
  String ppH(String num) {
    return '$num ชม.';
  }

  @override
  String ppMin(String num) {
    return '$num นาที';
  }

  @override
  String ppAhead(String span) {
    return 'เร็วกว่าคุณ $span';
  }

  @override
  String ppBehind(String span) {
    return 'ช้ากว่าคุณ $span';
  }

  @override
  String ppIts(String time) {
    return 'ที่นั่นตอนนี้ $time';
  }

  @override
  String ppStatus(String when) {
    return 'สถานะ · $when';
  }

  @override
  String mdSee(String name) {
    return 'ตอนนี้ $name เห็นแล้ว';
  }

  @override
  String get mdTitle => 'อารมณ์และสถานะ';

  @override
  String mdTheirs(String name, String mood) {
    return 'อารมณ์ของ $name: $mood';
  }

  @override
  String get mdHow => 'คุณรู้สึกอย่างไร';

  @override
  String get mdStatus => 'สถานะ';

  @override
  String get mdUpTo => 'กำลังทำอะไรอยู่';

  @override
  String get commonClear => 'ล้าง';

  @override
  String mdShare(String name) {
    return 'แชร์กับ $name';
  }

  @override
  String get alWhen => 'เจอกันครั้งล่าสุดเมื่อไร';

  @override
  String alSaved(String emoji) {
    return 'บันทึกแล้ว $emoji';
  }

  @override
  String alTell(String name) {
    return 'บอก Duosy ว่าคุณเจอ $name ครั้งล่าสุดเมื่อไร แล้ววิดเจ็ตจะนับเวลาให้';
  }

  @override
  String alLast(String when) {
    return 'เจอกันล่าสุด $when';
  }

  @override
  String alNow(String emoji) {
    return 'ตอนนี้เราอยู่ด้วยกัน $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'ใช้ทุกนาทีให้คุ้มนะ $emoji';
  }

  @override
  String get alPick => 'เลือกว่าเจอกันล่าสุดเมื่อไร';

  @override
  String get alShows => 'สิ่งที่แสดง';

  @override
  String get alS1 => 'รูปความทรงจำใหม่ทุกวัน จากที่คุณสองคนเก็บไว้';

  @override
  String alS2(String name) {
    return 'ประโยคหวาน ๆ ประจำวัน หรือข้อความแตะเดียวล่าสุดของ $name';
  }

  @override
  String get alS3 => 'นานแค่ไหนแล้วตั้งแต่เจอกันครั้งล่าสุด';

  @override
  String get wdAdd => 'เพิ่มไปที่หน้าจอหลัก';

  @override
  String get alPath => 'กดหน้าจอหลักค้างไว้ → วิดเจ็ต → Duosy → อยู่กับฉันเสมอ';

  @override
  String alChip(String emoji) {
    return '$emoji อยู่กับฉันเสมอ';
  }

  @override
  String get asNever => 'เจอกันล่าสุดเมื่อไร';

  @override
  String asNow(String emoji) {
    return 'ตอนนี้อยู่ด้วยกัน $emoji';
  }

  @override
  String asHours(String num) {
    return 'เจอกันเมื่อ $num ชม.ก่อน';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString วันตั้งแต่เจอกัน',
      one: '$countString วันตั้งแต่เจอกัน',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title อยู่บนหน้าจอหลักแล้ว $emoji';
  }

  @override
  String get wdTheme => 'ธีม';

  @override
  String wdUnlock(String name) {
    return 'ปลดล็อก $name ด้วย Plus';
  }

  @override
  String get wdAd => 'ดูโฆษณาเพื่อลองใช้ 24 ชม.';

  @override
  String wdTrying(String name, String emoji) {
    return 'กำลังลองใช้ $name 24 ชั่วโมง $emoji';
  }

  @override
  String wdUse(String name) {
    return 'ใช้ $name กับวิดเจ็ตของฉัน';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'ตอนนี้วิดเจ็ตของคุณเป็น $name แล้ว $emoji';
  }

  @override
  String get wdHelp => 'ความช่วยเหลือวิดเจ็ต';

  @override
  String wdOnYour(String name) {
    return '$name บนหน้าจอหลักของคุณ';
  }

  @override
  String get wdTapSizes => 'แตะวิดเจ็ตเพื่อดูขนาด หรือ + เพื่อเพิ่ม';

  @override
  String get wdLatest => 'รูปล่าสุด';

  @override
  String get wdLove => 'รูปแห่งรัก';

  @override
  String wdLatestBody(String name) {
    return 'รูป โน้ต หรือภาพวาดล่าสุดของ $name';
  }

  @override
  String get wdCountdown => 'นับถอยหลัง';

  @override
  String get wdCountBody => 'อีกกี่วันจะได้อยู่ด้วยกัน';

  @override
  String get wdStreakPlant => 'ต้นไม้สตรีค';

  @override
  String get wdLovePlant => 'ต้นรัก';

  @override
  String get wdPlantBody => 'ต้นไม้และสตรีคของคุณสองคน';

  @override
  String get wdAlwaysBody => 'ความทรงจำ ประโยคหวาน ๆ เวลาที่ห่างกัน';

  @override
  String get wdAdded => 'เพิ่มแล้ว';

  @override
  String wdSizes(String num) {
    return '$num ขนาด';
  }

  @override
  String wdIsAdded(String title) {
    return 'เพิ่ม $title แล้ว';
  }

  @override
  String wdAddNamed(String title) {
    return 'เพิ่ม $title';
  }

  @override
  String wdWaiting(String name) {
    return 'รอรูปแรกจาก $name';
  }

  @override
  String get wdAddDate => 'เพิ่มวันที่';

  @override
  String get wdToday => 'วันนี้!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วันจะถึง $title',
      one: 'วันจะถึง $title',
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
      other: 'วัน',
      one: 'วัน',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 วันที่ 1';

  @override
  String get wdThinking => 'คิดถึงเธออยู่ 💭';

  @override
  String get wdNextUp => '🎉 ถัดไป';

  @override
  String get wdNextDate => '💕 เดตครั้งหน้า';

  @override
  String get wdOurStreak => '🌱 ต้นไม้สตรีคของเรา';

  @override
  String get wdOurLove => '🌱 ต้นรักของเรา';

  @override
  String get wdStartStreak => 'เริ่มสตรีควันนี้ 🌱';

  @override
  String get wdNeeds => 'ต้องการความรักหน่อย 💧';

  @override
  String get wdAtSize => 'เพิ่มในขนาดนี้แล้ว กดค้างที่นั่นเพื่อปรับขนาด';

  @override
  String wdAddedSize(String size) {
    return 'เพิ่มขนาด $size แล้ว กดค้างแล้วลากขอบ';
  }

  @override
  String get wdAnother => 'เพิ่มอีกอัน';

  @override
  String get wdHow => 'วิธีเพิ่ม';

  @override
  String wdDrop(String title) {
    return '“$title” ลงในที่';
  }

  @override
  String get wdSetMet => 'ตั้งว่าเจอกันล่าสุดเมื่อไร';

  @override
  String get ugTime => 'ได้เวลาอัปเดต';

  @override
  String get ugBody =>
      'Duosy เวอร์ชันนี้เก่าเกินกว่าจะซิงก์กับอีกคน อัปเดตเพื่อใช้ต่อ — ทุกอย่างที่แชร์ไว้ยังปลอดภัย';

  @override
  String get ugUpdate => 'อัปเดต Duosy';

  @override
  String get uiLoading => 'กำลังโหลด';

  @override
  String get uiOffline =>
      'ไม่มีอินเทอร์เน็ต · สิ่งที่ส่งจะออกไปเมื่อกลับมาออนไลน์';

  @override
  String get uiOnline => 'กลับมาออนไลน์แล้ว';

  @override
  String get uiHide => 'ซ่อนสิ่งนี้';

  @override
  String get uiNotNow => 'ไว้ทีหลัง';

  @override
  String uiOf(String num, String total) {
    return 'เสร็จ $num จาก $total';
  }

  @override
  String get wdOnHomeShort => 'บนหน้าจอหลักของคุณ';

  @override
  String get appTagline => 'แอปสำหรับคู่รักและเพื่อนซี้';

  @override
  String get ntPerson => 'คนของคุณ';

  @override
  String ntCallWith(String name) {
    return 'สายกับ $name';
  }

  @override
  String get ntMissedCall => 'สายที่ไม่ได้รับ';

  @override
  String get ntCallBack => 'โทรกลับ';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ข้อความใหม่',
      one: '$countString ข้อความใหม่',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'คนแอบปลื้ม 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name ส่งโน้ตให้คุณ',
      'doodle': '$name ส่งภาพวาดให้คุณ',
      'location': '$name ส่งตำแหน่งที่อยู่ให้คุณ',
      'other': '$name ส่งรูปให้คุณ',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'คนแอบปลื้มส่งโน้ตให้คุณ 🕵️',
      'doodle': 'คนแอบปลื้มส่งภาพวาดให้คุณ 🕵️',
      'location': 'คนแอบปลื้มส่งตำแหน่งที่อยู่ให้คุณ 🕵️',
      'other': 'คนแอบปลื้มส่งรูปให้คุณ 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'ตอนนี้อยู่บนหน้าจอหลักของคุณแล้ว';

  @override
  String get ntTapOneBack => 'แตะเพื่อส่งกลับไปบ้าง';

  @override
  String get ntTapBack => 'แตะกลับเพื่อให้เขารู้';

  @override
  String get ntRevealed => 'เฉลยคำตอบแล้ว! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'ดูว่า $name ตอบอะไรกับ “$question”';
  }

  @override
  String get ntMissRevealed => 'เฉลยมาตรวัดความคิดถึงแล้ว 🥺';

  @override
  String ntMissHow(String name) {
    return 'คุณคิดถึง $name แค่ไหน';
  }

  @override
  String get ntMissWho => 'ดูว่าใครคิดถึงใครมากกว่า';

  @override
  String ntMissAnswered(String name) {
    return '$name ตอบแล้ว ตอบเพื่อดูของเขา 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'เหตุผลใหม่จาก $name $emoji';
  }

  @override
  String get ntReasonReady => 'เหตุผลของวันนี้พร้อมแล้ว แตะเพื่ออ่าน';

  @override
  String ntLetter(String name, String emoji) {
    return 'จดหมายจาก $name เพิ่งเปิด $emoji';
  }

  @override
  String get ntRead => 'แตะเพื่ออ่าน';

  @override
  String ntSurprise(String name) {
    return '$name ส่งเซอร์ไพรส์มาให้คุณ 🎁';
  }

  @override
  String get ntUnwrap => 'แตะเพื่อแกะ';

  @override
  String ntGoodnight(String name) {
    return '$name บอกฝันดีแล้ว 🌙';
  }

  @override
  String get ntSweet => 'ฝันดีนะทั้งสองคน 💫';

  @override
  String get ntSayBack => 'บอกฝันดีกลับ';

  @override
  String ntGuessed(String name) {
    return '$name ทายเสร็จแล้ว 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name ส่งเกมมาให้คุณ — ถึงตาคุณ!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name ทำเสร็จแล้ว — ถึงตาคุณ!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'เขาได้ $num/$total ดูผล';
  }

  @override
  String get ntGameHow => 'คุณรู้จักเขาดีแค่ไหน';

  @override
  String ntBegan(String time) {
    return 'เริ่มเมื่อ $time';
  }

  @override
  String get ntOnline => 'ออนไลน์';

  @override
  String get ntInPerson => 'เจอตัว';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'ได้เวลาไปเที่ยวแล้ว!',
      'romantic': 'ได้เวลาเดตแล้ว!',
      'meetup': 'ได้เวลาเจอกันแล้ว!',
      'trip': 'ได้เวลาออกทริปแล้ว!',
      'call': 'ได้เวลาโทรแล้ว!',
      'birthday': 'วันนี้วันเกิด!',
      'anniversary': 'วันนี้วันครบรอบของคุณ!',
      'other': 'ได้เวลาแล้ว!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'วันนี้คุณไปเที่ยวด้วยกัน!',
      'romantic': 'เดตของคุณคือวันนี้!',
      'meetup': 'วันนี้คุณจะเจอกัน!',
      'trip': 'ทริปของคุณเริ่มวันนี้!',
      'call': 'วันนี้คุณจะโทรคุยกัน!',
      'birthday': 'วันนี้วันเกิด!',
      'anniversary': 'วันนี้วันครบรอบของคุณ!',
      'other': 'วันนี้แล้ว!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'วันที่ $date';
  }

  @override
  String get adSponsored => 'สนับสนุนโดยผู้ลงโฆษณา';

  @override
  String adRewardCountdown(String seconds) {
    return 'โฆษณาทดสอบ — รับรางวัลได้ในอีก $seconds วินาที';
  }

  @override
  String get adSkipNoReward => 'ข้าม (ไม่ได้รับรางวัล)';

  @override
  String get pwDemoNoCharge => 'โหมดเดโม: ไม่มีการเรียกเก็บเงินจริง';

  @override
  String get pwDemoNothingRestore => 'ไม่มีรายการซื้อให้กู้คืนในโหมดเดโม';

  @override
  String get widgetHelpSamsungBattery =>
      'การตั้งค่า → แอป → Duosy → แบตเตอรี่ → ไม่จำกัด';

  @override
  String get widgetHelpXiaomiAutostart =>
      'การตั้งค่า → แอป → จัดการแอป → Duosy → เริ่มอัตโนมัติ: เปิด';

  @override
  String get widgetHelpXiaomiBattery => 'ประหยัดแบตเตอรี่ → ไม่มีข้อจำกัด';

  @override
  String get widgetHelpOppoBattery =>
      'การตั้งค่า → แบตเตอรี่ → Duosy → อนุญาตให้ทำงานเบื้องหลัง';

  @override
  String get widgetHelpOppoAutostart =>
      'การตั้งค่า → แอป → Duosy → เปิดใช้อัตโนมัติ: เปิด';

  @override
  String get widgetHelpVivoBattery =>
      'การตั้งค่า → แบตเตอรี่ → การใช้พลังงานเบื้องหลัง → Duosy: อนุญาต';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → ตัวจัดการแอป → เริ่มอัตโนมัติ → Duosy: เปิด';

  @override
  String get widgetHelpPixelBattery =>
      'การตั้งค่า → แอป → Duosy → การใช้แบตเตอรี่ของแอป → ไม่จำกัด';

  @override
  String get startupTitle => 'ลองอีกครั้งกันนะ';

  @override
  String get startupErrorBody => 'ไม่สามารถเริ่ม Duosy ได้ โปรดลองอีกครั้ง';

  @override
  String get startupTimeoutBody =>
      'Duosy ใช้เวลาเริ่มต้นนานกว่าปกติ โปรดลองอีกครั้ง';

  @override
  String get diagTitle => 'สถานะวิดเจ็ต';

  @override
  String get diagIntro =>
      'ตรวจสอบสิ่งที่อาจทำให้วิดเจ็ตบนหน้าจอหลักอัปเดตล่าช้า';

  @override
  String get diagLastUpdate => 'อัปเดตข้อมูลวิดเจ็ตล่าสุด';

  @override
  String get diagNever => 'ยังไม่มีบันทึกการอัปเดต';

  @override
  String get diagSyncHint =>
      'บันทึกบนโทรศัพท์นี้แล้ว หน้าจอหลักอาจอัปเดตภายหลัง';

  @override
  String get diagPending => 'รายการรอส่ง';

  @override
  String get diagQueueHint =>
      'รายการที่บันทึกไว้กำลังรออินเทอร์เน็ต ลองส่งข้อความที่ล้มเหลวอีกครั้งในแชท';

  @override
  String get diagNotifications => 'สิทธิ์การแจ้งเตือน';

  @override
  String get diagAllowed => 'อนุญาต';

  @override
  String get diagBlocked => 'ถูกบล็อก';

  @override
  String get diagUnknown => 'ตรวจสอบไม่ได้';

  @override
  String get diagBattery => 'การทำงานเบื้องหลัง';

  @override
  String get diagBatteryRestricted => 'จำกัดการใช้งานเบื้องหลัง';

  @override
  String get diagBatterySaver => 'เปิดโหมดประหยัดแบตเตอรี่';

  @override
  String get diagBatteryExempt => 'ยกเว้นการเพิ่มประสิทธิภาพแบตเตอรี่';

  @override
  String get diagBatteryOptimized => 'เปิดการเพิ่มประสิทธิภาพแบตเตอรี่';

  @override
  String get diagBatteryHint =>
      'การตั้งค่าแบตเตอรี่หรือเริ่มอัตโนมัติเฉพาะโทรศัพท์อาจยังทำให้อัปเดตล่าช้า';

  @override
  String get diagRefresh => 'ตรวจสอบอีกครั้ง';

  @override
  String get diagChecking => 'กำลังตรวจสอบ…';

  @override
  String get diagSettingsFailed =>
      'เปิดการตั้งค่าไม่ได้ โปรดดูความช่วยเหลือเฉพาะโทรศัพท์';

  @override
  String diagPendingCount(String pending, String failed) {
    return 'รอ $pending รายการ · ล้มเหลว $failed รายการ';
  }

  @override
  String get metricsTitle => 'การใช้งานและประสิทธิภาพ';

  @override
  String get metricsBody =>
      'การวัดการจับคู่ การตั้งค่าวิดเจ็ต และความเร็วด้วย Firebase เป็นทางเลือก ใช้รหัสอินสแตนซ์แอป ไม่ใช้ข้อความ รูป ชื่อ หรือรหัสเชิญ ปิดไว้เป็นค่าเริ่มต้นและเปลี่ยนได้ทุกเมื่อ';

  @override
  String get metricsSaveFailed => 'บันทึกตัวเลือกไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get previewTitle => 'ตัวอย่างการแจ้งเตือน';

  @override
  String get previewHint =>
      'สำหรับโทรศัพท์นี้ ทั้งขณะล็อกและปลดล็อก โหมดส่วนตัวซ่อนรูปและหัวแชท Android อาจซ่อนเพิ่มเติม วิดเจ็ตและหน้าจอนาฬิกาปลุกแยกต่างหาก';

  @override
  String get previewFull => 'เนื้อหาทั้งหมด';

  @override
  String get previewFullHint => 'แสดงผู้ส่ง ข้อความ และรูปภาพ';

  @override
  String get previewName => 'เฉพาะชื่อ';

  @override
  String get previewNameHint =>
      'แสดงชื่อพร้อมข้อความทั่วไป หากไม่ทราบผู้ส่งจะแสดง Duosy';

  @override
  String get previewGeneric => 'ข้อความทั่วไป';

  @override
  String get previewGenericHint =>
      'แสดง Duosy และข้อความทั่วไป โดยไม่มีชื่อ ข้อความส่วนตัว หรือรูปภาพ';

  @override
  String get previewSaving => 'กำลังบันทึก…';

  @override
  String get previewSaveFailed =>
      'บันทึกไม่ได้ โปรดเชื่อมต่ออินเทอร์เน็ตแล้วลองอีกครั้ง';

  @override
  String get ntPrivatePreview => 'เปิด Duosy เพื่อดูการแจ้งเตือน';

  @override
  String get libraryTitle => 'ค้นหาแชต';

  @override
  String get libraryRefresh => 'รีเฟรช';

  @override
  String get librarySearch => 'ค้นหาข้อความและคำบรรยาย';

  @override
  String get libraryAll => 'ทั้งหมด';

  @override
  String get libraryStarred => 'ติดดาว';

  @override
  String get libraryText => 'ข้อความ';

  @override
  String get libraryPhotos => 'รูปภาพ';

  @override
  String get libraryVoice => 'เสียง';

  @override
  String get libraryPrivateHint =>
      'ดาวจะซิงค์กับบัญชีของคุณแบบส่วนตัว แต่จะไม่เก็บข้อความที่หายไป';

  @override
  String get libraryHint =>
      'ค้นหาบนอุปกรณ์นี้ โหลดข้อความเก่าเพื่อค้นหาย้อนหลัง';

  @override
  String get libraryError => 'โหลดข้อความไม่ได้ โปรดรีเฟรช';

  @override
  String get libraryStarEmpty => 'ไม่มีข้อความติดดาวที่ดูได้';

  @override
  String get libraryEmpty => 'ไม่พบข้อความที่ตรงกันในประวัติที่โหลด';

  @override
  String get libraryOffline =>
      'กำลังแสดงประวัติที่แคชไว้ เชื่อมต่อแล้วรีเฟรชเพื่อดูผลล่าสุด';

  @override
  String get libraryStop => 'หยุด';

  @override
  String get libraryOlder => 'ค้นหาข้อความเก่า';

  @override
  String get librarySearching => 'กำลังค้นหาข้อความเก่า…';

  @override
  String get libraryUnstar => 'เอาดาวออก';

  @override
  String get libraryStar => 'ติดดาวส่วนตัว';

  @override
  String get libraryStarFailed => 'อัปเดตดาวไม่ได้ โปรดลองอีกครั้ง';

  @override
  String get libraryUnavailable => 'ข้อความหรือแชตนี้ไม่พร้อมใช้งานแล้ว';
}
