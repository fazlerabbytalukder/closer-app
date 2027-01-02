// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navHome => 'Start';

  @override
  String get navTogether => 'Zusammen';

  @override
  String get navSend => 'Senden';

  @override
  String get navSendHint => 'Ans Widget senden';

  @override
  String get navMemories => 'Erinnerungen';

  @override
  String get navMe => 'Ich';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong =>
      'Etwas ist schiefgelaufen. Versuch es noch mal.';

  @override
  String get commonOn => 'An';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'dein Lieblingsmensch';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Brief verwerfen?',
      'surprise': 'Überraschung verwerfen?',
      'changes': 'Änderungen verwerfen?',
      'question': 'Frage verwerfen?',
      'other': 'Verwerfen?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Was du hier geschrieben hast, geht verloren.';

  @override
  String get discardOk => 'Verwerfen';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Freundin',
      'boyfriend': 'Freund',
      'partner': 'Lieblingsmensch',
      'wife': 'Ehefrau',
      'husband': 'Ehemann',
      'fiance': 'Verlobt',
      'best_friend': 'Beste Freundschaft',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Geschwister',
      'other': 'Lieblingsmensch',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Nicht verbunden';

  @override
  String meIsYour(String name, String label) {
    return '$name ist für dich: $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'Zusammen mit $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Beste Freunde mit $name';
  }

  @override
  String get meSinceToday => 'seit heute';

  @override
  String meSinceDate(String date) {
    return 'seit $date';
  }

  @override
  String get meSetMood => 'Stimmung wählen';

  @override
  String meAddStatus(String name) {
    return 'Status für $name hinzufügen';
  }

  @override
  String get meWidgets => 'Widgets';

  @override
  String get meWidgetsThemes => 'Meine Widgets & Designs';

  @override
  String get widgetHelpTitle => 'Widget aktualisiert sich nicht?';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String mePartnerProfile(String name) {
    return 'Profil von $name';
  }

  @override
  String get settingsRelationship => 'Beziehung';

  @override
  String get meInsights => 'Unsere Statistik';

  @override
  String get meNotificationsAppearance => 'Mitteilungen & Aussehen';

  @override
  String get privacyTitle => 'Datenschutz & Daten';

  @override
  String get helpTitle => 'Hilfe & Feedback';

  @override
  String get signOut => 'Abmelden';

  @override
  String get meDemoMode => 'Demo-Modus (auf diesem Gerät)';

  @override
  String get meEditProfile => 'Profil bearbeiten';

  @override
  String get mePlusActive => 'Duosy Plus ist aktiv';

  @override
  String get mePlusGet => 'Duosy Plus holen';

  @override
  String mePlusShared(String name) {
    return 'Geteilt mit $name';
  }

  @override
  String get mePlusPitch =>
      'Unbegrenzt senden, alle Pakete, alle Erinnerungen — für euch beide';

  @override
  String get settingsRelationshipRow =>
      'Beziehungsart, Kosenamen und Jahrestag';

  @override
  String get settingsCouple => 'Paar';

  @override
  String get settingsBestFriends => 'Beste Freunde';

  @override
  String get settingsNicknameFriends => 'Spitzname, befreundet seit';

  @override
  String get settingsNicknameCouple => 'Spitzname, zusammen seit';

  @override
  String get settingsNotifications => 'Mitteilungen';

  @override
  String get settingsTaps => 'Liebe Gedanken';

  @override
  String get settingsDailyQuestion => 'Frage des Tages';

  @override
  String get settingsChat => 'Chat & Gute Nacht';

  @override
  String get settingsReminders => 'Erinnerungen an Pflanze & Kalender';

  @override
  String get settingsPhotos => 'Fotos, Notizen & Zeichnungen';

  @override
  String get settingsPhotosHint =>
      'Kommen immer auf dein Widget. Den Ton änderst du in den Android-Einstellungen.';

  @override
  String get settingsAlwaysOn => 'Immer an';

  @override
  String get settingsQuietHours => 'Ruhezeit';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · das Widget aktualisiert sich leise';
  }

  @override
  String get settingsQuietOff => 'Nachts keine Mitteilungen';

  @override
  String get settingsFrom => 'Von';

  @override
  String get settingsTo => 'Bis';

  @override
  String get settingsQuietStartSame =>
      'Wähle einen Beginn, der nicht dem Ende entspricht';

  @override
  String get settingsQuietEndSame =>
      'Wähle ein Ende, das nicht dem Beginn entspricht';

  @override
  String get settingsAllowNotifications => 'Mitteilungen erlauben';

  @override
  String get settingsAndroidPermission => 'Android-Berechtigung';

  @override
  String get settingsNotificationsOn => 'Mitteilungen sind an';

  @override
  String get settingsNotificationsOff =>
      'Mitteilungen sind aus. Du kannst sie hier jederzeit einschalten.';

  @override
  String get settingsTurnOnAllow =>
      'Schalte „Benachrichtigungen zulassen“ für Duosy ein';

  @override
  String get settingsEnableInAndroid =>
      'Schalte Mitteilungen in den Android-Einstellungen ein';

  @override
  String get settingsCallPopup => 'Anzeige bei Anrufen';

  @override
  String get settingsCallPopupHint => 'Anrufe über dem Bildschirm zeigen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSheetHint =>
      'Für Duosy auf diesem Handy. Dein Lieblingsmensch behält die eigene.';

  @override
  String get settingsLanguagePhone => 'Wie das Handy';

  @override
  String get settingsAppearance => 'Aussehen';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsTextSize =>
      'Die Textgröße folgt der Schrifteinstellung von Android.';

  @override
  String get signOutTitle => 'Abmelden?';

  @override
  String get signOutBody =>
      'Deine Widgets zeigen „Öffne Duosy, um dich zu verbinden“, bis du dich wieder anmeldest.';

  @override
  String get deleteTitle => 'Konto löschen?';

  @override
  String get deleteBody =>
      'Das löscht dein Profil, alles, was du gesendet hast, und eure Verbindung für immer. Es lässt sich nicht rückgängig machen.';

  @override
  String get deleteOk => 'Für immer löschen';

  @override
  String get deleteProgress =>
      'Dein Konto wird gelöscht… Das kann ein paar Minuten dauern.';

  @override
  String get exportBusy =>
      'Dein Export wird noch vorbereitet. Er öffnet sich, sobald er fertig ist.';

  @override
  String get exportStarted =>
      'Dein Export wird vorbereitet… Das kann ein paar Minuten dauern. Er öffnet sich, sobald er fertig ist.';

  @override
  String get exportEmpty => 'Noch nichts zu exportieren';

  @override
  String get exportShareText => 'Export der Duosy-Erinnerungen';

  @override
  String get privacyOnPhone => 'Auf diesem Handy';

  @override
  String get privacyAppLock => 'App-Sperre';

  @override
  String get privacyAppLockHint => 'PIN zum Öffnen von Duosy verlangen';

  @override
  String get privacyYourMemories => 'Deine Erinnerungen';

  @override
  String get privacyExport => 'Unsere Erinnerungen exportieren';

  @override
  String get privacyExportHint => 'Fotos + eine JSON-Datei';

  @override
  String privacyUnpair(String name) {
    return 'Verbindung mit $name trennen';
  }

  @override
  String get privacyUnpairHint =>
      'Gemeinsame Erinnerungen werden nach 7 Tagen gelöscht';

  @override
  String privacyUnpairTitle(String name) {
    return 'Verbindung mit $name trennen?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Eure Erinnerungen, Fragen, Countdowns und eure Pflanze werden nach 7 Tagen gelöscht. Bis dahin könnt ihr sie beide noch exportieren oder euch wieder verbinden, um alles zu behalten. $name erfährt davon.';
  }

  @override
  String get privacyUnpairOk => 'Trennen';

  @override
  String get privacyAccount => 'Konto';

  @override
  String get privacyDelete => 'Konto löschen';

  @override
  String get privacyDeleteHint => 'Für immer, mit allem, was du gesendet hast';

  @override
  String get privacyLegal => 'Rechtliches';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get privacyTerms => 'Nutzungsbedingungen';

  @override
  String get privacyByDesign => 'Von Grund auf privat';

  @override
  String privacyPromise(String name) {
    return 'Keine öffentlichen Profile, keine Suche, keine Fremden. Nur du und $name seht, was ihr teilt. Der Ort in Fotos wird entfernt. Daten sind bei der Übertragung und beim Speichern verschlüsselt (nicht Ende-zu-Ende).';
  }

  @override
  String get privacyNoStrangers => 'Keine Fremden';

  @override
  String get privacyNoLocation => 'Kein Ort in Fotos';

  @override
  String get privacyEncrypted => 'Verschlüsselt';

  @override
  String get helpCommon => 'Häufige Fragen';

  @override
  String get helpFastQ => 'Wie schnell kommen Fotos an?';

  @override
  String get helpFastA =>
      'Meist in wenigen Sekunden. Manche Handys bremsen Hintergrundaufgaben, um Akku zu sparen — siehe „Widget aktualisiert sich nicht?“.';

  @override
  String get helpPlusQ => 'Gilt Duosy Plus für beide?';

  @override
  String get helpPlusA =>
      'Ja. Ein Abo gilt für euch beide. Wenn ihr euch trennt, bleibt Plus bei der Person, die es gekauft hat.';

  @override
  String get helpConnectQ => 'Wie verbinden wir uns?';

  @override
  String get helpConnectA =>
      'Einer von euch tippt auf „Lieblingsmensch einladen“ und schickt den 6-stelligen Code (oder den Link). Der andere tippt auf „Ich habe einen Code“ und gibt ihn ein. Ihr seid verbunden, sobald der Code angenommen ist, als Paar oder als Freunde, je nach Einladung. Die Beziehungsart könnt ihr später unter Einstellungen → Beziehung ändern.';

  @override
  String get helpStreakQ => 'Was zählt für die Serie?';

  @override
  String get helpStreakA =>
      'Etwas senden, ein Herzklopfer oder die Antwort auf die Frage des Tages. Ein Tag zählt, wenn ihr beide etwas davon macht.';

  @override
  String get helpChangeQ => 'Kann ich mich mit jemand anderem verbinden?';

  @override
  String get helpChangeA =>
      'Trenne die Verbindung unter Datenschutz & Daten und lade dann jemand Neues ein.';

  @override
  String get helpTouch => 'Kontakt';

  @override
  String get helpReport => 'Problem melden';

  @override
  String get helpReportHint => 'Erzähl uns, was schiefging';

  @override
  String get helpRate => 'Duosy bewerten';

  @override
  String get helpRateHint => 'Das hilft uns sehr beim Wachsen';

  @override
  String get helpHeroTitle => 'Wie können wir dir helfen?';

  @override
  String get helpHeroBody =>
      'Schnelle Antworten findest du unten, oder schreib uns. Wir lesen jede Nachricht.';

  @override
  String get widgetHelpRefresh => 'Meine Widgets jetzt aktualisieren';

  @override
  String get widgetHelpRefreshed => 'Widgets aktualisiert';

  @override
  String get widgetHelpStuck =>
      'Hängt es noch? Entferne das Widget und füge es neu hinzu, oder starte dein Handy neu. Beim Öffnen von Duosy wird das Widget immer aktualisiert.';

  @override
  String get widgetHelpNote =>
      'Manche Handys pausieren Apps im Hintergrund, um Akku zu sparen. Dann kommt dein Widget später nach. Diese Schritte helfen auf den meisten Geräten:';

  @override
  String get chatHeads => 'Chat-Blasen';

  @override
  String get chatHeadsOff =>
      'Nachrichten schweben über anderen Apps, wie bei Messenger';

  @override
  String get chatHeadsOn =>
      'Nachrichten schweben über anderen Apps · zum Chatten tippen';

  @override
  String get chatHeadsBlocked =>
      'Blasen sind für Duosy aus · tippe auf „Zulassen“';

  @override
  String get chatHeadsAllow => 'Zulassen';

  @override
  String get bubbleNotPaired =>
      'Öffne zuerst Duosy, um dich mit deinem Lieblingsmenschen zu verbinden 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Einstellungen → Akku → Hintergrundnutzung begrenzen → entferne Duosy aus „Apps im Standby“';

  @override
  String get widgetHelpXiaomiLock =>
      'In den letzten Apps Duosy gedrückt halten → sperren';

  @override
  String get widgetHelpHuaweiManual =>
      'Einstellungen → Akku → App-Start → Duosy → Manuell verwalten, alle drei einschalten';

  @override
  String get widgetHelpPixel => 'Google Pixel & andere';

  @override
  String get homeFindWidgets => 'Deine Widgets findest du im Tab „Ich“';

  @override
  String homeLatestFrom(String name) {
    return 'Zuletzt von $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString warten · werden gesendet, sobald du online bist';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Dein Foto wurde nicht gesendet',
      'note': 'Deine Notiz wurde nicht gesendet',
      'doodle': 'Deine Zeichnung wurde nicht gesendet',
      'voice_message': 'Deine Sprachnachricht wurde nicht gesendet',
      'heart_tap': 'Dein Herzklopfer wurde nicht gesendet',
      'letter': 'Dein Brief wurde nicht gesendet',
      'surprise': 'Deine Überraschung wurde nicht gesendet',
      'answer': 'Deine Antwort wurde nicht gesendet',
      'snap': 'Dein Snap wurde nicht gesendet',
      'tap': 'Dein Gedanke wurde nicht gesendet',
      'other': 'Deine Nachricht wurde nicht gesendet',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Dinge wurden nicht gesendet';
  }

  @override
  String get homeMorning => 'Guten Morgen';

  @override
  String get homeHey => 'Hey';

  @override
  String get homeEvening => 'Guten Abend';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name ist gerade: $mood';
  }

  @override
  String homeReady(String name) {
    return 'Bereit für einen schönen Tag mit $name?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Glücklich',
      'Loved': 'Geliebt',
      'Sleepy': 'Schläfrig',
      'Sick': 'Krank',
      'Stressed': 'Gestresst',
      'Excited': 'Aufgeregt',
      'Sad': 'Traurig',
      'Busy': 'Beschäftigt',
      'Calm': 'Ruhig',
      'Hungry': 'Hungrig',
      'Cold': 'Durchgefroren',
      'Tired': 'Müde',
      'other': 'Glücklich',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Serie';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Pflanze';

  @override
  String get homePlantWilted => 'braucht Liebe';

  @override
  String get homePlantOf => 'von 8 Stufen';

  @override
  String get homeCountdown => 'Countdown';

  @override
  String get homeNextUp => 'Demnächst';

  @override
  String get homeNextDate => 'Nächstes Date';

  @override
  String get homeToday => 'Heute';

  @override
  String get homeAddOne => 'hinzufügen';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage noch',
      one: 'Tag noch',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Du und $name';
  }

  @override
  String get homeSendPhoto => 'Foto senden';

  @override
  String homeSendPhotoHint(String name) {
    return 'Direkt auf den Startbildschirm von $name';
  }

  @override
  String get homeAnswerToday => 'Frage des Tages beantworten';

  @override
  String get homeNewQuestion => 'Jeden Morgen eine neue';

  @override
  String get homeSendTap => 'Herzklopfer senden';

  @override
  String get homeSendTapHint =>
      'Ein sanftes Summen, das „ich denk an dich“ sagt';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name spürt es gleich $emoji';
  }

  @override
  String get homeProgress => 'Heutiger Fortschritt';

  @override
  String get homeAllDone => 'Alles geschafft 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Noch $countString';
  }

  @override
  String homeNext(String title) {
    return 'Als Nächstes: $title';
  }

  @override
  String get homeRituals => 'Rituale für heute';

  @override
  String get homeWidgetNudge =>
      'Leg das Duosy-Widget auf deinen Startbildschirm, damit du nichts verpasst';

  @override
  String homeWaitingPhoto(String name) {
    return 'Noch kein Foto von $name';
  }

  @override
  String get homeSendFirst => 'Mach doch den Anfang';

  @override
  String get homeSecret => 'Heimlicher Fan';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Zuletzt von $name. $caption. Zum Antworten öffnen';
  }

  @override
  String get homeReply => 'Antworten';

  @override
  String homeTapSent(String label, String emoji) {
    return '„$label“ gesendet $emoji';
  }

  @override
  String get homeHeartTap => 'Herzklopfer';

  @override
  String get homeLoveTap => 'Liebes-Herzklopfer';

  @override
  String homeThinkingOf(String name) {
    return 'Denkst du an $name?';
  }

  @override
  String get homeTapHint =>
      'Tipp auf das Herz oder schick eine kleine Nachricht';

  @override
  String homeTapSpoken(String name) {
    return 'Einen lieben Gedanken an $name senden';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Herz',
      'thinking': 'Denk an dich',
      'miss': 'Vermisse dich',
      'hug': 'Umarmung',
      'kiss': 'Kuss',
      'proud': 'Stolz',
      'love': 'Hab dich lieb',
      'other': 'Herz',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name denkt ständig an dich',
      'miss': '$name vermisst dich sehr',
      'hug': '$name schickt dir eine dicke, warme Umarmung',
      'kiss': '$name schickt dir einen Kuss',
      'proud': '$name ist so stolz auf dich',
      'love': '$name hat dich lieb',
      'other': '$name denkt an dich',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered =>
      'Ihr habt beide geantwortet — tippen und ansehen! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'Warten auf $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name hat geantwortet. Du bist dran!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Antworte, um die Antwort von $name zu sehen';
  }

  @override
  String get homeQuestionOfDay => 'Frage des Tages';

  @override
  String get homeChat => 'Chat';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chat, $countString ungelesen';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name hat Gute Nacht gesagt 💤';
  }

  @override
  String get homeGoodnight => 'Gute-Nacht-Ritual';

  @override
  String get homeGoodnightHint => 'Teile den schönsten Moment deines Tages';

  @override
  String homeLetterOpened(String name) {
    return 'Ein Brief von $name hat sich gerade geöffnet';
  }

  @override
  String homeSurprise(String name) {
    return '$name hat dir eine Überraschung geschickt';
  }

  @override
  String homeReason(String name) {
    return 'Der heutige Grund von $name ist da';
  }

  @override
  String get homeTapOpen => 'Zum Öffnen tippen';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Zum Öffnen tippen · $countString weitere warten';
  }

  @override
  String get homeOnThisDay => 'An diesem Tag';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vor $countString Jahren',
      one: 'Vor 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'gerade eben';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'vor $countString Min.';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'vor $countString Std.';
  }

  @override
  String get agoYesterday => 'Gestern';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'vor $countString T.';
  }

  @override
  String get popupShow => 'Termine auf dem Bildschirm zeigen';

  @override
  String get popupShowHint =>
      'Damit sich jeder pünktlich von selbst öffnet, auch auf dem Sperrbildschirm. Zum Erlauben tippen.';

  @override
  String get popupAlarms => 'Wecker erlauben';

  @override
  String get popupAlarmsHint =>
      'Damit deine Termine auf diesem Handy pünktlich aufgehen und klingeln. Zum Erlauben tippen.';

  @override
  String get popupLater => 'Du kannst das später im Kalender einschalten';

  @override
  String get popupAlarmTitle => 'Den Wecker sehen, wenn er klingelt';

  @override
  String get popupMissTitle => 'Nichts mehr verpassen';

  @override
  String get popupAlarmBody =>
      'Er kann auf deinem Bildschirm aufgehen, auch wenn dein Handy gesperrt ist. So kannst du ihn ausschalten oder später klingeln lassen.';

  @override
  String get popupMissBody =>
      'Wenn es so weit ist, kann Duosy den Termin auf deinem Bildschirm öffnen, auch über anderen Apps oder bei gesperrtem Handy. Ohne Ton.';

  @override
  String get popupOverlayStep =>
      'Die Einstellungen deines Handys gehen auf: Such Duosy, schalte „Über anderen Apps einblenden“ ein und komm zurück.';

  @override
  String get popupExactTitle => 'Genau pünktlich';

  @override
  String get popupExactBody =>
      'Damit deine Termine auf die Minute genau aufgehen und klingeln. Die Einstellungen deines Handys gehen auf: Schalte „Wecker und Erinnerungen zulassen“ für Duosy ein und komm zurück.';

  @override
  String get popupOpenSettings => 'Einstellungen öffnen';

  @override
  String get popupNoSettings =>
      'Die Einstellungen ließen sich nicht öffnen. Öffne sie selbst und such Duosy unter Apps.';

  @override
  String get introBadge => 'Widget für Paare & Besties';

  @override
  String get introHomeTitle => 'Direkt auf den Startbildschirm';

  @override
  String get introHomeBody =>
      'Schick ein Foto, eine Notiz oder eine Zeichnung, und es landet direkt auf dem Widget deines Lieblingsmenschen.';

  @override
  String get introTwoTitle => 'Für Paare & Besties';

  @override
  String get introTwoBody =>
      'Countdowns, Serien, eine gemeinsame Pflanze und tägliche Fragen, gemacht für zwei.';

  @override
  String get introPrivateTitle => 'Privat, nur ihr zwei';

  @override
  String get introPrivateBody =>
      'Keine Fremden, keine öffentlichen Profile. Nur du und dein Lieblingsmensch.';

  @override
  String get introSkip => 'Überspringen';

  @override
  String get introStart => 'Los geht’s';

  @override
  String get introNext => 'Weiter';

  @override
  String get introNewNote => 'NEUE NOTIZ';

  @override
  String get introThinking => 'Ich denk\nan dich';

  @override
  String get introSent => 'Gesendet';

  @override
  String get introCountdown => 'COUNTDOWN';

  @override
  String get introDaysToGo => 'Tage noch';

  @override
  String get introStreak => 'SERIE';

  @override
  String get introDaysRow => 'Tage am Stück';

  @override
  String get introPlant => 'UNSERE PFLANZE';

  @override
  String get introWatered => 'Heute\ngegossen';

  @override
  String get introQuestion => 'FRAGE DES TAGES';

  @override
  String get introQuestionSample => 'Was hat dich heute zum Lächeln gebracht?';

  @override
  String get emailTypeFirst =>
      'Gib zuerst deine E-Mail ein und tippe dann auf „Passwort vergessen?“';

  @override
  String get emailResetSent =>
      'Falls es zu dieser E-Mail ein Konto gibt, ist ein Link unterwegs. Schau auch im Spam nach.';

  @override
  String get commonBack => 'Zurück';

  @override
  String get emailCreateTitle => 'Konto erstellen';

  @override
  String get emailSignInTitle => 'Mit E-Mail anmelden';

  @override
  String get emailCreateHint =>
      'Wir schicken dir einen Link, um deine E-Mail zu bestätigen. Du kannst sofort loslegen.';

  @override
  String get emailSignInHint =>
      'Bisher Google genutzt? Geh zurück und tippe auf Weiter mit Google.';

  @override
  String get emailEmail => 'E-Mail';

  @override
  String get emailPassword => 'Passwort';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Mindestens $countString Zeichen';
  }

  @override
  String get emailShow => 'Zeigen';

  @override
  String get emailHide => 'Verbergen';

  @override
  String get emailCreate => 'Konto erstellen';

  @override
  String get emailSignIn => 'Anmelden';

  @override
  String get emailBusy =>
      'Dein Konto wird eingerichtet. Das kann bis zu einer Minute dauern.';

  @override
  String get emailHave => 'Schon ein Konto? Anmelden';

  @override
  String get emailNew => 'Neu hier? Konto erstellen';

  @override
  String get emailForgot => 'Passwort vergessen?';

  @override
  String get welcomeAddGoogle => 'Google-Konto hinzufügen';

  @override
  String get welcomeAddGoogleBody =>
      'Auf diesem Handy ist noch kein Google-Konto. Füge in den Einstellungen eins hinzu, komm zurück und tippe auf Weiter mit Google.';

  @override
  String get welcomeAddAccount => 'Konto hinzufügen';

  @override
  String get welcomeOpenSettings =>
      'Öffne Einstellungen › Konten › Konto hinzufügen › Google';

  @override
  String get welcomeTitle =>
      'Dein Lieblingsmensch,\ndirekt auf deinem\nStartbildschirm';

  @override
  String get welcomeBody =>
      'Schick Fotos, Notizen und Zeichnungen, die in Sekunden auf dem Widget erscheinen. Für Paare und beste Freunde.';

  @override
  String get welcomeGoogle => 'Weiter mit Google';

  @override
  String get welcomeDemo =>
      'Demo-Modus: Dein Konto bleibt auf diesem Gerät und ein simulierter Lieblingsmensch kommt dazu.';

  @override
  String get welcomeAgree => 'Wenn du fortfährst, akzeptierst du unsere ';

  @override
  String get welcomeTerms => 'Nutzungsbedingungen';

  @override
  String get welcomeAnd => ' und unsere ';

  @override
  String get welcomePrivacy => 'Datenschutzerklärung';

  @override
  String get welcomeAge => '. Nur ab 18 Jahren.';

  @override
  String get welcomeEmail => 'Mit E-Mail anmelden oder registrieren';

  @override
  String get welcomeMissYou => 'Ich vermiss dich!';

  @override
  String get profileName => 'Dein Vorname';

  @override
  String get profileHint => 'z. B. Alex';

  @override
  String get profileSave => 'Speichern';

  @override
  String get profileTitle => 'Wie soll dein Lieblingsmensch dich sehen?';

  @override
  String get profileShows => 'Das steht auf dem Widget.';

  @override
  String get profileContinue => 'Weiter';

  @override
  String get profileDelete => 'Konto löschen';

  @override
  String get profilePhoto => 'Foto ändern';

  @override
  String get profileTapPhoto => 'Tippe auf das Foto, um es zu ändern';

  @override
  String get profileAge => 'Ich bestätige, dass ich mindestens 18 bin';

  @override
  String connectedTitle(String name) {
    return 'Du und $name seid verbunden!';
  }

  @override
  String get connectedBody =>
      'Füge jetzt das Duosy-Widget hinzu, damit die Fotos direkt auf deinem Startbildschirm landen.';

  @override
  String get connectedSetUp => 'Mein Widget einrichten';

  @override
  String askNotifyTitle(String name) {
    return 'Erfahre, wenn $name an dich denkt';
  }

  @override
  String askNotifyBody(String name) {
    return 'Wir melden uns nur bei Dingen von $name: neue Fotos, Herzklopfer, aufgedeckte Antworten, und bei eurer Pflanze. Du kannst das jederzeit anpassen.';
  }

  @override
  String get askNotifyOn => 'Mitteilungen einschalten';

  @override
  String get commonNotNow => 'Nicht jetzt';

  @override
  String get askNotifySample => 'Neues Foto 📸';

  @override
  String get pairWho => 'Mit wem verbindest du dich?';

  @override
  String get pairWhoHint =>
      'Duosy ist für zwei gemacht. Du kannst das später ändern.';

  @override
  String get pairPartner => 'Meine große Liebe';

  @override
  String get pairPartnerHint =>
      'Paarmodus — Liebesnachrichten, pikante Fragen, Jahrestage';

  @override
  String get pairFriend => 'Meine beste Freundschaft';

  @override
  String get pairFriendHint =>
      'Freundemodus — Insiderwitze, BFF-Fragen, Reisen';

  @override
  String pairSaveMemories(String name) {
    return 'Behalte deine Erinnerungen mit $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Sie werden nach dem $date gelöscht. Exportiere vorher deine Fotos und Antworten.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Sie werden nach dem $date gelöscht. Exportiere vorher deine Fotos und Antworten, oder verbinde dich wieder mit $name, um alles zurückzubekommen.';
  }

  @override
  String get pairExport => 'Erinnerungen exportieren';

  @override
  String get pairTheyAre => 'Für dich ist das… (optional)';

  @override
  String get pairHow =>
      'Einer von euch schickt einen Einladungscode, der andere gibt ihn ein. Schon seid ihr verbunden.';

  @override
  String get pairInvite => 'Lieblingsmensch einladen';

  @override
  String get pairHaveCode => 'Ich habe einen Code';

  @override
  String pairInviteYour(String label) {
    return 'Lieblingsmensch einladen ($label)';
  }

  @override
  String get pairInviteHint =>
      'Schick diesen Code (oder den Link). Sobald er in Duosy eingegeben ist, seid ihr verbunden.';

  @override
  String get pairInviteFailed =>
      'Dein Einladungscode konnte nicht erstellt werden';

  @override
  String get commonTryAgain => 'Erneut versuchen';

  @override
  String get pairYourCode => 'Dein Code';

  @override
  String pairCodeSpoken(String code) {
    return 'Einladungscode $code';
  }

  @override
  String get pairCodeCopied => 'Code kopiert';

  @override
  String get pairCopyCode => 'Code kopieren';

  @override
  String get pairNewCode => 'Neuen Code holen';

  @override
  String get pairShareLink => 'Einladungslink teilen';

  @override
  String pairShareText(String link, String code) {
    return 'Komm zu mir auf Duosy 👋, dann schicken wir uns Dinge auf den Startbildschirm: $link (Code $code)';
  }

  @override
  String get pairWaiting => 'Warten, bis ihr verbunden seid…';

  @override
  String get pairDemoJoin =>
      'Demo-Modus: In ein paar Sekunden kommt ein simulierter Lieblingsmensch dazu.';

  @override
  String get pairEnterCode => 'Code eingeben';

  @override
  String get pairDemoCode =>
      'Demo-Modus: 6 beliebige Zeichen verbinden dich mit einem simulierten Lieblingsmenschen.';

  @override
  String get pairFindCode =>
      'Er steht in der anderen Duosy-App unter „Lieblingsmensch einladen“.';

  @override
  String get pairInviteCode => 'Einladungscode';

  @override
  String get pairConnect => 'Verbinden';

  @override
  String get pairExpired => 'Dieser Code ist abgelaufen';

  @override
  String get pairExpiresMinute => 'Läuft in einer Minute ab';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Läuft in $countString Minuten ab';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Läuft in $countString Stunden ab';
  }

  @override
  String tutorialSpoken(String name) {
    return 'Ein Handy-Startbildschirm mit einem Foto von $name im Duosy-Widget';
  }

  @override
  String get tutorialSentPhoto => 'hat ein Foto geschickt';

  @override
  String get tutorialNow => 'jetzt';

  @override
  String get tutorialPutBefore => 'Hol dir ';

  @override
  String get tutorialPutAfter => ' auf deinen Startbildschirm';

  @override
  String get tutorialSetBefore => 'Fertig! ';

  @override
  String get tutorialSetAfter => ' ist auf deinem Startbildschirm';

  @override
  String get tutorialSetBody =>
      'Alles, was für dich kommt, erscheint jetzt dort, ganz ohne die App zu öffnen.';

  @override
  String get tutorialPutBody =>
      'Das Widget ist das Herz von Duosy. Alles, was für dich kommt, erscheint sofort hier.';

  @override
  String get tutorialOrPlace => 'Oder leg es selbst ab';

  @override
  String get tutorialHow => 'So fügst du es hinzu';

  @override
  String get tutorialBigger => 'Lieber größere Fotos?';

  @override
  String get tutorialBiggerHint =>
      'Halte das Widget gedrückt und zieh an den Rändern.';

  @override
  String get tutorialAdd => 'Zum Startbildschirm hinzufügen';

  @override
  String get commonDone => 'Fertig';

  @override
  String get tutorialLater => 'Mach ich später';

  @override
  String get stepHold => 'Halte';

  @override
  String get stepHoldHint =>
      'eine freie Stelle auf dem Startbildschirm gedrückt';

  @override
  String get stepFind => 'Such';

  @override
  String get stepFindHint => '„Duosy“ unter Widgets';

  @override
  String get stepDrop => 'Leg';

  @override
  String get stepDropHint => 'das Foto-Widget ab';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Nach dem Ansehen',
      'day': '24 Stunden',
      'week': '7 Tage',
      'month': '1 Monat',
      'year': '1 Jahr',
      'other': 'Aus',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Gesehen',
      'day': '24 Std.',
      'week': '7 T.',
      'month': '1 M.',
      'year': '1 J.',
      'other': 'Aus',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'nach dem Ansehen',
      'day': '24 Stunden',
      'week': '7 Tage',
      'month': '1 Monat',
      'year': '1 Jahr',
      'other': 'aus',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (Standard)';
  }

  @override
  String get chatYou => 'Du';

  @override
  String get chatTtlTitle => 'Selbstlöschende Nachrichten';

  @override
  String get chatTtlFirst =>
      'Neue Nachrichten verschwinden so lange nach dem Senden, für euch beide. Wenn du das festlegst, kannst nur du es ändern.';

  @override
  String get chatTtlMine =>
      'Neue Nachrichten verschwinden so lange nach dem Senden, für euch beide. Nur du kannst das ändern.';

  @override
  String chatTtlTheirs(String name) {
    return 'Das hat $name festgelegt, und nur $name kann es ändern. Wähle eine Zeit, um danach zu fragen.';
  }

  @override
  String get chatTtlViewedHint =>
      'Nach dem Ansehen: verschwindet, sobald es gesehen und der Chat geschlossen ist.';

  @override
  String chatTtlAsked(String name) {
    return '$name gefragt. Es ändert sich, sobald $name zustimmt.';
  }

  @override
  String get chatSendPhoto => 'Foto senden';

  @override
  String chatSendPhotoHint(String name) {
    return 'Es erscheint in deinem Chat mit $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString von $limit× geöffnet',
      one: '1 von $limit× geöffnet',
      zero: 'Noch nicht geöffnet, $limit× möglich',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Dieser Snap ist weg';

  @override
  String get chatPhotoLocked =>
      'Du hast dieses Foto schon gesehen. Es ist gesperrt 🔒';

  @override
  String get chatSavedPhotos => 'In deinen Fotos gespeichert';

  @override
  String get chatMicOff =>
      'Schalte das Mikrofon ein, um Sprachnachrichten zu senden';

  @override
  String get chatRecordFailed => 'Die Aufnahme ließ sich nicht starten';

  @override
  String get chatHoldLonger => 'Halte zum Aufnehmen etwas länger';

  @override
  String get chatSavedToast =>
      'Gespeichert. Diese Nachricht verschwindet nicht';

  @override
  String chatUnsaved(String what) {
    return 'Nicht mehr gespeichert. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Sie verschwindet in $label';
  }

  @override
  String get chatGoesSeen => 'Sie verschwindet nach dem Ansehen';

  @override
  String get chatStays => 'Sie bleibt, bis du sie löschst';

  @override
  String chatDownloadNote(String name) {
    return '$name sieht es, wenn du das Foto herunterlädst';
  }

  @override
  String get chatReply => 'Antworten';

  @override
  String get chatCopy => 'Kopieren';

  @override
  String get chatDownload => 'Herunterladen';

  @override
  String get chatSave => 'Speichern';

  @override
  String get chatUnsave => 'Nicht mehr speichern';

  @override
  String get chatDelete => 'Löschen';

  @override
  String get chatCopied => 'Kopiert';

  @override
  String get chatMoreReactions => 'Mehr Reaktionen';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Nachrichten löschen?';
  }

  @override
  String get chatRemoveLine => 'Diese Zeile entfernen?';

  @override
  String get chatDeleteOne => 'Diese Nachricht löschen?';

  @override
  String get chatRemoveForMe => 'Für mich entfernen';

  @override
  String get chatDeleteForMe => 'Für mich löschen';

  @override
  String chatStillHasMany(String name) {
    return '$name hat sie noch';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name hat sie noch';
  }

  @override
  String get chatDeleteBoth => 'Für uns beide löschen';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Nachrichten für dich gelöscht';
  }

  @override
  String get chatDeletedOne => 'Für dich gelöscht';

  @override
  String get chatUndo => 'Rückgängig';

  @override
  String get chatStopChoosing => 'Auswahl beenden';

  @override
  String get chatDeleteMessages => 'Nachrichten löschen';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Löschen ($countString)';
  }

  @override
  String get chatTyping => 'schreibt…';

  @override
  String get chatJustTwo => 'Nur ihr zwei';

  @override
  String get chatAudioCall => 'Sprachanruf';

  @override
  String get chatOpenInDuosy => 'In Duosy öffnen';

  @override
  String get chatReplyingSelf => 'Antwort an dich selbst';

  @override
  String chatReplyingTo(String name) {
    return 'Antwort an $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Nachricht an $name';
  }

  @override
  String get chatRecordVoice => 'Sprachnachricht aufnehmen';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'Snap',
      'other': 'Foto',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Du hast einen Screenshot gemacht (eigenes $what)',
      'mineTheirs': 'Du hast einen Screenshot gemacht ($what von $name)',
      'theirsOwn': '$name hat einen Screenshot gemacht (eigenes $what)',
      'other': '$name hat einen Screenshot gemacht ($what von dir)',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Du hast den Bildschirm aufgenommen (eigenes $what)',
      'mineTheirs': 'Du hast den Bildschirm aufgenommen ($what von $name)',
      'theirsOwn': '$name hat den Bildschirm aufgenommen (eigenes $what)',
      'other': '$name hat den Bildschirm aufgenommen ($what von dir)',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Du hast dein eigenes Foto gespeichert',
      'mineTheirs': 'Du hast das Foto von $name gespeichert',
      'theirsOwn': '$name hat das eigene Foto gespeichert',
      'other': '$name hat dein Foto gespeichert',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Du hast einen Screenshot gemacht',
      'recording': 'Du hast den Bildschirm aufgenommen',
      'saved': 'Du hast ein Foto gespeichert',
      'ttlOff': 'Du hast das Selbstlöschen ausgeschaltet',
      'ttlAskOff': 'Du hast gebeten, das Selbstlöschen auszuschalten',
      'other': 'Du hast das Selbstlöschen so gelassen',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name hat einen Screenshot gemacht',
      'recording': '$name hat den Bildschirm aufgenommen',
      'saved': '$name hat ein Foto gespeichert',
      'ttlOff': '$name hat das Selbstlöschen ausgeschaltet',
      'ttlAskOff': '$name bittet, das Selbstlöschen auszuschalten',
      'other': '$name hat das Selbstlöschen so gelassen',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Du hast das Selbstlöschen eingestellt: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name hat das Selbstlöschen eingestellt: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Du hast um Selbstlöschen gebeten: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name bittet um Selbstlöschen: $choice';
  }

  @override
  String get chatCallNotConnected => 'Der Anruf kam nicht durch';

  @override
  String get chatCallNoAnswer => 'Anruf · Keine Antwort';

  @override
  String get chatCallMissed => 'Verpasster Anruf';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name hat den Anruf abgelehnt';
  }

  @override
  String get chatCallYouDeclined => 'Du hast den Anruf abgelehnt';

  @override
  String chatCallYou(String length) {
    return 'Du hast angerufen · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name hat angerufen · $length';
  }

  @override
  String get chatUpdateApp => 'Aktualisiere die App, um das zu sehen';

  @override
  String get chatCallAgain => 'Zurückrufen';

  @override
  String get chatCallBack => 'Zurückrufen';

  @override
  String get chatView => 'Ansehen';

  @override
  String get chatTtlChanged => '✓ Geändert';

  @override
  String chatTtlTheyKept(String name) {
    return '$name hat es behalten';
  }

  @override
  String get chatTtlYouKept => 'Du hast es behalten';

  @override
  String chatTtlTheyOff(String name) {
    return '$name hat es ausgeschaltet';
  }

  @override
  String get chatTtlYouOff => 'Du hast es ausgeschaltet';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name hat $choice gewählt';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Du hast $choice gewählt';
  }

  @override
  String get chatTtlReplaced => 'Ersetzt';

  @override
  String get chatDecline => 'Ablehnen';

  @override
  String get chatAccept => 'Annehmen';

  @override
  String chatWaitingFor(String name) {
    return 'Warten auf $name';
  }

  @override
  String get chatNotChanged => 'Nicht geändert';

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
      other: 'noch $countString×',
      one: 'noch 1×',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Wird gesendet…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString-mal',
      two: 'zweimal',
      one: 'einmal',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Zugestellt';

  @override
  String chatDeliveredOpens(String times) {
    return 'Zugestellt · öffnet sich $times';
  }

  @override
  String get chatOpened => 'Geöffnet';

  @override
  String get chatSeenLocked => 'Gesehen · gesperrt';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return '$seen/$limit gesehen · gesperrt';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return '$seen/$limit gesehen · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit× gesehen · $left';
  }

  @override
  String get chatTapDownload => 'Zum Herunterladen tippen';

  @override
  String get chatDownloadsOnline => 'Lädt, sobald du online bist';

  @override
  String chatLoadingPct(String percent) {
    return 'Wird geladen… $percent %';
  }

  @override
  String get chatLoading => 'Wird geladen…';

  @override
  String get chatTapView => 'Zum Ansehen tippen';

  @override
  String get chatTapViewPhoto => 'Tippe, um das Foto zu sehen';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString Fotos wurden nicht gesendet · tippe, um es noch mal zu versuchen',
      one: '1 Foto wurde nicht gesendet · tippe darauf, um es noch mal zu versuchen',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'Warten auf Internet';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString Fotos werden gesendet…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Sende $number von $total…';
  }

  @override
  String get chatRemove => 'Entfernen';

  @override
  String get chatStopSending => 'Senden stoppen';

  @override
  String chatTapRetry(String error) {
    return '$error · Tippen zum Wiederholen';
  }

  @override
  String get chatWaiting => 'Wartet…';

  @override
  String chatPreparing(String percent) {
    return 'Wird vorbereitet… $percent %';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Wird gesendet… $percent %';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Sprachnachricht · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Foto',
      'voice': '🎤 Sprachnachricht',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Nachricht gelöscht';

  @override
  String get chatSaved => 'Gespeichert';

  @override
  String get chatSeen => 'Gesehen';

  @override
  String chatTtlTip(String label) {
    return 'Selbstlöschende Nachrichten: $label';
  }

  @override
  String get chatCancelReply => 'Antwort abbrechen';

  @override
  String get chatSendSnapTip => 'Verschwindenden Snap senden';

  @override
  String callLengthSec(String s) {
    return '$s s';
  }

  @override
  String callLengthMin(String m) {
    return '$m Min.';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m Min. $s s';
  }

  @override
  String callLengthHr(String h) {
    return '$h Std.';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h Std. $m Min.';
  }

  @override
  String get chatSaveToPhone => 'Auf dem Handy speichern';

  @override
  String get chatKept => 'Nachrichten bleiben. Tippe, damit sie verschwinden.';

  @override
  String get chatGoViewed =>
      'Nachrichten verschwinden, sobald sie gesehen und der Chat geschlossen ist.';

  @override
  String chatGoAfter(String label) {
    return 'Nachrichten verschwinden nach: $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Hey du 💜';

  @override
  String get chatStarterThinking => 'Ich denk an dich 🥰';

  @override
  String get chatStarterDay => 'Wie läuft dein Tag?';

  @override
  String get chatStarterHeyFriend => 'Hey Bestie 👋';

  @override
  String get chatStarterGuess => 'Rate mal, was passiert ist 😄';

  @override
  String chatSayHi(String name) {
    return 'Sag Hallo zu $name';
  }

  @override
  String get chatOnlyTwo =>
      'Nur ihr zwei. Niemand sonst kann diesen Chat sehen.';

  @override
  String get chatNewest => 'Letzte Nachrichten';

  @override
  String get snapNoCamera => 'Dieses Handy hat keine Kamera';

  @override
  String get snapAllowCamera =>
      'Erlaube die Kamera in den Einstellungen, um einen Snap zu senden';

  @override
  String get snapAllowMic =>
      'Erlaube das Mikrofon in den Einstellungen, um einen Snap zu senden';

  @override
  String get snapCameraFailed => 'Die Kamera ließ sich nicht starten';

  @override
  String get snapTapStart => 'Zum Starten tippen, zum Stoppen noch mal tippen';

  @override
  String get commonOpenSettings => 'Einstellungen öffnen';

  @override
  String get commonClose => 'Schließen';

  @override
  String snapSeconds(String seconds) {
    return '$seconds-s-Snap';
  }

  @override
  String get snapStop => 'Aufnahme stoppen';

  @override
  String get snapStart => 'Aufnahme starten';

  @override
  String get snapSwitch => 'Kamera wechseln';

  @override
  String get snapTapStop => 'Zum Stoppen tippen';

  @override
  String snapTapRecord(String seconds) {
    return 'Zum Aufnehmen tippen, bis zu $seconds Sekunden';
  }

  @override
  String get photoCamera => 'Kamera';

  @override
  String get photoGallery => 'Galerie';

  @override
  String get photoStaysHint =>
      'Bleibt in deinem Chat wie jede andere Nachricht.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name kann es $times öffnen, danach ist es gesperrt. Speichern geht nicht, und du erfährst es bei einem Screenshot.';
  }

  @override
  String get photoNoLimit => 'Unbegrenzt';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mal',
      one: 'Mal',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return '$times ansehen';
  }

  @override
  String get photoSend => 'Foto senden';

  @override
  String get snapSendTitle => 'Snap senden';

  @override
  String snapSendHint(String name, String times) {
    return '$name kann ihn $times ansehen, danach ist er weg. Speichern geht nicht, und du erfährst es bei einem Screenshot.';
  }

  @override
  String get snapSend => 'Snap senden';

  @override
  String get snapOpenFailed =>
      'Das ließ sich nicht öffnen. Versuch es noch mal.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap von $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Foto von $name';
  }

  @override
  String get snapLast => 'Letztes Mal, dann ist er weg';

  @override
  String get photoLast => 'Letztes Mal, dann ist es gesperrt 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'danach noch $countString×',
      one: 'danach noch 1×',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · zum Schließen tippen';
  }

  @override
  String get voiceCancel => 'Aufnahme abbrechen';

  @override
  String get voiceSend => 'Sprachnachricht senden';

  @override
  String get voiceFailed => 'Diese Sprachnachricht ließ sich nicht abspielen';

  @override
  String get voicePause => 'Pause';

  @override
  String get voicePlay => 'Sprachnachricht abspielen';

  @override
  String voiceSpeed(String speed) {
    return 'Tempo $speed';
  }

  @override
  String get cameraOffTitle => 'Die Kamera ist für Duosy aus';

  @override
  String get cameraOffBody =>
      'Schalte die Kamera für Duosy in den Einstellungen ein, um ein Foto zu machen.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name hat mit $emoji reagiert';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name hat auch mit $emoji reagiert';
  }

  @override
  String reactRemove(String emoji) {
    return 'Reaktion $emoji entfernen';
  }

  @override
  String reactWith(String emoji) {
    return 'Mit $emoji reagieren';
  }

  @override
  String get replyLove => 'Ich lieb’s 😍';

  @override
  String get replyMissFriend => 'Vermisse dich auch 🤗';

  @override
  String get replyMissCouple => 'Ich vermiss dich 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Rufst du mich an? 📞';

  @override
  String get replyAww => 'Aww 🥺';

  @override
  String get replySame => 'Ich auch! ✨';

  @override
  String get sendQueued =>
      'Keine Verbindung. Wird von selbst gesendet, sobald du online bist 📶';

  @override
  String replySent(String name, String emoji) {
    return 'An $name gesendet $emoji';
  }

  @override
  String get replyFromSecret => 'Von einem heimlichen Fan 🕵️';

  @override
  String replyFrom(String name) {
    return 'Von $name';
  }

  @override
  String get replyNothing => 'Noch nichts da';

  @override
  String get replyNothingHint =>
      'Was für dich kommt, erscheint hier und auf deinem Widget.';

  @override
  String get replyQuick => 'Schnelle Antwort';

  @override
  String get replyHeart => 'Herz senden';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Besties',
      'Love': 'Liebe',
      'Fun': 'Spaß',
      'Cozy': 'Gemütlich',
      'other': 'Saison',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Anderes Foto';

  @override
  String get sendAnotherHint => 'Deine Sticker und dein Text bleiben.';

  @override
  String get sendLocationBuild =>
      'Der Standort ist in dieser Version noch nicht bereit — beende die App und starte sie neu.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Kamera oder Standort ließen sich nicht öffnen ($error).';
  }

  @override
  String get sendLocationNotFound =>
      'Dein Standort wurde nicht gefunden. Versuch es noch mal.';

  @override
  String get sendAnonymous =>
      'Anonym gesendet 🕵️ Du kannst es jederzeit in den Erinnerungen verraten';

  @override
  String sendDone(String name, String emoji) {
    return 'Ans Widget von $name gesendet $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Du hast heute schon $countString-mal gesendet';
  }

  @override
  String sendLimitAd(String number) {
    return 'Hol dir unbegrenztes Senden mit Duosy Plus — für euch beide. Oder schau kurz Werbung für +$number heute.';
  }

  @override
  String get sendLimitTomorrow =>
      'Hol dir unbegrenztes Senden mit Duosy Plus — für euch beide. Oder sende morgen weiter.';

  @override
  String sendWatchAd(String number) {
    return 'Werbung ansehen für +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number für heute freigeschaltet';
  }

  @override
  String get sendSaveMemories => 'Auch in den Erinnerungen speichern';

  @override
  String get sendSecret => 'Als heimlicher Fan senden 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name erfährt nicht, dass es von dir ist, bis du es verrätst';
  }

  @override
  String sendToWidget(String name) {
    return 'Ans Widget von $name senden';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Heute noch $left von $total';
  }

  @override
  String get sendNote => 'Notiz';

  @override
  String get sendDoodle => 'Zeichnung';

  @override
  String get sendLocation => 'Standort';

  @override
  String get sendPhotoHint =>
      'Größe mit zwei Fingern ändern, zum Verschieben ziehen, zum Einpassen oder Füllen doppelt tippen';

  @override
  String get sendStickerHint =>
      'Sticker zum Verschieben ziehen, Größe mit zwei Fingern ändern, zum Entfernen gedrückt halten';

  @override
  String get sendShareMoment => 'Einen Moment teilen';

  @override
  String get sendRotate => 'Drehen';

  @override
  String get sendAddSticker => 'Sticker hinzufügen';

  @override
  String get sendOtherPhoto => 'Anderes Foto wählen';

  @override
  String get sendPenSize => 'Stiftgröße';

  @override
  String get sendEraser => 'Radierer';

  @override
  String get sendDrawOver => 'Auf ein Foto zeichnen';

  @override
  String get sendRemovePhoto => 'Foto entfernen';

  @override
  String get sendWhere => 'Zeig, wo du bist';

  @override
  String get sendWhereHint =>
      'Mach ein Foto — wir setzen Ort und Uhrzeit darauf.';

  @override
  String get sendOpenCamera => 'Kamera öffnen';

  @override
  String get sendUpdateLocation => 'Standort aktualisieren';

  @override
  String get sendRetake => 'Foto neu aufnehmen';

  @override
  String get sendFinding => 'Standort wird gesucht…';

  @override
  String get sendNoLocation => 'Standort nicht verfügbar';

  @override
  String get sendHere => 'Hier und jetzt';

  @override
  String get sendPenColour => 'Stiftfarbe';

  @override
  String get sendCaption => 'Text hinzufügen';

  @override
  String get sendWriteSweet => 'Schreib etwas Liebes…';

  @override
  String sendBackground(String name) {
    return 'Hintergrund $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Rund',
      'serif': 'Serif',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Erinnerungen';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Foto',
      'note': 'Notiz',
      'doodle': 'Zeichnung',
      'location': 'Ort',
      'other': 'Erinnerung',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha, ich lieb’s 😂';

  @override
  String get memStart => 'Euer Album beginnt hier';

  @override
  String get memStartBody =>
      'Alles, was ihr euch schickt, bleibt hier, Monat für Monat.';

  @override
  String get memSend => 'Etwas senden';

  @override
  String get memAdmirer => 'Ein heimlicher Fan 🕵️';

  @override
  String get commonShare => 'Teilen';

  @override
  String get memTakeBack => 'Zurücknehmen';

  @override
  String get memTakeBackTitle => 'Zurücknehmen?';

  @override
  String memTakeBackBody(String name) {
    return 'Es verschwindet bei euch beiden und vom Widget von $name.';
  }

  @override
  String get memTakenBack => 'Zurückgenommen';

  @override
  String get memNotFound => 'Nicht gefunden';

  @override
  String get memYouRevealed => 'Du hast dich verraten 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Der heimliche Fan war $name 💘';
  }

  @override
  String get memGuess => 'Von einem heimlichen Fan… eine Ahnung? 👀';

  @override
  String get memSentSecret => 'Anonym gesendet · Verrate, dass du es warst';

  @override
  String get memRevealTitle => 'Dich verraten?';

  @override
  String memRevealBody(String name) {
    return '$name erfährt, dass es von dir kam.';
  }

  @override
  String get memReveal => 'Verraten';

  @override
  String get memRevealed => 'Verraten! 💘';

  @override
  String get calTitle => 'Unser Kalender';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get calComingUp => 'Demnächst';

  @override
  String get calTodayBang => 'Heute!';

  @override
  String get calNothing => 'Nichts geplant';

  @override
  String get calNothingHint => 'Tippe, um etwas zusammen zu planen 💫';

  @override
  String get calPlanSomething => 'Etwas planen';

  @override
  String get calPrevMonth => 'Voriger Monat';

  @override
  String get calNextMonth => 'Nächster Monat';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Termine',
      one: '1 Termin',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time bei $name';
  }

  @override
  String get calDeleteTitle => 'Löschen?';

  @override
  String calDeleteBody(String title) {
    return '„$title“ wird für euch beide entfernt.';
  }

  @override
  String calUntilIn(String date) {
    return 'bis $date';
  }

  @override
  String get calAllDay => 'Ganztägig';

  @override
  String get calAllDayIn => 'ganztägig';

  @override
  String get calEveryYearIn => 'jedes Jahr';

  @override
  String get calOnlineIn => 'online';

  @override
  String get calInPersonIn => 'persönlich';

  @override
  String calDaysShort(String days) {
    return '$days T.';
  }

  @override
  String calDeleteNamed(String title) {
    return '$title löschen';
  }

  @override
  String get unitMin => 'Min.';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stunden',
      one: 'Stunde',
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
      other: 'Tage',
      one: 'Tag',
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
      other: 'Wochen',
      one: 'Woche',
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
      other: '$countString Minuten',
      one: '1 Minute',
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
      other: '$countString Stunden',
      one: '1 Stunde',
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
      other: '$countString Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'Genau dann';

  @override
  String get remindOnDay => 'Am selben Tag';

  @override
  String get remindAtTimeIn => 'genau dann';

  @override
  String get remindOnDayIn => 'am selben Tag';

  @override
  String remindBefore(String span) {
    return '$span vorher';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tage vorher um $time',
      one: 'Am Tag vorher um $time',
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
      other: '$countString Tage vorher um $time',
      one: 'am Tag vorher um $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when um $clock';
  }

  @override
  String get remindTitle => 'Uns vorher erinnern';

  @override
  String remindNow(String when, String again) {
    return 'Aktuell: $when, und noch einmal $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Ihr bekommt beide eine Mitteilung, und $again noch eine.';
  }

  @override
  String get remindCustom => 'Eigene Zeit';

  @override
  String remindWholeDays(String when) {
    return 'Bei ganztägigen Terminen zählen ganze Tage: $when';
  }

  @override
  String get calPickEmoji => 'Emoji wählen';

  @override
  String get calPickEmojiHint => 'Es steht im Kalender und im Countdown';

  @override
  String get calPlanWhat => 'Was habt ihr vor?';

  @override
  String get calChangeEmoji => 'Emoji ändern';

  @override
  String get calPlaceOnline => 'Link oder Anruf-App (optional)';

  @override
  String get calPlace => 'Wo (optional)';

  @override
  String get calSetNotes => 'Notizen';

  @override
  String get calSetYearly => 'Jedes Jahr';

  @override
  String get calSetCountdown => 'Countdown';

  @override
  String get calMoreDate => 'Notizen, Wiederholung, Countdown';

  @override
  String get calMoreAll => 'Ort, Notizen, Wiederholung, Countdown';

  @override
  String get calNameFirst => 'Gib zuerst einen Namen ein';

  @override
  String get calHintDate => 'Abendessen bei Luigi';

  @override
  String get calHintTrip => 'Reise nach Rom';

  @override
  String get calHintCall => 'Langer Anruf';

  @override
  String get calHintBirthday => 'Geburtstag von Sam';

  @override
  String get calHintOther => 'Was steht an?';

  @override
  String get calAddOurs => 'In unseren Kalender eintragen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Ein Treffen planen',
      'other': 'Ein Date planen',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Eintragen';

  @override
  String get calPassed => 'Das ist schon vorbei. Zum Ändern tippen.';

  @override
  String calTheirsNote(String theirs) {
    return 'Das ist $theirs. Eure Erinnerungen kommen im selben Moment.';
  }

  @override
  String get calInPerson => 'Persönlich';

  @override
  String get calOnline => 'Online';

  @override
  String get calRemindUs => 'Uns erinnern';

  @override
  String get calAlarm => 'Wie ein Wecker klingeln';

  @override
  String get calAlarmHint => 'Beide Handys klingeln, bis man sie stoppt';

  @override
  String calRings(String when) {
    return 'Eure Handys klingeln $when, auch ohne Internet.';
  }

  @override
  String calNotified(String when) {
    return 'Ihr bekommt beide $when eine Mitteilung.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Ihr bekommt beide $when eine Mitteilung, und $again noch eine.';
  }

  @override
  String calOpensDay(String clock) {
    return 'Am Tag selbst um $clock geht es auch auf euren Bildschirmen auf, ohne Ton.';
  }

  @override
  String get calOpensTime =>
      'Wenn es so weit ist, geht es auch auf euren Bildschirmen auf, ohne Ton.';

  @override
  String get calMore => 'Mehr Optionen';

  @override
  String get calRepeats => 'Jedes Jahr wiederholen';

  @override
  String get calRepeatsHint => 'Geburtstage, Jahrestage';

  @override
  String get calShowCountdown => 'Als Countdown zeigen';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kostenlos sind $countString Countdowns dabei',
      one: 'Kostenlos ist 1 Countdown dabei',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'Groß auf der Startseite und im Countdown-Widget';

  @override
  String get calNotesHint => 'Notizen (optional)';

  @override
  String get remindTooClose =>
      'Das ist zu knapp: Die Erinnerung kommt am Tag selbst';

  @override
  String get remindPassed => 'Das ist vorbei';

  @override
  String get remindHelpOn => 'Uns erinnern am';

  @override
  String get remindHelpAt => 'Uns erinnern um';

  @override
  String get remindErrBefore => 'Wähle eine Zeit vor dem Termin';

  @override
  String get remindErrMax => 'Wähle höchstens 60 Tage vorher';

  @override
  String get remindErrPassed => 'Diese Uhrzeit ist schon vorbei';

  @override
  String get remindErrMidnight => 'Wähle eine Zeit nach Mitternacht';

  @override
  String get remindAskDays => 'Wie viele Tage vorher sollen wir euch erinnern?';

  @override
  String get remindAskLong => 'Wie lange vorher sollen wir euch erinnern?';

  @override
  String get remindLongHint => 'Wie lange vorher';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'Minuten',
      'hours': 'Stunden',
      'other': 'Tage',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Wähle höchstens 60 Tage';

  @override
  String get remindOrDay => 'Oder wähle Tag und Uhrzeit';

  @override
  String get remindOrDate => 'Oder wähle Datum und Uhrzeit';

  @override
  String get commonSet => 'Festlegen';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Date',
      'hangout': 'Treffen',
      'meetup': 'Wiedersehen',
      'trip': 'Reise',
      'call': 'Anruf',
      'birthday': 'Geburtstag',
      'anniversary': 'Unser Jahrestag',
      'other': 'Anderes',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'Wann ist es?';

  @override
  String get whenTime => 'Mit Uhrzeit';

  @override
  String get whenDays => 'Mehrere Tage';

  @override
  String whenFrom(String date) {
    return 'Von $date';
  }

  @override
  String whenUntil(String date) {
    return 'Bis $date';
  }

  @override
  String get whenHour => 'Stunde';

  @override
  String get whenMinute => 'Minute';

  @override
  String get opensReady => 'Bereit zum Öffnen';

  @override
  String opensWhen(String when) {
    return 'Öffnet sich $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Öffnet sich für $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'in $minutes Min.';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString Tagen',
      one: 'in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'heute um $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'morgen um $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day um $time';
  }

  @override
  String timeTheirs(String time) {
    return 'dort $time';
  }

  @override
  String get photoAdd => 'Foto hinzufügen';

  @override
  String get photoChange => 'Foto ändern';

  @override
  String get capsuleFailed =>
      'Das ließ sich nicht öffnen. Versuch es später noch mal.';

  @override
  String get lettersTitle => 'Briefe aus der Zukunft';

  @override
  String get lettersEmpty => 'Schreib an die Zukunft';

  @override
  String lettersEmptyBody(String name) {
    return 'Versiegle einen Brief, ein Foto oder ein Versprechen für $name. Es öffnet sich an dem Tag, den du wählst: ein Geburtstag, eine Reise oder ein ganz normaler Dienstag.';
  }

  @override
  String get lettersWrite => 'Brief schreiben';

  @override
  String lettersForYou(String name) {
    return 'Für dich, von $name';
  }

  @override
  String letterFrom(String name) {
    return 'Ein Brief von $name';
  }

  @override
  String letterFor(String name) {
    return 'Ein Brief für $name';
  }

  @override
  String letterOpened(String date) {
    return 'Geöffnet am $date';
  }

  @override
  String get lettersByYou => 'Von dir geschrieben';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name hat ihn am $date gelesen $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Zugestellt — $name hat ihn noch nicht geöffnet';
  }

  @override
  String get letterTitleMiss => 'Öffne das, wenn du mich vermisst';

  @override
  String get letterTitleSad => 'Öffne das, wenn du traurig bist';

  @override
  String get letterTitleSleep => 'Öffne das, wenn du nicht schlafen kannst';

  @override
  String get letterTitleFriends => 'Öffne das an unserem Freundschaftstag';

  @override
  String get letterTitleCouple => 'Öffne das an unserem Jahrestag';

  @override
  String get letterTitleLaugh => 'Öffne das, wenn du was zu lachen brauchst';

  @override
  String get letterTitleBirthday => 'Öffne das an deinem Geburtstag';

  @override
  String get letterTomorrow => 'Morgen';

  @override
  String get letterInWeek => 'In einer Woche';

  @override
  String get letterInMonth => 'In einem Monat';

  @override
  String get letterInYear => 'In einem Jahr';

  @override
  String get letterOurFriends => 'Unser Freundschaftstag 👯';

  @override
  String get letterOurCouple => 'Unser Jahrestag 💞';

  @override
  String get letterWhenHelp => 'Wann soll er sich öffnen?';

  @override
  String get letterFuture => 'Wähle einen Moment in der Zukunft';

  @override
  String get letterChoose => 'Wähle, wann er sich öffnet';

  @override
  String letterSealed(String emoji, String when) {
    return 'Versiegelt $emoji öffnet sich $when';
  }

  @override
  String get letterEnvelope => 'Auf dem Umschlag';

  @override
  String get letterYours => 'Dein Brief';

  @override
  String letterDear(String name) {
    return 'Für $name,';
  }

  @override
  String get letterPhoto => 'Ein Foto hineinlegen';

  @override
  String get letterWhen => 'Wann öffnet er sich?';

  @override
  String get letterPickDate => 'Datum wählen';

  @override
  String get letterSeal => 'Brief versiegeln';

  @override
  String letterSealHint(String name) {
    return '$name sieht den Umschlag, aber nicht den Inhalt, bis er sich öffnet.';
  }

  @override
  String get letterTitle => 'Brief';

  @override
  String get letterGone => 'Dieser Brief ist weg';

  @override
  String get letterGoneBody =>
      'Er wurde gelöscht, hier gibt es also nichts zu öffnen.';

  @override
  String get letterMe => 'Ich';

  @override
  String letterYoursFor(String name) {
    return 'Dein Brief an $name';
  }

  @override
  String get letterDelete => 'Brief löschen';

  @override
  String get letterDeleteTitle => 'Diesen Brief löschen?';

  @override
  String letterDeleteBody(String name) {
    return '$name bekommt ihn dann nicht.';
  }

  @override
  String get letterYou => 'dich';

  @override
  String get letterShare => 'Diesen Brief teilen';

  @override
  String get letterNoPeek => 'Nicht spicken! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n T.';
  }

  @override
  String letterLeftHours(String n) {
    return '$n Std.';
  }

  @override
  String letterLeftMin(String n) {
    return '$n Min.';
  }

  @override
  String letterSealedUntil(String date) {
    return 'Versiegelt bis $date';
  }

  @override
  String letterToGo(String left) {
    return 'Noch $left';
  }

  @override
  String letterWritten(String date) {
    return 'Geschrieben am $date';
  }

  @override
  String get letterOpen => 'Brief öffnen';

  @override
  String letterShareText(String emoji, String url) {
    return 'Ein Brief, der auf seinen Tag gewartet hat $emoji\nDuosy ist eine App für Paare und beste Freunde: Schreib jetzt einen Brief, und er öffnet sich an dem Tag, den du wählst. Probier es mit deinem Lieblingsmenschen: $url';
  }

  @override
  String get letterSharePicture => 'Dieses Bild sehen die anderen';

  @override
  String get plusBanner =>
      'Unbegrenzt senden und mehr mit Duosy Plus — für euch beide ✨';

  @override
  String get todoNewList => 'Neue Liste';

  @override
  String get todoEditList => 'Liste bearbeiten';

  @override
  String get todoNewListHint =>
      'Einkauf, Packen, Haushalt… für alles eine eigene Liste';

  @override
  String get todoEditListHint =>
      'Gib ihr einen neuen Namen oder ein neues Emoji';

  @override
  String get todoListExample => 'Einkauf, Packen…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Liste speichern';

  @override
  String get todoDeleteList => 'Liste löschen';

  @override
  String commonDeleteNamed(String title) {
    return '„$title“ löschen?';
  }

  @override
  String get todoDeleteListBody =>
      'Ihre Aufgaben werden auch gelöscht, für euch beide.';

  @override
  String get todoTitle => 'Unsere Aufgaben';

  @override
  String get todoNewTask => 'Neue Aufgabe';

  @override
  String get todoEditTask => 'Aufgabe bearbeiten';

  @override
  String get todoForWho => 'Für dich, den anderen oder euch beide';

  @override
  String get todoShowAll => 'Alle zeigen';

  @override
  String get todoShowMine => 'Nur meine zeigen';

  @override
  String get commonAll => 'Alle';

  @override
  String get todoToDo => 'Offen';

  @override
  String todoForYou(String num) {
    return '$num für dich';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num überfällig';
  }

  @override
  String get todoAllDone => 'Alles erledigt!';

  @override
  String todoLeft(String num) {
    return '$num offen';
  }

  @override
  String get todoTeamwork => 'Hier ist nichts mehr offen. Tolles Team 💜';

  @override
  String get todoJustYours => 'Nur deine Aufgaben';

  @override
  String get todoTogether => 'Hakt sie gemeinsam ab';

  @override
  String get todoNoneYou => 'Für dich ist nichts offen!';

  @override
  String get todoNone => 'Nichts offen!';

  @override
  String get todoNoneBody =>
      'Füg eine Aufgabe für dich, den anderen oder euch beide hinzu.';

  @override
  String get todoBoth => 'Beide';

  @override
  String get todoFirst => 'Füg deine erste Aufgabe hinzu';

  @override
  String get commonAllDoneHere => 'Hier ist alles erledigt';

  @override
  String get todoTicked => 'Alles auf dieser Liste ist abgehakt';

  @override
  String todoDoneCount(String num) {
    return 'Erledigt ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Überfällig · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Erledigt von $name';
  }

  @override
  String get todoMarkUndone => 'Als offen markieren';

  @override
  String get todoMarkDone => 'Als erledigt markieren';

  @override
  String get todoAdd => 'Aufgabe hinzufügen';

  @override
  String get todoWeekend => 'Dieses Wochenende';

  @override
  String get todoWhat => 'Was ist zu tun?';

  @override
  String get todoList => 'Liste';

  @override
  String get todoWho => 'Wer macht es?';

  @override
  String get commonWhen => 'Bis wann?';

  @override
  String get todoNoDate => 'Ohne Datum';

  @override
  String get todoAddTask => 'Aufgabe hinzufügen';

  @override
  String get todoDeleteTask => 'Aufgabe löschen';

  @override
  String get wishTitle => 'Wunschliste';

  @override
  String get wishTogether => 'Zusammen';

  @override
  String get wishGifts => 'Geschenke';

  @override
  String get wishIdeas => 'Ideen zum Ausprobieren';

  @override
  String get wishNothing => 'Hier ist noch nichts';

  @override
  String get wishAddBelow => 'Füg unten mit dem Button etwas hinzu';

  @override
  String get wishAllDone => 'Ihr habt alles auf dieser Liste zusammen gemacht';

  @override
  String wishTheirs(String name) {
    return 'Wünsche von $name';
  }

  @override
  String get wishHint => 'Verrate, dass es diese Liste gibt 😉';

  @override
  String get wishYours => 'Deine Wünsche';

  @override
  String get wishAddLove => 'Füg etwas hinzu, worüber du dich freuen würdest';

  @override
  String wishOnlyYou(String name) {
    return 'Nur du kannst sie ändern. $name sieht die Liste.';
  }

  @override
  String get wishDreamsDone => 'Alle Träume erfüllt!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Ideen zum Ausprobieren',
      one: '1 Idee zum Ausprobieren',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Sucht euch eine aus und macht sie wahr 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'Schon $num zusammen gemacht $emoji';
  }

  @override
  String get wishSecretTitle => 'Geheime Geschenkeliste 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name kann Geschenke heimlich markieren: „Hab ich“. Du siehst nie, welche.';
  }

  @override
  String get wishDream => 'Träumt von gemeinsamen Plänen';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Restaurants, Orte, Ideen für Treffen, Erlebnisse. Schreibt sie auf und hakt sie zusammen ab.',
      'other': 'Restaurants, Orte, Date-Ideen, Erlebnisse. Schreibt sie auf und hakt sie zusammen ab.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Wunsch hinzufügen';

  @override
  String get wishOrStart => 'Oder fang damit an…';

  @override
  String wishDoneTogether(String num) {
    return 'Zusammen gemacht ($num)';
  }

  @override
  String get wishClaimed => 'Das schenkst du 🤫';

  @override
  String get wishClaim => 'Hab ich';

  @override
  String get wishGot => 'Bekommen 🎉';

  @override
  String get wishDone => 'Erledigt ✓';

  @override
  String get wishIGot => 'Hab ich bekommen';

  @override
  String get wishWeDid => 'Haben wir gemacht!';

  @override
  String get commonOpenLink => 'Link öffnen';

  @override
  String get wishAddGift => 'Geschenkwunsch hinzufügen';

  @override
  String get wishDeleteTitle => 'Diesen Wunsch löschen?';

  @override
  String get commonRemovedBoth => 'Er wird für euch beide entfernt.';

  @override
  String get wishNewGift => 'Neuer Geschenkwunsch';

  @override
  String get wishNew => 'Neuer Wunsch';

  @override
  String get wishGiftIdea => 'Geschenkidee';

  @override
  String get wishEdit => 'Wunsch bearbeiten';

  @override
  String get wishKind => 'Was für einer?';

  @override
  String get wishGiftForMe => 'Ein Geschenk für mich';

  @override
  String get wishOnlyYouTitle => 'Nur du kannst ihn ändern';

  @override
  String wishCanSay(String name) {
    return '$name kann heimlich „Hab ich“ sagen.';
  }

  @override
  String get wishWhatGift => 'Worüber würdest du dich freuen?';

  @override
  String get wishWhichRestaurant => 'Welches Restaurant?';

  @override
  String get wishWhereTo => 'Wohin?';

  @override
  String get wishWhatIsIt => 'Was ist es?';

  @override
  String get wishNotes => 'Notizen (Größe, Farbe, warum…)';

  @override
  String get wishLink => 'Link (optional)';

  @override
  String get wishPrice => 'Preis (optional)';

  @override
  String get wishAddTo => 'Zur Wunschliste hinzufügen';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Was für ein Treffen?',
      'other': 'Was für ein Date?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Such dir eine Idee aus oder denk dir eine aus';

  @override
  String get dateGoalHangout => 'Euer Ziel für Treffen';

  @override
  String get dateGoalDate => 'Euer Ziel für Dates';

  @override
  String get dateOftenHangout => 'Wie oft wollt ihr euch treffen?';

  @override
  String get dateOftenDate => 'Wie oft wollt ihr einen Date-Abend?';

  @override
  String get datePerWeek => 'Pro Woche';

  @override
  String get datePerMonth => 'Pro Monat';

  @override
  String get dateFewer => 'Weniger';

  @override
  String get dateMore => 'Mehr';

  @override
  String get dateSaveGoal => 'Ziel speichern';

  @override
  String get dateRemoveGoal => 'Ziel entfernen';

  @override
  String get dateHangouts => 'Treffen';

  @override
  String get dateNight => 'Date-Abend';

  @override
  String get dateThisMonth => 'diesen Monat';

  @override
  String get dateHangoutsIn => 'Treffen';

  @override
  String get dateDatesIn => 'Dates';

  @override
  String get dateSoFar => 'Dates bisher';

  @override
  String get dateAvg => 'im Schnitt';

  @override
  String get dateHow => 'Wie war’s?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Bewertet euer Treffen, nur für euch zwei',
      'other': 'Bewertet euer Date, nur für euch zwei',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Kalender';

  @override
  String get dateOurHangouts => 'Unsere Treffen';

  @override
  String get dateOurDates => 'Unsere Dates';

  @override
  String get datePlanHangout => 'Treffen planen';

  @override
  String get datePlanDate => 'Date planen';

  @override
  String get dateSetHangout => 'Ziel für Treffen festlegen';

  @override
  String get dateSetDate => 'Ziel für Dates festlegen';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Zum Beispiel ein Treffen pro Woche. Wir behalten es gemeinsam im Blick.',
      'other': 'Zum Beispiel ein Date pro Woche. Wir behalten es gemeinsam im Blick.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Ziel festlegen';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Monatsziel geschafft! $emoji',
      'other': 'Wochenziel geschafft! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'diesen Monat noch $n geplant',
      'other': 'diese Woche noch $n geplant',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'diesen Monat noch $n',
      'other': 'diese Woche noch $n',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n Monate am Stück',
      'other': '🔥 $n Wochen am Stück',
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
      other: '$countString Treffen im Monat',
      one: '1 Treffen im Monat',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Treffen pro Woche',
      one: '1 Treffen pro Woche',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Dates im Monat',
      one: '1 Date im Monat',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Dates pro Woche',
      one: '1 Date pro Woche',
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
      other: '$countString Herzen',
      one: '1 Herz',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Klingt wunderbar $emoji';
  }

  @override
  String get dateNoted => 'Danke! Gemerkt fürs nächste Mal';

  @override
  String get dateNoneHangout => 'Kein Treffen geplant';

  @override
  String get dateNoneDate => 'Kein Date geplant';

  @override
  String get datePutIn =>
      'Such dir eine Idee aus und trag sie in den Kalender ein 💫';

  @override
  String get dateFromWish => 'Von eurer Wunschliste';

  @override
  String get dateIdeas => 'Ideen';

  @override
  String get dateOwn => 'Eigene Idee';

  @override
  String get surTitle => 'Überrasch mich';

  @override
  String surFor(String name) {
    return '$name überraschen';
  }

  @override
  String get surForYou => 'Für dich';

  @override
  String get surUnwrapped => 'Ausgepackt';

  @override
  String get surSent => 'Von dir gesendet';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name hat sie ausgepackt $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Angekommen am $date';
  }

  @override
  String surArrives(String when) {
    return 'Kommt als Überraschung $when';
  }

  @override
  String get surCallOffTitle => 'Überraschung abbrechen?';

  @override
  String surCallOffBody(String name) {
    return 'Dann kommt sie nicht an. $name hat nie erfahren, dass sie unterwegs war.';
  }

  @override
  String get surCallOff => 'Abbrechen';

  @override
  String get surCalledOff => 'Abgebrochen';

  @override
  String surSentYou(String name) {
    return '$name hat dir eine Überraschung geschickt!';
  }

  @override
  String get surTap => 'Zum Auspacken tippen';

  @override
  String surFrom(String name, String emoji) {
    return 'Von $name $emoji';
  }

  @override
  String get surHeartBack => 'Ein Herz zurückschicken';

  @override
  String get surScheduled => 'Geplant 🤫 Das wird eine Überraschung';

  @override
  String get surSentToast => 'Überraschung gesendet 🎁';

  @override
  String surNoteFor(String name) {
    return 'Eine geheime Nachricht für $name…';
  }

  @override
  String get surPickPhoto => 'Foto wählen';

  @override
  String get surMessage => 'Nachricht hinzufügen (optional)';

  @override
  String get surCompliment => 'Eigenes Kompliment schreiben';

  @override
  String get surOrPick => 'Oder such dir eins aus';

  @override
  String get surNow => 'Sofort';

  @override
  String get surThem => 'Mach daraus eine Überraschung';

  @override
  String surRandom(String name) {
    return 'Sie kommt irgendwann in den nächsten 24 Stunden an. $name weiß nicht, wann.';
  }

  @override
  String surStraight(String name) {
    return '$name bekommt sie sofort.';
  }

  @override
  String get surSchedule => 'Überraschung planen';

  @override
  String get surSend => 'Überraschung senden';

  @override
  String get timeFriends => 'Unsere Freundschaftsgeschichte';

  @override
  String get timeLove => 'Unsere Liebesgeschichte';

  @override
  String get timeFriendsHint =>
      'Füg die Momente hinzu, die zählen: der Tag, an dem ihr euch getroffen habt, eure erste Reise, Abende, über die ihr noch lacht. Ihr könnt beide welche hinzufügen und ändern.';

  @override
  String get timeLoveHint =>
      'Füg die Momente hinzu, die zählen: euer erstes Gespräch, das erste Date, Reisen, der Tag, der alles verändert hat. Ihr könnt beide welche hinzufügen und ändern.';

  @override
  String get timeAdd => 'Moment hinzufügen';

  @override
  String get timeDelete => 'Diesen Moment löschen?';

  @override
  String get commonGoneBoth => 'Er verschwindet für euch beide.';

  @override
  String get timeEdit => 'Moment bearbeiten';

  @override
  String get timeNew => 'Neuer Moment';

  @override
  String get timeWhat => 'Was ist passiert?';

  @override
  String get timeStory => 'Die Geschichte (optional)';

  @override
  String get timeAddOurs => 'Zu unserer Geschichte hinzufügen';

  @override
  String get timeTapDate => 'Tippe, um das Datum zu ändern';

  @override
  String get togTitle => 'Zusammen';

  @override
  String get togQuestion => 'Frage des Tages';

  @override
  String get togNewEvery => 'Jeden Morgen eine neue Frage';

  @override
  String get togRevealedAnswers => 'Aufgedeckt — seht beide Antworten';

  @override
  String commonWaitingFor(String name) {
    return 'Warten auf $name';
  }

  @override
  String get togKnowMe => 'Wie gut kennst du mich?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Spiele warten auf dich',
      one: '1 Spiel wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Antworte über dich, $name rät';
  }

  @override
  String get togAdmirer => 'Heimlicher Fan';

  @override
  String togAdmirerBody(String name) {
    return 'Schick $name anonym eine Notiz oder ein Foto und verrate dich später';
  }

  @override
  String get togPast => 'Frühere Fragen';

  @override
  String get commonSeeAll => 'Alle ansehen';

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
      other: '$countString neue Nachrichten von $name',
      one: '1 neue Nachricht von $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Nachrichten, Fotos und Sprachnachrichten, nur ihr zwei';

  @override
  String get togNightRitual => 'Gute-Nacht-Ritual';

  @override
  String get togBothSaid => 'Ihr habt beide Gute Nacht gesagt 💫';

  @override
  String togSaidTurn(String name) {
    return '$name hat Gute Nacht gesagt. Du bist dran!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Gute-Nacht-Nachrichten, Highlights und eine Umarmung',
      'other': 'Gute-Nacht-Nachrichten, Highlights und ein Kuss',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 Gründe, warum ich dich liebe';

  @override
  String get reasonsSpecial => '100 Gründe, warum du besonders bist';

  @override
  String togNewReason(String name) {
    return 'Ein neuer Grund von $name wartet!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num von 100 von $name · jeden Tag öffnet sich einer';
  }

  @override
  String get togLetters => 'Briefe aus der Zukunft';

  @override
  String get togLetterOpened => 'Ein Brief hat sich gerade für dich geöffnet!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString versiegelte Briefe warten auf dich',
      one: '1 versiegelter Brief wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Schreib etwas, das $name später öffnet';
  }

  @override
  String get togToUnwrap => 'Eine Überraschung wartet aufs Auspacken!';

  @override
  String get togSurBody =>
      'Geheime Nachrichten, Fotos, Komplimente und Geschenke';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Erster Chat, erste Reise, jeder große Moment',
      'other': 'Erster Chat, erstes Date, jeder große Moment',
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
      other: '$countString Momente bisher',
      one: '1 Moment bisher',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Freundschaftsecke';

  @override
  String get shrineLove => 'Liebesecke';

  @override
  String togShrineBuilt(String name) {
    return '$name hat dir eine Ecke gebaut ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Ein kleiner Platz nur für $name';
  }

  @override
  String get alwaysTitle => 'Immer bei mir';

  @override
  String get togCalendar => 'Unser Kalender';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Treffen, Reisen, Geburtstage und Countdowns',
      'other': 'Dates, Reisen, Geburtstage und Countdowns',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'heute';

  @override
  String get lowTomorrow => 'morgen';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString Tagen',
      one: 'in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · diesen Monat schon $n',
      'other': '$goal · diese Woche schon $n',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Als Nächstes: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Plane ein Treffen mit $name, persönlich oder online',
      'other': 'Plane ein Date mit $name, persönlich oder online',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'Gemeinsame Listen für Haushalt, Reisen und Pläne';

  @override
  String togOpen(String num) {
    return '$num offen';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num offen · $num2 für dich';
  }

  @override
  String get insightsTitle => 'Unsere Statistik';

  @override
  String get togInsightsBody => 'Meilensteine, Stimmungen und wer was macht';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Geschenke, Restaurants, Reisen und Ideen für Treffen',
      'other': 'Geschenke, Restaurants, Reisen und Date-Ideen',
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
      other: '$countString Wünsche offen',
      one: '1 Wunsch offen',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Eure Pflanze';

  @override
  String togStreak(String num, String num2) {
    return '🔥 $num Tage am Stück · Rekord $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neue Nachrichten',
      one: '1 neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'Von $name';
  }

  @override
  String get togReadLetter => 'Brief lesen';

  @override
  String togLetterFrom(String name) {
    return 'Ein Brief von $name hat sich gerade geöffnet';
  }

  @override
  String get togUnwrap => 'Überraschung auspacken';

  @override
  String get togIsToday => 'Heute ist es so weit';

  @override
  String get togYourTurn => 'Du bist dran';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Spiele mit $name warten auf dich',
      one: '1 Spiel mit $name wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Frage des Tages beantworten';

  @override
  String get togNightBack => 'Gute Nacht zurücksagen';

  @override
  String togAlready(String name) {
    return '$name hat es schon gesagt';
  }

  @override
  String get togOpenReason => 'Den heutigen Grund öffnen';

  @override
  String togNewOne(String name) {
    return 'Ein neuer von $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Aufgaben für dich',
      one: '1 Aufgabe für dich',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Auf eurer gemeinsamen Liste';

  @override
  String togSayMiss(String name) {
    return 'Sag, wie sehr du $name vermisst';
  }

  @override
  String get togSecond => 'Dauert nur eine Sekunde';

  @override
  String get togForToday => 'Für heute';

  @override
  String get togPlay => 'Spielen';

  @override
  String get togLove => 'Liebe';

  @override
  String get togPlan => 'Pläne';

  @override
  String get togBothPick => 'Wählt beide, wie sehr, und deckt es zusammen auf';

  @override
  String get togWhoMore => 'Aufgedeckt — seht, wer mehr vermisst';

  @override
  String togWaitDots(String name) {
    return 'Warten auf $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name hat geantwortet. Du bist dran!';
  }

  @override
  String get togHowMiss => 'Wie sehr vermisst du mich?';

  @override
  String get togCollect => 'Hier sammeln sich die beantworteten Fragen.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tage am Stück',
      one: '1 Tag am Stück',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Serie starten';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rekord $best · noch $countString Joker',
      one: 'Rekord $best · noch 1 Joker',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Schickt heute beide etwas, um zu starten';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Ein Joker hat $days gerettet';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a und $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, mit Joker gerettet';
  }

  @override
  String plantStreak(String num) {
    return '🔥 $num Tage am Stück';
  }

  @override
  String get plantBest => 'Beste Serie';

  @override
  String get plantStage => 'Stufe';

  @override
  String get plantFreezes => 'Joker übrig';

  @override
  String get plantToday => 'Heute';

  @override
  String get plantYou => 'Du warst da';

  @override
  String plantThem(String name) {
    return '$name war da';
  }

  @override
  String get plantCounts =>
      'Etwas senden, ein Herzklopfer oder die Frage des Tages beantworten: Alles zählt. Ein Tag zählt, wenn ihr beide vor Mitternacht da wart.';

  @override
  String get plantFreezesTitle => 'Serien-Joker';

  @override
  String plantRefills(String date) {
    return 'Neue am $date';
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
          'Ihr habt $countString Joker pro Monat$extra. Verpasst ihr einen Tag, wird einer automatisch eingesetzt und eure Serie bleibt. Nicht genutzte Joker verfallen am Monatsende.',
      one:
          'Ihr habt 1 Joker pro Monat$extra. Verpasst ihr einen Tag, wird er automatisch eingesetzt und eure Serie bleibt. Nicht genutzte Joker verfallen am Monatsende.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 mit Plus)';

  @override
  String get plantGetMore => 'Mehr Joker mit Plus';

  @override
  String get plantMilestones => 'Meilensteine';

  @override
  String get commonYear1 => '1 Jahr';

  @override
  String plantYears(String num) {
    return '🌸 $num Jahre';
  }

  @override
  String get plantHow => 'Wie funktioniert die Pflanze?';

  @override
  String get plantThirsty =>
      'Eure Pflanze hat Durst. Seid heute beide da, um sie aufzuwecken 💧';

  @override
  String get plantBloomKeep =>
      'In voller Blüte 🌸 Macht zusammen weiter mit eurer Serie';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Blütejahr $year: noch $countString Tage 🌸',
      one: 'Blütejahr $year: noch 1 Tag 🌸',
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
      other: 'Noch $countString Tage bis zur nächsten Stufe: $stage',
      one: 'Noch 1 Tag bis zur nächsten Stufe: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'gestern';

  @override
  String plantEnded(String num, String day) {
    return 'Eure Serie von $num Tagen ist $day gerissen';
  }

  @override
  String get plantEndedBody =>
      'Es war kein Joker mehr da. Eure Pflanze behält ihre Größe und eure beste Serie ist gespeichert. Seid heute beide da, um sie aufzuwecken.';

  @override
  String plantCovered(String day) {
    return 'Ein Joker hat $day gerettet';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Nichts ist verloren: Eure Serie von $num Tagen ist sicher.';
  }

  @override
  String get plantTodayCounts => 'Heute zählt!';

  @override
  String plantComeBack(String num) {
    return 'Kommt morgen wieder, dann sind es $num Tage.';
  }

  @override
  String get plantBothNeed => 'Heute wart ihr beide noch nicht da.';

  @override
  String plantTheyIn(String name) {
    return '$name war da. Du bist dran!';
  }

  @override
  String plantYouIn(String name) {
    return 'Du warst da. Warten auf $name.';
  }

  @override
  String get plantRevive => 'Weckt eure Pflanze heute auf';

  @override
  String get plantStart => 'Startet eure Serie heute';

  @override
  String plantTimeLeft(String time) {
    return 'Heute noch $time';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num Std. $num2 Min.';
  }

  @override
  String plantM(String num) {
    return '$num Min.';
  }

  @override
  String plantRisky(String who) {
    return '$who Keine Joker mehr: Verpasst ihr heute, reißt die Serie.';
  }

  @override
  String plantSafe(String who) {
    return '$who Verpasst ihr heute, wird automatisch ein Joker eingesetzt.';
  }

  @override
  String get plantG1 => 'Seid jeden Tag da, beide';

  @override
  String plantG1b(String name) {
    return 'Schickt ein Foto, eine Notiz oder eine Sprachnachricht, tippt auf das Herz oder beantwortet die Frage des Tages. Ein Tag zählt, wenn du UND $name vor Mitternacht etwas davon gemacht habt.';
  }

  @override
  String get plantG2 => 'Eure Serie wächst um einen Tag';

  @override
  String get plantG2b =>
      'Mehr am selben Tag bringt nichts extra. Ein gemeinsamer Tag = +1.';

  @override
  String get plantG3 => 'Die Pflanze wächst bei jedem Meilenstein';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 und 100 Tage, dann volle Blüte nach 1 Jahr (365 Tage). Sie schrumpft nie.';

  @override
  String get plantG4 => 'Eine Erinnerung um 20 Uhr';

  @override
  String get plantG4b =>
      'Wenn eure Serie läuft und jemand noch nicht da war, stupsen wir sanft an.';

  @override
  String get plantG5 => 'Einen Tag verpasst? Ein Joker rettet euch';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Ein Joker wird automatisch eingesetzt und eure Serie bleibt (sie wächst an dem Tag nur nicht). Ihr habt 3 Joker pro Monat. Am 1. gibt es neue, alte verfallen.',
      'other': 'Ein Joker wird automatisch eingesetzt und eure Serie bleibt (sie wächst an dem Tag nur nicht). Ihr habt 1 Joker (3 mit Plus) pro Monat. Am 1. gibt es neue, alte verfallen.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Keine Joker mehr? Die Pflanze hat Durst';

  @override
  String get plantG6b =>
      'Die Serie fällt auf 0 und die Pflanze welkt. Sie stirbt nie, behält ihre Größe, und eure beste Serie ist gespeichert. Seid am nächsten Tag zusammen da, um sie aufzuwecken. Sie wächst weiter, wenn eure neue Serie den nächsten Meilenstein erreicht.';

  @override
  String get plantG7 => 'Nach einem Jahr: Blütejahre';

  @override
  String get plantG7b =>
      'Nach 365 Tagen steht die Pflanze in voller Blüte. Macht weiter, und jedes weitere Jahr zusammen bringt ein Blütejahr: 2 Jahre nach 730 Tagen, 3 Jahre nach 1.095 Tagen und so weiter. Ihr bekommt jedes Mal eine Mitteilung.';

  @override
  String get plantHowTitle => 'So funktioniert eure Pflanze';

  @override
  String get plantHowBody => 'Ihr lasst sie zusammen wachsen, Tag für Tag.';

  @override
  String get commonGotIt => 'Verstanden';

  @override
  String plantThirstyStage(String stage) {
    return '💧 $stage (durstig)';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Volle Blüte · Jahr $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Stufe $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Geraten: $guess';
  }

  @override
  String get gameAnswer5 => 'Beantworte 5 Fragen über dich';

  @override
  String gameSwap(String name) {
    return '$name versucht, deine Antworten zu erraten. Dann wird getauscht!';
  }

  @override
  String get gameStart => 'Spiel starten';

  @override
  String get gameMine => 'Meine Fragen';

  @override
  String get gameWriteOwn => 'Schreib eigene';

  @override
  String gameWritten(String num) {
    return '$num geschrieben';
  }

  @override
  String get gameSchedule => 'Zeitplan';

  @override
  String get gameNone => 'Noch keine Spiele.';

  @override
  String get gameAboutYou => 'Über dich';

  @override
  String gameAbout(String name) {
    return 'Über $name';
  }

  @override
  String get gameYourTurn => 'Du bist dran';

  @override
  String get gameScores => 'Eure Punkte';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Spiele',
      one: '1 Spiel',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num ohne Fehler';
  }

  @override
  String gameYouKnow(String name) {
    return 'Du kennst $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name kennt dich';
  }

  @override
  String get gameSAnswer => 'Antworte über dich';

  @override
  String gameSWaitAnswer(String name) {
    return 'Warten auf die Antworten von $name';
  }

  @override
  String gameSGuess(String name) {
    return 'Errate die Antworten von $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$name muss noch raten';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Punkte $num/$total';
  }

  @override
  String get gameSExpired => 'Abgelaufen · 2 Tage lang hat niemand gespielt';

  @override
  String get gameSYou => 'Du hast es abgebrochen';

  @override
  String gameSThey(String name) {
    return '$name hat es abgebrochen';
  }

  @override
  String get commonOff => 'Aus';

  @override
  String get commonSoon => 'Bald';

  @override
  String get commonTomorrow => 'Morgen';

  @override
  String gameNext(String when) {
    return 'Nächstes: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Nächstes: $when · über dich';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Nächstes: $when · über $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Wie gut kennst du mich? Ich habe $num/$total über $name richtig. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Wie gut kennst du mich? $name hat $num/$total über mich richtig. $verdict';
  }

  @override
  String get gameSent => 'In den Chat gesendet';

  @override
  String get gameCancelTitle => 'Dieses Spiel abbrechen?';

  @override
  String get gameCancelBody =>
      'Niemand bekommt Punkte. Du kannst jederzeit ein neues starten.';

  @override
  String get gameCancel => 'Spiel abbrechen';

  @override
  String get gameKeep => 'Weiterspielen';

  @override
  String get gameNotFound => 'Spiel nicht gefunden';

  @override
  String get gameNotFoundBody =>
      'Es stammt vielleicht aus einer früheren Verbindung.';

  @override
  String get gameExpired => 'Dieses Spiel ist abgelaufen';

  @override
  String get gameCancelled => 'Spiel abgebrochen';

  @override
  String get commonSending => 'Wird gesendet…';

  @override
  String get gameGuessesSent => 'Tipps gesendet';

  @override
  String get gameGetting => 'Punkte werden gezählt…';

  @override
  String get gameAllAnswered => 'Alles beantwortet';

  @override
  String get gameSendThem =>
      'Schick sie ab, oder geh zurück, um die letzte zu ändern.';

  @override
  String get gameSendMine => 'Antworten senden';

  @override
  String get gameChangeLast => 'Letzte Antwort ändern';

  @override
  String gameAsked(String name) {
    return '$name fragt dich ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'Was würde $name sagen?';
  }

  @override
  String get gamePrev => 'Vorige Frage';

  @override
  String gameLeaveGuess(String name) {
    return 'Du kannst gehen, das Spiel bleibt offen. Wir sagen dir Bescheid, wenn $name geraten hat.';
  }

  @override
  String get gameLeaveTurn =>
      'Du kannst gehen, das Spiel bleibt offen. Wir sagen dir Bescheid, wenn du raten darfst.';

  @override
  String get gameLeave => 'Erst mal gehen';

  @override
  String gameV1(String emoji) {
    return 'Seelenverwandt! $emoji';
  }

  @override
  String get gameV2 => 'Fast perfekt ✨';

  @override
  String get gameV3 => 'Ganz schön nah 😊';

  @override
  String get gameV4 => 'Da geht noch was 😅';

  @override
  String get gameV5 => 'Zeit für ein richtiges Gespräch 🙈';

  @override
  String get gameYouScored => 'Deine Punkte';

  @override
  String gameTheyScored(String name) {
    return 'Punkte von $name';
  }

  @override
  String get gameAnswers => 'Die Antworten';

  @override
  String get gameShare => 'Ergebnis teilen';

  @override
  String gameShareText(String link) {
    return 'Wie gut kennen wir uns? Wir haben auf Duosy gespielt, einer App für Paare und beste Freunde. Probier es mit deinem Lieblingsmenschen: $link';
  }

  @override
  String get gameToChat => 'In den Chat senden';

  @override
  String get gameAgain => 'Noch mal — jetzt antwortest du';

  @override
  String get gsWhich => 'Welche Fragen?';

  @override
  String get gsGuesses => 'Dein Lieblingsmensch errät deine Antworten.';

  @override
  String get gs5of100 => '5 von unseren 100 Fragen, jedes Mal neue';

  @override
  String get gsWriteFirst => 'Schreib zuerst eigene Fragen';

  @override
  String get gsUpTo5 => 'Wähle bis zu 5 eigene. Den Rest ergänzen wir';

  @override
  String get gs2plus3 => '2 eigene + 3 von uns';

  @override
  String get gsWriteOne => 'Schreib zuerst eine eigene';

  @override
  String gsPickUpTo(String num) {
    return 'Wähle bis zu $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num gewählt · $num2 von uns, damit es 5 sind';
  }

  @override
  String get gsPicked5 => '5 gewählt · alles deine';

  @override
  String get gsPickOne => 'Wähle mindestens eine';

  @override
  String get gsStart => 'Spiel starten';

  @override
  String get gsNew => 'Neue Frage';

  @override
  String get gsAskSelf => 'Frage über dich';

  @override
  String gsAskSelfBody(String name) {
    return 'Schreib Fragen, deren Antwort nur du kennst. $name errät sie im Spiel.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Nur du kannst sie sehen. $name sieht sie erst im Spiel.';
  }

  @override
  String get gsTapTrue => 'Tipp jetzt auf die Antwort, die für dich stimmt';

  @override
  String get gsWriteQ => 'Schreib die Frage';

  @override
  String get gsFillAll => 'Füll jede Auswahl aus';

  @override
  String get gsTapAnswer => 'Tipp auf die Antwort, die für dich stimmt';

  @override
  String get gsDelete => 'Diese Frage löschen?';

  @override
  String get gsDeleteBody => 'Sie kommt dann in keinem Spiel mehr vor.';

  @override
  String get gsEdit => 'Frage bearbeiten';

  @override
  String get gsIdea => 'Brauchst du eine Idee? Tipp auf eine';

  @override
  String get gsQuestion => 'Frage';

  @override
  String get gsOptions => 'Auswahl · tipp auf die, die für dich stimmt';

  @override
  String gsHasToGuess(String name) {
    return '$name muss sie erraten.';
  }

  @override
  String get gsAddOption => 'Auswahl hinzufügen';

  @override
  String get gsAdd => 'Frage hinzufügen';

  @override
  String get gsPickDay => 'Wähle mindestens einen Tag';

  @override
  String gsWillArrive(String days, String time) {
    return 'Spiele kommen $days um $time';
  }

  @override
  String get gsOff => 'Zeitplan ausgeschaltet';

  @override
  String get gsTitle => 'Zeitplan für Spiele';

  @override
  String get gsAuto => 'Spiele automatisch schicken';

  @override
  String gsTurns(String name) {
    return 'Abwechselnd: erst über dich, dann über $name.';
  }

  @override
  String get gsDays => 'Tage';

  @override
  String get gsEveryDay => 'Jeden Tag';

  @override
  String get gsTime => 'Uhrzeit';

  @override
  String get commonChange => 'Ändern';

  @override
  String get gsQuestions => 'Fragen';

  @override
  String get gs5short => '5 von unseren 100 Fragen';

  @override
  String get gsEach => 'Eure eigenen Fragen (unsere, wenn keine da sind)';

  @override
  String get gs2their => '2 eigene + 3 von uns';

  @override
  String get gsWaits => 'Ein neues Spiel wartet, bis das letzte fertig ist.';

  @override
  String get gsMyAnswer => 'Das ist meine Antwort';

  @override
  String gsOption(String num) {
    return 'Auswahl $num';
  }

  @override
  String get gsRemoveOption => 'Auswahl entfernen';

  @override
  String get missTitle => 'Vermiss-o-Meter';

  @override
  String get missPast => 'Frühere Tage';

  @override
  String missHow(String name) {
    return 'Wie sehr vermisst du $name heute?';
  }

  @override
  String missAlready(String name) {
    return '$name hat schon geantwortet 👀 Du bist dran!';
  }

  @override
  String missSecret(String name) {
    return 'Deine Antwort bleibt geheim, bis $name auch antwortet';
  }

  @override
  String get missLock => 'Antwort festlegen';

  @override
  String missLocked(String num, String emoji) {
    return 'Festgelegt: $num % $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'Warten auf die Antwort von $name. Ihr seht die Ergebnisse gleichzeitig.';
  }

  @override
  String missSync(String emoji) {
    return 'Genau gleich $emoji Ihr vermisst euch gleich viel.';
  }

  @override
  String missWin(String name) {
    return 'Du gewinnst diese Runde — du vermisst $name noch mehr 🥺';
  }

  @override
  String missTheyMore(String name) {
    return '$name vermisst dich heute noch mehr 🥺';
  }

  @override
  String get missIn => 'Die Ergebnisse sind da!';

  @override
  String get missTomorrow => 'Komm morgen für eine neue Runde wieder';

  @override
  String missPillYou(String num, String emoji) {
    return 'Du $num % $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num % $emoji';
  }

  @override
  String qYear(String num) {
    return 'Jahr $num';
  }

  @override
  String qDay(String num) {
    return 'Tag $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Tag $num von $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Jahr $num · Tag $num2 von $total';
  }

  @override
  String qCount(String num) {
    return '$num Fragen';
  }

  @override
  String get qUpdated => 'Antwort aktualisiert';

  @override
  String qShare(String emoji, String link) {
    return 'Unsere Frage des Tages auf Duosy $emoji\nEine App für Paare und beste Freunde: jeden Tag eine neue Frage, und ihr seht die Antwort des anderen erst, wenn ihr beide geantwortet habt. Probier es mit deinem Lieblingsmenschen: $link';
  }

  @override
  String get qChangePack => 'Fragenpaket wechseln';

  @override
  String get qStillOpen => 'NOCH OFFEN VON GESTERN';

  @override
  String get qOfDay => 'FRAGE DES TAGES';

  @override
  String qEarlier(String name) {
    return '$name hat hier schon geantwortet — antworte, um es zu sehen';
  }

  @override
  String qAnswered(String name) {
    return '$name hat geantwortet. Jetzt du!';
  }

  @override
  String get qHint =>
      'Deine Antwort… wird erst aufgedeckt, wenn ihr beide geantwortet habt';

  @override
  String get qUpdate => 'Antwort aktualisieren';

  @override
  String get qEditMine => 'Antwort bearbeiten';

  @override
  String qNudge(String name) {
    return '$name anstupsen';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$name wurde angestupst $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Reaktion gesendet $emoji';
  }

  @override
  String get qShareCard => 'Diese Karte teilen';

  @override
  String get qStayOpen => 'Unbeantwortete Fragen bleiben ein paar Tage offen.';

  @override
  String get qArrives => 'Jeden Morgen kommt eine neue Frage.';

  @override
  String qReact(String emoji) {
    return 'Mit $emoji reagieren';
  }

  @override
  String get qNoPast => 'Keine früheren Fragen';

  @override
  String get qNoPastBody =>
      'Antwortet jeden Tag zusammen und baut eure Sammlung auf.';

  @override
  String get q18 => 'Bist du mindestens 18?';

  @override
  String get q18Body => 'Das Paket Pikant enthält Fragen für Erwachsene.';

  @override
  String get q18Ok => 'Ich bin mindestens 18';

  @override
  String qConfirmToo(String name) {
    return '$name muss auch bestätigen';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack ist nur für Erwachsene, deshalb bestätigt ihr beide, dass ihr mindestens 18 seid. Wir bitten $name, es auch auszuwählen.';
  }

  @override
  String qAsk(String name) {
    return '$name fragen';
  }

  @override
  String qAskedNow(String name) {
    return '$name gefragt 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name hat bestätigt. Wähle $pack noch einmal.';
  }

  @override
  String qNight(String name) {
    return 'Bei $name ist gerade Nacht. Versuch es, wenn dort Morgen ist.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Du hast $name heute schon gefragt.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack beginnt mit eurer nächsten Frage';
  }

  @override
  String qPackOn(String pack) {
    return 'Paket $pack gewählt';
  }

  @override
  String get qPacks => 'Fragenpakete';

  @override
  String get qPacksBody => 'Die Art Fragen, die ihr beide bekommt';

  @override
  String get gnTitle => 'Gute Nacht';

  @override
  String get gnSweet => 'Träumt schön, ihr zwei 💫';

  @override
  String get gnTime => 'Zeit, Gute Nacht zu sagen';

  @override
  String get gnBoth => 'Ihr habt euch heute Gute Nacht gesagt.';

  @override
  String gnShare(String name) {
    return 'Teile das Beste an deinem Tag mit $name.';
  }

  @override
  String get gnEarly =>
      'Das Ritual ist für den Abend, aber du kannst auch früher Gute Nacht sagen.';

  @override
  String gnNotYet(String name) {
    return '$name hat noch nicht Gute Nacht gesagt';
  }

  @override
  String gnWaiting(String name) {
    return 'Warten auf das Gute Nacht von $name…';
  }

  @override
  String get gnPast => 'Frühere Abende';

  @override
  String get gnP1 => 'Träum schön 💤';

  @override
  String get gnP2 => 'Gute Nacht, du 🌙';

  @override
  String get gnP3 => 'Gute Nacht, ich liebe dich 🌙';

  @override
  String get gnP4 => 'Ich freu mich auf morgen ✨';

  @override
  String get gnP5 => 'Schlaf gut 🧸';

  @override
  String get gnMic =>
      'Erlaube das Mikrofon, um eine Sprachnachricht aufzunehmen';

  @override
  String get gnNoRecord => 'Die Aufnahme ließ sich nicht starten';

  @override
  String get gnSent => 'Gute Nacht gesendet 🌙';

  @override
  String get gnYours => 'Dein Gute Nacht';

  @override
  String gnFor(String name) {
    return 'Gute-Nacht-Nachricht für $name';
  }

  @override
  String get gnBest => 'Mein schönster Moment heute';

  @override
  String get gnSmile => 'Etwas, das dich heute zum Lächeln gebracht hat';

  @override
  String get gnRemoveVoice => 'Sprachnachricht entfernen';

  @override
  String get gnVoice => 'Sprachnachricht';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Mit Umarmung $emoji',
      'other': 'Mit Kuss $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Gute-Nacht-Umarmung dazu',
      'other': 'Gute-Nacht-Kuss dazu',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Gute Nacht sagen';

  @override
  String get gnBestMoment => '✨ Schönster Moment';

  @override
  String get rsByYou => 'Von dir geschrieben';

  @override
  String get rsNone => 'Noch keine Gründe';

  @override
  String rsNoneBody(String name) {
    return 'Wenn $name Gründe für dich schreibt, öffnet sich hier jeden Tag einer.';
  }

  @override
  String get rsSoFar => 'Deine Gründe bisher';

  @override
  String rsOf(String num, String total) {
    return '$num von $total Gründen';
  }

  @override
  String rsMore(String name) {
    return '$name hat noch welche zu schreiben ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num warten · nächster $when';
  }

  @override
  String rsHere(String num) {
    return 'Grund Nr. $num ist da!';
  }

  @override
  String get rsTap => 'Zum Öffnen tippen';

  @override
  String get rsI1 => 'Die Art, wie du…';

  @override
  String get rsI2 => 'Du bist immer…';

  @override
  String get rsI3 => 'Ich liebe es, wenn du…';

  @override
  String get rsI4 => 'Mit dir fühle ich mich…';

  @override
  String get rsI5 => 'Niemand sonst kann…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when für $name $emoji';
  }

  @override
  String get rsFirst => 'Schreib deinen ersten Grund';

  @override
  String rsFirstBody(String name) {
    return 'Schreib so viele, wie du willst, bis zu 100. $name bekommt jeden Morgen einen.';
  }

  @override
  String get rsAdd => 'Grund hinzufügen';

  @override
  String get rsDelete => 'Diesen Grund löschen?';

  @override
  String rsDeleteBody(String name) {
    return '$name bekommt ihn dann nicht.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num von $total geschrieben · $num2 von $name gelesen';
  }

  @override
  String rsRead(String name) {
    return 'Von $name gelesen ✓';
  }

  @override
  String get rsDelivered => 'Zugestellt, noch nicht gelesen';

  @override
  String rsNumber(String num) {
    return 'Grund Nr. $num';
  }

  @override
  String get rsWhy => 'Was macht diesen Menschen so besonders?';

  @override
  String get rsAddBtn => 'Grund hinzufügen';

  @override
  String shFor(String name) {
    return 'Für $name';
  }

  @override
  String shMade(String name) {
    return 'Für dich gemacht von $name';
  }

  @override
  String shBestie(String name) {
    return 'Für $name, Besties für immer';
  }

  @override
  String shWithLove(String name) {
    return 'Für $name, in Liebe';
  }

  @override
  String shNotBuilt(String name) {
    return '$name hat dir noch keine Ecke gebaut';
  }

  @override
  String get shBuildHint =>
      'Bau erst selbst eine. Vielleicht kommt der Wink an 😉';

  @override
  String get shBuild => 'Eine Ecke bauen';

  @override
  String get shFavTitle => 'Etwas Liebstes';

  @override
  String get shFavSub => 'Worum geht’s?';

  @override
  String shFav(String thing) {
    return 'Das magst du am liebsten: $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'Das gefällt deinem Lieblingsmenschen: $thing';
  }

  @override
  String get shWriteHere => 'Hier schreiben';

  @override
  String get shMessage => 'Eine Nachricht an deinen Lieblingsmenschen';

  @override
  String get shHeart => 'Etwas von Herzen';

  @override
  String get shName => 'Gib deiner Ecke einen Namen';

  @override
  String get shRemovePhoto => 'Dieses Foto entfernen?';

  @override
  String get shLeaves => 'Es verschwindet aus der Ecke.';

  @override
  String get commonRemove => 'Entfernen';

  @override
  String get commonPhotos => 'Fotos';

  @override
  String shAddUpTo(String num) {
    return 'Füg bis zu $num Fotos von deinem Lieblingsmenschen hinzu';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num von $total Fotos';
  }

  @override
  String get shFavs => 'Lieblingsdinge';

  @override
  String get shFavsBody => 'Lieblingslied, Lieblingsessen, Lieblingsort…';

  @override
  String get shMessages => 'Nachrichten';

  @override
  String get shMessagesBody =>
      'Lass kleine Nachrichten da, die man jederzeit lesen kann';

  @override
  String get shMemories => 'Gemeinsame Erinnerungen';

  @override
  String get shMemoriesBody => 'Pinnt eure schönsten Erinnerungen an';

  @override
  String get shLongPress =>
      'Halte etwas gedrückt, um es zu entfernen. Dein Lieblingsmensch sieht diese Ecke im Tab „Von dir“.';

  @override
  String get shNoPhotos => 'Noch keine Fotos';

  @override
  String get shNoMessages => 'Noch keine Nachrichten';

  @override
  String get shNoPinned => 'Keine Erinnerungen angepinnt';

  @override
  String get commonRename => 'Umbenennen';

  @override
  String shTheme(String name) {
    return 'Design $name';
  }

  @override
  String get shPin => 'Erinnerung anpinnen';

  @override
  String get shPinBody => 'Wähle etwas, das ihr euch geschickt habt';

  @override
  String get shNoMemories => 'Noch keine Erinnerungen';

  @override
  String get inOnDuosy => 'auf Duosy';

  @override
  String get inTogether => 'zusammen';

  @override
  String get inFriendship => 'Freundschaft';

  @override
  String get tallyTogether => 'zusammen';

  @override
  String get tallyFriends => 'Freundschaft';

  @override
  String get inWeeks => 'Eure gemeinsame Zeit, Woche für Woche';

  @override
  String get inWho => 'Wer macht was';

  @override
  String get inMood => 'Stimmung, letzte 2 Wochen';

  @override
  String get inNumbers => 'In Zahlen';

  @override
  String get inMoments => 'Besondere Momente';

  @override
  String inStreak(String num, String num2) {
    return '$num Tage am Stück · Rekord $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Herzklopfer',
      one: '1 Herzklopfer',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Liebes-Herzklopfer',
      one: '1 Liebes-Herzklopfer',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Auf Duosy verbunden';

  @override
  String get inFirstPhoto => 'Erstes Foto';

  @override
  String get inSendOne => 'Schick eins!';

  @override
  String get in7 => '7 Tage am Stück';

  @override
  String get in30 => '30 Tage am Stück';

  @override
  String get in100 => '100 Tage am Stück';

  @override
  String get inYear => 'Ein ganzes Jahr';

  @override
  String get inBloom => 'Volle Blüte!';

  @override
  String get in100Mem => '100 gemeinsame Erinnerungen';

  @override
  String get inFirstHang => 'Erstes Treffen geplant und erlebt';

  @override
  String get inFirstDate => 'Erstes Date geplant und erlebt';

  @override
  String get inPlanOne => 'Eins planen';

  @override
  String get inFirstLetter => 'Erster Brief geöffnet';

  @override
  String get inWriteOne => 'Einen schreiben';

  @override
  String get in25 => '25 Gründe aufgedeckt';

  @override
  String get in50 => '50 Fragen des Tages';

  @override
  String inReached(String num, String total) {
    return '$num von $total geschafft';
  }

  @override
  String get inOffline =>
      'Dafür braucht es Internet. Prüfe deine Verbindung und tippe, um es noch mal zu versuchen.';

  @override
  String get inCounting => 'Wird gezählt';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Dinge in 8 Wochen geteilt',
      one: '1 Sache in 8 Wochen geteilt',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Fotos, Notizen, Nachrichten, Briefe, Gute-Nacht-Grüße und erledigte Aufgaben',
      'other': 'Fotos, Notizen, Nachrichten, Liebesbriefe, Gute-Nacht-Grüße und erledigte Aufgaben',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Fotos & Notizen';

  @override
  String get inW2 => 'Nachrichten';

  @override
  String get inW3 => 'Gründe, Briefe & Überraschungen';

  @override
  String get inW4 => 'Gute-Nacht-Grüße';

  @override
  String get inW5 => 'Erledigte Aufgaben';

  @override
  String get inWNone =>
      'Fangt an zu teilen, dann seht ihr hier, wer was macht.';

  @override
  String get inMoodNone =>
      'Wählt jeden Tag eure Stimmung, dann seht ihr hier das Muster 😊';

  @override
  String inCommonYou(String mood) {
    return 'Deine häufigste Stimmung: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'Häufigste Stimmung von $name: $mood';
  }

  @override
  String get inN1 => 'Fotos, Notizen & Zeichnungen';

  @override
  String get inN2 => 'Herzklopfer';

  @override
  String get inN3 => 'Liebes-Herzklopfer';

  @override
  String get inN4 => 'Fragen zusammen beantwortet';

  @override
  String get inN5 => 'Spielpunkte im Schnitt';

  @override
  String inN6(String name) {
    return 'Vermiss-o-Meter (du · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · im Schnitt $avg ❤️';
  }

  @override
  String get inN7 => 'Abende, an denen ihr beide Gute Nacht gesagt habt';

  @override
  String get inN8 => 'Gründe, Briefe & Überraschungen';

  @override
  String get inMomentsNone =>
      'Reagiert auf Fotos und füllt eure Geschichte mit Momenten, dann seht ihr sie hier.';

  @override
  String get clSpeaker => 'Lautsprecher';

  @override
  String get clPhone => 'Telefon';

  @override
  String get clHeadphones => 'Kopfhörer';

  @override
  String clBusy(String name) {
    return '$name ist woanders online';
  }

  @override
  String clLeft(String time) {
    return 'Heute noch $time';
  }

  @override
  String get clGoChat => 'Zum Chat (der Anruf läuft weiter)';

  @override
  String clOffline(String name) {
    return 'Das Handy von $name ist vielleicht offline';
  }

  @override
  String clMuted(String name) {
    return '$name ist stumm';
  }

  @override
  String get clWeakYou => 'Deine Verbindung ist schwach';

  @override
  String clWeak(String name) {
    return 'Die Verbindung von $name ist schwach';
  }

  @override
  String get clSettings => 'Einstellungen öffnen';

  @override
  String get clPath => 'Berechtigungen › Mikrofon › Zulassen';

  @override
  String get clUnmute => 'Einschalten';

  @override
  String get clMute => 'Stumm';

  @override
  String get clEnd => 'Auflegen';

  @override
  String get haOff =>
      'Mitteilungen für Duosy sind aus, deshalb können Anrufe nicht klingeln. Schalte sie ein, dann erscheinen Anrufe über allem.';

  @override
  String get haFull =>
      'Android braucht deine Erlaubnis, um einen Anruf über dem Bildschirm und auf dem Sperrbildschirm zu zeigen. Schalte „Vollbildbenachrichtigungen zulassen“ für Duosy ein.';

  @override
  String get haQuiet =>
      'Anrufe sind auf lautlos gestellt. Schalte unter „Eingehende Anrufe“ „Auf dem Display einblenden“ ein (oder stell auf Dringend).';

  @override
  String get haFloat =>
      'Auf diesem Handy dürfen neue Apps nur mit deiner Erlaubnis etwas einblenden. Schalte unter „Eingehende Anrufe“ „Schwebende Benachrichtigungen“ / „Banner“ (und Sperrbildschirm) ein, damit Anrufe über allem erscheinen.';

  @override
  String get haFine =>
      'Anrufe sollten schon über allem erscheinen. Wenn nicht, prüfe „Eingehende Anrufe“ in den Mitteilungseinstellungen von Duosy.';

  @override
  String get haTitle => 'Anrufe über allem zeigen';

  @override
  String get haHint =>
      'Öffne Einstellungen › Benachrichtigungen › Duosy › Eingehende Anrufe';

  @override
  String ocSemantics(String name, String status) {
    return 'Anruf mit $name, $status. Tippe, um zurückzukehren.';
  }

  @override
  String get ocTap => 'Zurück zum Anruf';

  @override
  String get pwCalls => '1 Stunde Anruf pro Tag';

  @override
  String get pwPhotos => 'Unbegrenzt Fotos, Notizen und Zeichnungen';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Alle Fragenpakete — tiefe Gespräche, Fernbeziehung, pikant',
      'other': 'Alle Fragenpakete — tiefe Gespräche, weit entfernt',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Unbegrenzt Countdowns';

  @override
  String get pwMemories => 'Alle eure Erinnerungen, für immer';

  @override
  String get pwThemes => 'Alle Widget-Designs und Sticker';

  @override
  String get pwFreezes => '3 Serien-Joker pro Monat';

  @override
  String get pwH1 => 'Hört euch jeden Tag';

  @override
  String get pwH2 => 'Haltet die Liebe am Laufen';

  @override
  String get pwH3 => 'Ein Countdown für alles';

  @override
  String get pwH4 => 'Behaltet jede Erinnerung';

  @override
  String get pwH5 => 'Alle Fragenpakete freischalten';

  @override
  String get pwH6 => 'Ein Widget, das zu dir passt';

  @override
  String pwWelcome(String name) {
    return 'Willkommen bei Duosy Plus ✨ — $name hat es jetzt auch';
  }

  @override
  String pwOne(String name) {
    return 'Ein Abo für dich und $name.';
  }

  @override
  String get pwYearly => 'Jährlich';

  @override
  String get pwPerYear => '/ Jahr';

  @override
  String pwNote(String price) {
    return '$price / Monat · 50 % sparen';
  }

  @override
  String get pwBest => 'Bestes Angebot';

  @override
  String get pwMonthly => 'Monatlich';

  @override
  String get pwPerMonth => '/ Monat';

  @override
  String get pwCancel => 'Jederzeit kündbar';

  @override
  String pwHave(String name, String emoji) {
    return 'Du und $name habt Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Abo verwalten';

  @override
  String get pwDemoTurnOff => 'Demo: Plus deaktivieren';

  @override
  String get pwSubscribe => 'Abonnieren';

  @override
  String pwPriceYear(String price) {
    return '$price/Jahr. Jederzeit in Google Play kündbar.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/Monat. Jederzeit in Google Play kündbar.';
  }

  @override
  String get pwRestoring => 'Käufe werden wiederhergestellt…';

  @override
  String get pwRestore => 'Käufe wiederherstellen';

  @override
  String get pwOn => 'Plus ist aktiv';

  @override
  String get lkOffPin => 'Gib deine PIN ein, um die App-Sperre auszuschalten';

  @override
  String get lkOff => 'Die App-Sperre ist aus';

  @override
  String get lkOn => 'Die App-Sperre ist an';

  @override
  String get lkNow => 'Gib deine aktuelle PIN ein';

  @override
  String get lkChanged => 'PIN geändert';

  @override
  String get lkTitle => 'App-Sperre';

  @override
  String get lkLock => 'Duosy sperren';

  @override
  String get lkAsk => 'Auf diesem Handy beim Öffnen nach einer PIN fragen';

  @override
  String get lkFinger => 'Fingerabdruck oder Gesicht';

  @override
  String get lkQuicker => 'Schneller als die PIN, die immer geht';

  @override
  String get lkChange => 'PIN ändern';

  @override
  String get lkAgain => 'Erneut fragen, nachdem du die App verlassen hast';

  @override
  String get lkRight => 'Sofort';

  @override
  String get lkWidgets =>
      'Widgets und Mitteilungen sind weiter auf deinem Start- und Sperrbildschirm zu sehen. PIN vergessen? Eine neue Anmeldung schaltet die Sperre aus.';

  @override
  String lkTooMany(String time) {
    return 'Zu viele Versuche. Versuch es in $time noch mal.';
  }

  @override
  String get lkWrong => 'Das ist nicht deine PIN';

  @override
  String get lkChoose => 'Wähle eine PIN';

  @override
  String get lkOnce => 'Gib sie noch einmal ein';

  @override
  String get lk4 => '4 Ziffern, die du dir leicht merken kannst';

  @override
  String get lkSure => 'Damit sie auch sicher stimmt';

  @override
  String get lkNoMatch => 'Das passt nicht zusammen. Wähle die PIN neu.';

  @override
  String get lkOpen => 'Duosy öffnen';

  @override
  String get lkLocked => 'Duosy ist gesperrt';

  @override
  String get lkEnter => 'Gib deine PIN ein';

  @override
  String get lkForgot => 'PIN vergessen?';

  @override
  String get lkForgotYour => 'Hast du deine PIN vergessen?';

  @override
  String get lkForgotBody =>
      'Melde dich ab und mit deinem Konto wieder an. Das schaltet die Sperre aus, und nichts, was ihr geteilt habt, geht verloren.';

  @override
  String lkTyped(String num, String total) {
    return '$num von $total Ziffern eingegeben';
  }

  @override
  String get lkUseFinger => 'Fingerabdruck oder Gesicht benutzen';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Sekunden',
      one: 'einer Sekunde',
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
      other: '$countString Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'Tag 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage $what',
      one: 'Tag $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Pflanze auf Stufe $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Pflanze auf Stufe $num, welk';
  }

  @override
  String get relToCouple => 'Zu einem Paar wechseln?';

  @override
  String get relToFriends => 'Zu besten Freunden wechseln?';

  @override
  String relSwitchBody(String name) {
    return 'Das ändert sich für euch beide: die Farben, die Fragenpakete und wie die App euch nennt. $name sieht die Änderung auch.';
  }

  @override
  String get relSwitch => 'Wechseln';

  @override
  String get relNowCouple => 'Ihr seid jetzt ein Paar 💑';

  @override
  String get relNowFriends => 'Ihr seid jetzt beste Freunde 👯';

  @override
  String get relTogetherSince => 'Zusammen seit';

  @override
  String get relFriendsSince => 'Befreundet seit';

  @override
  String get relDateSaved => 'Datum gespeichert';

  @override
  String get relAnniversary => 'Unser Jahrestag';

  @override
  String get relFriendiversary => 'Unser Freundschaftstag';

  @override
  String get relAdded => 'Zu euren Countdowns hinzugefügt 📅';

  @override
  String get relTitle => 'Beziehung';

  @override
  String relYouAnd(String name) {
    return 'Du und $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'seit heute zusammen',
      'other': 'seit heute befreundet',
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
      other: 'seit $countString Tagen zusammen',
      one: 'seit 1 Tag zusammen',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'seit $countString Tagen befreundet',
      one: 'seit 1 Tag befreundet',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'verbunden am $date';
  }

  @override
  String get relType => 'Beziehungsart';

  @override
  String get relCouple => 'Paar';

  @override
  String get relBestFriends => 'Beste Freunde';

  @override
  String relShared(String name) {
    return 'Geteilt mit $name. Bestimmt die Farben, die Fragenpakete und wie Duosy euch nennt.';
  }

  @override
  String relIsMy(String name) {
    return 'Für mich ist $name…';
  }

  @override
  String relNotPicked(String name) {
    return '$name hat noch nicht gewählt, was du bist.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name nennt dich: $label $emoji';
  }

  @override
  String get relNickname => 'Spitzname';

  @override
  String get relTheirNick => 'Spitzname deines Lieblingsmenschen';

  @override
  String get relRemoveNick => 'Spitzname entfernen';

  @override
  String get relNickRemoved => 'Spitzname entfernt';

  @override
  String get relNickSaved => 'Spitzname gespeichert';

  @override
  String get relSaveNick => 'Spitznamen speichern';

  @override
  String get relOnlyYou =>
      'Nur du siehst ihn. Er ersetzt den Namen in deiner App und auf deinem Widget.';

  @override
  String get relAddDate => 'Trag ein, wann ihr zusammengekommen seid';

  @override
  String get relRemoveDate => 'Datum entfernen';

  @override
  String get relDateRemoved => 'Datum entfernt';

  @override
  String get relCountAnn => 'Countdown bis zu unserem Jahrestag';

  @override
  String get relCountFr => 'Countdown bis zu unserem Freundschaftstag';

  @override
  String relConnectedOn(String date) {
    return 'In Duosy verbunden am $date.';
  }

  @override
  String get relConnection => 'Verbindung';

  @override
  String relUnpairQ(String name) {
    return 'Verbindung mit $name trennen?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Eure Erinnerungen, Fragen, Countdowns und eure Pflanze werden nach 7 Tagen gelöscht. Bis dahin könnt ihr sie beide noch exportieren oder euch wieder verbinden, um alles zu behalten. $name erfährt davon.';
  }

  @override
  String get relUnpair => 'Trennen';

  @override
  String relUnpairFrom(String name) {
    return 'Verbindung mit $name trennen';
  }

  @override
  String get relUnpairWhat =>
      'Löscht eure Erinnerungen, Fragen, Countdowns und eure Pflanze';

  @override
  String get ppProfile => 'Profil';

  @override
  String get ppNot => 'Nicht verbunden';

  @override
  String get ppNotBody =>
      'Verbinde dich mit deinem Lieblingsmenschen, um das Profil zu sehen.';

  @override
  String get ppPhoto => 'Profilbild';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Für dich: $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'Nennt dich: $label';
  }

  @override
  String get ppCoupleChip => '💞 Paar';

  @override
  String get ppFriendsChip => '✨ Beste Freunde';

  @override
  String get ppMessage => 'Nachricht';

  @override
  String get ppCall => 'Anrufen';

  @override
  String get ppSnap => 'Snap senden';

  @override
  String get ppLove => 'Liebe senden';

  @override
  String ppHow(String name) {
    return 'So geht’s $name';
  }

  @override
  String get ppNoMood => 'Heute keine Stimmung';

  @override
  String get ppNotSet => 'Noch nicht gewählt';

  @override
  String ppSet(String when) {
    return 'Gewählt $when';
  }

  @override
  String get ppYouTwo => 'Ihr zwei';

  @override
  String ppSince(String date) {
    return 'Seit $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return '$num Tage am Stück · Rekord $num2';
  }

  @override
  String ppStreakYet(String num) {
    return '$num Tage am Stück · euer Rekord';
  }

  @override
  String ppLast(String date) {
    return 'Zuletzt zusammen am $date';
  }

  @override
  String get ppNick => 'Spitzname & Kosenamen';

  @override
  String get ppInSettings => 'In den Beziehungseinstellungen';

  @override
  String get ppSameTime => 'Gleiche Uhrzeit wie bei dir';

  @override
  String ppH(String num) {
    return '$num Std.';
  }

  @override
  String ppMin(String num) {
    return '$num Min.';
  }

  @override
  String ppAhead(String span) {
    return '$span vor dir';
  }

  @override
  String ppBehind(String span) {
    return '$span hinter dir';
  }

  @override
  String ppIts(String time) {
    return 'Dort ist es $time';
  }

  @override
  String ppStatus(String when) {
    return 'Status · $when';
  }

  @override
  String mdSee(String name) {
    return '$name kann es jetzt sehen';
  }

  @override
  String get mdTitle => 'Stimmung & Status';

  @override
  String mdTheirs(String name, String mood) {
    return 'Stimmung von $name: $mood';
  }

  @override
  String get mdHow => 'Wie fühlst du dich?';

  @override
  String get mdStatus => 'Status';

  @override
  String get mdUpTo => 'Was machst du gerade?';

  @override
  String get commonClear => 'Löschen';

  @override
  String mdShare(String name) {
    return 'Mit $name teilen';
  }

  @override
  String get alWhen => 'Wann habt ihr euch zuletzt gesehen?';

  @override
  String alSaved(String emoji) {
    return 'Gespeichert $emoji';
  }

  @override
  String alTell(String name) {
    return 'Sag Duosy, wann du $name zuletzt gesehen hast, dann zählt das Widget die Zeit für dich.';
  }

  @override
  String alLast(String when) {
    return 'Zuletzt gesehen $when';
  }

  @override
  String alNow(String emoji) {
    return 'Wir sind gerade zusammen $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Genießt jede Minute $emoji';
  }

  @override
  String get alPick => 'Letztes Treffen wählen';

  @override
  String get alShows => 'Was es zeigt';

  @override
  String get alS1 =>
      'Jeden Tag ein anderes Erinnerungsfoto, aus denen, die ihr behalten habt';

  @override
  String alS2(String name) {
    return 'Ein lieber Satz für heute oder der letzte liebe Gedanke von $name';
  }

  @override
  String get alS3 => 'Wie lange ihr euch nicht gesehen habt';

  @override
  String get wdAdd => 'Zum Startbildschirm hinzufügen';

  @override
  String get alPath =>
      'Startbildschirm gedrückt halten → Widgets → Duosy → Immer bei mir';

  @override
  String alChip(String emoji) {
    return '$emoji Immer bei mir';
  }

  @override
  String get asNever => 'Zuletzt gesehen?';

  @override
  String asNow(String emoji) {
    return 'Gerade zusammen $emoji';
  }

  @override
  String asHours(String num) {
    return 'Vor $num Std. gesehen';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Tage seit dem letzten Mal',
      one: '1 Tag seit dem letzten Mal',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title ist auf deinem Startbildschirm $emoji';
  }

  @override
  String get wdTheme => 'Design';

  @override
  String wdUnlock(String name) {
    return '$name mit Plus freischalten';
  }

  @override
  String get wdAd => 'Werbung ansehen und 24 Std. testen';

  @override
  String wdTrying(String name, String emoji) {
    return '$name wird 24 Stunden getestet $emoji';
  }

  @override
  String wdUse(String name) {
    return '$name für meine Widgets nutzen';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Deine Widgets sind jetzt in $name $emoji';
  }

  @override
  String get wdHelp => 'Hilfe zu Widgets';

  @override
  String wdOnYour(String name) {
    return '$name, auf deinem Startbildschirm';
  }

  @override
  String get wdTapSizes =>
      'Tipp auf ein Widget für die Größen oder auf + zum Hinzufügen';

  @override
  String get wdLatest => 'Neuestes Foto';

  @override
  String get wdLove => 'Liebesfoto';

  @override
  String wdLatestBody(String name) {
    return 'Das neueste Foto, die neueste Notiz oder Zeichnung von $name';
  }

  @override
  String get wdCountdown => 'Countdown';

  @override
  String get wdCountBody => 'Die Tage, bis ihr euch wiederseht';

  @override
  String get wdStreakPlant => 'Serienpflanze';

  @override
  String get wdLovePlant => 'Liebespflanze';

  @override
  String get wdPlantBody => 'Eure gemeinsame Pflanze und Serie';

  @override
  String get wdAlwaysBody =>
      'Eine Erinnerung, ein lieber Satz, wie lange es her ist';

  @override
  String get wdAdded => 'Hinzugefügt';

  @override
  String wdSizes(String num) {
    return '$num Größen';
  }

  @override
  String wdIsAdded(String title) {
    return '$title ist hinzugefügt';
  }

  @override
  String wdAddNamed(String title) {
    return '$title hinzufügen';
  }

  @override
  String wdWaiting(String name) {
    return 'Noch kein Foto von $name';
  }

  @override
  String get wdAddDate => 'Datum hinzufügen';

  @override
  String get wdToday => 'Heute!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage bis $title',
      one: 'Tag bis $title',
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
      other: 'Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Tag 1';

  @override
  String get wdThinking => 'Denk an dich 💭';

  @override
  String get wdNextUp => '🎉 Demnächst';

  @override
  String get wdNextDate => '💕 Nächstes Date';

  @override
  String get wdOurStreak => '🌱 Unsere Serienpflanze';

  @override
  String get wdOurLove => '🌱 Unsere Liebespflanze';

  @override
  String get wdStartStreak => 'Startet eure Serie heute 🌱';

  @override
  String get wdNeeds => 'Braucht Liebe 💧';

  @override
  String get wdAtSize =>
      'In dieser Größe hinzugefügt. Gedrückt halten, um die Größe zu ändern.';

  @override
  String wdAddedSize(String size) {
    return 'In $size hinzugefügt. Gedrückt halten und an den Rändern ziehen.';
  }

  @override
  String get wdAnother => 'Noch eins hinzufügen';

  @override
  String get wdHow => 'So fügst du es hinzu';

  @override
  String wdDrop(String title) {
    return '„$title“ ablegen';
  }

  @override
  String get wdSetMet => 'Eintragen, wann ihr euch zuletzt gesehen habt';

  @override
  String get ugTime => 'Zeit für ein Update';

  @override
  String get ugBody =>
      'Diese Duosy-Version ist zu alt, um mit deinem Lieblingsmenschen synchron zu bleiben. Aktualisiere sie — alles, was ihr geteilt habt, ist sicher.';

  @override
  String get ugUpdate => 'Duosy aktualisieren';

  @override
  String get uiLoading => 'Lädt';

  @override
  String get uiOffline =>
      'Kein Internet · Wird gesendet, sobald du wieder online bist';

  @override
  String get uiOnline => 'Wieder online';

  @override
  String get uiHide => 'Ausblenden';

  @override
  String get uiNotNow => 'Nicht jetzt';

  @override
  String uiOf(String num, String total) {
    return '$num von $total erledigt';
  }

  @override
  String get wdOnHomeShort => 'Auf deinem Startbildschirm';

  @override
  String get appTagline => 'Eine App für Paare & Besties';

  @override
  String get ntPerson => 'Dein Lieblingsmensch';

  @override
  String ntCallWith(String name) {
    return 'Anruf mit $name';
  }

  @override
  String get ntMissedCall => 'Verpasster Anruf';

  @override
  String get ntCallBack => 'Zurückrufen';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString neue Nachrichten',
      one: '1 neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Heimlicher Fan 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name hat dir eine Notiz geschickt',
      'doodle': '$name hat dir eine Zeichnung geschickt',
      'location': '$name hat dir den Standort geschickt',
      'other': '$name hat dir ein Foto geschickt',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Ein heimlicher Fan hat dir eine Notiz geschickt 🕵️',
      'doodle': 'Ein heimlicher Fan hat dir eine Zeichnung geschickt 🕵️',
      'location': 'Ein heimlicher Fan hat dir den Standort geschickt 🕵️',
      'other': 'Ein heimlicher Fan hat dir ein Foto geschickt 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Jetzt auf deinem Startbildschirm';

  @override
  String get ntTapOneBack => 'Tippe, um eins zurückzuschicken';

  @override
  String get ntTapBack => 'Antworte mit einem Herzklopfer.';

  @override
  String get ntRevealed => 'Antworten aufgedeckt! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Sieh, was $name auf „$question“ geantwortet hat';
  }

  @override
  String get ntMissRevealed => 'Vermiss-o-Meter aufgedeckt 🥺';

  @override
  String ntMissHow(String name) {
    return 'Wie sehr vermisst du $name?';
  }

  @override
  String get ntMissWho => 'Sieh, wer mehr vermisst';

  @override
  String ntMissAnswered(String name) {
    return '$name hat schon geantwortet. Antworte, um es zu sehen 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Ein neuer Grund von $name $emoji';
  }

  @override
  String get ntReasonReady => 'Der heutige Grund ist da. Zum Lesen tippen.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Ein Brief von $name hat sich gerade geöffnet $emoji';
  }

  @override
  String get ntRead => 'Zum Lesen tippen';

  @override
  String ntSurprise(String name) {
    return '$name hat dir eine Überraschung geschickt 🎁';
  }

  @override
  String get ntUnwrap => 'Zum Auspacken tippen';

  @override
  String ntGoodnight(String name) {
    return '$name hat Gute Nacht gesagt 🌙';
  }

  @override
  String get ntSweet => 'Träumt schön, ihr zwei 💫';

  @override
  String get ntSayBack => 'Sag auch Gute Nacht';

  @override
  String ntGuessed(String name) {
    return '$name hat fertig geraten 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name hat dir ein Spiel geschickt — du bist dran!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name ist fertig — du bist dran!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Punkte: $num/$total. Sieh dir das Ergebnis an';
  }

  @override
  String get ntGameHow => 'Wie gut kennst du deinen Lieblingsmenschen?';

  @override
  String ntBegan(String time) {
    return 'Hat um $time begonnen';
  }

  @override
  String get ntOnline => 'Online';

  @override
  String get ntInPerson => 'Persönlich';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Zeit für euer Treffen!',
      'romantic': 'Zeit für euer Date!',
      'meetup': 'Zeit, euch wiederzusehen!',
      'trip': 'Zeit für eure Reise!',
      'call': 'Zeit für euren Anruf!',
      'birthday': 'Heute ist ein Geburtstag!',
      'anniversary': 'Heute ist euer Jahrestag!',
      'other': 'Es ist so weit!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Euer Treffen ist heute!',
      'romantic': 'Euer Date ist heute!',
      'meetup': 'Ihr seht euch heute!',
      'trip': 'Eure Reise beginnt heute!',
      'call': 'Euer Anruf ist heute!',
      'birthday': 'Heute ist ein Geburtstag!',
      'anniversary': 'Heute ist euer Jahrestag!',
      'other': 'Heute ist es so weit!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'am $date';
  }

  @override
  String get adSponsored => 'Gesponsert';

  @override
  String adRewardCountdown(String seconds) {
    return 'Testanzeige — deine Belohnung wird in $seconds s freigeschaltet';
  }

  @override
  String get adSkipNoReward => 'Überspringen (ohne Belohnung)';

  @override
  String get pwDemoNoCharge => 'Demomodus: keine echte Zahlung.';

  @override
  String get pwDemoNothingRestore =>
      'Im Demomodus gibt es keine Käufe wiederherzustellen';

  @override
  String get widgetHelpSamsungBattery =>
      'Einstellungen → Apps → Duosy → Akku → Nicht eingeschränkt';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Einstellungen → Apps → Apps verwalten → Duosy → Autostart: Ein';

  @override
  String get widgetHelpXiaomiBattery =>
      'Energiesparmodus → Keine Einschränkungen';

  @override
  String get widgetHelpOppoBattery =>
      'Einstellungen → Akku → Duosy → Hintergrundaktivität zulassen';

  @override
  String get widgetHelpOppoAutostart =>
      'Einstellungen → Apps → Duosy → Automatischer Start: Ein';

  @override
  String get widgetHelpVivoBattery =>
      'Einstellungen → Akku → Stromverbrauch im Hintergrund → Duosy: Zulassen';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → App-Manager → Autostart → Duosy: Ein';

  @override
  String get widgetHelpPixelBattery =>
      'Einstellungen → Apps → Duosy → Akkunutzung der App → Nicht eingeschränkt';

  @override
  String get startupTitle => 'Versuchen wir es noch einmal';

  @override
  String get startupErrorBody =>
      'Duosy konnte nicht vollständig starten. Bitte versuche es erneut.';

  @override
  String get startupTimeoutBody =>
      'Duosy braucht länger als erwartet zum Starten. Bitte versuche es erneut.';

  @override
  String get diagTitle => 'Widget-Status';

  @override
  String get diagIntro =>
      'Prüfe, was die Widgets auf deinem Startbildschirm verzögern kann.';

  @override
  String get diagLastUpdate => 'Letzte Datenaktualisierung';

  @override
  String get diagNever => 'Noch keine Aktualisierung erfasst';

  @override
  String get diagSyncHint =>
      'Auf diesem Handy gespeichert; der Startbildschirm wird eventuell später aktualisiert.';

  @override
  String get diagPending => 'Ausstehende Sendungen';

  @override
  String get diagQueueHint =>
      'Gespeicherte Sendungen warten auf Internet. Versuche fehlgeschlagene Chat-Nachrichten im Chat erneut.';

  @override
  String get diagNotifications => 'Benachrichtigungen';

  @override
  String get diagAllowed => 'Erlaubt';

  @override
  String get diagBlocked => 'Blockiert';

  @override
  String get diagUnknown => 'Prüfung nicht möglich';

  @override
  String get diagBattery => 'Hintergrundaktivität';

  @override
  String get diagBatteryRestricted => 'Hintergrundnutzung eingeschränkt';

  @override
  String get diagBatterySaver => 'Energiesparmodus aktiv';

  @override
  String get diagBatteryExempt => 'Von Akkuoptimierung ausgenommen';

  @override
  String get diagBatteryOptimized => 'Akkuoptimierung aktiv';

  @override
  String get diagBatteryHint =>
      'Gerätespezifische Akku- oder Autostart-Einstellungen können Aktualisierungen weiterhin verzögern.';

  @override
  String get diagRefresh => 'Erneut prüfen';

  @override
  String get diagChecking => 'Wird geprüft…';

  @override
  String get diagSettingsFailed =>
      'Einstellungen konnten nicht geöffnet werden. Sieh in der Hilfe für dein Handy nach.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending wartend · $failed fehlgeschlagen';
  }

  @override
  String get metricsTitle => 'Nutzung und Leistung';

  @override
  String get metricsBody =>
      'Freiwillige Firebase-Messung von Kopplung, Widgets und Geschwindigkeit. Verwendet eine App-Instanz-ID, niemals Nachrichten, Fotos, Namen oder Einladungscodes. Standardmäßig aus; jederzeit änderbar.';

  @override
  String get metricsSaveFailed =>
      'Deine Auswahl konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get previewTitle => 'Benachrichtigungsvorschau';

  @override
  String get previewHint =>
      'Für dieses Handy, gesperrt und entsperrt. Private Modi verbergen Fotos und Chatblasen. Android kann mehr ausblenden. Widgets und Alarmbildschirme sind separat.';

  @override
  String get previewFull => 'Vollständiger Inhalt';

  @override
  String get previewFullHint => 'Zeigt Absender, Nachrichtentext und Fotos.';

  @override
  String get previewName => 'Nur Name';

  @override
  String get previewNameHint =>
      'Zeigt den Namen mit einer allgemeinen Nachricht. Ist der Absender unbekannt, erscheint Duosy.';

  @override
  String get previewGeneric => 'Allgemeine Nachricht';

  @override
  String get previewGenericHint =>
      'Zeigt Duosy und eine allgemeine Nachricht ohne Namen, privaten Text oder Foto.';

  @override
  String get previewSaving => 'Wird gespeichert…';

  @override
  String get previewSaveFailed =>
      'Speichern fehlgeschlagen. Verbinde dich mit dem Internet und versuche es erneut.';

  @override
  String get ntPrivatePreview =>
      'Öffne Duosy, um deine Benachrichtigung zu sehen.';

  @override
  String get libraryTitle => 'Chat durchsuchen';

  @override
  String get libraryRefresh => 'Aktualisieren';

  @override
  String get librarySearch => 'Nachrichten und Bildtexte suchen';

  @override
  String get libraryAll => 'Alle';

  @override
  String get libraryStarred => 'Mit Stern';

  @override
  String get libraryText => 'Text';

  @override
  String get libraryPhotos => 'Fotos';

  @override
  String get libraryVoice => 'Sprache';

  @override
  String get libraryPrivateHint =>
      'Sterne werden privat mit deinem Konto synchronisiert. Selbstlöschende Nachrichten bleiben dadurch nicht erhalten.';

  @override
  String get libraryHint =>
      'Die Suche läuft auf diesem Gerät. Lade ältere Nachrichten, um weiter zurückzusuchen.';

  @override
  String get libraryError =>
      'Nachrichten konnten nicht geladen werden. Bitte aktualisieren.';

  @override
  String get libraryStarEmpty => 'Keine verfügbaren Nachrichten mit Stern.';

  @override
  String get libraryEmpty => 'Keine Treffer im geladenen Verlauf.';

  @override
  String get libraryOffline =>
      'Zwischengespeicherter Verlauf. Für aktuelle Ergebnisse verbinden und aktualisieren.';

  @override
  String get libraryStop => 'Stopp';

  @override
  String get libraryOlder => 'Ältere Nachrichten suchen';

  @override
  String get librarySearching => 'Ältere Nachrichten werden durchsucht…';

  @override
  String get libraryUnstar => 'Stern entfernen';

  @override
  String get libraryStar => 'Privaten Stern setzen';

  @override
  String get libraryStarFailed =>
      'Stern konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get libraryUnavailable =>
      'Diese Nachricht oder dieser Chat ist nicht mehr verfügbar.';
}
