// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get navHome => 'Beranda';

  @override
  String get navTogether => 'Berdua';

  @override
  String get navSend => 'Kirim';

  @override
  String get navSendHint => 'Kirim ke widget-nya';

  @override
  String get navMemories => 'Kenangan';

  @override
  String get navMe => 'Saya';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonOk => 'Oke';

  @override
  String get commonSomethingWrong => 'Ada yang salah. Coba lagi.';

  @override
  String get commonOn => 'Aktif';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hari',
      one: '1 hari',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'orang tersayangmu';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Buang surat ini?',
      'surprise': 'Buang kejutan ini?',
      'changes': 'Buang perubahanmu?',
      'question': 'Buang pertanyaan ini?',
      'other': 'Buang ini?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Yang sudah kamu tulis di sini akan hilang.';

  @override
  String get discardOk => 'Buang';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Pacar',
      'boyfriend': 'Pacar',
      'partner': 'Pasangan',
      'wife': 'Istri',
      'husband': 'Suami',
      'fiance': 'Tunangan',
      'best_friend': 'Sahabat',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Saudara',
      'other': 'Pasangan',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Belum terhubung';

  @override
  String meIsYour(String name, String label) {
    return '$name adalah ${label}mu';
  }

  @override
  String meCoupleWith(String name) {
    return 'Pasangan dengan $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Bersahabat dengan $name';
  }

  @override
  String get meSinceToday => 'sejak hari ini';

  @override
  String meSinceDate(String date) {
    return 'sejak $date';
  }

  @override
  String get meSetMood => 'Atur mood-mu';

  @override
  String meAddStatus(String name) {
    return 'Tambah status untuk $name';
  }

  @override
  String get meWidgets => 'Widget';

  @override
  String get meWidgetsThemes => 'Widget & tema saya';

  @override
  String get widgetHelpTitle => 'Widget tidak diperbarui?';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String mePartnerProfile(String name) {
    return 'Profil $name';
  }

  @override
  String get settingsRelationship => 'Hubungan';

  @override
  String get meInsights => 'Statistik kita';

  @override
  String get meNotificationsAppearance => 'Notifikasi & tampilan';

  @override
  String get privacyTitle => 'Privasi & data';

  @override
  String get helpTitle => 'Bantuan & masukan';

  @override
  String get signOut => 'Keluar';

  @override
  String get meDemoMode => 'mode demo (di perangkat ini)';

  @override
  String get meEditProfile => 'Edit profil';

  @override
  String get mePlusActive => 'Duosy Plus aktif';

  @override
  String get mePlusGet => 'Dapatkan Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'Dibagi dengan $name';
  }

  @override
  String get mePlusPitch =>
      'Kirim tanpa batas, semua paket, semua kenangan — untuk kalian berdua';

  @override
  String get settingsRelationshipRow => 'Jenis hubungan, sebutan & hari jadi';

  @override
  String get settingsCouple => 'Pasangan';

  @override
  String get settingsBestFriends => 'Sahabat';

  @override
  String get settingsNicknameFriends => 'Nama panggilan, sahabat sejak';

  @override
  String get settingsNicknameCouple => 'Nama panggilan, bersama sejak';

  @override
  String get settingsNotifications => 'Notifikasi';

  @override
  String get settingsTaps => 'Sentuhan “memikirkanmu”';

  @override
  String get settingsDailyQuestion => 'Pertanyaan harian';

  @override
  String get settingsChat => 'Chat & selamat malam';

  @override
  String get settingsReminders => 'Pengingat tanaman & kalender';

  @override
  String get settingsPhotos => 'Foto, catatan & coretan';

  @override
  String get settingsPhotosHint =>
      'Selalu dikirim ke widget-mu. Ubah suaranya di pengaturan Android.';

  @override
  String get settingsAlwaysOn => 'Selalu aktif';

  @override
  String get settingsQuietHours => 'Jam tenang';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · widget tetap diperbarui tanpa suara';
  }

  @override
  String get settingsQuietOff => 'Jeda notifikasi di malam hari';

  @override
  String get settingsFrom => 'Dari';

  @override
  String get settingsTo => 'Sampai';

  @override
  String get settingsQuietStartSame => 'Pilih awal yang berbeda dari akhir';

  @override
  String get settingsQuietEndSame => 'Pilih akhir yang berbeda dari awal';

  @override
  String get settingsAllowNotifications => 'Izinkan notifikasi';

  @override
  String get settingsAndroidPermission => 'Izin Android';

  @override
  String get settingsNotificationsOn => 'Notifikasi aktif';

  @override
  String get settingsNotificationsOff =>
      'Notifikasi mati. Kamu bisa menyalakannya di sini kapan saja.';

  @override
  String get settingsTurnOnAllow => 'Nyalakan “Izinkan notifikasi” untuk Duosy';

  @override
  String get settingsEnableInAndroid =>
      'Aktifkan notifikasi di pengaturan Android';

  @override
  String get settingsCallPopup => 'Pop-up panggilan masuk';

  @override
  String get settingsCallPopupHint => 'Biarkan panggilan muncul di atas layar';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSheetHint =>
      'Untuk Duosy di ponsel ini. Orang tersayangmu tetap memakai bahasanya sendiri.';

  @override
  String get settingsLanguagePhone => 'Sama dengan ponsel';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Terang';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsTextSize =>
      'Ukuran teks mengikuti pengaturan font Android-mu.';

  @override
  String get signOutTitle => 'Keluar?';

  @override
  String get signOutBody =>
      'Widget-mu akan menampilkan “Buka Duosy untuk terhubung” sampai kamu masuk lagi.';

  @override
  String get deleteTitle => 'Hapus akunmu?';

  @override
  String get deleteBody =>
      'Ini menghapus permanen profilmu, semua yang kamu kirim, dan hubungan kalian di Duosy. Tidak bisa dibatalkan.';

  @override
  String get deleteOk => 'Hapus selamanya';

  @override
  String get deleteProgress =>
      'Menghapus akunmu… Ini bisa memakan beberapa menit.';

  @override
  String get exportBusy =>
      'Ekspormu masih dibuat. Akan terbuka saat sudah siap.';

  @override
  String get exportStarted =>
      'Membuat ekspormu… Ini bisa memakan beberapa menit. Akan terbuka saat sudah siap.';

  @override
  String get exportEmpty => 'Belum ada yang bisa diekspor';

  @override
  String get exportShareText => 'Ekspor kenangan Duosy';

  @override
  String get privacyOnPhone => 'Di ponsel ini';

  @override
  String get privacyAppLock => 'Kunci aplikasi';

  @override
  String get privacyAppLockHint => 'Minta PIN untuk membuka Duosy';

  @override
  String get privacyYourMemories => 'Kenanganmu';

  @override
  String get privacyExport => 'Ekspor kenangan kita';

  @override
  String get privacyExportHint => 'Foto + satu file JSON';

  @override
  String privacyUnpair(String name) {
    return 'Putuskan sambungan dengan $name';
  }

  @override
  String get privacyUnpairHint => 'Kenangan bersama dihapus setelah 7 hari';

  @override
  String privacyUnpairTitle(String name) {
    return 'Putuskan sambungan dengan $name?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Kenangan, pertanyaan, hitung mundur, dan tanaman kalian dihapus setelah 7 hari. Sampai saat itu kalian berdua masih bisa mengekspornya, atau terhubung lagi satu sama lain untuk menyimpan semuanya. $name akan diberi tahu.';
  }

  @override
  String get privacyUnpairOk => 'Putuskan';

  @override
  String get privacyAccount => 'Akun';

  @override
  String get privacyDelete => 'Hapus akun saya';

  @override
  String get privacyDeleteHint => 'Permanen, beserta semua yang kamu kirim';

  @override
  String get privacyLegal => 'Legal';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get privacyTerms => 'Ketentuan penggunaan';

  @override
  String get privacyByDesign => 'Dirancang untuk privat';

  @override
  String privacyPromise(String name) {
    return 'Tanpa profil publik, tanpa pencarian, tanpa orang asing. Hanya kamu dan $name yang bisa melihat apa yang kalian bagikan. Data lokasi foto dihapus. Data dienkripsi saat dikirim dan disimpan (bukan end-to-end).';
  }

  @override
  String get privacyNoStrangers => 'Tanpa orang asing';

  @override
  String get privacyNoLocation => 'Tanpa lokasi foto';

  @override
  String get privacyEncrypted => 'Terenkripsi';

  @override
  String get helpCommon => 'Pertanyaan umum';

  @override
  String get helpFastQ => 'Seberapa cepat foto sampai?';

  @override
  String get helpFastA =>
      'Biasanya dalam beberapa detik. Beberapa ponsel menunda kerja di latar belakang untuk menghemat baterai — lihat “Widget tidak diperbarui?”.';

  @override
  String get helpPlusQ => 'Apakah Duosy Plus dipakai berdua?';

  @override
  String get helpPlusA =>
      'Ya. Satu langganan berlaku untuk kalian berdua. Jika sambungan diputus, Plus tetap milik yang membelinya.';

  @override
  String get helpConnectQ => 'Bagaimana cara kami terhubung?';

  @override
  String get helpConnectA =>
      'Salah satu dari kalian mengetuk “Undang orang tersayangmu” dan mengirim kode 6 karakter (atau tautan). Yang lain mengetuk “Saya punya kode” dan memasukkannya. Kalian terhubung begitu kode diterima, sebagai pasangan atau sahabat, sesuai pilihan yang mengundang. Jenis hubungan bisa diubah nanti di Pengaturan → Hubungan.';

  @override
  String get helpStreakQ => 'Apa yang dihitung untuk streak?';

  @override
  String get helpStreakA =>
      'Mengirim sesuatu, sentuhan hati, atau menjawab pertanyaan harian. Satu hari dihitung saat kalian berdua melakukan sesuatu.';

  @override
  String get helpChangeQ => 'Bisakah saya mengganti orang yang terhubung?';

  @override
  String get helpChangeA =>
      'Putuskan sambungan di Privasi & data, lalu undang orang baru.';

  @override
  String get helpTouch => 'Hubungi kami';

  @override
  String get helpReport => 'Laporkan masalah';

  @override
  String get helpReportHint => 'Ceritakan apa yang salah';

  @override
  String get helpRate => 'Beri nilai Duosy';

  @override
  String get helpRateHint => 'Ini sangat membantu kami berkembang';

  @override
  String get helpHeroTitle => 'Ada yang bisa kami bantu?';

  @override
  String get helpHeroBody =>
      'Jawaban singkat ada di bawah, atau tulis kepada kami. Kami membaca setiap pesan.';

  @override
  String get widgetHelpRefresh => 'Perbarui widget saya sekarang';

  @override
  String get widgetHelpRefreshed => 'Widget diperbarui';

  @override
  String get widgetHelpStuck =>
      'Masih macet? Hapus widget lalu tambahkan lagi, atau mulai ulang ponselmu. Membuka Duosy selalu memperbarui widget.';

  @override
  String get widgetHelpNote =>
      'Beberapa ponsel menjeda aplikasi di latar belakang untuk menghemat baterai, sehingga widget bisa terlambat. Langkah berikut mengatasinya di sebagian besar perangkat:';

  @override
  String get chatHeads => 'Gelembung chat';

  @override
  String get chatHeadsOff =>
      'Pesan melayang di atas aplikasi lain, seperti Messenger';

  @override
  String get chatHeadsOn =>
      'Pesan melayang di atas aplikasi lain · ketuk untuk chat';

  @override
  String get chatHeadsBlocked => 'Gelembung mati untuk Duosy · ketuk “Izinkan”';

  @override
  String get chatHeadsAllow => 'Izinkan';

  @override
  String get bubbleNotPaired =>
      'Buka Duosy dan terhubung dengan orang tersayangmu dulu 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Pengaturan → Baterai → Batas penggunaan latar belakang → hapus Duosy dari “Aplikasi tidur”';

  @override
  String get widgetHelpXiaomiLock =>
      'Di Aplikasi Terbaru, tekan lama Duosy → kunci';

  @override
  String get widgetHelpHuaweiManual =>
      'Pengaturan → Baterai → Peluncuran aplikasi → Duosy → Kelola manual, aktifkan ketiganya';

  @override
  String get widgetHelpPixel => 'Google Pixel & lainnya';

  @override
  String get homeFindWidgets => 'Widget ada di tab Saya';

  @override
  String homeLatestFrom(String name) {
    return 'Terbaru dari $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString menunggu dikirim · akan terkirim saat kamu online lagi';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Fotomu tidak bisa dikirim',
      'note': 'Catatanmu tidak bisa dikirim',
      'doodle': 'Coretanmu tidak bisa dikirim',
      'voice_message': 'Pesan suaramu tidak bisa dikirim',
      'heart_tap': 'Sentuhan hatimu tidak bisa dikirim',
      'letter': 'Suratmu tidak bisa dikirim',
      'surprise': 'Kejutanmu tidak bisa dikirim',
      'answer': 'Jawabanmu tidak bisa dikirim',
      'snap': 'Snap-mu tidak bisa dikirim',
      'tap': 'Sentuhanmu tidak bisa dikirim',
      'other': 'Pesanmu tidak bisa dikirim',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString kiriman gagal terkirim';
  }

  @override
  String get homeMorning => 'Selamat pagi';

  @override
  String get homeHey => 'Hai';

  @override
  String get homeEvening => 'Selamat malam';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name sedang $mood';
  }

  @override
  String homeReady(String name) {
    return 'Siap untuk hari yang indah bersama $name?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Senang',
      'Loved': 'Disayang',
      'Sleepy': 'Mengantuk',
      'Sick': 'Sakit',
      'Stressed': 'Stres',
      'Excited': 'Semangat',
      'Sad': 'Sedih',
      'Busy': 'Sibuk',
      'Calm': 'Tenang',
      'Hungry': 'Lapar',
      'Cold': 'Kedinginan',
      'Tired': 'Lelah',
      'other': 'Senang',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Streak';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari',
      one: 'hari',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Tanaman';

  @override
  String get homePlantWilted => 'butuh kasih sayang';

  @override
  String get homePlantOf => 'dari 8 tahap';

  @override
  String get homeCountdown => 'Hitung mundur';

  @override
  String get homeNextUp => 'Berikutnya';

  @override
  String get homeNextDate => 'Kencan nanti';

  @override
  String get homeToday => 'Hari ini';

  @override
  String get homeAddOne => 'tambahkan';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari lagi',
      one: 'hari lagi',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Kamu & $name';
  }

  @override
  String get homeSendPhoto => 'Kirim foto';

  @override
  String homeSendPhotoHint(String name) {
    return 'Mendarat di layar utama $name';
  }

  @override
  String get homeAnswerToday => 'Jawab pertanyaan hari ini';

  @override
  String get homeNewQuestion => 'Yang baru setiap pagi';

  @override
  String get homeSendTap => 'Kirim sentuhan hati';

  @override
  String get homeSendTapHint =>
      'Getaran lembut yang berkata “aku memikirkanmu”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name akan merasakannya $emoji';
  }

  @override
  String get homeProgress => 'Progres hari ini';

  @override
  String get homeAllDone => 'Semua selesai 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString lagi';
  }

  @override
  String homeNext(String title) {
    return 'Berikutnya: $title';
  }

  @override
  String get homeRituals => 'Ritual hari ini';

  @override
  String get homeWidgetNudge =>
      'Tambahkan widget Duosy ke layar utama supaya tidak ada yang terlewat';

  @override
  String homeWaitingPhoto(String name) {
    return 'Menunggu foto pertama $name';
  }

  @override
  String get homeSendFirst => 'Bagaimana kalau kamu duluan?';

  @override
  String get homeSecret => 'Pengagum rahasia';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Terbaru dari $name. $caption. Buka untuk membalas';
  }

  @override
  String get homeReply => 'Balas';

  @override
  String homeTapSent(String label, String emoji) {
    return '“$label” terkirim $emoji';
  }

  @override
  String get homeHeartTap => 'Sentuhan hati';

  @override
  String get homeLoveTap => 'Sentuhan cinta';

  @override
  String homeThinkingOf(String name) {
    return 'Lagi memikirkan $name?';
  }

  @override
  String get homeTapHint => 'Ketuk hatinya, atau kirim pesan kecil';

  @override
  String homeTapSpoken(String name) {
    return 'Kirim sentuhan “memikirkanmu” ke $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Hati',
      'thinking': 'Memikirkanmu',
      'miss': 'Kangen',
      'hug': 'Peluk',
      'kiss': 'Cium',
      'proud': 'Bangga padamu',
      'love': 'Sayang kamu',
      'other': 'Hati',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name terus memikirkanmu',
      'miss': '$name kangen banget sama kamu',
      'hug': '$name mengirim pelukan hangat',
      'kiss': '$name mengirim ciuman',
      'proud': '$name bangga banget padamu',
      'love': '$name sayang kamu',
      'other': '$name sedang memikirkanmu',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered =>
      'Kalian sudah menjawab — ketuk untuk lihat! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'Menunggu $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name sudah menjawab. Giliranmu!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Jawab untuk membuka jawaban $name';
  }

  @override
  String get homeQuestionOfDay => 'Pertanyaan hari ini';

  @override
  String get homeChat => 'Chat';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chat, $countString belum dibaca';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name sudah bilang selamat malam 💤';
  }

  @override
  String get homeGoodnight => 'Ritual selamat malam';

  @override
  String get homeGoodnightHint => 'Bagikan momen terbaikmu hari ini';

  @override
  String homeLetterOpened(String name) {
    return 'Surat dari $name baru saja terbuka';
  }

  @override
  String homeSurprise(String name) {
    return '$name mengirimmu kejutan';
  }

  @override
  String homeReason(String name) {
    return 'Alasan hari ini dari $name sudah datang';
  }

  @override
  String get homeTapOpen => 'Ketuk untuk membuka';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ketuk untuk membuka · $countString lagi menunggu';
  }

  @override
  String get homeOnThisDay => 'Di hari ini';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tahun lalu',
      one: '1 tahun lalu',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'baru saja';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mnt lalu';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString jam lalu';
  }

  @override
  String get agoYesterday => 'Kemarin';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString hr lalu';
  }

  @override
  String get popupShow => 'Tampilkan acara di layarmu';

  @override
  String get popupShowHint =>
      'Supaya tiap acara terbuka sendiri tepat waktu, bahkan di layar kunci. Ketuk untuk mengizinkan.';

  @override
  String get popupAlarms => 'Izinkan alarm';

  @override
  String get popupAlarmsHint =>
      'Supaya acaramu terbuka dan berbunyi tepat waktu di ponsel ini. Ketuk untuk mengizinkan.';

  @override
  String get popupLater => 'Kamu tetap bisa menyalakannya dari kalender';

  @override
  String get popupAlarmTitle => 'Lihat alarmmu saat berbunyi';

  @override
  String get popupMissTitle => 'Jangan sampai terlewat';

  @override
  String get popupAlarmBody =>
      'Alarm bisa terbuka di layar, bahkan saat ponsel terkunci, supaya kamu bisa mematikannya atau membunyikannya lagi nanti.';

  @override
  String get popupMissBody =>
      'Saat waktunya tiba, Duosy bisa membukanya di layar, bahkan di atas aplikasi lain atau saat ponsel terkunci. Tanpa suara.';

  @override
  String get popupOverlayStep =>
      'Setelah ini Pengaturan ponsel terbuka: cari Duosy, nyalakan “Izinkan tampil di atas aplikasi lain”, lalu kembali.';

  @override
  String get popupExactTitle => 'Tepat waktu';

  @override
  String get popupExactBody =>
      'Supaya acaramu terbuka dan berbunyi tepat di menitnya. Setelah ini Pengaturan ponsel terbuka: nyalakan “Izinkan menyetel alarm dan pengingat” untuk Duosy, lalu kembali.';

  @override
  String get popupOpenSettings => 'Buka pengaturan';

  @override
  String get popupNoSettings =>
      'Tidak bisa membuka Pengaturan. Buka sendiri dan cari Duosy di bagian Aplikasi.';

  @override
  String get introBadge => 'Widget Pasangan & Bestie';

  @override
  String get introHomeTitle => 'Langsung di Layar Utamanya';

  @override
  String get introHomeBody =>
      'Kirim foto, catatan, atau coretan yang langsung mendarat di widget-nya.';

  @override
  String get introTwoTitle => 'Untuk Pasangan & Bestie';

  @override
  String get introTwoBody =>
      'Hitung mundur, streak, tanaman bersama, dan pertanyaan harian, dibuat untuk berdua.';

  @override
  String get introPrivateTitle => 'Privat, Hanya Berdua';

  @override
  String get introPrivateBody =>
      'Tanpa orang asing, tanpa profil publik. Hanya kamu dan orang tersayangmu.';

  @override
  String get introSkip => 'Lewati';

  @override
  String get introStart => 'Mulai';

  @override
  String get introNext => 'Lanjut';

  @override
  String get introNewNote => 'CATATAN BARU';

  @override
  String get introThinking => 'Memikirkan\nkamu';

  @override
  String get introSent => 'Terkirim';

  @override
  String get introCountdown => 'HITUNG MUNDUR';

  @override
  String get introDaysToGo => 'hari lagi';

  @override
  String get introStreak => 'STREAK';

  @override
  String get introDaysRow => 'hari berturut-turut';

  @override
  String get introPlant => 'TANAMAN KITA';

  @override
  String get introWatered => 'Disiram\nhari ini';

  @override
  String get introQuestion => 'PERTANYAAN HARIAN';

  @override
  String get introQuestionSample => 'Apa yang membuatmu tersenyum hari ini?';

  @override
  String get emailTypeFirst =>
      'Ketik emailmu dulu, lalu ketuk “Lupa kata sandi?”';

  @override
  String get emailResetSent =>
      'Jika email itu punya akun, tautannya sedang dikirim. Cek juga folder spam.';

  @override
  String get commonBack => 'Kembali';

  @override
  String get emailCreateTitle => 'Buat akunmu';

  @override
  String get emailSignInTitle => 'Masuk dengan email';

  @override
  String get emailCreateHint =>
      'Kami akan mengirim tautan untuk mengonfirmasi emailmu. Kamu bisa langsung mulai.';

  @override
  String get emailSignInHint =>
      'Pernah pakai Google? Kembali dan ketuk Lanjutkan dengan Google.';

  @override
  String get emailEmail => 'Email';

  @override
  String get emailPassword => 'Kata sandi';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Minimal $countString karakter';
  }

  @override
  String get emailShow => 'Tampilkan';

  @override
  String get emailHide => 'Sembunyikan';

  @override
  String get emailCreate => 'Buat akun';

  @override
  String get emailSignIn => 'Masuk';

  @override
  String get emailBusy =>
      'Menyiapkan akunmu. Ini bisa memakan waktu sampai satu menit.';

  @override
  String get emailHave => 'Sudah punya akun? Masuk';

  @override
  String get emailNew => 'Baru di sini? Buat akun';

  @override
  String get emailForgot => 'Lupa kata sandi?';

  @override
  String get welcomeAddGoogle => 'Tambahkan akun Google';

  @override
  String get welcomeAddGoogleBody =>
      'Belum ada akun Google di ponsel ini. Tambahkan di pengaturan ponsel, lalu kembali dan ketuk Lanjutkan dengan Google.';

  @override
  String get welcomeAddAccount => 'Tambah akun';

  @override
  String get welcomeOpenSettings =>
      'Buka Pengaturan › Akun › Tambah akun › Google';

  @override
  String get welcomeTitle => 'Orang favoritmu,\nlangsung di layar\nutamamu';

  @override
  String get welcomeBody =>
      'Kirim foto, catatan, dan coretan yang muncul di widget-nya dalam hitungan detik. Untuk pasangan dan sahabat.';

  @override
  String get welcomeGoogle => 'Lanjutkan dengan Google';

  @override
  String get welcomeDemo =>
      'Mode demo: akunmu tetap di perangkat ini dan pasangan simulasi akan bergabung.';

  @override
  String get welcomeAgree => 'Dengan melanjutkan, kamu menyetujui ';

  @override
  String get welcomeTerms => 'Ketentuan';

  @override
  String get welcomeAnd => ' dan ';

  @override
  String get welcomePrivacy => 'Kebijakan Privasi';

  @override
  String get welcomeAge => '. Khusus 18+.';

  @override
  String get welcomeEmail => 'Masuk atau daftar dengan email';

  @override
  String get welcomeMissYou => 'Kangen kamu!';

  @override
  String get profileName => 'Namamu';

  @override
  String get profileHint => 'mis. Sari';

  @override
  String get profileSave => 'Simpan';

  @override
  String get profileTitle => 'Orang tersayangmu memanggilmu apa?';

  @override
  String get profileShows => 'Ini tampil di widget-nya.';

  @override
  String get profileContinue => 'Lanjutkan';

  @override
  String get profileDelete => 'Hapus akun';

  @override
  String get profilePhoto => 'Ganti foto';

  @override
  String get profileTapPhoto => 'Ketuk foto untuk menggantinya';

  @override
  String get profileAge => 'Saya menyatakan berusia 18 tahun atau lebih';

  @override
  String connectedTitle(String name) {
    return 'Kamu dan $name sudah terhubung!';
  }

  @override
  String get connectedBody =>
      'Sekarang tambahkan widget Duosy supaya fotonya langsung mendarat di layar utamamu.';

  @override
  String get connectedSetUp => 'Pasang widget saya';

  @override
  String askNotifyTitle(String name) {
    return 'Tahu saat $name memikirkanmu';
  }

  @override
  String askNotifyBody(String name) {
    return 'Kami hanya memberi tahu hal-hal dari $name: foto baru, sentuhan hati, jawaban yang terbuka, dan tanamanmu. Kamu bisa mengaturnya kapan saja.';
  }

  @override
  String get askNotifyOn => 'Nyalakan notifikasi';

  @override
  String get commonNotNow => 'Nanti saja';

  @override
  String get askNotifySample => 'Foto baru 📸';

  @override
  String get pairWho => 'Kamu mau terhubung dengan siapa?';

  @override
  String get pairWhoHint => 'Duosy hanya untuk berdua. Ini bisa diubah nanti.';

  @override
  String get pairPartner => 'Pasangan saya';

  @override
  String get pairPartnerHint =>
      'Mode pasangan — catatan cinta, pertanyaan pedas, hari jadi';

  @override
  String get pairFriend => 'Sahabat saya';

  @override
  String get pairFriendHint =>
      'Mode sahabat — lelucon berdua, pertanyaan BFF, jalan-jalan';

  @override
  String pairSaveMemories(String name) {
    return 'Simpan kenanganmu dengan $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Kenangan dihapus setelah $date. Ekspor foto dan jawabanmu sebelum itu.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Kenangan dihapus setelah $date. Ekspor foto dan jawabanmu sebelum itu, atau terhubung lagi dengan $name untuk mengembalikan semuanya.';
  }

  @override
  String get pairExport => 'Ekspor kenangan';

  @override
  String get pairTheyAre => 'Dia adalah… (opsional)';

  @override
  String get pairHow =>
      'Salah satu dari kalian mengirim kode undangan, yang lain memasukkannya. Selesai, kalian terhubung.';

  @override
  String get pairInvite => 'Undang orang tersayangmu';

  @override
  String get pairHaveCode => 'Saya punya kode';

  @override
  String pairInviteYour(String label) {
    return 'Undang ${label}mu';
  }

  @override
  String get pairInviteHint =>
      'Kirim kode ini (atau tautannya). Saat kode dimasukkan di Duosy, kalian terhubung.';

  @override
  String get pairInviteFailed => 'Tidak bisa membuat kode undangan';

  @override
  String get commonTryAgain => 'Coba lagi';

  @override
  String get pairYourCode => 'Kodemu';

  @override
  String pairCodeSpoken(String code) {
    return 'Kode undangan $code';
  }

  @override
  String get pairCodeCopied => 'Kode disalin';

  @override
  String get pairCopyCode => 'Salin kode';

  @override
  String get pairNewCode => 'Buat kode baru';

  @override
  String get pairShareLink => 'Bagikan tautan undangan';

  @override
  String pairShareText(String link, String code) {
    return 'Ayo gabung di Duosy 👋 supaya kita bisa saling kirim ke layar utama: $link (kode $code)';
  }

  @override
  String get pairWaiting => 'Menunggu dia bergabung…';

  @override
  String get pairDemoJoin =>
      'Mode demo: pasangan simulasi akan bergabung dalam beberapa detik.';

  @override
  String get pairEnterCode => 'Masukkan kodenya';

  @override
  String get pairDemoCode =>
      'Mode demo: 6 karakter apa pun menghubungkanmu dengan pasangan simulasi.';

  @override
  String get pairFindCode =>
      'Lihat di aplikasi Duosy-nya, di “Undang orang tersayangmu”.';

  @override
  String get pairInviteCode => 'Kode undangan';

  @override
  String get pairConnect => 'Hubungkan';

  @override
  String get pairExpired => 'Kode ini sudah kedaluwarsa';

  @override
  String get pairExpiresMinute => 'Berakhir satu menit lagi';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Berakhir $countString menit lagi';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Berakhir $countString jam lagi';
  }

  @override
  String tutorialSpoken(String name) {
    return 'Layar utama ponsel dengan foto dari $name di widget Duosy';
  }

  @override
  String get tutorialSentPhoto => 'mengirim foto';

  @override
  String get tutorialNow => 'baru saja';

  @override
  String get tutorialPutBefore => 'Taruh ';

  @override
  String get tutorialPutAfter => ' di layar utamamu';

  @override
  String get tutorialSetBefore => 'Beres! ';

  @override
  String get tutorialSetAfter => ' ada di layar utamamu';

  @override
  String get tutorialSetBody =>
      'Semua yang dia kirim sekarang muncul di sana, tanpa membuka aplikasi.';

  @override
  String get tutorialPutBody =>
      'Widget adalah jantungnya Duosy. Semua yang dia kirim langsung muncul di sini.';

  @override
  String get tutorialOrPlace => 'Atau pasang sendiri';

  @override
  String get tutorialHow => 'Cara menambahkannya';

  @override
  String get tutorialBigger => 'Mau foto lebih besar?';

  @override
  String get tutorialBiggerHint => 'Tekan lama widget lalu tarik tepinya.';

  @override
  String get tutorialAdd => 'Tambah ke layar utama';

  @override
  String get commonDone => 'Selesai';

  @override
  String get tutorialLater => 'Nanti saja';

  @override
  String get stepHold => 'Tahan';

  @override
  String get stepHoldHint => 'tempat kosong di layar utama';

  @override
  String get stepFind => 'Cari';

  @override
  String get stepFindHint => '“Duosy” di bagian Widget';

  @override
  String get stepDrop => 'Lepas';

  @override
  String get stepDropHint => 'widget foto di tempatnya';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Setelah dilihat',
      'day': '24 jam',
      'week': '7 hari',
      'month': '1 bulan',
      'year': '1 tahun',
      'other': 'Tidak pernah',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Dilihat',
      'day': '24j',
      'week': '7h',
      'month': '1bl',
      'year': '1th',
      'other': 'Mati',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'setelah dilihat',
      'day': '24 jam',
      'week': '7 hari',
      'month': '1 bulan',
      'year': '1 tahun',
      'other': 'mati',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (bawaan)';
  }

  @override
  String get chatYou => 'Kamu';

  @override
  String get chatTtlTitle => 'Pesan sementara';

  @override
  String get chatTtlFirst =>
      'Pesan baru hilang setelah waktu ini sejak dikirim, untuk kalian berdua. Setelah kamu mengaturnya, hanya kamu yang bisa mengubahnya.';

  @override
  String get chatTtlMine =>
      'Pesan baru hilang setelah waktu ini sejak dikirim, untuk kalian berdua. Hanya kamu yang bisa mengubahnya.';

  @override
  String chatTtlTheirs(String name) {
    return '$name yang mengatur ini, jadi hanya $name yang bisa mengubahnya. Pilih satu untuk memintanya ke $name.';
  }

  @override
  String get chatTtlViewedHint =>
      'Setelah dilihat: hilang begitu sudah dilihat dan chat ditutup.';

  @override
  String chatTtlAsked(String name) {
    return 'Sudah minta ke $name. Berubah saat $name setuju.';
  }

  @override
  String get chatSendPhoto => 'Kirim foto';

  @override
  String chatSendPhotoHint(String name) {
    return 'Foto muncul di chat kalian dengan $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dibuka $countString kali dari $limit',
      one: 'Dibuka sekali dari $limit',
      zero: 'Belum dibuka, dari $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Snap ini sudah hilang';

  @override
  String get chatPhotoLocked =>
      'Kamu sudah melihat foto ini. Sekarang terkunci 🔒';

  @override
  String get chatSavedPhotos => 'Disimpan ke fotomu';

  @override
  String get chatMicOff => 'Nyalakan mikrofon untuk mengirim pesan suara';

  @override
  String get chatRecordFailed => 'Tidak bisa mulai merekam';

  @override
  String get chatHoldLonger => 'Tahan sedikit lebih lama untuk merekam';

  @override
  String get chatSavedToast => 'Disimpan. Pesan ini tidak akan hilang';

  @override
  String chatUnsaved(String what) {
    return 'Batal disimpan. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Hilang dalam $label';
  }

  @override
  String get chatGoesSeen => 'Hilang setelah dilihat';

  @override
  String get chatStays => 'Tetap ada sampai kamu menghapusnya';

  @override
  String chatDownloadNote(String name) {
    return '$name akan tahu kalau kamu mengunduh fotonya';
  }

  @override
  String get chatReply => 'Balas';

  @override
  String get chatCopy => 'Salin';

  @override
  String get chatDownload => 'Unduh';

  @override
  String get chatSave => 'Simpan';

  @override
  String get chatUnsave => 'Batal simpan';

  @override
  String get chatDelete => 'Hapus';

  @override
  String get chatCopied => 'Disalin';

  @override
  String get chatMoreReactions => 'Reaksi lainnya';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hapus $countString pesan?';
  }

  @override
  String get chatRemoveLine => 'Hapus baris ini?';

  @override
  String get chatDeleteOne => 'Hapus pesan ini?';

  @override
  String get chatRemoveForMe => 'Hapus untuk saya';

  @override
  String get chatDeleteForMe => 'Hapus untuk saya';

  @override
  String chatStillHasMany(String name) {
    return '$name masih memilikinya';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name masih memilikinya';
  }

  @override
  String get chatDeleteBoth => 'Hapus untuk kita berdua';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString pesan dihapus untukmu';
  }

  @override
  String get chatDeletedOne => 'Dihapus untukmu';

  @override
  String get chatUndo => 'Urungkan';

  @override
  String get chatStopChoosing => 'Berhenti memilih';

  @override
  String get chatDeleteMessages => 'Hapus pesan';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hapus ($countString)';
  }

  @override
  String get chatTyping => 'mengetik…';

  @override
  String get chatJustTwo => 'Hanya kalian berdua';

  @override
  String get chatAudioCall => 'Panggilan audio';

  @override
  String get chatOpenInDuosy => 'Buka di Duosy';

  @override
  String get chatReplyingSelf => 'Membalas dirimu sendiri';

  @override
  String chatReplyingTo(String name) {
    return 'Membalas $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Pesan untuk $name';
  }

  @override
  String get chatRecordVoice => 'Rekam pesan suara';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'snap',
      'other': 'foto',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Kamu screenshot $what milikmu sendiri',
      'mineTheirs': 'Kamu screenshot $what dari $name',
      'theirsOwn': '$name screenshot $what miliknya sendiri',
      'other': '$name screenshot $what darimu',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Kamu merekam $what milikmu sendiri',
      'mineTheirs': 'Kamu merekam $what dari $name',
      'theirsOwn': '$name merekam $what miliknya sendiri',
      'other': '$name merekam $what darimu',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Kamu menyimpan fotomu sendiri',
      'mineTheirs': 'Kamu menyimpan foto $name',
      'theirsOwn': '$name menyimpan fotonya sendiri',
      'other': '$name menyimpan fotomu',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Kamu mengambil screenshot',
      'recording': 'Kamu merekam layar',
      'saved': 'Kamu menyimpan foto',
      'ttlOff': 'Kamu mematikan hapus otomatis',
      'ttlAskOff': 'Kamu meminta hapus otomatis dimatikan',
      'other': 'Kamu membiarkan hapus otomatis seperti semula',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name mengambil screenshot',
      'recording': '$name merekam layar',
      'saved': '$name menyimpan foto',
      'ttlOff': '$name mematikan hapus otomatis',
      'ttlAskOff': '$name meminta hapus otomatis dimatikan',
      'other': '$name membiarkan hapus otomatis seperti semula',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Kamu mengatur hapus otomatis: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name mengatur hapus otomatis: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Kamu meminta hapus otomatis: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name meminta hapus otomatis: $choice';
  }

  @override
  String get chatCallNotConnected => 'Panggilan tidak tersambung';

  @override
  String get chatCallNoAnswer => 'Panggilan · Tidak dijawab';

  @override
  String get chatCallMissed => 'Panggilan tak terjawab';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name menolak panggilan';
  }

  @override
  String get chatCallYouDeclined => 'Kamu menolak panggilan';

  @override
  String chatCallYou(String length) {
    return 'Kamu menelepon · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name menelepon · $length';
  }

  @override
  String get chatUpdateApp => 'Perbarui aplikasi untuk melihat ini';

  @override
  String get chatCallAgain => 'Telepon lagi';

  @override
  String get chatCallBack => 'Telepon balik';

  @override
  String get chatView => 'Lihat';

  @override
  String get chatTtlChanged => '✓ Diubah';

  @override
  String chatTtlTheyKept(String name) {
    return '$name membiarkannya';
  }

  @override
  String get chatTtlYouKept => 'Kamu membiarkannya';

  @override
  String chatTtlTheyOff(String name) {
    return '$name mematikannya';
  }

  @override
  String get chatTtlYouOff => 'Kamu mematikannya';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name memilih $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Kamu memilih $choice';
  }

  @override
  String get chatTtlReplaced => 'Diganti';

  @override
  String get chatDecline => 'Tolak';

  @override
  String get chatAccept => 'Terima';

  @override
  String chatWaitingFor(String name) {
    return 'Menunggu $name';
  }

  @override
  String get chatNotChanged => 'Tidak diubah';

  @override
  String get chatSnap => 'Snap';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sisa $countString kali lihat',
      one: 'sisa 1 kali lihat',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Mengirim…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString kali',
      two: 'dua kali',
      one: 'sekali',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Terkirim';

  @override
  String chatDeliveredOpens(String times) {
    return 'Terkirim · bisa dibuka $times';
  }

  @override
  String get chatOpened => 'Dibuka';

  @override
  String get chatSeenLocked => 'Dilihat · terkunci';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Dilihat $seen/$limit · terkunci';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Dilihat $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit dilihat · $left';
  }

  @override
  String get chatTapDownload => 'Ketuk untuk mengunduh';

  @override
  String get chatDownloadsOnline => 'Diunduh saat kamu online';

  @override
  String chatLoadingPct(String percent) {
    return 'Memuat… $percent%';
  }

  @override
  String get chatLoading => 'Memuat…';

  @override
  String get chatTapView => 'Ketuk untuk melihat';

  @override
  String get chatTapViewPhoto => 'Ketuk untuk melihat foto';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString foto gagal terkirim · ketuk untuk mencoba lagi',
      one: '1 foto gagal terkirim · ketuk untuk mencoba lagi',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'Menunggu internet';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Mengirim $countString foto…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Mengirim $number dari $total…';
  }

  @override
  String get chatRemove => 'Hapus';

  @override
  String get chatStopSending => 'Berhenti mengirim';

  @override
  String chatTapRetry(String error) {
    return '$error · Ketuk untuk mencoba lagi';
  }

  @override
  String get chatWaiting => 'Menunggu…';

  @override
  String chatPreparing(String percent) {
    return 'Menyiapkan… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Mengirim… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Suara · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Foto',
      'voice': '🎤 Pesan suara',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Pesan dihapus';

  @override
  String get chatSaved => 'Disimpan';

  @override
  String get chatSeen => 'Dilihat';

  @override
  String chatTtlTip(String label) {
    return 'Pesan sementara: $label';
  }

  @override
  String get chatCancelReply => 'Batal membalas';

  @override
  String get chatSendSnapTip => 'Kirim snap sementara';

  @override
  String callLengthSec(String s) {
    return '$s dtk';
  }

  @override
  String callLengthMin(String m) {
    return '$m mnt';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m mnt $s dtk';
  }

  @override
  String callLengthHr(String h) {
    return '$h jam';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h jam $m mnt';
  }

  @override
  String get chatSaveToPhone => 'Simpan ke ponsel';

  @override
  String get chatKept =>
      'Pesan disimpan. Ketuk untuk membuatnya hilang otomatis.';

  @override
  String get chatGoViewed => 'Pesan hilang setelah dilihat dan chat ditutup.';

  @override
  String chatGoAfter(String label) {
    return 'Pesan hilang setelah $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Hai kamu 💜';

  @override
  String get chatStarterThinking => 'Lagi mikirin kamu 🥰';

  @override
  String get chatStarterDay => 'Gimana harimu?';

  @override
  String get chatStarterHeyFriend => 'Hai kamu 👋';

  @override
  String get chatStarterGuess => 'Tebak apa yang terjadi 😄';

  @override
  String chatSayHi(String name) {
    return 'Sapa $name';
  }

  @override
  String get chatOnlyTwo =>
      'Hanya kalian berdua. Tidak ada orang lain yang bisa melihat chat ini.';

  @override
  String get chatNewest => 'Pesan terbaru';

  @override
  String get snapNoCamera => 'Ponsel ini tidak punya kamera';

  @override
  String get snapAllowCamera =>
      'Izinkan kamera di Pengaturan untuk mengirim snap';

  @override
  String get snapAllowMic =>
      'Izinkan mikrofon di Pengaturan untuk mengirim snap';

  @override
  String get snapCameraFailed => 'Kamera tidak bisa dibuka';

  @override
  String get snapTapStart => 'Ketuk untuk mulai, ketuk lagi untuk berhenti';

  @override
  String get commonOpenSettings => 'Buka Pengaturan';

  @override
  String get commonClose => 'Tutup';

  @override
  String snapSeconds(String seconds) {
    return 'Snap $seconds dtk';
  }

  @override
  String get snapStop => 'Berhenti merekam';

  @override
  String get snapStart => 'Mulai merekam';

  @override
  String get snapSwitch => 'Ganti kamera';

  @override
  String get snapTapStop => 'Ketuk untuk berhenti';

  @override
  String snapTapRecord(String seconds) {
    return 'Ketuk untuk merekam, maksimal $seconds detik';
  }

  @override
  String get photoCamera => 'Kamera';

  @override
  String get photoGallery => 'Galeri';

  @override
  String get photoStaysHint => 'Foto tetap di chat seperti pesan lainnya.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name bisa membukanya $times, lalu terkunci. Foto tidak bisa disimpan, dan kamu akan tahu kalau di-screenshot.';
  }

  @override
  String get photoNoLimit => 'Tanpa batas';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kali',
      one: 'kali',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'Lihat $times';
  }

  @override
  String get photoSend => 'Kirim foto';

  @override
  String get snapSendTitle => 'Kirim snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name bisa menontonnya $times, lalu hilang. Snap tidak bisa disimpan, dan kamu akan tahu kalau di-screenshot.';
  }

  @override
  String get snapSend => 'Kirim snap';

  @override
  String get snapOpenFailed => 'Tidak bisa membukanya. Coba lagi.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap dari $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Foto dari $name';
  }

  @override
  String get snapLast => 'Terakhir kali, lalu hilang';

  @override
  String get photoLast => 'Terakhir kali, lalu terkunci 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sisa $countString kali lihat setelah ini',
      one: 'sisa 1 kali lihat setelah ini',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · ketuk untuk menutup';
  }

  @override
  String get voiceCancel => 'Batalkan rekaman';

  @override
  String get voiceSend => 'Kirim pesan suara';

  @override
  String get voiceFailed => 'Tidak bisa memutar pesan suara itu';

  @override
  String get voicePause => 'Jeda';

  @override
  String get voicePlay => 'Putar pesan suara';

  @override
  String voiceSpeed(String speed) {
    return 'Kecepatan putar $speed';
  }

  @override
  String get cameraOffTitle => 'Kamera mati untuk Duosy';

  @override
  String get cameraOffBody =>
      'Nyalakan kamera untuk Duosy di Pengaturan agar bisa memotret.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name memberi reaksi $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name juga memberi reaksi $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'Hapus reaksi $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'Beri reaksi $emoji';
  }

  @override
  String get replyLove => 'Suka banget 😍';

  @override
  String get replyMissFriend => 'Kangen kamu 🤗';

  @override
  String get replyMissCouple => 'Kangen kamu 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Telepon aku? 📞';

  @override
  String get replyAww => 'Aww 🥺';

  @override
  String get replySame => 'Sama! ✨';

  @override
  String get sendQueued =>
      'Tidak ada koneksi. Akan terkirim sendiri saat kamu online lagi 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Terkirim ke $name $emoji';
  }

  @override
  String get replyFromSecret => 'Dari pengagum rahasia 🕵️';

  @override
  String replyFrom(String name) {
    return 'Dari $name';
  }

  @override
  String get replyNothing => 'Belum ada apa-apa';

  @override
  String get replyNothingHint =>
      'Saat dia mengirim sesuatu, akan muncul di sini dan di widget-mu.';

  @override
  String get replyQuick => 'Balasan cepat';

  @override
  String get replyHeart => 'Kirim hati';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Bestie',
      'Love': 'Cinta',
      'Fun': 'Seru',
      'Cozy': 'Nyaman',
      'other': 'Musiman',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Foto lain';

  @override
  String get sendAnotherHint => 'Stiker dan keteranganmu tetap ada.';

  @override
  String get sendLocationBuild =>
      'Lokasi belum siap di versi ini — hentikan aplikasi lalu jalankan lagi.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Tidak bisa membuka kamera atau lokasi ($error).';
  }

  @override
  String get sendLocationNotFound =>
      'Tidak bisa menemukan lokasimu. Coba lagi.';

  @override
  String get sendAnonymous =>
      'Terkirim anonim 🕵️ Ungkap dari Kenangan kalau kamu sudah siap';

  @override
  String sendDone(String name, String emoji) {
    return 'Terkirim ke widget $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Kamu sudah mengirim $countString hari ini';
  }

  @override
  String sendLimitAd(String number) {
    return 'Kirim tanpa batas dengan Duosy Plus — untuk kalian berdua. Atau tonton iklan singkat untuk +$number lagi hari ini.';
  }

  @override
  String get sendLimitTomorrow =>
      'Kirim tanpa batas dengan Duosy Plus — untuk kalian berdua. Atau kirim lagi besok.';

  @override
  String sendWatchAd(String number) {
    return 'Tonton iklan untuk +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number kiriman terbuka untuk hari ini';
  }

  @override
  String get sendSaveMemories => 'Simpan juga ke Kenangan';

  @override
  String get sendSecret => 'Kirim sebagai pengagum rahasia 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name tidak akan tahu ini darimu sampai kamu mengungkapnya';
  }

  @override
  String sendToWidget(String name) {
    return 'Kirim ke widget $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Sisa $left dari $total hari ini';
  }

  @override
  String get sendNote => 'Catatan';

  @override
  String get sendDoodle => 'Coretan';

  @override
  String get sendLocation => 'Lokasi';

  @override
  String get sendPhotoHint =>
      'Cubit untuk ubah ukuran, tarik untuk geser, ketuk dua kali untuk pas atau penuh';

  @override
  String get sendStickerHint =>
      'Tarik stiker untuk geser, cubit untuk ubah ukuran, tekan lama untuk menghapus';

  @override
  String get sendShareMoment => 'Bagikan momen';

  @override
  String get sendRotate => 'Putar';

  @override
  String get sendAddSticker => 'Tambah stiker';

  @override
  String get sendOtherPhoto => 'Pilih foto lain';

  @override
  String get sendPenSize => 'Ukuran pena';

  @override
  String get sendEraser => 'Penghapus';

  @override
  String get sendDrawOver => 'Gambar di atas foto';

  @override
  String get sendRemovePhoto => 'Hapus foto';

  @override
  String get sendWhere => 'Tunjukkan di mana kamu';

  @override
  String get sendWhereHint =>
      'Ambil foto — kami akan menandainya dengan tempat dan waktumu.';

  @override
  String get sendOpenCamera => 'Buka kamera';

  @override
  String get sendUpdateLocation => 'Perbarui lokasi';

  @override
  String get sendRetake => 'Foto ulang';

  @override
  String get sendFinding => 'Mencari lokasimu…';

  @override
  String get sendNoLocation => 'Lokasi tidak tersedia';

  @override
  String get sendHere => 'Di sini sekarang';

  @override
  String get sendPenColour => 'Warna pena';

  @override
  String get sendCaption => 'Tambah keterangan';

  @override
  String get sendWriteSweet => 'Tulis sesuatu yang manis…';

  @override
  String sendBackground(String name) {
    return 'Latar $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Bulat',
      'serif': 'Serif',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Kenangan';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Foto',
      'note': 'Catatan',
      'doodle': 'Coretan',
      'location': 'Lokasi',
      'other': 'Kenangan',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha aku suka ini 😂';

  @override
  String get memStart => 'Buku kenangan kalian dimulai di sini';

  @override
  String get memStartBody =>
      'Semua yang kalian kirim tersimpan di sini, bulan demi bulan.';

  @override
  String get memSend => 'Kirim sesuatu';

  @override
  String get memAdmirer => 'Pengagum rahasia 🕵️';

  @override
  String get commonShare => 'Bagikan';

  @override
  String get memTakeBack => 'Tarik kembali';

  @override
  String get memTakeBackTitle => 'Tarik ini kembali?';

  @override
  String memTakeBackBody(String name) {
    return 'Ini hilang untuk kalian berdua, juga dari widget $name.';
  }

  @override
  String get memTakenBack => 'Ditarik kembali';

  @override
  String get memNotFound => 'Tidak ditemukan';

  @override
  String get memYouRevealed => 'Kamu sudah mengungkap dirimu 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Pengagum rahasiamu ternyata $name 💘';
  }

  @override
  String get memGuess => 'Dari pengagum rahasia… bisa tebak? 👀';

  @override
  String get memSentSecret => 'Terkirim anonim · Ungkap bahwa itu kamu';

  @override
  String get memRevealTitle => 'Ungkap dirimu?';

  @override
  String memRevealBody(String name) {
    return '$name akan tahu bahwa ini darimu.';
  }

  @override
  String get memReveal => 'Ungkap';

  @override
  String get memRevealed => 'Terungkap! 💘';

  @override
  String get calTitle => 'Kalender kita';

  @override
  String get commonAdd => 'Tambah';

  @override
  String get calComingUp => 'Segera datang';

  @override
  String get calTodayBang => 'Hari ini!';

  @override
  String get calNothing => 'Belum ada rencana';

  @override
  String get calNothingHint => 'Ketuk untuk merencanakan sesuatu bersama 💫';

  @override
  String get calPlanSomething => 'Buat rencana';

  @override
  String get calPrevMonth => 'Bulan sebelumnya';

  @override
  String get calNextMonth => 'Bulan berikutnya';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString acara',
      one: '1 acara',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time untuk $name';
  }

  @override
  String get calDeleteTitle => 'Hapus ini?';

  @override
  String calDeleteBody(String title) {
    return '“$title” akan dihapus untuk kalian berdua.';
  }

  @override
  String calUntilIn(String date) {
    return 'sampai $date';
  }

  @override
  String get calAllDay => 'Seharian';

  @override
  String get calAllDayIn => 'seharian';

  @override
  String get calEveryYearIn => 'setiap tahun';

  @override
  String get calOnlineIn => 'online';

  @override
  String get calInPersonIn => 'langsung ketemu';

  @override
  String calDaysShort(String days) {
    return '${days}h';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Hapus $title';
  }

  @override
  String get unitMin => 'mnt';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jam',
      one: 'jam',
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
      other: 'hari',
      one: 'hari',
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
      other: 'minggu',
      one: 'minggu',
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
      other: '$countString menit',
      one: '1 menit',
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
      other: '$countString jam',
      one: '1 jam',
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
      other: '$countString minggu',
      one: '1 minggu',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'Tepat waktunya';

  @override
  String get remindOnDay => 'Di harinya';

  @override
  String get remindAtTimeIn => 'tepat waktunya';

  @override
  String get remindOnDayIn => 'di harinya';

  @override
  String remindBefore(String span) {
    return '$span sebelumnya';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hari sebelumnya pukul $time',
      one: 'Sehari sebelumnya pukul $time',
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
      other: '$countString hari sebelumnya pukul $time',
      one: 'sehari sebelumnya pukul $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when pukul $clock';
  }

  @override
  String get remindTitle => 'Ingatkan kita sebelumnya';

  @override
  String remindNow(String when, String again) {
    return 'Sekarang: $when, dan lagi $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Kalian berdua mendapat notifikasi, dan lagi $again.';
  }

  @override
  String get remindCustom => 'Khusus';

  @override
  String remindWholeDays(String when) {
    return 'Pengingat seharian dihitung per hari penuh: $when';
  }

  @override
  String get calPickEmoji => 'Pilih emoji';

  @override
  String get calPickEmojiHint => 'Tampil di kalender dan hitung mundur';

  @override
  String get calPlanWhat => 'Apa rencananya?';

  @override
  String get calChangeEmoji => 'Ganti emoji';

  @override
  String get calPlaceOnline => 'Tautan atau aplikasi panggilan (opsional)';

  @override
  String get calPlace => 'Di mana (opsional)';

  @override
  String get calSetNotes => 'Catatan';

  @override
  String get calSetYearly => 'Setiap tahun';

  @override
  String get calSetCountdown => 'Hitung mundur';

  @override
  String get calMoreDate => 'Catatan, ulangi, hitung mundur';

  @override
  String get calMoreAll => 'Tempat, catatan, ulangi, hitung mundur';

  @override
  String get calNameFirst => 'Beri nama dulu';

  @override
  String get calHintDate => 'Makan malam di Luigi';

  @override
  String get calHintTrip => 'Liburan ke Bali';

  @override
  String get calHintCall => 'Telepon lama';

  @override
  String get calHintBirthday => 'Ulang tahun Sam';

  @override
  String get calHintOther => 'Ada acara apa?';

  @override
  String get calAddOurs => 'Tambah ke kalender kita';

  @override
  String get commonEdit => 'Edit';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Rencanakan nongkrong',
      'other': 'Rencanakan kencan',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Tambah ke kalender';

  @override
  String get calPassed => 'Ini sudah lewat. Ketuk untuk mengubahnya.';

  @override
  String calTheirsNote(String theirs) {
    return 'Itu $theirs. Pengingat sampai ke kalian berdua di saat yang sama.';
  }

  @override
  String get calInPerson => 'Langsung ketemu';

  @override
  String get calOnline => 'Online';

  @override
  String get calRemindUs => 'Ingatkan kita';

  @override
  String get calAlarm => 'Bunyikan sebagai alarm';

  @override
  String get calAlarmHint => 'Kedua ponsel berbunyi sampai dihentikan';

  @override
  String calRings(String when) {
    return 'Ponsel kalian berbunyi $when, bahkan tanpa internet.';
  }

  @override
  String calNotified(String when) {
    return 'Kalian berdua mendapat notifikasi $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Kalian berdua mendapat notifikasi $when, dan lagi $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'Di harinya pukul $clock, ini juga terbuka di kedua layar kalian, tanpa suara.';
  }

  @override
  String get calOpensTime =>
      'Saat waktunya tiba, ini juga terbuka di kedua layar kalian, tanpa suara.';

  @override
  String get calMore => 'Opsi lainnya';

  @override
  String get calRepeats => 'Ulangi setiap tahun';

  @override
  String get calRepeatsHint => 'Ulang tahun, hari jadi';

  @override
  String get calShowCountdown => 'Tampilkan sebagai hitung mundur';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Paket gratis berisi $countString hitung mundur',
      one: 'Paket gratis berisi 1 hitung mundur',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'Besar di Beranda dan di widget hitung mundur';

  @override
  String get calNotesHint => 'Catatan (opsional)';

  @override
  String get remindTooClose =>
      'Terlalu dekat: kalian berdua akan diingatkan di harinya';

  @override
  String get remindPassed => 'Ini sudah lewat';

  @override
  String get remindHelpOn => 'Ingatkan kita pada';

  @override
  String get remindHelpAt => 'Ingatkan kita pukul';

  @override
  String get remindErrBefore => 'Pilih waktu sebelum acara';

  @override
  String get remindErrMax => 'Pilih maksimal 60 hari sebelumnya';

  @override
  String get remindErrPassed => 'Waktu itu sudah lewat';

  @override
  String get remindErrMidnight => 'Pilih waktu setelah tengah malam';

  @override
  String get remindAskDays => 'Berapa hari sebelumnya kalian mau diingatkan?';

  @override
  String get remindAskLong => 'Berapa lama sebelumnya kalian mau diingatkan?';

  @override
  String get remindLongHint => 'Berapa lama sebelumnya';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'menit',
      'hours': 'jam',
      'other': 'hari',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Pilih maksimal 60 hari';

  @override
  String get remindOrDay => 'Atau pilih hari & jam';

  @override
  String get remindOrDate => 'Atau pilih tanggal & jam';

  @override
  String get commonSet => 'Atur';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Kencan',
      'hangout': 'Nongkrong',
      'meetup': 'Ketemuan',
      'trip': 'Perjalanan',
      'call': 'Telepon',
      'birthday': 'Ulang tahun',
      'anniversary': 'Hari jadi',
      'other': 'Lainnya',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'Kapan?';

  @override
  String get whenTime => 'Pada jam tertentu';

  @override
  String get whenDays => 'Beberapa hari';

  @override
  String whenFrom(String date) {
    return 'Dari $date';
  }

  @override
  String whenUntil(String date) {
    return 'Sampai $date';
  }

  @override
  String get whenHour => 'Jam';

  @override
  String get whenMinute => 'Menit';

  @override
  String get opensReady => 'Siap dibuka';

  @override
  String opensWhen(String when) {
    return 'Terbuka $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Terbuka untuk $name $when';
  }

  @override
  String opensMin(String minutes) {
    return '$minutes mnt lagi';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hari lagi',
      one: '1 hari lagi',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'hari ini pukul $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'besok pukul $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day pukul $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time waktunya';
  }

  @override
  String get photoAdd => 'Tambah foto';

  @override
  String get photoChange => 'Ganti foto';

  @override
  String get capsuleFailed => 'Tidak bisa membuka yang ini. Coba lagi nanti.';

  @override
  String get lettersTitle => 'Surat dari masa depan';

  @override
  String get lettersEmpty => 'Menulis untuk masa depan';

  @override
  String lettersEmptyBody(String name) {
    return 'Segel surat, foto, atau janji untuk $name. Terbuka di hari pilihanmu: hari jadi, liburan, atau sekadar hari Selasa biasa.';
  }

  @override
  String get lettersWrite => 'Tulis surat';

  @override
  String lettersForYou(String name) {
    return 'Untukmu dari $name';
  }

  @override
  String letterFrom(String name) {
    return 'Surat dari $name';
  }

  @override
  String letterFor(String name) {
    return 'Surat untuk $name';
  }

  @override
  String letterOpened(String date) {
    return 'Dibuka $date';
  }

  @override
  String get lettersByYou => 'Ditulis olehmu';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name membacanya $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Terkirim — menunggu $name membukanya';
  }

  @override
  String get letterTitleMiss => 'Buka saat kamu kangen aku';

  @override
  String get letterTitleSad => 'Buka saat kamu sedih';

  @override
  String get letterTitleSleep => 'Buka saat kamu tidak bisa tidur';

  @override
  String get letterTitleFriends => 'Buka di hari jadi persahabatan kita';

  @override
  String get letterTitleCouple => 'Buka di hari jadi kita';

  @override
  String get letterTitleLaugh => 'Buka saat kamu butuh tertawa';

  @override
  String get letterTitleBirthday => 'Buka di hari ulang tahunmu';

  @override
  String get letterTomorrow => 'Besok';

  @override
  String get letterInWeek => 'Seminggu lagi';

  @override
  String get letterInMonth => 'Sebulan lagi';

  @override
  String get letterInYear => 'Setahun lagi';

  @override
  String get letterOurFriends => 'Hari jadi persahabatan kita 👯';

  @override
  String get letterOurCouple => 'Hari jadi kita 💞';

  @override
  String get letterWhenHelp => 'Kapan surat ini terbuka?';

  @override
  String get letterFuture => 'Pilih waktu di masa depan';

  @override
  String get letterChoose => 'Pilih kapan terbuka';

  @override
  String letterSealed(String emoji, String when) {
    return 'Disegel $emoji terbuka $when';
  }

  @override
  String get letterEnvelope => 'Di amplop';

  @override
  String get letterYours => 'Suratmu';

  @override
  String letterDear(String name) {
    return 'Untuk $name,';
  }

  @override
  String get letterPhoto => 'Selipkan foto di dalamnya';

  @override
  String get letterWhen => 'Kapan terbuka?';

  @override
  String get letterPickDate => 'Pilih tanggal';

  @override
  String get letterSeal => 'Segel suratnya';

  @override
  String letterSealHint(String name) {
    return '$name akan melihat amplopnya, tapi bukan isinya, sampai waktunya terbuka.';
  }

  @override
  String get letterTitle => 'Surat';

  @override
  String get letterGone => 'Surat ini sudah tidak ada';

  @override
  String get letterGoneBody =>
      'Surat ini dihapus, jadi tidak ada yang bisa dibuka.';

  @override
  String get letterMe => 'Saya';

  @override
  String letterYoursFor(String name) {
    return 'Suratmu untuk $name';
  }

  @override
  String get letterDelete => 'Hapus surat';

  @override
  String get letterDeleteTitle => 'Hapus surat ini?';

  @override
  String letterDeleteBody(String name) {
    return '$name tidak akan menerimanya.';
  }

  @override
  String get letterYou => 'kamu';

  @override
  String get letterShare => 'Bagikan surat ini';

  @override
  String get letterNoPeek => 'Dilarang ngintip! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n hr';
  }

  @override
  String letterLeftHours(String n) {
    return '$n jam';
  }

  @override
  String letterLeftMin(String n) {
    return '$n mnt';
  }

  @override
  String letterSealedUntil(String date) {
    return 'Disegel sampai $date';
  }

  @override
  String letterToGo(String left) {
    return '$left lagi';
  }

  @override
  String letterWritten(String date) {
    return 'Ditulis $date';
  }

  @override
  String get letterOpen => 'Buka suratnya';

  @override
  String letterShareText(String emoji, String url) {
    return 'Surat yang menunggu harinya $emoji\nDuosy adalah aplikasi untuk pasangan dan sahabat: tulis surat sekarang, dan terbuka di hari pilihanmu. Coba bersama orang tersayangmu: $url';
  }

  @override
  String get letterSharePicture => 'Ini gambar yang akan dilihat orang';

  @override
  String get plusBanner =>
      'Kirim tanpa batas dan lainnya dengan Duosy Plus — untuk kalian berdua ✨';

  @override
  String get todoNewList => 'Daftar baru';

  @override
  String get todoEditList => 'Edit daftar';

  @override
  String get todoNewListHint =>
      'Belanja, persiapan liburan, rumah… satu daftar untuk tiap hal';

  @override
  String get todoEditListHint => 'Ganti nama atau pilih emoji baru';

  @override
  String get todoListExample => 'Belanja, Persiapan liburan…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Simpan daftar';

  @override
  String get todoDeleteList => 'Hapus daftar';

  @override
  String commonDeleteNamed(String title) {
    return 'Hapus “$title”?';
  }

  @override
  String get todoDeleteListBody =>
      'Tugas di dalamnya juga dihapus, untuk kalian berdua.';

  @override
  String get todoTitle => 'Tugas kita';

  @override
  String get todoNewTask => 'Tugas baru';

  @override
  String get todoEditTask => 'Edit tugas';

  @override
  String get todoForWho => 'Untukmu, untuknya, atau untuk kalian berdua';

  @override
  String get todoShowAll => 'Tampilkan semua';

  @override
  String get todoShowMine => 'Tampilkan punyaku saja';

  @override
  String get commonAll => 'Semua';

  @override
  String get todoToDo => 'Belum selesai';

  @override
  String todoForYou(String num) {
    return '$num untukmu';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num terlambat';
  }

  @override
  String get todoAllDone => 'Semua selesai!';

  @override
  String todoLeft(String num) {
    return '$num belum selesai';
  }

  @override
  String get todoTeamwork => 'Tidak ada yang tersisa. Kerja sama yang hebat 💜';

  @override
  String get todoJustYours => 'Hanya tugasmu';

  @override
  String get todoTogether => 'Centang bersama-sama';

  @override
  String get todoNoneYou => 'Tidak ada untukmu!';

  @override
  String get todoNone => 'Tidak ada tugas!';

  @override
  String get todoNoneBody =>
      'Tambah tugas untukmu, untuknya, atau untuk kalian berdua.';

  @override
  String get todoBoth => 'Berdua';

  @override
  String get todoFirst => 'Tambah tugas pertamamu';

  @override
  String get commonAllDoneHere => 'Semua beres di sini';

  @override
  String get todoTicked => 'Semua di daftar ini sudah dicentang';

  @override
  String todoDoneCount(String num) {
    return 'Selesai ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Terlambat · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Diselesaikan $name';
  }

  @override
  String get todoMarkUndone => 'Tandai belum selesai';

  @override
  String get todoMarkDone => 'Tandai selesai';

  @override
  String get todoAdd => 'Tambah tugas';

  @override
  String get todoWeekend => 'Akhir pekan ini';

  @override
  String get todoWhat => 'Apa yang perlu dikerjakan?';

  @override
  String get todoList => 'Daftar';

  @override
  String get todoWho => 'Siapa yang mengerjakan?';

  @override
  String get commonWhen => 'Kapan?';

  @override
  String get todoNoDate => 'Tanpa tanggal';

  @override
  String get todoAddTask => 'Tambah tugas';

  @override
  String get todoDeleteTask => 'Hapus tugas';

  @override
  String get wishTitle => 'Wishlist';

  @override
  String get wishTogether => 'Berdua';

  @override
  String get wishGifts => 'Hadiah';

  @override
  String get wishIdeas => 'Ide untuk dicoba';

  @override
  String get wishNothing => 'Belum ada apa-apa di sini';

  @override
  String get wishAddBelow => 'Tambah satu dengan tombol di bawah';

  @override
  String get wishAllDone => 'Semua di daftar ini sudah kalian lakukan bersama';

  @override
  String wishTheirs(String name) {
    return 'Yang diinginkan $name';
  }

  @override
  String get wishHint => 'Kasih kode kalau daftar ini ada 😉';

  @override
  String get wishYours => 'Yang kamu inginkan';

  @override
  String get wishAddLove => 'Tambahkan hal yang ingin kamu dapatkan';

  @override
  String wishOnlyYou(String name) {
    return 'Hanya kamu yang bisa mengeditnya. $name bisa melihat daftarnya.';
  }

  @override
  String get wishDreamsDone => 'Semua impian tercapai!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ide untuk dicoba',
      one: '1 ide untuk dicoba',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Pilih satu dan wujudkan 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '$num sudah dilakukan bersama $emoji';
  }

  @override
  String get wishSecretTitle => 'Daftar hadiah rahasia 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name bisa diam-diam menandai hadiah sebagai “Aku yang belikan”. Kamu tidak akan pernah tahu yang mana.';
  }

  @override
  String get wishDream => 'Impikan hal-hal untuk dilakukan';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Restoran untuk dicoba, tempat untuk dikunjungi, ide nongkrong, pengalaman. Tambahkan di sini dan centang bersama.',
      'other': 'Restoran untuk dicoba, tempat untuk dikunjungi, ide kencan, pengalaman. Tambahkan di sini dan centang bersama.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Tambah keinginan';

  @override
  String get wishOrStart => 'Atau mulai dengan…';

  @override
  String wishDoneTogether(String num) {
    return 'Selesai bersama ($num)';
  }

  @override
  String get wishClaimed => 'Kamu yang akan membelikan ini 🤫';

  @override
  String get wishClaim => 'Aku yang belikan';

  @override
  String get wishGot => 'Sudah dapat 🎉';

  @override
  String get wishDone => 'Selesai ✓';

  @override
  String get wishIGot => 'Aku sudah dapat';

  @override
  String get wishWeDid => 'Kita berhasil!';

  @override
  String get commonOpenLink => 'Buka tautan';

  @override
  String get wishAddGift => 'Tambah keinginan hadiah';

  @override
  String get wishDeleteTitle => 'Hapus keinginan ini?';

  @override
  String get commonRemovedBoth => 'Ini dihapus untuk kalian berdua.';

  @override
  String get wishNewGift => 'Keinginan hadiah baru';

  @override
  String get wishNew => 'Keinginan baru';

  @override
  String get wishGiftIdea => 'Ide hadiah';

  @override
  String get wishEdit => 'Edit keinginan';

  @override
  String get wishKind => 'Jenis apa?';

  @override
  String get wishGiftForMe => 'Hadiah untukku';

  @override
  String get wishOnlyYouTitle => 'Hanya kamu yang bisa mengeditnya';

  @override
  String wishCanSay(String name) {
    return '$name bisa diam-diam bilang “Aku yang belikan”.';
  }

  @override
  String get wishWhatGift => 'Kamu ingin dapat apa?';

  @override
  String get wishWhichRestaurant => 'Restoran mana?';

  @override
  String get wishWhereTo => 'Mau ke mana?';

  @override
  String get wishWhatIsIt => 'Apa itu?';

  @override
  String get wishNotes => 'Catatan (ukuran, warna, alasannya…)';

  @override
  String get wishLink => 'Tautan (opsional)';

  @override
  String get wishPrice => 'Harga (opsional)';

  @override
  String get wishAddTo => 'Tambah ke wishlist';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Nongkrong seperti apa?',
      'other': 'Kencan seperti apa?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Pilih ide, atau rencanakan sendiri';

  @override
  String get dateGoalHangout => 'Target nongkrongmu';

  @override
  String get dateGoalDate => 'Target kencanmu';

  @override
  String get dateOftenHangout => 'Seberapa sering kalian mau nongkrong?';

  @override
  String get dateOftenDate =>
      'Seberapa sering kalian mau malam kencan bersama?';

  @override
  String get datePerWeek => 'Per minggu';

  @override
  String get datePerMonth => 'Per bulan';

  @override
  String get dateFewer => 'Kurangi';

  @override
  String get dateMore => 'Tambah';

  @override
  String get dateSaveGoal => 'Simpan target';

  @override
  String get dateRemoveGoal => 'Hapus target';

  @override
  String get dateHangouts => 'Nongkrong';

  @override
  String get dateNight => 'Malam kencan';

  @override
  String get dateThisMonth => 'bulan ini';

  @override
  String get dateHangoutsIn => 'nongkrong';

  @override
  String get dateDatesIn => 'kencan';

  @override
  String get dateSoFar => 'kencan sejauh ini';

  @override
  String get dateAvg => 'rata-rata nilai';

  @override
  String get dateHow => 'Gimana tadi?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Nilai nongkrong kalian, hanya untuk kalian berdua',
      'other': 'Nilai kencan kalian, hanya untuk kalian berdua',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Kalender';

  @override
  String get dateOurHangouts => 'Nongkrong kita';

  @override
  String get dateOurDates => 'Kencan kita';

  @override
  String get datePlanHangout => 'Rencanakan nongkrong';

  @override
  String get datePlanDate => 'Rencanakan kencan';

  @override
  String get dateSetHangout => 'Buat target nongkrong';

  @override
  String get dateSetDate => 'Buat target malam kencan';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Misalnya nongkrong seminggu sekali. Kita pantau bersama.',
      'other': 'Misalnya kencan seminggu sekali. Kita pantau bersama.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Buat target';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Target bulan ini tercapai! $emoji',
      'other': 'Target minggu ini tercapai! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$n lagi direncanakan bulan ini',
      'other': '$n lagi direncanakan minggu ini',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$n lagi bulan ini',
      'other': '$n lagi minggu ini',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n bulan berturut-turut',
      'other': '🔥 $n minggu berturut-turut',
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
      other: 'Nongkrong $countString kali sebulan',
      one: 'Nongkrong 1 kali sebulan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nongkrong $countString kali seminggu',
      one: 'Nongkrong 1 kali seminggu',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kencan $countString kali sebulan',
      one: 'Kencan 1 kali sebulan',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kencan $countString kali seminggu',
      one: 'Kencan 1 kali seminggu',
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
      other: '$countString hati',
      one: '1 hati',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Kedengarannya seru banget $emoji';
  }

  @override
  String get dateNoted => 'Makasih! Dicatat untuk lain kali';

  @override
  String get dateNoneHangout => 'Belum ada rencana nongkrong';

  @override
  String get dateNoneDate => 'Belum ada rencana kencan';

  @override
  String get datePutIn => 'Pilih ide dan masukkan ke kalender 💫';

  @override
  String get dateFromWish => 'Dari wishlist kalian';

  @override
  String get dateIdeas => 'Ide';

  @override
  String get dateOwn => 'Ide saya sendiri';

  @override
  String get surTitle => 'Beri aku kejutan';

  @override
  String surFor(String name) {
    return 'Beri kejutan untuk $name';
  }

  @override
  String get surForYou => 'Untukmu';

  @override
  String get surUnwrapped => 'Sudah dibuka';

  @override
  String get surSent => 'Dikirim olehmu';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name sudah membukanya $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Terkirim $date';
  }

  @override
  String surArrives(String when) {
    return 'Datang sebagai kejutan $when';
  }

  @override
  String get surCallOffTitle => 'Batalkan kejutan ini?';

  @override
  String surCallOffBody(String name) {
    return 'Kejutan ini tidak akan sampai. $name tidak pernah tahu akan ada kejutan.';
  }

  @override
  String get surCallOff => 'Batalkan';

  @override
  String get surCalledOff => 'Dibatalkan';

  @override
  String surSentYou(String name) {
    return '$name mengirimmu kejutan!';
  }

  @override
  String get surTap => 'Ketuk untuk membuka';

  @override
  String surFrom(String name, String emoji) {
    return 'Dari $name $emoji';
  }

  @override
  String get surHeartBack => 'Balas dengan hati';

  @override
  String get surScheduled => 'Dijadwalkan 🤫 Dia tidak akan menyangka';

  @override
  String get surSentToast => 'Kejutan terkirim 🎁';

  @override
  String surNoteFor(String name) {
    return 'Catatan rahasia untuk $name…';
  }

  @override
  String get surPickPhoto => 'Pilih foto';

  @override
  String get surMessage => 'Tambah pesan (opsional)';

  @override
  String get surCompliment => 'Tulis pujian';

  @override
  String get surOrPick => 'Atau pilih satu';

  @override
  String get surNow => 'Sekarang juga';

  @override
  String get surThem => 'Bikin dia terkejut';

  @override
  String surRandom(String name) {
    return 'Tiba di saat acak dalam 24 jam ke depan. $name tidak akan tahu kapan.';
  }

  @override
  String surStraight(String name) {
    return '$name langsung menerimanya.';
  }

  @override
  String get surSchedule => 'Jadwalkan kejutannya';

  @override
  String get surSend => 'Kirim kejutannya';

  @override
  String get timeFriends => 'Lini masa persahabatan kita';

  @override
  String get timeLove => 'Lini masa cinta kita';

  @override
  String get timeFriendsHint =>
      'Tambahkan momen yang berarti: hari kalian bertemu, perjalanan pertama, malam yang masih bikin kalian tertawa. Kalian berdua bisa menambah dan mengeditnya.';

  @override
  String get timeLoveHint =>
      'Tambahkan momen yang berarti: obrolan pertama, kencan pertama, perjalanan, hari yang mengubah segalanya. Kalian berdua bisa menambah dan mengeditnya.';

  @override
  String get timeAdd => 'Tambah momen';

  @override
  String get timeDelete => 'Hapus momen ini?';

  @override
  String get commonGoneBoth => 'Ini hilang untuk kalian berdua.';

  @override
  String get timeEdit => 'Edit momen';

  @override
  String get timeNew => 'Momen baru';

  @override
  String get timeWhat => 'Apa yang terjadi?';

  @override
  String get timeStory => 'Ceritanya (opsional)';

  @override
  String get timeAddOurs => 'Tambah ke lini masa kita';

  @override
  String get timeTapDate => 'Ketuk untuk mengubah tanggal';

  @override
  String get togTitle => 'Berdua';

  @override
  String get togQuestion => 'Pertanyaan hari ini';

  @override
  String get togNewEvery => 'Pertanyaan baru setiap pagi';

  @override
  String get togRevealedAnswers => 'Sudah terbuka — lihat kedua jawaban';

  @override
  String commonWaitingFor(String name) {
    return 'Menunggu $name';
  }

  @override
  String get togKnowMe => 'Seberapa kenal kamu denganku?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString permainan menunggumu',
      one: '1 permainan menunggumu',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Jawab tentang dirimu, $name menebak';
  }

  @override
  String get togAdmirer => 'Pengagum rahasia';

  @override
  String togAdmirerBody(String name) {
    return 'Kirim $name catatan atau foto anonim, ungkap dirimu nanti';
  }

  @override
  String get togPast => 'Pertanyaan sebelumnya';

  @override
  String get commonSeeAll => 'Lihat semua';

  @override
  String get togChat => 'Chat';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pesan baru dari $name',
      one: '1 pesan baru dari $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Pesan, foto, dan catatan suara, hanya untuk kalian berdua';

  @override
  String get togNightRitual => 'Ritual selamat malam';

  @override
  String get togBothSaid => 'Kalian berdua sudah bilang selamat malam 💫';

  @override
  String togSaidTurn(String name) {
    return '$name sudah bilang selamat malam. Giliranmu!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Ucapan selamat malam, momen terbaik, dan pelukan',
      'other': 'Ucapan selamat malam, momen terbaik, dan ciuman',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 alasan aku sayang kamu';

  @override
  String get reasonsSpecial => '100 alasan kamu istimewa';

  @override
  String togNewReason(String name) {
    return 'Alasan baru dari $name sudah menunggu!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num dari 100 dari $name · satu terbuka setiap hari';
  }

  @override
  String get togLetters => 'Surat dari masa depan';

  @override
  String get togLetterOpened => 'Sebuah surat baru saja terbuka untukmu!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString surat tersegel menunggumu',
      one: '1 surat tersegel menunggumu',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Tulis sesuatu yang bisa dibuka $name nanti';
  }

  @override
  String get togToUnwrap => 'Ada kejutan yang menunggu kamu buka!';

  @override
  String get togSurBody => 'Catatan rahasia, foto, pujian, dan hadiah';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Chat pertama, perjalanan pertama, semua momen besar',
      'other': 'Chat pertama, kencan pertama, semua momen besar',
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
      other: '$countString momen sejauh ini',
      one: '1 momen sejauh ini',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Pojok persahabatan';

  @override
  String get shrineLove => 'Pojok cinta';

  @override
  String togShrineBuilt(String name) {
    return '$name membuatkan pojok untukmu ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Tempat kecil yang khusus untuk $name';
  }

  @override
  String get alwaysTitle => 'Selalu bersamaku';

  @override
  String get togCalendar => 'Kalender kita';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Nongkrong, perjalanan, ulang tahun, dan hitung mundur',
      'other': 'Kencan, perjalanan, ulang tahun, dan hitung mundur',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'hari ini';

  @override
  String get lowTomorrow => 'besok';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hari lagi',
      one: '1 hari lagi',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · sudah $n bulan ini',
      'other': '$goal · sudah $n minggu ini',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Berikutnya: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Rencanakan nongkrong dengan $name, langsung atau online',
      'other': 'Rencanakan kencan dengan $name, langsung atau online',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody =>
      'Daftar bersama untuk urusan rumah, perjalanan, dan rencana';

  @override
  String togOpen(String num) {
    return '$num belum selesai';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num belum selesai · $num2 untukmu';
  }

  @override
  String get insightsTitle => 'Statistik kita';

  @override
  String get togInsightsBody => 'Pencapaian, mood, dan siapa melakukan apa';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Hadiah, restoran, perjalanan, dan ide nongkrong',
      'other': 'Hadiah, restoran, perjalanan, dan ide kencan',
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
      other: '$countString keinginan untuk diwujudkan',
      one: '1 keinginan untuk diwujudkan',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Tanaman kalian';

  @override
  String togStreak(String num, String num2) {
    return '🔥 Streak $num hari · terbaik $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pesan baru',
      one: '1 pesan baru',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'Dari $name';
  }

  @override
  String get togReadLetter => 'Baca suratmu';

  @override
  String togLetterFrom(String name) {
    return 'Surat dari $name baru saja terbuka';
  }

  @override
  String get togUnwrap => 'Buka kejutanmu';

  @override
  String get togIsToday => 'Hari ini';

  @override
  String get togYourTurn => 'Giliranmu bermain';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString permainan dengan $name menunggu',
      one: '1 permainan dengan $name menunggu',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Jawab pertanyaan hari ini';

  @override
  String get togNightBack => 'Balas selamat malamnya';

  @override
  String togAlready(String name) {
    return '$name sudah duluan';
  }

  @override
  String get togOpenReason => 'Buka alasan hari ini';

  @override
  String togNewOne(String name) {
    return 'Yang baru dari $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tugas untukmu',
      one: '1 tugas untukmu',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Di daftar bersama kalian';

  @override
  String togSayMiss(String name) {
    return 'Bilang seberapa kangen kamu pada $name';
  }

  @override
  String get togSecond => 'Cuma sebentar';

  @override
  String get togForToday => 'Untuk hari ini';

  @override
  String get togPlay => 'Main';

  @override
  String get togLove => 'Cinta';

  @override
  String get togPlan => 'Rencana';

  @override
  String get togBothPick => 'Kalian berdua pilih seberapa, lalu buka bersama';

  @override
  String get togWhoMore => 'Sudah terbuka — lihat siapa yang lebih kangen';

  @override
  String togWaitDots(String name) {
    return 'Menunggu $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name sudah menjawab. Giliranmu!';
  }

  @override
  String get togHowMiss => 'Seberapa kangen kamu sama aku?';

  @override
  String get togCollect =>
      'Pertanyaan yang sudah dijawab akan terkumpul di sini.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Streak $countString Hari',
      one: 'Streak 1 Hari',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Mulai streak';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Terbaik $best · sisa $countString pelindung',
      one: 'Terbaik $best · sisa 1 pelindung',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend =>
      'Kalian berdua kirim sesuatu hari ini untuk memulai';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Pelindung menutupi $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a dan $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, ditutupi pelindung';
  }

  @override
  String plantStreak(String num) {
    return '🔥 Streak $num hari';
  }

  @override
  String get plantBest => 'Streak terbaik';

  @override
  String get plantStage => 'Tahap';

  @override
  String get plantFreezes => 'Sisa pelindung';

  @override
  String get plantToday => 'Hari ini';

  @override
  String get plantYou => 'Kamu sudah beraksi';

  @override
  String plantThem(String name) {
    return '$name sudah beraksi';
  }

  @override
  String get plantCounts =>
      'Mengirim sesuatu, sentuhan hati, atau menjawab pertanyaan harian semuanya dihitung. Satu hari dihitung saat kalian berdua hadir sebelum tengah malam.';

  @override
  String get plantFreezesTitle => 'Pelindung streak';

  @override
  String plantRefills(String date) {
    return 'Diisi ulang $date';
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
          'Kalian dapat $countString pelindung per bulan$extra. Jika satu hari terlewat, satu dipakai otomatis dan streak kalian tetap aman. Pelindung yang tidak terpakai tidak terbawa ke bulan berikutnya.',
      one:
          'Kalian dapat 1 pelindung per bulan$extra. Jika satu hari terlewat, satu dipakai otomatis dan streak kalian tetap aman. Pelindung yang tidak terpakai tidak terbawa ke bulan berikutnya.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 dengan Plus)';

  @override
  String get plantGetMore => 'Dapatkan lebih banyak pelindung dengan Plus';

  @override
  String get plantMilestones => 'Pencapaian';

  @override
  String get commonYear1 => '1 tahun';

  @override
  String plantYears(String num) {
    return '🌸 $num tahun';
  }

  @override
  String get plantHow => 'Bagaimana cara kerja tanamannya?';

  @override
  String get plantThirsty =>
      'Tanaman kalian haus. Kalian berdua beraksi hari ini untuk menghidupkannya lagi 💧';

  @override
  String get plantBloomKeep =>
      'Mekar penuh 🌸 Terus jaga streak kalian bersama';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tahun mekar $year: $countString hari lagi 🌸',
      one: 'Tahun mekar $year: 1 hari lagi 🌸',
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
      other: '$countString hari lagi sampai tumbuh jadi $stage',
      one: '1 hari lagi sampai tumbuh jadi $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'kemarin';

  @override
  String plantEnded(String num, String day) {
    return 'Streak $num hari kalian berakhir $day';
  }

  @override
  String get plantEndedBody =>
      'Tidak ada pelindung tersisa. Tanaman kalian tetap sebesar itu dan streak terbaik kalian tersimpan. Kalian berdua hadir hari ini untuk menghidupkannya lagi.';

  @override
  String plantCovered(String day) {
    return 'Pelindung menutupi $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Tidak ada yang hilang: streak $num hari kalian aman.';
  }

  @override
  String get plantTodayCounts => 'Hari ini dihitung!';

  @override
  String plantComeBack(String num) {
    return 'Kembali besok untuk menjadikannya $num hari.';
  }

  @override
  String get plantBothNeed => 'Kalian berdua masih perlu hadir.';

  @override
  String plantTheyIn(String name) {
    return '$name sudah hadir. Giliranmu!';
  }

  @override
  String plantYouIn(String name) {
    return 'Kamu sudah hadir. Menunggu $name.';
  }

  @override
  String get plantRevive => 'Hidupkan lagi tanaman kalian hari ini';

  @override
  String get plantStart => 'Mulai streak kalian hari ini';

  @override
  String plantTimeLeft(String time) {
    return 'Sisa $time hari ini';
  }

  @override
  String plantHm(String num, String num2) {
    return '${num}j ${num2}m';
  }

  @override
  String plantM(String num) {
    return '${num}m';
  }

  @override
  String plantRisky(String who) {
    return '$who Tidak ada pelindung tersisa: jika hari ini terlewat, streak berakhir.';
  }

  @override
  String plantSafe(String who) {
    return '$who Jika hari ini terlewat, pelindung dipakai otomatis.';
  }

  @override
  String get plantG1 => 'Hadir setiap hari, kalian berdua';

  @override
  String plantG1b(String name) {
    return 'Kirim foto, catatan, atau suara, ketuk hatinya, atau jawab pertanyaan harian. Satu hari dihitung setelah kamu DAN $name melakukan salah satunya sebelum tengah malam.';
  }

  @override
  String get plantG2 => 'Streak kalian bertambah satu setiap hari';

  @override
  String get plantG2b =>
      'Melakukan lebih banyak di hari yang sama tidak menambah lagi. Satu hari bersama = +1.';

  @override
  String get plantG3 => 'Tanaman tumbuh di setiap pencapaian';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60, dan 100 hari, lalu mekar penuh di 1 tahun (365 hari). Tidak pernah mengecil.';

  @override
  String get plantG4 => 'Pengingat pukul 20.00';

  @override
  String get plantG4b =>
      'Jika streak berjalan dan ada yang belum hadir, dia mendapat pengingat lembut.';

  @override
  String get plantG5 => 'Terlewat satu hari? Pelindung menyelamatkan kalian';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Pelindung dipakai otomatis dan streak kalian tetap aman (hanya tidak bertambah hari itu). Kalian dapat 3 pelindung setiap bulan. Diisi ulang tanggal 1 dan tidak terbawa.',
      'other': 'Pelindung dipakai otomatis dan streak kalian tetap aman (hanya tidak bertambah hari itu). Kalian dapat 1 pelindung (3 dengan Plus) setiap bulan. Diisi ulang tanggal 1 dan tidak terbawa.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Pelindung habis? Tanamannya haus';

  @override
  String get plantG6b =>
      'Streak kembali ke 0 dan tanaman layu. Tanaman tidak pernah mati, ukurannya tetap, dan streak terbaik kalian tersimpan. Hadir berdua keesokan harinya untuk menghidupkannya lagi. Tanaman tumbuh lagi setelah streak baru kalian mencapai pencapaian berikutnya.';

  @override
  String get plantG7 => 'Setelah satu tahun: tahun mekar';

  @override
  String get plantG7b =>
      'Di 365 hari tanaman mekar penuh. Terus lanjut, dan setiap tahun tambahan bersama memberi satu tahun mekar: 2 tahun di 730 hari, 3 tahun di 1.095 hari, dan seterusnya. Kalian berdua mendapat notifikasi setiap kali.';

  @override
  String get plantHowTitle => 'Cara kerja tanaman kalian';

  @override
  String get plantHowBody => 'Kalian menumbuhkannya bersama, hari demi hari.';

  @override
  String get commonGotIt => 'Mengerti';

  @override
  String plantThirstyStage(String stage) {
    return '💧 $stage kehausan';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Mekar penuh · tahun $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Tahap $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Menebak $guess';
  }

  @override
  String get gameAnswer5 => 'Jawab 5 pertanyaan tentang dirimu';

  @override
  String gameSwap(String name) {
    return '$name mencoba menebak jawabanmu. Lalu gantian!';
  }

  @override
  String get gameStart => 'Mulai permainan baru';

  @override
  String get gameMine => 'Pertanyaan saya';

  @override
  String get gameWriteOwn => 'Tulis sendiri';

  @override
  String gameWritten(String num) {
    return '$num ditulis';
  }

  @override
  String get gameSchedule => 'Jadwal';

  @override
  String get gameNone => 'Belum ada permainan.';

  @override
  String get gameAboutYou => 'Tentang kamu';

  @override
  String gameAbout(String name) {
    return 'Tentang $name';
  }

  @override
  String get gameYourTurn => 'Giliranmu';

  @override
  String get gameScores => 'Skor kalian';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString permainan',
      one: '1 permainan',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num sempurna';
  }

  @override
  String gameYouKnow(String name) {
    return 'Kamu mengenal $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name mengenalmu';
  }

  @override
  String get gameSAnswer => 'Jawab tentang dirimu';

  @override
  String gameSWaitAnswer(String name) {
    return 'Menunggu $name menjawab';
  }

  @override
  String gameSGuess(String name) {
    return 'Tebak jawaban $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'Menunggu $name menebak';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Skor $num/$total';
  }

  @override
  String get gameSExpired => 'Kedaluwarsa · tidak ada yang main selama 2 hari';

  @override
  String get gameSYou => 'Kamu membatalkannya';

  @override
  String gameSThey(String name) {
    return '$name membatalkannya';
  }

  @override
  String get commonOff => 'Mati';

  @override
  String get commonSoon => 'Segera';

  @override
  String get commonTomorrow => 'Besok';

  @override
  String gameNext(String when) {
    return 'Berikutnya: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Berikutnya: $when · tentang kamu';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Berikutnya: $when · tentang $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Seberapa kenal kamu denganku? Aku dapat $num/$total tentang $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Seberapa kenal kamu denganku? $name dapat $num/$total tentang aku. $verdict';
  }

  @override
  String get gameSent => 'Terkirim ke chat';

  @override
  String get gameCancelTitle => 'Batalkan permainan ini?';

  @override
  String get gameCancelBody =>
      'Tidak ada yang mendapat skor. Kamu bisa memulai yang baru kapan saja.';

  @override
  String get gameCancel => 'Batalkan permainan';

  @override
  String get gameKeep => 'Lanjut bermain';

  @override
  String get gameNotFound => 'Permainan tidak ditemukan';

  @override
  String get gameNotFoundBody => 'Mungkin ini dari sambungan sebelumnya.';

  @override
  String get gameExpired => 'Permainan ini sudah kedaluwarsa';

  @override
  String get gameCancelled => 'Permainan dibatalkan';

  @override
  String get commonSending => 'Mengirim…';

  @override
  String get gameGuessesSent => 'Tebakan terkirim';

  @override
  String get gameGetting => 'Menghitung skormu…';

  @override
  String get gameAllAnswered => 'Semua sudah dijawab';

  @override
  String get gameSendThem =>
      'Kirim sekarang, atau kembali untuk mengubah yang terakhir.';

  @override
  String get gameSendMine => 'Kirim jawaban saya';

  @override
  String get gameChangeLast => 'Ubah jawaban terakhir';

  @override
  String gameAsked(String name) {
    return '$name bertanya padamu ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'Apa jawaban $name?';
  }

  @override
  String get gamePrev => 'Pertanyaan sebelumnya';

  @override
  String gameLeaveGuess(String name) {
    return 'Kamu boleh pergi, permainan tetap terbuka. Kami kabari saat $name selesai menebak.';
  }

  @override
  String get gameLeaveTurn =>
      'Kamu boleh pergi, permainan tetap terbuka. Kami kabari saat giliranmu menebak.';

  @override
  String get gameLeave => 'Tinggalkan dulu';

  @override
  String gameV1(String emoji) {
    return 'Belahan jiwa! $emoji';
  }

  @override
  String get gameV2 => 'Hampir sempurna ✨';

  @override
  String get gameV3 => 'Lumayan dekat 😊';

  @override
  String get gameV4 => 'Masih bisa belajar 😅';

  @override
  String get gameV5 => 'Waktunya ngobrol mendalam 🙈';

  @override
  String get gameYouScored => 'Skormu';

  @override
  String gameTheyScored(String name) {
    return 'Skor $name';
  }

  @override
  String get gameAnswers => 'Jawabannya';

  @override
  String get gameShare => 'Bagikan hasil';

  @override
  String gameShareText(String link) {
    return 'Seberapa kenal kita satu sama lain? Kami main di Duosy, aplikasi untuk pasangan dan sahabat. Coba bersama orang tersayangmu: $link';
  }

  @override
  String get gameToChat => 'Kirim ke chat';

  @override
  String get gameAgain => 'Main lagi — giliranmu menjawab';

  @override
  String get gsWhich => 'Pertanyaan yang mana?';

  @override
  String get gsGuesses => 'Pasanganmu menebak jawabanmu.';

  @override
  String get gs5of100 => '5 dari 100 pertanyaan kami, selalu baru setiap kali';

  @override
  String get gsWriteFirst => 'Tulis pertanyaanmu sendiri dulu';

  @override
  String get gsUpTo5 => 'Pilih sampai 5 milikmu. Sisanya dari kami';

  @override
  String get gs2plus3 => '2 milikmu + 3 dari kami';

  @override
  String get gsWriteOne => 'Tulis satu pertanyaanmu sendiri dulu';

  @override
  String gsPickUpTo(String num) {
    return 'Pilih maksimal $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num dipilih · $num2 dari kami supaya jadi 5';
  }

  @override
  String get gsPicked5 => '5 dipilih · semua milikmu';

  @override
  String get gsPickOne => 'Pilih minimal satu';

  @override
  String get gsStart => 'Mulai permainan';

  @override
  String get gsNew => 'Pertanyaan baru';

  @override
  String get gsAskSelf => 'Bertanya tentang dirimu';

  @override
  String gsAskSelfBody(String name) {
    return 'Tulis pertanyaan yang jawabannya hanya kamu yang tahu. $name menebaknya dalam permainan.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Hanya kamu yang bisa melihat ini. $name menemukannya dalam permainan.';
  }

  @override
  String get gsTapTrue => 'Sekarang ketuk jawaban yang benar untukmu';

  @override
  String get gsWriteQ => 'Tulis pertanyaannya';

  @override
  String get gsFillAll => 'Isi semua pilihan';

  @override
  String get gsTapAnswer => 'Ketuk jawaban yang benar untukmu';

  @override
  String get gsDelete => 'Hapus pertanyaan ini?';

  @override
  String get gsDeleteBody => 'Tidak akan muncul di permainan lagi.';

  @override
  String get gsEdit => 'Edit pertanyaan';

  @override
  String get gsIdea => 'Butuh ide? Ketuk salah satu';

  @override
  String get gsQuestion => 'Pertanyaan';

  @override
  String get gsOptions => 'Pilihan · ketuk yang benar untukmu';

  @override
  String gsHasToGuess(String name) {
    return '$name harus menebaknya.';
  }

  @override
  String get gsAddOption => 'Tambah pilihan';

  @override
  String get gsAdd => 'Tambah pertanyaan';

  @override
  String get gsPickDay => 'Pilih minimal satu hari';

  @override
  String gsWillArrive(String days, String time) {
    return 'Permainan akan datang $days pukul $time';
  }

  @override
  String get gsOff => 'Jadwal dimatikan';

  @override
  String get gsTitle => 'Jadwal permainan';

  @override
  String get gsAuto => 'Kirim permainan otomatis';

  @override
  String gsTurns(String name) {
    return 'Bergantian: tentang kamu, lalu tentang $name.';
  }

  @override
  String get gsDays => 'Hari';

  @override
  String get gsEveryDay => 'Setiap hari';

  @override
  String get gsTime => 'Jam';

  @override
  String get commonChange => 'Ubah';

  @override
  String get gsQuestions => 'Pertanyaan';

  @override
  String get gs5short => '5 dari 100 pertanyaan kami';

  @override
  String get gsEach => 'Pertanyaan masing-masing (dari kami kalau belum punya)';

  @override
  String get gs2their => '2 milik sendiri + 3 dari kami';

  @override
  String get gsWaits => 'Permainan baru menunggu sampai yang terakhir selesai.';

  @override
  String get gsMyAnswer => 'Ini jawabanku';

  @override
  String gsOption(String num) {
    return 'Pilihan $num';
  }

  @override
  String get gsRemoveOption => 'Hapus pilihan';

  @override
  String get missTitle => 'Kangen-o-meter';

  @override
  String get missPast => 'Hari-hari sebelumnya';

  @override
  String missHow(String name) {
    return 'Seberapa kangen kamu pada $name hari ini?';
  }

  @override
  String missAlready(String name) {
    return '$name sudah menjawab 👀 Giliranmu!';
  }

  @override
  String missSecret(String name) {
    return 'Jawabanmu rahasia sampai $name juga menjawab';
  }

  @override
  String get missLock => 'Kunci jawabanku';

  @override
  String missLocked(String num, String emoji) {
    return 'Terkunci: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'Menunggu $name menjawab. Kalian berdua melihat hasilnya di saat yang sama.';
  }

  @override
  String missSync(String emoji) {
    return 'Kompak banget $emoji Kalian sama-sama kangen.';
  }

  @override
  String missWin(String name) {
    return 'Kamu menang ronde ini — kamu lebih kangen $name 🥺';
  }

  @override
  String missTheyMore(String name) {
    return '$name lebih kangen kamu hari ini 🥺';
  }

  @override
  String get missIn => 'Hasilnya sudah keluar!';

  @override
  String get missTomorrow => 'Kembali besok untuk ronde baru';

  @override
  String missPillYou(String num, String emoji) {
    return 'Kamu $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'Tahun $num';
  }

  @override
  String qDay(String num) {
    return 'Hari $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Hari $num dari $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Tahun $num · Hari $num2 dari $total';
  }

  @override
  String qCount(String num) {
    return '$num pertanyaan';
  }

  @override
  String get qUpdated => 'Jawaban diperbarui';

  @override
  String qShare(String emoji, String link) {
    return 'Pertanyaan harian kita di Duosy $emoji\nAplikasi untuk pasangan dan sahabat: pertanyaan baru setiap hari, dan jawaban masing-masing terlihat setelah kalian berdua menjawab. Coba bersama orang tersayangmu: $link';
  }

  @override
  String get qChangePack => 'Ganti paket pertanyaan';

  @override
  String get qStillOpen => 'MASIH TERBUKA DARI KEMARIN';

  @override
  String get qOfDay => 'PERTANYAAN HARI INI';

  @override
  String qEarlier(String name) {
    return '$name sudah menjawab ini — jawab untuk membukanya';
  }

  @override
  String qAnswered(String name) {
    return '$name sudah menjawab. Giliranmu!';
  }

  @override
  String get qHint => 'Jawabanmu… baru terlihat saat kalian berdua menjawab';

  @override
  String get qUpdate => 'Perbarui jawaban saya';

  @override
  String get qEditMine => 'Edit jawaban saya';

  @override
  String qNudge(String name) {
    return 'Colek $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$name sudah dicolek $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Memberi reaksi $emoji';
  }

  @override
  String get qShareCard => 'Bagikan kartu ini';

  @override
  String get qStayOpen =>
      'Pertanyaan yang belum dijawab tetap terbuka beberapa hari.';

  @override
  String get qArrives => 'Pertanyaan baru datang setiap pagi.';

  @override
  String qReact(String emoji) {
    return 'Reaksi $emoji';
  }

  @override
  String get qNoPast => 'Belum ada pertanyaan sebelumnya';

  @override
  String get qNoPastBody =>
      'Jawab bersama setiap hari untuk mengumpulkan koleksi kalian.';

  @override
  String get q18 => 'Apakah kamu berusia 18 tahun atau lebih?';

  @override
  String get q18Body => 'Paket Pedas berisi pertanyaan dewasa.';

  @override
  String get q18Ok => 'Saya 18+';

  @override
  String qConfirmToo(String name) {
    return '$name juga perlu konfirmasi';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack untuk orang dewasa, jadi kalian berdua perlu konfirmasi berusia 18+. Kami akan meminta $name memilihnya juga.';
  }

  @override
  String qAsk(String name) {
    return 'Minta ke $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Sudah minta ke $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name sudah konfirmasi. Pilih $pack lagi.';
  }

  @override
  String qNight(String name) {
    return 'Di tempat $name sudah malam. Coba lagi saat pagi di sana.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Kamu sudah minta ke $name hari ini.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack dimulai dari pertanyaan berikutnya';
  }

  @override
  String qPackOn(String pack) {
    return 'Paket $pack dipilih';
  }

  @override
  String get qPacks => 'Paket pertanyaan';

  @override
  String get qPacksBody => 'Jenis pertanyaan yang kalian dapat';

  @override
  String get gnTitle => 'Selamat malam';

  @override
  String get gnSweet => 'Mimpi indah, kalian berdua 💫';

  @override
  String get gnTime => 'Waktunya bilang selamat malam';

  @override
  String get gnBoth => 'Kalian berdua sudah bilang selamat malam.';

  @override
  String gnShare(String name) {
    return 'Bagikan bagian terbaik harimu dengan $name.';
  }

  @override
  String get gnEarly =>
      'Ritual ini untuk malam hari, tapi kamu boleh bilang selamat malam lebih awal.';

  @override
  String gnNotYet(String name) {
    return '$name belum bilang selamat malam';
  }

  @override
  String gnWaiting(String name) {
    return 'Menunggu selamat malam dari $name…';
  }

  @override
  String get gnPast => 'Malam-malam sebelumnya';

  @override
  String get gnP1 => 'Mimpi indah 💤';

  @override
  String get gnP2 => 'Selamat malam, sahabatku 🌙';

  @override
  String get gnP3 => 'Selamat malam, aku sayang kamu 🌙';

  @override
  String get gnP4 => 'Tidak sabar menunggu besok ✨';

  @override
  String get gnP5 => 'Tidur nyenyak 🧸';

  @override
  String get gnMic => 'Izinkan mikrofon untuk merekam catatan suara';

  @override
  String get gnNoRecord => 'Tidak bisa mulai merekam';

  @override
  String get gnSent => 'Selamat malam terkirim 🌙';

  @override
  String get gnYours => 'Selamat malam darimu';

  @override
  String gnFor(String name) {
    return 'Ucapan selamat malam untuk $name';
  }

  @override
  String get gnBest => 'Momen terbaikku hari ini';

  @override
  String get gnSmile => 'Sesuatu yang membuatmu tersenyum hari ini';

  @override
  String get gnRemoveVoice => 'Hapus catatan suara';

  @override
  String get gnVoice => 'Catatan suara';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Disertai pelukan $emoji',
      'other': 'Disertai ciuman $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Tambah pelukan selamat malam',
      'other': 'Tambah ciuman selamat malam',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Bilang selamat malam';

  @override
  String get gnBestMoment => '✨ Momen terbaik';

  @override
  String get rsByYou => 'Ditulis olehmu';

  @override
  String get rsNone => 'Belum ada alasan';

  @override
  String rsNoneBody(String name) {
    return 'Saat $name menulis alasan untukmu, satu terbuka di sini setiap hari.';
  }

  @override
  String get rsSoFar => 'Alasanmu sejauh ini';

  @override
  String rsOf(String num, String total) {
    return '$num dari $total alasan';
  }

  @override
  String rsMore(String name) {
    return '$name masih mau menulis lagi ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num menunggu · berikutnya $when';
  }

  @override
  String rsHere(String num) {
    return 'Alasan #$num sudah datang!';
  }

  @override
  String get rsTap => 'Ketuk untuk membukanya';

  @override
  String get rsI1 => 'Caramu…';

  @override
  String get rsI2 => 'Kamu selalu…';

  @override
  String get rsI3 => 'Aku suka saat kamu…';

  @override
  String get rsI4 => 'Kamu membuatku merasa…';

  @override
  String get rsI5 => 'Tidak ada yang bisa…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when untuk $name $emoji';
  }

  @override
  String get rsFirst => 'Tulis alasan pertamamu';

  @override
  String rsFirstBody(String name) {
    return 'Tambahkan sebanyak yang kamu mau, sampai 100. $name mendapat satu setiap pagi.';
  }

  @override
  String get rsAdd => 'Tambah alasan';

  @override
  String get rsDelete => 'Hapus alasan ini?';

  @override
  String rsDeleteBody(String name) {
    return '$name tidak akan menerimanya.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num dari $total ditulis · $num2 dibaca $name';
  }

  @override
  String rsRead(String name) {
    return 'Dibaca $name ✓';
  }

  @override
  String get rsDelivered => 'Terkirim, belum dibaca';

  @override
  String rsNumber(String num) {
    return 'Alasan #$num';
  }

  @override
  String get rsWhy => 'Kenapa dia istimewa?';

  @override
  String get rsAddBtn => 'Tambah alasan';

  @override
  String shFor(String name) {
    return 'Untuk $name';
  }

  @override
  String shMade(String name) {
    return 'Dibuat untukmu oleh $name';
  }

  @override
  String shBestie(String name) {
    return 'Untuk $name, bestie-ku';
  }

  @override
  String shWithLove(String name) {
    return 'Untuk $name, dengan cinta';
  }

  @override
  String shNotBuilt(String name) {
    return '$name belum membuat pojokmu';
  }

  @override
  String get shBuildHint =>
      'Buatkan dulu untuknya. Siapa tahu dia paham kodenya 😉';

  @override
  String get shBuild => 'Buat pojoknya';

  @override
  String get shFavTitle => 'Hal favorit';

  @override
  String get shFavSub => 'Apa hal favoritnya?';

  @override
  String shFav(String thing) {
    return '$thing favorit';
  }

  @override
  String shTheirFav(String thing) {
    return '$thing favoritnya';
  }

  @override
  String get shWriteHere => 'Tulis di sini';

  @override
  String get shMessage => 'Pesan untuknya';

  @override
  String get shHeart => 'Sesuatu dari hati';

  @override
  String get shName => 'Beri nama pojokmu';

  @override
  String get shRemovePhoto => 'Hapus foto ini?';

  @override
  String get shLeaves => 'Foto ini hilang dari pojok.';

  @override
  String get commonRemove => 'Hapus';

  @override
  String get commonPhotos => 'Foto';

  @override
  String shAddUpTo(String num) {
    return 'Tambah sampai $num fotonya';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num dari $total foto';
  }

  @override
  String get shFavs => 'Hal-hal favorit';

  @override
  String get shFavsBody => 'Lagu, makanan, tempat favoritnya…';

  @override
  String get shMessages => 'Pesan';

  @override
  String get shMessagesBody => 'Tinggalkan pesan kecil untuk dibaca kapan saja';

  @override
  String get shMemories => 'Kenangan bersama';

  @override
  String get shMemoriesBody => 'Sematkan kenangan favorit yang kalian kirim';

  @override
  String get shLongPress =>
      'Tekan lama apa pun untuk menghapusnya. Orang tersayangmu melihat pojok ini di tab “Darimu”.';

  @override
  String get shNoPhotos => 'Belum ada foto';

  @override
  String get shNoMessages => 'Belum ada pesan';

  @override
  String get shNoPinned => 'Belum ada kenangan tersemat';

  @override
  String get commonRename => 'Ganti nama';

  @override
  String shTheme(String name) {
    return 'Tema $name';
  }

  @override
  String get shPin => 'Sematkan kenangan';

  @override
  String get shPinBody => 'Pilih satu yang kalian kirim';

  @override
  String get shNoMemories => 'Belum ada kenangan';

  @override
  String get inOnDuosy => 'di Duosy';

  @override
  String get inTogether => 'bersama';

  @override
  String get inFriendship => 'bersahabat';

  @override
  String get tallyTogether => 'bersama';

  @override
  String get tallyFriends => 'bersahabat';

  @override
  String get inWeeks => 'Waktu bersama, minggu demi minggu';

  @override
  String get inWho => 'Siapa melakukan apa';

  @override
  String get inMood => 'Mood, 2 minggu terakhir';

  @override
  String get inNumbers => 'Dalam angka';

  @override
  String get inMoments => 'Momen berkesan';

  @override
  String inStreak(String num, String num2) {
    return 'Streak $num hari · terbaik $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sentuhan hati',
      one: '1 sentuhan hati',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sentuhan cinta',
      one: '1 sentuhan cinta',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Terhubung di Duosy';

  @override
  String get inFirstPhoto => 'Foto pertama';

  @override
  String get inSendOne => 'Kirim satu!';

  @override
  String get in7 => 'Streak 7 hari';

  @override
  String get in30 => 'Streak 30 hari';

  @override
  String get in100 => 'Streak 100 hari';

  @override
  String get inYear => 'Setahun penuh';

  @override
  String get inBloom => 'Mekar penuh!';

  @override
  String get in100Mem => '100 kenangan bersama';

  @override
  String get inFirstHang => 'Nongkrong pertama direncanakan & terlaksana';

  @override
  String get inFirstDate => 'Kencan pertama direncanakan & terlaksana';

  @override
  String get inPlanOne => 'Rencanakan';

  @override
  String get inFirstLetter => 'Surat pertama dibuka';

  @override
  String get inWriteOne => 'Tulis satu';

  @override
  String get in25 => '25 alasan terbuka';

  @override
  String get in50 => '50 pertanyaan harian';

  @override
  String inReached(String num, String total) {
    return '$num dari $total tercapai';
  }

  @override
  String get inOffline =>
      'Ini butuh internet. Cek koneksimu, lalu ketuk untuk mencoba lagi.';

  @override
  String get inCounting => 'Menghitung';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hal dibagikan dalam 8 minggu',
      one: '1 hal dibagikan dalam 8 minggu',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Foto, catatan, pesan, surat, selamat malam, dan tugas selesai',
      'other': 'Foto, catatan, pesan, catatan cinta, selamat malam, dan tugas selesai',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Foto & catatan';

  @override
  String get inW2 => 'Pesan chat';

  @override
  String get inW3 => 'Alasan, surat & kejutan';

  @override
  String get inW4 => 'Selamat malam';

  @override
  String get inW5 => 'Tugas selesai';

  @override
  String get inWNone =>
      'Mulailah berbagi dan kamu akan melihat siapa melakukan apa di sini.';

  @override
  String get inMoodNone =>
      'Atur mood-mu setiap hari dan trennya muncul di sini 😊';

  @override
  String inCommonYou(String mood) {
    return 'Mood tersering kamu: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'Mood tersering $name: $mood';
  }

  @override
  String get inN1 => 'foto, catatan & coretan';

  @override
  String get inN2 => 'sentuhan hati';

  @override
  String get inN3 => 'sentuhan cinta';

  @override
  String get inN4 => 'pertanyaan dijawab bersama';

  @override
  String get inN5 => 'rata-rata skor kuis';

  @override
  String inN6(String name) {
    return 'kangen-o-meter (kamu · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · rata-rata $avg ❤️';
  }

  @override
  String get inN7 => 'malam kalian berdua bilang selamat malam';

  @override
  String get inN8 => 'alasan, surat & kejutan';

  @override
  String get inMomentsNone =>
      'Beri reaksi pada foto dan tambah momen ke lini masa untuk melihatnya di sini.';

  @override
  String get clSpeaker => 'Speaker';

  @override
  String get clPhone => 'Ponsel';

  @override
  String get clHeadphones => 'Headphone';

  @override
  String clBusy(String name) {
    return '$name sedang sibuk';
  }

  @override
  String clLeft(String time) {
    return 'Sisa $time hari ini';
  }

  @override
  String get clGoChat => 'Ke chat (panggilan tetap berjalan)';

  @override
  String clOffline(String name) {
    return 'Ponsel $name mungkin sedang offline';
  }

  @override
  String clMuted(String name) {
    return '$name membisukan mikrofon';
  }

  @override
  String get clWeakYou => 'Koneksimu lemah';

  @override
  String clWeak(String name) {
    return 'Koneksi $name lemah';
  }

  @override
  String get clSettings => 'Buka pengaturan';

  @override
  String get clPath => 'Izin › Mikrofon › Izinkan';

  @override
  String get clUnmute => 'Bunyikan';

  @override
  String get clMute => 'Bisukan';

  @override
  String get clEnd => 'Akhiri';

  @override
  String get haOff =>
      'Notifikasi mati untuk Duosy, jadi panggilan tidak bisa berdering. Nyalakan, lalu panggilan muncul di atas layar.';

  @override
  String get haFull =>
      'Android butuh izinmu untuk menampilkan panggilan di atas layar dan di layar kunci. Nyalakan “Izinkan notifikasi layar penuh” untuk Duosy.';

  @override
  String get haQuiet =>
      'Panggilan diatur masuk tanpa suara. Di “Panggilan masuk”, nyalakan pop-up (atau atur ke Mendesak).';

  @override
  String get haFloat =>
      'Di ponsel ini, aplikasi baru tidak bisa muncul sampai kamu mengizinkannya. Di “Panggilan masuk”, nyalakan “Notifikasi mengambang” / “Banner” (dan layar kunci), supaya panggilan muncul di atas.';

  @override
  String get haFine =>
      'Panggilan seharusnya sudah muncul di atas layar. Kalau ada yang tidak, cek “Panggilan masuk” di pengaturan notifikasi Duosy.';

  @override
  String get haTitle => 'Biarkan panggilan muncul';

  @override
  String get haHint => 'Buka Pengaturan › Notifikasi › Duosy › Panggilan masuk';

  @override
  String ocSemantics(String name, String status) {
    return 'Panggilan dengan $name, $status. Ketuk untuk kembali ke panggilan.';
  }

  @override
  String get ocTap => 'Ketuk untuk kembali';

  @override
  String get pwCalls => 'Panggilan 1 jam sehari';

  @override
  String get pwPhotos => 'Foto, catatan & coretan tanpa batas';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Semua paket pertanyaan — obrolan dalam, jarak jauh, pedas',
      'other': 'Semua paket pertanyaan — obrolan dalam, jarak jauh',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Hitung mundur tanpa batas';

  @override
  String get pwMemories => 'Semua kenangan, selamanya';

  @override
  String get pwThemes => 'Semua tema widget & paket stiker';

  @override
  String get pwFreezes => '3 pelindung streak per bulan';

  @override
  String get pwH1 => 'Dengar suara satu sama lain tiap hari';

  @override
  String get pwH2 => 'Biarkan cinta terus mengalir';

  @override
  String get pwH3 => 'Hitung mundur untuk segalanya';

  @override
  String get pwH4 => 'Simpan setiap kenangan';

  @override
  String get pwH5 => 'Buka semua paket pertanyaan';

  @override
  String get pwH6 => 'Jadikan widget-mu milikmu';

  @override
  String pwWelcome(String name) {
    return 'Selamat datang di Duosy Plus ✨ — $name juga dapat';
  }

  @override
  String pwOne(String name) {
    return 'Satu langganan untuk kamu dan $name.';
  }

  @override
  String get pwYearly => 'Tahunan';

  @override
  String get pwPerYear => '/ tahun';

  @override
  String pwNote(String price) {
    return '$price / bulan · hemat 50%';
  }

  @override
  String get pwBest => 'Paling hemat';

  @override
  String get pwMonthly => 'Bulanan';

  @override
  String get pwPerMonth => '/ bulan';

  @override
  String get pwCancel => 'Batalkan kapan saja';

  @override
  String pwHave(String name, String emoji) {
    return 'Kamu dan $name punya Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Kelola langganan';

  @override
  String get pwDemoTurnOff => 'Demo: nonaktifkan Plus';

  @override
  String get pwSubscribe => 'Berlangganan';

  @override
  String pwPriceYear(String price) {
    return '$price/tahun. Batalkan kapan saja di Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/bulan. Batalkan kapan saja di Google Play.';
  }

  @override
  String get pwRestoring => 'Memulihkan pembelian…';

  @override
  String get pwRestore => 'Pulihkan pembelian';

  @override
  String get pwOn => 'Plus aktif';

  @override
  String get lkOffPin => 'Masukkan PIN untuk mematikan kunci';

  @override
  String get lkOff => 'Kunci aplikasi mati';

  @override
  String get lkOn => 'Kunci aplikasi aktif';

  @override
  String get lkNow => 'Masukkan PIN-mu sekarang';

  @override
  String get lkChanged => 'PIN diubah';

  @override
  String get lkTitle => 'Kunci aplikasi';

  @override
  String get lkLock => 'Kunci Duosy';

  @override
  String get lkAsk => 'Minta PIN untuk membukanya di ponsel ini';

  @override
  String get lkFinger => 'Sidik jari atau wajah';

  @override
  String get lkQuicker => 'Lebih cepat dari PIN, yang tetap berfungsi';

  @override
  String get lkChange => 'Ubah PIN';

  @override
  String get lkAgain => 'Minta lagi setelah keluar';

  @override
  String get lkRight => 'Langsung';

  @override
  String get lkWidgets =>
      'Widget dan notifikasi tetap tampil di layar utama dan layar kunci. Lupa PIN? Masuk lagi akan mematikan kunci.';

  @override
  String lkTooMany(String time) {
    return 'Terlalu banyak percobaan. Coba lagi dalam $time.';
  }

  @override
  String get lkWrong => 'Itu bukan PIN-mu';

  @override
  String get lkChoose => 'Pilih PIN';

  @override
  String get lkOnce => 'Ketik sekali lagi';

  @override
  String get lk4 => '4 angka yang mudah kamu ingat';

  @override
  String get lkSure => 'Untuk memastikan sudah benar';

  @override
  String get lkNoMatch => 'Keduanya tidak cocok. Pilih PIN lagi.';

  @override
  String get lkOpen => 'Buka Duosy';

  @override
  String get lkLocked => 'Duosy terkunci';

  @override
  String get lkEnter => 'Masukkan PIN-mu';

  @override
  String get lkForgot => 'Lupa PIN?';

  @override
  String get lkForgotYour => 'Lupa PIN-mu?';

  @override
  String get lkForgotBody =>
      'Keluar, lalu masuk lagi dengan akunmu. Itu mematikan kunci, dan tidak ada yang kalian bagikan yang hilang.';

  @override
  String lkTyped(String num, String total) {
    return '$num dari $total angka diketik';
  }

  @override
  String get lkUseFinger => 'Pakai sidik jari atau wajah';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString detik',
      one: 'satu detik',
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
      other: '$countString menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'Hari 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari $what',
      one: 'hari $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Tanaman di tahap $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Tanaman di tahap $num, layu';
  }

  @override
  String get relToCouple => 'Ganti jadi pasangan?';

  @override
  String get relToFriends => 'Ganti jadi sahabat?';

  @override
  String relSwitchBody(String name) {
    return 'Ini berubah untuk kalian berdua: warna, paket pertanyaan, dan cara aplikasi menyebut kalian. $name juga akan melihat perubahannya.';
  }

  @override
  String get relSwitch => 'Ganti';

  @override
  String get relNowCouple => 'Kalian sekarang pasangan 💑';

  @override
  String get relNowFriends => 'Kalian sekarang sahabat 👯';

  @override
  String get relTogetherSince => 'Bersama sejak';

  @override
  String get relFriendsSince => 'Bersahabat sejak';

  @override
  String get relDateSaved => 'Tanggal disimpan';

  @override
  String get relAnniversary => 'Hari jadi kita';

  @override
  String get relFriendiversary => 'Hari jadi persahabatan kita';

  @override
  String get relAdded => 'Ditambahkan ke hitung mundur kalian 📅';

  @override
  String get relTitle => 'Hubungan';

  @override
  String relYouAnd(String name) {
    return 'Kamu & $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'bersama sejak hari ini',
      'other': 'bersahabat sejak hari ini',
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
      other: 'bersama selama $countString hari',
      one: 'bersama selama 1 hari',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bersahabat selama $countString hari',
      one: 'bersahabat selama 1 hari',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'terhubung $date';
  }

  @override
  String get relType => 'Jenis hubungan';

  @override
  String get relCouple => 'Pasangan';

  @override
  String get relBestFriends => 'Sahabat';

  @override
  String relShared(String name) {
    return 'Dibagi dengan $name. Ini menentukan warna, paket pertanyaan, dan cara Duosy menyebut kalian.';
  }

  @override
  String relIsMy(String name) {
    return '$name adalah…';
  }

  @override
  String relNotPicked(String name) {
    return '$name belum memilih sebutan untukmu.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name menyebutmu $label $emoji';
  }

  @override
  String get relNickname => 'Nama panggilan';

  @override
  String get relTheirNick => 'Nama panggilannya';

  @override
  String get relRemoveNick => 'Hapus nama panggilan';

  @override
  String get relNickRemoved => 'Nama panggilan dihapus';

  @override
  String get relNickSaved => 'Nama panggilan disimpan';

  @override
  String get relSaveNick => 'Simpan nama panggilan';

  @override
  String get relOnlyYou =>
      'Hanya kamu yang melihatnya. Ini menggantikan namanya di aplikasi dan widget-mu.';

  @override
  String get relAddDate => 'Tambah tanggal kalian jadian';

  @override
  String get relRemoveDate => 'Hapus tanggal';

  @override
  String get relDateRemoved => 'Tanggal dihapus';

  @override
  String get relCountAnn => 'Hitung mundur ke hari jadi kita';

  @override
  String get relCountFr => 'Hitung mundur ke hari jadi persahabatan kita';

  @override
  String relConnectedOn(String date) {
    return 'Terhubung di Duosy pada $date.';
  }

  @override
  String get relConnection => 'Sambungan';

  @override
  String relUnpairQ(String name) {
    return 'Putuskan sambungan dengan $name?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Kenangan, pertanyaan, hitung mundur, dan tanaman kalian dihapus setelah 7 hari. Sampai saat itu kalian berdua masih bisa mengekspornya, atau terhubung lagi satu sama lain untuk menyimpan semuanya. $name akan diberi tahu.';
  }

  @override
  String get relUnpair => 'Putuskan';

  @override
  String relUnpairFrom(String name) {
    return 'Putuskan sambungan dengan $name';
  }

  @override
  String get relUnpairWhat =>
      'Menghapus kenangan, pertanyaan, hitung mundur, dan tanaman kalian';

  @override
  String get ppProfile => 'Profil';

  @override
  String get ppNot => 'Belum terhubung';

  @override
  String get ppNotBody =>
      'Terhubunglah dengan orang tersayangmu untuk melihat profilnya.';

  @override
  String get ppPhoto => 'Foto profil';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji ${label}mu';
  }

  @override
  String ppCallsYou(String label) {
    return 'Menyebutmu $label';
  }

  @override
  String get ppCoupleChip => '💞 Pasangan';

  @override
  String get ppFriendsChip => '✨ Sahabat';

  @override
  String get ppMessage => 'Pesan';

  @override
  String get ppCall => 'Telepon';

  @override
  String get ppSnap => 'Kirim snap';

  @override
  String get ppLove => 'Kirim cinta';

  @override
  String ppHow(String name) {
    return 'Kabar $name';
  }

  @override
  String get ppNoMood => 'Belum ada mood hari ini';

  @override
  String get ppNotSet => 'Belum mengaturnya';

  @override
  String ppSet(String when) {
    return 'Diatur $when';
  }

  @override
  String get ppYouTwo => 'Kalian berdua';

  @override
  String ppSince(String date) {
    return 'Sejak $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'Streak $num hari · terbaik $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'Streak $num hari · terbaik sejauh ini';
  }

  @override
  String ppLast(String date) {
    return 'Terakhir bersama $date';
  }

  @override
  String get ppNick => 'Nama panggilan & sebutan kalian';

  @override
  String get ppInSettings => 'Di pengaturan hubungan';

  @override
  String get ppSameTime => 'Waktunya sama denganmu';

  @override
  String ppH(String num) {
    return '$num jam';
  }

  @override
  String ppMin(String num) {
    return '$num mnt';
  }

  @override
  String ppAhead(String span) {
    return '$span lebih dulu darimu';
  }

  @override
  String ppBehind(String span) {
    return '$span di belakangmu';
  }

  @override
  String ppIts(String time) {
    return 'Di sana pukul $time';
  }

  @override
  String ppStatus(String when) {
    return 'Status · $when';
  }

  @override
  String mdSee(String name) {
    return '$name bisa melihatnya sekarang';
  }

  @override
  String get mdTitle => 'Mood & status';

  @override
  String mdTheirs(String name, String mood) {
    return 'Mood $name: $mood';
  }

  @override
  String get mdHow => 'Bagaimana perasaanmu?';

  @override
  String get mdStatus => 'Status';

  @override
  String get mdUpTo => 'Lagi ngapain?';

  @override
  String get commonClear => 'Hapus';

  @override
  String mdShare(String name) {
    return 'Bagikan dengan $name';
  }

  @override
  String get alWhen => 'Kapan terakhir kalian bertemu?';

  @override
  String alSaved(String emoji) {
    return 'Disimpan $emoji';
  }

  @override
  String alTell(String name) {
    return 'Beri tahu Duosy kapan terakhir kamu bertemu $name, dan widget menghitung waktunya untukmu.';
  }

  @override
  String alLast(String when) {
    return 'Terakhir bertemu $when';
  }

  @override
  String alNow(String emoji) {
    return 'Kita sedang bersama $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Nikmati setiap menitnya $emoji';
  }

  @override
  String get alPick => 'Pilih kapan kita terakhir bertemu';

  @override
  String get alShows => 'Yang ditampilkan';

  @override
  String get alS1 =>
      'Foto kenangan berbeda setiap hari, dari yang kalian simpan';

  @override
  String alS2(String name) {
    return 'Kalimat manis hari ini, atau pesan sekali ketuk terbaru dari $name';
  }

  @override
  String get alS3 => 'Sudah berapa lama sejak kalian terakhir bertemu';

  @override
  String get wdAdd => 'Tambah ke layar utama';

  @override
  String get alPath =>
      'Tekan lama layar utama → Widget → Duosy → Selalu bersamaku';

  @override
  String alChip(String emoji) {
    return '$emoji Selalu bersamaku';
  }

  @override
  String get asNever => 'Terakhir bertemu?';

  @override
  String asNow(String emoji) {
    return 'Sedang bersama sekarang $emoji';
  }

  @override
  String asHours(String num) {
    return 'Bertemu $num jam lalu';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hari sejak kita bertemu',
      one: '1 hari sejak kita bertemu',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title ada di layar utamamu $emoji';
  }

  @override
  String get wdTheme => 'Tema';

  @override
  String wdUnlock(String name) {
    return 'Buka $name dengan Plus';
  }

  @override
  String get wdAd => 'Tonton iklan untuk mencobanya 24 jam';

  @override
  String wdTrying(String name, String emoji) {
    return 'Mencoba $name selama 24 jam $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Pakai $name di widget saya';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Widget-mu sekarang $name $emoji';
  }

  @override
  String get wdHelp => 'Bantuan widget';

  @override
  String wdOnYour(String name) {
    return '$name, di layar utamamu';
  }

  @override
  String get wdTapSizes =>
      'Ketuk widget untuk melihat ukurannya, atau + untuk menambahkannya';

  @override
  String get wdLatest => 'Foto terbaru';

  @override
  String get wdLove => 'Foto cinta';

  @override
  String wdLatestBody(String name) {
    return 'Foto, catatan, atau coretan terbaru $name';
  }

  @override
  String get wdCountdown => 'Hitung mundur';

  @override
  String get wdCountBody => 'Hari sampai kalian bersama';

  @override
  String get wdStreakPlant => 'Tanaman streak';

  @override
  String get wdLovePlant => 'Tanaman cinta';

  @override
  String get wdPlantBody => 'Tanaman dan streak kalian';

  @override
  String get wdAlwaysBody => 'Kenangan, kalimat manis, waktu berpisah';

  @override
  String get wdAdded => 'Ditambahkan';

  @override
  String wdSizes(String num) {
    return '$num ukuran';
  }

  @override
  String wdIsAdded(String title) {
    return '$title sudah ditambahkan';
  }

  @override
  String wdAddNamed(String title) {
    return 'Tambah $title';
  }

  @override
  String wdWaiting(String name) {
    return 'Menunggu foto pertama $name';
  }

  @override
  String get wdAddDate => 'Tambah tanggal';

  @override
  String get wdToday => 'Hari ini!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari menuju $title',
      one: 'hari menuju $title',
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
      other: 'hari',
      one: 'hari',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Hari 1';

  @override
  String get wdThinking => 'Memikirkanmu 💭';

  @override
  String get wdNextUp => '🎉 Berikutnya';

  @override
  String get wdNextDate => '💕 Kencan berikutnya';

  @override
  String get wdOurStreak => '🌱 Tanaman streak kita';

  @override
  String get wdOurLove => '🌱 Tanaman cinta kita';

  @override
  String get wdStartStreak => 'Mulai streak hari ini 🌱';

  @override
  String get wdNeeds => 'Butuh kasih sayang 💧';

  @override
  String get wdAtSize =>
      'Ditambahkan di ukuran ini. Tekan lama di sana untuk mengubah ukurannya.';

  @override
  String wdAddedSize(String size) {
    return '$size ditambahkan. Tekan lama lalu tarik tepinya.';
  }

  @override
  String get wdAnother => 'Tambah satu lagi';

  @override
  String get wdHow => 'Cara menambahkannya';

  @override
  String wdDrop(String title) {
    return '“$title” di tempatnya';
  }

  @override
  String get wdSetMet => 'Atur kapan kalian terakhir bertemu';

  @override
  String get ugTime => 'Waktunya memperbarui';

  @override
  String get ugBody =>
      'Versi Duosy ini terlalu lama untuk tetap selaras dengan pasanganmu. Perbarui untuk melanjutkan — semua yang kalian bagikan aman.';

  @override
  String get ugUpdate => 'Perbarui Duosy';

  @override
  String get uiLoading => 'Memuat';

  @override
  String get uiOffline =>
      'Tidak ada internet · Kirimanmu keluar saat kamu online lagi';

  @override
  String get uiOnline => 'Online lagi';

  @override
  String get uiHide => 'Sembunyikan';

  @override
  String get uiNotNow => 'Nanti saja';

  @override
  String uiOf(String num, String total) {
    return '$num dari $total selesai';
  }

  @override
  String get wdOnHomeShort => 'Di layar utamamu';

  @override
  String get appTagline => 'Aplikasi untuk pasangan & bestie';

  @override
  String get ntPerson => 'Orang tersayangmu';

  @override
  String ntCallWith(String name) {
    return 'Panggilan dengan $name';
  }

  @override
  String get ntMissedCall => 'Panggilan tak terjawab';

  @override
  String get ntCallBack => 'Telepon balik';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pesan baru',
      one: '1 pesan baru',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Pengagum rahasia 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name mengirimmu catatan',
      'doodle': '$name mengirimmu coretan',
      'location': '$name mengirim lokasinya',
      'other': '$name mengirimmu foto',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Pengagum rahasia mengirimmu catatan 🕵️',
      'doodle': 'Pengagum rahasia mengirimmu coretan 🕵️',
      'location': 'Pengagum rahasia mengirim lokasinya 🕵️',
      'other': 'Pengagum rahasia mengirimmu foto 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Sekarang ada di layar utamamu';

  @override
  String get ntTapOneBack => 'Ketuk untuk membalasnya';

  @override
  String get ntTapBack => 'Balas sentuhannya supaya dia tahu.';

  @override
  String get ntRevealed => 'Jawaban terbuka! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Lihat jawaban $name untuk “$question”';
  }

  @override
  String get ntMissRevealed => 'Kangen-o-meter terbuka 🥺';

  @override
  String ntMissHow(String name) {
    return 'Seberapa kangen kamu pada $name?';
  }

  @override
  String get ntMissWho => 'Lihat siapa yang lebih kangen';

  @override
  String ntMissAnswered(String name) {
    return '$name sudah menjawab. Jawab untuk melihat punyanya 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Alasan baru dari $name $emoji';
  }

  @override
  String get ntReasonReady =>
      'Alasan hari ini sudah siap. Ketuk untuk membacanya.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Surat dari $name baru saja terbuka $emoji';
  }

  @override
  String get ntRead => 'Ketuk untuk membacanya';

  @override
  String ntSurprise(String name) {
    return '$name mengirimmu kejutan 🎁';
  }

  @override
  String get ntUnwrap => 'Ketuk untuk membukanya';

  @override
  String ntGoodnight(String name) {
    return '$name bilang selamat malam 🌙';
  }

  @override
  String get ntSweet => 'Mimpi indah, kalian berdua 💫';

  @override
  String get ntSayBack => 'Balas selamat malamnya';

  @override
  String ntGuessed(String name) {
    return '$name selesai menebak 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name mengirimmu permainan — giliranmu!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name selesai — giliranmu!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Dia dapat $num/$total. Lihat hasilnya';
  }

  @override
  String get ntGameHow => 'Seberapa kenal kamu dengannya?';

  @override
  String ntBegan(String time) {
    return 'Ini dimulai pukul $time';
  }

  @override
  String get ntOnline => 'Online';

  @override
  String get ntInPerson => 'Langsung ketemu';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Waktunya nongkrong!',
      'romantic': 'Waktunya kencan!',
      'meetup': 'Waktunya ketemuan!',
      'trip': 'Waktunya berangkat!',
      'call': 'Waktunya telepon!',
      'birthday': 'Ada yang ulang tahun hari ini!',
      'anniversary': 'Hari ini hari jadi kalian!',
      'other': 'Sudah waktunya!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Kalian nongkrong hari ini!',
      'romantic': 'Kencan kalian hari ini!',
      'meetup': 'Kalian ketemuan hari ini!',
      'trip': 'Perjalanan kalian dimulai hari ini!',
      'call': 'Kalian teleponan hari ini!',
      'birthday': 'Ada yang ulang tahun hari ini!',
      'anniversary': 'Hari ini hari jadi kalian!',
      'other': 'Hari ini!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get adSponsored => 'Bersponsor';

  @override
  String adRewardCountdown(String seconds) {
    return 'Iklan uji coba — hadiahmu terbuka dalam $seconds dtk';
  }

  @override
  String get adSkipNoReward => 'Lewati (tanpa hadiah)';

  @override
  String get pwDemoNoCharge => 'Mode demo: tidak ada tagihan sungguhan.';

  @override
  String get pwDemoNothingRestore =>
      'Tidak ada pembelian untuk dipulihkan dalam mode demo';

  @override
  String get widgetHelpSamsungBattery =>
      'Setelan → Aplikasi → Duosy → Baterai → Tidak dibatasi';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Setelan → Aplikasi → Kelola aplikasi → Duosy → Mulai otomatis: Aktif';

  @override
  String get widgetHelpXiaomiBattery => 'Penghemat baterai → Tanpa batasan';

  @override
  String get widgetHelpOppoBattery =>
      'Setelan → Baterai → Duosy → Izinkan aktivitas latar belakang';

  @override
  String get widgetHelpOppoAutostart =>
      'Setelan → Aplikasi → Duosy → Mulai otomatis: Aktif';

  @override
  String get widgetHelpVivoBattery =>
      'Setelan → Baterai → Konsumsi daya latar belakang → Duosy: Izinkan';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Pengelola aplikasi → Mulai otomatis → Duosy: Aktif';

  @override
  String get widgetHelpPixelBattery =>
      'Setelan → Aplikasi → Duosy → Penggunaan baterai aplikasi → Tidak dibatasi';

  @override
  String get startupTitle => 'Ayo coba lagi';

  @override
  String get startupErrorBody =>
      'Duosy belum berhasil dibuka. Silakan coba lagi.';

  @override
  String get startupTimeoutBody =>
      'Duosy membutuhkan waktu lebih lama untuk dibuka. Silakan coba lagi.';

  @override
  String get diagTitle => 'Status widget';

  @override
  String get diagIntro =>
      'Periksa penyebab widget layar utama terlambat diperbarui.';

  @override
  String get diagLastUpdate => 'Pembaruan data widget terakhir';

  @override
  String get diagNever => 'Belum ada pembaruan tercatat';

  @override
  String get diagSyncHint =>
      'Disimpan di ponsel ini; layar utama mungkin diperbarui nanti.';

  @override
  String get diagPending => 'Kiriman tertunda';

  @override
  String get diagQueueHint =>
      'Kiriman tersimpan menunggu internet. Coba ulang pesan yang gagal di Chat.';

  @override
  String get diagNotifications => 'Izin notifikasi';

  @override
  String get diagAllowed => 'Diizinkan';

  @override
  String get diagBlocked => 'Diblokir';

  @override
  String get diagUnknown => 'Tidak dapat memeriksa';

  @override
  String get diagBattery => 'Aktivitas latar belakang';

  @override
  String get diagBatteryRestricted => 'Penggunaan latar belakang dibatasi';

  @override
  String get diagBatterySaver => 'Penghemat baterai aktif';

  @override
  String get diagBatteryExempt => 'Dikecualikan dari optimasi baterai';

  @override
  String get diagBatteryOptimized => 'Optimasi baterai aktif';

  @override
  String get diagBatteryHint =>
      'Pengaturan baterai atau mulai otomatis khusus ponsel masih dapat menunda pembaruan.';

  @override
  String get diagRefresh => 'Periksa lagi';

  @override
  String get diagChecking => 'Memeriksa…';

  @override
  String get diagSettingsFailed =>
      'Tidak dapat membuka pengaturan. Lihat bantuan khusus ponsel.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending menunggu · $failed gagal';
  }

  @override
  String get metricsTitle => 'Penggunaan & performa';

  @override
  String get metricsBody =>
      'Pengukuran Firebase opsional untuk pemasangan pasangan, widget, dan kecepatan. Menggunakan ID instans aplikasi, bukan pesan, foto, nama, atau kode undanganmu. Nonaktif secara bawaan; ubah kapan saja.';

  @override
  String get metricsSaveFailed => 'Pilihanmu tidak dapat disimpan. Coba lagi.';

  @override
  String get previewTitle => 'Pratinjau notifikasi';

  @override
  String get previewHint =>
      'Untuk ponsel ini, saat terkunci maupun terbuka. Mode privat menyembunyikan foto dan gelembung chat. Android dapat menyembunyikan lebih banyak. Widget dan layar alarm terpisah.';

  @override
  String get previewFull => 'Konten lengkap';

  @override
  String get previewFullHint => 'Tampilkan pengirim, teks pesan, dan foto.';

  @override
  String get previewName => 'Nama saja';

  @override
  String get previewNameHint =>
      'Tampilkan nama dengan pesan umum. Jika pengirim tidak diketahui, tampilkan Duosy.';

  @override
  String get previewGeneric => 'Pesan umum';

  @override
  String get previewGenericHint =>
      'Tampilkan Duosy dan pesan umum, tanpa nama, teks pribadi, atau foto.';

  @override
  String get previewSaving => 'Menyimpan…';

  @override
  String get previewSaveFailed =>
      'Tidak dapat menyimpan. Hubungkan ke internet dan coba lagi.';

  @override
  String get ntPrivatePreview => 'Buka Duosy untuk melihat notifikasimu.';

  @override
  String get libraryTitle => 'Cari obrolan';

  @override
  String get libraryRefresh => 'Muat ulang';

  @override
  String get librarySearch => 'Cari pesan dan keterangan';

  @override
  String get libraryAll => 'Semua';

  @override
  String get libraryStarred => 'Berbintang';

  @override
  String get libraryText => 'Teks';

  @override
  String get libraryPhotos => 'Foto';

  @override
  String get libraryVoice => 'Suara';

  @override
  String get libraryPrivateHint =>
      'Bintang disinkronkan secara pribadi ke akunmu. Pesan yang menghilang tidak akan disimpan.';

  @override
  String get libraryHint =>
      'Pencarian dilakukan di perangkat ini. Muat pesan lama untuk mencari lebih jauh.';

  @override
  String get libraryError => 'Tidak dapat memuat pesan. Silakan muat ulang.';

  @override
  String get libraryStarEmpty => 'Tidak ada pesan berbintang yang tersedia.';

  @override
  String get libraryEmpty => 'Tidak ada kecocokan dalam riwayat yang dimuat.';

  @override
  String get libraryOffline =>
      'Menampilkan riwayat tersimpan. Hubungkan dan muat ulang untuk hasil terbaru.';

  @override
  String get libraryStop => 'Hentikan';

  @override
  String get libraryOlder => 'Cari pesan lama';

  @override
  String get librarySearching => 'Mencari pesan lama…';

  @override
  String get libraryUnstar => 'Hapus bintang';

  @override
  String get libraryStar => 'Beri bintang pribadi';

  @override
  String get libraryStarFailed => 'Tidak dapat memperbarui bintang. Coba lagi.';

  @override
  String get libraryUnavailable =>
      'Pesan atau obrolan ini tidak tersedia lagi.';
}
