// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navTogether => 'Birlikte';

  @override
  String get navSend => 'Gönder';

  @override
  String get navSendHint => 'Widget’ına gönder';

  @override
  String get navMemories => 'Anılar';

  @override
  String get navMe => 'Ben';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonSomethingWrong => 'Bir sorun oluştu. Lütfen tekrar dene.';

  @override
  String get commonOn => 'Açık';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün',
      one: '$countString gün',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'sevdiğin kişi';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Bu mektuptan vazgeçilsin mi?',
      'surprise': 'Bu sürprizden vazgeçilsin mi?',
      'changes': 'Değişikliklerden vazgeçilsin mi?',
      'question': 'Bu sorudan vazgeçilsin mi?',
      'other': 'Vazgeçilsin mi?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Buraya yazdıkların kaybolacak.';

  @override
  String get discardOk => 'Vazgeç';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Kız arkadaş',
      'boyfriend': 'Erkek arkadaş',
      'partner': 'Partner',
      'wife': 'Eş',
      'husband': 'Eş',
      'fiance': 'Nişanlı',
      'best_friend': 'En yakın arkadaş',
      'bff': 'BFF',
      'bestie': 'Kanka',
      'sibling': 'Kardeş',
      'other': 'Partner',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Bağlı değil';

  @override
  String meIsYour(String name, String label) {
    return '$name · $label';
  }

  @override
  String meCoupleWith(String name) {
    return '$name ile çift';
  }

  @override
  String meFriendsWith(String name) {
    return '$name ile en yakın arkadaş';
  }

  @override
  String get meSinceToday => 'bugünden beri';

  @override
  String meSinceDate(String date) {
    return 'başlangıç: $date';
  }

  @override
  String get meSetMood => 'Ruh halini ayarla';

  @override
  String meAddStatus(String name) {
    return '$name için bir durum ekle';
  }

  @override
  String get meWidgets => 'Widget’lar';

  @override
  String get meWidgetsThemes => 'Widget’larım ve temalarım';

  @override
  String get widgetHelpTitle => 'Widget güncellenmiyor mu?';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String mePartnerProfile(String name) {
    return '$name: profil';
  }

  @override
  String get settingsRelationship => 'İlişki';

  @override
  String get meInsights => 'İçgörülerimiz';

  @override
  String get meNotificationsAppearance => 'Bildirimler ve görünüm';

  @override
  String get privacyTitle => 'Gizlilik ve veriler';

  @override
  String get helpTitle => 'Yardım ve geri bildirim';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get meDemoMode => 'demo modu (bu cihazda)';

  @override
  String get meEditProfile => 'Profili düzenle';

  @override
  String get mePlusActive => 'Duosy Plus etkin';

  @override
  String get mePlusGet => 'Duosy Plus’a geç';

  @override
  String mePlusShared(String name) {
    return '$name ile paylaşılıyor';
  }

  @override
  String get mePlusPitch =>
      'İkiniz için de sınırsız gönderim, tüm paketler, her anı';

  @override
  String get settingsRelationshipRow => 'İlişki türü, hitaplar ve yıl dönümü';

  @override
  String get settingsCouple => 'Çift';

  @override
  String get settingsBestFriends => 'En yakın arkadaşlar';

  @override
  String get settingsNicknameFriends => 'Takma ad, arkadaşlık tarihi';

  @override
  String get settingsNicknameCouple => 'Takma ad, birliktelik tarihi';

  @override
  String get settingsNotifications => 'Bildirimler';

  @override
  String get settingsTaps => '“Seni düşünüyorum” dokunuşları';

  @override
  String get settingsDailyQuestion => 'Günün sorusu';

  @override
  String get settingsChat => 'Sohbet ve iyi geceler';

  @override
  String get settingsReminders => 'Bitki ve takvim hatırlatmaları';

  @override
  String get settingsPhotos => 'Fotoğraflar, notlar ve çizimler';

  @override
  String get settingsPhotosHint =>
      'Her zaman widget’ına gelir. Sesini Android ayarlarından değiştirebilirsin.';

  @override
  String get settingsAlwaysOn => 'Her zaman açık';

  @override
  String get settingsQuietHours => 'Sessiz saatler';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · widget sessizce güncellenmeye devam eder';
  }

  @override
  String get settingsQuietOff => 'Geceleri bildirimleri duraklat';

  @override
  String get settingsFrom => 'Başlangıç';

  @override
  String get settingsTo => 'Bitiş';

  @override
  String get settingsQuietStartSame => 'Bitişten farklı bir başlangıç seç';

  @override
  String get settingsQuietEndSame => 'Başlangıçtan farklı bir bitiş seç';

  @override
  String get settingsAllowNotifications => 'Bildirimlere izin ver';

  @override
  String get settingsAndroidPermission => 'Android izni';

  @override
  String get settingsNotificationsOn => 'Bildirimler açık';

  @override
  String get settingsNotificationsOff =>
      'Bildirimler kapalı. Dilediğin zaman buradan açabilirsin.';

  @override
  String get settingsTurnOnAllow => 'Duosy için “Bildirimlere izin ver”i aç';

  @override
  String get settingsEnableInAndroid => 'Bildirimleri Android ayarlarından aç';

  @override
  String get settingsCallPopup => 'Gelen arama penceresi';

  @override
  String get settingsCallPopupHint => 'Aramalar ekranın üstünde görünsün';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageSheetHint =>
      'Bu telefondaki Duosy için. Sevdiğin kişi kendi dilini kullanır.';

  @override
  String get settingsLanguagePhone => 'Telefonla aynı';

  @override
  String get settingsAppearance => 'Görünüm';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsTextSize =>
      'Yazı boyutu Android yazı tipi boyutu ayarını izler.';

  @override
  String get signOutTitle => 'Çıkış yapılsın mı?';

  @override
  String get signOutBody =>
      'Tekrar giriş yapana kadar widget’larında “Bağlanmak için Duosy’yi aç” yazar.';

  @override
  String get deleteTitle => 'Hesabın silinsin mi?';

  @override
  String get deleteBody =>
      'Profilin, gönderdiğin her şey ve bağlantın kalıcı olarak silinir. Bu geri alınamaz.';

  @override
  String get deleteOk => 'Kalıcı olarak sil';

  @override
  String get deleteProgress => 'Hesabın siliniyor… Birkaç dakika sürebilir.';

  @override
  String get exportBusy => 'Dosyan hâlâ hazırlanıyor. Hazır olunca açılır.';

  @override
  String get exportStarted =>
      'Dosyan hazırlanıyor… Birkaç dakika sürebilir. Hazır olunca açılır.';

  @override
  String get exportEmpty => 'Henüz dışa aktarılacak bir şey yok';

  @override
  String get exportShareText => 'Duosy anılarının dışa aktarımı';

  @override
  String get privacyOnPhone => 'Bu telefonda';

  @override
  String get privacyAppLock => 'Uygulama kilidi';

  @override
  String get privacyAppLockHint => 'Duosy açılırken PIN iste';

  @override
  String get privacyYourMemories => 'Anıların';

  @override
  String get privacyExport => 'Anılarımızı dışa aktar';

  @override
  String get privacyExportHint => 'Fotoğraflar + bir JSON dosyası';

  @override
  String privacyUnpair(String name) {
    return '$name ile bağlantıyı kes';
  }

  @override
  String get privacyUnpairHint => 'Ortak anılar 7 gün sonra silinir';

  @override
  String privacyUnpairTitle(String name) {
    return '$name ile bağlantı kesilsin mi?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Ortak anılarınız, sorularınız, geri sayımlarınız ve bitkiniz 7 gün sonra silinir. O zamana kadar ikiniz de dışa aktarabilir veya tekrar birbirinize bağlanıp her şeyi koruyabilirsiniz. $name bir bildirim alır.';
  }

  @override
  String get privacyUnpairOk => 'Bağlantıyı kes';

  @override
  String get privacyAccount => 'Hesap';

  @override
  String get privacyDelete => 'Hesabımı sil';

  @override
  String get privacyDeleteHint =>
      'Gönderdiğin her şeyle birlikte, kalıcı olarak';

  @override
  String get privacyLegal => 'Yasal';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get privacyTerms => 'Kullanım koşulları';

  @override
  String get privacyByDesign => 'Özünde gizli';

  @override
  String privacyPromise(String name) {
    return 'Herkese açık profil yok, arama yok, yabancı yok. Paylaştıklarını yalnızca sen ve $name görebilir. Fotoğrafların konum bilgisi silinir. Veriler aktarılırken ve saklanırken şifrelenir (uçtan uca değil).';
  }

  @override
  String get privacyNoStrangers => 'Yabancı yok';

  @override
  String get privacyNoLocation => 'Fotoğrafta konum yok';

  @override
  String get privacyEncrypted => 'Şifreli';

  @override
  String get helpCommon => 'Sık sorulan sorular';

  @override
  String get helpFastQ => 'Fotoğraflar ne kadar hızlı gelir?';

  @override
  String get helpFastA =>
      'Genellikle birkaç saniye içinde. Bazı telefonlar pil tasarrufu için arka plan işlerini geciktirir: “Widget güncellenmiyor mu?” bölümüne bak.';

  @override
  String get helpPlusQ => 'Duosy Plus ortak mı?';

  @override
  String get helpPlusA =>
      'Evet. Tek abonelik ikinizi de kapsar. Bağlantıyı keserseniz Plus, satın alan kişide kalır.';

  @override
  String get helpConnectQ => 'Nasıl bağlanırız?';

  @override
  String get helpConnectA =>
      'Biriniz “Sevdiğini davet et”e dokunup 6 karakterli kodu (veya bağlantıyı) gönderir. Diğeri “Kodum var”a dokunup kodu girer. Kod kabul edilir edilmez bağlanırsınız; çift mi, en yakın arkadaş mı olacağınızı davet eden seçer. İlişki türünü sonra Ayarlar → İlişki’den değiştirebilirsiniz.';

  @override
  String get helpStreakQ => 'Seri için neler sayılır?';

  @override
  String get helpStreakA =>
      'Bir şey göndermek, kalbe dokunmak veya günün sorusunu yanıtlamak. İkiniz de bir şey yapınca o gün sayılır.';

  @override
  String get helpChangeQ => 'Eşleştiğim kişiyi değiştirebilir miyim?';

  @override
  String get helpChangeA =>
      'Gizlilik ve veriler’den bağlantıyı kes, sonra yeni birini davet et.';

  @override
  String get helpTouch => 'Bize ulaş';

  @override
  String get helpReport => 'Sorun bildir';

  @override
  String get helpReportHint => 'Neyin ters gittiğini anlat';

  @override
  String get helpRate => 'Duosy’yi puanla';

  @override
  String get helpRateHint => 'Büyümemize gerçekten yardımcı olur';

  @override
  String get helpHeroTitle => 'Nasıl yardımcı olabiliriz?';

  @override
  String get helpHeroBody =>
      'Hızlı yanıtlar aşağıda; ya da bize yaz. Her mesajı okuyoruz.';

  @override
  String get widgetHelpRefresh => 'Widget’larımı şimdi yenile';

  @override
  String get widgetHelpRefreshed => 'Widget’lar yenilendi';

  @override
  String get widgetHelpStuck =>
      'Hâlâ olmuyor mu? Widget’ı kaldırıp yeniden ekle veya telefonunu yeniden başlat. Duosy’yi açmak widget’ı her zaman yeniler.';

  @override
  String get widgetHelpNote =>
      'Bazı telefonlar pil tasarrufu için arka plandaki uygulamaları duraklatır; bu da widget’ını geciktirebilir. Bu adımlar çoğu cihazda sorunu çözer:';

  @override
  String get chatHeads => 'Sohbet balonları';

  @override
  String get chatHeadsOff =>
      'Mesajlar, Messenger gibi diğer uygulamaların üstünde durur';

  @override
  String get chatHeadsOn =>
      'Mesajlar diğer uygulamaların üstünde durur · sohbet için dokun';

  @override
  String get chatHeadsBlocked =>
      'Duosy için balonlar kapalı · “İzin ver”e dokun';

  @override
  String get chatHeadsAllow => 'İzin ver';

  @override
  String get bubbleNotPaired => 'Önce Duosy’yi açıp sevdiğin kişiyle bağlan 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Ayarlar → Pil → Arka plan kullanım sınırları → Duosy’yi “Uyuyan uygulamalar”dan çıkar';

  @override
  String get widgetHelpXiaomiLock =>
      'Son uygulamalarda Duosy’ye uzun bas → kilitle';

  @override
  String get widgetHelpHuaweiManual =>
      'Ayarlar → Pil → Uygulama başlatma → Duosy → Elle yönet, üçünü de aç';

  @override
  String get widgetHelpPixel => 'Google Pixel ve diğerleri';

  @override
  String get homeFindWidgets => 'Widget’ları Ben sekmesinde bulabilirsin';

  @override
  String homeLatestFrom(String name) {
    return '$name: en yeni';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString gönderim bekliyor · tekrar çevrimiçi olunca gider';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Fotoğrafın gönderilemedi',
      'note': 'Notun gönderilemedi',
      'doodle': 'Çizimin gönderilemedi',
      'voice_message': 'Sesli mesajın gönderilemedi',
      'heart_tap': 'Kalbin gönderilemedi',
      'letter': 'Mektubun gönderilemedi',
      'surprise': 'Sürprizin gönderilemedi',
      'answer': 'Yanıtın gönderilemedi',
      'snap': 'Snap’in gönderilemedi',
      'tap': 'Dokunuşun gönderilemedi',
      'other': 'Mesajın gönderilemedi',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString gönderim yapılamadı';
  }

  @override
  String get homeMorning => 'Günaydın';

  @override
  String get homeHey => 'Selam';

  @override
  String get homeEvening => 'İyi akşamlar';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name · $mood';
  }

  @override
  String homeReady(String name) {
    return '$name ile güzel bir güne hazır mısın?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Mutlu',
      'Loved': 'Sevilmiş',
      'Sleepy': 'Uykulu',
      'Sick': 'Hasta',
      'Stressed': 'Stresli',
      'Excited': 'Heyecanlı',
      'Sad': 'Üzgün',
      'Busy': 'Meşgul',
      'Calm': 'Sakin',
      'Hungry': 'Aç',
      'Cold': 'Üşümüş',
      'Tired': 'Yorgun',
      'other': 'Mutlu',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Seri';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Bitki';

  @override
  String get homePlantWilted => 'sevgi istiyor';

  @override
  String get homePlantOf => '/ 8 aşama';

  @override
  String get homeCountdown => 'Geri sayım';

  @override
  String get homeNextUp => 'Sıradaki';

  @override
  String get homeNextDate => 'Buluşma';

  @override
  String get homeToday => 'Bugün';

  @override
  String get homeAddOne => 'ekle';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün kaldı',
      one: 'gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Sen ve $name';
  }

  @override
  String get homeSendPhoto => 'Fotoğraf gönder';

  @override
  String homeSendPhotoHint(String name) {
    return 'Ana ekranına düşsün: $name';
  }

  @override
  String get homeAnswerToday => 'Günün sorusunu yanıtla';

  @override
  String get homeNewQuestion => 'Her sabah yeni bir soru';

  @override
  String get homeSendTap => 'Kalp gönder';

  @override
  String get homeSendTapHint => '“Seni düşünüyorum” diyen hafif bir titreşim';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name bunu hissedecek $emoji';
  }

  @override
  String get homeProgress => 'Bugünün ilerlemesi';

  @override
  String get homeAllDone => 'Hepsi tamam 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString kaldı';
  }

  @override
  String homeNext(String title) {
    return 'Sıradaki: $title';
  }

  @override
  String get homeRituals => 'Bugünün ritüelleri';

  @override
  String get homeWidgetNudge =>
      'Hiçbir şeyi kaçırmamak için Duosy widget’ını ana ekranına ekle';

  @override
  String homeWaitingPhoto(String name) {
    return '$name ilk fotoğrafı gönderecek, bekliyoruz';
  }

  @override
  String get homeSendFirst => 'Neden ilk sen göndermiyorsun?';

  @override
  String get homeSecret => 'Gizli hayran';

  @override
  String homeLatestSpoken(String name, String caption) {
    return '$name gönderdi. $caption. Yanıtlamak için aç';
  }

  @override
  String get homeReply => 'Yanıtla';

  @override
  String homeTapSent(String label, String emoji) {
    return '“$label” gönderildi $emoji';
  }

  @override
  String get homeHeartTap => 'Kalp dokunuşu';

  @override
  String get homeLoveTap => 'Aşk dokunuşu';

  @override
  String homeThinkingOf(String name) {
    return '$name aklında mı?';
  }

  @override
  String get homeTapHint => 'Kalbe dokun veya küçük bir mesaj gönder';

  @override
  String homeTapSpoken(String name) {
    return '$name için “seni düşünüyorum” dokunuşu gönder';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Kalp',
      'thinking': 'Aklımdasın',
      'miss': 'Özledim',
      'hug': 'Sarılma',
      'kiss': 'Öpücük',
      'proud': 'Gurur duyuyorum',
      'love': 'Seni seviyorum',
      'other': 'Kalp',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name seni düşünmeden duramıyor',
      'miss': '$name seni çok özlüyor',
      'hug': '$name sana kocaman sarıldı',
      'kiss': '$name sana bir öpücük gönderdi',
      'proud': '$name seninle gurur duyuyor',
      'love': '$name seni seviyor',
      'other': '$name seni düşünüyor',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered =>
      'İkiniz de yanıtladınız. Görmek için dokun! 👀';

  @override
  String homeWaitingFor(String name) {
    return '$name bekleniyor…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name yanıtladı. Sıra sende!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Yanıtla, $name ne demiş gör';
  }

  @override
  String get homeQuestionOfDay => 'Günün sorusu';

  @override
  String get homeChat => 'Sohbet';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sohbet, $countString okunmamış';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name iyi geceler dedi 💤';
  }

  @override
  String get homeGoodnight => 'İyi geceler ritüeli';

  @override
  String get homeGoodnightHint => 'Gününün en güzel anını paylaş';

  @override
  String homeLetterOpened(String name) {
    return 'Bir mektup az önce açıldı. Yazan: $name';
  }

  @override
  String homeSurprise(String name) {
    return '$name sana bir sürpriz gönderdi';
  }

  @override
  String homeReason(String name) {
    return 'Bugünün nedeni geldi. Yazan: $name';
  }

  @override
  String get homeTapOpen => 'Açmak için dokun';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Açmak için dokun · $countString tane daha var';
  }

  @override
  String get homeOnThisDay => 'Geçmişte bugün';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString yıl önce',
      one: '$countString yıl önce',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'az önce';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dk önce';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString sa önce';
  }

  @override
  String get agoYesterday => 'Dün';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString g önce';
  }

  @override
  String get popupShow => 'Etkinlikleri ekranında göster';

  @override
  String get popupShowHint =>
      'Böylece her biri, kilit ekranında bile zamanında kendiliğinden açılır. İzin vermek için dokun.';

  @override
  String get popupAlarms => 'Alarmlara izin ver';

  @override
  String get popupAlarmsHint =>
      'Böylece etkinliklerin bu telefonda tam zamanında açılır ve çalar. İzin vermek için dokun.';

  @override
  String get popupLater => 'Bunu sonra takvimden de açabilirsin';

  @override
  String get popupAlarmTitle => 'Alarm çalınca ekranında gör';

  @override
  String get popupMissTitle => 'Hiç kaçırma';

  @override
  String get popupAlarmBody =>
      'Telefonun kilitliyken bile ekranında açılabilir; kapatabilir veya sonra tekrar çalmasını sağlayabilirsin.';

  @override
  String get popupMissBody =>
      'Zamanı gelince Duosy, diğer uygulamaların üstünde veya telefonun kilitliyken bile ekranında açılabilir. Sessizce.';

  @override
  String get popupOverlayStep =>
      'Şimdi telefonunun Ayarlar’ı açılacak: Duosy’yi bul, “Diğer uygulamaların üzerinde göster”i aç, sonra geri dön.';

  @override
  String get popupExactTitle => 'Tam zamanında';

  @override
  String get popupExactBody =>
      'Böylece etkinliklerin dakikası dakikasına açılır ve çalar. Şimdi telefonunun Ayarlar’ı açılacak: Duosy için “Alarm ve hatırlatıcı kurmaya izin ver”i aç, sonra geri dön.';

  @override
  String get popupOpenSettings => 'Ayarları aç';

  @override
  String get popupNoSettings =>
      'Ayarlar açılamadı. Ayarları kendin aç ve Uygulamalar altında Duosy’yi bul.';

  @override
  String get introBadge => 'Çiftler ve kankalar için widget';

  @override
  String get introHomeTitle => 'Tam Ana Ekranında';

  @override
  String get introHomeBody =>
      'Doğrudan widget’ına düşen bir fotoğraf, not veya çizim gönder.';

  @override
  String get introTwoTitle => 'Çiftler ve Kankalar İçin';

  @override
  String get introTwoBody =>
      'Geri sayımlar, seriler, ortak bir bitki ve günlük sorular; iki kişi için.';

  @override
  String get introPrivateTitle => 'Gizli, Sadece İkinize';

  @override
  String get introPrivateBody =>
      'Yabancı yok, herkese açık profil yok. Yalnızca sen ve sevdiğin kişi.';

  @override
  String get introSkip => 'Atla';

  @override
  String get introStart => 'Başla';

  @override
  String get introNext => 'İleri';

  @override
  String get introNewNote => 'YENİ NOT';

  @override
  String get introThinking => 'Aklım\nsende';

  @override
  String get introSent => 'Gönderildi';

  @override
  String get introCountdown => 'GERİ SAYIM';

  @override
  String get introDaysToGo => 'gün kaldı';

  @override
  String get introStreak => 'SERİ';

  @override
  String get introDaysRow => 'gün üst üste';

  @override
  String get introPlant => 'BİTKİMİZ';

  @override
  String get introWatered => 'Bugün\nsulandı';

  @override
  String get introQuestion => 'GÜNÜN SORUSU';

  @override
  String get introQuestionSample => 'Bugün seni ne gülümsetti?';

  @override
  String get emailTypeFirst =>
      'Önce e-postanı yaz, sonra “Şifreni mi unuttun?”a dokun';

  @override
  String get emailResetSent =>
      'Bu e-postayla bir hesap varsa bağlantı yolda. Spam klasörüne de bak.';

  @override
  String get commonBack => 'Geri';

  @override
  String get emailCreateTitle => 'Hesabını oluştur';

  @override
  String get emailSignInTitle => 'E-posta ile giriş yap';

  @override
  String get emailCreateHint =>
      'E-postanı onaylaman için bir bağlantı göndereceğiz. Hemen başlayabilirsin.';

  @override
  String get emailSignInHint =>
      'Daha önce Google mı kullandın? Geri dönüp “Google ile devam et”e dokun.';

  @override
  String get emailEmail => 'E-posta';

  @override
  String get emailPassword => 'Şifre';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'En az $countString karakter';
  }

  @override
  String get emailShow => 'Göster';

  @override
  String get emailHide => 'Gizle';

  @override
  String get emailCreate => 'Hesap oluştur';

  @override
  String get emailSignIn => 'Giriş yap';

  @override
  String get emailBusy => 'Hesabın hazırlanıyor. Bir dakika kadar sürebilir.';

  @override
  String get emailHave => 'Hesabın var mı? Giriş yap';

  @override
  String get emailNew => 'Yeni misin? Hesap oluştur';

  @override
  String get emailForgot => 'Şifreni mi unuttun?';

  @override
  String get welcomeAddGoogle => 'Google hesabı ekle';

  @override
  String get welcomeAddGoogleBody =>
      'Bu telefonda henüz Google hesabı yok. Telefonunun ayarlarından bir tane ekle, sonra dönüp “Google ile devam et”e dokun.';

  @override
  String get welcomeAddAccount => 'Hesap ekle';

  @override
  String get welcomeOpenSettings =>
      'Ayarlar › Hesaplar › Hesap ekle › Google’ı aç';

  @override
  String get welcomeTitle => 'En sevdiğin kişi,\ntam ana\nekranında';

  @override
  String get welcomeBody =>
      'Saniyeler içinde widget’ında beliren fotoğraflar, notlar ve çizimler gönder. Çiftler ve en yakın arkadaşlar için.';

  @override
  String get welcomeGoogle => 'Google ile devam et';

  @override
  String get welcomeDemo =>
      'Demo modu: hesabın bu cihazda kalır ve sana sanal bir partner eşlik eder.';

  @override
  String get welcomeAgree => 'Devam ederek şunları kabul edersin: ';

  @override
  String get welcomeTerms => 'Koşullar';

  @override
  String get welcomeAnd => ' ve ';

  @override
  String get welcomePrivacy => 'Gizlilik Politikası';

  @override
  String get welcomeAge => '. Yalnızca 18 yaş ve üzeri.';

  @override
  String get welcomeEmail => 'E-posta ile giriş yap veya kaydol';

  @override
  String get welcomeMissYou => 'Özledim!';

  @override
  String get profileName => 'Adın';

  @override
  String get profileHint => 'ör. Deniz';

  @override
  String get profileSave => 'Kaydet';

  @override
  String get profileTitle => 'Sevdiğin kişi sana ne desin?';

  @override
  String get profileShows => 'Bu ad widget’ında görünür.';

  @override
  String get profileContinue => 'Devam';

  @override
  String get profileDelete => 'Hesabı sil';

  @override
  String get profilePhoto => 'Fotoğrafı değiştir';

  @override
  String get profileTapPhoto => 'Değiştirmek için fotoğrafa dokun';

  @override
  String get profileAge => '18 yaşında veya daha büyük olduğumu onaylıyorum';

  @override
  String connectedTitle(String name) {
    return '$name ile bağlandınız!';
  }

  @override
  String get connectedBody =>
      'Şimdi Duosy widget’ını ekle; fotoğrafları doğrudan ana ekranına düşsün.';

  @override
  String get connectedSetUp => 'Widget’ımı kur';

  @override
  String askNotifyTitle(String name) {
    return '$name seni düşününce haberin olsun';
  }

  @override
  String askNotifyBody(String name) {
    return 'Yalnızca $name ile ilgili şeyler için bildirim göndeririz: yeni fotoğraflar, kalpler, açılan yanıtlar ve bitkiniz. Bunu dilediğin zaman ayarlayabilirsin.';
  }

  @override
  String get askNotifyOn => 'Bildirimleri aç';

  @override
  String get commonNotNow => 'Şimdi değil';

  @override
  String get askNotifySample => 'Yeni fotoğraf 📸';

  @override
  String get pairWho => 'Kiminle bağlanıyorsun?';

  @override
  String get pairWhoHint =>
      'Duosy yalnızca iki kişilik. Bunu sonra değiştirebilirsin.';

  @override
  String get pairPartner => 'Partnerimle';

  @override
  String get pairPartnerHint =>
      'Çift modu: aşk notları, ateşli sorular, yıl dönümleri';

  @override
  String get pairFriend => 'En yakın arkadaşımla';

  @override
  String get pairFriendHint =>
      'Kanka modu: aramızdaki şakalar, kanka soruları, geziler';

  @override
  String pairSaveMemories(String name) {
    return '$name ile anılarını kaydet';
  }

  @override
  String pairDeletedAfter(String date) {
    return '$date sonrasında silinir. Fotoğraflarını ve yanıtlarını o tarihten önce dışa aktar.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return '$date sonrasında silinir. Fotoğraflarını ve yanıtlarını o tarihten önce dışa aktar veya her şeyi geri almak için $name ile yeniden bağlan.';
  }

  @override
  String get pairExport => 'Anıları dışa aktar';

  @override
  String get pairTheyAre => 'O benim… (isteğe bağlı)';

  @override
  String get pairHow =>
      'Biriniz davet kodu gönderir, diğeri kodu girer. Bu kadar, bağlandınız.';

  @override
  String get pairInvite => 'Sevdiğini davet et';

  @override
  String get pairHaveCode => 'Kodum var';

  @override
  String pairInviteYour(String label) {
    return 'Davet et: $label';
  }

  @override
  String get pairInviteHint =>
      'Bu kodu (veya bağlantıyı) gönder. Duosy’ye girince bağlanırsınız.';

  @override
  String get pairInviteFailed => 'Davet kodun oluşturulamadı';

  @override
  String get commonTryAgain => 'Tekrar dene';

  @override
  String get pairYourCode => 'Kodun';

  @override
  String pairCodeSpoken(String code) {
    return 'Davet kodu $code';
  }

  @override
  String get pairCodeCopied => 'Kod kopyalandı';

  @override
  String get pairCopyCode => 'Kodu kopyala';

  @override
  String get pairNewCode => 'Yeni kod al';

  @override
  String get pairShareLink => 'Davet bağlantısını paylaş';

  @override
  String pairShareText(String link, String code) {
    return 'Duosy’de bana katıl 👋 birbirimizin ana ekranına bir şeyler gönderelim: $link (kod $code)';
  }

  @override
  String get pairWaiting => 'Katılması bekleniyor…';

  @override
  String get pairDemoJoin =>
      'Demo modu: birkaç saniye içinde sanal bir partner katılacak.';

  @override
  String get pairEnterCode => 'Kodunu gir';

  @override
  String get pairDemoCode =>
      'Demo modu: herhangi 6 karakter seni sanal bir partnerle bağlar.';

  @override
  String get pairFindCode =>
      'Onun Duosy uygulamasında “Sevdiğini davet et” altında bulabilirsin.';

  @override
  String get pairInviteCode => 'Davet kodu';

  @override
  String get pairConnect => 'Bağlan';

  @override
  String get pairExpired => 'Bu kodun süresi doldu';

  @override
  String get pairExpiresMinute => 'Bir dakika içinde süresi dolar';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString dakika içinde süresi dolar';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString saat içinde süresi dolar';
  }

  @override
  String tutorialSpoken(String name) {
    return 'Duosy widget’ında $name tarafından gönderilen bir fotoğraf olan telefon ana ekranı';
  }

  @override
  String get tutorialSentPhoto => 'fotoğraf gönderdi';

  @override
  String get tutorialNow => 'şimdi';

  @override
  String get tutorialPutBefore => 'Şimdi ';

  @override
  String get tutorialPutAfter => ' ana ekranına ekle';

  @override
  String get tutorialSetBefore => 'Hepsi hazır! ';

  @override
  String get tutorialSetAfter => ' artık ana ekranında';

  @override
  String get tutorialSetBody =>
      'Artık gönderdiği her şey orada belirir; uygulama açmaya gerek yok.';

  @override
  String get tutorialPutBody =>
      'Widget, Duosy’nin kalbidir. Gönderdiği her şey anında burada belirir.';

  @override
  String get tutorialOrPlace => 'Ya da kendin yerleştir';

  @override
  String get tutorialHow => 'Nasıl eklenir?';

  @override
  String get tutorialBigger => 'Daha büyük fotoğraflar mı istiyorsun?';

  @override
  String get tutorialBiggerHint => 'Widget’a uzun bas ve kenarlarını sürükle.';

  @override
  String get tutorialAdd => 'Ana ekrana ekle';

  @override
  String get commonDone => 'Bitti';

  @override
  String get tutorialLater => 'Sonra yaparım';

  @override
  String get stepHold => 'Basılı tut';

  @override
  String get stepHoldHint => 'ana ekranda boş bir yere';

  @override
  String get stepFind => 'Bul';

  @override
  String get stepFindHint => 'Widget’lar altında “Duosy”';

  @override
  String get stepDrop => 'Bırak';

  @override
  String get stepDropHint => 'fotoğraf widget’ını yerine';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Görüldükten sonra',
      'day': '24 saat',
      'week': '7 gün',
      'month': '1 ay',
      'year': '1 yıl',
      'other': 'Asla',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Görülünce',
      'day': '24 sa',
      'week': '7 g',
      'month': '1 ay',
      'year': '1 yıl',
      'other': 'Kapalı',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'görülünce',
      'day': '24 saat',
      'week': '7 gün',
      'month': '1 ay',
      'year': '1 yıl',
      'other': 'kapalı',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (varsayılan)';
  }

  @override
  String get chatYou => 'Sen';

  @override
  String get chatTtlTitle => 'Kaybolan mesajlar';

  @override
  String get chatTtlFirst =>
      'Yeni mesajlar, gönderildikten bu süre sonra ikiniz için de silinir. Sen ayarladıktan sonra yalnızca sen değiştirebilirsin.';

  @override
  String get chatTtlMine =>
      'Yeni mesajlar, gönderildikten bu süre sonra ikiniz için de silinir. Bunu yalnızca sen değiştirebilirsin.';

  @override
  String chatTtlTheirs(String name) {
    return 'Bunu $name ayarladı, bu yüzden yalnızca $name değiştirebilir. İstemek için birini seç.';
  }

  @override
  String get chatTtlViewedHint =>
      'Görüldükten sonra: görülüp sohbet kapatılınca silinir.';

  @override
  String chatTtlAsked(String name) {
    return '$name için istek gönderildi. Kabul edince değişir.';
  }

  @override
  String get chatSendPhoto => 'Fotoğraf gönder';

  @override
  String chatSendPhotoHint(String name) {
    return '$name ile sohbetinde görünür.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$limit kez açılabilir, $countString kez açıldı',
      one: '$limit kez açılabilir, 1 kez açıldı',
      zero: '$limit haktan hiçbiri kullanılmadı',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Bu snap artık yok';

  @override
  String get chatPhotoLocked => 'Bu fotoğrafı gördün. Kilitlendi 🔒';

  @override
  String get chatSavedPhotos => 'Fotoğraflarına kaydedildi';

  @override
  String get chatMicOff => 'Sesli mesaj göndermek için mikrofonu aç';

  @override
  String get chatRecordFailed => 'Kayıt başlatılamadı';

  @override
  String get chatHoldLonger => 'Kaydetmek için biraz daha basılı tut';

  @override
  String get chatSavedToast => 'Kaydedildi. Bu mesaj kaybolmayacak';

  @override
  String chatUnsaved(String what) {
    return 'Kayıttan çıkarıldı. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Kaybolma süresi: $label';
  }

  @override
  String get chatGoesSeen => 'Görülünce kaybolur';

  @override
  String get chatStays => 'Sen silene kadar kalır';

  @override
  String chatDownloadNote(String name) {
    return 'Fotoğrafı indirirsen $name bunu görür';
  }

  @override
  String get chatReply => 'Yanıtla';

  @override
  String get chatCopy => 'Kopyala';

  @override
  String get chatDownload => 'İndir';

  @override
  String get chatSave => 'Kaydet';

  @override
  String get chatUnsave => 'Kaydı kaldır';

  @override
  String get chatDelete => 'Sil';

  @override
  String get chatCopied => 'Kopyalandı';

  @override
  String get chatMoreReactions => 'Daha fazla tepki';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mesaj silinsin mi?';
  }

  @override
  String get chatRemoveLine => 'Bu satır kaldırılsın mı?';

  @override
  String get chatDeleteOne => 'Bu mesaj silinsin mi?';

  @override
  String get chatRemoveForMe => 'Benden kaldır';

  @override
  String get chatDeleteForMe => 'Benden sil';

  @override
  String chatStillHasMany(String name) {
    return '$name bunları görmeye devam eder';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name bunu görmeye devam eder';
  }

  @override
  String get chatDeleteBoth => 'İkimizden de sil';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mesaj senden silindi';
  }

  @override
  String get chatDeletedOne => 'Senden silindi';

  @override
  String get chatUndo => 'Geri al';

  @override
  String get chatStopChoosing => 'Seçimi bitir';

  @override
  String get chatDeleteMessages => 'Mesajları sil';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sil ($countString)';
  }

  @override
  String get chatTyping => 'yazıyor…';

  @override
  String get chatJustTwo => 'Sadece ikiniz';

  @override
  String get chatAudioCall => 'Sesli arama';

  @override
  String get chatOpenInDuosy => 'Duosy’de aç';

  @override
  String get chatReplyingSelf => 'Kendini yanıtlıyorsun';

  @override
  String chatReplyingTo(String name) {
    return 'Yanıtlanan: $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Mesaj: $name';
  }

  @override
  String get chatRecordVoice => 'Sesli mesaj kaydet';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'snap',
      'other': 'fotoğraf',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Kendi içeriğinin ekran görüntüsünü aldın ($what)',
      'mineTheirs': 'Ekran görüntüsü aldın: $name ($what)',
      'theirsOwn': '$name kendi içeriğinin ekran görüntüsünü aldı ($what)',
      'other': '$name ekran görüntüsü aldı: senden ($what)',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Kendi içeriğinin ekranını kaydettin ($what)',
      'mineTheirs': 'Ekranı kaydettin: $name ($what)',
      'theirsOwn': '$name kendi içeriğinin ekranını kaydetti ($what)',
      'other': '$name ekranı kaydetti: senden ($what)',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Kendi fotoğrafını kaydettin',
      'mineTheirs': 'Bir fotoğraf kaydettin: $name',
      'theirsOwn': '$name kendi fotoğrafını kaydetti',
      'other': '$name fotoğrafını kaydetti',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Ekran görüntüsü aldın',
      'recording': 'Ekranı kaydettin',
      'saved': 'Bir fotoğraf kaydettin',
      'ttlOff': 'Otomatik silmeyi kapattın',
      'ttlAskOff': 'Otomatik silmenin kapatılmasını istedin',
      'other': 'Otomatik silmeyi olduğu gibi bıraktın',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name ekran görüntüsü aldı',
      'recording': '$name ekranı kaydetti',
      'saved': '$name bir fotoğraf kaydetti',
      'ttlOff': '$name otomatik silmeyi kapattı',
      'ttlAskOff': '$name otomatik silmenin kapatılmasını istedi',
      'other': '$name otomatik silmeyi olduğu gibi bıraktı',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Otomatik silmeyi ayarladın: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name otomatik silmeyi ayarladı: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Otomatik silme istedin: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name otomatik silme istedi: $choice';
  }

  @override
  String get chatCallNotConnected => 'Arama bağlanmadı';

  @override
  String get chatCallNoAnswer => 'Arama · Yanıt yok';

  @override
  String get chatCallMissed => 'Cevapsız arama';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name aramayı reddetti';
  }

  @override
  String get chatCallYouDeclined => 'Aramayı reddettin';

  @override
  String chatCallYou(String length) {
    return 'Aradın · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name aradı · $length';
  }

  @override
  String get chatUpdateApp => 'Bunu görmek için uygulamayı güncelle';

  @override
  String get chatCallAgain => 'Tekrar ara';

  @override
  String get chatCallBack => 'Geri ara';

  @override
  String get chatView => 'Görüntüle';

  @override
  String get chatTtlChanged => '✓ Değiştirildi';

  @override
  String chatTtlTheyKept(String name) {
    return '$name olduğu gibi bıraktı';
  }

  @override
  String get chatTtlYouKept => 'Olduğu gibi bıraktın';

  @override
  String chatTtlTheyOff(String name) {
    return '$name kapattı';
  }

  @override
  String get chatTtlYouOff => 'Kapattın';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name seçti: $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Seçtin: $choice';
  }

  @override
  String get chatTtlReplaced => 'Değiştirildi';

  @override
  String get chatDecline => 'Reddet';

  @override
  String get chatAccept => 'Kabul et';

  @override
  String chatWaitingFor(String name) {
    return '$name bekleniyor';
  }

  @override
  String get chatNotChanged => 'Değişmedi';

  @override
  String get chatSnap => 'Snap';

  @override
  String get chatPhoto => 'Fotoğraf';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString görüntüleme kaldı',
      one: '$countString görüntüleme kaldı',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Gönderiliyor…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kez',
      one: '$countString kez',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'İletildi';

  @override
  String chatDeliveredOpens(String times) {
    return 'İletildi · $times açılır';
  }

  @override
  String get chatOpened => 'Açıldı';

  @override
  String get chatSeenLocked => 'Görüldü · kilitli';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Görüldü $seen/$limit · kilitli';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Görüldü $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit görüldü · $left';
  }

  @override
  String get chatTapDownload => 'İndirmek için dokun';

  @override
  String get chatDownloadsOnline => 'Çevrimiçi olunca iner';

  @override
  String chatLoadingPct(String percent) {
    return 'Yükleniyor… %$percent';
  }

  @override
  String get chatLoading => 'Yükleniyor…';

  @override
  String get chatTapView => 'Görmek için dokun';

  @override
  String get chatTapViewPhoto => 'Fotoğrafı görmek için dokun';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fotoğraf gönderilemedi · tekrar denemek için dokun',
      one: '$countString fotoğraf gönderilemedi · tekrar denemek için dokun',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'İnternet bekleniyor';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString fotoğraf gönderiliyor…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Gönderiliyor: $number/$total…';
  }

  @override
  String get chatRemove => 'Kaldır';

  @override
  String get chatStopSending => 'Göndermeyi durdur';

  @override
  String chatTapRetry(String error) {
    return '$error · Tekrar denemek için dokun';
  }

  @override
  String get chatWaiting => 'Bekliyor…';

  @override
  String chatPreparing(String percent) {
    return 'Hazırlanıyor… %$percent';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Gönderiliyor… %$percent';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Ses · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Fotoğraf',
      'voice': '🎤 Sesli mesaj',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Mesaj silindi';

  @override
  String get chatSaved => 'Kaydedildi';

  @override
  String get chatSeen => 'Görüldü';

  @override
  String chatTtlTip(String label) {
    return 'Kaybolan mesajlar: $label';
  }

  @override
  String get chatCancelReply => 'Yanıtı iptal et';

  @override
  String get chatSendSnapTip => 'Kaybolan snap gönder';

  @override
  String callLengthSec(String s) {
    return '$s sn';
  }

  @override
  String callLengthMin(String m) {
    return '$m dk';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m dk $s sn';
  }

  @override
  String callLengthHr(String h) {
    return '$h sa';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h sa $m dk';
  }

  @override
  String get chatSaveToPhone => 'Telefona kaydet';

  @override
  String get chatKept => 'Mesajlar saklanıyor. Kaybolmaları için dokun.';

  @override
  String get chatGoViewed => 'Mesajlar görülüp sohbet kapatılınca kaybolur.';

  @override
  String chatGoAfter(String label) {
    return 'Mesajların kaybolma süresi: $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Selam sana 💜';

  @override
  String get chatStarterThinking => 'Aklımdasın 🥰';

  @override
  String get chatStarterDay => 'Günün nasıl geçiyor?';

  @override
  String get chatStarterHeyFriend => 'Selam sana 👋';

  @override
  String get chatStarterGuess => 'Bil bakalım ne oldu 😄';

  @override
  String chatSayHi(String name) {
    return 'Merhaba de: $name';
  }

  @override
  String get chatOnlyTwo => 'Sadece ikiniz. Bu sohbeti başka kimse göremez.';

  @override
  String get chatNewest => 'En yeni mesajlar';

  @override
  String get snapNoCamera => 'Bu telefonda kamera yok';

  @override
  String get snapAllowCamera =>
      'Snap göndermek için Ayarlar’dan kameraya izin ver';

  @override
  String get snapAllowMic =>
      'Snap göndermek için Ayarlar’dan mikrofona izin ver';

  @override
  String get snapCameraFailed => 'Kamera başlatılamadı';

  @override
  String get snapTapStart =>
      'Başlatmak için dokun, durdurmak için tekrar dokun';

  @override
  String get commonOpenSettings => 'Ayarları aç';

  @override
  String get commonClose => 'Kapat';

  @override
  String snapSeconds(String seconds) {
    return '$seconds sn snap';
  }

  @override
  String get snapStop => 'Kaydı durdur';

  @override
  String get snapStart => 'Kaydı başlat';

  @override
  String get snapSwitch => 'Kamerayı çevir';

  @override
  String get snapTapStop => 'Durdurmak için dokun';

  @override
  String snapTapRecord(String seconds) {
    return 'Kaydetmek için dokun, en fazla $seconds saniye';
  }

  @override
  String get photoCamera => 'Kamera';

  @override
  String get photoGallery => 'Galeri';

  @override
  String get photoStaysHint => 'Diğer mesajlar gibi sohbetinizde kalır.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name bunu $times açabilir, sonra kilitlenir. Kaydedemez; ekran görüntüsü alırsa haberin olur.';
  }

  @override
  String get photoNoLimit => 'Sınırsız';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kez',
      one: 'kez',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return '$times görülür';
  }

  @override
  String get photoSend => 'Fotoğrafı gönder';

  @override
  String get snapSendTitle => 'Snap gönder';

  @override
  String snapSendHint(String name, String times) {
    return '$name bunu $times izleyebilir, sonra kaybolur. Kaydedemez; ekran görüntüsü alırsa haberin olur.';
  }

  @override
  String get snapSend => 'Snap’i gönder';

  @override
  String get snapOpenFailed => 'Açılamadı. Tekrar dene.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap · $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Fotoğraf · $name';
  }

  @override
  String get snapLast => 'Son kez, sonra kaybolur';

  @override
  String get photoLast => 'Son görüntüleme, sonra kilitlenir 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bundan sonra $countString görüntüleme kaldı',
      one: 'Bundan sonra $countString görüntüleme kaldı',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · kapatmak için dokun';
  }

  @override
  String get voiceCancel => 'Kaydı iptal et';

  @override
  String get voiceSend => 'Sesli mesajı gönder';

  @override
  String get voiceFailed => 'Sesli mesaj oynatılamadı';

  @override
  String get voicePause => 'Duraklat';

  @override
  String get voicePlay => 'Sesli mesajı oynat';

  @override
  String voiceSpeed(String speed) {
    return 'Oynatma hızı $speed';
  }

  @override
  String get cameraOffTitle => 'Duosy için kamera kapalı';

  @override
  String get cameraOffBody =>
      'Fotoğraf çekmek için Ayarlar’dan Duosy’ye kamera izni ver.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name tepki verdi $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name de tepki verdi $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return '$emoji tepkisini kaldır';
  }

  @override
  String reactWith(String emoji) {
    return '$emoji ile tepki ver';
  }

  @override
  String get replyLove => 'Bayıldım 😍';

  @override
  String get replyMissFriend => 'Özledim 🤗';

  @override
  String get replyMissCouple => 'Seni özledim 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Arasana? 📞';

  @override
  String get replyAww => 'Ayy 🥺';

  @override
  String get replySame => 'Ben de! ✨';

  @override
  String get sendQueued =>
      'Bağlantı yok. Tekrar çevrimiçi olunca kendiliğinden gidecek 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Gönderildi: $name $emoji';
  }

  @override
  String get replyFromSecret => 'Gizli bir hayrandan 🕵️';

  @override
  String replyFrom(String name) {
    return 'Gönderen: $name';
  }

  @override
  String get replyNothing => 'Henüz bir şey yok';

  @override
  String get replyNothingHint =>
      'Bir şey gönderdiğinde burada ve widget’ında belirir.';

  @override
  String get replyQuick => 'Hızlı yanıt';

  @override
  String get replyHeart => 'Kalp gönder';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Kankalar',
      'Love': 'Aşk',
      'Fun': 'Eğlence',
      'Cozy': 'Sıcacık',
      'other': 'Mevsimlik',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Başka fotoğraf';

  @override
  String get sendAnotherHint => 'Çıkartmaların ve yazın kalır.';

  @override
  String get sendLocationBuild =>
      'Konum bu sürümde hazır değil; uygulamayı durdurup yeniden çalıştır.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Kamera veya konum açılamadı ($error).';
  }

  @override
  String get sendLocationNotFound => 'Konumun bulunamadı. Tekrar dene.';

  @override
  String get sendAnonymous =>
      'İsimsiz gönderildi 🕵️ Hazır olunca Anılar’dan açıkla';

  @override
  String sendDone(String name, String emoji) {
    return 'Widget’ına gönderildi: $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Bugün $countString gönderim yaptın';
  }

  @override
  String sendLimitAd(String number) {
    return 'Duosy Plus ile ikiniz de sınırsız gönderin. Ya da bugün +$number için kısa bir reklam izle.';
  }

  @override
  String get sendLimitTomorrow =>
      'Duosy Plus ile ikiniz de sınırsız gönderin. Ya da yarın yine gönder.';

  @override
  String sendWatchAd(String number) {
    return '+$number için reklam izle';
  }

  @override
  String sendUnlocked(String number) {
    return 'Bugün için +$number gönderim açıldı';
  }

  @override
  String get sendSaveMemories => 'Anılar’a da kaydet';

  @override
  String get sendSecret => 'Gizli hayran olarak gönder 🕵️';

  @override
  String sendSecretHint(String name) {
    return 'Sen açıklayana kadar $name senden geldiğini bilmez';
  }

  @override
  String sendToWidget(String name) {
    return 'Widget’ına gönder: $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Bugün $left/$total hak kaldı';
  }

  @override
  String get sendNote => 'Not';

  @override
  String get sendDoodle => 'Çizim';

  @override
  String get sendLocation => 'Konum';

  @override
  String get sendPhotoHint =>
      'Boyut için iki parmak kullan, taşımak için sürükle, sığdırmak veya doldurmak için çift dokun';

  @override
  String get sendStickerHint =>
      'Çıkartmayı taşımak için sürükle, boyut için iki parmak kullan, kaldırmak için uzun bas';

  @override
  String get sendShareMoment => 'Bir an paylaş';

  @override
  String get sendRotate => 'Döndür';

  @override
  String get sendAddSticker => 'Çıkartma ekle';

  @override
  String get sendOtherPhoto => 'Başka fotoğraf seç';

  @override
  String get sendPenSize => 'Kalem kalınlığı';

  @override
  String get sendEraser => 'Silgi';

  @override
  String get sendDrawOver => 'Fotoğrafın üstüne çiz';

  @override
  String get sendRemovePhoto => 'Fotoğrafı kaldır';

  @override
  String get sendWhere => 'Nerede olduğunu göster';

  @override
  String get sendWhereHint =>
      'Bir fotoğraf çek; yerini ve saatini üstüne damgalayalım.';

  @override
  String get sendOpenCamera => 'Kamerayı aç';

  @override
  String get sendUpdateLocation => 'Konumu güncelle';

  @override
  String get sendRetake => 'Yeniden çek';

  @override
  String get sendFinding => 'Konumun bulunuyor…';

  @override
  String get sendNoLocation => 'Konum kullanılamıyor';

  @override
  String get sendHere => 'Şu an buradayım';

  @override
  String get sendPenColour => 'Kalem rengi';

  @override
  String get sendCaption => 'Yazı ekle';

  @override
  String get sendWriteSweet => 'Tatlı bir şey yaz…';

  @override
  String sendBackground(String name) {
    return 'Arka plan $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Yuvarlak',
      'serif': 'Tırnaklı',
      'other': 'Eş aralıklı',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Anılar';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Fotoğraf',
      'note': 'Not',
      'doodle': 'Çizim',
      'location': 'Konum',
      'other': 'Anı',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha buna bayıldım 😂';

  @override
  String get memStart => 'Anı defteriniz burada başlıyor';

  @override
  String get memStartBody =>
      'İkinizin gönderdiği her şey ay ay burada saklanır.';

  @override
  String get memSend => 'Bir şey gönder';

  @override
  String get memAdmirer => 'Gizli bir hayran 🕵️';

  @override
  String get commonShare => 'Paylaş';

  @override
  String get memTakeBack => 'Geri çek';

  @override
  String get memTakeBackTitle => 'Bu geri çekilsin mi?';

  @override
  String memTakeBackBody(String name) {
    return 'İkinizden de kaybolur, widget’ından da: $name.';
  }

  @override
  String get memTakenBack => 'Geri çekildi';

  @override
  String get memNotFound => 'Bulunamadı';

  @override
  String get memYouRevealed => 'Kendini açıkladın 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Gizli hayranın $name imiş 💘';
  }

  @override
  String get memGuess => 'Gizli bir hayrandan… kim acaba? 👀';

  @override
  String get memSentSecret => 'İsimsiz gönderildi · Sen olduğunu açıkla';

  @override
  String get memRevealTitle => 'Kendini açıklayacak mısın?';

  @override
  String memRevealBody(String name) {
    return '$name bunun senden geldiğini öğrenecek.';
  }

  @override
  String get memReveal => 'Açıkla';

  @override
  String get memRevealed => 'Açıklandı! 💘';

  @override
  String get calTitle => 'Takvimimiz';

  @override
  String get commonAdd => 'Ekle';

  @override
  String get calComingUp => 'Yaklaşanlar';

  @override
  String get calTodayBang => 'Bugün!';

  @override
  String get calNothing => 'Plan yok';

  @override
  String get calNothingHint => 'Birlikte bir şey planlamak için dokun 💫';

  @override
  String get calPlanSomething => 'Bir şey planla';

  @override
  String get calPrevMonth => 'Önceki ay';

  @override
  String get calNextMonth => 'Sonraki ay';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString etkinlik',
      one: '$countString etkinlik',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$name için $time';
  }

  @override
  String get calDeleteTitle => 'Silinsin mi?';

  @override
  String calDeleteBody(String title) {
    return '“$title” ikiniz için de kaldırılacak.';
  }

  @override
  String calUntilIn(String date) {
    return 'bitiş: $date';
  }

  @override
  String get calAllDay => 'Tüm gün';

  @override
  String get calAllDayIn => 'tüm gün';

  @override
  String get calEveryYearIn => 'her yıl';

  @override
  String get calOnlineIn => 'çevrimiçi';

  @override
  String get calInPersonIn => 'yüz yüze';

  @override
  String calDaysShort(String days) {
    return '$days g';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Sil: $title';
  }

  @override
  String get unitMin => 'dk';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'saat',
      one: 'saat',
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
      other: 'gün',
      one: 'gün',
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
      other: 'hafta',
      one: 'hafta',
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
      other: '$countString dakika',
      one: '$countString dakika',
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
      other: '$countString saat',
      one: '$countString saat',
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
      other: '$countString hafta',
      one: '$countString hafta',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'Tam zamanında';

  @override
  String get remindOnDay => 'Aynı gün';

  @override
  String get remindAtTimeIn => 'tam zamanında';

  @override
  String get remindOnDayIn => 'aynı gün';

  @override
  String remindBefore(String span) {
    return '$span önce';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün önce, saat $time',
      one: '$countString gün önce, saat $time',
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
      other: '$countString gün önce, saat $time',
      one: '$countString gün önce, saat $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when, $clock';
  }

  @override
  String get remindTitle => 'Önceden hatırlat';

  @override
  String remindNow(String when, String again) {
    return 'Şimdi: $when, sonra tekrar $again.';
  }

  @override
  String remindBoth(String again) {
    return 'İkiniz de bildirim alırsınız, sonra tekrar $again.';
  }

  @override
  String get remindCustom => 'Özel';

  @override
  String remindWholeDays(String when) {
    return 'Tüm gün süren etkinliklerde hatırlatma gün olarak verilir: $when';
  }

  @override
  String get calPickEmoji => 'Emoji seç';

  @override
  String get calPickEmojiHint => 'Takvimde ve geri sayımda görünür';

  @override
  String get calPlanWhat => 'Plan ne?';

  @override
  String get calChangeEmoji => 'Emojiyi değiştir';

  @override
  String get calPlaceOnline => 'Arama bağlantısı veya uygulama (isteğe bağlı)';

  @override
  String get calPlace => 'Nerede (isteğe bağlı)';

  @override
  String get calSetNotes => 'Notlar';

  @override
  String get calSetYearly => 'Her yıl';

  @override
  String get calSetCountdown => 'Geri sayım';

  @override
  String get calMoreDate => 'Notlar, tekrar, geri sayım';

  @override
  String get calMoreAll => 'Yer, notlar, tekrar, geri sayım';

  @override
  String get calNameFirst => 'Önce bir ad ver';

  @override
  String get calHintDate => 'Ece’nin yerinde akşam yemeği';

  @override
  String get calHintTrip => 'Kapadokya gezisi';

  @override
  String get calHintCall => 'Uzun arama';

  @override
  String get calHintBirthday => 'Can’ın doğum günü';

  @override
  String get calHintOther => 'Neler oluyor?';

  @override
  String get calAddOurs => 'Takvimimize ekle';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Takılma planla',
      'other': 'Buluşma planla',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Takvime ekle';

  @override
  String get calPassed => 'Bu zaman geçmiş. Değiştirmek için dokun.';

  @override
  String calTheirsNote(String theirs) {
    return 'Onun saatiyle $theirs. Hatırlatmalar ikinize de aynı anda gelir.';
  }

  @override
  String get calInPerson => 'Yüz yüze';

  @override
  String get calOnline => 'Çevrimiçi';

  @override
  String get calRemindUs => 'Bize hatırlat';

  @override
  String get calAlarm => 'Alarm olarak çal';

  @override
  String get calAlarmHint => 'Kapatılana kadar iki telefon da çalar';

  @override
  String calRings(String when) {
    return 'Telefonlarınız $when çalar, internet olmasa bile.';
  }

  @override
  String calNotified(String when) {
    return 'İkiniz de $when bildirim alırsınız.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'İkiniz de $when bildirim alırsınız, sonra tekrar $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'O gün saat $clock olunca iki ekranda da sessizce açılır.';
  }

  @override
  String get calOpensTime => 'Zamanı gelince iki ekranda da sessizce açılır.';

  @override
  String get calMore => 'Diğer seçenekler';

  @override
  String get calRepeats => 'Her yıl tekrarla';

  @override
  String get calRepeatsHint => 'Doğum günleri, yıl dönümleri';

  @override
  String get calShowCountdown => 'Geri sayım olarak göster';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ücretsiz plana $countString geri sayım dahil',
      one: 'Ücretsiz plana $countString geri sayım dahil',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'Ana sayfada ve geri sayım widget’ında büyük görünür';

  @override
  String get calNotesHint => 'Notlar (isteğe bağlı)';

  @override
  String get remindTooClose => 'Çok yakın: ikinize de o gün hatırlatılacak';

  @override
  String get remindPassed => 'Bu zaman geçti';

  @override
  String get remindHelpOn => 'Hatırlatma günü';

  @override
  String get remindHelpAt => 'Hatırlatma saati';

  @override
  String get remindErrBefore => 'Etkinlikten önce bir zaman seç';

  @override
  String get remindErrMax => 'En fazla 60 gün öncesini seç';

  @override
  String get remindErrPassed => 'Bu zaman geçti bile';

  @override
  String get remindErrMidnight => 'Gece yarısından sonra bir saat seç';

  @override
  String get remindAskDays => 'İkinize de kaç gün önce haber verelim?';

  @override
  String get remindAskLong => 'İkinize de ne kadar önce haber verelim?';

  @override
  String get remindLongHint => 'Ne kadar önce';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'dakika',
      'hours': 'saat',
      'other': 'gün',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'En fazla 60 gün seç';

  @override
  String get remindOrDay => 'Ya da gün ve saat seç';

  @override
  String get remindOrDate => 'Ya da tarih ve saat seç';

  @override
  String get commonSet => 'Ayarla';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Buluşma',
      'hangout': 'Takılma',
      'meetup': 'Görüşme',
      'trip': 'Gezi',
      'call': 'Arama',
      'birthday': 'Doğum günü',
      'anniversary': 'Yıl dönümü',
      'other': 'Diğer',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'Ne zaman?';

  @override
  String get whenTime => 'Belli bir saatte';

  @override
  String get whenDays => 'Birkaç gün';

  @override
  String whenFrom(String date) {
    return 'Başlangıç: $date';
  }

  @override
  String whenUntil(String date) {
    return 'Bitiş: $date';
  }

  @override
  String get whenHour => 'Saat';

  @override
  String get whenMinute => 'Dakika';

  @override
  String get opensReady => 'Açılmaya hazır';

  @override
  String opensWhen(String when) {
    return 'Açılış: $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return '$name için açılış: $when';
  }

  @override
  String opensMin(String minutes) {
    return '$minutes dk sonra';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün sonra',
      one: '$countString gün sonra',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'bugün $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'yarın $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day $time';
  }

  @override
  String timeTheirs(String time) {
    return 'onun saatiyle $time';
  }

  @override
  String get photoAdd => 'Fotoğraf ekle';

  @override
  String get photoChange => 'Fotoğrafı değiştir';

  @override
  String get capsuleFailed => 'Açılamadı. Daha sonra tekrar dene.';

  @override
  String get lettersTitle => 'Gelecekten mektuplar';

  @override
  String get lettersEmpty => 'Geleceğe yaz';

  @override
  String lettersEmptyBody(String name) {
    return '$name için bir mektup, fotoğraf veya söz mühürle. Seçtiğin gün açılır: bir yıl dönümü, bir gezi ya da sıradan bir salı.';
  }

  @override
  String get lettersWrite => 'Mektup yaz';

  @override
  String lettersForYou(String name) {
    return 'Sana yazan: $name';
  }

  @override
  String letterFrom(String name) {
    return 'Mektup · $name';
  }

  @override
  String letterFor(String name) {
    return 'Mektup, $name için';
  }

  @override
  String letterOpened(String date) {
    return 'Açıldı: $date';
  }

  @override
  String get lettersByYou => 'Senin yazdıkların';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name okudu: $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'İletildi, $name açsın diye bekliyor';
  }

  @override
  String get letterTitleMiss => 'Beni özleyince aç';

  @override
  String get letterTitleSad => 'Üzgün olunca aç';

  @override
  String get letterTitleSleep => 'Uyuyamayınca aç';

  @override
  String get letterTitleFriends => 'Arkadaşlık yıl dönümümüzde aç';

  @override
  String get letterTitleCouple => 'Yıl dönümümüzde aç';

  @override
  String get letterTitleLaugh => 'Gülmeye ihtiyacın olunca aç';

  @override
  String get letterTitleBirthday => 'Doğum gününde aç';

  @override
  String get letterTomorrow => 'Yarın';

  @override
  String get letterInWeek => 'Bir hafta sonra';

  @override
  String get letterInMonth => 'Bir ay sonra';

  @override
  String get letterInYear => 'Bir yıl sonra';

  @override
  String get letterOurFriends => 'Arkadaşlık yıl dönümümüz 👯';

  @override
  String get letterOurCouple => 'Yıl dönümümüz 💞';

  @override
  String get letterWhenHelp => 'Ne zaman açılsın?';

  @override
  String get letterFuture => 'Gelecekte bir an seç';

  @override
  String get letterChoose => 'Ne zaman açılacağını seç';

  @override
  String letterSealed(String emoji, String when) {
    return 'Mühürlendi $emoji açılış: $when';
  }

  @override
  String get letterEnvelope => 'Zarfın üstünde';

  @override
  String get letterYours => 'Mektubun';

  @override
  String letterDear(String name) {
    return 'Sevgili $name,';
  }

  @override
  String get letterPhoto => 'İçine bir fotoğraf koy';

  @override
  String get letterWhen => 'Ne zaman açılıyor?';

  @override
  String get letterPickDate => 'Tarih seç';

  @override
  String get letterSeal => 'Mektubu mühürle';

  @override
  String letterSealHint(String name) {
    return 'Açılana kadar $name zarfı görür ama içindekini göremez.';
  }

  @override
  String get letterTitle => 'Mektup';

  @override
  String get letterGone => 'Bu mektup artık yok';

  @override
  String get letterGoneBody => 'Silinmiş; burada açılacak bir şey yok.';

  @override
  String get letterMe => 'Ben';

  @override
  String letterYoursFor(String name) {
    return 'Mektubun, $name için';
  }

  @override
  String get letterDelete => 'Mektubu sil';

  @override
  String get letterDeleteTitle => 'Bu mektup silinsin mi?';

  @override
  String letterDeleteBody(String name) {
    return '$name bunu almayacak.';
  }

  @override
  String get letterYou => 'sen';

  @override
  String get letterShare => 'Bu mektubu paylaş';

  @override
  String get letterNoPeek => 'Gizlice bakmak yok! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n g';
  }

  @override
  String letterLeftHours(String n) {
    return '$n sa';
  }

  @override
  String letterLeftMin(String n) {
    return '$n dk';
  }

  @override
  String letterSealedUntil(String date) {
    return 'Mühürlü: $date';
  }

  @override
  String letterToGo(String left) {
    return '$left kaldı';
  }

  @override
  String letterWritten(String date) {
    return 'Yazıldı: $date';
  }

  @override
  String get letterOpen => 'Mektubu aç';

  @override
  String letterShareText(String emoji, String url) {
    return 'Gününü beklemiş bir mektup $emoji\nDuosy, çiftler ve en yakın arkadaşlar için bir uygulama: şimdi bir mektup yaz, seçtiğin gün açılsın. Sevdiğinle dene: $url';
  }

  @override
  String get letterSharePicture => 'İnsanların göreceği görsel bu';

  @override
  String get plusBanner =>
      'Duosy Plus ile ikiniz için de sınırsız gönderim ve daha fazlası ✨';

  @override
  String get todoNewList => 'Yeni liste';

  @override
  String get todoEditList => 'Listeyi düzenle';

  @override
  String get todoNewListHint =>
      'Market, gezi hazırlığı, ev… her biri için bir liste';

  @override
  String get todoEditListHint => 'Adını değiştir veya yeni bir emoji seç';

  @override
  String get todoListExample => 'Market, gezi hazırlığı…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Listeyi kaydet';

  @override
  String get todoDeleteList => 'Listeyi sil';

  @override
  String commonDeleteNamed(String title) {
    return '“$title” silinsin mi?';
  }

  @override
  String get todoDeleteListBody => 'İçindeki görevler de ikiniz için silinir.';

  @override
  String get todoTitle => 'Yapılacaklarımız';

  @override
  String get todoNewTask => 'Yeni görev';

  @override
  String get todoEditTask => 'Görevi düzenle';

  @override
  String get todoForWho => 'Senin, onun veya ikiniz için';

  @override
  String get todoShowAll => 'Hepsini göster';

  @override
  String get todoShowMine => 'Yalnızca benimkileri göster';

  @override
  String get commonAll => 'Tümü';

  @override
  String get todoToDo => 'Yapılacak';

  @override
  String todoForYou(String num) {
    return 'Senin için $num';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num gecikmiş';
  }

  @override
  String get todoAllDone => 'Hepsi bitti!';

  @override
  String todoLeft(String num) {
    return '$num görev var';
  }

  @override
  String get todoTeamwork => 'Burada bir şey kalmadı. Harika ekip işi 💜';

  @override
  String get todoJustYours => 'Yalnızca senin görevlerin';

  @override
  String get todoTogether => 'Birlikte tek tek bitirin';

  @override
  String get todoNoneYou => 'Sana bir şey yok!';

  @override
  String get todoNone => 'Yapılacak bir şey yok!';

  @override
  String get todoNoneBody => 'Kendin, onun veya ikiniz için bir görev ekle.';

  @override
  String get todoBoth => 'İkimiz';

  @override
  String get todoFirst => 'İlk görevini ekle';

  @override
  String get commonAllDoneHere => 'Burada hepsi bitti';

  @override
  String get todoTicked => 'Bu listedeki her şey tamamlandı';

  @override
  String todoDoneCount(String num) {
    return 'Biten ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Gecikmiş · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$name yaptı';
  }

  @override
  String get todoMarkUndone => 'Yapılmadı olarak işaretle';

  @override
  String get todoMarkDone => 'Yapıldı olarak işaretle';

  @override
  String get todoAdd => 'Görev ekle';

  @override
  String get todoWeekend => 'Bu hafta sonu';

  @override
  String get todoWhat => 'Ne yapılacak?';

  @override
  String get todoList => 'Liste';

  @override
  String get todoWho => 'Kim yapıyor?';

  @override
  String get commonWhen => 'Ne zaman?';

  @override
  String get todoNoDate => 'Tarih yok';

  @override
  String get todoAddTask => 'Görevi ekle';

  @override
  String get todoDeleteTask => 'Görevi sil';

  @override
  String get wishTitle => 'İstek listesi';

  @override
  String get wishTogether => 'Birlikte';

  @override
  String get wishGifts => 'Hediyeler';

  @override
  String get wishIdeas => 'Denenecek fikirler';

  @override
  String get wishNothing => 'Henüz bir şey yok';

  @override
  String get wishAddBelow => 'Aşağıdaki düğmeyle ekle';

  @override
  String get wishAllDone => 'Bu listedeki her şeyi birlikte yaptınız';

  @override
  String wishTheirs(String name) {
    return '$name neler istiyor';
  }

  @override
  String get wishHint => 'Bu listenin varlığını çaktır 😉';

  @override
  String get wishYours => 'Senin istediklerin';

  @override
  String get wishAddLove => 'Almak isteyeceğin şeyleri ekle';

  @override
  String wishOnlyYou(String name) {
    return 'Yalnızca sen düzenleyebilirsin. $name listeyi görür.';
  }

  @override
  String get wishDreamsDone => 'Tüm hayaller gerçekleşti!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Denenecek $countString fikir',
      one: 'Denenecek $countString fikir',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Birini seç ve gerçekleştir 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'Şimdiye dek birlikte $num tamamlandı $emoji';
  }

  @override
  String get wishSecretTitle => 'Gizli hediye listesi 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name bir hediyeyi gizlice “Bunu ben alacağım” diye işaretleyebilir. Hangisi olduğunu asla görmezsin.';
  }

  @override
  String get wishDream => 'Yapılacak şeyler hayal et';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Denenecek restoranlar, gidilecek yerler, takılma fikirleri, deneyimler. Buraya ekleyin ve birlikte tamamlayın.',
      'other': 'Denenecek restoranlar, gidilecek yerler, buluşma fikirleri, deneyimler. Buraya ekleyin ve birlikte tamamlayın.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'İstek ekle';

  @override
  String get wishOrStart => 'Ya da şununla başla…';

  @override
  String wishDoneTogether(String num) {
    return 'Birlikte yapılanlar ($num)';
  }

  @override
  String get wishClaimed => 'Bunu sen alıyorsun 🤫';

  @override
  String get wishClaim => 'Bunu ben alacağım';

  @override
  String get wishGot => 'Aldım 🎉';

  @override
  String get wishDone => 'Bitti ✓';

  @override
  String get wishIGot => 'Bana geldi';

  @override
  String get wishWeDid => 'Başardık!';

  @override
  String get commonOpenLink => 'Bağlantıyı aç';

  @override
  String get wishAddGift => 'Hediye isteği ekle';

  @override
  String get wishDeleteTitle => 'Bu istek silinsin mi?';

  @override
  String get commonRemovedBoth => 'İkiniz için de kaldırılır.';

  @override
  String get wishNewGift => 'Yeni hediye isteği';

  @override
  String get wishNew => 'Yeni istek';

  @override
  String get wishGiftIdea => 'Hediye fikri';

  @override
  String get wishEdit => 'İsteği düzenle';

  @override
  String get wishKind => 'Ne tür?';

  @override
  String get wishGiftForMe => 'Bana hediye';

  @override
  String get wishOnlyYouTitle => 'Yalnızca sen düzenleyebilirsin';

  @override
  String wishCanSay(String name) {
    return '$name gizlice “Bunu ben alacağım” diyebilir.';
  }

  @override
  String get wishWhatGift => 'Ne almak isterdin?';

  @override
  String get wishWhichRestaurant => 'Hangi restoran?';

  @override
  String get wishWhereTo => 'Nereye?';

  @override
  String get wishWhatIsIt => 'Nedir?';

  @override
  String get wishNotes => 'Notlar (beden, renk, neden…)';

  @override
  String get wishLink => 'Bağlantı (isteğe bağlı)';

  @override
  String get wishPrice => 'Fiyat (isteğe bağlı)';

  @override
  String get wishAddTo => 'İstek listesine ekle';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Nasıl bir takılma?',
      'other': 'Nasıl bir buluşma?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Bir fikir seç veya kendin planla';

  @override
  String get dateGoalHangout => 'Takılma hedefiniz';

  @override
  String get dateGoalDate => 'Buluşma hedefiniz';

  @override
  String get dateOftenHangout => 'Ne sıklıkta takılmak istersiniz?';

  @override
  String get dateOftenDate => 'Ne sıklıkta baş başa buluşmak istersiniz?';

  @override
  String get datePerWeek => 'Haftada';

  @override
  String get datePerMonth => 'Ayda';

  @override
  String get dateFewer => 'Azalt';

  @override
  String get dateMore => 'Artır';

  @override
  String get dateSaveGoal => 'Hedefi kaydet';

  @override
  String get dateRemoveGoal => 'Hedefi kaldır';

  @override
  String get dateHangouts => 'Takılmalar';

  @override
  String get dateNight => 'Baş başa';

  @override
  String get dateThisMonth => 'bu ay';

  @override
  String get dateHangoutsIn => 'takılma';

  @override
  String get dateDatesIn => 'buluşma';

  @override
  String get dateSoFar => 'şimdiye dek buluşma';

  @override
  String get dateAvg => 'ort. puan';

  @override
  String get dateHow => 'Nasıldı?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Takılmanızı puanla, sadece ikiniz görürsünüz',
      'other': 'Buluşmanızı puanla, sadece ikiniz görürsünüz',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Takvim';

  @override
  String get dateOurHangouts => 'Takılmalarımız';

  @override
  String get dateOurDates => 'Buluşmalarımız';

  @override
  String get datePlanHangout => 'Takılma planla';

  @override
  String get datePlanDate => 'Buluşma planla';

  @override
  String get dateSetHangout => 'Takılma hedefi koy';

  @override
  String get dateSetDate => 'Buluşma hedefi koy';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Örneğin haftada bir takılma. Takibini birlikte yaparız.',
      'other': 'Örneğin haftada bir buluşma. Takibini birlikte yaparız.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Hedef koy';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Bu ayın hedefi tamam! $emoji',
      'other': 'Bu haftanın hedefi tamam! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Bu ay $n tane daha planlı',
      'other': 'Bu hafta $n tane daha planlı',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Bu ay $n kaldı',
      'other': 'Bu hafta $n kaldı',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 Üst üste $n ay',
      'other': '🔥 Üst üste $n hafta',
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
      other: 'Ayda $countString takılma',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haftada $countString takılma',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ayda $countString buluşma',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haftada $countString buluşma',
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
      other: '$countString kalp',
      one: '$countString kalp',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Harika geçmiş gibi $emoji';
  }

  @override
  String get dateNoted => 'Teşekkürler! Bir dahakine not ettik';

  @override
  String get dateNoneHangout => 'Henüz takılma planı yok';

  @override
  String get dateNoneDate => 'Henüz buluşma planı yok';

  @override
  String get datePutIn => 'Bir fikir seç ve takvime koy 💫';

  @override
  String get dateFromWish => 'İstek listenden';

  @override
  String get dateIdeas => 'Fikirler';

  @override
  String get dateOwn => 'Kendi fikrim';

  @override
  String get surTitle => 'Beni şaşırt';

  @override
  String surFor(String name) {
    return 'Sürpriz yap: $name';
  }

  @override
  String get surForYou => 'Sana gelenler';

  @override
  String get surUnwrapped => 'Açılanlar';

  @override
  String get surSent => 'Gönderdiklerin';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name açtı $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'İletildi: $date';
  }

  @override
  String surArrives(String when) {
    return 'Sürpriz olarak gelecek: $when';
  }

  @override
  String get surCallOffTitle => 'Bu sürprizden vazgeçilsin mi?';

  @override
  String surCallOffBody(String name) {
    return 'Gitmeyecek. $name geleceğini hiç bilmedi.';
  }

  @override
  String get surCallOff => 'Vazgeç';

  @override
  String get surCalledOff => 'Vazgeçildi';

  @override
  String surSentYou(String name) {
    return '$name sana bir sürpriz gönderdi!';
  }

  @override
  String get surTap => 'Açmak için dokun';

  @override
  String surFrom(String name, String emoji) {
    return 'Gönderen: $name $emoji';
  }

  @override
  String get surHeartBack => 'Karşılık olarak kalp gönder';

  @override
  String get surScheduled => 'Planlandı 🤫 Hiç beklemeyecek';

  @override
  String get surSentToast => 'Sürpriz gönderildi 🎁';

  @override
  String surNoteFor(String name) {
    return 'Gizli bir not, $name için…';
  }

  @override
  String get surPickPhoto => 'Fotoğraf seç';

  @override
  String get surMessage => 'Mesaj ekle (isteğe bağlı)';

  @override
  String get surCompliment => 'Bir iltifat yaz';

  @override
  String get surOrPick => 'Ya da birini seç';

  @override
  String get surNow => 'Hemen şimdi';

  @override
  String get surThem => 'Şaşırt';

  @override
  String surRandom(String name) {
    return 'Önümüzdeki 24 saat içinde rastgele bir anda gelir. $name zamanını bilmez.';
  }

  @override
  String surStraight(String name) {
    return '$name hemen alır.';
  }

  @override
  String get surSchedule => 'Sürprizi planla';

  @override
  String get surSend => 'Sürprizi gönder';

  @override
  String get timeFriends => 'Arkadaşlık zaman çizgimiz';

  @override
  String get timeLove => 'Aşk zaman çizgimiz';

  @override
  String get timeFriendsHint =>
      'Önemli anları ekleyin: tanıştığınız gün, ilk geziniz, hâlâ güldüğünüz geceler. İkiniz de ekleyip düzenleyebilirsiniz.';

  @override
  String get timeLoveHint =>
      'Önemli anları ekleyin: ilk konuşmanız, ilk buluşmanız, geziler, her şeyin değiştiği gün. İkiniz de ekleyip düzenleyebilirsiniz.';

  @override
  String get timeAdd => 'An ekle';

  @override
  String get timeDelete => 'Bu an silinsin mi?';

  @override
  String get commonGoneBoth => 'İkiniz için de kaybolur.';

  @override
  String get timeEdit => 'Anı düzenle';

  @override
  String get timeNew => 'Yeni an';

  @override
  String get timeWhat => 'Ne oldu?';

  @override
  String get timeStory => 'Hikâyesi (isteğe bağlı)';

  @override
  String get timeAddOurs => 'Zaman çizgimize ekle';

  @override
  String get timeTapDate => 'Tarihi değiştirmek için dokun';

  @override
  String get togTitle => 'Birlikte';

  @override
  String get togQuestion => 'Günün sorusu';

  @override
  String get togNewEvery => 'Her sabah yeni bir soru';

  @override
  String get togRevealedAnswers => 'Açıldı: iki yanıtı da gör';

  @override
  String commonWaitingFor(String name) {
    return '$name bekleniyor';
  }

  @override
  String get togKnowMe => 'Beni ne kadar tanıyorsun?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seni bekleyen $countString oyun var',
      one: 'Seni bekleyen $countString oyun var',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Kendin hakkında yanıtla, $name tahmin etsin';
  }

  @override
  String get togAdmirer => 'Gizli hayran';

  @override
  String togAdmirerBody(String name) {
    return '$name için isimsiz bir not veya fotoğraf gönder, sonra kendini açıkla';
  }

  @override
  String get togPast => 'Geçmiş sorular';

  @override
  String get commonSeeAll => 'Tümünü gör';

  @override
  String get togChat => 'Sohbet';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString yeni mesaj · $name',
      one: '$countString yeni mesaj · $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Mesajlar, fotoğraflar ve sesli notlar, sadece ikinize';

  @override
  String get togNightRitual => 'İyi geceler ritüeli';

  @override
  String get togBothSaid => 'İkiniz de iyi geceler dediniz 💫';

  @override
  String togSaidTurn(String name) {
    return '$name iyi geceler dedi. Sıra sende!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'İyi geceler mesajları, en güzel anlar ve bir sarılma',
      'other': 'İyi geceler mesajları, en güzel anlar ve bir öpücük',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => 'Seni sevmemin 100 nedeni';

  @override
  String get reasonsSpecial => 'Özel olmanın 100 nedeni';

  @override
  String togNewReason(String name) {
    return '$name yeni bir neden yazdı, seni bekliyor!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num/100 · $name · her gün bir tane açılır';
  }

  @override
  String get togLetters => 'Gelecekten mektuplar';

  @override
  String get togLetterOpened => 'Sana bir mektup az önce açıldı!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seni bekleyen $countString mühürlü mektup var',
      one: 'Seni bekleyen $countString mühürlü mektup var',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return '$name için sonra açılacak bir şey yaz';
  }

  @override
  String get togToUnwrap => 'Açılacak bir sürprizin var!';

  @override
  String get togSurBody => 'Gizli notlar, fotoğraflar, iltifatlar ve hediyeler';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'İlk sohbet, ilk gezi, her büyük an',
      'other': 'İlk sohbet, ilk buluşma, her büyük an',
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
      other: 'Şimdiye dek $countString an',
      one: 'Şimdiye dek $countString an',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Arkadaşlık köşesi';

  @override
  String get shrineLove => 'Aşk köşesi';

  @override
  String togShrineBuilt(String name) {
    return '$name sana bir köşe hazırladı ✨';
  }

  @override
  String togShrineBody(String name) {
    return '$name için küçük bir yer';
  }

  @override
  String get alwaysTitle => 'Hep yanımda';

  @override
  String get togCalendar => 'Takvimimiz';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Takılmalar, geziler, doğum günleri ve geri sayımlar',
      'other': 'Buluşmalar, geziler, doğum günleri ve geri sayımlar',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'bugün';

  @override
  String get lowTomorrow => 'yarın';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gün sonra',
      one: '$countString gün sonra',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · bu ay şimdiye dek $n',
      'other': '$goal · bu hafta şimdiye dek $n',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Sıradaki: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '$name ile takılma planla, yüz yüze veya çevrimiçi',
      'other': '$name ile buluşma planla, yüz yüze veya çevrimiçi',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody =>
      'Ev işleri, geziler ve planlar için ortak listeler';

  @override
  String togOpen(String num) {
    return '$num açık';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num açık · $num2 senin';
  }

  @override
  String get insightsTitle => 'İçgörülerimiz';

  @override
  String get togInsightsBody =>
      'Dönüm noktaları, ruh halleri ve kim ne yapıyor';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Hediyeler, restoranlar, geziler ve takılma fikirleri',
      'other': 'Hediyeler, restoranlar, geziler ve buluşma fikirleri',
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
      other: 'Gerçekleşecek $countString istek',
      one: 'Gerçekleşecek $countString istek',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Bitkiniz';

  @override
  String togStreak(String num, String num2) {
    return '🔥 $num günlük seri · en iyi $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString yeni mesaj',
      one: '$countString yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'Gönderen: $name';
  }

  @override
  String get togReadLetter => 'Mektubunu oku';

  @override
  String togLetterFrom(String name) {
    return 'Yazan $name, az önce açıldı';
  }

  @override
  String get togUnwrap => 'Sürprizini aç';

  @override
  String get togIsToday => 'Bugün';

  @override
  String get togYourTurn => 'Oynama sırası sende';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name ile $countString oyun bekliyor',
      one: '$name ile $countString oyun bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Günün sorusunu yanıtla';

  @override
  String get togNightBack => 'Sen de iyi geceler de';

  @override
  String togAlready(String name) {
    return '$name çoktan dedi';
  }

  @override
  String get togOpenReason => 'Bugünün nedenini aç';

  @override
  String togNewOne(String name) {
    return 'Yeni bir tane · $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Senin için $countString görev',
      one: 'Senin için $countString görev',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Ortak listenizde';

  @override
  String togSayMiss(String name) {
    return '$name ne kadar özlendi, söyle';
  }

  @override
  String get togSecond => 'Bir saniye sürer';

  @override
  String get togForToday => 'Bugün için';

  @override
  String get togPlay => 'Oyun';

  @override
  String get togLove => 'Aşk';

  @override
  String get togPlan => 'Plan';

  @override
  String get togBothPick =>
      'İkiniz de ne kadar olduğunu seçin, sonra birlikte açın';

  @override
  String get togWhoMore => 'Açıldı: kim daha çok özlüyor, gör';

  @override
  String togWaitDots(String name) {
    return '$name bekleniyor…';
  }

  @override
  String togAnswered(String name) {
    return '$name yanıtladı. Sıra sende!';
  }

  @override
  String get togHowMiss => 'Beni ne kadar özledin?';

  @override
  String get togCollect => 'Yanıtlanan sorular burada toplanır.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Günlük Seri',
      one: '$countString Günlük Seri',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Seri başlat';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En iyi $best · $countString dondurma kaldı',
      one: 'En iyi $best · $countString dondurma kaldı',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Başlamak için bugün ikiniz de bir şey gönderin';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Dondurma korudu: $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a ve $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, dondurma korudu';
  }

  @override
  String plantStreak(String num) {
    return '🔥 $num günlük seri';
  }

  @override
  String get plantBest => 'En iyi seri';

  @override
  String get plantStage => 'Aşama';

  @override
  String get plantFreezes => 'Kalan dondurma';

  @override
  String get plantToday => 'Bugün';

  @override
  String get plantYou => 'Sen katıldın';

  @override
  String plantThem(String name) {
    return '$name katıldı';
  }

  @override
  String get plantCounts =>
      'Bir şey göndermek, kalbe dokunmak veya günün sorusunu yanıtlamak sayılır. Gece yarısından önce ikiniz de katılınca o gün sayılır.';

  @override
  String get plantFreezesTitle => 'Seri dondurmaları';

  @override
  String plantRefills(String date) {
    return 'Yenilenme: $date';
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
          'Ayda $countString dondurma alırsın$extra. Bir gün kaçarsa biri kendiliğinden kullanılır ve serin korunur. Kullanılmayanlar sonraki aya geçmez.',
      one:
          'Ayda $countString dondurma alırsın$extra. Bir gün kaçarsa biri kendiliğinden kullanılır ve serin korunur. Kullanılmayanlar sonraki aya geçmez.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (Plus ile 3)';

  @override
  String get plantGetMore => 'Plus ile daha çok dondurma al';

  @override
  String get plantMilestones => 'Dönüm noktaları';

  @override
  String get commonYear1 => '1 yıl';

  @override
  String plantYears(String num) {
    return '🌸 $num yıl';
  }

  @override
  String get plantHow => 'Bitki nasıl çalışır?';

  @override
  String get plantThirsty =>
      'Bitkiniz susadı. Canlandırmak için bugün ikiniz de katılın 💧';

  @override
  String get plantBloomKeep => 'Tam çiçek açtı 🌸 Serinizi birlikte sürdürün';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çiçek yılı $year: $countString gün kaldı 🌸',
      one: 'Çiçek yılı $year: $countString gün kaldı 🌸',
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
      other: 'Sonraki aşamaya $countString gün kaldı: $stage',
      one: 'Sonraki aşamaya $countString gün kaldı: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'dün';

  @override
  String plantEnded(String num, String day) {
    return '$num günlük seriniz $day bitti';
  }

  @override
  String get plantEndedBody =>
      'Dondurma kalmamıştı. Bitkiniz boyunu korudu, en iyi seriniz kayıtlı. Canlandırmak için bugün ikiniz de katılın.';

  @override
  String plantCovered(String day) {
    return 'Dondurma korudu: $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Hiçbir şey kaybolmadı: $num günlük seriniz güvende.';
  }

  @override
  String get plantTodayCounts => 'Bugün sayıldı!';

  @override
  String plantComeBack(String num) {
    return '$num gün yapmak için yarın yine gel.';
  }

  @override
  String get plantBothNeed => 'İkinizin de hâlâ katılması gerekiyor.';

  @override
  String plantTheyIn(String name) {
    return '$name katıldı. Sıra sende!';
  }

  @override
  String plantYouIn(String name) {
    return 'Sen katıldın. $name bekleniyor.';
  }

  @override
  String get plantRevive => 'Bitkinizi bugün canlandırın';

  @override
  String get plantStart => 'Serinizi bugün başlatın';

  @override
  String plantTimeLeft(String time) {
    return 'Bugün için $time kaldı';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num sa $num2 dk';
  }

  @override
  String plantM(String num) {
    return '$num dk';
  }

  @override
  String plantRisky(String who) {
    return '$who Dondurma kalmadı: bugün kaçarsa seri biter.';
  }

  @override
  String plantSafe(String who) {
    return '$who Bugün kaçarsa dondurma kendiliğinden kullanılır.';
  }

  @override
  String get plantG1 => 'Her gün ikiniz de katılın';

  @override
  String plantG1b(String name) {
    return 'Fotoğraf, not veya ses gönder, kalbe dokun ya da günün sorusunu yanıtla. Gece yarısından önce sen VE $name bunlardan birini yapınca o gün sayılır.';
  }

  @override
  String get plantG2 => 'Seriniz her gün bir artar';

  @override
  String get plantG2b =>
      'Aynı gün daha fazlasını yapmak eklemez. Birlikte bir gün = +1.';

  @override
  String get plantG3 => 'Bitki dönüm noktalarında büyür';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 ve 100 günde; 1 yılda (365 gün) tam çiçek açar. Asla küçülmez.';

  @override
  String get plantG4 => 'Akşam 8’de hatırlatma';

  @override
  String get plantG4b =>
      'Seriniz sürüyorsa ve biriniz henüz katılmadıysa nazik bir hatırlatma alır.';

  @override
  String get plantG5 => 'Bir gün mü kaçtı? Dondurma kurtarır';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Dondurma kendiliğinden kullanılır ve seriniz korunur (o gün artmaz). Her ay 3 dondurma alırsın. Ayın 1’inde yenilenir, sonraki aya geçmez.',
      'other': 'Dondurma kendiliğinden kullanılır ve seriniz korunur (o gün artmaz). Her ay 1 dondurma (Plus ile 3) alırsın. Ayın 1’inde yenilenir, sonraki aya geçmez.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Dondurma kalmadı mı? Bitki susar';

  @override
  String get plantG6b =>
      'Seri 0’a döner ve bitki solar. Asla ölmez, boyunu korur ve en iyi seriniz kayıtlı kalır. Canlandırmak için ertesi gün birlikte katılın. Yeni seriniz sıradaki dönüm noktasına ulaşınca yeniden büyür.';

  @override
  String get plantG7 => 'Bir yıldan sonra: çiçek yılları';

  @override
  String get plantG7b =>
      '365 günde bitki tam çiçek açar. Devam edin; birlikte geçen her ek yıl bir çiçek yılı kazandırır: 730 günde 2 yıl, 1.095 günde 3 yıl ve böyle sürer. Her birinde ikiniz de bildirim alırsınız.';

  @override
  String get plantHowTitle => 'Bitkiniz nasıl çalışır?';

  @override
  String get plantHowBody => 'Onu birlikte büyütürsünüz, her gün biraz.';

  @override
  String get commonGotIt => 'Anladım';

  @override
  String plantThirstyStage(String stage) {
    return '💧 Susamış $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Tam çiçek · $num. yıl';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Aşama $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Tahmin: $guess';
  }

  @override
  String get gameAnswer5 => 'Kendin hakkında 5 soru yanıtla';

  @override
  String gameSwap(String name) {
    return '$name yanıtlarını tahmin etmeye çalışır. Sonra yer değiştirin!';
  }

  @override
  String get gameStart => 'Yeni oyun başlat';

  @override
  String get gameMine => 'Sorularım';

  @override
  String get gameWriteOwn => 'Kendin yaz';

  @override
  String gameWritten(String num) {
    return '$num yazıldı';
  }

  @override
  String get gameSchedule => 'Takvim';

  @override
  String get gameNone => 'Henüz oyun yok.';

  @override
  String get gameAboutYou => 'Senin hakkında';

  @override
  String gameAbout(String name) {
    return '$name hakkında';
  }

  @override
  String get gameYourTurn => 'Sıra sende';

  @override
  String get gameScores => 'Puanların';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oyun',
      one: '$countString oyun',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num tam puan';
  }

  @override
  String gameYouKnow(String name) {
    return 'Sen → $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name → sen';
  }

  @override
  String get gameSAnswer => 'Kendin hakkında yanıtla';

  @override
  String gameSWaitAnswer(String name) {
    return '$name yanıtlasın diye bekleniyor';
  }

  @override
  String gameSGuess(String name) {
    return 'Yanıtlarını tahmin et: $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$name tahmin etsin diye bekleniyor';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Puan $num/$total';
  }

  @override
  String get gameSExpired => 'Süresi doldu · 2 gün kimse oynamadı';

  @override
  String get gameSYou => 'Sen iptal ettin';

  @override
  String gameSThey(String name) {
    return '$name iptal etti';
  }

  @override
  String get commonOff => 'Kapalı';

  @override
  String get commonSoon => 'Yakında';

  @override
  String get commonTomorrow => 'Yarın';

  @override
  String gameNext(String when) {
    return 'Sıradaki: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Sıradaki: $when · senin hakkında';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Sıradaki: $when · $name hakkında';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Beni ne kadar tanıyorsun? $name hakkında $num/$total yaptım. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Beni ne kadar tanıyorsun? $name benim hakkımda $num/$total yaptı. $verdict';
  }

  @override
  String get gameSent => 'Sohbete gönderildi';

  @override
  String get gameCancelTitle => 'Bu oyun iptal edilsin mi?';

  @override
  String get gameCancelBody =>
      'Kimse puan almaz. Dilediğin zaman yenisini başlatabilirsin.';

  @override
  String get gameCancel => 'Oyunu iptal et';

  @override
  String get gameKeep => 'Oynamaya devam et';

  @override
  String get gameNotFound => 'Oyun bulunamadı';

  @override
  String get gameNotFoundBody => 'Önceki bir bağlantıdan kalmış olabilir.';

  @override
  String get gameExpired => 'Bu oyunun süresi doldu';

  @override
  String get gameCancelled => 'Oyun iptal edildi';

  @override
  String get commonSending => 'Gönderiliyor…';

  @override
  String get gameGuessesSent => 'Tahminler gönderildi';

  @override
  String get gameGetting => 'Puanın alınıyor…';

  @override
  String get gameAllAnswered => 'Hepsi yanıtlandı';

  @override
  String get gameSendThem =>
      'Gönder ya da son yanıtını değiştirmek için geri dön.';

  @override
  String get gameSendMine => 'Yanıtlarımı gönder';

  @override
  String get gameChangeLast => 'Son yanıtımı değiştir';

  @override
  String gameAsked(String name) {
    return '$name sana sordu ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$name ne derdi?';
  }

  @override
  String get gamePrev => 'Önceki soru';

  @override
  String gameLeaveGuess(String name) {
    return 'Çıkabilirsin, oyun açık kalır. $name tahmin edince sana haber veririz.';
  }

  @override
  String get gameLeaveTurn =>
      'Çıkabilirsin, oyun açık kalır. Tahmin sırası sana gelince haber veririz.';

  @override
  String get gameLeave => 'Şimdilik çık';

  @override
  String gameV1(String emoji) {
    return 'Ruh eşleri! $emoji';
  }

  @override
  String get gameV2 => 'Neredeyse kusursuz ✨';

  @override
  String get gameV3 => 'Epey yakın 😊';

  @override
  String get gameV4 => 'Öğrenecek şeyler var 😅';

  @override
  String get gameV5 => 'Derin bir sohbet zamanı 🙈';

  @override
  String get gameYouScored => 'Senin puanın';

  @override
  String gameTheyScored(String name) {
    return '$name · puan';
  }

  @override
  String get gameAnswers => 'Yanıtlar';

  @override
  String get gameShare => 'Sonucu paylaş';

  @override
  String gameShareText(String link) {
    return 'Birbirimizi ne kadar tanıyoruz? Çiftler ve en yakın arkadaşlar için bir uygulama olan Duosy’de oynadık. Sevdiğinle dene: $link';
  }

  @override
  String get gameToChat => 'Sohbete gönder';

  @override
  String get gameAgain => 'Tekrar oyna: yanıt sırası sende';

  @override
  String get gsWhich => 'Hangi sorular?';

  @override
  String get gsGuesses => 'Partnerin yanıtlarını tahmin eder.';

  @override
  String get gs5of100 => '100 sorumuzdan 5’i, her seferinde yenileri';

  @override
  String get gsWriteFirst => 'Önce kendi sorularını yaz';

  @override
  String get gsUpTo5 =>
      'Kendininkilerden en fazla 5 seç. Gerisini biz tamamlarız';

  @override
  String get gs2plus3 => 'Senden 2 + bizden 3';

  @override
  String get gsWriteOne => 'Önce kendi sorunu yaz';

  @override
  String gsPickUpTo(String num) {
    return 'En fazla $num seç';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num seçildi · bizden $num2 ile 5 olur';
  }

  @override
  String get gsPicked5 => '5 seçildi · hepsi senin';

  @override
  String get gsPickOne => 'En az birini seç';

  @override
  String get gsStart => 'Oyunu başlat';

  @override
  String get gsNew => 'Yeni soru';

  @override
  String get gsAskSelf => 'Kendin hakkında sor';

  @override
  String gsAskSelfBody(String name) {
    return 'Yanıtını yalnızca senin bildiğin sorular yaz. $name bunları oyunda tahmin eder.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Bunları yalnızca sen görürsün. $name oyunda karşılaşır.';
  }

  @override
  String get gsTapTrue => 'Şimdi senin için doğru olan yanıta dokun';

  @override
  String get gsWriteQ => 'Soruyu yaz';

  @override
  String get gsFillAll => 'Tüm seçenekleri doldur';

  @override
  String get gsTapAnswer => 'Senin için doğru olan yanıta dokun';

  @override
  String get gsDelete => 'Bu soru silinsin mi?';

  @override
  String get gsDeleteBody => 'Artık oyunlarda çıkmayacak.';

  @override
  String get gsEdit => 'Soruyu düzenle';

  @override
  String get gsIdea => 'Fikir mi lazım? Birine dokun';

  @override
  String get gsQuestion => 'Soru';

  @override
  String get gsOptions => 'Seçenekler · senin için doğru olana dokun';

  @override
  String gsHasToGuess(String name) {
    return '$name bunu tahmin edecek.';
  }

  @override
  String get gsAddOption => 'Seçenek ekle';

  @override
  String get gsAdd => 'Soruyu ekle';

  @override
  String get gsPickDay => 'En az bir gün seç';

  @override
  String gsWillArrive(String days, String time) {
    return 'Oyunlar $days, saat $time gelecek';
  }

  @override
  String get gsOff => 'Takvim kapatıldı';

  @override
  String get gsTitle => 'Oyun takvimi';

  @override
  String get gsAuto => 'Oyunları otomatik gönder';

  @override
  String gsTurns(String name) {
    return 'Sırayla: önce senin hakkında, sonra $name hakkında.';
  }

  @override
  String get gsDays => 'Günler';

  @override
  String get gsEveryDay => 'Her gün';

  @override
  String get gsTime => 'Saat';

  @override
  String get commonChange => 'Değiştir';

  @override
  String get gsQuestions => 'Sorular';

  @override
  String get gs5short => '100 sorumuzdan 5’i';

  @override
  String get gsEach => 'Herkesin kendi soruları (yoksa bizimkiler)';

  @override
  String get gs2their => 'Kendi 2 sorusu + bizden 3';

  @override
  String get gsWaits => 'Yeni oyun, sonuncusu bitene kadar bekler.';

  @override
  String get gsMyAnswer => 'Benim yanıtım bu';

  @override
  String gsOption(String num) {
    return 'Seçenek $num';
  }

  @override
  String get gsRemoveOption => 'Seçeneği kaldır';

  @override
  String get missTitle => 'Özlem ölçer';

  @override
  String get missPast => 'Geçmiş günler';

  @override
  String missHow(String name) {
    return 'Bugün $name ne kadar özlendi?';
  }

  @override
  String missAlready(String name) {
    return '$name çoktan yanıtladı 👀 Sıra sende!';
  }

  @override
  String missSecret(String name) {
    return '$name de yanıtlayana kadar yanıtın gizli kalır';
  }

  @override
  String get missLock => 'Yanıtımı kilitle';

  @override
  String missLocked(String num, String emoji) {
    return 'Kilitlendi: %$num $emoji';
  }

  @override
  String missWaiting(String name) {
    return '$name yanıtlasın diye bekleniyor. Sonuçları ikiniz de aynı anda göreceksiniz.';
  }

  @override
  String missSync(String emoji) {
    return 'Tam uyum $emoji Birbirinizi aynı derecede özlüyorsunuz.';
  }

  @override
  String missWin(String name) {
    return 'Bu tur senin: daha çok özleyen sensin, $name değil 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'Bugün seni daha çok özleyen $name 🥺';
  }

  @override
  String get missIn => 'Sonuçlar geldi!';

  @override
  String get missTomorrow => 'Yeni tur için yarın yine gel';

  @override
  String missPillYou(String num, String emoji) {
    return 'Sen %$num $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name %$num $emoji';
  }

  @override
  String qYear(String num) {
    return '$num. yıl';
  }

  @override
  String qDay(String num) {
    return '$num. gün';
  }

  @override
  String qDayOf(String num, String total) {
    return '$num/$total. gün';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return '$num. yıl · $num2/$total. gün';
  }

  @override
  String qCount(String num) {
    return '$num soru';
  }

  @override
  String get qUpdated => 'Yanıt güncellendi';

  @override
  String qShare(String emoji, String link) {
    return 'Duosy’de günün sorumuz $emoji\nÇiftler ve en yakın arkadaşlar için bir uygulama: her gün yeni bir soru gelir, ikiniz de yanıtlayınca birbirinizin yanıtını görürsünüz. Sevdiğinle dene: $link';
  }

  @override
  String get qChangePack => 'Soru paketini değiştir';

  @override
  String get qStillOpen => 'DÜNDEN HÂLÂ AÇIK';

  @override
  String get qOfDay => 'GÜNÜN SORUSU';

  @override
  String qEarlier(String name) {
    return '$name bunu önce yanıtladı; görmek için yanıtla';
  }

  @override
  String qAnswered(String name) {
    return '$name yanıtladı; görmek için yanıtla';
  }

  @override
  String get qHint => 'Yanıtın… ikiniz de yanıtlayınca açılır';

  @override
  String get qUpdate => 'Yanıtımı güncelle';

  @override
  String get qEditMine => 'Yanıtımı düzenle';

  @override
  String qNudge(String name) {
    return 'Dürt: $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'Dürtüldü: $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Tepki verildi $emoji';
  }

  @override
  String get qShareCard => 'Bu kartı paylaş';

  @override
  String get qStayOpen => 'Yanıtlanmayan sorular birkaç gün açık kalır.';

  @override
  String get qArrives => 'Her sabah yeni bir soru gelir.';

  @override
  String qReact(String emoji) {
    return '$emoji tepkisi ver';
  }

  @override
  String get qNoPast => 'Henüz geçmiş soru yok';

  @override
  String get qNoPastBody =>
      'Koleksiyonunuzu oluşturmak için her gün birlikte yanıtlayın.';

  @override
  String get q18 => '18 yaşında veya daha büyük müsün?';

  @override
  String get q18Body => 'Ateşli paketi yetişkinlere yönelik sorular içerir.';

  @override
  String get q18Ok => '18 yaşındayım veya daha büyüğüm';

  @override
  String qConfirmToo(String name) {
    return '$name de onaylamalı';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack yetişkinler içindir; ikiniz de 18 yaşından büyük olduğunuzu onaylarsınız. $name için de seçmesini isteyeceğiz.';
  }

  @override
  String qAsk(String name) {
    return 'Sor: $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Soruldu: $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name onayladı. $pack paketini tekrar seç.';
  }

  @override
  String qNight(String name) {
    return '$name için şu an gece. Onun sabahında tekrar dene.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Bugün zaten sordun: $name.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack bir sonraki sorunuzla başlıyor';
  }

  @override
  String qPackOn(String pack) {
    return '$pack paketi seçildi';
  }

  @override
  String get qPacks => 'Soru paketleri';

  @override
  String get qPacksBody => 'İkinize ne tür sorular gelsin?';

  @override
  String get gnTitle => 'İyi geceler';

  @override
  String get gnSweet => 'İkinize de tatlı rüyalar 💫';

  @override
  String get gnTime => 'İyi geceler deme zamanı';

  @override
  String get gnBoth => 'Bu gece ikiniz de iyi geceler dediniz.';

  @override
  String gnShare(String name) {
    return '$name ile gününün en güzel yanını paylaş.';
  }

  @override
  String get gnEarly =>
      'Ritüel akşam içindir ama erken de iyi geceler diyebilirsin.';

  @override
  String gnNotYet(String name) {
    return '$name henüz iyi geceler demedi';
  }

  @override
  String gnWaiting(String name) {
    return '$name iyi geceler desin diye bekleniyor…';
  }

  @override
  String get gnPast => 'Geçmiş geceler';

  @override
  String get gnP1 => 'Tatlı rüyalar 💤';

  @override
  String get gnP2 => 'İyi geceler dostum 🌙';

  @override
  String get gnP3 => 'İyi geceler, seni seviyorum 🌙';

  @override
  String get gnP4 => 'Yarını iple çekiyorum ✨';

  @override
  String get gnP5 => 'Mışıl mışıl uyu 🧸';

  @override
  String get gnMic => 'Sesli not kaydetmek için mikrofona izin ver';

  @override
  String get gnNoRecord => 'Kayıt başlatılamadı';

  @override
  String get gnSent => 'İyi geceler gönderildi 🌙';

  @override
  String get gnYours => 'Senin iyi gecelerin';

  @override
  String gnFor(String name) {
    return '$name için iyi geceler mesajı';
  }

  @override
  String get gnBest => 'Günümün en güzel anı';

  @override
  String get gnSmile => 'Bugün seni gülümseten bir şey';

  @override
  String get gnRemoveVoice => 'Sesli notu kaldır';

  @override
  String get gnVoice => 'Sesli not';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Sarılma eklendi $emoji',
      'other': 'Öpücük eklendi $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'İyi geceler sarılması ekle',
      'other': 'İyi geceler öpücüğü ekle',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'İyi geceler de';

  @override
  String get gnBestMoment => '✨ En güzel an';

  @override
  String get rsByYou => 'Senin yazdıkların';

  @override
  String get rsNone => 'Henüz neden yok';

  @override
  String rsNoneBody(String name) {
    return '$name sana nedenler yazınca her gün burada biri açılır.';
  }

  @override
  String get rsSoFar => 'Şimdiye dek nedenlerin';

  @override
  String rsOf(String num, String total) {
    return '$total nedenden $num';
  }

  @override
  String rsMore(String name) {
    return '$name daha yazacak ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num bekliyor · sıradaki $when';
  }

  @override
  String rsHere(String num) {
    return '$num. neden geldi!';
  }

  @override
  String get rsTap => 'Açmak için dokun';

  @override
  String get rsI1 => 'Senin o…';

  @override
  String get rsI2 => 'Sen hep…';

  @override
  String get rsI3 => 'Şunu yapınca bayılıyorum…';

  @override
  String get rsI4 => 'Bana hissettirdiğin…';

  @override
  String get rsI5 => 'Başka kimse yapamaz…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$name için: $when $emoji';
  }

  @override
  String get rsFirst => 'İlk nedenini yaz';

  @override
  String rsFirstBody(String name) {
    return 'İstediğin kadar ekle, en fazla 100. $name her sabah bir tane alır.';
  }

  @override
  String get rsAdd => 'Neden ekle';

  @override
  String get rsDelete => 'Bu neden silinsin mi?';

  @override
  String rsDeleteBody(String name) {
    return '$name bunu almayacak.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num/$total yazıldı · $name $num2 tanesini okudu';
  }

  @override
  String rsRead(String name) {
    return '$name okudu ✓';
  }

  @override
  String get rsDelivered => 'İletildi, henüz okunmadı';

  @override
  String rsNumber(String num) {
    return '$num. neden';
  }

  @override
  String get rsWhy => 'Neden özel?';

  @override
  String get rsAddBtn => 'Nedeni ekle';

  @override
  String shFor(String name) {
    return '$name için';
  }

  @override
  String shMade(String name) {
    return 'Hazırlayan: $name, senin için';
  }

  @override
  String shBestie(String name) {
    return 'Kankam $name için';
  }

  @override
  String shWithLove(String name) {
    return 'Sevgiyle, $name için';
  }

  @override
  String shNotBuilt(String name) {
    return '$name henüz senin köşeni hazırlamadı';
  }

  @override
  String get shBuildHint => 'Önce sen onun için hazırla. Belki mesajı alır 😉';

  @override
  String get shBuild => 'Onunkini hazırla';

  @override
  String get shFavTitle => 'Sevdiği bir şey';

  @override
  String get shFavSub => 'Onda ne var?';

  @override
  String shFav(String thing) {
    return 'En sevdiğim $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'En sevdiği $thing';
  }

  @override
  String get shWriteHere => 'Buraya yaz';

  @override
  String get shMessage => 'Ona bir mesaj';

  @override
  String get shHeart => 'İçinden gelen bir şey';

  @override
  String get shName => 'Köşene ad ver';

  @override
  String get shRemovePhoto => 'Bu fotoğraf kaldırılsın mı?';

  @override
  String get shLeaves => 'Köşeden çıkar.';

  @override
  String get commonRemove => 'Kaldır';

  @override
  String get commonPhotos => 'Fotoğraflar';

  @override
  String shAddUpTo(String num) {
    return 'En fazla $num fotoğrafını ekle';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num/$total fotoğraf';
  }

  @override
  String get shFavs => 'Sevdiği şeyler';

  @override
  String get shFavsBody => 'En sevdiği şarkı, yemek, yer…';

  @override
  String get shMessages => 'Mesajlar';

  @override
  String get shMessagesBody => 'Dilediği zaman okuyacağı küçük mesajlar bırak';

  @override
  String get shMemories => 'Ortak anılar';

  @override
  String get shMemoriesBody =>
      'Birbirinize gönderdiğiniz en sevdiğin anıları sabitle';

  @override
  String get shLongPress =>
      'Kaldırmak için bir şeye uzun bas. Sevdiğin kişi bu köşeyi “Senden” sekmesinde görür.';

  @override
  String get shNoPhotos => 'Henüz fotoğraf yok';

  @override
  String get shNoMessages => 'Henüz mesaj yok';

  @override
  String get shNoPinned => 'Henüz sabitlenen anı yok';

  @override
  String get commonRename => 'Yeniden adlandır';

  @override
  String shTheme(String name) {
    return '$name teması';
  }

  @override
  String get shPin => 'Anı sabitle';

  @override
  String get shPinBody => 'Birbirinize gönderdiklerinizden birini seç';

  @override
  String get shNoMemories => 'Henüz anı yok';

  @override
  String get inOnDuosy => 'Duosy’de';

  @override
  String get inTogether => 'birlikte';

  @override
  String get inFriendship => 'arkadaşlık';

  @override
  String get tallyTogether => 'birlikte';

  @override
  String get tallyFriends => 'arkadaşlıkta';

  @override
  String get inWeeks => 'Birlikte geçen zaman, hafta hafta';

  @override
  String get inWho => 'Kim ne yapıyor';

  @override
  String get inMood => 'Ruh hali, son 2 hafta';

  @override
  String get inNumbers => 'Rakamlarla';

  @override
  String get inMoments => 'Unutulmaz anlar';

  @override
  String inStreak(String num, String num2) {
    return '$num günlük seri · en iyi $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kalp dokunuşu',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString aşk dokunuşu',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Duosy’de bağlanıldı';

  @override
  String get inFirstPhoto => 'İlk fotoğraf';

  @override
  String get inSendOne => 'Bir tane gönder!';

  @override
  String get in7 => '7 günlük seri';

  @override
  String get in30 => '30 günlük seri';

  @override
  String get in100 => '100 günlük seri';

  @override
  String get inYear => 'Koca bir yıl';

  @override
  String get inBloom => 'Tam çiçek!';

  @override
  String get in100Mem => '100 ortak anı';

  @override
  String get inFirstHang => 'İlk takılma planlandı ve yapıldı';

  @override
  String get inFirstDate => 'İlk buluşma planlandı ve yapıldı';

  @override
  String get inPlanOne => 'Bir tane planla';

  @override
  String get inFirstLetter => 'İlk mektup açıldı';

  @override
  String get inWriteOne => 'Bir tane yaz';

  @override
  String get in25 => '25 neden açıldı';

  @override
  String get in50 => '50 günün sorusu';

  @override
  String inReached(String num, String total) {
    return '$num/$total tamamlandı';
  }

  @override
  String get inOffline =>
      'Bunun için internet gerekli. Bağlantını kontrol et, sonra tekrar denemek için dokun.';

  @override
  String get inCounting => 'Sayılıyor';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '8 haftada $countString paylaşım',
      one: '8 haftada $countString paylaşım',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Fotoğraflar, notlar, mesajlar, mektuplar, iyi geceler ve biten görevler',
      'other': 'Fotoğraflar, notlar, mesajlar, aşk notları, iyi geceler ve biten görevler',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Fotoğraflar ve notlar';

  @override
  String get inW2 => 'Sohbet mesajları';

  @override
  String get inW3 => 'Nedenler, mektuplar ve sürprizler';

  @override
  String get inW4 => 'İyi geceler';

  @override
  String get inW5 => 'Biten görevler';

  @override
  String get inWNone =>
      'Paylaşmaya başlayın; kimin ne yaptığını burada görürsünüz.';

  @override
  String get inMoodNone =>
      'Her gün ruh halini ayarla; eğilimlerin burada görünsün 😊';

  @override
  String inCommonYou(String mood) {
    return 'En sık ruh halin: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return '$name · en sık ruh hali: $mood';
  }

  @override
  String get inN1 => 'fotoğraf, not ve çizim';

  @override
  String get inN2 => 'kalp dokunuşu';

  @override
  String get inN3 => 'aşk dokunuşu';

  @override
  String get inN4 => 'birlikte yanıtlanan soru';

  @override
  String get inN5 => 'ortalama test puanı';

  @override
  String inN6(String name) {
    return 'özlem ölçer (sen · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · ort. $avg ❤️';
  }

  @override
  String get inN7 => 'ikinizin de iyi geceler dediği gece';

  @override
  String get inN8 => 'neden, mektup ve sürpriz';

  @override
  String get inMomentsNone =>
      'Burada görmek için fotoğraflara tepki verin ve zaman çizginize anlar ekleyin.';

  @override
  String get clSpeaker => 'Hoparlör';

  @override
  String get clPhone => 'Telefon';

  @override
  String get clHeadphones => 'Kulaklık';

  @override
  String clBusy(String name) {
    return '$name meşgul';
  }

  @override
  String clLeft(String time) {
    return 'Bugün $time kaldı';
  }

  @override
  String get clGoChat => 'Sohbete git (arama sürer)';

  @override
  String clOffline(String name) {
    return '$name çevrimdışı olabilir';
  }

  @override
  String clMuted(String name) {
    return '$name sesini kapattı';
  }

  @override
  String get clWeakYou => 'Bağlantın zayıf';

  @override
  String clWeak(String name) {
    return '$name · bağlantı zayıf';
  }

  @override
  String get clSettings => 'Ayarları aç';

  @override
  String get clPath => 'İzinler › Mikrofon › İzin ver';

  @override
  String get clUnmute => 'Sesi aç';

  @override
  String get clMute => 'Sesi kapat';

  @override
  String get clEnd => 'Bitir';

  @override
  String get haOff =>
      'Duosy bildirimleri kapalı; aramalar çalamaz. Açarsan aramalar ekranın üstünde belirir.';

  @override
  String get haFull =>
      'Android, aramayı ekranın üstünde ve kilit ekranında göstermek için onayını istiyor. Duosy için “Tam ekran bildirimlere izin ver”i aç.';

  @override
  String get haQuiet =>
      'Aramalar sessizce gelecek şekilde ayarlı. “Gelen aramalar”da açılır pencereyi aç (veya Acil yap).';

  @override
  String get haFloat =>
      'Bu telefonda yeni uygulamalar izin verene kadar açılır pencere gösteremez. “Gelen aramalar”da “Kayan bildirimler” / “Afişler”i (ve kilit ekranını) aç; aramalar üstte görünsün.';

  @override
  String get haFine =>
      'Aramalar zaten üstte belirmeli. Belirmediyse Duosy bildirim ayarlarında “Gelen aramalar”a bak.';

  @override
  String get haTitle => 'Aramaların belirmesine izin ver';

  @override
  String get haHint => 'Ayarlar › Bildirimler › Duosy › Gelen aramalar’ı aç';

  @override
  String ocSemantics(String name, String status) {
    return '$name ile arama, $status. Aramaya dönmek için dokun.';
  }

  @override
  String get ocTap => 'Dönmek için dokun';

  @override
  String get pwCalls => 'Günde 1 saat arama';

  @override
  String get pwPhotos => 'Sınırsız fotoğraf, not ve çizim';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Tüm soru paketleri: derin sohbet, uzak mesafe, ateşli',
      'other': 'Tüm soru paketleri: derin sohbet, uzak mesafe',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Sınırsız geri sayım';

  @override
  String get pwMemories => 'Her anı, sonsuza dek';

  @override
  String get pwThemes => 'Tüm widget temaları ve çıkartma paketleri';

  @override
  String get pwFreezes => 'Ayda 3 seri dondurması';

  @override
  String get pwH1 => 'Her gün birbirinizi duyun';

  @override
  String get pwH2 => 'Aşk akmaya devam etsin';

  @override
  String get pwH3 => 'Her şeye geri sayın';

  @override
  String get pwH4 => 'Her anıyı saklayın';

  @override
  String get pwH5 => 'Tüm soru paketlerini açın';

  @override
  String get pwH6 => 'Widget’ını kendine göre yap';

  @override
  String pwWelcome(String name) {
    return 'Duosy Plus’a hoş geldin ✨ $name de faydalanıyor';
  }

  @override
  String pwOne(String name) {
    return 'Tek abonelik: hem sen hem $name.';
  }

  @override
  String get pwYearly => 'Yıllık';

  @override
  String get pwPerYear => '/ yıl';

  @override
  String pwNote(String price) {
    return '$price / ay · %50 tasarruf';
  }

  @override
  String get pwBest => 'En avantajlı';

  @override
  String get pwMonthly => 'Aylık';

  @override
  String get pwPerMonth => '/ ay';

  @override
  String get pwCancel => 'İstediğin zaman iptal et';

  @override
  String pwHave(String name, String emoji) {
    return 'Sen ve $name Duosy Plus kullanıyorsunuz $emoji';
  }

  @override
  String get pwManage => 'Aboneliği yönet';

  @override
  String get pwDemoTurnOff => 'Demo: Plus’ı kapat';

  @override
  String get pwSubscribe => 'Abone ol';

  @override
  String pwPriceYear(String price) {
    return '$price/yıl. Google Play’den istediğin zaman iptal et.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/ay. Google Play’den istediğin zaman iptal et.';
  }

  @override
  String get pwRestoring => 'Satın almalar geri yükleniyor…';

  @override
  String get pwRestore => 'Satın almaları geri yükle';

  @override
  String get pwOn => 'Plus açık';

  @override
  String get lkOffPin => 'Kilidi kapatmak için PIN’ini gir';

  @override
  String get lkOff => 'Uygulama kilidi kapalı';

  @override
  String get lkOn => 'Uygulama kilidi açık';

  @override
  String get lkNow => 'Şu anki PIN’ini gir';

  @override
  String get lkChanged => 'PIN değiştirildi';

  @override
  String get lkTitle => 'Uygulama kilidi';

  @override
  String get lkLock => 'Duosy’yi kilitle';

  @override
  String get lkAsk => 'Bu telefonda açarken PIN iste';

  @override
  String get lkFinger => 'Parmak izi veya yüz';

  @override
  String get lkQuicker => 'PIN’den hızlı; PIN de çalışmaya devam eder';

  @override
  String get lkChange => 'PIN’i değiştir';

  @override
  String get lkAgain => 'Çıkınca tekrar sorma süresi';

  @override
  String get lkRight => 'Hemen';

  @override
  String get lkWidgets =>
      'Widget’lar ve bildirimler ana ekranında ve kilit ekranında görünmeye devam eder. PIN’ini mi unuttun? Tekrar giriş yapmak kilidi kapatır.';

  @override
  String lkTooMany(String time) {
    return 'Çok fazla deneme. $time sonra tekrar dene.';
  }

  @override
  String get lkWrong => 'PIN’in bu değil';

  @override
  String get lkChoose => 'Bir PIN seç';

  @override
  String get lkOnce => 'Bir kez daha yaz';

  @override
  String get lk4 => 'Aklında kalacak 4 rakam';

  @override
  String get lkSure => 'Doğru olduğundan emin olalım';

  @override
  String get lkNoMatch => 'Eşleşmedi. Yeniden PIN seç.';

  @override
  String get lkOpen => 'Duosy’yi aç';

  @override
  String get lkLocked => 'Duosy kilitli';

  @override
  String get lkEnter => 'PIN’ini gir';

  @override
  String get lkForgot => 'PIN’i unuttun mu?';

  @override
  String get lkForgotYour => 'PIN’ini mi unuttun?';

  @override
  String get lkForgotBody =>
      'Çıkış yap, sonra hesabınla tekrar giriş yap. Bu, kilidi kapatır ve paylaştığın hiçbir şey kaybolmaz.';

  @override
  String lkTyped(String num, String total) {
    return '$num/$total rakam girildi';
  }

  @override
  String get lkUseFinger => 'Parmak izi veya yüz kullan';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString saniye',
      one: '$countString saniye',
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
      other: '$countString dakika',
      one: '$countString dakika',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => '1. gün';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün $what',
      one: 'gün $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Bitki, $num. aşama';
  }

  @override
  String plantArtWilted(String num) {
    return 'Bitki, $num. aşama, solmuş';
  }

  @override
  String get relToCouple => 'Çifte geçilsin mi?';

  @override
  String get relToFriends => 'En yakın arkadaşlara geçilsin mi?';

  @override
  String relSwitchBody(String name) {
    return 'Bu, ikiniz için de değişir: renkler, soru paketleri ve uygulamanın sizden söz etme biçimi. $name de değişikliği görür.';
  }

  @override
  String get relSwitch => 'Geç';

  @override
  String get relNowCouple => 'Artık bir çiftsiniz 💑';

  @override
  String get relNowFriends => 'Artık en yakın arkadaşsınız 👯';

  @override
  String get relTogetherSince => 'Birliktelik tarihi';

  @override
  String get relFriendsSince => 'Arkadaşlık tarihi';

  @override
  String get relDateSaved => 'Tarih kaydedildi';

  @override
  String get relAnniversary => 'Yıl dönümümüz';

  @override
  String get relFriendiversary => 'Arkadaşlık yıl dönümümüz';

  @override
  String get relAdded => 'Geri sayımlarına eklendi 📅';

  @override
  String get relTitle => 'İlişki';

  @override
  String relYouAnd(String name) {
    return 'Sen ve $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'bugünden beri birlikte',
      'other': 'bugünden beri arkadaş',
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
      other: '$countString gündür birlikte',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString gündür arkadaş',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'bağlanma: $date';
  }

  @override
  String get relType => 'İlişki türü';

  @override
  String get relCouple => 'Çift';

  @override
  String get relBestFriends => 'En yakın arkadaşlar';

  @override
  String relShared(String name) {
    return '$name ile ortak. Renkleri, soru paketlerini ve Duosy’nin sizden nasıl söz ettiğini belirler.';
  }

  @override
  String relIsMy(String name) {
    return '$name benim…';
  }

  @override
  String relNotPicked(String name) {
    return '$name henüz onun için ne olduğunu seçmedi.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name için sen: $label $emoji';
  }

  @override
  String get relNickname => 'Takma ad';

  @override
  String get relTheirNick => 'Onun takma adı';

  @override
  String get relRemoveNick => 'Takma adı kaldır';

  @override
  String get relNickRemoved => 'Takma ad kaldırıldı';

  @override
  String get relNickSaved => 'Takma ad kaydedildi';

  @override
  String get relSaveNick => 'Takma adı kaydet';

  @override
  String get relOnlyYou =>
      'Yalnızca sen görürsün. Uygulamanda ve widget’ında onun adının yerine geçer.';

  @override
  String get relAddDate => 'Birlikte olmaya başladığınız tarihi ekle';

  @override
  String get relRemoveDate => 'Tarihi kaldır';

  @override
  String get relDateRemoved => 'Tarih kaldırıldı';

  @override
  String get relCountAnn => 'Yıl dönümümüze geri say';

  @override
  String get relCountFr => 'Arkadaşlık yıl dönümümüze geri say';

  @override
  String relConnectedOn(String date) {
    return 'Duosy’de bağlanma tarihi: $date.';
  }

  @override
  String get relConnection => 'Bağlantı';

  @override
  String relUnpairQ(String name) {
    return '$name ile bağlantı kesilsin mi?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Ortak anılarınız, sorularınız, geri sayımlarınız ve bitkiniz 7 gün sonra silinir. O zamana kadar ikiniz de dışa aktarabilir veya tekrar birbirinize bağlanıp her şeyi koruyabilirsiniz. $name bir bildirim alır.';
  }

  @override
  String get relUnpair => 'Bağlantıyı kes';

  @override
  String relUnpairFrom(String name) {
    return '$name ile bağlantıyı kes';
  }

  @override
  String get relUnpairWhat =>
      'Ortak anılarınızı, sorularınızı, geri sayımlarınızı ve bitkinizi siler';

  @override
  String get ppProfile => 'Profil';

  @override
  String get ppNot => 'Bağlı değil';

  @override
  String get ppNotBody => 'Profilini görmek için sevdiğin kişiyle bağlan.';

  @override
  String get ppPhoto => 'Profil fotoğrafı';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Senin için: $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'Onun için sen: $label';
  }

  @override
  String get ppCoupleChip => '💞 Çift';

  @override
  String get ppFriendsChip => '✨ En yakın arkadaşlar';

  @override
  String get ppMessage => 'Mesaj';

  @override
  String get ppCall => 'Ara';

  @override
  String get ppSnap => 'Snap gönder';

  @override
  String get ppLove => 'Sevgi gönder';

  @override
  String ppHow(String name) {
    return '$name nasıl?';
  }

  @override
  String get ppNoMood => 'Bugün ruh hali yok';

  @override
  String get ppNotSet => 'Henüz ayarlamadı';

  @override
  String ppSet(String when) {
    return 'Ayarlandı: $when';
  }

  @override
  String get ppYouTwo => 'İkiniz';

  @override
  String ppSince(String date) {
    return 'Başlangıç: $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return '$num günlük seri · en iyi $num2';
  }

  @override
  String ppStreakYet(String num) {
    return '$num günlük seri · şimdiye dek en iyisi';
  }

  @override
  String ppLast(String date) {
    return 'Son görüşme: $date';
  }

  @override
  String get ppNick => 'Takma ad ve birbirinize hitabınız';

  @override
  String get ppInSettings => 'İlişki ayarlarında';

  @override
  String get ppSameTime => 'Saatiniz aynı';

  @override
  String ppH(String num) {
    return '$num sa';
  }

  @override
  String ppMin(String num) {
    return '$num dk';
  }

  @override
  String ppAhead(String span) {
    return 'Senden $span ileride';
  }

  @override
  String ppBehind(String span) {
    return 'Senden $span geride';
  }

  @override
  String ppIts(String time) {
    return 'Orada saat $time';
  }

  @override
  String ppStatus(String when) {
    return 'Durum · $when';
  }

  @override
  String mdSee(String name) {
    return '$name artık görebilir';
  }

  @override
  String get mdTitle => 'Ruh hali ve durum';

  @override
  String mdTheirs(String name, String mood) {
    return '$name · ruh hali: $mood';
  }

  @override
  String get mdHow => 'Nasıl hissediyorsun?';

  @override
  String get mdStatus => 'Durum';

  @override
  String get mdUpTo => 'Ne yapıyorsun?';

  @override
  String get commonClear => 'Temizle';

  @override
  String mdShare(String name) {
    return 'Paylaş: $name';
  }

  @override
  String get alWhen => 'En son ne zaman görüştünüz?';

  @override
  String alSaved(String emoji) {
    return 'Kaydedildi $emoji';
  }

  @override
  String alTell(String name) {
    return 'Son görüşmenizi söyle ($name); widget zamanı senin için saysın.';
  }

  @override
  String alLast(String when) {
    return 'Son görüşme: $when';
  }

  @override
  String alNow(String emoji) {
    return 'Şu an birlikteyiz $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Her dakikanın tadını çıkarın $emoji';
  }

  @override
  String get alPick => 'Son görüşmemizi seç';

  @override
  String get alShows => 'Neler gösterir';

  @override
  String get alS1 =>
      'Her gün, ikinizin kaydettiklerinden farklı bir anı fotoğrafı';

  @override
  String alS2(String name) {
    return 'Günün tatlı sözü veya son tek dokunuşluk mesaj: $name';
  }

  @override
  String get alS3 => 'Son görüşmenizden bu yana geçen süre';

  @override
  String get wdAdd => 'Ana ekrana ekle';

  @override
  String get alPath =>
      'Ana ekranına uzun bas → Widget’lar → Duosy → Hep yanımda';

  @override
  String alChip(String emoji) {
    return '$emoji Hep yanımda';
  }

  @override
  String get asNever => 'Son görüşme?';

  @override
  String asNow(String emoji) {
    return 'Şu an birlikte $emoji';
  }

  @override
  String asHours(String num) {
    return '$num sa önce görüştünüz';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Görüşeli $countString gün',
      one: 'Görüşeli $countString gün',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title ana ekranında $emoji';
  }

  @override
  String get wdTheme => 'Tema';

  @override
  String wdUnlock(String name) {
    return '$name temasını Plus ile aç';
  }

  @override
  String get wdAd => '24 saat denemek için reklam izle';

  @override
  String wdTrying(String name, String emoji) {
    return '24 saat deneniyor: $name $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Widget’larımda $name kullan';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Widget’ların artık $name $emoji';
  }

  @override
  String get wdHelp => 'Widget yardımı';

  @override
  String wdOnYour(String name) {
    return '$name, ana ekranında';
  }

  @override
  String get wdTapSizes =>
      'Boyutlarını görmek için widget’a, eklemek için + simgesine dokun';

  @override
  String get wdLatest => 'Son fotoğraf';

  @override
  String get wdLove => 'Aşk fotoğrafı';

  @override
  String wdLatestBody(String name) {
    return '$name: en yeni fotoğraf, not veya çizim';
  }

  @override
  String get wdCountdown => 'Geri sayım';

  @override
  String get wdCountBody => 'Buluşmanıza kalan günler';

  @override
  String get wdStreakPlant => 'Seri bitkisi';

  @override
  String get wdLovePlant => 'Aşk bitkisi';

  @override
  String get wdPlantBody => 'Ortak bitkiniz ve seriniz';

  @override
  String get wdAlwaysBody => 'Bir anı, tatlı bir söz, ayrı geçen zaman';

  @override
  String get wdAdded => 'Eklendi';

  @override
  String wdSizes(String num) {
    return '$num boyut';
  }

  @override
  String wdIsAdded(String title) {
    return '$title eklendi';
  }

  @override
  String wdAddNamed(String title) {
    return 'Ekle: $title';
  }

  @override
  String wdWaiting(String name) {
    return '$name ilk fotoğrafı gönderecek, bekliyoruz';
  }

  @override
  String get wdAddDate => 'Tarih ekle';

  @override
  String get wdToday => 'Bugün!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün kaldı: $title',
      one: 'gün kaldı: $title',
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
      other: 'gün',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 1. gün';

  @override
  String get wdThinking => 'Aklımdasın 💭';

  @override
  String get wdNextUp => '🎉 Sıradaki';

  @override
  String get wdNextDate => '💕 Buluşma';

  @override
  String get wdOurStreak => '🌱 Seri bitkimiz';

  @override
  String get wdOurLove => '🌱 Aşk bitkimiz';

  @override
  String get wdStartStreak => 'Serinizi bugün başlatın 🌱';

  @override
  String get wdNeeds => 'Biraz sevgi istiyor 💧';

  @override
  String get wdAtSize => 'Bu boyutta eklendi. Değiştirmek için orada uzun bas.';

  @override
  String wdAddedSize(String size) {
    return '$size eklendi. Uzun bas ve kenarlarını sürükle.';
  }

  @override
  String get wdAnother => 'Bir tane daha ekle';

  @override
  String get wdHow => 'Nasıl eklenir?';

  @override
  String wdDrop(String title) {
    return '“$title” yerine';
  }

  @override
  String get wdSetMet => 'Son görüşmenizi ayarla';

  @override
  String get ugTime => 'Güncelleme zamanı';

  @override
  String get ugBody =>
      'Bu Duosy sürümü, partnerinle uyumlu kalamayacak kadar eski. Devam etmek için güncelle; paylaştığın her şey güvende.';

  @override
  String get ugUpdate => 'Duosy’yi güncelle';

  @override
  String get uiLoading => 'Yükleniyor';

  @override
  String get uiOffline =>
      'İnternet yok · Gönderdiklerin bağlantı gelince gider';

  @override
  String get uiOnline => 'Tekrar çevrimiçi';

  @override
  String get uiHide => 'Bunu gizle';

  @override
  String get uiNotNow => 'Şimdi değil';

  @override
  String uiOf(String num, String total) {
    return '$num/$total tamam';
  }

  @override
  String get wdOnHomeShort => 'Ana ekranında';

  @override
  String get appTagline => 'Çiftler ve kankalar için bir uygulama';

  @override
  String get ntPerson => 'Sevdiğin kişi';

  @override
  String ntCallWith(String name) {
    return '$name ile arama';
  }

  @override
  String get ntMissedCall => 'Cevapsız arama';

  @override
  String get ntCallBack => 'Geri ara';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString yeni mesaj',
      one: '$countString yeni mesaj',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Gizli hayran 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name sana bir not gönderdi',
      'doodle': '$name sana bir çizim gönderdi',
      'location': '$name sana nerede olduğunu gönderdi',
      'other': '$name sana bir fotoğraf gönderdi',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Gizli bir hayran sana not gönderdi 🕵️',
      'doodle': 'Gizli bir hayran sana çizim gönderdi 🕵️',
      'location': 'Gizli bir hayran sana nerede olduğunu gönderdi 🕵️',
      'other': 'Gizli bir hayran sana fotoğraf gönderdi 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Artık ana ekranında';

  @override
  String get ntTapOneBack => 'Sen de göndermek için dokun';

  @override
  String get ntTapBack => 'Sen de dokun, haberi olsun.';

  @override
  String get ntRevealed => 'Yanıtlar açıldı! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return '$name ne dedi, gör: “$question”';
  }

  @override
  String get ntMissRevealed => 'Özlem ölçer açıldı 🥺';

  @override
  String ntMissHow(String name) {
    return '$name ne kadar özlendi?';
  }

  @override
  String get ntMissWho => 'Kim daha çok özlüyor, gör';

  @override
  String ntMissAnswered(String name) {
    return '$name çoktan yanıtladı. Onunkini görmek için yanıtla 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return '$name yeni bir neden gönderdi $emoji';
  }

  @override
  String get ntReasonReady => 'Bugünün nedeni hazır. Okumak için dokun.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Bir mektup az önce açıldı: $name $emoji';
  }

  @override
  String get ntRead => 'Okumak için dokun';

  @override
  String ntSurprise(String name) {
    return '$name sana bir sürpriz gönderdi 🎁';
  }

  @override
  String get ntUnwrap => 'Açmak için dokun';

  @override
  String ntGoodnight(String name) {
    return '$name iyi geceler dedi 🌙';
  }

  @override
  String get ntSweet => 'İkinize de tatlı rüyalar 💫';

  @override
  String get ntSayBack => 'Sen de iyi geceler de';

  @override
  String ntGuessed(String name) {
    return '$name tahminlerini bitirdi 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name sana oyun gönderdi, sıra sende!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name bitirdi, sıra sende!';
  }

  @override
  String ntGameScore(String num, String total) {
    return '$num/$total bildi. Sonuçları gör';
  }

  @override
  String get ntGameHow => 'Onu ne kadar tanıyorsun?';

  @override
  String ntBegan(String time) {
    return 'Başlangıç: $time';
  }

  @override
  String get ntOnline => 'Çevrimiçi';

  @override
  String get ntInPerson => 'Yüz yüze';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Takılma zamanı!',
      'romantic': 'Buluşma zamanı!',
      'meetup': 'Görüşme zamanı!',
      'trip': 'Gezi zamanı!',
      'call': 'Arama zamanı!',
      'birthday': 'Bugün bir doğum günü var!',
      'anniversary': 'Bugün yıl dönümünüz!',
      'other': 'Zamanı geldi!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Bugün takılıyorsunuz!',
      'romantic': 'Buluşmanız bugün!',
      'meetup': 'Bugün görüşüyorsunuz!',
      'trip': 'Geziniz bugün başlıyor!',
      'call': 'Aramanız bugün!',
      'birthday': 'Bugün bir doğum günü var!',
      'anniversary': 'Bugün yıl dönümünüz!',
      'other': 'Bugün!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get adSponsored => 'Sponsorlu';

  @override
  String adRewardCountdown(String seconds) {
    return 'Test reklamı — ödülün $seconds sn sonra açılacak';
  }

  @override
  String get adSkipNoReward => 'Atla (ödül yok)';

  @override
  String get pwDemoNoCharge => 'Demo modu: gerçek ücret alınmaz.';

  @override
  String get pwDemoNothingRestore =>
      'Demo modunda geri yüklenecek satın alma yok';

  @override
  String get widgetHelpSamsungBattery =>
      'Ayarlar → Uygulamalar → Duosy → Pil → Kısıtlanmamış';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Ayarlar → Uygulamalar → Uygulamaları yönet → Duosy → Otomatik başlatma: Açık';

  @override
  String get widgetHelpXiaomiBattery => 'Pil tasarrufu → Kısıtlama yok';

  @override
  String get widgetHelpOppoBattery =>
      'Ayarlar → Pil → Duosy → Arka plan etkinliğine izin ver';

  @override
  String get widgetHelpOppoAutostart =>
      'Ayarlar → Uygulamalar → Duosy → Otomatik başlatma: Açık';

  @override
  String get widgetHelpVivoBattery =>
      'Ayarlar → Pil → Arka plan güç tüketimi → Duosy: İzin ver';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Uygulama yöneticisi → Otomatik başlatma → Duosy: Açık';

  @override
  String get widgetHelpPixelBattery =>
      'Ayarlar → Uygulamalar → Duosy → Uygulama pil kullanımı → Kısıtlanmamış';

  @override
  String get startupTitle => 'Bir daha deneyelim';

  @override
  String get startupErrorBody => 'Duosy başlatılamadı. Lütfen tekrar dene.';

  @override
  String get startupTimeoutBody =>
      'Duosy’nin başlaması beklenenden uzun sürüyor. Lütfen tekrar dene.';

  @override
  String get diagTitle => 'Widget durumu';

  @override
  String get diagIntro =>
      'Ana ekran widget’larını nelerin geciktirebileceğini kontrol et.';

  @override
  String get diagLastUpdate => 'Son widget verisi güncellemesi';

  @override
  String get diagNever => 'Henüz kaydedilmiş güncelleme yok';

  @override
  String get diagSyncHint =>
      'Bu telefona kaydedildi; ana ekran daha sonra yenilenebilir.';

  @override
  String get diagPending => 'Bekleyen gönderimler';

  @override
  String get diagQueueHint =>
      'Kayıtlı gönderimler interneti bekler. Başarısız sohbet mesajlarını Sohbet’ten yeniden dene.';

  @override
  String get diagNotifications => 'Bildirim izni';

  @override
  String get diagAllowed => 'İzin verildi';

  @override
  String get diagBlocked => 'Engellendi';

  @override
  String get diagUnknown => 'Kontrol edilemedi';

  @override
  String get diagBattery => 'Arka plan etkinliği';

  @override
  String get diagBatteryRestricted => 'Arka plan kullanımı kısıtlı';

  @override
  String get diagBatterySaver => 'Pil tasarrufu açık';

  @override
  String get diagBatteryExempt => 'Pil optimizasyonundan muaf';

  @override
  String get diagBatteryOptimized => 'Pil optimizasyonu etkin';

  @override
  String get diagBatteryHint =>
      'Telefona özgü pil veya otomatik başlatma ayarları güncellemeleri yine de geciktirebilir.';

  @override
  String get diagRefresh => 'Tekrar kontrol et';

  @override
  String get diagChecking => 'Kontrol ediliyor…';

  @override
  String get diagSettingsFailed =>
      'Ayarlar açılamadı. Telefonuna özel yardıma bak.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending bekliyor · $failed başarısız';
  }

  @override
  String get metricsTitle => 'Kullanım ve performans';

  @override
  String get metricsBody =>
      'Eşleşme, widget kurulumu ve hız için isteğe bağlı Firebase ölçümü. Uygulama örneği kimliği kullanılır; mesajların, fotoğrafların, adın veya davet kodun gönderilmez. Başlangıçta kapalıdır; istediğin zaman değiştir.';

  @override
  String get metricsSaveFailed => 'Tercihin kaydedilemedi. Tekrar dene.';

  @override
  String get previewTitle => 'Bildirim önizlemeleri';

  @override
  String get previewHint =>
      'Bu telefonda, kilitliyken ve kilit açıkken geçerlidir. Özel modlar fotoğrafları ve sohbet baloncuklarını gizler. Android daha fazlasını gizleyebilir. Widget’lar ve alarm ekranları ayrıdır.';

  @override
  String get previewFull => 'Tüm içerik';

  @override
  String get previewFullHint =>
      'Göndereni, mesaj metnini ve fotoğrafları göster.';

  @override
  String get previewName => 'Yalnızca ad';

  @override
  String get previewNameHint =>
      'Adı ve genel bir mesajı göster. Gönderen bilinmiyorsa Duosy görünür.';

  @override
  String get previewGeneric => 'Genel mesaj';

  @override
  String get previewGenericHint =>
      'Ad, özel metin veya fotoğraf olmadan Duosy ve genel bir mesaj göster.';

  @override
  String get previewSaving => 'Kaydediliyor…';

  @override
  String get previewSaveFailed =>
      'Kaydedilemedi. İnternete bağlanıp tekrar dene.';

  @override
  String get ntPrivatePreview => 'Bildirimini görmek için Duosy’yi aç.';

  @override
  String get libraryTitle => 'Sohbette ara';

  @override
  String get libraryRefresh => 'Yenile';

  @override
  String get librarySearch => 'Mesaj ve açıklamalarda ara';

  @override
  String get libraryAll => 'Tümü';

  @override
  String get libraryStarred => 'Yıldızlı';

  @override
  String get libraryText => 'Metin';

  @override
  String get libraryPhotos => 'Fotoğraf';

  @override
  String get libraryVoice => 'Ses';

  @override
  String get libraryPrivateHint =>
      'Yıldızlar hesabınla özel olarak eşitlenir. Kaybolan mesajları saklamaz.';

  @override
  String get libraryHint =>
      'Arama bu cihazda yapılır. Daha geriye gitmek için eski mesajları yükle.';

  @override
  String get libraryError => 'Mesajlar yüklenemedi. Lütfen yenile.';

  @override
  String get libraryStarEmpty => 'Kullanılabilir yıldızlı mesaj yok.';

  @override
  String get libraryEmpty => 'Yüklenen geçmişte eşleşme yok.';

  @override
  String get libraryOffline =>
      'Önbellekteki geçmiş gösteriliyor. Güncel sonuçlar için bağlanıp yenile.';

  @override
  String get libraryStop => 'Durdur';

  @override
  String get libraryOlder => 'Eski mesajlarda ara';

  @override
  String get librarySearching => 'Eski mesajlar aranıyor…';

  @override
  String get libraryUnstar => 'Yıldızı kaldır';

  @override
  String get libraryStar => 'Özel yıldız ekle';

  @override
  String get libraryStarFailed => 'Yıldız güncellenemedi. Tekrar dene.';

  @override
  String get libraryUnavailable => 'Bu mesaj veya sohbet artık kullanılamıyor.';
}
