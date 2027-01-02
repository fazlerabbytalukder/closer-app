// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navTogether => 'Insieme';

  @override
  String get navSend => 'Invia';

  @override
  String get navSendHint => 'Invia al suo widget';

  @override
  String get navMemories => 'Ricordi';

  @override
  String get navMe => 'Io';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => 'Qualcosa è andato storto. Riprova.';

  @override
  String get commonOn => 'Attivo';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'la tua persona';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Eliminare questa lettera?',
      'surprise': 'Eliminare questa sorpresa?',
      'changes': 'Annullare le modifiche?',
      'question': 'Eliminare questa domanda?',
      'other': 'Eliminare?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Quello che hai scritto qui andrà perso.';

  @override
  String get discardOk => 'Elimina';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Ragazza',
      'boyfriend': 'Ragazzo',
      'partner': 'Partner',
      'wife': 'Moglie',
      'husband': 'Marito',
      'fiance': 'Promesso/a',
      'best_friend': 'Migliore amico/a',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Fratello/Sorella',
      'other': 'Partner',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Nessun collegamento';

  @override
  String meIsYour(String name, String label) {
    return 'Per te $name è: $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'In coppia con $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Migliori amici con $name';
  }

  @override
  String get meSinceToday => 'da oggi';

  @override
  String meSinceDate(String date) {
    return 'dal $date';
  }

  @override
  String get meSetMood => 'Imposta il tuo umore';

  @override
  String meAddStatus(String name) {
    return 'Aggiungi uno stato per $name';
  }

  @override
  String get meWidgets => 'Widget';

  @override
  String get meWidgetsThemes => 'I miei widget e temi';

  @override
  String get widgetHelpTitle => 'Il widget non si aggiorna?';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String mePartnerProfile(String name) {
    return 'Profilo di $name';
  }

  @override
  String get settingsRelationship => 'Relazione';

  @override
  String get meInsights => 'La nostra storia';

  @override
  String get meNotificationsAppearance => 'Notifiche e aspetto';

  @override
  String get privacyTitle => 'Privacy e dati';

  @override
  String get helpTitle => 'Aiuto e opinioni';

  @override
  String get signOut => 'Esci';

  @override
  String get meDemoMode => 'modalità demo (su questo telefono)';

  @override
  String get meEditProfile => 'Modifica profilo';

  @override
  String get mePlusActive => 'Duosy Plus è attivo';

  @override
  String get mePlusGet => 'Passa a Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'In comune con $name';
  }

  @override
  String get mePlusPitch =>
      'Invii illimitati, tutti i pacchetti, ogni ricordo: per tutti e due';

  @override
  String get settingsRelationshipRow =>
      'Tipo di relazione, nomi e anniversario';

  @override
  String get settingsCouple => 'Coppia';

  @override
  String get settingsBestFriends => 'Migliori amici';

  @override
  String get settingsNicknameFriends => 'Soprannome, amici dal';

  @override
  String get settingsNicknameCouple => 'Soprannome, insieme dal';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsTaps => 'Tocchi “ti penso”';

  @override
  String get settingsDailyQuestion => 'Domanda del giorno';

  @override
  String get settingsChat => 'Chat e buonanotte';

  @override
  String get settingsReminders => 'Promemoria di pianta e calendario';

  @override
  String get settingsPhotos => 'Foto, biglietti e disegni';

  @override
  String get settingsPhotosHint =>
      'Arrivano sempre al tuo widget. Puoi cambiare il suono nelle impostazioni di Android.';

  @override
  String get settingsAlwaysOn => 'Sempre attivo';

  @override
  String get settingsQuietHours => 'Ore di silenzio';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · il widget si aggiorna comunque, in silenzio';
  }

  @override
  String get settingsQuietOff => 'Metti in pausa le notifiche di notte';

  @override
  String get settingsFrom => 'Dalle';

  @override
  String get settingsTo => 'Alle';

  @override
  String get settingsQuietStartSame => 'Scegli un inizio diverso dalla fine';

  @override
  String get settingsQuietEndSame => 'Scegli una fine diversa dall’inizio';

  @override
  String get settingsAllowNotifications => 'Consenti le notifiche';

  @override
  String get settingsAndroidPermission => 'Autorizzazione di Android';

  @override
  String get settingsNotificationsOn => 'Le notifiche sono attive';

  @override
  String get settingsNotificationsOff =>
      'Le notifiche sono disattivate. Puoi attivarle qui quando vuoi.';

  @override
  String get settingsTurnOnAllow => 'Attiva “Consenti notifiche” per Duosy';

  @override
  String get settingsEnableInAndroid =>
      'Attiva le notifiche nelle impostazioni di Android';

  @override
  String get settingsCallPopup => 'Popup delle chiamate in arrivo';

  @override
  String get settingsCallPopupHint =>
      'Mostra le chiamate in primo piano sullo schermo';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageSheetHint =>
      'Per Duosy su questo telefono. La tua persona mantiene la sua lingua.';

  @override
  String get settingsLanguagePhone => 'Come il telefono';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsTextSize =>
      'La dimensione del testo segue quella impostata in Android.';

  @override
  String get signOutTitle => 'Vuoi uscire?';

  @override
  String get signOutBody =>
      'I tuoi widget mostreranno “Apri Duosy per collegarti” finché non accedi di nuovo.';

  @override
  String get deleteTitle => 'Eliminare l’account?';

  @override
  String get deleteBody =>
      'Verranno eliminati per sempre il tuo profilo, tutto ciò che hai inviato e il vostro collegamento. Non si può annullare.';

  @override
  String get deleteOk => 'Elimina per sempre';

  @override
  String get deleteProgress =>
      'Eliminazione dell’account… Può richiedere qualche minuto.';

  @override
  String get exportBusy =>
      'L’esportazione è ancora in corso. Si aprirà quando è pronta.';

  @override
  String get exportStarted =>
      'Esportazione in corso… Può richiedere qualche minuto. Si aprirà quando è pronta.';

  @override
  String get exportEmpty => 'Ancora niente da esportare';

  @override
  String get exportShareText => 'Esportazione dei ricordi di Duosy';

  @override
  String get privacyOnPhone => 'Su questo telefono';

  @override
  String get privacyAppLock => 'Blocco dell’app';

  @override
  String get privacyAppLockHint => 'Chiedi un PIN per aprire Duosy';

  @override
  String get privacyYourMemories => 'I tuoi ricordi';

  @override
  String get privacyExport => 'Esporta i nostri ricordi';

  @override
  String get privacyExportHint => 'Foto + un file JSON';

  @override
  String privacyUnpair(String name) {
    return 'Scollegati da $name';
  }

  @override
  String get privacyUnpairHint =>
      'I ricordi in comune vengono eliminati dopo 7 giorni';

  @override
  String privacyUnpairTitle(String name) {
    return 'Scollegarti da $name?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'I vostri ricordi, le domande, i conti alla rovescia e la pianta vengono eliminati dopo 7 giorni. Fino ad allora potete entrambi esportarli, oppure ricollegarvi per tenere tutto. $name riceverà una notifica.';
  }

  @override
  String get privacyUnpairOk => 'Scollegati';

  @override
  String get privacyAccount => 'Account';

  @override
  String get privacyDelete => 'Elimina il mio account';

  @override
  String get privacyDeleteHint => 'Per sempre, con tutto ciò che hai inviato';

  @override
  String get privacyLegal => 'Note legali';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get privacyTerms => 'Termini di utilizzo';

  @override
  String get privacyByDesign => 'Privato per scelta';

  @override
  String privacyPromise(String name) {
    return 'Nessun profilo pubblico, nessuna ricerca, nessun estraneo. Solo tu e $name vedete ciò che condividete. La posizione viene tolta dalle foto. I dati sono crittografati in transito e a riposo (non end-to-end).';
  }

  @override
  String get privacyNoStrangers => 'Nessun estraneo';

  @override
  String get privacyNoLocation => 'Nessuna posizione nelle foto';

  @override
  String get privacyEncrypted => 'Crittografato';

  @override
  String get helpCommon => 'Domande frequenti';

  @override
  String get helpFastQ => 'Quanto ci mettono le foto ad arrivare?';

  @override
  String get helpFastA =>
      'Di solito pochi secondi. Alcuni telefoni ritardano le attività in background per risparmiare batteria: vedi “Il widget non si aggiorna?”.';

  @override
  String get helpPlusQ => 'Duosy Plus vale per tutti e due?';

  @override
  String get helpPlusA =>
      'Sì. Un solo abbonamento vale per entrambi. Se vi scollegate, Plus resta a chi l’ha acquistato.';

  @override
  String get helpConnectQ => 'Come ci colleghiamo?';

  @override
  String get helpConnectA =>
      'Uno di voi tocca “Invita la tua persona” e manda il codice di 6 caratteri (o il link). L’altro tocca “Ho un codice” e lo inserisce. Siete collegati appena il codice viene accettato, come coppia o come migliori amici, secondo la scelta di chi invita. Potete cambiare il tipo di relazione più avanti in Impostazioni → Relazione.';

  @override
  String get helpStreakQ => 'Cosa conta per la serie?';

  @override
  String get helpStreakA =>
      'Inviare qualcosa, toccare il cuore o rispondere alla domanda del giorno. Un giorno conta quando fate entrambi qualcosa.';

  @override
  String get helpChangeQ => 'Posso cambiare la mia persona?';

  @override
  String get helpChangeA =>
      'Scollegati in Privacy e dati, poi invita qualcun altro.';

  @override
  String get helpTouch => 'Contattaci';

  @override
  String get helpReport => 'Segnala un problema';

  @override
  String get helpReportHint => 'Raccontaci cosa non ha funzionato';

  @override
  String get helpRate => 'Valuta Duosy';

  @override
  String get helpRateHint => 'Ci aiuta davvero a crescere';

  @override
  String get helpHeroTitle => 'Come possiamo aiutarti?';

  @override
  String get helpHeroBody =>
      'Qui sotto trovi risposte rapide, oppure scrivici. Leggiamo ogni messaggio.';

  @override
  String get widgetHelpRefresh => 'Aggiorna ora i miei widget';

  @override
  String get widgetHelpRefreshed => 'Widget aggiornati';

  @override
  String get widgetHelpStuck =>
      'Ancora bloccato? Togli il widget e aggiungilo di nuovo, oppure riavvia il telefono. Aprire Duosy aggiorna sempre il widget.';

  @override
  String get widgetHelpNote =>
      'Alcuni telefoni mettono in pausa le app in background per risparmiare batteria, e il widget può ritardare. Questi passaggi risolvono su quasi tutti i dispositivi:';

  @override
  String get chatHeads => 'Bolle di chat';

  @override
  String get chatHeadsOff =>
      'I messaggi restano sopra le altre app, come in Messenger';

  @override
  String get chatHeadsOn =>
      'I messaggi restano sopra le altre app · tocca per chattare';

  @override
  String get chatHeadsBlocked =>
      'Le bolle sono disattivate per Duosy · tocca “Consenti”';

  @override
  String get chatHeadsAllow => 'Consenti';

  @override
  String get bubbleNotPaired =>
      'Prima apri Duosy e collegati con la tua persona 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Impostazioni → Batteria → Limiti di utilizzo in background → togli Duosy da “App in sospensione”';

  @override
  String get widgetHelpXiaomiLock =>
      'Nelle app recenti, tieni premuto Duosy → bloccala';

  @override
  String get widgetHelpHuaweiManual =>
      'Impostazioni → Batteria → Avvio app → Duosy → Gestisci manualmente, attiva tutte e tre le voci';

  @override
  String get widgetHelpPixel => 'Google Pixel e altri';

  @override
  String get homeFindWidgets => 'Trovi i widget nella scheda Io';

  @override
  String homeLatestFrom(String name) {
    return 'Ultimo da $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString in attesa di invio · partiranno quando torni online';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Non è stato possibile inviare la foto',
      'note': 'Non è stato possibile inviare il biglietto',
      'doodle': 'Non è stato possibile inviare il disegno',
      'voice_message': 'Non è stato possibile inviare il messaggio vocale',
      'heart_tap': 'Non è stato possibile inviare il tocco al cuore',
      'letter': 'Non è stato possibile inviare la lettera',
      'surprise': 'Non è stato possibile inviare la sorpresa',
      'answer': 'Non è stato possibile inviare la risposta',
      'snap': 'Non è stato possibile inviare lo snap',
      'tap': 'Non è stato possibile inviare il tocco',
      'other': 'Non è stato possibile inviare il messaggio',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString invii non riusciti';
  }

  @override
  String get homeMorning => 'Buongiorno';

  @override
  String get homeHey => 'Ciao';

  @override
  String get homeEvening => 'Buonasera';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return 'Umore di $name: $mood';
  }

  @override
  String homeReady(String name) {
    return 'Ti va una bella giornata con $name?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Felicità',
      'Loved': 'Amore',
      'Sleepy': 'Sonno',
      'Sick': 'Malessere',
      'Stressed': 'Stress',
      'Excited': 'Entusiasmo',
      'Sad': 'Tristezza',
      'Busy': 'Mille impegni',
      'Calm': 'Calma',
      'Hungry': 'Fame',
      'Cold': 'Freddo',
      'Tired': 'Stanchezza',
      'other': 'Felicità',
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
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Pianta';

  @override
  String get homePlantWilted => 'vuole amore';

  @override
  String get homePlantOf => 'di 8 cresciute';

  @override
  String get homeCountdown => 'Conto alla rovescia';

  @override
  String get homeNextUp => 'In arrivo';

  @override
  String get homeNextDate => 'Appuntamento';

  @override
  String get homeToday => 'Oggi';

  @override
  String get homeAddOne => 'aggiungi';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni al via',
      one: 'giorno al via',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Tu e $name';
  }

  @override
  String get homeSendPhoto => 'Invia una foto';

  @override
  String homeSendPhotoHint(String name) {
    return 'Appare sulla schermata Home di $name';
  }

  @override
  String get homeAnswerToday => 'Rispondi alla domanda di oggi';

  @override
  String get homeNewQuestion => 'Una nuova ogni mattina';

  @override
  String get homeSendTap => 'Invia un tocco al cuore';

  @override
  String get homeSendTapHint => 'Una vibrazione leggera che dice “ti penso”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name lo sentirà $emoji';
  }

  @override
  String get homeProgress => 'I progressi di oggi';

  @override
  String get homeAllDone => 'Tutto fatto 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ne mancano $countString';
  }

  @override
  String homeNext(String title) {
    return 'Prossimo: $title';
  }

  @override
  String get homeRituals => 'I riti di oggi';

  @override
  String get homeWidgetNudge =>
      'Aggiungi il widget di Duosy alla schermata Home per non perderti nulla';

  @override
  String homeWaitingPhoto(String name) {
    return 'In attesa della prima foto di $name';
  }

  @override
  String get homeSendFirst => 'Perché non ne mandi una tu?';

  @override
  String get homeSecret => 'Ammiratore segreto';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Ultimo da $name. $caption. Apri per rispondere';
  }

  @override
  String get homeReply => 'Rispondi';

  @override
  String homeTapSent(String label, String emoji) {
    return 'Inviato “$label” $emoji';
  }

  @override
  String get homeHeartTap => 'Tocco al cuore';

  @override
  String get homeLoveTap => 'Tocco d’amore';

  @override
  String homeThinkingOf(String name) {
    return 'Pensi a $name?';
  }

  @override
  String get homeTapHint => 'Tocca il cuore o manda un messaggino';

  @override
  String homeTapSpoken(String name) {
    return 'Manda un tocco “ti penso” a $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Cuore',
      'thinking': 'Ti penso',
      'miss': 'Mi manchi',
      'hug': 'Abbraccio',
      'kiss': 'Bacio',
      'proud': 'Che orgoglio',
      'love': 'Ti amo',
      'other': 'Cuore',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name non smette di pensarti',
      'miss': 'A $name manchi tantissimo',
      'hug': '$name ti manda un grande abbraccio',
      'kiss': '$name ti manda un bacio',
      'proud': 'Sei l’orgoglio di $name',
      'love': '$name ti ama',
      'other': '$name ti pensa',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'Avete risposto: tocca per vedere! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'In attesa di $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name ha risposto. Tocca a te!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Rispondi per sbloccare la risposta di $name';
  }

  @override
  String get homeQuestionOfDay => 'Domanda del giorno';

  @override
  String get homeChat => 'Chat';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chat, $countString da leggere';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name ha detto buonanotte 💤';
  }

  @override
  String get homeGoodnight => 'Rito della buonanotte';

  @override
  String get homeGoodnightHint =>
      'Racconta il momento più bello della giornata';

  @override
  String homeLetterOpened(String name) {
    return 'Si è appena aperta una lettera di $name';
  }

  @override
  String homeSurprise(String name) {
    return '$name ti ha mandato una sorpresa';
  }

  @override
  String homeReason(String name) {
    return 'È arrivato il motivo di oggi da $name';
  }

  @override
  String get homeTapOpen => 'Tocca per aprire';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Tocca per aprire · altri $countString in attesa';
  }

  @override
  String get homeOnThisDay => 'In questo giorno';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString anni fa',
      one: '1 anno fa',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'adesso';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString min fa';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString h fa';
  }

  @override
  String get agoYesterday => 'Ieri';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString g fa';
  }

  @override
  String get popupShow => 'Mostra gli eventi sullo schermo';

  @override
  String get popupShowHint =>
      'Così ognuno si apre da solo all’ora giusta, anche a schermo bloccato. Tocca per consentire.';

  @override
  String get popupAlarms => 'Consenti le sveglie';

  @override
  String get popupAlarmsHint =>
      'Così gli eventi si aprono e suonano puntuali su questo telefono. Tocca per consentire.';

  @override
  String get popupLater => 'Puoi sempre attivarlo dal calendario';

  @override
  String get popupAlarmTitle => 'Vedi la sveglia quando suona';

  @override
  String get popupMissTitle => 'Non perderti nulla';

  @override
  String get popupAlarmBody =>
      'Può aprirsi sullo schermo anche a telefono bloccato, così puoi spegnerla o farla suonare di nuovo più tardi.';

  @override
  String get popupMissBody =>
      'Quando è il momento, Duosy può aprirlo sullo schermo, anche sopra altre app o a telefono bloccato. Senza suono.';

  @override
  String get popupOverlayStep =>
      'Ora si aprono le Impostazioni del telefono: trova Duosy, attiva “Consenti visualizzazione sopra altre app” e torna qui.';

  @override
  String get popupExactTitle => 'Puntuale al minuto';

  @override
  String get popupExactBody =>
      'Così gli eventi si aprono e suonano al minuto esatto. Ora si aprono le Impostazioni del telefono: attiva “Consenti impostazione di sveglie e promemoria” per Duosy e torna qui.';

  @override
  String get popupOpenSettings => 'Apri impostazioni';

  @override
  String get popupNoSettings =>
      'Non è stato possibile aprire le Impostazioni. Aprile tu e cerca Duosy tra le App.';

  @override
  String get introBadge => 'Widget per coppie e bestie';

  @override
  String get introHomeTitle => 'Proprio sulla sua schermata Home';

  @override
  String get introHomeBody =>
      'Manda una foto, un biglietto o un disegno: arriva subito sul suo widget.';

  @override
  String get introTwoTitle => 'Per coppie e bestie';

  @override
  String get introTwoBody =>
      'Conti alla rovescia, serie, una pianta in comune e domande ogni giorno, per due.';

  @override
  String get introPrivateTitle => 'Privato, solo per due';

  @override
  String get introPrivateBody =>
      'Nessun estraneo, nessun profilo pubblico. Solo tu e la tua persona.';

  @override
  String get introSkip => 'Salta';

  @override
  String get introStart => 'Inizia';

  @override
  String get introNext => 'Avanti';

  @override
  String get introNewNote => 'NUOVO BIGLIETTO';

  @override
  String get introThinking => 'Ti\npenso';

  @override
  String get introSent => 'Inviato';

  @override
  String get introCountdown => 'CONTO ALLA ROVESCIA';

  @override
  String get introDaysToGo => 'giorni al via';

  @override
  String get introStreak => 'SERIE';

  @override
  String get introDaysRow => 'giorni di fila';

  @override
  String get introPlant => 'LA NOSTRA PIANTA';

  @override
  String get introWatered => 'Annaffiata\noggi';

  @override
  String get introQuestion => 'DOMANDA DEL GIORNO';

  @override
  String get introQuestionSample => 'Cosa ti ha fatto sorridere oggi?';

  @override
  String get emailTypeFirst =>
      'Scrivi prima la tua email, poi tocca “Password dimenticata?”';

  @override
  String get emailResetSent =>
      'Se questa email ha un account, il link è in arrivo. Controlla anche lo spam.';

  @override
  String get commonBack => 'Indietro';

  @override
  String get emailCreateTitle => 'Crea il tuo account';

  @override
  String get emailSignInTitle => 'Accedi con l’email';

  @override
  String get emailCreateHint =>
      'Ti manderemo un link per confermare l’email. Puoi iniziare subito.';

  @override
  String get emailSignInHint =>
      'Hai già usato Google? Torna indietro e tocca Continua con Google.';

  @override
  String get emailEmail => 'Email';

  @override
  String get emailPassword => 'Password';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Almeno $countString caratteri';
  }

  @override
  String get emailShow => 'Mostra';

  @override
  String get emailHide => 'Nascondi';

  @override
  String get emailCreate => 'Crea account';

  @override
  String get emailSignIn => 'Accedi';

  @override
  String get emailBusy =>
      'Prepariamo il tuo account. Può volerci fino a un minuto.';

  @override
  String get emailHave => 'Hai già un account? Accedi';

  @override
  String get emailNew => 'Prima volta qui? Crea un account';

  @override
  String get emailForgot => 'Password dimenticata?';

  @override
  String get welcomeAddGoogle => 'Aggiungi un account Google';

  @override
  String get welcomeAddGoogleBody =>
      'Su questo telefono non c’è ancora un account Google. Aggiungine uno nelle impostazioni del telefono, poi torna e tocca Continua con Google.';

  @override
  String get welcomeAddAccount => 'Aggiungi account';

  @override
  String get welcomeOpenSettings =>
      'Apri Impostazioni › Account › Aggiungi account › Google';

  @override
  String get welcomeTitle =>
      'La tua persona preferita,\nproprio sulla tua\nschermata Home';

  @override
  String get welcomeBody =>
      'Manda foto, biglietti e disegni che appaiono sul suo widget in pochi secondi. Per coppie e migliori amici.';

  @override
  String get welcomeGoogle => 'Continua con Google';

  @override
  String get welcomeDemo =>
      'Modalità demo: il tuo account resta su questo dispositivo e si unisce a te un partner simulato.';

  @override
  String get welcomeAgree => 'Continuando accetti i nostri ';

  @override
  String get welcomeTerms => 'Termini';

  @override
  String get welcomeAnd => ' e l’ ';

  @override
  String get welcomePrivacy => 'Informativa sulla privacy';

  @override
  String get welcomeAge => '. Solo per maggiorenni (18+).';

  @override
  String get welcomeEmail => 'Accedi o registrati con l’email';

  @override
  String get welcomeMissYou => 'Mi manchi!';

  @override
  String get profileName => 'Il tuo nome';

  @override
  String get profileHint => 'es. Andrea';

  @override
  String get profileSave => 'Salva';

  @override
  String get profileTitle => 'Come deve chiamarti la tua persona?';

  @override
  String get profileShows => 'Apparirà sul suo widget.';

  @override
  String get profileContinue => 'Continua';

  @override
  String get profileDelete => 'Elimina account';

  @override
  String get profilePhoto => 'Cambia foto';

  @override
  String get profileTapPhoto => 'Tocca la foto per cambiarla';

  @override
  String get profileAge => 'Confermo di avere almeno 18 anni';

  @override
  String connectedTitle(String name) {
    return 'Tu e $name siete collegati!';
  }

  @override
  String get connectedBody =>
      'Ora aggiungi il widget di Duosy: le sue foto arriveranno dritte sulla tua schermata Home.';

  @override
  String get connectedSetUp => 'Configura il widget';

  @override
  String askNotifyTitle(String name) {
    return 'Scopri quando $name ti pensa';
  }

  @override
  String askNotifyBody(String name) {
    return 'Ti avvisiamo solo per le cose di $name: nuove foto, tocchi al cuore, risposte svelate e la vostra pianta. Puoi regolare tutto quando vuoi.';
  }

  @override
  String get askNotifyOn => 'Attiva le notifiche';

  @override
  String get commonNotNow => 'Non ora';

  @override
  String get askNotifySample => 'Nuova foto 📸';

  @override
  String get pairWho => 'Con chi ti colleghi?';

  @override
  String get pairWhoHint => 'Duosy è solo per due. Potrai cambiare più avanti.';

  @override
  String get pairPartner => 'Il mio amore';

  @override
  String get pairPartnerHint =>
      'Modalità coppia: biglietti d’amore, domande piccanti, anniversari';

  @override
  String get pairFriend => 'Il mio migliore amico o amica';

  @override
  String get pairFriendHint =>
      'Modalità migliori amici: battute solo vostre, domande BFF, viaggi';

  @override
  String pairSaveMemories(String name) {
    return 'Salva i ricordi con $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Saranno eliminati dopo il $date. Esporta prima foto e risposte.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Saranno eliminati dopo il $date. Esporta prima foto e risposte, oppure ricollegati con $name per riavere tutto.';
  }

  @override
  String get pairExport => 'Esporta i ricordi';

  @override
  String get pairTheyAre => 'Per me è… (facoltativo)';

  @override
  String get pairHow =>
      'Uno di voi manda un codice d’invito, l’altro lo inserisce. Tutto qui, siete collegati.';

  @override
  String get pairInvite => 'Invita la tua persona';

  @override
  String get pairHaveCode => 'Ho un codice';

  @override
  String pairInviteYour(String label) {
    return 'Invita: $label';
  }

  @override
  String get pairInviteHint =>
      'Manda questo codice (o il link). Quando lo inserisce in Duosy, siete collegati.';

  @override
  String get pairInviteFailed =>
      'Non è stato possibile creare il codice d’invito';

  @override
  String get commonTryAgain => 'Riprova';

  @override
  String get pairYourCode => 'Il tuo codice';

  @override
  String pairCodeSpoken(String code) {
    return 'Codice d’invito $code';
  }

  @override
  String get pairCodeCopied => 'Codice copiato';

  @override
  String get pairCopyCode => 'Copia codice';

  @override
  String get pairNewCode => 'Ottieni un nuovo codice';

  @override
  String get pairShareLink => 'Condividi il link d’invito';

  @override
  String pairShareText(String link, String code) {
    return 'Vieni su Duosy con me 👋 così possiamo mandarci cose sulla schermata Home: $link (codice $code)';
  }

  @override
  String get pairWaiting => 'In attesa che si unisca…';

  @override
  String get pairDemoJoin =>
      'Modalità demo: un partner simulato si unirà tra pochi secondi.';

  @override
  String get pairEnterCode => 'Inserisci il suo codice';

  @override
  String get pairDemoCode =>
      'Modalità demo: 6 caratteri qualsiasi ti collegano con un partner simulato.';

  @override
  String get pairFindCode =>
      'Lo trovi nella sua app Duosy, in “Invita la tua persona”.';

  @override
  String get pairInviteCode => 'Codice d’invito';

  @override
  String get pairConnect => 'Collega';

  @override
  String get pairExpired => 'Questo codice è scaduto';

  @override
  String get pairExpiresMinute => 'Scade tra un minuto';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Scade tra $countString minuti';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Scade tra $countString ore';
  }

  @override
  String tutorialSpoken(String name) {
    return 'La schermata Home di un telefono con una foto di $name sul widget di Duosy';
  }

  @override
  String get tutorialSentPhoto => 'ha inviato una foto';

  @override
  String get tutorialNow => 'adesso';

  @override
  String get tutorialPutBefore => 'Metti ';

  @override
  String get tutorialPutAfter => ' sulla tua schermata Home';

  @override
  String get tutorialSetBefore => 'Tutto pronto! ';

  @override
  String get tutorialSetAfter => ' è sulla tua schermata Home';

  @override
  String get tutorialSetBody =>
      'Tutto quello che ti manda ora appare lì, senza aprire nessuna app.';

  @override
  String get tutorialPutBody =>
      'Il widget è il cuore di Duosy. Tutto quello che ti manda appare qui all’istante.';

  @override
  String get tutorialOrPlace => 'Oppure mettilo tu';

  @override
  String get tutorialHow => 'Come aggiungerlo';

  @override
  String get tutorialBigger => 'Vuoi foto più grandi?';

  @override
  String get tutorialBiggerHint =>
      'Tieni premuto il widget e trascina i bordi.';

  @override
  String get tutorialAdd => 'Aggiungi alla schermata Home';

  @override
  String get commonDone => 'Fatto';

  @override
  String get tutorialLater => 'Lo faccio dopo';

  @override
  String get stepHold => 'Tieni premuto';

  @override
  String get stepHoldHint => 'un punto vuoto della schermata Home';

  @override
  String get stepFind => 'Trova';

  @override
  String get stepFindHint => '“Duosy” tra i widget';

  @override
  String get stepDrop => 'Rilascia';

  @override
  String get stepDropHint => 'il widget delle foto al suo posto';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Dopo la visione',
      'day': '24 ore',
      'week': '7 giorni',
      'month': '1 mese',
      'year': '1 anno',
      'other': 'Mai',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Visto',
      'day': '24 h',
      'week': '7 g',
      'month': '1 m',
      'year': '1 a',
      'other': 'No',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'dopo la visione',
      'day': '24 ore',
      'week': '7 giorni',
      'month': '1 mese',
      'year': '1 anno',
      'other': 'disattivata',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (predefinito)';
  }

  @override
  String get chatYou => 'Tu';

  @override
  String get chatTtlTitle => 'Messaggi a scomparsa';

  @override
  String get chatTtlFirst =>
      'I nuovi messaggi spariscono dopo questo tempo, per tutti e due. Una volta impostato, puoi cambiarlo solo tu.';

  @override
  String get chatTtlMine =>
      'I nuovi messaggi spariscono dopo questo tempo, per tutti e due. Puoi cambiarlo solo tu.';

  @override
  String chatTtlTheirs(String name) {
    return 'L’ha impostato $name, quindi può cambiarlo solo $name. Scegline uno per chiederlo a $name.';
  }

  @override
  String get chatTtlViewedHint =>
      'Dopo la visione: sparisce una volta visto e chiusa la chat.';

  @override
  String chatTtlAsked(String name) {
    return 'Richiesta inviata a $name. Cambierà quando $name accetta.';
  }

  @override
  String get chatSendPhoto => 'Invia una foto';

  @override
  String chatSendPhotoHint(String name) {
    return 'Appare nella tua chat con $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aperto $countString volte su $limit',
      one: 'Aperto una volta su $limit',
      zero: 'Non ancora aperto, massimo $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Questo snap non c’è più';

  @override
  String get chatPhotoLocked => 'Hai già visto questa foto. È bloccata 🔒';

  @override
  String get chatSavedPhotos => 'Salvata tra le tue foto';

  @override
  String get chatMicOff => 'Attiva il microfono per mandare messaggi vocali';

  @override
  String get chatRecordFailed =>
      'Non è stato possibile avviare la registrazione';

  @override
  String get chatHoldLonger => 'Tieni premuto un po’ di più per registrare';

  @override
  String get chatSavedToast => 'Salvato. Questo messaggio non sparirà';

  @override
  String chatUnsaved(String what) {
    return 'Non più salvato. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Sparisce tra $label';
  }

  @override
  String get chatGoesSeen => 'Sparisce una volta visto';

  @override
  String get chatStays => 'Resta finché non lo elimini';

  @override
  String chatDownloadNote(String name) {
    return '$name lo vedrà se scarichi la foto';
  }

  @override
  String get chatReply => 'Rispondi';

  @override
  String get chatCopy => 'Copia';

  @override
  String get chatDownload => 'Scarica';

  @override
  String get chatSave => 'Salva';

  @override
  String get chatUnsave => 'Non salvare più';

  @override
  String get chatDelete => 'Elimina';

  @override
  String get chatCopied => 'Copiato';

  @override
  String get chatMoreReactions => 'Altre reazioni';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Eliminare $countString messaggi?';
  }

  @override
  String get chatRemoveLine => 'Togliere questa riga?';

  @override
  String get chatDeleteOne => 'Eliminare questo messaggio?';

  @override
  String get chatRemoveForMe => 'Togli per me';

  @override
  String get chatDeleteForMe => 'Elimina per me';

  @override
  String chatStillHasMany(String name) {
    return '$name li ha ancora';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name ce l’ha ancora';
  }

  @override
  String get chatDeleteBoth => 'Elimina per tutti e due';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString messaggi eliminati per te';
  }

  @override
  String get chatDeletedOne => 'Eliminato per te';

  @override
  String get chatUndo => 'Annulla';

  @override
  String get chatStopChoosing => 'Termina selezione';

  @override
  String get chatDeleteMessages => 'Elimina messaggi';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Elimina ($countString)';
  }

  @override
  String get chatTyping => 'sta scrivendo…';

  @override
  String get chatJustTwo => 'Solo voi due';

  @override
  String get chatAudioCall => 'Chiamata vocale';

  @override
  String get chatOpenInDuosy => 'Apri in Duosy';

  @override
  String get chatReplyingSelf => 'Rispondi a te';

  @override
  String chatReplyingTo(String name) {
    return 'Rispondi a $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Scrivi a $name';
  }

  @override
  String get chatRecordVoice => 'Registra un messaggio vocale';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'lo snap',
      'other': 'la foto',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Hai fatto uno screenshot: $what che hai mandato tu',
      'mineTheirs': 'Hai fatto uno screenshot: $what di $name',
      'theirsOwn': '$name ha fatto uno screenshot: $what che ha mandato',
      'other': '$name ha fatto uno screenshot: $what che hai mandato tu',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Hai registrato $what che hai mandato tu',
      'mineTheirs': 'Hai registrato $what di $name',
      'theirsOwn': '$name ha registrato $what che ha mandato',
      'other': '$name ha registrato $what che hai mandato tu',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Hai salvato la tua foto',
      'mineTheirs': 'Hai salvato la foto di $name',
      'theirsOwn': '$name ha salvato la propria foto',
      'other': '$name ha salvato la tua foto',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Hai fatto uno screenshot',
      'recording': 'Hai registrato lo schermo',
      'saved': 'Hai salvato una foto',
      'ttlOff': 'Hai disattivato l’eliminazione automatica',
      'ttlAskOff': 'Hai chiesto di disattivare l’eliminazione automatica',
      'other': 'Hai lasciato l’eliminazione automatica com’è',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name ha fatto uno screenshot',
      'recording': '$name ha registrato lo schermo',
      'saved': '$name ha salvato una foto',
      'ttlOff': '$name ha disattivato l’eliminazione automatica',
      'ttlAskOff': '$name ha chiesto di disattivare l’eliminazione automatica',
      'other': '$name ha lasciato l’eliminazione automatica com’è',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Hai impostato l’eliminazione automatica: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name ha impostato l’eliminazione automatica: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Hai chiesto l’eliminazione automatica: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name ha chiesto l’eliminazione automatica: $choice';
  }

  @override
  String get chatCallNotConnected => 'Chiamata non riuscita';

  @override
  String get chatCallNoAnswer => 'Chiamata · Nessuna risposta';

  @override
  String get chatCallMissed => 'Chiamata persa';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name ha rifiutato la chiamata';
  }

  @override
  String get chatCallYouDeclined => 'Hai rifiutato la chiamata';

  @override
  String chatCallYou(String length) {
    return 'Hai chiamato · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name ha chiamato · $length';
  }

  @override
  String get chatUpdateApp => 'Aggiorna l’app per vederlo';

  @override
  String get chatCallAgain => 'Chiama di nuovo';

  @override
  String get chatCallBack => 'Richiama';

  @override
  String get chatView => 'Vedi';

  @override
  String get chatTtlChanged => '✓ Cambiato';

  @override
  String chatTtlTheyKept(String name) {
    return '$name ha lasciato com’era';
  }

  @override
  String get chatTtlYouKept => 'Hai lasciato com’era';

  @override
  String chatTtlTheyOff(String name) {
    return '$name ha disattivato';
  }

  @override
  String get chatTtlYouOff => 'Hai disattivato';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name ha scelto: $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Hai scelto: $choice';
  }

  @override
  String get chatTtlReplaced => 'Sostituito';

  @override
  String get chatDecline => 'Rifiuta';

  @override
  String get chatAccept => 'Accetta';

  @override
  String chatWaitingFor(String name) {
    return 'In attesa di $name';
  }

  @override
  String get chatNotChanged => 'Non cambiato';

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
      other: '$countString visioni rimaste',
      one: '1 visione rimasta',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Invio…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString volte',
      two: 'due volte',
      one: 'una volta',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Consegnato';

  @override
  String chatDeliveredOpens(String times) {
    return 'Consegnato · si apre $times';
  }

  @override
  String get chatOpened => 'Aperto';

  @override
  String get chatSeenLocked => 'Visto · bloccato';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Visto $seen/$limit · bloccato';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Visto $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit visti · $left';
  }

  @override
  String get chatTapDownload => 'Tocca per scaricare';

  @override
  String get chatDownloadsOnline => 'Si scarica quando sei online';

  @override
  String chatLoadingPct(String percent) {
    return 'Caricamento… $percent%';
  }

  @override
  String get chatLoading => 'Caricamento…';

  @override
  String get chatTapView => 'Tocca per vedere';

  @override
  String get chatTapViewPhoto => 'Tocca per vedere la foto';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString foto non inviate · tocca per riprovare',
      one: '1 foto non inviata · tocca per riprovare',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'In attesa di internet';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Invio di $countString foto…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Invio $number di $total…';
  }

  @override
  String get chatRemove => 'Togli';

  @override
  String get chatStopSending => 'Interrompi invio';

  @override
  String chatTapRetry(String error) {
    return '$error · Tocca per riprovare';
  }

  @override
  String get chatWaiting => 'In attesa…';

  @override
  String chatPreparing(String percent) {
    return 'Preparazione… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Invio… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Vocale · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Foto',
      'voice': '🎤 Messaggio vocale',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Messaggio eliminato';

  @override
  String get chatSaved => 'Salvato';

  @override
  String get chatSeen => 'Visto';

  @override
  String chatTtlTip(String label) {
    return 'Messaggi a scomparsa: $label';
  }

  @override
  String get chatCancelReply => 'Annulla risposta';

  @override
  String get chatSendSnapTip => 'Invia uno snap a scomparsa';

  @override
  String callLengthSec(String s) {
    return '$s s';
  }

  @override
  String callLengthMin(String m) {
    return '$m min';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m min $s s';
  }

  @override
  String callLengthHr(String h) {
    return '$h h';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h h $m min';
  }

  @override
  String get chatSaveToPhone => 'Salva sul telefono';

  @override
  String get chatKept =>
      'I messaggi vengono conservati. Tocca per farli sparire.';

  @override
  String get chatGoViewed =>
      'I messaggi spariscono una volta visti e chiusa la chat.';

  @override
  String chatGoAfter(String label) {
    return 'I messaggi spariscono dopo $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Ehi, amore 💜';

  @override
  String get chatStarterThinking => 'Ti penso 🥰';

  @override
  String get chatStarterDay => 'Come va la giornata?';

  @override
  String get chatStarterHeyFriend => 'Ehi, tu 👋';

  @override
  String get chatStarterGuess => 'Indovina cos’è successo 😄';

  @override
  String chatSayHi(String name) {
    return 'Saluta $name';
  }

  @override
  String get chatOnlyTwo =>
      'Solo voi due. Nessun altro può vedere questa chat.';

  @override
  String get chatNewest => 'Messaggi più recenti';

  @override
  String get snapNoCamera => 'Questo telefono non ha una fotocamera';

  @override
  String get snapAllowCamera =>
      'Consenti la fotocamera nelle Impostazioni per inviare uno snap';

  @override
  String get snapAllowMic =>
      'Consenti il microfono nelle Impostazioni per inviare uno snap';

  @override
  String get snapCameraFailed => 'Non è stato possibile avviare la fotocamera';

  @override
  String get snapTapStart => 'Tocca per iniziare, tocca di nuovo per fermare';

  @override
  String get commonOpenSettings => 'Apri Impostazioni';

  @override
  String get commonClose => 'Chiudi';

  @override
  String snapSeconds(String seconds) {
    return 'Snap di $seconds s';
  }

  @override
  String get snapStop => 'Ferma registrazione';

  @override
  String get snapStart => 'Avvia registrazione';

  @override
  String get snapSwitch => 'Cambia fotocamera';

  @override
  String get snapTapStop => 'Tocca per fermare';

  @override
  String snapTapRecord(String seconds) {
    return 'Tocca per registrare, fino a $seconds secondi';
  }

  @override
  String get photoCamera => 'Fotocamera';

  @override
  String get photoGallery => 'Galleria';

  @override
  String get photoStaysHint => 'Resta nella chat come ogni altro messaggio.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name può aprirla $times, poi si blocca. Non può salvarla, e saprai se fa uno screenshot.';
  }

  @override
  String get photoNoLimit => 'Nessun limite';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'volte',
      one: 'volta',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'Vedi $times';
  }

  @override
  String get photoSend => 'Invia foto';

  @override
  String get snapSendTitle => 'Invia uno snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name può guardarlo $times, poi sparisce. Non può salvarlo, e saprai se fa uno screenshot.';
  }

  @override
  String get snapSend => 'Invia snap';

  @override
  String get snapOpenFailed => 'Non è stato possibile aprirlo. Riprova.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap da $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Foto da $name';
  }

  @override
  String get snapLast => 'Ultima volta, poi sparisce';

  @override
  String get photoLast => 'Ultima visione, poi si blocca 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dopo questa restano $countString visioni',
      one: 'Dopo questa resta 1 visione',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · tocca per chiudere';
  }

  @override
  String get voiceCancel => 'Annulla registrazione';

  @override
  String get voiceSend => 'Invia messaggio vocale';

  @override
  String get voiceFailed =>
      'Non è stato possibile riprodurre il messaggio vocale';

  @override
  String get voicePause => 'Pausa';

  @override
  String get voicePlay => 'Riproduci messaggio vocale';

  @override
  String voiceSpeed(String speed) {
    return 'Velocità di riproduzione $speed';
  }

  @override
  String get cameraOffTitle => 'La fotocamera è disattivata per Duosy';

  @override
  String get cameraOffBody =>
      'Attiva la fotocamera per Duosy nelle Impostazioni per scattare una foto.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name ha reagito $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return 'Anche $name ha reagito $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'Togli reazione $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'Reagisci con $emoji';
  }

  @override
  String get replyLove => 'Lo adoro 😍';

  @override
  String get replyMissFriend => 'Mi manchi 🤗';

  @override
  String get replyMissCouple => 'Mi manchi 💕';

  @override
  String get replyHaha => 'Ahah 😂';

  @override
  String get replyCallMe => 'Mi chiami? 📞';

  @override
  String get replyAww => 'Che dolce 🥺';

  @override
  String get replySame => 'Anch’io! ✨';

  @override
  String get sendQueued =>
      'Nessuna connessione. Partirà da solo quando torni online 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Inviato a $name $emoji';
  }

  @override
  String get replyFromSecret => 'Da un ammiratore segreto 🕵️';

  @override
  String replyFrom(String name) {
    return 'Da $name';
  }

  @override
  String get replyNothing => 'Ancora niente';

  @override
  String get replyNothingHint =>
      'Quando ti manda qualcosa, appare qui e sul tuo widget.';

  @override
  String get replyQuick => 'Risposta rapida';

  @override
  String get replyHeart => 'Invia un cuore';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Bestie',
      'Love': 'Amore',
      'Fun': 'Divertenti',
      'Cozy': 'Coccole',
      'other': 'Stagionali',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Un’altra foto';

  @override
  String get sendAnotherHint => 'Gli adesivi e la didascalia restano.';

  @override
  String get sendLocationBuild =>
      'La posizione non è pronta in questa versione: chiudi l’app e avviala di nuovo.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Non è stato possibile aprire fotocamera o posizione ($error).';
  }

  @override
  String get sendLocationNotFound => 'Non troviamo la tua posizione. Riprova.';

  @override
  String get sendAnonymous =>
      'Inviato in anonimo 🕵️ Svelalo dai Ricordi quando vuoi';

  @override
  String sendDone(String name, String emoji) {
    return 'Inviato al widget di $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Oggi ne hai inviati $countString';
  }

  @override
  String sendLimitAd(String number) {
    return 'Invii illimitati con Duosy Plus, per tutti e due. Oppure guarda un breve annuncio per averne altri $number oggi.';
  }

  @override
  String get sendLimitTomorrow =>
      'Invii illimitati con Duosy Plus, per tutti e due. Oppure inviane altri domani.';

  @override
  String sendWatchAd(String number) {
    return 'Guarda un annuncio: +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number invii sbloccati per oggi';
  }

  @override
  String get sendSaveMemories => 'Salva anche nei Ricordi';

  @override
  String get sendSecret => 'Invia come ammiratore segreto 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name non vedrà che viene da te finché non ti sveli';
  }

  @override
  String sendToWidget(String name) {
    return 'Invia al widget di $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Oggi ne restano $left su $total';
  }

  @override
  String get sendNote => 'Biglietto';

  @override
  String get sendDoodle => 'Disegno';

  @override
  String get sendLocation => 'Posizione';

  @override
  String get sendPhotoHint =>
      'Pizzica per ridimensionare, trascina per spostare, tocca due volte per adattare o riempire';

  @override
  String get sendStickerHint =>
      'Trascina gli adesivi per spostarli, pizzica per ridimensionarli, tieni premuto per toglierli';

  @override
  String get sendShareMoment => 'Condividi un momento';

  @override
  String get sendRotate => 'Ruota';

  @override
  String get sendAddSticker => 'Aggiungi adesivo';

  @override
  String get sendOtherPhoto => 'Scegli un’altra foto';

  @override
  String get sendPenSize => 'Spessore penna';

  @override
  String get sendEraser => 'Gomma';

  @override
  String get sendDrawOver => 'Disegna su una foto';

  @override
  String get sendRemovePhoto => 'Togli foto';

  @override
  String get sendWhere => 'Mostra dove sei';

  @override
  String get sendWhereHint => 'Scatta una foto: aggiungiamo noi luogo e ora.';

  @override
  String get sendOpenCamera => 'Apri fotocamera';

  @override
  String get sendUpdateLocation => 'Aggiorna posizione';

  @override
  String get sendRetake => 'Scatta di nuovo';

  @override
  String get sendFinding => 'Ricerca della posizione…';

  @override
  String get sendNoLocation => 'Posizione non disponibile';

  @override
  String get sendHere => 'Ora sono qui';

  @override
  String get sendPenColour => 'Colore penna';

  @override
  String get sendCaption => 'Aggiungi una didascalia';

  @override
  String get sendWriteSweet => 'Scrivi qualcosa di dolce…';

  @override
  String sendBackground(String name) {
    return 'Sfondo $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Tondo',
      'serif': 'Con grazie',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Ricordi';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Foto',
      'note': 'Biglietto',
      'doodle': 'Disegno',
      'location': 'Posizione',
      'other': 'Ricordo',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Ahah lo adoro 😂';

  @override
  String get memStart => 'Il vostro album inizia qui';

  @override
  String get memStartBody =>
      'Tutto quello che vi mandate resta qui, mese per mese.';

  @override
  String get memSend => 'Invia qualcosa';

  @override
  String get memAdmirer => 'Un ammiratore segreto 🕵️';

  @override
  String get commonShare => 'Condividi';

  @override
  String get memTakeBack => 'Ritira';

  @override
  String get memTakeBackTitle => 'Vuoi ritirarlo?';

  @override
  String memTakeBackBody(String name) {
    return 'Sparisce per tutti e due, e dal widget di $name.';
  }

  @override
  String get memTakenBack => 'Ritirato';

  @override
  String get memNotFound => 'Non trovato';

  @override
  String get memYouRevealed => 'Ora sa che eri tu 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Il tuo ammiratore segreto era $name 💘';
  }

  @override
  String get memGuess => 'Da un ammiratore segreto… chi sarà? 👀';

  @override
  String get memSentSecret => 'Inviato in anonimo · Svela che eri tu';

  @override
  String get memRevealTitle => 'Vuoi svelarti?';

  @override
  String memRevealBody(String name) {
    return '$name scoprirà che veniva da te.';
  }

  @override
  String get memReveal => 'Svela';

  @override
  String get memRevealed => 'Segreto svelato! 💘';

  @override
  String get calTitle => 'Il nostro calendario';

  @override
  String get commonAdd => 'Aggiungi';

  @override
  String get calComingUp => 'In arrivo';

  @override
  String get calTodayBang => 'Oggi!';

  @override
  String get calNothing => 'Niente in programma';

  @override
  String get calNothingHint => 'Tocca per organizzare qualcosa insieme 💫';

  @override
  String get calPlanSomething => 'Organizza qualcosa';

  @override
  String get calPrevMonth => 'Mese precedente';

  @override
  String get calNextMonth => 'Mese successivo';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eventi',
      one: '1 evento',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time per $name';
  }

  @override
  String get calDeleteTitle => 'Eliminarlo?';

  @override
  String calDeleteBody(String title) {
    return '“$title” verrà tolto per tutti e due.';
  }

  @override
  String calUntilIn(String date) {
    return 'fino al $date';
  }

  @override
  String get calAllDay => 'Tutto il giorno';

  @override
  String get calAllDayIn => 'tutto il giorno';

  @override
  String get calEveryYearIn => 'ogni anno';

  @override
  String get calOnlineIn => 'online';

  @override
  String get calInPersonIn => 'di persona';

  @override
  String calDaysShort(String days) {
    return '$days g';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Elimina $title';
  }

  @override
  String get unitMin => 'min';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ore',
      one: 'ora',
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
      other: 'giorni',
      one: 'giorno',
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
      other: 'settimane',
      one: 'settimana',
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
      other: '$countString minuti',
      one: '1 minuto',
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
      other: '$countString ore',
      one: '1 ora',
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
      other: '$countString settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'All’ora dell’evento';

  @override
  String get remindOnDay => 'Il giorno stesso';

  @override
  String get remindAtTimeIn => 'all’ora dell’evento';

  @override
  String get remindOnDayIn => 'il giorno stesso';

  @override
  String remindBefore(String span) {
    return '$span prima';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni prima alle $time',
      one: 'Il giorno prima alle $time',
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
      other: '$countString giorni prima alle $time',
      one: 'il giorno prima alle $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when alle $clock';
  }

  @override
  String get remindTitle => 'Avvisaci prima';

  @override
  String remindNow(String when, String again) {
    return 'Ora: $when, e di nuovo $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Riceverete entrambi una notifica, e di nuovo $again.';
  }

  @override
  String get remindCustom => 'Personalizzato';

  @override
  String remindWholeDays(String when) {
    return 'I promemoria di tutto il giorno vanno a giorni interi: $when';
  }

  @override
  String get calPickEmoji => 'Scegli un’emoji';

  @override
  String get calPickEmojiHint =>
      'Appare sul calendario e sul conto alla rovescia';

  @override
  String get calPlanWhat => 'Cosa fate?';

  @override
  String get calChangeEmoji => 'Cambia emoji';

  @override
  String get calPlaceOnline => 'Link o app della chiamata (facoltativo)';

  @override
  String get calPlace => 'Dove (facoltativo)';

  @override
  String get calSetNotes => 'Note';

  @override
  String get calSetYearly => 'Ogni anno';

  @override
  String get calSetCountdown => 'Conto alla rovescia';

  @override
  String get calMoreDate => 'Note, ripetizione, conto alla rovescia';

  @override
  String get calMoreAll => 'Luogo, note, ripetizione, conto alla rovescia';

  @override
  String get calNameFirst => 'Prima dagli un nome';

  @override
  String get calHintDate => 'Cena da Luigi';

  @override
  String get calHintTrip => 'Viaggio a Parigi';

  @override
  String get calHintCall => 'Chiamata lunga';

  @override
  String get calHintBirthday => 'Compleanno di Sara';

  @override
  String get calHintOther => 'Cosa succede?';

  @override
  String get calAddOurs => 'Aggiungi al nostro calendario';

  @override
  String get commonEdit => 'Modifica';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Organizza un’uscita',
      'other': 'Organizza un appuntamento',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Aggiungi al calendario';

  @override
  String get calPassed => 'È già passato. Tocca per cambiarlo.';

  @override
  String calTheirsNote(String theirs) {
    return 'Per l’altra persona: $theirs. I promemoria arrivano a entrambi nello stesso momento.';
  }

  @override
  String get calInPerson => 'Di persona';

  @override
  String get calOnline => 'Online';

  @override
  String get calRemindUs => 'Avvisaci';

  @override
  String get calAlarm => 'Suona come sveglia';

  @override
  String get calAlarmHint => 'I due telefoni suonano finché non si ferma';

  @override
  String calRings(String when) {
    return 'I vostri telefoni suonano $when, anche senza internet.';
  }

  @override
  String calNotified(String when) {
    return 'Riceverete entrambi una notifica $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Riceverete entrambi una notifica $when, e di nuovo $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'Quel giorno alle $clock si apre anche sui vostri schermi, senza suono.';
  }

  @override
  String get calOpensTime =>
      'All’ora giusta si apre anche sui vostri schermi, senza suono.';

  @override
  String get calMore => 'Altre opzioni';

  @override
  String get calRepeats => 'Si ripete ogni anno';

  @override
  String get calRepeatsHint => 'Compleanni, anniversari';

  @override
  String get calShowCountdown => 'Mostra come conto alla rovescia';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il piano gratuito include $countString conti alla rovescia',
      one: 'Il piano gratuito include 1 conto alla rovescia',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'Grande nella Home e nel widget del conto alla rovescia';

  @override
  String get calNotesHint => 'Note (facoltative)';

  @override
  String get remindTooClose =>
      'È troppo vicino: riceverete il promemoria quel giorno';

  @override
  String get remindPassed => 'È già passato';

  @override
  String get remindHelpOn => 'Avvisaci il';

  @override
  String get remindHelpAt => 'Avvisaci alle';

  @override
  String get remindErrBefore => 'Scegli un momento prima dell’evento';

  @override
  String get remindErrMax => 'Scegli al massimo 60 giorni prima';

  @override
  String get remindErrPassed => 'Quel momento è già passato';

  @override
  String get remindErrMidnight => 'Scegli un orario dopo mezzanotte';

  @override
  String get remindAskDays => 'Quanti giorni prima volete ricevere un avviso?';

  @override
  String get remindAskLong => 'Quanto tempo prima volete ricevere un avviso?';

  @override
  String get remindLongHint => 'Quanto prima';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'minuti',
      'hours': 'ore',
      'other': 'giorni',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Scegli al massimo 60 giorni';

  @override
  String get remindOrDay => 'Oppure scegli giorno e ora';

  @override
  String get remindOrDate => 'Oppure scegli data e ora';

  @override
  String get commonSet => 'Imposta';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Romantico',
      'hangout': 'Uscita',
      'meetup': 'Incontro',
      'trip': 'Viaggio',
      'call': 'Chiamata',
      'birthday': 'Compleanno',
      'anniversary': 'Anniversario',
      'other': 'Altro',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'Quando?';

  @override
  String get whenTime => 'A un’ora precisa';

  @override
  String get whenDays => 'Più giorni';

  @override
  String whenFrom(String date) {
    return 'Dal $date';
  }

  @override
  String whenUntil(String date) {
    return 'Al $date';
  }

  @override
  String get whenHour => 'Ora';

  @override
  String get whenMinute => 'Minuti';

  @override
  String get opensReady => 'Pronta da aprire';

  @override
  String opensWhen(String when) {
    return 'Si apre $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Si apre per $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'tra $minutes min';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $countString giorni',
      one: 'tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'oggi alle $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'domani alle $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day alle $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time ora sua';
  }

  @override
  String get photoAdd => 'Aggiungi una foto';

  @override
  String get photoChange => 'Cambia foto';

  @override
  String get capsuleFailed =>
      'Non è stato possibile aprirla. Riprova più tardi.';

  @override
  String get lettersTitle => 'Lettere dal futuro';

  @override
  String get lettersEmpty => 'Scrivi al futuro';

  @override
  String lettersEmptyBody(String name) {
    return 'Sigilla una lettera, una foto o una promessa per $name. Si apre il giorno che scegli tu: un anniversario, un viaggio o un martedì qualsiasi.';
  }

  @override
  String get lettersWrite => 'Scrivi una lettera';

  @override
  String lettersForYou(String name) {
    return 'Per te da $name';
  }

  @override
  String letterFrom(String name) {
    return 'Una lettera da $name';
  }

  @override
  String letterFor(String name) {
    return 'Una lettera per $name';
  }

  @override
  String letterOpened(String date) {
    return 'Aperta il $date';
  }

  @override
  String get lettersByYou => 'Scritte da te';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name l’ha letta il $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Consegnata: in attesa che $name la apra';
  }

  @override
  String get letterTitleMiss => 'Apri quando ti manco';

  @override
  String get letterTitleSad => 'Apri quando sei triste';

  @override
  String get letterTitleSleep => 'Apri quando non riesci a dormire';

  @override
  String get letterTitleFriends => 'Apri al nostro amiciversario';

  @override
  String get letterTitleCouple => 'Apri al nostro anniversario';

  @override
  String get letterTitleLaugh => 'Apri quando hai bisogno di ridere';

  @override
  String get letterTitleBirthday => 'Apri il giorno del tuo compleanno';

  @override
  String get letterTomorrow => 'Domani';

  @override
  String get letterInWeek => 'Tra una settimana';

  @override
  String get letterInMonth => 'Tra un mese';

  @override
  String get letterInYear => 'Tra un anno';

  @override
  String get letterOurFriends => 'Il nostro amiciversario 👯';

  @override
  String get letterOurCouple => 'Il nostro anniversario 💞';

  @override
  String get letterWhenHelp => 'Quando deve aprirsi?';

  @override
  String get letterFuture => 'Scegli un momento nel futuro';

  @override
  String get letterChoose => 'Scegli quando si apre';

  @override
  String letterSealed(String emoji, String when) {
    return 'Sigillata $emoji si apre $when';
  }

  @override
  String get letterEnvelope => 'Sulla busta';

  @override
  String get letterYours => 'La tua lettera';

  @override
  String letterDear(String name) {
    return 'Per $name,';
  }

  @override
  String get letterPhoto => 'Metti una foto dentro';

  @override
  String get letterWhen => 'Quando si apre?';

  @override
  String get letterPickDate => 'Scegli una data';

  @override
  String get letterSeal => 'Sigilla la lettera';

  @override
  String letterSealHint(String name) {
    return '$name vedrà la busta, ma non cosa c’è dentro, finché non si apre.';
  }

  @override
  String get letterTitle => 'Lettera';

  @override
  String get letterGone => 'Questa lettera non c’è più';

  @override
  String get letterGoneBody =>
      'È stata eliminata, quindi qui non c’è niente da aprire.';

  @override
  String get letterMe => 'Io';

  @override
  String letterYoursFor(String name) {
    return 'La tua lettera per $name';
  }

  @override
  String get letterDelete => 'Elimina lettera';

  @override
  String get letterDeleteTitle => 'Eliminare questa lettera?';

  @override
  String letterDeleteBody(String name) {
    return '$name non la riceverà.';
  }

  @override
  String get letterYou => 'tu';

  @override
  String get letterShare => 'Condividi questa lettera';

  @override
  String get letterNoPeek => 'Non sbirciare! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n g';
  }

  @override
  String letterLeftHours(String n) {
    return '$n h';
  }

  @override
  String letterLeftMin(String n) {
    return '$n min';
  }

  @override
  String letterSealedUntil(String date) {
    return 'Sigillata fino al $date';
  }

  @override
  String letterToGo(String left) {
    return 'Mancano $left';
  }

  @override
  String letterWritten(String date) {
    return 'Scritta il $date';
  }

  @override
  String get letterOpen => 'Apri la lettera';

  @override
  String letterShareText(String emoji, String url) {
    return 'Una lettera che ha aspettato il suo giorno $emoji\nDuosy è un’app per coppie e migliori amici: scrivi una lettera ora e si apre il giorno che scegli tu. Provala con la tua persona: $url';
  }

  @override
  String get letterSharePicture => 'Questa è l’immagine che si vedrà';

  @override
  String get plusBanner =>
      'Invii illimitati e altro con Duosy Plus, per tutti e due ✨';

  @override
  String get todoNewList => 'Nuova lista';

  @override
  String get todoEditList => 'Modifica lista';

  @override
  String get todoNewListHint => 'Spesa, viaggio, casa… una lista per ogni cosa';

  @override
  String get todoEditListHint => 'Cambia il nome o scegli un’altra emoji';

  @override
  String get todoListExample => 'Spesa, Valigia…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Salva lista';

  @override
  String get todoDeleteList => 'Elimina lista';

  @override
  String commonDeleteNamed(String title) {
    return 'Eliminare “$title”?';
  }

  @override
  String get todoDeleteListBody =>
      'Vengono eliminate anche le sue attività, per tutti e due.';

  @override
  String get todoTitle => 'Le nostre cose da fare';

  @override
  String get todoNewTask => 'Nuova attività';

  @override
  String get todoEditTask => 'Modifica attività';

  @override
  String get todoForWho => 'Per te, per l’altra persona o per tutti e due';

  @override
  String get todoShowAll => 'Mostra tutto';

  @override
  String get todoShowMine => 'Mostra solo le mie';

  @override
  String get commonAll => 'Tutte';

  @override
  String get todoToDo => 'Da fare';

  @override
  String todoForYou(String num) {
    return '$num per te';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num in ritardo';
  }

  @override
  String get todoAllDone => 'Tutto fatto!';

  @override
  String todoLeft(String num) {
    return '$num da fare';
  }

  @override
  String get todoTeamwork => 'Qui non resta nulla. Bel lavoro di squadra 💜';

  @override
  String get todoJustYours => 'Solo le tue attività';

  @override
  String get todoTogether => 'Spuntatele insieme';

  @override
  String get todoNoneYou => 'Niente per te!';

  @override
  String get todoNone => 'Niente da fare!';

  @override
  String get todoNoneBody =>
      'Aggiungi un’attività per te, per l’altra persona o per tutti e due.';

  @override
  String get todoBoth => 'Entrambi';

  @override
  String get todoFirst => 'Aggiungi la prima attività';

  @override
  String get commonAllDoneHere => 'Qui è tutto fatto';

  @override
  String get todoTicked => 'Tutto su questa lista è spuntato';

  @override
  String todoDoneCount(String num) {
    return 'Fatte ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'In ritardo · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Fatto da $name';
  }

  @override
  String get todoMarkUndone => 'Segna come non fatta';

  @override
  String get todoMarkDone => 'Segna come fatta';

  @override
  String get todoAdd => 'Aggiungi un’attività';

  @override
  String get todoWeekend => 'Questo fine settimana';

  @override
  String get todoWhat => 'Cosa c’è da fare?';

  @override
  String get todoList => 'Lista';

  @override
  String get todoWho => 'Chi se ne occupa?';

  @override
  String get commonWhen => 'Quando?';

  @override
  String get todoNoDate => 'Nessuna data';

  @override
  String get todoAddTask => 'Aggiungi attività';

  @override
  String get todoDeleteTask => 'Elimina attività';

  @override
  String get wishTitle => 'Desideri';

  @override
  String get wishTogether => 'Insieme';

  @override
  String get wishGifts => 'Regali';

  @override
  String get wishIdeas => 'Idee da provare';

  @override
  String get wishNothing => 'Ancora niente qui';

  @override
  String get wishAddBelow => 'Aggiungine uno con il pulsante qui sotto';

  @override
  String get wishAllDone =>
      'Avete fatto insieme tutto quello che c’era in lista';

  @override
  String wishTheirs(String name) {
    return '$name desidera';
  }

  @override
  String get wishHint => 'Fai capire che questa lista esiste 😉';

  @override
  String get wishYours => 'Tu desideri';

  @override
  String get wishAddLove => 'Aggiungi le cose che ti piacerebbe ricevere';

  @override
  String wishOnlyYou(String name) {
    return 'Puoi modificarli solo tu. $name vede la lista.';
  }

  @override
  String get wishDreamsDone => 'Tutti i sogni realizzati!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString idee da provare',
      one: '1 idea da provare',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Sceglietene una e realizzatela 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '$num fatte insieme finora $emoji';
  }

  @override
  String get wishSecretTitle => 'Lista regali segreta 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name può segnare in segreto un regalo come “Ci penso io”. Non vedrai mai quale.';
  }

  @override
  String get wishDream => 'Sognate cose da fare';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Ristoranti da provare, posti da vedere, idee per uscire, esperienze. Aggiungetele qui e spuntatele insieme.',
      'other': 'Ristoranti da provare, posti da vedere, idee per appuntamenti, esperienze. Aggiungetele qui e spuntatele insieme.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Aggiungi un desiderio';

  @override
  String get wishOrStart => 'Oppure inizia con…';

  @override
  String wishDoneTogether(String num) {
    return 'Fatte insieme ($num)';
  }

  @override
  String get wishClaimed => 'Ci pensi tu 🤫';

  @override
  String get wishClaim => 'Ci penso io';

  @override
  String get wishGot => 'Ricevuto 🎉';

  @override
  String get wishDone => 'Fatto ✓';

  @override
  String get wishIGot => 'L’ho ricevuto';

  @override
  String get wishWeDid => 'Ce l’abbiamo fatta!';

  @override
  String get commonOpenLink => 'Apri link';

  @override
  String get wishAddGift => 'Aggiungi un regalo desiderato';

  @override
  String get wishDeleteTitle => 'Eliminare questo desiderio?';

  @override
  String get commonRemovedBoth => 'Viene tolto per tutti e due.';

  @override
  String get wishNewGift => 'Nuovo regalo desiderato';

  @override
  String get wishNew => 'Nuovo desiderio';

  @override
  String get wishGiftIdea => 'Idea regalo';

  @override
  String get wishEdit => 'Modifica desiderio';

  @override
  String get wishKind => 'Di che tipo?';

  @override
  String get wishGiftForMe => 'Regalo per me';

  @override
  String get wishOnlyYouTitle => 'Puoi modificarlo solo tu';

  @override
  String wishCanSay(String name) {
    return '$name può dire in segreto “Ci penso io”.';
  }

  @override
  String get wishWhatGift => 'Cosa ti piacerebbe ricevere?';

  @override
  String get wishWhichRestaurant => 'Quale ristorante?';

  @override
  String get wishWhereTo => 'Dove si va?';

  @override
  String get wishWhatIsIt => 'Cos’è?';

  @override
  String get wishNotes => 'Note (taglia, colore, perché…)';

  @override
  String get wishLink => 'Link (facoltativo)';

  @override
  String get wishPrice => 'Prezzo (facoltativo)';

  @override
  String get wishAddTo => 'Aggiungi ai desideri';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Che tipo di uscita?',
      'other': 'Che tipo di appuntamento?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Scegli un’idea o inventane una tua';

  @override
  String get dateGoalHangout => 'Il vostro obiettivo di uscite';

  @override
  String get dateGoalDate => 'Il vostro obiettivo di appuntamenti';

  @override
  String get dateOftenHangout => 'Quanto spesso volete uscire insieme?';

  @override
  String get dateOftenDate => 'Quanto spesso volete un appuntamento insieme?';

  @override
  String get datePerWeek => 'A settimana';

  @override
  String get datePerMonth => 'Al mese';

  @override
  String get dateFewer => 'Meno';

  @override
  String get dateMore => 'Di più';

  @override
  String get dateSaveGoal => 'Salva obiettivo';

  @override
  String get dateRemoveGoal => 'Togli obiettivo';

  @override
  String get dateHangouts => 'Uscite';

  @override
  String get dateNight => 'Appuntamenti';

  @override
  String get dateThisMonth => 'questo mese';

  @override
  String get dateHangoutsIn => 'uscite';

  @override
  String get dateDatesIn => 'appuntamenti';

  @override
  String get dateSoFar => 'appuntamenti finora';

  @override
  String get dateAvg => 'voto medio';

  @override
  String get dateHow => 'Com’è andata?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Vota l’uscita, solo per voi due',
      'other': 'Vota l’appuntamento, solo per voi due',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Calendario';

  @override
  String get dateOurHangouts => 'Le nostre uscite';

  @override
  String get dateOurDates => 'I nostri appuntamenti';

  @override
  String get datePlanHangout => 'Organizza un’uscita';

  @override
  String get datePlanDate => 'Organizza un appuntamento';

  @override
  String get dateSetHangout => 'Imposta un obiettivo di uscite';

  @override
  String get dateSetDate => 'Imposta un obiettivo di appuntamenti';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Per esempio un’uscita a settimana. Teniamo il conto insieme.',
      'other':
          'Per esempio un appuntamento a settimana. Teniamo il conto insieme.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Imposta obiettivo';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Obiettivo del mese raggiunto! $emoji',
      'other': 'Obiettivo della settimana raggiunto! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'altri $n in programma questo mese',
      'other': 'altri $n in programma questa settimana',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'ne mancano $n questo mese',
      'other': 'ne mancano $n questa settimana',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n mesi di fila',
      'other': '🔥 $n settimane di fila',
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
      other: '$countString uscite al mese',
      one: '1 uscita al mese',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString uscite a settimana',
      one: '1 uscita a settimana',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString appuntamenti al mese',
      one: '1 appuntamento al mese',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString appuntamenti a settimana',
      one: '1 appuntamento a settimana',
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
      other: '$countString cuori',
      one: '1 cuore',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Dev’essere stato bellissimo $emoji';
  }

  @override
  String get dateNoted => 'Grazie! Ce lo segniamo per la prossima volta';

  @override
  String get dateNoneHangout => 'Ancora nessuna uscita in programma';

  @override
  String get dateNoneDate => 'Ancora nessun appuntamento in programma';

  @override
  String get datePutIn => 'Scegli un’idea e mettila in calendario 💫';

  @override
  String get dateFromWish => 'Dai vostri desideri';

  @override
  String get dateIdeas => 'Idee';

  @override
  String get dateOwn => 'Una mia idea';

  @override
  String get surTitle => 'Sorprendimi';

  @override
  String surFor(String name) {
    return 'Sorprendi $name';
  }

  @override
  String get surForYou => 'Per te';

  @override
  String get surUnwrapped => 'Scartata';

  @override
  String get surSent => 'Inviate da te';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name l’ha scartata $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Consegnata il $date';
  }

  @override
  String surArrives(String when) {
    return 'Arriva a sorpresa $when';
  }

  @override
  String get surCallOffTitle => 'Annullare questa sorpresa?';

  @override
  String surCallOffBody(String name) {
    return 'Non arriverà. $name non ha mai saputo che era in arrivo.';
  }

  @override
  String get surCallOff => 'Annulla sorpresa';

  @override
  String get surCalledOff => 'Annullata';

  @override
  String surSentYou(String name) {
    return '$name ti ha mandato una sorpresa!';
  }

  @override
  String get surTap => 'Tocca per scartare';

  @override
  String surFrom(String name, String emoji) {
    return 'Da $name $emoji';
  }

  @override
  String get surHeartBack => 'Rispondi con un cuore';

  @override
  String get surScheduled => 'Programmata 🤫 Non se l’aspetta proprio';

  @override
  String get surSentToast => 'Sorpresa inviata 🎁';

  @override
  String surNoteFor(String name) {
    return 'Un biglietto segreto per $name…';
  }

  @override
  String get surPickPhoto => 'Scegli una foto';

  @override
  String get surMessage => 'Aggiungi un messaggio (facoltativo)';

  @override
  String get surCompliment => 'Scrivi un complimento';

  @override
  String get surOrPick => 'Oppure scegline uno';

  @override
  String get surNow => 'Subito';

  @override
  String get surThem => 'A sorpresa';

  @override
  String surRandom(String name) {
    return 'Arriva in un momento a caso nelle prossime 24 ore. $name non saprà quando.';
  }

  @override
  String surStraight(String name) {
    return '$name la riceve subito.';
  }

  @override
  String get surSchedule => 'Programma la sorpresa';

  @override
  String get surSend => 'Invia la sorpresa';

  @override
  String get timeFriends => 'La linea del tempo della nostra amicizia';

  @override
  String get timeLove => 'La linea del tempo del nostro amore';

  @override
  String get timeFriendsHint =>
      'Aggiungete i momenti che contano: il giorno in cui vi siete conosciuti, il primo viaggio, le serate che vi fanno ancora ridere. Potete aggiungerli e modificarli entrambi.';

  @override
  String get timeLoveHint =>
      'Aggiungete i momenti che contano: la prima conversazione, il primo appuntamento, i viaggi, il giorno in cui è cambiato tutto. Potete aggiungerli e modificarli entrambi.';

  @override
  String get timeAdd => 'Aggiungi un momento';

  @override
  String get timeDelete => 'Eliminare questo momento?';

  @override
  String get commonGoneBoth => 'Sparisce per tutti e due.';

  @override
  String get timeEdit => 'Modifica momento';

  @override
  String get timeNew => 'Nuovo momento';

  @override
  String get timeWhat => 'Cos’è successo?';

  @override
  String get timeStory => 'La storia (facoltativa)';

  @override
  String get timeAddOurs => 'Aggiungi alla nostra linea del tempo';

  @override
  String get timeTapDate => 'Tocca per cambiare la data';

  @override
  String get togTitle => 'Insieme';

  @override
  String get togQuestion => 'Domanda del giorno';

  @override
  String get togNewEvery => 'Una nuova domanda ogni mattina';

  @override
  String get togRevealedAnswers => 'Svelate: guarda le due risposte';

  @override
  String commonWaitingFor(String name) {
    return 'In attesa di $name';
  }

  @override
  String get togKnowMe => 'Quanto mi conosci?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giochi ti aspettano',
      one: '1 gioco ti aspetta',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Rispondi su di te, $name indovina';
  }

  @override
  String get togAdmirer => 'Ammiratore segreto';

  @override
  String togAdmirerBody(String name) {
    return 'Manda a $name un biglietto o una foto in anonimo e svelati più tardi';
  }

  @override
  String get togPast => 'Domande passate';

  @override
  String get commonSeeAll => 'Vedi tutto';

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
      other: '$countString nuovi messaggi da $name',
      one: '1 nuovo messaggio da $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'Messaggi, foto e vocali, solo per voi due';

  @override
  String get togNightRitual => 'Rito della buonanotte';

  @override
  String get togBothSaid => 'Vi siete dati la buonanotte 💫';

  @override
  String togSaidTurn(String name) {
    return '$name ha detto buonanotte. Tocca a te!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Buonanotte, momenti belli e un abbraccio',
      'other': 'Buonanotte, momenti belli e un bacio',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 motivi per cui ti amo';

  @override
  String get reasonsSpecial => '100 motivi per cui sei speciale';

  @override
  String togNewReason(String name) {
    return 'Un nuovo motivo da $name ti aspetta!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num su 100 da $name · se ne apre uno al giorno';
  }

  @override
  String get togLetters => 'Lettere dal futuro';

  @override
  String get togLetterOpened => 'Si è appena aperta una lettera per te!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lettere sigillate ti aspettano',
      one: '1 lettera sigillata ti aspetta',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Scrivi qualcosa che $name aprirà più avanti';
  }

  @override
  String get togToUnwrap => 'Hai una sorpresa da scartare!';

  @override
  String get togSurBody => 'Biglietti segreti, foto, complimenti e regali';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Prima chat, primo viaggio, ogni grande momento',
      'other': 'Prima chat, primo appuntamento, ogni grande momento',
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
      other: '$countString momenti finora',
      one: '1 momento finora',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Altarino dell’amicizia';

  @override
  String get shrineLove => 'Altarino dell’amore';

  @override
  String togShrineBuilt(String name) {
    return '$name ha creato un altarino per te ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Un piccolo spazio dedicato a $name';
  }

  @override
  String get alwaysTitle => 'Sempre con me';

  @override
  String get togCalendar => 'Il nostro calendario';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Uscite, viaggi, compleanni e conti alla rovescia',
      'other': 'Appuntamenti, viaggi, compleanni e conti alla rovescia',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'oggi';

  @override
  String get lowTomorrow => 'domani';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tra $countString giorni',
      one: 'tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n finora questo mese',
      'other': '$goal · $n finora questa settimana',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Prossimo: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Organizza un’uscita con $name, di persona o online',
      'other': 'Organizza un appuntamento con $name, di persona o online',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'Liste in comune per faccende, viaggi e programmi';

  @override
  String togOpen(String num) {
    return '$num aperte';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num aperte · $num2 per te';
  }

  @override
  String get insightsTitle => 'La nostra storia';

  @override
  String get togInsightsBody => 'Traguardi, umori e chi fa cosa';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Regali, ristoranti, viaggi e idee per uscire',
      'other': 'Regali, ristoranti, viaggi e idee per appuntamenti',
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
      other: '$countString desideri da realizzare',
      one: '1 desiderio da realizzare',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'La vostra pianta';

  @override
  String togStreak(String num, String num2) {
    return '🔥 Serie di $num giorni · record $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nuovi messaggi',
      one: '1 nuovo messaggio',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'Da $name';
  }

  @override
  String get togReadLetter => 'Leggi la tua lettera';

  @override
  String togLetterFrom(String name) {
    return 'Se n’è appena aperta una di $name';
  }

  @override
  String get togUnwrap => 'Scarta la tua sorpresa';

  @override
  String get togIsToday => 'È oggi';

  @override
  String get togYourTurn => 'Tocca a te giocare';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giochi con $name in attesa',
      one: '1 gioco con $name in attesa',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Rispondi alla domanda di oggi';

  @override
  String get togNightBack => 'Ricambia la buonanotte';

  @override
  String togAlready(String name) {
    return '$name l’ha già fatto';
  }

  @override
  String get togOpenReason => 'Apri il motivo di oggi';

  @override
  String togNewOne(String name) {
    return 'Uno nuovo da $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cose da fare per te',
      one: '1 cosa da fare per te',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Nella vostra lista in comune';

  @override
  String togSayMiss(String name) {
    return 'Di’ quanto ti manca $name';
  }

  @override
  String get togSecond => 'Ci vuole un secondo';

  @override
  String get togForToday => 'Per oggi';

  @override
  String get togPlay => 'Gioca';

  @override
  String get togLove => 'Ama';

  @override
  String get togPlan => 'Organizza';

  @override
  String get togBothPick => 'Scegliete entrambi quanto, poi svelate insieme';

  @override
  String get togWhoMore => 'Svelato: guarda a chi manca di più';

  @override
  String togWaitDots(String name) {
    return 'In attesa di $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name ha risposto. Tocca a te!';
  }

  @override
  String get togHowMiss => 'Quanto ti manco?';

  @override
  String get togCollect => 'Le domande con risposta si raccoglieranno qui.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie di $countString giorni',
      one: 'Serie di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Inizia una serie';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Record $best · $countString congelamenti rimasti',
      one: 'Record $best · 1 congelamento rimasto',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Inviate entrambi qualcosa oggi per iniziare';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Un congelamento ha coperto $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a e $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, coperti da un congelamento';
  }

  @override
  String plantStreak(String num) {
    return '🔥 Serie di $num giorni';
  }

  @override
  String get plantBest => 'Serie migliore';

  @override
  String get plantStage => 'Fase';

  @override
  String get plantFreezes => 'Congelamenti rimasti';

  @override
  String get plantToday => 'Oggi';

  @override
  String get plantYou => 'Tu ci sei';

  @override
  String plantThem(String name) {
    return '$name c’è';
  }

  @override
  String get plantCounts =>
      'Inviare qualcosa, toccare il cuore o rispondere alla domanda del giorno: vale tutto. Un giorno conta quando ci siete entrambi prima di mezzanotte.';

  @override
  String get plantFreezesTitle => 'Congelamenti della serie';

  @override
  String plantRefills(String date) {
    return 'Si ricaricano il $date';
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
          'Avete $countString congelamenti al mese$extra. Se saltate un giorno, ne viene usato uno da solo e la serie è salva. Quelli non usati non si accumulano.',
      one:
          'Avete 1 congelamento al mese$extra. Se saltate un giorno, viene usato da solo e la serie è salva. Quelli non usati non si accumulano.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 con Plus)';

  @override
  String get plantGetMore => 'Più congelamenti con Plus';

  @override
  String get plantMilestones => 'Traguardi';

  @override
  String get commonYear1 => '1 anno';

  @override
  String plantYears(String num) {
    return '🌸 $num anni';
  }

  @override
  String get plantHow => 'Come funziona la pianta?';

  @override
  String get plantThirsty =>
      'La vostra pianta ha sete. Fatevi vivi entrambi oggi per salvarla 💧';

  @override
  String get plantBloomKeep => 'Piena fioritura 🌸 Continuate la serie insieme';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Anno di fioritura $year: mancano $countString giorni 🌸',
      one: 'Anno di fioritura $year: manca 1 giorno 🌸',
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
      other: 'Ancora $countString giorni per la prossima fase: $stage',
      one: 'Ancora 1 giorno per la prossima fase: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'ieri';

  @override
  String plantEnded(String num, String day) {
    return 'La vostra serie di $num giorni è finita $day';
  }

  @override
  String get plantEndedBody =>
      'Non restavano congelamenti. La pianta mantiene la sua misura e la serie migliore è salva. Fatevi vivi entrambi oggi per salvarla.';

  @override
  String plantCovered(String day) {
    return 'Un congelamento ha coperto $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Nessuno ha perso nulla: la vostra serie di $num giorni è al sicuro.';
  }

  @override
  String get plantTodayCounts => 'Oggi conta!';

  @override
  String plantComeBack(String num) {
    return 'Tornate domani per arrivare a $num giorni.';
  }

  @override
  String get plantBothNeed => 'Dovete ancora farvi vivi entrambi.';

  @override
  String plantTheyIn(String name) {
    return '$name c’è. Tocca a te!';
  }

  @override
  String plantYouIn(String name) {
    return 'Tu ci sei. In attesa di $name.';
  }

  @override
  String get plantRevive => 'Salvate la pianta oggi';

  @override
  String get plantStart => 'Iniziate la serie oggi';

  @override
  String plantTimeLeft(String time) {
    return 'Oggi restano $time';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num h $num2 min';
  }

  @override
  String plantM(String num) {
    return '$num min';
  }

  @override
  String plantRisky(String who) {
    return '$who Nessun congelamento rimasto: se saltate oggi, la serie finisce.';
  }

  @override
  String plantSafe(String who) {
    return '$who Se saltate oggi, viene usato un congelamento da solo.';
  }

  @override
  String get plantG1 => 'Fatevi vivi ogni giorno, entrambi';

  @override
  String plantG1b(String name) {
    return 'Mandate una foto, un biglietto o un vocale, toccate il cuore o rispondete alla domanda del giorno. Il giorno conta quando tu E $name avete fatto una di queste cose prima di mezzanotte.';
  }

  @override
  String get plantG2 => 'La serie cresce di uno al giorno';

  @override
  String get plantG2b =>
      'Fare di più nello stesso giorno non aggiunge altro. Un giorno insieme = +1.';

  @override
  String get plantG3 => 'La pianta cresce a ogni traguardo';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 e 100 giorni, poi piena fioritura a 1 anno (365 giorni). Non rimpicciolisce mai.';

  @override
  String get plantG4 => 'Un promemoria alle 20';

  @override
  String get plantG4b =>
      'Se la serie è in corso e qualcuno non si è ancora fatto vivo, riceve un avviso gentile.';

  @override
  String get plantG5 => 'Giorno saltato? Vi salva un congelamento';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Un congelamento viene usato da solo e la serie è salva (solo che quel giorno non cresce). Avete 3 congelamenti al mese. Si ricaricano il giorno 1 e non si accumulano.',
      'other': 'Un congelamento viene usato da solo e la serie è salva (solo che quel giorno non cresce). Avete 1 congelamento (3 con Plus) al mese. Si ricaricano il giorno 1 e non si accumulano.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Finiti i congelamenti? La pianta ha sete';

  @override
  String get plantG6b =>
      'La serie torna a 0 e la pianta appassisce. Non muore mai, mantiene la sua misura e la serie migliore è salva. Fatevi vivi insieme il giorno dopo per salvarla. Ricresce quando la nuova serie raggiunge il prossimo traguardo.';

  @override
  String get plantG7 => 'Dopo un anno: anni di fioritura';

  @override
  String get plantG7b =>
      'A 365 giorni la pianta è in piena fioritura. Continuate, e ogni anno in più insieme vale un anno di fioritura: 2 anni a 730 giorni, 3 anni a 1.095 giorni e così via. Ogni volta riceverete entrambi una notifica.';

  @override
  String get plantHowTitle => 'Come funziona la vostra pianta';

  @override
  String get plantHowBody => 'La fate crescere insieme, un giorno alla volta.';

  @override
  String get commonGotIt => 'Ho capito';

  @override
  String plantThirstyStage(String stage) {
    return '💧 Ha sete · $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Piena fioritura · anno $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Fase $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Risposta data: $guess';
  }

  @override
  String get gameAnswer5 => 'Rispondi a 5 domande su di te';

  @override
  String gameSwap(String name) {
    return '$name prova a indovinare le tue risposte. Poi si cambia!';
  }

  @override
  String get gameStart => 'Inizia un nuovo gioco';

  @override
  String get gameMine => 'Le mie domande';

  @override
  String get gameWriteOwn => 'Scrivi le tue';

  @override
  String gameWritten(String num) {
    return '$num scritte';
  }

  @override
  String get gameSchedule => 'Programma';

  @override
  String get gameNone => 'Ancora nessun gioco.';

  @override
  String get gameAboutYou => 'Su di te';

  @override
  String gameAbout(String name) {
    return 'Su $name';
  }

  @override
  String get gameYourTurn => 'Tocca a te';

  @override
  String get gameScores => 'I vostri punteggi';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giochi',
      one: '1 gioco',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num perfetti';
  }

  @override
  String gameYouKnow(String name) {
    return 'Tu conosci $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name conosce te';
  }

  @override
  String get gameSAnswer => 'Rispondi su di te';

  @override
  String gameSWaitAnswer(String name) {
    return 'In attesa che $name risponda';
  }

  @override
  String gameSGuess(String name) {
    return 'Indovina le risposte di $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'In attesa che $name indovini';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Punteggio $num/$total';
  }

  @override
  String get gameSExpired => 'Scaduto · nessuno ha giocato per 2 giorni';

  @override
  String get gameSYou => 'L’hai annullato tu';

  @override
  String gameSThey(String name) {
    return '$name l’ha annullato';
  }

  @override
  String get commonOff => 'Disattivo';

  @override
  String get commonSoon => 'Presto';

  @override
  String get commonTomorrow => 'Domani';

  @override
  String gameNext(String when) {
    return 'Prossimo: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Prossimo: $when · su di te';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Prossimo: $when · su $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Quanto mi conosci? Ho fatto $num/$total su $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Quanto mi conosci? $name ha fatto $num/$total su di me. $verdict';
  }

  @override
  String get gameSent => 'Inviato in chat';

  @override
  String get gameCancelTitle => 'Annullare questo gioco?';

  @override
  String get gameCancelBody =>
      'Nessuno riceve un punteggio. Puoi iniziarne uno nuovo quando vuoi.';

  @override
  String get gameCancel => 'Annulla gioco';

  @override
  String get gameKeep => 'Continua a giocare';

  @override
  String get gameNotFound => 'Gioco non trovato';

  @override
  String get gameNotFoundBody => 'Forse era di un collegamento precedente.';

  @override
  String get gameExpired => 'Questo gioco è scaduto';

  @override
  String get gameCancelled => 'Gioco annullato';

  @override
  String get commonSending => 'Invio…';

  @override
  String get gameGuessesSent => 'Risposte inviate';

  @override
  String get gameGetting => 'Calcolo del punteggio…';

  @override
  String get gameAllAnswered => 'Hai risposto a tutto';

  @override
  String get gameSendThem =>
      'Inviale, oppure torna indietro per cambiare l’ultima.';

  @override
  String get gameSendMine => 'Invia le mie risposte';

  @override
  String get gameChangeLast => 'Cambia l’ultima risposta';

  @override
  String gameAsked(String name) {
    return '$name ti ha chiesto ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'Cosa direbbe $name?';
  }

  @override
  String get gamePrev => 'Domanda precedente';

  @override
  String gameLeaveGuess(String name) {
    return 'Puoi uscire, il gioco resta aperto. Ti avviseremo quando $name avrà indovinato.';
  }

  @override
  String get gameLeaveTurn =>
      'Puoi uscire, il gioco resta aperto. Ti avviseremo quando tocca a te indovinare.';

  @override
  String get gameLeave => 'Esci per ora';

  @override
  String gameV1(String emoji) {
    return 'Anime gemelle! $emoji';
  }

  @override
  String get gameV2 => 'Quasi perfetto ✨';

  @override
  String get gameV3 => 'Ci sei quasi 😊';

  @override
  String get gameV4 => 'C’è da imparare 😅';

  @override
  String get gameV5 => 'Serve una bella chiacchierata 🙈';

  @override
  String get gameYouScored => 'Il tuo punteggio';

  @override
  String gameTheyScored(String name) {
    return 'Punteggio di $name';
  }

  @override
  String get gameAnswers => 'Le risposte';

  @override
  String get gameShare => 'Condividi risultato';

  @override
  String gameShareText(String link) {
    return 'Quanto ci conosciamo? Abbiamo giocato su Duosy, un’app per coppie e migliori amici. Provala con la tua persona: $link';
  }

  @override
  String get gameToChat => 'Invia in chat';

  @override
  String get gameAgain => 'Gioca ancora: tocca a te rispondere';

  @override
  String get gsWhich => 'Quali domande?';

  @override
  String get gsGuesses => 'L’altra persona indovina le tue risposte.';

  @override
  String get gs5of100 => '5 delle nostre 100 domande, sempre diverse';

  @override
  String get gsWriteFirst => 'Scrivi prima le tue domande';

  @override
  String get gsUpTo5 => 'Scegline fino a 5 tue. Il resto lo mettiamo noi';

  @override
  String get gs2plus3 => '2 tue + 3 nostre';

  @override
  String get gsWriteOne => 'Scrivi prima una domanda tua';

  @override
  String gsPickUpTo(String num) {
    return 'Scegline fino a $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num scelte · con $num2 nostre fanno 5';
  }

  @override
  String get gsPicked5 => '5 scelte · tutte tue';

  @override
  String get gsPickOne => 'Scegline almeno una';

  @override
  String get gsStart => 'Inizia gioco';

  @override
  String get gsNew => 'Nuova domanda';

  @override
  String get gsAskSelf => 'Chiedi di te';

  @override
  String gsAskSelfBody(String name) {
    return 'Scrivi domande di cui solo tu sai la risposta. $name le indovina in un gioco.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Le vedi solo tu. $name le trova in un gioco.';
  }

  @override
  String get gsTapTrue => 'Ora tocca la risposta vera per te';

  @override
  String get gsWriteQ => 'Scrivi la domanda';

  @override
  String get gsFillAll => 'Compila tutte le opzioni';

  @override
  String get gsTapAnswer => 'Tocca la risposta vera per te';

  @override
  String get gsDelete => 'Eliminare questa domanda?';

  @override
  String get gsDeleteBody => 'Non uscirà più nei giochi.';

  @override
  String get gsEdit => 'Modifica domanda';

  @override
  String get gsIdea => 'Serve un’idea? Toccane una';

  @override
  String get gsQuestion => 'Domanda';

  @override
  String get gsOptions => 'Opzioni · tocca quella vera per te';

  @override
  String gsHasToGuess(String name) {
    return '$name deve indovinarla.';
  }

  @override
  String get gsAddOption => 'Aggiungi opzione';

  @override
  String get gsAdd => 'Aggiungi domanda';

  @override
  String get gsPickDay => 'Scegli almeno un giorno';

  @override
  String gsWillArrive(String days, String time) {
    return 'I giochi arriveranno $days alle $time';
  }

  @override
  String get gsOff => 'Programma disattivato';

  @override
  String get gsTitle => 'Programma dei giochi';

  @override
  String get gsAuto => 'Invia i giochi da soli';

  @override
  String gsTurns(String name) {
    return 'A turno: su di te, poi su $name.';
  }

  @override
  String get gsDays => 'Giorni';

  @override
  String get gsEveryDay => 'Ogni giorno';

  @override
  String get gsTime => 'Ora';

  @override
  String get commonChange => 'Cambia';

  @override
  String get gsQuestions => 'Domande';

  @override
  String get gs5short => '5 delle nostre 100 domande';

  @override
  String get gsEach => 'Le domande di ognuno (le nostre se non ne ha)';

  @override
  String get gs2their => '2 sue + 3 nostre';

  @override
  String get gsWaits => 'Un nuovo gioco aspetta che finisca l’ultimo.';

  @override
  String get gsMyAnswer => 'Questa è la mia risposta';

  @override
  String gsOption(String num) {
    return 'Opzione $num';
  }

  @override
  String get gsRemoveOption => 'Togli opzione';

  @override
  String get missTitle => 'Mancometro';

  @override
  String get missPast => 'Giorni passati';

  @override
  String missHow(String name) {
    return 'Quanto ti manca $name oggi?';
  }

  @override
  String missAlready(String name) {
    return '$name ha già risposto 👀 Tocca a te!';
  }

  @override
  String missSecret(String name) {
    return 'La tua risposta resta segreta finché non risponde anche $name';
  }

  @override
  String get missLock => 'Conferma la mia risposta';

  @override
  String missLocked(String num, String emoji) {
    return 'Confermato: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'In attesa che $name risponda. Vedrete i risultati nello stesso momento.';
  }

  @override
  String missSync(String emoji) {
    return 'In perfetta sintonia $emoji Vi mancate allo stesso modo.';
  }

  @override
  String missWin(String name) {
    return 'Questa la vinci tu: $name ti manca di più 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'Oggi a $name manchi di più 🥺';
  }

  @override
  String get missIn => 'Ecco i risultati!';

  @override
  String get missTomorrow => 'Torna domani per un nuovo giro';

  @override
  String missPillYou(String num, String emoji) {
    return 'Tu $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'Anno $num';
  }

  @override
  String qDay(String num) {
    return 'Giorno $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Giorno $num di $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Anno $num · Giorno $num2 di $total';
  }

  @override
  String qCount(String num) {
    return '$num domande';
  }

  @override
  String get qUpdated => 'Risposta aggiornata';

  @override
  String qShare(String emoji, String link) {
    return 'La nostra domanda del giorno su Duosy $emoji\nÈ un’app per coppie e migliori amici: una domanda nuova ogni giorno, e vedete le risposte quando avete risposto entrambi. Provala con la tua persona: $link';
  }

  @override
  String get qChangePack => 'Cambia pacchetto di domande';

  @override
  String get qStillOpen => 'ANCORA APERTA DA IERI';

  @override
  String get qOfDay => 'DOMANDA DEL GIORNO';

  @override
  String qEarlier(String name) {
    return '$name ha già risposto: rispondi per sbloccare';
  }

  @override
  String qAnswered(String name) {
    return '$name ha risposto: rispondi per sbloccare';
  }

  @override
  String get qHint =>
      'La tua risposta… si svela solo quando rispondete entrambi';

  @override
  String get qUpdate => 'Aggiorna la mia risposta';

  @override
  String get qEditMine => 'Modifica la mia risposta';

  @override
  String qNudge(String name) {
    return 'Dai un colpetto a $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'Colpetto inviato a $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Hai reagito $emoji';
  }

  @override
  String get qShareCard => 'Condividi questa carta';

  @override
  String get qStayOpen =>
      'Le domande senza risposta restano aperte per qualche giorno.';

  @override
  String get qArrives => 'Ogni mattina arriva una nuova domanda.';

  @override
  String qReact(String emoji) {
    return 'Reagisci $emoji';
  }

  @override
  String get qNoPast => 'Ancora nessuna domanda passata';

  @override
  String get qNoPastBody =>
      'Rispondete insieme ogni giorno per creare la vostra raccolta.';

  @override
  String get q18 => 'Hai almeno 18 anni?';

  @override
  String get q18Body => 'Il pacchetto Piccante contiene domande per adulti.';

  @override
  String get q18Ok => 'Ho 18 anni o più';

  @override
  String qConfirmToo(String name) {
    return 'Deve confermare anche $name';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack è per adulti, quindi confermate entrambi di avere almeno 18 anni. Chiederemo a $name di sceglierlo.';
  }

  @override
  String qAsk(String name) {
    return 'Chiedi a $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Richiesta inviata a $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name ha confermato. Scegli di nuovo $pack.';
  }

  @override
  String qNight(String name) {
    return 'Per $name è notte. Riprova quando da lì è mattina.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Oggi l’hai già chiesto a $name.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack inizia con la prossima domanda';
  }

  @override
  String qPackOn(String pack) {
    return 'Pacchetto $pack scelto';
  }

  @override
  String get qPacks => 'Pacchetti di domande';

  @override
  String get qPacksBody => 'Che tipo di domande ricevete voi due';

  @override
  String get gnTitle => 'Buonanotte';

  @override
  String get gnSweet => 'Sogni d’oro a tutti e due 💫';

  @override
  String get gnTime => 'È ora della buonanotte';

  @override
  String get gnBoth => 'Stasera vi siete dati la buonanotte.';

  @override
  String gnShare(String name) {
    return 'Racconta a $name la parte più bella della giornata.';
  }

  @override
  String get gnEarly =>
      'Il rito è per la sera, ma puoi dare la buonanotte in anticipo.';

  @override
  String gnNotYet(String name) {
    return '$name non ha ancora detto buonanotte';
  }

  @override
  String gnWaiting(String name) {
    return 'In attesa della buonanotte di $name…';
  }

  @override
  String get gnPast => 'Notti passate';

  @override
  String get gnP1 => 'Sogni d’oro 💤';

  @override
  String get gnP2 => 'Buonanotte, bestie 🌙';

  @override
  String get gnP3 => 'Buonanotte, ti amo 🌙';

  @override
  String get gnP4 => 'Non vedo l’ora che sia domani ✨';

  @override
  String get gnP5 => 'Dormi bene 🧸';

  @override
  String get gnMic => 'Consenti il microfono per registrare un vocale';

  @override
  String get gnNoRecord => 'Non è stato possibile avviare la registrazione';

  @override
  String get gnSent => 'Buonanotte inviata 🌙';

  @override
  String get gnYours => 'La tua buonanotte';

  @override
  String gnFor(String name) {
    return 'Messaggio della buonanotte per $name';
  }

  @override
  String get gnBest => 'Il momento più bello della giornata';

  @override
  String get gnSmile => 'Qualcosa che ti ha fatto sorridere oggi';

  @override
  String get gnRemoveVoice => 'Togli vocale';

  @override
  String get gnVoice => 'Vocale';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Abbraccio incluso $emoji',
      'other': 'Bacio incluso $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Aggiungi un abbraccio della buonanotte',
      'other': 'Aggiungi un bacio della buonanotte',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Di’ buonanotte';

  @override
  String get gnBestMoment => '✨ Momento più bello';

  @override
  String get rsByYou => 'Scritti da te';

  @override
  String get rsNone => 'Ancora nessun motivo';

  @override
  String rsNoneBody(String name) {
    return 'Quando $name scrive dei motivi per te, qui se ne apre uno al giorno.';
  }

  @override
  String get rsSoFar => 'I tuoi motivi finora';

  @override
  String rsOf(String num, String total) {
    return '$num di $total motivi';
  }

  @override
  String rsMore(String name) {
    return '$name ha altro da scrivere ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num in attesa · prossimo $when';
  }

  @override
  String rsHere(String num) {
    return 'È arrivato il motivo n. $num!';
  }

  @override
  String get rsTap => 'Tocca per aprirlo';

  @override
  String get rsI1 => 'Il modo in cui…';

  @override
  String get rsI2 => 'Tu sempre…';

  @override
  String get rsI3 => 'Adoro quando…';

  @override
  String get rsI4 => 'Mi fai sentire…';

  @override
  String get rsI5 => 'Nessun altro sa…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when per $name $emoji';
  }

  @override
  String get rsFirst => 'Scrivi il tuo primo motivo';

  @override
  String rsFirstBody(String name) {
    return 'Aggiungine quanti vuoi, fino a 100. $name ne riceve uno ogni mattina.';
  }

  @override
  String get rsAdd => 'Aggiungi un motivo';

  @override
  String get rsDelete => 'Eliminare questo motivo?';

  @override
  String rsDeleteBody(String name) {
    return '$name non lo riceverà.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num di $total scritti · $num2 letti da $name';
  }

  @override
  String rsRead(String name) {
    return 'Letto da $name ✓';
  }

  @override
  String get rsDelivered => 'Consegnato, non ancora letto';

  @override
  String rsNumber(String num) {
    return 'Motivo n. $num';
  }

  @override
  String get rsWhy => 'Perché è speciale?';

  @override
  String get rsAddBtn => 'Aggiungi motivo';

  @override
  String shFor(String name) {
    return 'Per $name';
  }

  @override
  String shMade(String name) {
    return 'Creato per te da $name';
  }

  @override
  String shBestie(String name) {
    return 'Per $name, bestie per sempre';
  }

  @override
  String shWithLove(String name) {
    return 'Per $name, con amore';
  }

  @override
  String shNotBuilt(String name) {
    return '$name non ha ancora creato il tuo altarino';
  }

  @override
  String get shBuildHint =>
      'Creane prima uno tu. Magari coglie il messaggio 😉';

  @override
  String get shBuild => 'Crea il suo';

  @override
  String get shFavTitle => 'Una cosa preferita';

  @override
  String get shFavSub => 'Di cosa si tratta?';

  @override
  String shFav(String thing) {
    return 'Preferiti: $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'I suoi preferiti: $thing';
  }

  @override
  String get shWriteHere => 'Scrivilo qui';

  @override
  String get shMessage => 'Un messaggio tutto suo';

  @override
  String get shHeart => 'Qualcosa che viene dal cuore';

  @override
  String get shName => 'Dai un nome all’altarino';

  @override
  String get shRemovePhoto => 'Togliere questa foto?';

  @override
  String get shLeaves => 'Sparisce dall’altarino.';

  @override
  String get commonRemove => 'Togli';

  @override
  String get commonPhotos => 'Foto';

  @override
  String shAddUpTo(String num) {
    return 'Aggiungi fino a $num sue foto';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num di $total foto';
  }

  @override
  String get shFavs => 'Cose preferite';

  @override
  String get shFavsBody => 'La sua canzone, il suo piatto, il suo posto…';

  @override
  String get shMessages => 'Messaggi';

  @override
  String get shMessagesBody => 'Lascia messaggini da leggere quando vuole';

  @override
  String get shMemories => 'Ricordi insieme';

  @override
  String get shMemoriesBody => 'Fissa i ricordi preferiti che vi siete mandati';

  @override
  String get shLongPress =>
      'Tieni premuta una cosa per toglierla. La tua persona vede questo altarino nella scheda “Da te”.';

  @override
  String get shNoPhotos => 'Ancora nessuna foto';

  @override
  String get shNoMessages => 'Ancora nessun messaggio';

  @override
  String get shNoPinned => 'Ancora nessun ricordo fissato';

  @override
  String get commonRename => 'Rinomina';

  @override
  String shTheme(String name) {
    return 'Tema $name';
  }

  @override
  String get shPin => 'Fissa un ricordo';

  @override
  String get shPinBody => 'Scegline uno che vi siete mandati';

  @override
  String get shNoMemories => 'Ancora nessun ricordo';

  @override
  String get inOnDuosy => 'su Duosy';

  @override
  String get inTogether => 'insieme';

  @override
  String get inFriendship => 'di amicizia';

  @override
  String get tallyTogether => 'insieme';

  @override
  String get tallyFriends => 'da amici';

  @override
  String get inWeeks => 'Il tempo insieme, settimana per settimana';

  @override
  String get inWho => 'Chi fa cosa';

  @override
  String get inMood => 'Umore, ultime 2 settimane';

  @override
  String get inNumbers => 'In numeri';

  @override
  String get inMoments => 'Momenti memorabili';

  @override
  String inStreak(String num, String num2) {
    return 'Serie di $num giorni · record $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tocchi al cuore',
      one: '1 tocco al cuore',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tocchi d’amore',
      one: '1 tocco d’amore',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Collegati su Duosy';

  @override
  String get inFirstPhoto => 'Prima foto';

  @override
  String get inSendOne => 'Inviane una!';

  @override
  String get in7 => 'Serie di 7 giorni';

  @override
  String get in30 => 'Serie di 30 giorni';

  @override
  String get in100 => 'Serie di 100 giorni';

  @override
  String get inYear => 'Un anno intero';

  @override
  String get inBloom => 'Piena fioritura!';

  @override
  String get in100Mem => '100 ricordi insieme';

  @override
  String get inFirstHang => 'Prima uscita organizzata e fatta';

  @override
  String get inFirstDate => 'Primo appuntamento organizzato e fatto';

  @override
  String get inPlanOne => 'Organizzane uno';

  @override
  String get inFirstLetter => 'Prima lettera aperta';

  @override
  String get inWriteOne => 'Scrivine una';

  @override
  String get in25 => '25 motivi svelati';

  @override
  String get in50 => '50 domande del giorno';

  @override
  String inReached(String num, String total) {
    return '$num di $total raggiunti';
  }

  @override
  String get inOffline =>
      'Qui serve internet. Controlla la connessione, poi tocca per riprovare.';

  @override
  String get inCounting => 'Conteggio';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cose condivise in 8 settimane',
      one: '1 cosa condivisa in 8 settimane',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Foto, biglietti, messaggi, lettere, buonanotte e cose fatte',
      'other':
          'Foto, biglietti, messaggi, lettere d’amore, buonanotte e cose fatte',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Foto e biglietti';

  @override
  String get inW2 => 'Messaggi in chat';

  @override
  String get inW3 => 'Motivi, lettere e sorprese';

  @override
  String get inW4 => 'Buonanotte';

  @override
  String get inW5 => 'Cose fatte';

  @override
  String get inWNone => 'Iniziate a condividere e qui vedrete chi fa cosa.';

  @override
  String get inMoodNone =>
      'Imposta l’umore ogni giorno e qui vedrai l’andamento 😊';

  @override
  String inCommonYou(String mood) {
    return 'Il tuo umore più frequente: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'L’umore più frequente di $name: $mood';
  }

  @override
  String get inN1 => 'foto, biglietti e disegni';

  @override
  String get inN2 => 'tocchi al cuore';

  @override
  String get inN3 => 'tocchi d’amore';

  @override
  String get inN4 => 'domande risposte insieme';

  @override
  String get inN5 => 'punteggio medio dei quiz';

  @override
  String inN6(String name) {
    return 'mancometro (tu · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · media $avg ❤️';
  }

  @override
  String get inN7 => 'notti con la buonanotte di entrambi';

  @override
  String get inN8 => 'motivi, lettere e sorprese';

  @override
  String get inMomentsNone =>
      'Reagisci alle foto e aggiungi momenti alla linea del tempo per vederli qui.';

  @override
  String get clSpeaker => 'Vivavoce';

  @override
  String get clPhone => 'Telefono';

  @override
  String get clHeadphones => 'Cuffie';

  @override
  String clBusy(String name) {
    return '$name non è disponibile';
  }

  @override
  String clLeft(String time) {
    return 'Oggi restano $time';
  }

  @override
  String get clGoChat => 'Vai alla chat (la chiamata continua)';

  @override
  String clOffline(String name) {
    return 'Il telefono di $name potrebbe essere offline';
  }

  @override
  String clMuted(String name) {
    return '$name ha il microfono spento';
  }

  @override
  String get clWeakYou => 'La tua connessione è debole';

  @override
  String clWeak(String name) {
    return 'La connessione di $name è debole';
  }

  @override
  String get clSettings => 'Apri impostazioni';

  @override
  String get clPath => 'Autorizzazioni › Microfono › Consenti';

  @override
  String get clUnmute => 'Riattiva';

  @override
  String get clMute => 'Muto';

  @override
  String get clEnd => 'Chiudi';

  @override
  String get haOff =>
      'Le notifiche sono disattivate per Duosy, quindi le chiamate non possono suonare. Attivale e le chiamate appariranno in primo piano.';

  @override
  String get haFull =>
      'Android ha bisogno del tuo permesso per mostrare una chiamata in primo piano e sulla schermata di blocco. Attiva “Consenti notifiche a schermo intero” per Duosy.';

  @override
  String get haQuiet =>
      'Le chiamate arrivano in silenzio. In “Chiamate in arrivo” attiva il popup (o scegli Urgente).';

  @override
  String get haFloat =>
      'Su questo telefono le nuove app non possono mostrare popup finché non lo consenti. In “Chiamate in arrivo” attiva “Notifiche mobili” / “Banner” (e la schermata di blocco), così le chiamate appaiono in primo piano.';

  @override
  String get haFine =>
      'Le chiamate dovrebbero già apparire in primo piano. Se non succede, controlla “Chiamate in arrivo” nelle impostazioni delle notifiche di Duosy.';

  @override
  String get haTitle => 'Mostra le chiamate in primo piano';

  @override
  String get haHint =>
      'Apri Impostazioni › Notifiche › Duosy › Chiamate in arrivo';

  @override
  String ocSemantics(String name, String status) {
    return 'Chiamata con $name, $status. Tocca per tornare alla chiamata.';
  }

  @override
  String get ocTap => 'Tocca per tornare';

  @override
  String get pwCalls => '1 ora di chiamate al giorno';

  @override
  String get pwPhotos => 'Foto, biglietti e disegni illimitati';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Tutti i pacchetti di domande: discorsi profondi, a distanza, piccante',
      'other': 'Tutti i pacchetti di domande: discorsi profondi, a distanza',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Conti alla rovescia illimitati';

  @override
  String get pwMemories => 'Ogni ricordo, per sempre';

  @override
  String get pwThemes => 'Tutti i temi dei widget e gli adesivi';

  @override
  String get pwFreezes => '3 congelamenti della serie al mese';

  @override
  String get pwH1 => 'Sentitevi ogni giorno';

  @override
  String get pwH2 => 'Tenete vivo l’amore';

  @override
  String get pwH3 => 'Il conto alla rovescia per tutto';

  @override
  String get pwH4 => 'Conservate ogni ricordo';

  @override
  String get pwH5 => 'Sbloccate ogni pacchetto di domande';

  @override
  String get pwH6 => 'Un widget tutto vostro';

  @override
  String pwWelcome(String name) {
    return 'Benvenuti in Duosy Plus ✨ Ce l’ha anche $name';
  }

  @override
  String pwOne(String name) {
    return 'Un solo abbonamento per te e $name.';
  }

  @override
  String get pwYearly => 'Annuale';

  @override
  String get pwPerYear => '/ anno';

  @override
  String pwNote(String price) {
    return '$price / mese · risparmi il 50%';
  }

  @override
  String get pwBest => 'Più conveniente';

  @override
  String get pwMonthly => 'Mensile';

  @override
  String get pwPerMonth => '/ mese';

  @override
  String get pwCancel => 'Disdici quando vuoi';

  @override
  String pwHave(String name, String emoji) {
    return 'Tu e $name avete Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Gestisci abbonamento';

  @override
  String get pwDemoTurnOff => 'Demo: disattiva Plus';

  @override
  String get pwSubscribe => 'Abbonati';

  @override
  String pwPriceYear(String price) {
    return '$price/anno. Disdici quando vuoi su Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/mese. Disdici quando vuoi su Google Play.';
  }

  @override
  String get pwRestoring => 'Ripristino degli acquisti…';

  @override
  String get pwRestore => 'Ripristina acquisti';

  @override
  String get pwOn => 'Plus è attivo';

  @override
  String get lkOffPin => 'Inserisci il PIN per disattivare il blocco';

  @override
  String get lkOff => 'Il blocco dell’app è disattivato';

  @override
  String get lkOn => 'Il blocco dell’app è attivo';

  @override
  String get lkNow => 'Inserisci il PIN attuale';

  @override
  String get lkChanged => 'PIN cambiato';

  @override
  String get lkTitle => 'Blocco dell’app';

  @override
  String get lkLock => 'Blocca Duosy';

  @override
  String get lkAsk => 'Chiedi un PIN per aprirla su questo telefono';

  @override
  String get lkFinger => 'Impronta o volto';

  @override
  String get lkQuicker => 'Più veloce del PIN, che continua a funzionare';

  @override
  String get lkChange => 'Cambia PIN';

  @override
  String get lkAgain => 'Chiedi di nuovo dopo l’uscita';

  @override
  String get lkRight => 'Subito';

  @override
  String get lkWidgets =>
      'Widget e notifiche restano visibili sulla schermata Home e su quella di blocco. Hai dimenticato il PIN? Accedendo di nuovo il blocco si disattiva.';

  @override
  String lkTooMany(String time) {
    return 'Troppi tentativi. Riprova tra $time.';
  }

  @override
  String get lkWrong => 'Il PIN non è giusto';

  @override
  String get lkChoose => 'Scegli un PIN';

  @override
  String get lkOnce => 'Scrivilo ancora una volta';

  @override
  String get lk4 => '4 cifre che ricorderai';

  @override
  String get lkSure => 'Per essere sicuri che sia giusto';

  @override
  String get lkNoMatch => 'Non coincidono. Scegli di nuovo un PIN.';

  @override
  String get lkOpen => 'Apri Duosy';

  @override
  String get lkLocked => 'Duosy è bloccata';

  @override
  String get lkEnter => 'Inserisci il PIN';

  @override
  String get lkForgot => 'PIN dimenticato?';

  @override
  String get lkForgotYour => 'Hai dimenticato il PIN?';

  @override
  String get lkForgotBody =>
      'Esci, poi accedi di nuovo con il tuo account. Così il blocco si disattiva e non perdi nulla di ciò che avete condiviso.';

  @override
  String lkTyped(String num, String total) {
    return '$num cifre su $total inserite';
  }

  @override
  String get lkUseFinger => 'Usa impronta o volto';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString secondi',
      one: 'un secondo',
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
      other: '$countString minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'Giorno 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni $what',
      one: 'giorno $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Pianta alla fase $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Pianta alla fase $num, appassita';
  }

  @override
  String get relToCouple => 'Passare a coppia?';

  @override
  String get relToFriends => 'Passare a migliori amici?';

  @override
  String relSwitchBody(String name) {
    return 'Cambia per tutti e due: i colori, i pacchetti di domande e il modo in cui l’app parla di voi. Anche $name vedrà il cambiamento.';
  }

  @override
  String get relSwitch => 'Passa';

  @override
  String get relNowCouple => 'Ora siete una coppia 💑';

  @override
  String get relNowFriends => 'Ora siete migliori amici 👯';

  @override
  String get relTogetherSince => 'Insieme dal';

  @override
  String get relFriendsSince => 'Amici dal';

  @override
  String get relDateSaved => 'Data salvata';

  @override
  String get relAnniversary => 'Il nostro anniversario';

  @override
  String get relFriendiversary => 'Il nostro amiciversario';

  @override
  String get relAdded => 'Aggiunto ai conti alla rovescia 📅';

  @override
  String get relTitle => 'Relazione';

  @override
  String relYouAnd(String name) {
    return 'Tu e $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'insieme da oggi',
      'other': 'amici da oggi',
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
      other: 'insieme da $countString giorni',
      one: 'insieme da 1 giorno',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amici da $countString giorni',
      one: 'amici da 1 giorno',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'collegati dal $date';
  }

  @override
  String get relType => 'Tipo di relazione';

  @override
  String get relCouple => 'Coppia';

  @override
  String get relBestFriends => 'Migliori amici';

  @override
  String relShared(String name) {
    return 'In comune con $name. Definisce i colori, i pacchetti di domande e il modo in cui Duosy parla di voi due.';
  }

  @override
  String relIsMy(String name) {
    return 'Per me $name è…';
  }

  @override
  String relNotPicked(String name) {
    return '$name non ha ancora scelto come chiamarti.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return 'Per $name sei: $label $emoji';
  }

  @override
  String get relNickname => 'Soprannome';

  @override
  String get relTheirNick => 'Il suo soprannome';

  @override
  String get relRemoveNick => 'Togli soprannome';

  @override
  String get relNickRemoved => 'Soprannome tolto';

  @override
  String get relNickSaved => 'Soprannome salvato';

  @override
  String get relSaveNick => 'Salva soprannome';

  @override
  String get relOnlyYou =>
      'Lo vedi solo tu. Sostituisce il suo nome nella tua app e sul tuo widget.';

  @override
  String get relAddDate => 'Aggiungi la data in cui vi siete messi insieme';

  @override
  String get relRemoveDate => 'Togli data';

  @override
  String get relDateRemoved => 'Data tolta';

  @override
  String get relCountAnn => 'Conto alla rovescia per il nostro anniversario';

  @override
  String get relCountFr => 'Conto alla rovescia per il nostro amiciversario';

  @override
  String relConnectedOn(String date) {
    return 'Collegati su Duosy dal $date.';
  }

  @override
  String get relConnection => 'Collegamento';

  @override
  String relUnpairQ(String name) {
    return 'Scollegarti da $name?';
  }

  @override
  String relUnpairBody(String name) {
    return 'I vostri ricordi, le domande, i conti alla rovescia e la pianta vengono eliminati dopo 7 giorni. Fino ad allora potete entrambi esportarli, oppure ricollegarvi per tenere tutto. $name riceverà una notifica.';
  }

  @override
  String get relUnpair => 'Scollegati';

  @override
  String relUnpairFrom(String name) {
    return 'Scollegati da $name';
  }

  @override
  String get relUnpairWhat =>
      'Elimina i vostri ricordi, le domande, i conti alla rovescia e la pianta';

  @override
  String get ppProfile => 'Profilo';

  @override
  String get ppNot => 'Nessun collegamento';

  @override
  String get ppNotBody =>
      'Collegati con la tua persona per vedere il suo profilo.';

  @override
  String get ppPhoto => 'Foto del profilo';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Per te: $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'Ti chiama: $label';
  }

  @override
  String get ppCoupleChip => '💞 Coppia';

  @override
  String get ppFriendsChip => '✨ Migliori amici';

  @override
  String get ppMessage => 'Messaggio';

  @override
  String get ppCall => 'Chiama';

  @override
  String get ppSnap => 'Invia uno snap';

  @override
  String get ppLove => 'Manda amore';

  @override
  String ppHow(String name) {
    return 'Come sta $name';
  }

  @override
  String get ppNoMood => 'Nessun umore oggi';

  @override
  String get ppNotSet => 'Non l’ha ancora impostato';

  @override
  String ppSet(String when) {
    return 'Impostato $when';
  }

  @override
  String get ppYouTwo => 'Voi due';

  @override
  String ppSince(String date) {
    return 'Dal $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'Serie di $num giorni · record $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'Serie di $num giorni · il vostro record';
  }

  @override
  String ppLast(String date) {
    return 'Ultima volta insieme: $date';
  }

  @override
  String get ppNick => 'Soprannome e come vi chiamate';

  @override
  String get ppInSettings => 'Nelle impostazioni della relazione';

  @override
  String get ppSameTime => 'Stessa ora tua';

  @override
  String ppH(String num) {
    return '$num h';
  }

  @override
  String ppMin(String num) {
    return '$num min';
  }

  @override
  String ppAhead(String span) {
    return '$span avanti rispetto a te';
  }

  @override
  String ppBehind(String span) {
    return '$span indietro rispetto a te';
  }

  @override
  String ppIts(String time) {
    return 'Lì sono le $time';
  }

  @override
  String ppStatus(String when) {
    return 'Stato · $when';
  }

  @override
  String mdSee(String name) {
    return 'Ora $name può vederlo';
  }

  @override
  String get mdTitle => 'Umore e stato';

  @override
  String mdTheirs(String name, String mood) {
    return 'Umore di $name: $mood';
  }

  @override
  String get mdHow => 'Come ti senti?';

  @override
  String get mdStatus => 'Stato';

  @override
  String get mdUpTo => 'Cosa stai facendo?';

  @override
  String get commonClear => 'Cancella';

  @override
  String mdShare(String name) {
    return 'Condividi con $name';
  }

  @override
  String get alWhen => 'Quando vi siete visti l’ultima volta?';

  @override
  String alSaved(String emoji) {
    return 'Salvato $emoji';
  }

  @override
  String alTell(String name) {
    return 'Di’ a Duosy quando hai visto $name l’ultima volta e il widget conterà il tempo per te.';
  }

  @override
  String alLast(String when) {
    return 'Ultimo incontro: $when';
  }

  @override
  String alNow(String emoji) {
    return 'Siamo insieme proprio ora $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Godetevi ogni minuto $emoji';
  }

  @override
  String get alPick => 'Scegli quando vi siete visti l’ultima volta';

  @override
  String get alShows => 'Cosa mostra';

  @override
  String get alS1 =>
      'Una foto ricordo diversa ogni giorno, tra quelle salvate da voi due';

  @override
  String alS2(String name) {
    return 'Una frase dolce del giorno, o l’ultimo messaggio con un tocco di $name';
  }

  @override
  String get alS3 => 'Da quanto tempo non vi vedete';

  @override
  String get wdAdd => 'Aggiungi alla schermata Home';

  @override
  String get alPath =>
      'Tieni premuta la schermata Home → Widget → Duosy → Sempre con me';

  @override
  String alChip(String emoji) {
    return '$emoji Sempre con me';
  }

  @override
  String get asNever => 'Quando vi siete visti?';

  @override
  String asNow(String emoji) {
    return 'Insieme proprio ora $emoji';
  }

  @override
  String asHours(String num) {
    return 'Vi siete visti $num h fa';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giorni dall’ultimo incontro',
      one: '1 giorno dall’ultimo incontro',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title è sulla tua schermata Home $emoji';
  }

  @override
  String get wdTheme => 'Tema';

  @override
  String wdUnlock(String name) {
    return 'Sblocca $name con Plus';
  }

  @override
  String get wdAd => 'Guarda un annuncio per provarlo 24 h';

  @override
  String wdTrying(String name, String emoji) {
    return 'Stai provando $name per 24 ore $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Usa $name sui miei widget';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Ora i tuoi widget sono $name $emoji';
  }

  @override
  String get wdHelp => 'Aiuto per i widget';

  @override
  String wdOnYour(String name) {
    return '$name, sulla tua schermata Home';
  }

  @override
  String get wdTapSizes =>
      'Tocca un widget per vederne le misure, o + per aggiungerlo';

  @override
  String get wdLatest => 'Ultima foto';

  @override
  String get wdLove => 'Foto d’amore';

  @override
  String wdLatestBody(String name) {
    return 'L’ultima foto, biglietto o disegno di $name';
  }

  @override
  String get wdCountdown => 'Conto alla rovescia';

  @override
  String get wdCountBody => 'I giorni che mancano a quando sarete insieme';

  @override
  String get wdStreakPlant => 'Pianta della serie';

  @override
  String get wdLovePlant => 'Pianta dell’amore';

  @override
  String get wdPlantBody => 'La vostra pianta e la vostra serie';

  @override
  String get wdAlwaysBody => 'Un ricordo, una frase dolce, il tempo lontani';

  @override
  String get wdAdded => 'Aggiunto';

  @override
  String wdSizes(String num) {
    return '$num misure';
  }

  @override
  String wdIsAdded(String title) {
    return '$title è stato aggiunto';
  }

  @override
  String wdAddNamed(String title) {
    return 'Aggiungi $title';
  }

  @override
  String wdWaiting(String name) {
    return 'In attesa della prima foto di $name';
  }

  @override
  String get wdAddDate => 'Aggiungi una data';

  @override
  String get wdToday => 'Oggi!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni a $title',
      one: 'giorno a $title',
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
      other: 'giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Giorno 1';

  @override
  String get wdThinking => 'Ti penso 💭';

  @override
  String get wdNextUp => '🎉 In arrivo';

  @override
  String get wdNextDate => '💕 Prossimo appuntamento';

  @override
  String get wdOurStreak => '🌱 La nostra pianta';

  @override
  String get wdOurLove => '🌱 Il nostro amore';

  @override
  String get wdStartStreak => 'Iniziate la serie oggi 🌱';

  @override
  String get wdNeeds => 'Ha bisogno d’amore 💧';

  @override
  String get wdAtSize =>
      'Aggiunto in questa misura. Tienilo premuto lì per ridimensionarlo.';

  @override
  String wdAddedSize(String size) {
    return 'Aggiunto $size. Tienilo premuto e trascina i bordi.';
  }

  @override
  String get wdAnother => 'Aggiungine un altro';

  @override
  String get wdHow => 'Come aggiungerlo';

  @override
  String wdDrop(String title) {
    return '“$title” al suo posto';
  }

  @override
  String get wdSetMet => 'Imposta quando vi siete visti';

  @override
  String get ugTime => 'È ora di aggiornare';

  @override
  String get ugBody =>
      'Questa versione di Duosy è troppo vecchia per restare al passo con l’altra persona. Aggiorna per continuare: tutto ciò che avete condiviso è al sicuro.';

  @override
  String get ugUpdate => 'Aggiorna Duosy';

  @override
  String get uiLoading => 'Caricamento';

  @override
  String get uiOffline =>
      'Niente internet · Quello che invii parte quando torni online';

  @override
  String get uiOnline => 'Di nuovo online';

  @override
  String get uiHide => 'Nascondi';

  @override
  String get uiNotNow => 'Non ora';

  @override
  String uiOf(String num, String total) {
    return '$num di $total fatte';
  }

  @override
  String get wdOnHomeShort => 'Sulla tua schermata Home';

  @override
  String get appTagline => 'Un’app per coppie e bestie';

  @override
  String get ntPerson => 'La tua persona';

  @override
  String ntCallWith(String name) {
    return 'Chiamata con $name';
  }

  @override
  String get ntMissedCall => 'Chiamata persa';

  @override
  String get ntCallBack => 'Richiama';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nuovi messaggi',
      one: '1 nuovo messaggio',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Ammiratore segreto 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name ti ha mandato un biglietto',
      'doodle': '$name ti ha mandato un disegno',
      'location': '$name ti ha mandato la sua posizione',
      'other': '$name ti ha mandato una foto',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Un ammiratore segreto ti ha mandato un biglietto 🕵️',
      'doodle': 'Un ammiratore segreto ti ha mandato un disegno 🕵️',
      'location': 'Un ammiratore segreto ti ha mandato la sua posizione 🕵️',
      'other': 'Un ammiratore segreto ti ha mandato una foto 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Ora è sulla tua schermata Home';

  @override
  String get ntTapOneBack => 'Tocca per ricambiare';

  @override
  String get ntTapBack => 'Ricambia il tocco per farlo sapere.';

  @override
  String get ntRevealed => 'Risposte svelate! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Guarda cosa ha detto $name su “$question”';
  }

  @override
  String get ntMissRevealed => 'Mancometro svelato 🥺';

  @override
  String ntMissHow(String name) {
    return 'Quanto ti manca $name?';
  }

  @override
  String get ntMissWho => 'Guarda a chi manca di più';

  @override
  String ntMissAnswered(String name) {
    return '$name ha già risposto. Rispondi per vedere la sua 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Un nuovo motivo da $name $emoji';
  }

  @override
  String get ntReasonReady => 'Il motivo di oggi è pronto. Tocca per leggerlo.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Si è appena aperta una lettera di $name $emoji';
  }

  @override
  String get ntRead => 'Tocca per leggerla';

  @override
  String ntSurprise(String name) {
    return '$name ti ha mandato una sorpresa 🎁';
  }

  @override
  String get ntUnwrap => 'Tocca per scartarla';

  @override
  String ntGoodnight(String name) {
    return '$name ha detto buonanotte 🌙';
  }

  @override
  String get ntSweet => 'Sogni d’oro a tutti e due 💫';

  @override
  String get ntSayBack => 'Ricambia la buonanotte';

  @override
  String ntGuessed(String name) {
    return '$name ha finito di indovinare 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name ti ha mandato un gioco: tocca a te!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name ha finito: tocca a te!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Ha fatto $num/$total. Vedi i risultati';
  }

  @override
  String get ntGameHow => 'Quanto conosci l’altra persona?';

  @override
  String ntBegan(String time) {
    return 'È iniziato alle $time';
  }

  @override
  String get ntOnline => 'Online';

  @override
  String get ntInPerson => 'Di persona';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'È ora di uscire!',
      'romantic': 'È ora del vostro appuntamento!',
      'meetup': 'È ora di vedervi!',
      'trip': 'È ora di partire!',
      'call': 'È ora della chiamata!',
      'birthday': 'Oggi è un compleanno!',
      'anniversary': 'È il vostro anniversario!',
      'other': 'È ora!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Oggi uscite insieme!',
      'romantic': 'Il vostro appuntamento è oggi!',
      'meetup': 'Oggi vi vedete!',
      'trip': 'Il viaggio inizia oggi!',
      'call': 'La chiamata è oggi!',
      'birthday': 'Oggi è un compleanno!',
      'anniversary': 'È il vostro anniversario!',
      'other': 'È oggi!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'il $date';
  }

  @override
  String get adSponsored => 'Sponsorizzato';

  @override
  String adRewardCountdown(String seconds) {
    return 'Annuncio di prova — la ricompensa si sblocca tra $seconds s';
  }

  @override
  String get adSkipNoReward => 'Salta (senza ricompensa)';

  @override
  String get pwDemoNoCharge => 'Modalità demo: nessun addebito reale.';

  @override
  String get pwDemoNothingRestore =>
      'Nessun acquisto da ripristinare in modalità demo';

  @override
  String get widgetHelpSamsungBattery =>
      'Impostazioni → App → Duosy → Batteria → Senza restrizioni';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Impostazioni → App → Gestisci app → Duosy → Avvio automatico: Attivo';

  @override
  String get widgetHelpXiaomiBattery =>
      'Risparmio energetico → Nessuna restrizione';

  @override
  String get widgetHelpOppoBattery =>
      'Impostazioni → Batteria → Duosy → Consenti attività in background';

  @override
  String get widgetHelpOppoAutostart =>
      'Impostazioni → App → Duosy → Avvio automatico: Attivo';

  @override
  String get widgetHelpVivoBattery =>
      'Impostazioni → Batteria → Consumo in background → Duosy: Consenti';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Gestione app → Avvio automatico → Duosy: Attivo';

  @override
  String get widgetHelpPixelBattery =>
      'Impostazioni → App → Duosy → Utilizzo batteria dell’app → Senza restrizioni';

  @override
  String get startupTitle => 'Proviamo di nuovo';

  @override
  String get startupErrorBody => 'Duosy non è riuscita ad avviarsi. Riprova.';

  @override
  String get startupTimeoutBody =>
      'Duosy sta impiegando più tempo del previsto per avviarsi. Riprova.';

  @override
  String get diagTitle => 'Stato dei widget';

  @override
  String get diagIntro =>
      'Controlla cosa può ritardare i widget della schermata iniziale.';

  @override
  String get diagLastUpdate => 'Ultimo aggiornamento dei dati';

  @override
  String get diagNever => 'Nessun aggiornamento registrato';

  @override
  String get diagSyncHint =>
      'Salvati su questo telefono; la schermata iniziale potrebbe aggiornarsi dopo.';

  @override
  String get diagPending => 'Invii in attesa';

  @override
  String get diagQueueHint =>
      'Gli invii salvati attendono Internet. Riprova i messaggi non inviati in Chat.';

  @override
  String get diagNotifications => 'Permesso per le notifiche';

  @override
  String get diagAllowed => 'Consentite';

  @override
  String get diagBlocked => 'Bloccate';

  @override
  String get diagUnknown => 'Impossibile verificare';

  @override
  String get diagBattery => 'Attività in background';

  @override
  String get diagBatteryRestricted => 'Uso in background limitato';

  @override
  String get diagBatterySaver => 'Risparmio energetico attivo';

  @override
  String get diagBatteryExempt => 'Esclusa dall’ottimizzazione batteria';

  @override
  String get diagBatteryOptimized => 'Ottimizzazione batteria attiva';

  @override
  String get diagBatteryHint =>
      'Le impostazioni di batteria o avvio automatico del telefono possono ancora ritardare gli aggiornamenti.';

  @override
  String get diagRefresh => 'Verifica di nuovo';

  @override
  String get diagChecking => 'Verifica in corso…';

  @override
  String get diagSettingsFailed =>
      'Impossibile aprire le impostazioni. Consulta l’aiuto per il tuo telefono.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending in attesa · $failed non riusciti';
  }

  @override
  String get metricsTitle => 'Utilizzo e prestazioni';

  @override
  String get metricsBody =>
      'Misurazione Firebase facoltativa di abbinamento, widget e velocità. Usa un ID dell’istanza dell’app, mai messaggi, foto, nome o codice d’invito. Disattivata per impostazione iniziale; modificabile in ogni momento.';

  @override
  String get metricsSaveFailed => 'Impossibile salvare la scelta. Riprova.';

  @override
  String get previewTitle => 'Anteprima notifiche';

  @override
  String get previewHint =>
      'Su questo telefono, bloccato o sbloccato. Le modalità private nascondono foto e bolle chat. Android può nascondere altro. Widget e schermate della sveglia sono separati.';

  @override
  String get previewFull => 'Contenuto completo';

  @override
  String get previewFullHint => 'Mostra mittente, testo e foto.';

  @override
  String get previewName => 'Solo il nome';

  @override
  String get previewNameHint =>
      'Mostra il nome con un messaggio generico. Se il mittente è sconosciuto, mostra Duosy.';

  @override
  String get previewGeneric => 'Messaggio generico';

  @override
  String get previewGenericHint =>
      'Mostra Duosy e un messaggio generico, senza nome, testo privato o foto.';

  @override
  String get previewSaving => 'Salvataggio…';

  @override
  String get previewSaveFailed =>
      'Impossibile salvare. Connettiti a Internet e riprova.';

  @override
  String get ntPrivatePreview => 'Apri Duosy per vedere la notifica.';

  @override
  String get libraryTitle => 'Cerca nella chat';

  @override
  String get libraryRefresh => 'Aggiorna';

  @override
  String get librarySearch => 'Cerca messaggi e didascalie';

  @override
  String get libraryAll => 'Tutti';

  @override
  String get libraryStarred => 'Preferiti';

  @override
  String get libraryText => 'Testo';

  @override
  String get libraryPhotos => 'Foto';

  @override
  String get libraryVoice => 'Voce';

  @override
  String get libraryPrivateHint =>
      'Le stelle si sincronizzano privatamente con il tuo account. Non conservano i messaggi temporanei.';

  @override
  String get libraryHint =>
      'La ricerca avviene su questo dispositivo. Carica messaggi precedenti per cercare più indietro.';

  @override
  String get libraryError => 'Impossibile caricare i messaggi. Aggiorna.';

  @override
  String get libraryStarEmpty => 'Nessun messaggio preferito disponibile.';

  @override
  String get libraryEmpty => 'Nessun risultato nella cronologia caricata.';

  @override
  String get libraryOffline =>
      'Cronologia nella cache. Connettiti e aggiorna per risultati attuali.';

  @override
  String get libraryStop => 'Interrompi';

  @override
  String get libraryOlder => 'Cerca messaggi precedenti';

  @override
  String get librarySearching => 'Ricerca nei messaggi precedenti…';

  @override
  String get libraryUnstar => 'Rimuovi stella';

  @override
  String get libraryStar => 'Aggiungi stella privata';

  @override
  String get libraryStarFailed => 'Impossibile aggiornare la stella. Riprova.';

  @override
  String get libraryUnavailable =>
      'Questo messaggio o questa chat non è più disponibile.';
}
