// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navHome => 'Accueil';

  @override
  String get navTogether => 'À deux';

  @override
  String get navSend => 'Envoyer';

  @override
  String get navSendHint => 'Envoyer sur son widget';

  @override
  String get navMemories => 'Souvenirs';

  @override
  String get navMe => 'Moi';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => 'Un problème est survenu. Réessaie.';

  @override
  String get commonOn => 'Activé';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'ta personne';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Abandonner cette lettre ?',
      'surprise': 'Abandonner cette surprise ?',
      'changes': 'Abandonner tes modifications ?',
      'question': 'Abandonner cette question ?',
      'other': 'Abandonner ?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Ce que tu as écrit ici sera perdu.';

  @override
  String get discardOk => 'Abandonner';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Copine',
      'boyfriend': 'Copain',
      'partner': 'Partenaire',
      'wife': 'Femme',
      'husband': 'Mari',
      'fiance': 'Fiancé(e)',
      'best_friend': 'Meilleur(e) ami(e)',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Frère ou sœur',
      'other': 'Partenaire',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Non connecté';

  @override
  String meIsYour(String name, String label) {
    return 'Pour toi, $name : $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'En couple avec $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Grande amitié avec $name';
  }

  @override
  String get meSinceToday => 'depuis aujourd’hui';

  @override
  String meSinceDate(String date) {
    return 'depuis le $date';
  }

  @override
  String get meSetMood => 'Choisir ton humeur';

  @override
  String meAddStatus(String name) {
    return 'Ajouter un statut pour $name';
  }

  @override
  String get meWidgets => 'Widgets';

  @override
  String get meWidgetsThemes => 'Mes widgets et thèmes';

  @override
  String get widgetHelpTitle => 'Le widget ne s’actualise pas ?';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String mePartnerProfile(String name) {
    return 'Profil de $name';
  }

  @override
  String get settingsRelationship => 'Relation';

  @override
  String get meInsights => 'Nos statistiques';

  @override
  String get meNotificationsAppearance => 'Notifications et apparence';

  @override
  String get privacyTitle => 'Confidentialité et données';

  @override
  String get helpTitle => 'Aide et avis';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get meDemoMode => 'mode démo (sur cet appareil)';

  @override
  String get meEditProfile => 'Modifier le profil';

  @override
  String get mePlusActive => 'Duosy Plus est actif';

  @override
  String get mePlusGet => 'Obtenir Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'Partagé avec $name';
  }

  @override
  String get mePlusPitch =>
      'Envois illimités, tous les packs, tous les souvenirs — pour vous deux';

  @override
  String get settingsRelationshipRow =>
      'Type de relation, petits noms et anniversaire';

  @override
  String get settingsCouple => 'Couple';

  @override
  String get settingsBestFriends => 'Meilleurs amis';

  @override
  String get settingsNicknameFriends => 'Surnom, amis depuis';

  @override
  String get settingsNicknameCouple => 'Surnom, ensemble depuis';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsTaps => 'Petites pensées';

  @override
  String get settingsDailyQuestion => 'Question du jour';

  @override
  String get settingsChat => 'Discussion et bonne nuit';

  @override
  String get settingsReminders => 'Rappels plante et calendrier';

  @override
  String get settingsPhotos => 'Photos, mots et dessins';

  @override
  String get settingsPhotosHint =>
      'Toujours livrés sur ton widget. Change le son dans les réglages Android.';

  @override
  String get settingsAlwaysOn => 'Toujours activé';

  @override
  String get settingsQuietHours => 'Heures calmes';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · le widget s’actualise en silence';
  }

  @override
  String get settingsQuietOff => 'Suspendre les notifications la nuit';

  @override
  String get settingsFrom => 'De';

  @override
  String get settingsTo => 'À';

  @override
  String get settingsQuietStartSame => 'Choisis un début différent de la fin';

  @override
  String get settingsQuietEndSame => 'Choisis une fin différente du début';

  @override
  String get settingsAllowNotifications => 'Autoriser les notifications';

  @override
  String get settingsAndroidPermission => 'Autorisation Android';

  @override
  String get settingsNotificationsOn => 'Les notifications sont activées';

  @override
  String get settingsNotificationsOff =>
      'Les notifications sont désactivées. Tu peux les activer ici à tout moment.';

  @override
  String get settingsTurnOnAllow =>
      'Active « Autoriser les notifications » pour Duosy';

  @override
  String get settingsEnableInAndroid =>
      'Active les notifications dans les réglages Android';

  @override
  String get settingsCallPopup => 'Fenêtre d’appel entrant';

  @override
  String get settingsCallPopupHint => 'Afficher les appels par-dessus l’écran';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSheetHint =>
      'Pour Duosy sur ce téléphone. Ta personne garde sa propre langue.';

  @override
  String get settingsLanguagePhone => 'Comme le téléphone';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsTextSize =>
      'La taille du texte suit le réglage de police d’Android.';

  @override
  String get signOutTitle => 'Se déconnecter ?';

  @override
  String get signOutBody =>
      'Tes widgets afficheront « Ouvre Duosy pour te connecter » jusqu’à ta prochaine connexion.';

  @override
  String get deleteTitle => 'Supprimer ton compte ?';

  @override
  String get deleteBody =>
      'Cela supprime définitivement ton profil, tout ce que tu as envoyé et votre lien. C’est irréversible.';

  @override
  String get deleteOk => 'Supprimer pour toujours';

  @override
  String get deleteProgress =>
      'Suppression de ton compte… Cela peut prendre quelques minutes.';

  @override
  String get exportBusy =>
      'Ton export est encore en préparation. Il s’ouvrira quand il sera prêt.';

  @override
  String get exportStarted =>
      'Préparation de ton export… Cela peut prendre quelques minutes. Il s’ouvrira quand il sera prêt.';

  @override
  String get exportEmpty => 'Rien à exporter pour l’instant';

  @override
  String get exportShareText => 'Export des souvenirs Duosy';

  @override
  String get privacyOnPhone => 'Sur ce téléphone';

  @override
  String get privacyAppLock => 'Verrouillage de l’app';

  @override
  String get privacyAppLockHint => 'Demander un code PIN pour ouvrir Duosy';

  @override
  String get privacyYourMemories => 'Tes souvenirs';

  @override
  String get privacyExport => 'Exporter nos souvenirs';

  @override
  String get privacyExportHint => 'Photos + un fichier JSON';

  @override
  String privacyUnpair(String name) {
    return 'Me dissocier de $name';
  }

  @override
  String get privacyUnpairHint =>
      'Les souvenirs communs sont supprimés après 7 jours';

  @override
  String privacyUnpairTitle(String name) {
    return 'Te dissocier de $name ?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Vos souvenirs, questions, comptes à rebours et votre plante sont supprimés après 7 jours. D’ici là, vous pouvez encore les exporter tous les deux, ou vous associer à nouveau pour tout garder. $name en sera informé(e).';
  }

  @override
  String get privacyUnpairOk => 'Dissocier';

  @override
  String get privacyAccount => 'Compte';

  @override
  String get privacyDelete => 'Supprimer mon compte';

  @override
  String get privacyDeleteHint =>
      'Définitivement, avec tout ce que tu as envoyé';

  @override
  String get privacyLegal => 'Mentions légales';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get privacyTerms => 'Conditions d’utilisation';

  @override
  String get privacyByDesign => 'Privé par nature';

  @override
  String privacyPromise(String name) {
    return 'Pas de profil public, pas de recherche, pas d’inconnus. Seuls toi et $name voyez ce que vous partagez. La position des photos est effacée. Les données sont chiffrées en transit et au repos (pas de bout en bout).';
  }

  @override
  String get privacyNoStrangers => 'Pas d’inconnus';

  @override
  String get privacyNoLocation => 'Pas de position photo';

  @override
  String get privacyEncrypted => 'Chiffré';

  @override
  String get helpCommon => 'Questions fréquentes';

  @override
  String get helpFastQ => 'Les photos arrivent-elles vite ?';

  @override
  String get helpFastA =>
      'En quelques secondes, en général. Certains téléphones retardent les tâches de fond pour économiser la batterie — voir « Le widget ne s’actualise pas ? ».';

  @override
  String get helpPlusQ => 'Duosy Plus est-il partagé ?';

  @override
  String get helpPlusA =>
      'Oui. Un seul abonnement couvre vous deux. Si vous vous dissociez, Plus reste à la personne qui l’a acheté.';

  @override
  String get helpConnectQ => 'Comment se connecter à deux ?';

  @override
  String get helpConnectA =>
      'L’un de vous touche « Inviter ta personne » et envoie le code à 6 caractères (ou le lien). L’autre touche « J’ai un code » et le saisit. Vous êtes connectés dès que le code est accepté, en couple ou en amis, selon le choix de l’invitation. Vous pouvez changer le type de relation plus tard dans Réglages → Relation.';

  @override
  String get helpStreakQ => 'Qu’est-ce qui compte pour la série ?';

  @override
  String get helpStreakA =>
      'Envoyer quelque chose, un petit cœur, ou répondre à la question du jour. Une journée compte quand vous faites tous les deux quelque chose.';

  @override
  String get helpChangeQ => 'Puis-je changer de personne ?';

  @override
  String get helpChangeA =>
      'Dissocie-toi dans Confidentialité et données, puis invite quelqu’un d’autre.';

  @override
  String get helpTouch => 'Nous contacter';

  @override
  String get helpReport => 'Signaler un problème';

  @override
  String get helpReportHint => 'Dis-nous ce qui n’a pas marché';

  @override
  String get helpRate => 'Noter Duosy';

  @override
  String get helpRateHint => 'Ça nous aide vraiment à grandir';

  @override
  String get helpHeroTitle => 'Comment pouvons-nous t’aider ?';

  @override
  String get helpHeroBody =>
      'Des réponses rapides ci-dessous, ou écris-nous. Nous lisons chaque message.';

  @override
  String get widgetHelpRefresh => 'Actualiser mes widgets maintenant';

  @override
  String get widgetHelpRefreshed => 'Widgets actualisés';

  @override
  String get widgetHelpStuck =>
      'Toujours bloqué ? Retire le widget et ajoute-le à nouveau, ou redémarre ton téléphone. Ouvrir Duosy actualise toujours le widget.';

  @override
  String get widgetHelpNote =>
      'Certains téléphones mettent en pause les apps en arrière-plan pour économiser la batterie, ce qui peut retarder ton widget. Ces étapes règlent le problème sur la plupart des appareils :';

  @override
  String get chatHeads => 'Bulles de discussion';

  @override
  String get chatHeadsOff =>
      'Les messages flottent au-dessus des autres apps, comme sur Messenger';

  @override
  String get chatHeadsOn =>
      'Les messages flottent au-dessus des autres apps · touche pour discuter';

  @override
  String get chatHeadsBlocked =>
      'Les bulles sont désactivées pour Duosy · touche « Autoriser »';

  @override
  String get chatHeadsAllow => 'Autoriser';

  @override
  String get bubbleNotPaired =>
      'Ouvre d’abord Duosy pour te connecter avec ta personne 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Réglages → Batterie → Limites d’utilisation en arrière-plan → retire Duosy des « Applications en veille »';

  @override
  String get widgetHelpXiaomiLock =>
      'Dans les apps récentes, appui long sur Duosy → verrouille-la';

  @override
  String get widgetHelpHuaweiManual =>
      'Réglages → Batterie → Lancement d’applications → Duosy → Gérer manuellement, active les trois';

  @override
  String get widgetHelpPixel => 'Google Pixel et autres';

  @override
  String get homeFindWidgets => 'Tu trouveras les widgets dans l’onglet Moi';

  @override
  String homeLatestFrom(String name) {
    return 'Dernier envoi de $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString en attente · envoi dès que tu seras en ligne';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Ta photo n’a pas pu être envoyée',
      'note': 'Ton mot n’a pas pu être envoyé',
      'doodle': 'Ton dessin n’a pas pu être envoyé',
      'voice_message': 'Ton message vocal n’a pas pu être envoyé',
      'heart_tap': 'Ton petit cœur n’a pas pu être envoyé',
      'letter': 'Ta lettre n’a pas pu être envoyée',
      'surprise': 'Ta surprise n’a pas pu être envoyée',
      'answer': 'Ta réponse n’a pas pu être envoyée',
      'snap': 'Ton snap n’a pas pu être envoyé',
      'tap': 'Ta pensée n’a pas pu être envoyée',
      'other': 'Ton message n’a pas pu être envoyé',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString envois ont échoué';
  }

  @override
  String get homeMorning => 'Bonjour';

  @override
  String get homeHey => 'Coucou';

  @override
  String get homeEvening => 'Bonsoir';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return 'Humeur de $name : $mood';
  }

  @override
  String homeReady(String name) {
    return 'Une belle journée avec $name t’attend ?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Joie',
      'Loved': 'Amour',
      'Sleepy': 'Sommeil',
      'Sick': 'Malade',
      'Stressed': 'Stress',
      'Excited': 'Enthousiasme',
      'Sad': 'Tristesse',
      'Busy': 'Journée chargée',
      'Calm': 'Calme',
      'Hungry': 'Faim',
      'Cold': 'Froid',
      'Tired': 'Fatigue',
      'other': 'Joie',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Série';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Plante';

  @override
  String get homePlantWilted => 'besoin d’amour';

  @override
  String get homePlantOf => 'sur 8 étapes';

  @override
  String get homeCountdown => 'Jour J';

  @override
  String get homeNextUp => 'À venir';

  @override
  String get homeNextDate => 'Prochain RDV';

  @override
  String get homeToday => 'Aujourd’hui';

  @override
  String get homeAddOne => 'ajouter';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours restants',
      one: 'jour restant',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Toi et $name';
  }

  @override
  String get homeSendPhoto => 'Envoyer une photo';

  @override
  String homeSendPhotoHint(String name) {
    return 'Directement sur l’écran d’accueil de $name';
  }

  @override
  String get homeAnswerToday => 'Répondre à la question du jour';

  @override
  String get homeNewQuestion => 'Une nouvelle chaque matin';

  @override
  String get homeSendTap => 'Envoyer un petit cœur';

  @override
  String get homeSendTapHint =>
      'Une douce vibration qui dit « je pense à toi »';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name va le sentir $emoji';
  }

  @override
  String get homeProgress => 'Progrès du jour';

  @override
  String get homeAllDone => 'Tout est fait 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Encore $countString';
  }

  @override
  String homeNext(String title) {
    return 'À suivre : $title';
  }

  @override
  String get homeRituals => 'Rituels du jour';

  @override
  String get homeWidgetNudge =>
      'Ajoute le widget Duosy à ton écran d’accueil pour ne rien manquer';

  @override
  String homeWaitingPhoto(String name) {
    return 'En attente de la première photo de $name';
  }

  @override
  String get homeSendFirst => 'Et si tu commençais ?';

  @override
  String get homeSecret => 'Admiration secrète';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Dernier envoi de $name. $caption. Ouvre pour répondre';
  }

  @override
  String get homeReply => 'Répondre';

  @override
  String homeTapSent(String label, String emoji) {
    return '« $label » envoyé $emoji';
  }

  @override
  String get homeHeartTap => 'Petit cœur';

  @override
  String get homeLoveTap => 'Petit cœur d’amour';

  @override
  String homeThinkingOf(String name) {
    return 'Tu penses à $name ?';
  }

  @override
  String get homeTapHint => 'Touche le cœur, ou envoie un petit message';

  @override
  String homeTapSpoken(String name) {
    return 'Envoyer une petite pensée à $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Cœur',
      'thinking': 'Je pense à toi',
      'miss': 'Tu me manques',
      'hug': 'Câlin',
      'kiss': 'Bisou',
      'proud': 'Fierté',
      'love': 'Je t’aime',
      'other': 'Cœur',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name n’arrête pas de penser à toi',
      'miss': 'Tu manques énormément à $name',
      'hug': '$name t’envoie un gros câlin tout doux',
      'kiss': '$name t’envoie un bisou',
      'proud': '$name est si fier(e) de toi',
      'love': '$name t’aime',
      'other': '$name pense à toi',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered =>
      'Vous avez répondu tous les deux — touche pour voir ! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'En attente de $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name a répondu. À toi !';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Réponds pour voir la réponse de $name';
  }

  @override
  String get homeQuestionOfDay => 'Question du jour';

  @override
  String get homeChat => 'Discussion';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Discussion, $countString non lus';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name a dit bonne nuit 💤';
  }

  @override
  String get homeGoodnight => 'Rituel de bonne nuit';

  @override
  String get homeGoodnightHint => 'Partage le meilleur moment de ta journée';

  @override
  String homeLetterOpened(String name) {
    return 'Une lettre de $name vient de s’ouvrir';
  }

  @override
  String homeSurprise(String name) {
    return '$name t’a envoyé une surprise';
  }

  @override
  String homeReason(String name) {
    return 'La raison du jour de $name est là';
  }

  @override
  String get homeTapOpen => 'Touche pour ouvrir';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Touche pour ouvrir · encore $countString en attente';
  }

  @override
  String get homeOnThisDay => 'Ce jour-là';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $countString ans',
      one: 'Il y a 1 an',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'à l’instant';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'il y a $countString min';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'il y a $countString h';
  }

  @override
  String get agoYesterday => 'Hier';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'il y a $countString j';
  }

  @override
  String get popupShow => 'Afficher les événements à l’écran';

  @override
  String get popupShowHint =>
      'Pour que chacun s’ouvre tout seul à l’heure, même sur l’écran de verrouillage. Touche pour autoriser.';

  @override
  String get popupAlarms => 'Autoriser les alarmes';

  @override
  String get popupAlarmsHint =>
      'Pour que tes événements s’ouvrent et sonnent à l’heure sur ce téléphone. Touche pour autoriser.';

  @override
  String get popupLater => 'Tu pourras toujours l’activer depuis le calendrier';

  @override
  String get popupAlarmTitle => 'Voir ton alarme quand elle sonne';

  @override
  String get popupMissTitle => 'Ne rate plus rien';

  @override
  String get popupAlarmBody =>
      'Elle peut s’ouvrir sur ton écran, même quand ton téléphone est verrouillé, pour que tu puisses l’éteindre ou la faire sonner plus tard.';

  @override
  String get popupMissBody =>
      'Quand c’est l’heure, Duosy peut l’ouvrir sur ton écran, même par-dessus d’autres apps ou quand ton téléphone est verrouillé. Sans son.';

  @override
  String get popupOverlayStep =>
      'Les Réglages de ton téléphone vont s’ouvrir : trouve Duosy, active « Autoriser l’affichage par-dessus les autres applis », puis reviens.';

  @override
  String get popupExactTitle => 'Pile à l’heure';

  @override
  String get popupExactBody =>
      'Pour que tes événements s’ouvrent et sonnent à la minute près. Les Réglages de ton téléphone vont s’ouvrir : active « Autoriser les alarmes et les rappels » pour Duosy, puis reviens.';

  @override
  String get popupOpenSettings => 'Ouvrir les réglages';

  @override
  String get popupNoSettings =>
      'Impossible d’ouvrir les Réglages. Ouvre-les toi-même et cherche Duosy dans Applications.';

  @override
  String get introBadge => 'Widget couple et besties';

  @override
  String get introHomeTitle => 'Direct sur son écran d’accueil';

  @override
  String get introHomeBody =>
      'Envoie une photo, un mot ou un dessin qui arrive droit sur son widget.';

  @override
  String get introTwoTitle => 'Pour les couples et les besties';

  @override
  String get introTwoBody =>
      'Comptes à rebours, séries, une plante à deux et des questions du jour, faits pour deux.';

  @override
  String get introPrivateTitle => 'Privé, rien que pour deux';

  @override
  String get introPrivateBody =>
      'Pas d’inconnus, pas de profil public. Juste toi et ta personne.';

  @override
  String get introSkip => 'Passer';

  @override
  String get introStart => 'Commencer';

  @override
  String get introNext => 'Suivant';

  @override
  String get introNewNote => 'NOUVEAU MOT';

  @override
  String get introThinking => 'Je pense\nà toi';

  @override
  String get introSent => 'Envoyé';

  @override
  String get introCountdown => 'COMPTE À REBOURS';

  @override
  String get introDaysToGo => 'jours restants';

  @override
  String get introStreak => 'SÉRIE';

  @override
  String get introDaysRow => 'jours de suite';

  @override
  String get introPlant => 'NOTRE PLANTE';

  @override
  String get introWatered => 'Arrosée\naujourd’hui';

  @override
  String get introQuestion => 'QUESTION DU JOUR';

  @override
  String get introQuestionSample =>
      'Qu’est-ce qui t’a fait sourire aujourd’hui ?';

  @override
  String get emailTypeFirst =>
      'Saisis d’abord ton e-mail, puis touche « Mot de passe oublié ? »';

  @override
  String get emailResetSent =>
      'Si cet e-mail a un compte, un lien est en route. Regarde aussi les spams.';

  @override
  String get commonBack => 'Retour';

  @override
  String get emailCreateTitle => 'Crée ton compte';

  @override
  String get emailSignInTitle => 'Se connecter par e-mail';

  @override
  String get emailCreateHint =>
      'Nous t’enverrons un lien pour confirmer ton e-mail. Tu peux commencer tout de suite.';

  @override
  String get emailSignInHint =>
      'Tu utilisais Google ? Reviens en arrière et touche Continuer avec Google.';

  @override
  String get emailEmail => 'E-mail';

  @override
  String get emailPassword => 'Mot de passe';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Au moins $countString caractères';
  }

  @override
  String get emailShow => 'Afficher';

  @override
  String get emailHide => 'Masquer';

  @override
  String get emailCreate => 'Créer un compte';

  @override
  String get emailSignIn => 'Se connecter';

  @override
  String get emailBusy =>
      'Préparation de ton compte. Cela peut prendre jusqu’à une minute.';

  @override
  String get emailHave => 'Déjà un compte ? Connecte-toi';

  @override
  String get emailNew => 'Nouveau ici ? Crée un compte';

  @override
  String get emailForgot => 'Mot de passe oublié ?';

  @override
  String get welcomeAddGoogle => 'Ajouter un compte Google';

  @override
  String get welcomeAddGoogleBody =>
      'Il n’y a pas encore de compte Google sur ce téléphone. Ajoutes-en un dans les réglages, puis reviens et touche Continuer avec Google.';

  @override
  String get welcomeAddAccount => 'Ajouter un compte';

  @override
  String get welcomeOpenSettings =>
      'Ouvre Réglages › Comptes › Ajouter un compte › Google';

  @override
  String get welcomeTitle =>
      'Ta personne préférée,\ndirectement sur ton\nécran d’accueil';

  @override
  String get welcomeBody =>
      'Envoie des photos, des mots et des dessins qui apparaissent sur son widget en quelques secondes. Pour les couples et les meilleurs amis.';

  @override
  String get welcomeGoogle => 'Continuer avec Google';

  @override
  String get welcomeDemo =>
      'Mode démo : ton compte reste sur cet appareil et un partenaire simulé te rejoint.';

  @override
  String get welcomeAgree => 'En continuant, tu acceptes nos ';

  @override
  String get welcomeTerms => 'Conditions';

  @override
  String get welcomeAnd => ' et notre ';

  @override
  String get welcomePrivacy => 'Politique de confidentialité';

  @override
  String get welcomeAge => '. Réservé aux 18 ans et plus.';

  @override
  String get welcomeEmail => 'Connexion ou inscription par e-mail';

  @override
  String get welcomeMissYou => 'Tu me manques !';

  @override
  String get profileName => 'Ton prénom';

  @override
  String get profileHint => 'ex. Camille';

  @override
  String get profileSave => 'Enregistrer';

  @override
  String get profileTitle => 'Comment ta personne doit-elle t’appeler ?';

  @override
  String get profileShows => 'Cela s’affiche sur son widget.';

  @override
  String get profileContinue => 'Continuer';

  @override
  String get profileDelete => 'Supprimer le compte';

  @override
  String get profilePhoto => 'Changer la photo';

  @override
  String get profileTapPhoto => 'Touche la photo pour la changer';

  @override
  String get profileAge => 'Je confirme avoir 18 ans ou plus';

  @override
  String connectedTitle(String name) {
    return 'Toi et $name, c’est connecté !';
  }

  @override
  String get connectedBody =>
      'Ajoute maintenant le widget Duosy pour que ses photos arrivent direct sur ton écran d’accueil.';

  @override
  String get connectedSetUp => 'Installer mon widget';

  @override
  String askNotifyTitle(String name) {
    return 'Sache quand $name pense à toi';
  }

  @override
  String askNotifyBody(String name) {
    return 'Nous t’avertissons seulement pour ce qui vient de $name : nouvelles photos, petits cœurs, réponses dévoilées, et pour votre plante. Tu peux ajuster ça à tout moment.';
  }

  @override
  String get askNotifyOn => 'Activer les notifications';

  @override
  String get commonNotNow => 'Pas maintenant';

  @override
  String get askNotifySample => 'Nouvelle photo 📸';

  @override
  String get pairWho => 'Avec qui te connectes-tu ?';

  @override
  String get pairWhoHint =>
      'Duosy est fait pour deux. Tu pourras changer plus tard.';

  @override
  String get pairPartner => 'Mon ou ma partenaire';

  @override
  String get pairPartnerHint =>
      'Mode couple — mots d’amour, questions épicées, anniversaires';

  @override
  String get pairFriend => 'Mon ou ma meilleur(e) ami(e)';

  @override
  String get pairFriendHint =>
      'Mode amitié — blagues à vous, questions BFF, voyages';

  @override
  String pairSaveMemories(String name) {
    return 'Garde tes souvenirs avec $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Ils sont supprimés après le $date. Exporte tes photos et tes réponses avant.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Ils sont supprimés après le $date. Exporte tes photos et tes réponses avant, ou associe-toi à nouveau avec $name pour tout récupérer.';
  }

  @override
  String get pairExport => 'Exporter les souvenirs';

  @override
  String get pairTheyAre => 'Pour toi, c’est… (facultatif)';

  @override
  String get pairHow =>
      'L’un de vous envoie un code d’invitation, l’autre le saisit. C’est tout, vous êtes connectés.';

  @override
  String get pairInvite => 'Inviter ta personne';

  @override
  String get pairHaveCode => 'J’ai un code';

  @override
  String pairInviteYour(String label) {
    return 'Inviter ta personne ($label)';
  }

  @override
  String get pairInviteHint =>
      'Envoie-lui ce code (ou le lien). Dès qu’il est saisi dans Duosy, vous êtes connectés.';

  @override
  String get pairInviteFailed => 'Impossible de créer ton code d’invitation';

  @override
  String get commonTryAgain => 'Réessayer';

  @override
  String get pairYourCode => 'Ton code';

  @override
  String pairCodeSpoken(String code) {
    return 'Code d’invitation $code';
  }

  @override
  String get pairCodeCopied => 'Code copié';

  @override
  String get pairCopyCode => 'Copier le code';

  @override
  String get pairNewCode => 'Obtenir un nouveau code';

  @override
  String get pairShareLink => 'Partager le lien d’invitation';

  @override
  String pairShareText(String link, String code) {
    return 'Rejoins-moi sur Duosy 👋 pour qu’on s’envoie des choses sur nos écrans d’accueil : $link (code $code)';
  }

  @override
  String get pairWaiting => 'En attente de son arrivée…';

  @override
  String get pairDemoJoin =>
      'Mode démo : un partenaire simulé arrivera dans quelques secondes.';

  @override
  String get pairEnterCode => 'Saisis son code';

  @override
  String get pairDemoCode =>
      'Mode démo : 6 caractères au choix te connectent à un partenaire simulé.';

  @override
  String get pairFindCode =>
      'Il se trouve dans son app Duosy, sous « Inviter ta personne ».';

  @override
  String get pairInviteCode => 'Code d’invitation';

  @override
  String get pairConnect => 'Connecter';

  @override
  String get pairExpired => 'Ce code a expiré';

  @override
  String get pairExpiresMinute => 'Expire dans une minute';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Expire dans $countString minutes';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Expire dans $countString heures';
  }

  @override
  String tutorialSpoken(String name) {
    return 'L’écran d’accueil d’un téléphone avec une photo de $name sur le widget Duosy';
  }

  @override
  String get tutorialSentPhoto => 'a envoyé une photo';

  @override
  String get tutorialNow => 'maintenant';

  @override
  String get tutorialPutBefore => 'Mets ';

  @override
  String get tutorialPutAfter => ' sur ton écran d’accueil';

  @override
  String get tutorialSetBefore => 'C’est prêt ! ';

  @override
  String get tutorialSetAfter => ' est sur ton écran d’accueil';

  @override
  String get tutorialSetBody =>
      'Tout ce qui t’est envoyé s’affiche maintenant là, sans ouvrir l’app.';

  @override
  String get tutorialPutBody =>
      'Le widget est le cœur de Duosy. Tout ce qui t’est envoyé s’affiche ici aussitôt.';

  @override
  String get tutorialOrPlace => 'Ou place-le toi-même';

  @override
  String get tutorialHow => 'Comment l’ajouter';

  @override
  String get tutorialBigger => 'Envie de photos plus grandes ?';

  @override
  String get tutorialBiggerHint =>
      'Appuie longtemps sur le widget et tire ses bords.';

  @override
  String get tutorialAdd => 'Ajouter à l’écran d’accueil';

  @override
  String get commonDone => 'Terminé';

  @override
  String get tutorialLater => 'Je le ferai plus tard';

  @override
  String get stepHold => 'Maintiens';

  @override
  String get stepHoldHint => 'un endroit vide de l’écran d’accueil';

  @override
  String get stepFind => 'Trouve';

  @override
  String get stepFindHint => '« Duosy » dans les Widgets';

  @override
  String get stepDrop => 'Dépose';

  @override
  String get stepDropHint => 'le widget photo à sa place';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Après lecture',
      'day': '24 heures',
      'week': '7 jours',
      'month': '1 mois',
      'year': '1 an',
      'other': 'Jamais',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Vu',
      'day': '24 h',
      'week': '7 j',
      'month': '1 m',
      'year': '1 an',
      'other': 'Non',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'après lecture',
      'day': '24 heures',
      'week': '7 jours',
      'month': '1 mois',
      'year': '1 an',
      'other': 'désactivé',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (par défaut)';
  }

  @override
  String get chatYou => 'Toi';

  @override
  String get chatTtlTitle => 'Messages éphémères';

  @override
  String get chatTtlFirst =>
      'Les nouveaux messages disparaissent ce temps après l’envoi, pour vous deux. Une fois réglé par toi, toi seul(e) peux le changer.';

  @override
  String get chatTtlMine =>
      'Les nouveaux messages disparaissent ce temps après l’envoi, pour vous deux. Toi seul(e) peux le changer.';

  @override
  String chatTtlTheirs(String name) {
    return 'C’est $name qui a réglé ça, et $name seulement peut le changer. Choisis une durée pour la lui demander.';
  }

  @override
  String get chatTtlViewedHint =>
      'Après lecture : disparaît une fois vu et la discussion fermée.';

  @override
  String chatTtlAsked(String name) {
    return 'Demandé à $name. Ça change dès que $name accepte.';
  }

  @override
  String get chatSendPhoto => 'Envoyer une photo';

  @override
  String chatSendPhotoHint(String name) {
    return 'Elle apparaît dans ta discussion avec $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ouvert $countString fois sur $limit',
      one: 'Ouvert une fois sur $limit',
      zero: 'Pas encore ouvert, sur $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Ce snap a disparu';

  @override
  String get chatPhotoLocked => 'Tu as vu cette photo. Elle est verrouillée 🔒';

  @override
  String get chatSavedPhotos => 'Enregistré dans tes photos';

  @override
  String get chatMicOff => 'Active le micro pour envoyer des messages vocaux';

  @override
  String get chatRecordFailed => 'Impossible de démarrer l’enregistrement';

  @override
  String get chatHoldLonger =>
      'Maintiens un peu plus longtemps pour enregistrer';

  @override
  String get chatSavedToast => 'Enregistré. Ce message ne disparaîtra pas';

  @override
  String chatUnsaved(String what) {
    return 'N’est plus enregistré. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Il disparaît dans $label';
  }

  @override
  String get chatGoesSeen => 'Il disparaît une fois vu';

  @override
  String get chatStays => 'Il reste jusqu’à ce que tu le supprimes';

  @override
  String chatDownloadNote(String name) {
    return '$name le verra si tu télécharges la photo';
  }

  @override
  String get chatReply => 'Répondre';

  @override
  String get chatCopy => 'Copier';

  @override
  String get chatDownload => 'Télécharger';

  @override
  String get chatSave => 'Enregistrer';

  @override
  String get chatUnsave => 'Ne plus garder';

  @override
  String get chatDelete => 'Supprimer';

  @override
  String get chatCopied => 'Copié';

  @override
  String get chatMoreReactions => 'Plus de réactions';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Supprimer $countString messages ?';
  }

  @override
  String get chatRemoveLine => 'Retirer cette ligne ?';

  @override
  String get chatDeleteOne => 'Supprimer ce message ?';

  @override
  String get chatRemoveForMe => 'Retirer pour moi';

  @override
  String get chatDeleteForMe => 'Supprimer pour moi';

  @override
  String chatStillHasMany(String name) {
    return '$name les a toujours';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name l’a toujours';
  }

  @override
  String get chatDeleteBoth => 'Supprimer pour nous deux';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString messages supprimés pour toi';
  }

  @override
  String get chatDeletedOne => 'Supprimé pour toi';

  @override
  String get chatUndo => 'Annuler';

  @override
  String get chatStopChoosing => 'Arrêter la sélection';

  @override
  String get chatDeleteMessages => 'Supprimer les messages';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Supprimer ($countString)';
  }

  @override
  String get chatTyping => 'écrit…';

  @override
  String get chatJustTwo => 'Rien que vous deux';

  @override
  String get chatAudioCall => 'Appel audio';

  @override
  String get chatOpenInDuosy => 'Ouvrir dans Duosy';

  @override
  String get chatReplyingSelf => 'Réponse à toi-même';

  @override
  String chatReplyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Écrire à $name';
  }

  @override
  String get chatRecordVoice => 'Enregistrer un message vocal';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'snap',
      'other': 'photo',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Tu as fait une capture ($what de toi)',
      'mineTheirs': 'Tu as fait une capture ($what de $name)',
      'theirsOwn': '$name a fait une capture de son envoi ($what)',
      'other': '$name a fait une capture de ton envoi ($what)',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Tu as filmé l’écran ($what de toi)',
      'mineTheirs': 'Tu as filmé l’écran ($what de $name)',
      'theirsOwn': '$name a filmé l’écran sur son envoi ($what)',
      'other': '$name a filmé l’écran sur ton envoi ($what)',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Tu as enregistré ta propre photo',
      'mineTheirs': 'Tu as enregistré la photo de $name',
      'theirsOwn': '$name a enregistré sa propre photo',
      'other': '$name a enregistré ta photo',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Tu as fait une capture d’écran',
      'recording': 'Tu as filmé l’écran',
      'saved': 'Tu as enregistré une photo',
      'ttlOff': 'Tu as désactivé la suppression auto',
      'ttlAskOff': 'Tu as demandé d’arrêter la suppression auto',
      'other': 'Tu as gardé la suppression auto telle quelle',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name a fait une capture d’écran',
      'recording': '$name a filmé l’écran',
      'saved': '$name a enregistré une photo',
      'ttlOff': '$name a désactivé la suppression auto',
      'ttlAskOff': '$name a demandé d’arrêter la suppression auto',
      'other': '$name a gardé la suppression auto telle quelle',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Tu as réglé la suppression auto : $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name a réglé la suppression auto : $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Tu as demandé la suppression auto : $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name a demandé la suppression auto : $choice';
  }

  @override
  String get chatCallNotConnected => 'L’appel n’a pas abouti';

  @override
  String get chatCallNoAnswer => 'Appel · Pas de réponse';

  @override
  String get chatCallMissed => 'Appel manqué';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name a refusé l’appel';
  }

  @override
  String get chatCallYouDeclined => 'Tu as refusé l’appel';

  @override
  String chatCallYou(String length) {
    return 'Tu as appelé · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name a appelé · $length';
  }

  @override
  String get chatUpdateApp => 'Mets l’app à jour pour voir ceci';

  @override
  String get chatCallAgain => 'Rappeler';

  @override
  String get chatCallBack => 'Rappeler';

  @override
  String get chatView => 'Voir';

  @override
  String get chatTtlChanged => '✓ Modifié';

  @override
  String chatTtlTheyKept(String name) {
    return '$name l’a gardé';
  }

  @override
  String get chatTtlYouKept => 'Tu l’as gardé';

  @override
  String chatTtlTheyOff(String name) {
    return '$name l’a désactivé';
  }

  @override
  String get chatTtlYouOff => 'Tu l’as désactivé';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name a choisi $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Tu as choisi $choice';
  }

  @override
  String get chatTtlReplaced => 'Remplacé';

  @override
  String get chatDecline => 'Refuser';

  @override
  String get chatAccept => 'Accepter';

  @override
  String chatWaitingFor(String name) {
    return 'En attente de $name';
  }

  @override
  String get chatNotChanged => 'Non modifié';

  @override
  String get chatSnap => 'Snap';

  @override
  String get chatPhoto => 'Photo';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $countString vues',
      one: 'encore 1 vue',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Envoi…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fois',
      two: 'deux fois',
      one: 'une fois',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Livré';

  @override
  String chatDeliveredOpens(String times) {
    return 'Livré · s’ouvre $times';
  }

  @override
  String get chatOpened => 'Ouvert';

  @override
  String get chatSeenLocked => 'Vu · verrouillé';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Vu $seen/$limit · verrouillé';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Vu $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit vues · $left';
  }

  @override
  String get chatTapDownload => 'Touche pour télécharger';

  @override
  String get chatDownloadsOnline => 'Se télécharge dès que tu es en ligne';

  @override
  String chatLoadingPct(String percent) {
    return 'Chargement… $percent %';
  }

  @override
  String get chatLoading => 'Chargement…';

  @override
  String get chatTapView => 'Touche pour voir';

  @override
  String get chatTapViewPhoto => 'Touche pour voir la photo';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString photos ne sont pas parties · touche pour réessayer',
      one: '1 photo n’est pas partie · touche-la pour réessayer',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'En attente d’internet';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Envoi de $countString photos…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Envoi $number sur $total…';
  }

  @override
  String get chatRemove => 'Retirer';

  @override
  String get chatStopSending => 'Arrêter l’envoi';

  @override
  String chatTapRetry(String error) {
    return '$error · Touche pour réessayer';
  }

  @override
  String get chatWaiting => 'En attente…';

  @override
  String chatPreparing(String percent) {
    return 'Préparation… $percent %';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Envoi… $percent %';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Vocal · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Photo',
      'voice': '🎤 Message vocal',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Message supprimé';

  @override
  String get chatSaved => 'Enregistré';

  @override
  String get chatSeen => 'Vu';

  @override
  String chatTtlTip(String label) {
    return 'Messages éphémères : $label';
  }

  @override
  String get chatCancelReply => 'Annuler la réponse';

  @override
  String get chatSendSnapTip => 'Envoyer un snap éphémère';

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
  String get chatSaveToPhone => 'Enregistrer sur le téléphone';

  @override
  String get chatKept =>
      'Les messages sont gardés. Touche pour les rendre éphémères.';

  @override
  String get chatGoViewed =>
      'Les messages disparaissent une fois vus et la discussion fermée.';

  @override
  String chatGoAfter(String label) {
    return 'Les messages disparaissent après $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Coucou toi 💜';

  @override
  String get chatStarterThinking => 'Je pense à toi 🥰';

  @override
  String get chatStarterDay => 'Comment se passe ta journée ?';

  @override
  String get chatStarterHeyFriend => 'Coucou toi 👋';

  @override
  String get chatStarterGuess => 'Devine ce qui s’est passé 😄';

  @override
  String chatSayHi(String name) {
    return 'Dis bonjour à $name';
  }

  @override
  String get chatOnlyTwo =>
      'Rien que vous deux. Personne d’autre ne peut voir cette discussion.';

  @override
  String get chatNewest => 'Derniers messages';

  @override
  String get snapNoCamera => 'Ce téléphone n’a pas de caméra';

  @override
  String get snapAllowCamera =>
      'Autorise la caméra dans les Réglages pour envoyer un snap';

  @override
  String get snapAllowMic =>
      'Autorise le micro dans les Réglages pour envoyer un snap';

  @override
  String get snapCameraFailed => 'La caméra n’a pas pu démarrer';

  @override
  String get snapTapStart => 'Touche pour démarrer, touche encore pour arrêter';

  @override
  String get commonOpenSettings => 'Ouvrir les Réglages';

  @override
  String get commonClose => 'Fermer';

  @override
  String snapSeconds(String seconds) {
    return 'Snap de $seconds s';
  }

  @override
  String get snapStop => 'Arrêter l’enregistrement';

  @override
  String get snapStart => 'Démarrer l’enregistrement';

  @override
  String get snapSwitch => 'Changer de caméra';

  @override
  String get snapTapStop => 'Touche pour arrêter';

  @override
  String snapTapRecord(String seconds) {
    return 'Touche pour filmer, jusqu’à $seconds secondes';
  }

  @override
  String get photoCamera => 'Appareil photo';

  @override
  String get photoGallery => 'Galerie';

  @override
  String get photoStaysHint =>
      'Elle reste dans ta discussion comme tout autre message.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name peut l’ouvrir $times, puis elle se verrouille. Impossible de l’enregistrer, et tu sauras si une capture est faite.';
  }

  @override
  String get photoNoLimit => 'Sans limite';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'fois',
      one: 'fois',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'Voir $times';
  }

  @override
  String get photoSend => 'Envoyer la photo';

  @override
  String get snapSendTitle => 'Envoyer un snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name peut le regarder $times, puis il disparaît. Impossible de l’enregistrer, et tu sauras si une capture est faite.';
  }

  @override
  String get snapSend => 'Envoyer le snap';

  @override
  String get snapOpenFailed => 'Impossible de l’ouvrir. Réessaie.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap de $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Photo de $name';
  }

  @override
  String get snapLast => 'Dernière fois, puis il disparaît';

  @override
  String get photoLast => 'Dernière vue, puis elle se verrouille 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'encore $countString vues après celle-ci',
      one: 'encore 1 vue après celle-ci',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · touche pour fermer';
  }

  @override
  String get voiceCancel => 'Annuler l’enregistrement';

  @override
  String get voiceSend => 'Envoyer le message vocal';

  @override
  String get voiceFailed => 'Impossible de lire ce message vocal';

  @override
  String get voicePause => 'Pause';

  @override
  String get voicePlay => 'Lire le message vocal';

  @override
  String voiceSpeed(String speed) {
    return 'Vitesse de lecture $speed';
  }

  @override
  String get cameraOffTitle => 'La caméra est désactivée pour Duosy';

  @override
  String get cameraOffBody =>
      'Active la caméra pour Duosy dans les Réglages pour prendre une photo.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name a réagi $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name a aussi réagi $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'Retirer la réaction $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'Réagir avec $emoji';
  }

  @override
  String get replyLove => 'J’adore 😍';

  @override
  String get replyMissFriend => 'Tu me manques 🤗';

  @override
  String get replyMissCouple => 'Tu me manques 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Tu m’appelles ? 📞';

  @override
  String get replyAww => 'Ohh 🥺';

  @override
  String get replySame => 'Pareil ! ✨';

  @override
  String get sendQueued =>
      'Pas de connexion. Ça partira tout seul quand tu seras en ligne 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Envoyé à $name $emoji';
  }

  @override
  String get replyFromSecret => 'D’une admiration secrète 🕵️';

  @override
  String replyFrom(String name) {
    return 'De $name';
  }

  @override
  String get replyNothing => 'Rien pour l’instant';

  @override
  String get replyNothingHint =>
      'Ce qui t’est envoyé s’affiche ici et sur ton widget.';

  @override
  String get replyQuick => 'Réponse rapide';

  @override
  String get replyHeart => 'Envoyer un cœur';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Besties',
      'Love': 'Amour',
      'Fun': 'Fun',
      'Cozy': 'Cocooning',
      'other': 'Saison',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Une autre photo';

  @override
  String get sendAnotherHint => 'Les autocollants et ta légende restent.';

  @override
  String get sendLocationBuild =>
      'La position n’est pas prête dans cette version — arrête l’app et relance-la.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Impossible d’ouvrir la caméra ou la position ($error).';
  }

  @override
  String get sendLocationNotFound =>
      'Impossible de trouver ta position. Réessaie.';

  @override
  String get sendAnonymous =>
      'Envoi anonyme 🕵️ Dévoile-le depuis Souvenirs quand tu veux';

  @override
  String sendDone(String name, String emoji) {
    return 'Envoyé sur le widget de $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Tu as fait $countString envois aujourd’hui';
  }

  @override
  String sendLimitAd(String number) {
    return 'Passe aux envois illimités avec Duosy Plus — pour vous deux. Ou regarde une courte pub pour +$number de plus aujourd’hui.';
  }

  @override
  String get sendLimitTomorrow =>
      'Passe aux envois illimités avec Duosy Plus — pour vous deux. Ou envoie-en d’autres demain.';

  @override
  String sendWatchAd(String number) {
    return 'Regarder une pub pour +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number envois débloqués pour aujourd’hui';
  }

  @override
  String get sendSaveMemories => 'Enregistrer aussi dans Souvenirs';

  @override
  String get sendSecret => 'Envoyer en admiration secrète 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name ne saura pas que ça vient de toi tant que tu ne le dévoiles pas';
  }

  @override
  String sendToWidget(String name) {
    return 'Envoyer sur le widget de $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Encore $left sur $total aujourd’hui';
  }

  @override
  String get sendNote => 'Mot';

  @override
  String get sendDoodle => 'Dessin';

  @override
  String get sendLocation => 'Position';

  @override
  String get sendPhotoHint =>
      'Pince pour redimensionner, glisse pour déplacer, touche deux fois pour ajuster ou remplir';

  @override
  String get sendStickerHint =>
      'Glisse les autocollants pour les déplacer, pince pour redimensionner, appui long pour retirer';

  @override
  String get sendShareMoment => 'Partager un moment';

  @override
  String get sendRotate => 'Pivoter';

  @override
  String get sendAddSticker => 'Ajouter un autocollant';

  @override
  String get sendOtherPhoto => 'Choisir une autre photo';

  @override
  String get sendPenSize => 'Taille du stylo';

  @override
  String get sendEraser => 'Gomme';

  @override
  String get sendDrawOver => 'Dessiner sur une photo';

  @override
  String get sendRemovePhoto => 'Retirer la photo';

  @override
  String get sendWhere => 'Montre où tu es';

  @override
  String get sendWhereHint =>
      'Prends une photo — nous y ajoutons ton lieu et l’heure.';

  @override
  String get sendOpenCamera => 'Ouvrir la caméra';

  @override
  String get sendUpdateLocation => 'Actualiser la position';

  @override
  String get sendRetake => 'Reprendre la photo';

  @override
  String get sendFinding => 'Recherche de ta position…';

  @override
  String get sendNoLocation => 'Position indisponible';

  @override
  String get sendHere => 'Ici, maintenant';

  @override
  String get sendPenColour => 'Couleur du stylo';

  @override
  String get sendCaption => 'Ajouter une légende';

  @override
  String get sendWriteSweet => 'Écris un mot doux…';

  @override
  String sendBackground(String name) {
    return 'Fond $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Ronde',
      'serif': 'Serif',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Souvenirs';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Photo',
      'note': 'Mot',
      'doodle': 'Dessin',
      'location': 'Lieu',
      'other': 'Souvenir',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha j’adore 😂';

  @override
  String get memStart => 'Votre album commence ici';

  @override
  String get memStartBody =>
      'Tout ce que vous vous envoyez est gardé ici, mois après mois.';

  @override
  String get memSend => 'Envoyer quelque chose';

  @override
  String get memAdmirer => 'Une admiration secrète 🕵️';

  @override
  String get commonShare => 'Partager';

  @override
  String get memTakeBack => 'Reprendre';

  @override
  String get memTakeBackTitle => 'Reprendre ceci ?';

  @override
  String memTakeBackBody(String name) {
    return 'Ça disparaît pour vous deux, et du widget de $name.';
  }

  @override
  String get memTakenBack => 'Repris';

  @override
  String get memNotFound => 'Introuvable';

  @override
  String get memYouRevealed => 'Tu t’es dévoilé(e) 💘';

  @override
  String memAdmirerWas(String name) {
    return 'L’admiration secrète, c’était $name 💘';
  }

  @override
  String get memGuess => 'D’une admiration secrète… une idée ? 👀';

  @override
  String get memSentSecret => 'Envoi anonyme · Dévoile que c’était toi';

  @override
  String get memRevealTitle => 'Te dévoiler ?';

  @override
  String memRevealBody(String name) {
    return '$name découvrira que ça venait de toi.';
  }

  @override
  String get memReveal => 'Dévoiler';

  @override
  String get memRevealed => 'Dévoilé ! 💘';

  @override
  String get calTitle => 'Notre calendrier';

  @override
  String get commonAdd => 'Ajouter';

  @override
  String get calComingUp => 'À venir';

  @override
  String get calTodayBang => 'Aujourd’hui !';

  @override
  String get calNothing => 'Rien de prévu';

  @override
  String get calNothingHint => 'Touche pour prévoir quelque chose ensemble 💫';

  @override
  String get calPlanSomething => 'Prévoir quelque chose';

  @override
  String get calPrevMonth => 'Mois précédent';

  @override
  String get calNextMonth => 'Mois suivant';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString événements',
      one: '1 événement',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time pour $name';
  }

  @override
  String get calDeleteTitle => 'Supprimer ?';

  @override
  String calDeleteBody(String title) {
    return '« $title » sera retiré pour vous deux.';
  }

  @override
  String calUntilIn(String date) {
    return 'jusqu’au $date';
  }

  @override
  String get calAllDay => 'Toute la journée';

  @override
  String get calAllDayIn => 'toute la journée';

  @override
  String get calEveryYearIn => 'tous les ans';

  @override
  String get calOnlineIn => 'en ligne';

  @override
  String get calInPersonIn => 'en vrai';

  @override
  String calDaysShort(String days) {
    return '$days j';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Supprimer $title';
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
      other: 'heures',
      one: 'heure',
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
      other: 'jours',
      one: 'jour',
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
      other: 'semaines',
      one: 'semaine',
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
      other: '$countString minutes',
      one: '1 minute',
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
      other: '$countString heures',
      one: '1 heure',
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
      other: '$countString semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'À l’heure même';

  @override
  String get remindOnDay => 'Le jour même';

  @override
  String get remindAtTimeIn => 'à l’heure même';

  @override
  String get remindOnDayIn => 'le jour même';

  @override
  String remindBefore(String span) {
    return '$span avant';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jours avant à $time',
      one: 'La veille à $time',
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
      other: '$countString jours avant à $time',
      one: 'la veille à $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when à $clock';
  }

  @override
  String get remindTitle => 'Nous le rappeler avant';

  @override
  String remindNow(String when, String again) {
    return 'Actuellement : $when, et encore $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Vous recevez une notification tous les deux, et encore une $again.';
  }

  @override
  String get remindCustom => 'Personnalisé';

  @override
  String remindWholeDays(String when) {
    return 'Les rappels sur la journée se comptent en jours entiers : $when';
  }

  @override
  String get calPickEmoji => 'Choisir un emoji';

  @override
  String get calPickEmojiHint =>
      'Il s’affiche sur le calendrier et le compte à rebours';

  @override
  String get calPlanWhat => 'C’est quoi le programme ?';

  @override
  String get calChangeEmoji => 'Changer l’emoji';

  @override
  String get calPlaceOnline => 'Lien ou app d’appel (facultatif)';

  @override
  String get calPlace => 'Où (facultatif)';

  @override
  String get calSetNotes => 'Notes';

  @override
  String get calSetYearly => 'Tous les ans';

  @override
  String get calSetCountdown => 'Compte à rebours';

  @override
  String get calMoreDate => 'Notes, répétition, compte à rebours';

  @override
  String get calMoreAll => 'Lieu, notes, répétition, compte à rebours';

  @override
  String get calNameFirst => 'Donne-lui d’abord un nom';

  @override
  String get calHintDate => 'Dîner chez Luigi';

  @override
  String get calHintTrip => 'Voyage à Rome';

  @override
  String get calHintCall => 'Long appel';

  @override
  String get calHintBirthday => 'Anniversaire de Sam';

  @override
  String get calHintOther => 'Que se passe-t-il ?';

  @override
  String get calAddOurs => 'Ajouter à notre calendrier';

  @override
  String get commonEdit => 'Modifier';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Prévoir une sortie',
      'other': 'Prévoir un rendez-vous',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Ajouter au calendrier';

  @override
  String get calPassed => 'C’est déjà passé. Touche pour le changer.';

  @override
  String calTheirsNote(String theirs) {
    return 'Ça fait $theirs. Les rappels vous arrivent au même moment.';
  }

  @override
  String get calInPerson => 'En vrai';

  @override
  String get calOnline => 'En ligne';

  @override
  String get calRemindUs => 'Nous le rappeler';

  @override
  String get calAlarm => 'Sonner comme une alarme';

  @override
  String get calAlarmHint => 'Les deux téléphones sonnent jusqu’à l’arrêt';

  @override
  String calRings(String when) {
    return 'Vos téléphones sonnent $when, même sans internet.';
  }

  @override
  String calNotified(String when) {
    return 'Vous recevez une notification tous les deux $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Vous recevez une notification tous les deux $when, et encore une $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'Le jour même à $clock, ça s’ouvre aussi sur vos deux écrans, sans son.';
  }

  @override
  String get calOpensTime =>
      'À l’heure dite, ça s’ouvre aussi sur vos deux écrans, sans son.';

  @override
  String get calMore => 'Plus d’options';

  @override
  String get calRepeats => 'Répéter tous les ans';

  @override
  String get calRepeatsHint => 'Anniversaires, dates à fêter';

  @override
  String get calShowCountdown => 'Afficher en compte à rebours';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'L’offre gratuite comprend $countString comptes à rebours',
      one: 'L’offre gratuite comprend 1 compte à rebours',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'En grand sur l’Accueil et sur le widget compte à rebours';

  @override
  String get calNotesHint => 'Notes (facultatif)';

  @override
  String get remindTooClose =>
      'C’est trop proche : le rappel viendra le jour même';

  @override
  String get remindPassed => 'C’est passé';

  @override
  String get remindHelpOn => 'Nous le rappeler le';

  @override
  String get remindHelpAt => 'Nous le rappeler à';

  @override
  String get remindErrBefore => 'Choisis une heure avant l’événement';

  @override
  String get remindErrMax => 'Choisis 60 jours avant au maximum';

  @override
  String get remindErrPassed => 'Cette heure est déjà passée';

  @override
  String get remindErrMidnight => 'Choisis une heure après minuit';

  @override
  String get remindAskDays =>
      'Combien de jours avant faut-il vous le rappeler ?';

  @override
  String get remindAskLong =>
      'Combien de temps avant faut-il vous le rappeler ?';

  @override
  String get remindLongHint => 'Combien de temps avant';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'minutes',
      'hours': 'heures',
      'other': 'jours',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Choisis 60 jours au maximum';

  @override
  String get remindOrDay => 'Ou choisis un jour et une heure';

  @override
  String get remindOrDate => 'Ou choisis une date et une heure';

  @override
  String get commonSet => 'Régler';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Rendez-vous',
      'hangout': 'Sortie',
      'meetup': 'Retrouvailles',
      'trip': 'Voyage',
      'call': 'Appel',
      'birthday': 'Anniversaire',
      'anniversary': 'Notre anniversaire',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'C’est quand ?';

  @override
  String get whenTime => 'À une heure précise';

  @override
  String get whenDays => 'Plusieurs jours';

  @override
  String whenFrom(String date) {
    return 'Du $date';
  }

  @override
  String whenUntil(String date) {
    return 'Au $date';
  }

  @override
  String get whenHour => 'Heure';

  @override
  String get whenMinute => 'Minute';

  @override
  String get opensReady => 'Prêt à ouvrir';

  @override
  String opensWhen(String when) {
    return 'S’ouvre $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'S’ouvre pour $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'dans $minutes min';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $countString jours',
      one: 'dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'aujourd’hui à $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'demain à $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day à $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time pour l’autre';
  }

  @override
  String get photoAdd => 'Ajouter une photo';

  @override
  String get photoChange => 'Changer la photo';

  @override
  String get capsuleFailed => 'Impossible de l’ouvrir. Réessaie plus tard.';

  @override
  String get lettersTitle => 'Lettres du futur';

  @override
  String get lettersEmpty => 'Écris au futur';

  @override
  String lettersEmptyBody(String name) {
    return 'Scelle une lettre, une photo ou une promesse pour $name. Elle s’ouvre le jour que tu choisis : un anniversaire, un voyage, ou un mardi comme les autres.';
  }

  @override
  String get lettersWrite => 'Écrire une lettre';

  @override
  String lettersForYou(String name) {
    return 'Pour toi, de $name';
  }

  @override
  String letterFrom(String name) {
    return 'Une lettre de $name';
  }

  @override
  String letterFor(String name) {
    return 'Une lettre pour $name';
  }

  @override
  String letterOpened(String date) {
    return 'Ouverte le $date';
  }

  @override
  String get lettersByYou => 'Écrites par toi';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name l’a lue le $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Livrée — $name doit encore l’ouvrir';
  }

  @override
  String get letterTitleMiss => 'À ouvrir quand je te manque';

  @override
  String get letterTitleSad => 'À ouvrir quand tu es triste';

  @override
  String get letterTitleSleep => 'À ouvrir quand tu ne dors pas';

  @override
  String get letterTitleFriends => 'À ouvrir à notre amiversaire';

  @override
  String get letterTitleCouple => 'À ouvrir à notre anniversaire';

  @override
  String get letterTitleLaugh => 'À ouvrir quand tu as besoin de rire';

  @override
  String get letterTitleBirthday => 'À ouvrir le jour de ton anniversaire';

  @override
  String get letterTomorrow => 'Demain';

  @override
  String get letterInWeek => 'Dans une semaine';

  @override
  String get letterInMonth => 'Dans un mois';

  @override
  String get letterInYear => 'Dans un an';

  @override
  String get letterOurFriends => 'Notre amiversaire 👯';

  @override
  String get letterOurCouple => 'Notre anniversaire 💞';

  @override
  String get letterWhenHelp => 'Quand doit-elle s’ouvrir ?';

  @override
  String get letterFuture => 'Choisis un moment dans le futur';

  @override
  String get letterChoose => 'Choisis quand elle s’ouvre';

  @override
  String letterSealed(String emoji, String when) {
    return 'Scellée $emoji s’ouvre $when';
  }

  @override
  String get letterEnvelope => 'Sur l’enveloppe';

  @override
  String get letterYours => 'Ta lettre';

  @override
  String letterDear(String name) {
    return 'Pour $name,';
  }

  @override
  String get letterPhoto => 'Glisser une photo à l’intérieur';

  @override
  String get letterWhen => 'Quand s’ouvre-t-elle ?';

  @override
  String get letterPickDate => 'Choisir une date';

  @override
  String get letterSeal => 'Sceller la lettre';

  @override
  String letterSealHint(String name) {
    return '$name verra l’enveloppe, mais pas ce qu’il y a dedans, jusqu’à son ouverture.';
  }

  @override
  String get letterTitle => 'Lettre';

  @override
  String get letterGone => 'Cette lettre a disparu';

  @override
  String get letterGoneBody =>
      'Elle a été supprimée, il n’y a donc rien à ouvrir ici.';

  @override
  String get letterMe => 'Moi';

  @override
  String letterYoursFor(String name) {
    return 'Ta lettre pour $name';
  }

  @override
  String get letterDelete => 'Supprimer la lettre';

  @override
  String get letterDeleteTitle => 'Supprimer cette lettre ?';

  @override
  String letterDeleteBody(String name) {
    return '$name ne la recevra pas.';
  }

  @override
  String get letterYou => 'toi';

  @override
  String get letterShare => 'Partager cette lettre';

  @override
  String get letterNoPeek => 'On ne triche pas ! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n j';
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
    return 'Scellée jusqu’au $date';
  }

  @override
  String letterToGo(String left) {
    return 'Encore $left';
  }

  @override
  String letterWritten(String date) {
    return 'Écrite le $date';
  }

  @override
  String get letterOpen => 'Ouvrir la lettre';

  @override
  String letterShareText(String emoji, String url) {
    return 'Une lettre qui a attendu son jour $emoji\nDuosy est une app pour les couples et les meilleurs amis : écris une lettre maintenant, elle s’ouvre le jour que tu choisis. Essaie avec ta personne : $url';
  }

  @override
  String get letterSharePicture => 'Voici l’image que les gens verront';

  @override
  String get plusBanner =>
      'Envois illimités et plus encore avec Duosy Plus — pour vous deux ✨';

  @override
  String get todoNewList => 'Nouvelle liste';

  @override
  String get todoEditList => 'Modifier la liste';

  @override
  String get todoNewListHint =>
      'Courses, préparatifs, maison… une liste pour chaque chose';

  @override
  String get todoEditListHint => 'Renomme-la ou choisis un nouvel emoji';

  @override
  String get todoListExample => 'Courses, Préparatifs…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Enregistrer la liste';

  @override
  String get todoDeleteList => 'Supprimer la liste';

  @override
  String commonDeleteNamed(String title) {
    return 'Supprimer « $title » ?';
  }

  @override
  String get todoDeleteListBody =>
      'Ses tâches sont aussi supprimées, pour vous deux.';

  @override
  String get todoTitle => 'Nos tâches';

  @override
  String get todoNewTask => 'Nouvelle tâche';

  @override
  String get todoEditTask => 'Modifier la tâche';

  @override
  String get todoForWho => 'Pour toi, pour l’autre ou pour vous deux';

  @override
  String get todoShowAll => 'Tout afficher';

  @override
  String get todoShowMine => 'Afficher seulement les miennes';

  @override
  String get commonAll => 'Tout';

  @override
  String get todoToDo => 'À faire';

  @override
  String todoForYou(String num) {
    return '$num pour toi';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num en retard';
  }

  @override
  String get todoAllDone => 'Tout est fait !';

  @override
  String todoLeft(String num) {
    return '$num à faire';
  }

  @override
  String get todoTeamwork => 'Plus rien ici. Belle équipe 💜';

  @override
  String get todoJustYours => 'Seulement tes tâches';

  @override
  String get todoTogether => 'Cochez-les ensemble';

  @override
  String get todoNoneYou => 'Rien pour toi !';

  @override
  String get todoNone => 'Rien à faire !';

  @override
  String get todoNoneBody =>
      'Ajoute une tâche pour toi, pour l’autre ou pour vous deux.';

  @override
  String get todoBoth => 'À deux';

  @override
  String get todoFirst => 'Ajoute ta première tâche';

  @override
  String get commonAllDoneHere => 'Tout est fait ici';

  @override
  String get todoTicked => 'Tout est coché sur cette liste';

  @override
  String todoDoneCount(String num) {
    return 'Fait ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'En retard · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Fait par $name';
  }

  @override
  String get todoMarkUndone => 'Marquer comme à faire';

  @override
  String get todoMarkDone => 'Marquer comme fait';

  @override
  String get todoAdd => 'Ajouter une tâche';

  @override
  String get todoWeekend => 'Ce week-end';

  @override
  String get todoWhat => 'Que faut-il faire ?';

  @override
  String get todoList => 'Liste';

  @override
  String get todoWho => 'Qui s’en occupe ?';

  @override
  String get commonWhen => 'Quand ?';

  @override
  String get todoNoDate => 'Sans date';

  @override
  String get todoAddTask => 'Ajouter la tâche';

  @override
  String get todoDeleteTask => 'Supprimer la tâche';

  @override
  String get wishTitle => 'Envies';

  @override
  String get wishTogether => 'Ensemble';

  @override
  String get wishGifts => 'Cadeaux';

  @override
  String get wishIdeas => 'Idées à essayer';

  @override
  String get wishNothing => 'Rien ici pour l’instant';

  @override
  String get wishAddBelow => 'Ajoutes-en une avec le bouton ci-dessous';

  @override
  String get wishAllDone => 'Vous avez fait toute cette liste ensemble';

  @override
  String wishTheirs(String name) {
    return 'Les envies de $name';
  }

  @override
  String get wishHint => 'Glisse-lui que cette liste existe 😉';

  @override
  String get wishYours => 'Tes envies';

  @override
  String get wishAddLove => 'Ajoute ce que tu aimerais recevoir';

  @override
  String wishOnlyYou(String name) {
    return 'Toi seul(e) peux les modifier. $name voit la liste.';
  }

  @override
  String get wishDreamsDone => 'Tous les rêves sont réalisés !';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString idées à essayer',
      one: '1 idée à essayer',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Choisis-en une et lance-toi 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '$num faites ensemble jusqu’ici $emoji';
  }

  @override
  String get wishSecretTitle => 'Liste de cadeaux secrète 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name peut marquer un cadeau en secret : « Je m’en charge ». Tu ne verras jamais lesquels.';
  }

  @override
  String get wishDream => 'Rêvez de choses à faire';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Restos à tester, endroits à voir, idées de sortie, expériences. Ajoutez-les ici et cochez-les ensemble.',
      'other': 'Restos à tester, endroits à voir, idées de rendez-vous, expériences. Ajoutez-les ici et cochez-les ensemble.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Ajouter une envie';

  @override
  String get wishOrStart => 'Ou commence par…';

  @override
  String wishDoneTogether(String num) {
    return 'Fait ensemble ($num)';
  }

  @override
  String get wishClaimed => 'C’est toi qui l’offres 🤫';

  @override
  String get wishClaim => 'Je m’en charge';

  @override
  String get wishGot => 'Reçu 🎉';

  @override
  String get wishDone => 'Fait ✓';

  @override
  String get wishIGot => 'Je l’ai eu';

  @override
  String get wishWeDid => 'On l’a fait !';

  @override
  String get commonOpenLink => 'Ouvrir le lien';

  @override
  String get wishAddGift => 'Ajouter une envie de cadeau';

  @override
  String get wishDeleteTitle => 'Supprimer cette envie ?';

  @override
  String get commonRemovedBoth => 'C’est retiré pour vous deux.';

  @override
  String get wishNewGift => 'Nouvelle envie de cadeau';

  @override
  String get wishNew => 'Nouvelle envie';

  @override
  String get wishGiftIdea => 'Idée de cadeau';

  @override
  String get wishEdit => 'Modifier l’envie';

  @override
  String get wishKind => 'Quel genre ?';

  @override
  String get wishGiftForMe => 'Un cadeau pour moi';

  @override
  String get wishOnlyYouTitle => 'Toi seul(e) peux la modifier';

  @override
  String wishCanSay(String name) {
    return '$name peut dire en secret « Je m’en charge ».';
  }

  @override
  String get wishWhatGift => 'Qu’aimerais-tu recevoir ?';

  @override
  String get wishWhichRestaurant => 'Quel restaurant ?';

  @override
  String get wishWhereTo => 'Où aller ?';

  @override
  String get wishWhatIsIt => 'Qu’est-ce que c’est ?';

  @override
  String get wishNotes => 'Notes (taille, couleur, pourquoi…)';

  @override
  String get wishLink => 'Lien (facultatif)';

  @override
  String get wishPrice => 'Prix (facultatif)';

  @override
  String get wishAddTo => 'Ajouter aux envies';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Quel genre de sortie ?',
      'other': 'Quel genre de rendez-vous ?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Choisis une idée, ou invente la tienne';

  @override
  String get dateGoalHangout => 'Votre objectif de sorties';

  @override
  String get dateGoalDate => 'Votre objectif de rendez-vous';

  @override
  String get dateOftenHangout => 'À quel rythme voulez-vous sortir ensemble ?';

  @override
  String get dateOftenDate => 'À quel rythme voulez-vous une soirée à deux ?';

  @override
  String get datePerWeek => 'Par semaine';

  @override
  String get datePerMonth => 'Par mois';

  @override
  String get dateFewer => 'Moins';

  @override
  String get dateMore => 'Plus';

  @override
  String get dateSaveGoal => 'Enregistrer l’objectif';

  @override
  String get dateRemoveGoal => 'Retirer l’objectif';

  @override
  String get dateHangouts => 'Sorties';

  @override
  String get dateNight => 'Soirée à deux';

  @override
  String get dateThisMonth => 'ce mois-ci';

  @override
  String get dateHangoutsIn => 'sorties';

  @override
  String get dateDatesIn => 'rendez-vous';

  @override
  String get dateSoFar => 'rendez-vous jusqu’ici';

  @override
  String get dateAvg => 'note moyenne';

  @override
  String get dateHow => 'C’était comment ?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Notez votre sortie, rien que pour vous deux',
      'other': 'Notez votre rendez-vous, rien que pour vous deux',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Calendrier';

  @override
  String get dateOurHangouts => 'Nos sorties';

  @override
  String get dateOurDates => 'Nos rendez-vous';

  @override
  String get datePlanHangout => 'Prévoir une sortie';

  @override
  String get datePlanDate => 'Prévoir un rendez-vous';

  @override
  String get dateSetHangout => 'Fixer un objectif de sorties';

  @override
  String get dateSetDate => 'Fixer un objectif de soirées à deux';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Par exemple une sortie par semaine. On suit ça ensemble.',
      'other': 'Par exemple un rendez-vous par semaine. On suit ça ensemble.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Fixer l’objectif';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Objectif du mois atteint ! $emoji',
      'other': 'Objectif de la semaine atteint ! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'encore $n prévus ce mois-ci',
      'other': 'encore $n prévus cette semaine',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'encore $n ce mois-ci',
      'other': 'encore $n cette semaine',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n mois de suite',
      'other': '🔥 $n semaines de suite',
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
      other: '$countString sorties par mois',
      one: '1 sortie par mois',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sorties par semaine',
      one: '1 sortie par semaine',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rendez-vous par mois',
      one: '1 rendez-vous par mois',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rendez-vous par semaine',
      one: '1 rendez-vous par semaine',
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
      other: '$countString cœurs',
      one: '1 cœur',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Ça avait l’air génial $emoji';
  }

  @override
  String get dateNoted => 'Merci ! C’est noté pour la prochaine fois';

  @override
  String get dateNoneHangout => 'Aucune sortie prévue';

  @override
  String get dateNoneDate => 'Aucun rendez-vous prévu';

  @override
  String get datePutIn => 'Choisis une idée et mets-la au calendrier 💫';

  @override
  String get dateFromWish => 'De vos envies';

  @override
  String get dateIdeas => 'Idées';

  @override
  String get dateOwn => 'Ma propre idée';

  @override
  String get surTitle => 'Surprends-moi';

  @override
  String surFor(String name) {
    return 'Surprendre $name';
  }

  @override
  String get surForYou => 'Pour toi';

  @override
  String get surUnwrapped => 'Déballées';

  @override
  String get surSent => 'Envoyées par toi';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name l’a déballée $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Livrée le $date';
  }

  @override
  String surArrives(String when) {
    return 'Arrive en surprise $when';
  }

  @override
  String get surCallOffTitle => 'Annuler cette surprise ?';

  @override
  String surCallOffBody(String name) {
    return 'Elle n’arrivera pas. $name n’a jamais su qu’elle était en route.';
  }

  @override
  String get surCallOff => 'L’annuler';

  @override
  String get surCalledOff => 'Annulée';

  @override
  String surSentYou(String name) {
    return '$name t’a envoyé une surprise !';
  }

  @override
  String get surTap => 'Touche pour déballer';

  @override
  String surFrom(String name, String emoji) {
    return 'De $name $emoji';
  }

  @override
  String get surHeartBack => 'Renvoyer un cœur';

  @override
  String get surScheduled => 'Programmée 🤫 Effet de surprise garanti';

  @override
  String get surSentToast => 'Surprise envoyée 🎁';

  @override
  String surNoteFor(String name) {
    return 'Un mot secret pour $name…';
  }

  @override
  String get surPickPhoto => 'Choisir une photo';

  @override
  String get surMessage => 'Ajouter un message (facultatif)';

  @override
  String get surCompliment => 'Écrire un compliment';

  @override
  String get surOrPick => 'Ou choisis-en un';

  @override
  String get surNow => 'Tout de suite';

  @override
  String get surThem => 'Crée la surprise';

  @override
  String surRandom(String name) {
    return 'Elle arrive à un moment au hasard dans les 24 prochaines heures. $name ne saura pas quand.';
  }

  @override
  String surStraight(String name) {
    return '$name la reçoit tout de suite.';
  }

  @override
  String get surSchedule => 'Programmer la surprise';

  @override
  String get surSend => 'Envoyer la surprise';

  @override
  String get timeFriends => 'Notre histoire d’amitié';

  @override
  String get timeLove => 'Notre histoire d’amour';

  @override
  String get timeFriendsHint =>
      'Ajoute les moments qui comptent : le jour de votre rencontre, votre premier voyage, les soirées qui vous font encore rire. Vous pouvez tous les deux en ajouter et les modifier.';

  @override
  String get timeLoveHint =>
      'Ajoute les moments qui comptent : votre première conversation, premier rendez-vous, vos voyages, le jour où tout a changé. Vous pouvez tous les deux en ajouter et les modifier.';

  @override
  String get timeAdd => 'Ajouter un moment';

  @override
  String get timeDelete => 'Supprimer ce moment ?';

  @override
  String get commonGoneBoth => 'Il disparaît pour vous deux.';

  @override
  String get timeEdit => 'Modifier le moment';

  @override
  String get timeNew => 'Nouveau moment';

  @override
  String get timeWhat => 'Que s’est-il passé ?';

  @override
  String get timeStory => 'L’histoire (facultatif)';

  @override
  String get timeAddOurs => 'Ajouter à notre histoire';

  @override
  String get timeTapDate => 'Touche pour changer la date';

  @override
  String get togTitle => 'À deux';

  @override
  String get togQuestion => 'Question du jour';

  @override
  String get togNewEvery => 'Une nouvelle question chaque matin';

  @override
  String get togRevealedAnswers => 'Dévoilée — vois les deux réponses';

  @override
  String commonWaitingFor(String name) {
    return 'En attente de $name';
  }

  @override
  String get togKnowMe => 'Tu me connais bien ?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parties t’attendent',
      one: '1 partie t’attend',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Réponds sur toi, $name devine';
  }

  @override
  String get togAdmirer => 'Admiration secrète';

  @override
  String togAdmirerBody(String name) {
    return 'Envoie à $name un mot ou une photo anonyme, dévoile-toi plus tard';
  }

  @override
  String get togPast => 'Questions passées';

  @override
  String get commonSeeAll => 'Tout voir';

  @override
  String get togChat => 'Discussion';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux messages de $name',
      one: '1 nouveau message de $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Messages, photos et vocaux, rien que pour vous deux';

  @override
  String get togNightRitual => 'Rituel de bonne nuit';

  @override
  String get togBothSaid => 'Vous vous êtes dit bonne nuit 💫';

  @override
  String togSaidTurn(String name) {
    return '$name a dit bonne nuit. À toi !';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Mots de bonne nuit, meilleurs moments et un câlin',
      'other': 'Mots de bonne nuit, meilleurs moments et un bisou',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 raisons de t’aimer';

  @override
  String get reasonsSpecial => '100 raisons : tu es unique';

  @override
  String togNewReason(String name) {
    return 'Une nouvelle raison de $name t’attend !';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num sur 100 de $name · une s’ouvre chaque jour';
  }

  @override
  String get togLetters => 'Lettres du futur';

  @override
  String get togLetterOpened => 'Une lettre vient de s’ouvrir pour toi !';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lettres scellées t’attendent',
      one: '1 lettre scellée t’attend',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Écris quelque chose que $name ouvrira plus tard';
  }

  @override
  String get togToUnwrap => 'Une surprise à déballer t’attend !';

  @override
  String get togSurBody => 'Mots secrets, photos, compliments et cadeaux';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Première discussion, premier voyage, chaque grand moment',
      'other': 'Première discussion, premier rendez-vous, chaque grand moment',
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
      other: '$countString moments jusqu’ici',
      one: '1 moment jusqu’ici',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Coin de l’amitié';

  @override
  String get shrineLove => 'Coin de l’amour';

  @override
  String togShrineBuilt(String name) {
    return '$name t’a créé un petit coin ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Un petit espace dédié à $name';
  }

  @override
  String get alwaysTitle => 'Toujours avec moi';

  @override
  String get togCalendar => 'Notre calendrier';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Sorties, voyages, anniversaires et comptes à rebours',
      'other': 'Rendez-vous, voyages, anniversaires et comptes à rebours',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'aujourd’hui';

  @override
  String get lowTomorrow => 'demain';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $countString jours',
      one: 'dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n déjà ce mois-ci',
      'other': '$goal · $n déjà cette semaine',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'À suivre : $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Prévois une sortie avec $name, en vrai ou en ligne',
      'other': 'Prévois un rendez-vous avec $name, en vrai ou en ligne',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody =>
      'Listes partagées pour la maison, les voyages et les projets';

  @override
  String togOpen(String num) {
    return '$num à faire';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num à faire · $num2 pour toi';
  }

  @override
  String get insightsTitle => 'Nos statistiques';

  @override
  String get togInsightsBody => 'Étapes, humeurs et qui fait quoi';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Cadeaux, restos, voyages et idées de sortie',
      'other': 'Cadeaux, restos, voyages et idées de rendez-vous',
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
      other: '$countString envies à réaliser',
      one: '1 envie à réaliser',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Votre plante';

  @override
  String togStreak(String num, String num2) {
    return '🔥 Série de $num jours · record $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux messages',
      one: '1 nouveau message',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'De $name';
  }

  @override
  String get togReadLetter => 'Lire ta lettre';

  @override
  String togLetterFrom(String name) {
    return 'Une lettre de $name vient de s’ouvrir';
  }

  @override
  String get togUnwrap => 'Déballer ta surprise';

  @override
  String get togIsToday => 'C’est aujourd’hui';

  @override
  String get togYourTurn => 'À toi de jouer';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parties avec $name t’attendent',
      one: '1 partie avec $name t’attend',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Répondre à la question du jour';

  @override
  String get togNightBack => 'Répondre bonne nuit';

  @override
  String togAlready(String name) {
    return '$name l’a déjà fait';
  }

  @override
  String get togOpenReason => 'Ouvrir la raison du jour';

  @override
  String togNewOne(String name) {
    return 'Une nouvelle de $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tâches pour toi',
      one: '1 tâche pour toi',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Sur votre liste partagée';

  @override
  String togSayMiss(String name) {
    return 'Dis à quel point $name te manque';
  }

  @override
  String get togSecond => 'Ça prend une seconde';

  @override
  String get togForToday => 'Pour aujourd’hui';

  @override
  String get togPlay => 'Jouer';

  @override
  String get togLove => 'Amour';

  @override
  String get togPlan => 'Projets';

  @override
  String get togBothPick => 'Choisissez chacun combien, puis dévoilez ensemble';

  @override
  String get togWhoMore => 'Dévoilé — vois à qui l’autre manque le plus';

  @override
  String togWaitDots(String name) {
    return 'En attente de $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name a répondu. À toi !';
  }

  @override
  String get togHowMiss => 'À quel point je te manque ?';

  @override
  String get togCollect => 'Les questions répondues s’ajouteront ici.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $countString jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Commencer une série';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Record $best · $countString gels restants',
      one: 'Record $best · 1 gel restant',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend =>
      'Envoyez chacun quelque chose aujourd’hui pour commencer';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Un gel a couvert $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a et $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, couvert par un gel';
  }

  @override
  String plantStreak(String num) {
    return '🔥 Série de $num jours';
  }

  @override
  String get plantBest => 'Meilleure série';

  @override
  String get plantStage => 'Étape';

  @override
  String get plantFreezes => 'Gels restants';

  @override
  String get plantToday => 'Aujourd’hui';

  @override
  String get plantYou => 'Tu as participé';

  @override
  String plantThem(String name) {
    return '$name a participé';
  }

  @override
  String get plantCounts =>
      'Envoyer quelque chose, un petit cœur ou répondre à la question du jour : tout compte. Une journée compte quand vous êtes là tous les deux avant minuit.';

  @override
  String get plantFreezesTitle => 'Gels de série';

  @override
  String plantRefills(String date) {
    return 'Recharge le $date';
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
          'Vous avez $countString gels par mois$extra. Si un jour est manqué, un gel est utilisé automatiquement et votre série est gardée. Les gels non utilisés ne sont pas reportés.',
      one:
          'Vous avez 1 gel par mois$extra. Si un jour est manqué, un gel est utilisé automatiquement et votre série est gardée. Les gels non utilisés ne sont pas reportés.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 avec Plus)';

  @override
  String get plantGetMore => 'Plus de gels avec Plus';

  @override
  String get plantMilestones => 'Étapes';

  @override
  String get commonYear1 => '1 an';

  @override
  String plantYears(String num) {
    return '🌸 $num ans';
  }

  @override
  String get plantHow => 'Comment fonctionne la plante ?';

  @override
  String get plantThirsty =>
      'Votre plante a soif. Participez tous les deux aujourd’hui pour la ranimer 💧';

  @override
  String get plantBloomKeep =>
      'En pleine fleur 🌸 Continuez votre série ensemble';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Floraison année $year : encore $countString jours 🌸',
      one: 'Floraison année $year : encore 1 jour 🌸',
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
      other: 'Encore $countString jours avant la prochaine étape : $stage',
      one: 'Encore 1 jour avant la prochaine étape : $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'hier';

  @override
  String plantEnded(String num, String day) {
    return 'Votre série de $num jours s’est arrêtée $day';
  }

  @override
  String get plantEndedBody =>
      'Il ne restait aucun gel. Votre plante garde sa taille et votre meilleure série est enregistrée. Soyez là tous les deux aujourd’hui pour la ranimer.';

  @override
  String plantCovered(String day) {
    return 'Un gel a couvert $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Rien n’est perdu : votre série de $num jours est sauve.';
  }

  @override
  String get plantTodayCounts => 'Aujourd’hui compte !';

  @override
  String plantComeBack(String num) {
    return 'Revenez demain pour atteindre $num jours.';
  }

  @override
  String get plantBothNeed =>
      'Il manque encore votre participation à tous les deux.';

  @override
  String plantTheyIn(String name) {
    return '$name a participé. À toi !';
  }

  @override
  String plantYouIn(String name) {
    return 'Tu as participé. En attente de $name.';
  }

  @override
  String get plantRevive => 'Ranimez votre plante aujourd’hui';

  @override
  String get plantStart => 'Commencez votre série aujourd’hui';

  @override
  String plantTimeLeft(String time) {
    return 'Encore $time aujourd’hui';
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
    return '$who Plus aucun gel : si aujourd’hui est manqué, la série s’arrête.';
  }

  @override
  String plantSafe(String who) {
    return '$who Si aujourd’hui est manqué, un gel est utilisé automatiquement.';
  }

  @override
  String get plantG1 => 'Soyez là chaque jour, tous les deux';

  @override
  String plantG1b(String name) {
    return 'Envoyez une photo, un mot ou un vocal, touchez le cœur, ou répondez à la question du jour. Une journée compte quand toi ET $name avez fait l’une de ces choses avant minuit.';
  }

  @override
  String get plantG2 => 'Votre série augmente d’un jour à la fois';

  @override
  String get plantG2b =>
      'En faire plus le même jour n’ajoute rien. Une journée ensemble = +1.';

  @override
  String get plantG3 => 'La plante grandit à chaque étape';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 et 100 jours, puis pleine fleur à 1 an (365 jours). Elle ne rétrécit jamais.';

  @override
  String get plantG4 => 'Un rappel à 20 h';

  @override
  String get plantG4b =>
      'Si votre série est en cours et que quelqu’un n’a pas encore participé, un petit rappel arrive en douceur.';

  @override
  String get plantG5 => 'Un jour manqué ? Un gel vous sauve';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Un gel est utilisé automatiquement et votre série est gardée (elle n’augmente simplement pas ce jour-là). Vous avez 3 gels par mois. Ils se rechargent le 1er et ne sont pas reportés.',
      'other': 'Un gel est utilisé automatiquement et votre série est gardée (elle n’augmente simplement pas ce jour-là). Vous avez 1 gel (3 avec Plus) par mois. Ils se rechargent le 1er et ne sont pas reportés.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Plus de gels ? La plante a soif';

  @override
  String get plantG6b =>
      'La série revient à 0 et la plante se fane. Elle ne meurt jamais, garde sa taille, et votre meilleure série est enregistrée. Soyez là ensemble le lendemain pour la ranimer. Elle grandit de nouveau quand votre nouvelle série atteint sa prochaine étape.';

  @override
  String get plantG7 => 'Après un an : les années de floraison';

  @override
  String get plantG7b =>
      'À 365 jours, la plante est en pleine fleur. Continuez, et chaque année de plus ensemble donne une année de floraison : 2 ans à 730 jours, 3 ans à 1 095 jours, et ainsi de suite. Vous recevez une notification à chacune.';

  @override
  String get plantHowTitle => 'Comment fonctionne votre plante';

  @override
  String get plantHowBody =>
      'Vous la faites grandir ensemble, jour après jour.';

  @override
  String get commonGotIt => 'Compris';

  @override
  String plantThirstyStage(String stage) {
    return '💧 $stage (a soif)';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Pleine fleur · année $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Étape $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Choix deviné : $guess';
  }

  @override
  String get gameAnswer5 => 'Réponds à 5 questions sur toi';

  @override
  String gameSwap(String name) {
    return '$name essaie de deviner tes réponses. Puis on échange !';
  }

  @override
  String get gameStart => 'Commencer une partie';

  @override
  String get gameMine => 'Mes questions';

  @override
  String get gameWriteOwn => 'Écris les tiennes';

  @override
  String gameWritten(String num) {
    return '$num écrites';
  }

  @override
  String get gameSchedule => 'Programme';

  @override
  String get gameNone => 'Aucune partie pour l’instant.';

  @override
  String get gameAboutYou => 'Sur toi';

  @override
  String gameAbout(String name) {
    return 'Sur $name';
  }

  @override
  String get gameYourTurn => 'À toi';

  @override
  String get gameScores => 'Vos scores';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parties',
      one: '1 partie',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num sans faute';
  }

  @override
  String gameYouKnow(String name) {
    return 'Tu connais $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name te connaît';
  }

  @override
  String get gameSAnswer => 'Réponds sur toi';

  @override
  String gameSWaitAnswer(String name) {
    return 'En attente des réponses de $name';
  }

  @override
  String gameSGuess(String name) {
    return 'Devine les réponses de $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$name doit encore deviner';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Score $num/$total';
  }

  @override
  String get gameSExpired => 'Expirée · personne n’a joué pendant 2 jours';

  @override
  String get gameSYou => 'Tu l’as annulée';

  @override
  String gameSThey(String name) {
    return '$name l’a annulée';
  }

  @override
  String get commonOff => 'Désactivé';

  @override
  String get commonSoon => 'Bientôt';

  @override
  String get commonTomorrow => 'Demain';

  @override
  String gameNext(String when) {
    return 'Prochaine : $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Prochaine : $when · sur toi';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Prochaine : $when · sur $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Tu me connais bien ? J’ai eu $num/$total sur $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Tu me connais bien ? $name a eu $num/$total sur moi. $verdict';
  }

  @override
  String get gameSent => 'Envoyé dans la discussion';

  @override
  String get gameCancelTitle => 'Annuler cette partie ?';

  @override
  String get gameCancelBody =>
      'Personne n’a de score. Tu peux en commencer une autre à tout moment.';

  @override
  String get gameCancel => 'Annuler la partie';

  @override
  String get gameKeep => 'Continuer à jouer';

  @override
  String get gameNotFound => 'Partie introuvable';

  @override
  String get gameNotFoundBody =>
      'Elle vient peut-être d’une ancienne association.';

  @override
  String get gameExpired => 'Cette partie a expiré';

  @override
  String get gameCancelled => 'Partie annulée';

  @override
  String get commonSending => 'Envoi…';

  @override
  String get gameGuessesSent => 'Réponses devinées envoyées';

  @override
  String get gameGetting => 'Calcul de ton score…';

  @override
  String get gameAllAnswered => 'Tout est répondu';

  @override
  String get gameSendThem => 'Envoie-les, ou reviens pour changer la dernière.';

  @override
  String get gameSendMine => 'Envoyer mes réponses';

  @override
  String get gameChangeLast => 'Changer ma dernière réponse';

  @override
  String gameAsked(String name) {
    return '$name te demande ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'Que dirait $name ?';
  }

  @override
  String get gamePrev => 'Question précédente';

  @override
  String gameLeaveGuess(String name) {
    return 'Tu peux partir, la partie reste ouverte. Nous te préviendrons quand $name aura deviné.';
  }

  @override
  String get gameLeaveTurn =>
      'Tu peux partir, la partie reste ouverte. Nous te préviendrons quand ce sera à toi de deviner.';

  @override
  String get gameLeave => 'Quitter pour l’instant';

  @override
  String gameV1(String emoji) {
    return 'Âmes sœurs ! $emoji';
  }

  @override
  String get gameV2 => 'Presque parfait ✨';

  @override
  String get gameV3 => 'Plutôt proche 😊';

  @override
  String get gameV4 => 'Encore à apprendre 😅';

  @override
  String get gameV5 => 'C’est l’heure d’une vraie discussion 🙈';

  @override
  String get gameYouScored => 'Ton score';

  @override
  String gameTheyScored(String name) {
    return 'Score de $name';
  }

  @override
  String get gameAnswers => 'Les réponses';

  @override
  String get gameShare => 'Partager le résultat';

  @override
  String gameShareText(String link) {
    return 'On se connaît bien ? On a joué sur Duosy, une app pour les couples et les meilleurs amis. Essaie avec ta personne : $link';
  }

  @override
  String get gameToChat => 'Envoyer dans la discussion';

  @override
  String get gameAgain => 'Rejouer — à toi de répondre';

  @override
  String get gsWhich => 'Quelles questions ?';

  @override
  String get gsGuesses => 'Ta personne devine tes réponses.';

  @override
  String get gs5of100 => '5 de nos 100 questions, nouvelles à chaque fois';

  @override
  String get gsWriteFirst => 'Écris d’abord tes propres questions';

  @override
  String get gsUpTo5 =>
      'Choisis-en jusqu’à 5 des tiennes. Les nôtres complètent';

  @override
  String get gs2plus3 => '2 des tiennes + 3 des nôtres';

  @override
  String get gsWriteOne => 'Écris d’abord une question à toi';

  @override
  String gsPickUpTo(String num) {
    return 'Choisis-en jusqu’à $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num choisies · $num2 des nôtres pour faire 5';
  }

  @override
  String get gsPicked5 => '5 choisies · toutes à toi';

  @override
  String get gsPickOne => 'Choisis-en au moins une';

  @override
  String get gsStart => 'Commencer la partie';

  @override
  String get gsNew => 'Nouvelle question';

  @override
  String get gsAskSelf => 'Question sur toi';

  @override
  String gsAskSelfBody(String name) {
    return 'Écris des questions dont toi seul(e) connais la réponse. $name les devine dans une partie.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Toi seul(e) peux les voir. $name les découvre dans une partie.';
  }

  @override
  String get gsTapTrue => 'Touche maintenant la réponse vraie pour toi';

  @override
  String get gsWriteQ => 'Écris la question';

  @override
  String get gsFillAll => 'Remplis chaque option';

  @override
  String get gsTapAnswer => 'Touche la réponse vraie pour toi';

  @override
  String get gsDelete => 'Supprimer cette question ?';

  @override
  String get gsDeleteBody => 'Elle n’apparaîtra plus dans les parties.';

  @override
  String get gsEdit => 'Modifier la question';

  @override
  String get gsIdea => 'Besoin d’une idée ? Touches-en une';

  @override
  String get gsQuestion => 'Question';

  @override
  String get gsOptions => 'Options · touche celle qui est vraie pour toi';

  @override
  String gsHasToGuess(String name) {
    return '$name doit la deviner.';
  }

  @override
  String get gsAddOption => 'Ajouter une option';

  @override
  String get gsAdd => 'Ajouter la question';

  @override
  String get gsPickDay => 'Choisis au moins un jour';

  @override
  String gsWillArrive(String days, String time) {
    return 'Les parties arriveront $days à $time';
  }

  @override
  String get gsOff => 'Programme désactivé';

  @override
  String get gsTitle => 'Programme des parties';

  @override
  String get gsAuto => 'Envoyer des parties automatiquement';

  @override
  String gsTurns(String name) {
    return 'Chacun son tour : sur toi, puis sur $name.';
  }

  @override
  String get gsDays => 'Jours';

  @override
  String get gsEveryDay => 'Tous les jours';

  @override
  String get gsTime => 'Heure';

  @override
  String get commonChange => 'Changer';

  @override
  String get gsQuestions => 'Questions';

  @override
  String get gs5short => '5 de nos 100 questions';

  @override
  String get gsEach => 'Les questions de chacun (les nôtres s’il n’y en a pas)';

  @override
  String get gs2their => '2 des vôtres + 3 des nôtres';

  @override
  String get gsWaits => 'Une nouvelle partie attend la fin de la précédente.';

  @override
  String get gsMyAnswer => 'C’est ma réponse';

  @override
  String gsOption(String num) {
    return 'Option $num';
  }

  @override
  String get gsRemoveOption => 'Retirer l’option';

  @override
  String get missTitle => 'Manquomètre';

  @override
  String get missPast => 'Jours passés';

  @override
  String missHow(String name) {
    return 'À quel point $name te manque aujourd’hui ?';
  }

  @override
  String missAlready(String name) {
    return '$name a déjà répondu 👀 À toi !';
  }

  @override
  String missSecret(String name) {
    return 'Ta réponse reste secrète jusqu’à celle de $name';
  }

  @override
  String get missLock => 'Valider ma réponse';

  @override
  String missLocked(String num, String emoji) {
    return 'Validé : $num % $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'En attente de la réponse de $name. Vous verrez les résultats en même temps.';
  }

  @override
  String missSync(String emoji) {
    return 'Parfaitement synchro $emoji Vous vous manquez autant.';
  }

  @override
  String missWin(String name) {
    return 'Tu gagnes cette manche — $name te manque encore plus 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'Tu manques encore plus à $name aujourd’hui 🥺';
  }

  @override
  String get missIn => 'Les résultats sont là !';

  @override
  String get missTomorrow => 'Reviens demain pour une nouvelle manche';

  @override
  String missPillYou(String num, String emoji) {
    return 'Toi $num % $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num % $emoji';
  }

  @override
  String qYear(String num) {
    return 'Année $num';
  }

  @override
  String qDay(String num) {
    return 'Jour $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Jour $num sur $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Année $num · Jour $num2 sur $total';
  }

  @override
  String qCount(String num) {
    return '$num questions';
  }

  @override
  String get qUpdated => 'Réponse mise à jour';

  @override
  String qShare(String emoji, String link) {
    return 'Notre question du jour sur Duosy $emoji\nUne app pour les couples et les meilleurs amis : une nouvelle question chaque jour, et chacun voit la réponse de l’autre une fois que les deux ont répondu. Essaie avec ta personne : $link';
  }

  @override
  String get qChangePack => 'Changer de pack de questions';

  @override
  String get qStillOpen => 'ENCORE OUVERTE DEPUIS HIER';

  @override
  String get qOfDay => 'QUESTION DU JOUR';

  @override
  String qEarlier(String name) {
    return '$name y a déjà répondu — réponds pour voir';
  }

  @override
  String qAnswered(String name) {
    return '$name a répondu — réponds pour voir';
  }

  @override
  String get qHint =>
      'Ta réponse… dévoilée seulement quand vous aurez répondu tous les deux';

  @override
  String get qUpdate => 'Mettre à jour ma réponse';

  @override
  String get qEditMine => 'Modifier ma réponse';

  @override
  String qNudge(String name) {
    return 'Relancer $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$name a reçu ta relance $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Réaction envoyée $emoji';
  }

  @override
  String get qShareCard => 'Partager cette carte';

  @override
  String get qStayOpen =>
      'Les questions sans réponse restent ouvertes quelques jours.';

  @override
  String get qArrives => 'Une nouvelle question arrive chaque matin.';

  @override
  String qReact(String emoji) {
    return 'Réagir $emoji';
  }

  @override
  String get qNoPast => 'Aucune question passée';

  @override
  String get qNoPastBody =>
      'Répondez ensemble chaque jour pour créer votre collection.';

  @override
  String get q18 => 'As-tu 18 ans ou plus ?';

  @override
  String get q18Body => 'Le pack Épicé contient des questions pour adultes.';

  @override
  String get q18Ok => 'J’ai 18 ans ou plus';

  @override
  String qConfirmToo(String name) {
    return '$name doit confirmer aussi';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack est réservé aux adultes, vous confirmez donc tous les deux avoir 18 ans ou plus. Nous demanderons à $name de le choisir aussi.';
  }

  @override
  String qAsk(String name) {
    return 'Demander à $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Demandé à $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name a confirmé. Choisis $pack à nouveau.';
  }

  @override
  String qNight(String name) {
    return 'C’est la nuit pour $name. Réessaie quand ce sera le matin là-bas.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Tu as déjà demandé à $name aujourd’hui.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack commence à votre prochaine question';
  }

  @override
  String qPackOn(String pack) {
    return 'Pack $pack choisi';
  }

  @override
  String get qPacks => 'Packs de questions';

  @override
  String get qPacksBody => 'Le genre de questions que vous recevez';

  @override
  String get gnTitle => 'Bonne nuit';

  @override
  String get gnSweet => 'Faites de beaux rêves, tous les deux 💫';

  @override
  String get gnTime => 'C’est l’heure de dire bonne nuit';

  @override
  String get gnBoth => 'Vous vous êtes dit bonne nuit ce soir.';

  @override
  String gnShare(String name) {
    return 'Partage le meilleur de ta journée avec $name.';
  }

  @override
  String get gnEarly =>
      'Le rituel est pour le soir, mais tu peux dire bonne nuit en avance.';

  @override
  String gnNotYet(String name) {
    return '$name n’a pas encore dit bonne nuit';
  }

  @override
  String gnWaiting(String name) {
    return 'En attente du bonne nuit de $name…';
  }

  @override
  String get gnPast => 'Nuits passées';

  @override
  String get gnP1 => 'Fais de beaux rêves 💤';

  @override
  String get gnP2 => 'Bonne nuit, toi 🌙';

  @override
  String get gnP3 => 'Bonne nuit, je t’aime 🌙';

  @override
  String get gnP4 => 'Vivement demain ✨';

  @override
  String get gnP5 => 'Dors bien 🧸';

  @override
  String get gnMic => 'Autorise le micro pour enregistrer un vocal';

  @override
  String get gnNoRecord => 'Impossible de démarrer l’enregistrement';

  @override
  String get gnSent => 'Bonne nuit envoyé 🌙';

  @override
  String get gnYours => 'Ton bonne nuit';

  @override
  String gnFor(String name) {
    return 'Mot de bonne nuit pour $name';
  }

  @override
  String get gnBest => 'Meilleur moment de ma journée';

  @override
  String get gnSmile => 'Quelque chose qui t’a fait sourire aujourd’hui';

  @override
  String get gnRemoveVoice => 'Retirer le vocal';

  @override
  String get gnVoice => 'Vocal';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Câlin inclus $emoji',
      'other': 'Bisou inclus $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Ajouter un câlin de bonne nuit',
      'other': 'Ajouter un bisou de bonne nuit',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Dire bonne nuit';

  @override
  String get gnBestMoment => '✨ Meilleur moment';

  @override
  String get rsByYou => 'Écrites par toi';

  @override
  String get rsNone => 'Aucune raison pour l’instant';

  @override
  String rsNoneBody(String name) {
    return 'Quand $name écrit des raisons pour toi, une s’ouvre ici chaque jour.';
  }

  @override
  String get rsSoFar => 'Tes raisons jusqu’ici';

  @override
  String rsOf(String num, String total) {
    return 'Raison $num sur $total';
  }

  @override
  String rsMore(String name) {
    return '$name a encore à écrire ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num en attente · prochaine $when';
  }

  @override
  String rsHere(String num) {
    return 'La raison n° $num est là !';
  }

  @override
  String get rsTap => 'Touche pour l’ouvrir';

  @override
  String get rsI1 => 'Ta façon de…';

  @override
  String get rsI2 => 'Toujours, tu…';

  @override
  String get rsI3 => 'J’adore quand tu…';

  @override
  String get rsI4 => 'Avec toi, je me sens…';

  @override
  String get rsI5 => 'Personne d’autre ne peut…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when pour $name $emoji';
  }

  @override
  String get rsFirst => 'Écris ta première raison';

  @override
  String rsFirstBody(String name) {
    return 'Ajoutes-en autant que tu veux, jusqu’à 100. $name en reçoit une chaque matin.';
  }

  @override
  String get rsAdd => 'Ajouter une raison';

  @override
  String get rsDelete => 'Supprimer cette raison ?';

  @override
  String rsDeleteBody(String name) {
    return '$name ne la recevra pas.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num sur $total écrites · $num2 lues par $name';
  }

  @override
  String rsRead(String name) {
    return 'Lue par $name ✓';
  }

  @override
  String get rsDelivered => 'Livrée, pas encore lue';

  @override
  String rsNumber(String num) {
    return 'Raison n° $num';
  }

  @override
  String get rsWhy => 'Pourquoi cette personne est-elle unique ?';

  @override
  String get rsAddBtn => 'Ajouter la raison';

  @override
  String shFor(String name) {
    return 'Pour $name';
  }

  @override
  String shMade(String name) {
    return 'Fait pour toi par $name';
  }

  @override
  String shBestie(String name) {
    return 'Pour $name, bestie pour la vie';
  }

  @override
  String shWithLove(String name) {
    return 'Pour $name, avec amour';
  }

  @override
  String shNotBuilt(String name) {
    return '$name n’a pas encore créé ton petit coin';
  }

  @override
  String get shBuildHint =>
      'Crée d’abord le sien. Le message passera peut-être 😉';

  @override
  String get shBuild => 'Créer le sien';

  @override
  String get shFavTitle => 'Une chose préférée';

  @override
  String get shFavSub => 'De quoi s’agit-il ?';

  @override
  String shFav(String thing) {
    return 'Ce que tu préfères : $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'Ce qu’il ou elle préfère : $thing';
  }

  @override
  String get shWriteHere => 'Écris ici';

  @override
  String get shMessage => 'Un message pour ta personne';

  @override
  String get shHeart => 'Quelque chose qui vient du cœur';

  @override
  String get shName => 'Donne un nom à ton petit coin';

  @override
  String get shRemovePhoto => 'Retirer cette photo ?';

  @override
  String get shLeaves => 'Elle quitte le petit coin.';

  @override
  String get commonRemove => 'Retirer';

  @override
  String get commonPhotos => 'Photos';

  @override
  String shAddUpTo(String num) {
    return 'Ajoute jusqu’à $num photos de ta personne';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num photos sur $total';
  }

  @override
  String get shFavs => 'Choses préférées';

  @override
  String get shFavsBody => 'Sa chanson, son plat, son endroit préféré…';

  @override
  String get shMessages => 'Messages';

  @override
  String get shMessagesBody => 'Laisse de petits messages à lire quand on veut';

  @override
  String get shMemories => 'Souvenirs communs';

  @override
  String get shMemoriesBody => 'Épingle vos souvenirs préférés';

  @override
  String get shLongPress =>
      'Appuie longtemps sur un élément pour le retirer. Ta personne voit ce petit coin dans son onglet « De toi ».';

  @override
  String get shNoPhotos => 'Aucune photo pour l’instant';

  @override
  String get shNoMessages => 'Aucun message pour l’instant';

  @override
  String get shNoPinned => 'Aucun souvenir épinglé';

  @override
  String get commonRename => 'Renommer';

  @override
  String shTheme(String name) {
    return 'Thème $name';
  }

  @override
  String get shPin => 'Épingler un souvenir';

  @override
  String get shPinBody => 'Choisis l’un de vos envois';

  @override
  String get shNoMemories => 'Aucun souvenir pour l’instant';

  @override
  String get inOnDuosy => 'sur Duosy';

  @override
  String get inTogether => 'ensemble';

  @override
  String get inFriendship => 'd’amitié';

  @override
  String get tallyTogether => 'ensemble';

  @override
  String get tallyFriends => 'd’amitié';

  @override
  String get inWeeks => 'Votre temps ensemble, semaine après semaine';

  @override
  String get inWho => 'Qui fait quoi';

  @override
  String get inMood => 'Humeur, 2 dernières semaines';

  @override
  String get inNumbers => 'En chiffres';

  @override
  String get inMoments => 'Moments mémorables';

  @override
  String inStreak(String num, String num2) {
    return 'Série de $num jours · record $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString petits cœurs',
      one: '1 petit cœur',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString petits cœurs d’amour',
      one: '1 petit cœur d’amour',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Connectés sur Duosy';

  @override
  String get inFirstPhoto => 'Première photo';

  @override
  String get inSendOne => 'Envoies-en une !';

  @override
  String get in7 => 'Série de 7 jours';

  @override
  String get in30 => 'Série de 30 jours';

  @override
  String get in100 => 'Série de 100 jours';

  @override
  String get inYear => 'Une année entière';

  @override
  String get inBloom => 'Pleine fleur !';

  @override
  String get in100Mem => '100 souvenirs communs';

  @override
  String get inFirstHang => 'Première sortie prévue et vécue';

  @override
  String get inFirstDate => 'Premier rendez-vous prévu et vécu';

  @override
  String get inPlanOne => 'En prévoir un';

  @override
  String get inFirstLetter => 'Première lettre ouverte';

  @override
  String get inWriteOne => 'En écrire une';

  @override
  String get in25 => '25 raisons dévoilées';

  @override
  String get in50 => '50 questions du jour';

  @override
  String inReached(String num, String total) {
    return '$num sur $total atteintes';
  }

  @override
  String get inOffline =>
      'Il faut internet pour ça. Vérifie ta connexion, puis touche pour réessayer.';

  @override
  String get inCounting => 'Calcul en cours';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString choses partagées en 8 semaines',
      one: '1 chose partagée en 8 semaines',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Photos, mots, messages, lettres, bonnes nuits et tâches faites',
      'other':
          'Photos, mots, messages, mots d’amour, bonnes nuits et tâches faites',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name : $num';
  }

  @override
  String get inW1 => 'Photos et mots';

  @override
  String get inW2 => 'Messages';

  @override
  String get inW3 => 'Raisons, lettres et surprises';

  @override
  String get inW4 => 'Bonnes nuits';

  @override
  String get inW5 => 'Tâches faites';

  @override
  String get inWNone =>
      'Commencez à partager et vous verrez ici qui fait quoi.';

  @override
  String get inMoodNone =>
      'Choisis ton humeur chaque jour et tes tendances s’affichent ici 😊';

  @override
  String inCommonYou(String mood) {
    return 'Ton humeur la plus fréquente : $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'Humeur la plus fréquente de $name : $mood';
  }

  @override
  String get inN1 => 'photos, mots et dessins';

  @override
  String get inN2 => 'petits cœurs';

  @override
  String get inN3 => 'petits cœurs d’amour';

  @override
  String get inN4 => 'questions répondues ensemble';

  @override
  String get inN5 => 'score moyen aux jeux';

  @override
  String inN6(String name) {
    return 'manquomètre (toi · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · moyenne $avg ❤️';
  }

  @override
  String get inN7 => 'soirs où vous vous êtes dit bonne nuit';

  @override
  String get inN8 => 'raisons, lettres et surprises';

  @override
  String get inMomentsNone =>
      'Réagissez aux photos et ajoutez des moments à votre histoire pour les voir ici.';

  @override
  String get clSpeaker => 'Haut-parleur';

  @override
  String get clPhone => 'Téléphone';

  @override
  String get clHeadphones => 'Écouteurs';

  @override
  String clBusy(String name) {
    return '$name est en ligne ailleurs';
  }

  @override
  String clLeft(String time) {
    return 'Encore $time aujourd’hui';
  }

  @override
  String get clGoChat => 'Aller à la discussion (l’appel continue)';

  @override
  String clOffline(String name) {
    return 'Le téléphone de $name est peut-être hors ligne';
  }

  @override
  String clMuted(String name) {
    return '$name a coupé son micro';
  }

  @override
  String get clWeakYou => 'Ta connexion est faible';

  @override
  String clWeak(String name) {
    return 'La connexion de $name est faible';
  }

  @override
  String get clSettings => 'Ouvrir les réglages';

  @override
  String get clPath => 'Autorisations › Micro › Autoriser';

  @override
  String get clUnmute => 'Activer';

  @override
  String get clMute => 'Couper';

  @override
  String get clEnd => 'Raccrocher';

  @override
  String get haOff =>
      'Les notifications sont désactivées pour Duosy, les appels ne peuvent donc pas sonner. Active-les, et les appels s’afficheront par-dessus.';

  @override
  String get haFull =>
      'Android a besoin de ton accord pour afficher un appel par-dessus l’écran et sur l’écran de verrouillage. Active « Autoriser les notifications plein écran » pour Duosy.';

  @override
  String get haQuiet =>
      'Les appels sont réglés sur silencieux. Dans « Appels entrants », active l’affichage à l’écran (ou règle sur Urgent).';

  @override
  String get haFloat =>
      'Sur ce téléphone, les nouvelles apps ne peuvent pas s’afficher sans ton accord. Dans « Appels entrants », active « Notifications flottantes » / « Bannières » (et écran de verrouillage), pour que les appels s’affichent par-dessus.';

  @override
  String get haFine =>
      'Les appels devraient déjà s’afficher par-dessus. Sinon, vérifie « Appels entrants » dans les réglages de notification de Duosy.';

  @override
  String get haTitle => 'Laisser les appels s’afficher';

  @override
  String get haHint =>
      'Ouvre Réglages › Notifications › Duosy › Appels entrants';

  @override
  String ocSemantics(String name, String status) {
    return 'Appel avec $name, $status. Touche pour revenir à l’appel.';
  }

  @override
  String get ocTap => 'Touche pour revenir';

  @override
  String get pwCalls => '1 heure d’appel par jour';

  @override
  String get pwPhotos => 'Photos, mots et dessins illimités';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Tous les packs de questions — discussions profondes, à distance, épicé',
      'other':
          'Tous les packs de questions — discussions profondes, à distance',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Comptes à rebours illimités';

  @override
  String get pwMemories => 'Tous vos souvenirs, pour toujours';

  @override
  String get pwThemes => 'Tous les thèmes de widget et autocollants';

  @override
  String get pwFreezes => '3 gels de série par mois';

  @override
  String get pwH1 => 'Entendez-vous chaque jour';

  @override
  String get pwH2 => 'Gardez l’amour vivant';

  @override
  String get pwH3 => 'Un compte à rebours pour tout';

  @override
  String get pwH4 => 'Gardez chaque souvenir';

  @override
  String get pwH5 => 'Débloquez tous les packs de questions';

  @override
  String get pwH6 => 'Un widget à votre image';

  @override
  String pwWelcome(String name) {
    return 'Bienvenue dans Duosy Plus ✨ — $name en profite aussi';
  }

  @override
  String pwOne(String name) {
    return 'Un seul abonnement pour toi et $name.';
  }

  @override
  String get pwYearly => 'Annuel';

  @override
  String get pwPerYear => '/ an';

  @override
  String pwNote(String price) {
    return '$price / mois · économise 50 %';
  }

  @override
  String get pwBest => 'Meilleure offre';

  @override
  String get pwMonthly => 'Mensuel';

  @override
  String get pwPerMonth => '/ mois';

  @override
  String get pwCancel => 'Annule à tout moment';

  @override
  String pwHave(String name, String emoji) {
    return 'Toi et $name avez Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Gérer l’abonnement';

  @override
  String get pwDemoTurnOff => 'Démo : désactiver Plus';

  @override
  String get pwSubscribe => 'S’abonner';

  @override
  String pwPriceYear(String price) {
    return '$price/an. Annule à tout moment dans Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/mois. Annule à tout moment dans Google Play.';
  }

  @override
  String get pwRestoring => 'Restauration des achats…';

  @override
  String get pwRestore => 'Restaurer les achats';

  @override
  String get pwOn => 'Plus est actif';

  @override
  String get lkOffPin => 'Saisis ton code PIN pour désactiver le verrouillage';

  @override
  String get lkOff => 'Le verrouillage est désactivé';

  @override
  String get lkOn => 'Le verrouillage est activé';

  @override
  String get lkNow => 'Saisis ton code PIN actuel';

  @override
  String get lkChanged => 'Code PIN modifié';

  @override
  String get lkTitle => 'Verrouillage de l’app';

  @override
  String get lkLock => 'Verrouiller Duosy';

  @override
  String get lkAsk => 'Demander un code PIN pour l’ouvrir sur ce téléphone';

  @override
  String get lkFinger => 'Empreinte ou visage';

  @override
  String get lkQuicker => 'Plus rapide que le code PIN, qui marche toujours';

  @override
  String get lkChange => 'Changer le code PIN';

  @override
  String get lkAgain => 'Redemander après être sorti de l’app';

  @override
  String get lkRight => 'Tout de suite';

  @override
  String get lkWidgets =>
      'Les widgets et les notifications s’affichent toujours sur ton écran d’accueil et de verrouillage. Code PIN oublié ? Te reconnecter désactive le verrouillage.';

  @override
  String lkTooMany(String time) {
    return 'Trop d’essais. Réessaie dans $time.';
  }

  @override
  String get lkWrong => 'Ce n’est pas ton code PIN';

  @override
  String get lkChoose => 'Choisis un code PIN';

  @override
  String get lkOnce => 'Saisis-le encore une fois';

  @override
  String get lk4 => '4 chiffres faciles à retenir pour toi';

  @override
  String get lkSure => 'Pour être sûr que c’est le bon';

  @override
  String get lkNoMatch =>
      'Ça ne correspond pas. Choisis à nouveau un code PIN.';

  @override
  String get lkOpen => 'Ouvrir Duosy';

  @override
  String get lkLocked => 'Duosy est verrouillé';

  @override
  String get lkEnter => 'Saisis ton code PIN';

  @override
  String get lkForgot => 'Code PIN oublié ?';

  @override
  String get lkForgotYour => 'Tu as oublié ton code PIN ?';

  @override
  String get lkForgotBody =>
      'Déconnecte-toi, puis reconnecte-toi avec ton compte. Cela désactive le verrouillage, et rien de ce que vous avez partagé n’est perdu.';

  @override
  String lkTyped(String num, String total) {
    return '$num chiffres saisis sur $total';
  }

  @override
  String get lkUseFinger => 'Utiliser l’empreinte ou le visage';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString secondes',
      one: 'une seconde',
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
      other: '$countString minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'Jour 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours $what',
      one: 'jour $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Plante à l’étape $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Plante à l’étape $num, fanée';
  }

  @override
  String get relToCouple => 'Passer en couple ?';

  @override
  String get relToFriends => 'Passer en meilleurs amis ?';

  @override
  String relSwitchBody(String name) {
    return 'Cela change pour vous deux : les couleurs, les packs de questions et la façon dont l’app parle de vous. $name verra aussi le changement.';
  }

  @override
  String get relSwitch => 'Changer';

  @override
  String get relNowCouple => 'Vous êtes maintenant en couple 💑';

  @override
  String get relNowFriends => 'Vous êtes maintenant meilleurs amis 👯';

  @override
  String get relTogetherSince => 'Ensemble depuis';

  @override
  String get relFriendsSince => 'Amis depuis';

  @override
  String get relDateSaved => 'Date enregistrée';

  @override
  String get relAnniversary => 'Notre anniversaire';

  @override
  String get relFriendiversary => 'Notre amiversaire';

  @override
  String get relAdded => 'Ajouté à vos comptes à rebours 📅';

  @override
  String get relTitle => 'Relation';

  @override
  String relYouAnd(String name) {
    return 'Toi et $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'ensemble depuis aujourd’hui',
      'other': 'amis depuis aujourd’hui',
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
      other: 'ensemble depuis $countString jours',
      one: 'ensemble depuis 1 jour',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amis depuis $countString jours',
      one: 'amis depuis 1 jour',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'connexion : $date';
  }

  @override
  String get relType => 'Type de relation';

  @override
  String get relCouple => 'Couple';

  @override
  String get relBestFriends => 'Meilleurs amis';

  @override
  String relShared(String name) {
    return 'Partagé avec $name. Cela définit les couleurs, les packs de questions et la façon dont Duosy parle de vous.';
  }

  @override
  String relIsMy(String name) {
    return 'Pour moi, $name est…';
  }

  @override
  String relNotPicked(String name) {
    return '$name n’a pas encore choisi ce que tu es pour lui ou elle.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return 'Pour $name, tu es : $label $emoji';
  }

  @override
  String get relNickname => 'Surnom';

  @override
  String get relTheirNick => 'Son surnom';

  @override
  String get relRemoveNick => 'Retirer le surnom';

  @override
  String get relNickRemoved => 'Surnom retiré';

  @override
  String get relNickSaved => 'Surnom enregistré';

  @override
  String get relSaveNick => 'Enregistrer le surnom';

  @override
  String get relOnlyYou =>
      'Toi seul(e) le vois. Il remplace son nom dans ton app et sur ton widget.';

  @override
  String get relAddDate => 'Ajoute la date de votre mise en couple';

  @override
  String get relRemoveDate => 'Retirer la date';

  @override
  String get relDateRemoved => 'Date retirée';

  @override
  String get relCountAnn => 'Compte à rebours jusqu’à notre anniversaire';

  @override
  String get relCountFr => 'Compte à rebours jusqu’à notre amiversaire';

  @override
  String relConnectedOn(String date) {
    return 'Connectés dans Duosy le $date.';
  }

  @override
  String get relConnection => 'Connexion';

  @override
  String relUnpairQ(String name) {
    return 'Te dissocier de $name ?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Vos souvenirs, questions, comptes à rebours et votre plante sont supprimés après 7 jours. D’ici là, vous pouvez encore les exporter tous les deux, ou vous associer à nouveau pour tout garder. $name en sera informé(e).';
  }

  @override
  String get relUnpair => 'Dissocier';

  @override
  String relUnpairFrom(String name) {
    return 'Me dissocier de $name';
  }

  @override
  String get relUnpairWhat =>
      'Supprime vos souvenirs, questions, comptes à rebours et votre plante';

  @override
  String get ppProfile => 'Profil';

  @override
  String get ppNot => 'Non connecté';

  @override
  String get ppNotBody => 'Connecte-toi avec ta personne pour voir son profil.';

  @override
  String get ppPhoto => 'Photo de profil';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Pour toi : $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'C’est toi : $label';
  }

  @override
  String get ppCoupleChip => '💞 Couple';

  @override
  String get ppFriendsChip => '✨ Meilleurs amis';

  @override
  String get ppMessage => 'Message';

  @override
  String get ppCall => 'Appeler';

  @override
  String get ppSnap => 'Envoyer un snap';

  @override
  String get ppLove => 'Envoyer de l’amour';

  @override
  String ppHow(String name) {
    return 'Comment va $name';
  }

  @override
  String get ppNoMood => 'Pas d’humeur aujourd’hui';

  @override
  String get ppNotSet => 'Pas encore choisie';

  @override
  String ppSet(String when) {
    return 'Choisie $when';
  }

  @override
  String get ppYouTwo => 'Vous deux';

  @override
  String ppSince(String date) {
    return 'Depuis le $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'Série de $num jours · record $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'Série de $num jours · votre record';
  }

  @override
  String ppLast(String date) {
    return 'Ensemble pour la dernière fois le $date';
  }

  @override
  String get ppNick => 'Surnom et petits noms';

  @override
  String get ppInSettings => 'Dans les réglages de la relation';

  @override
  String get ppSameTime => 'Même heure que toi';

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
    return '$span d’avance sur toi';
  }

  @override
  String ppBehind(String span) {
    return '$span de retard sur toi';
  }

  @override
  String ppIts(String time) {
    return 'Il est $time là-bas';
  }

  @override
  String ppStatus(String when) {
    return 'Statut · $when';
  }

  @override
  String mdSee(String name) {
    return '$name peut le voir maintenant';
  }

  @override
  String get mdTitle => 'Humeur et statut';

  @override
  String mdTheirs(String name, String mood) {
    return 'Humeur de $name : $mood';
  }

  @override
  String get mdHow => 'Comment te sens-tu ?';

  @override
  String get mdStatus => 'Statut';

  @override
  String get mdUpTo => 'Que fais-tu de beau ?';

  @override
  String get commonClear => 'Effacer';

  @override
  String mdShare(String name) {
    return 'Partager avec $name';
  }

  @override
  String get alWhen => 'Quand vous êtes-vous vus pour la dernière fois ?';

  @override
  String alSaved(String emoji) {
    return 'Enregistré $emoji';
  }

  @override
  String alTell(String name) {
    return 'Dis à Duosy quand tu as vu $name pour la dernière fois, et le widget compte le temps pour toi.';
  }

  @override
  String alLast(String when) {
    return 'Dernière rencontre $when';
  }

  @override
  String alNow(String emoji) {
    return 'On est ensemble en ce moment $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Profitez de chaque minute $emoji';
  }

  @override
  String get alPick => 'Choisis notre dernière rencontre';

  @override
  String get alShows => 'Ce qu’il affiche';

  @override
  String get alS1 =>
      'Une photo souvenir différente chaque jour, parmi celles que vous avez gardées';

  @override
  String alS2(String name) {
    return 'Une phrase douce du jour, ou la dernière petite pensée de $name';
  }

  @override
  String get alS3 => 'Depuis combien de temps vous ne vous êtes pas vus';

  @override
  String get wdAdd => 'Ajouter à l’écran d’accueil';

  @override
  String get alPath =>
      'Appui long sur l’écran d’accueil → Widgets → Duosy → Toujours avec moi';

  @override
  String alChip(String emoji) {
    return '$emoji Toujours avec moi';
  }

  @override
  String get asNever => 'Dernière rencontre ?';

  @override
  String asNow(String emoji) {
    return 'Ensemble en ce moment $emoji';
  }

  @override
  String asHours(String num) {
    return 'Vus il y a $num h';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jours depuis la dernière fois',
      one: '1 jour depuis la dernière fois',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title est sur ton écran d’accueil $emoji';
  }

  @override
  String get wdTheme => 'Thème';

  @override
  String wdUnlock(String name) {
    return 'Débloquer $name avec Plus';
  }

  @override
  String get wdAd => 'Regarder une pub pour l’essayer 24 h';

  @override
  String wdTrying(String name, String emoji) {
    return 'Essai de $name pendant 24 heures $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Utiliser $name sur mes widgets';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Tes widgets sont en $name maintenant $emoji';
  }

  @override
  String get wdHelp => 'Aide widgets';

  @override
  String wdOnYour(String name) {
    return '$name, sur ton écran d’accueil';
  }

  @override
  String get wdTapSizes =>
      'Touche un widget pour voir ses tailles, ou + pour l’ajouter';

  @override
  String get wdLatest => 'Dernière photo';

  @override
  String get wdLove => 'Photo d’amour';

  @override
  String wdLatestBody(String name) {
    return 'La dernière photo, le dernier mot ou dessin de $name';
  }

  @override
  String get wdCountdown => 'Compte à rebours';

  @override
  String get wdCountBody => 'Les jours avant de vous retrouver';

  @override
  String get wdStreakPlant => 'Plante de la série';

  @override
  String get wdLovePlant => 'Plante d’amour';

  @override
  String get wdPlantBody => 'Votre plante et votre série communes';

  @override
  String get wdAlwaysBody => 'Un souvenir, une phrase douce, le temps écoulé';

  @override
  String get wdAdded => 'Ajouté';

  @override
  String wdSizes(String num) {
    return '$num tailles';
  }

  @override
  String wdIsAdded(String title) {
    return '$title est ajouté';
  }

  @override
  String wdAddNamed(String title) {
    return 'Ajouter $title';
  }

  @override
  String wdWaiting(String name) {
    return 'En attente de la première photo de $name';
  }

  @override
  String get wdAddDate => 'Ajouter une date';

  @override
  String get wdToday => 'Aujourd’hui !';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours avant $title',
      one: 'jour avant $title',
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
      other: 'jours',
      one: 'jour',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Jour 1';

  @override
  String get wdThinking => 'Je pense à toi 💭';

  @override
  String get wdNextUp => '🎉 À venir';

  @override
  String get wdNextDate => '💕 Prochain rendez-vous';

  @override
  String get wdOurStreak => '🌱 Notre plante de série';

  @override
  String get wdOurLove => '🌱 Notre plante d’amour';

  @override
  String get wdStartStreak => 'Commencez votre série aujourd’hui 🌱';

  @override
  String get wdNeeds => 'A besoin d’amour 💧';

  @override
  String get wdAtSize =>
      'Ajouté à cette taille. Appui long dessus pour le redimensionner.';

  @override
  String wdAddedSize(String size) {
    return 'Ajouté en $size. Appuie longtemps dessus et tire ses bords.';
  }

  @override
  String get wdAnother => 'En ajouter un autre';

  @override
  String get wdHow => 'Comment l’ajouter';

  @override
  String wdDrop(String title) {
    return '« $title » à sa place';
  }

  @override
  String get wdSetMet => 'Indiquer votre dernière rencontre';

  @override
  String get ugTime => 'C’est l’heure d’une mise à jour';

  @override
  String get ugBody =>
      'Cette version de Duosy est trop ancienne pour rester synchronisée avec ta personne. Mets à jour pour continuer — tout ce que vous avez partagé est en sécurité.';

  @override
  String get ugUpdate => 'Mettre à jour Duosy';

  @override
  String get uiLoading => 'Chargement';

  @override
  String get uiOffline =>
      'Pas d’internet · Tes envois partiront à ton retour en ligne';

  @override
  String get uiOnline => 'De retour en ligne';

  @override
  String get uiHide => 'Masquer';

  @override
  String get uiNotNow => 'Pas maintenant';

  @override
  String uiOf(String num, String total) {
    return '$num faits sur $total';
  }

  @override
  String get wdOnHomeShort => 'Sur ton écran d’accueil';

  @override
  String get appTagline => 'Une app pour les couples et les besties';

  @override
  String get ntPerson => 'Ta personne';

  @override
  String ntCallWith(String name) {
    return 'Appel avec $name';
  }

  @override
  String get ntMissedCall => 'Appel manqué';

  @override
  String get ntCallBack => 'Rappeler';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString nouveaux messages',
      one: '1 nouveau message',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Admiration secrète 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name t’a envoyé un mot',
      'doodle': '$name t’a envoyé un dessin',
      'location': '$name t’a envoyé sa position',
      'other': '$name t’a envoyé une photo',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Une admiration secrète t’a envoyé un mot 🕵️',
      'doodle': 'Une admiration secrète t’a envoyé un dessin 🕵️',
      'location': 'Une admiration secrète t’a envoyé sa position 🕵️',
      'other': 'Une admiration secrète t’a envoyé une photo 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'C’est sur ton écran d’accueil maintenant';

  @override
  String get ntTapOneBack => 'Touche pour en renvoyer une';

  @override
  String get ntTapBack => 'Réponds d’un petit cœur pour le lui dire.';

  @override
  String get ntRevealed => 'Réponses dévoilées ! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Vois ce que $name a répondu à « $question »';
  }

  @override
  String get ntMissRevealed => 'Manquomètre dévoilé 🥺';

  @override
  String ntMissHow(String name) {
    return 'À quel point $name te manque ?';
  }

  @override
  String get ntMissWho => 'Vois à qui l’autre manque le plus';

  @override
  String ntMissAnswered(String name) {
    return '$name a déjà répondu. Réponds pour voir 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Une nouvelle raison de $name $emoji';
  }

  @override
  String get ntReasonReady =>
      'La raison du jour est prête. Touche pour la lire.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Une lettre de $name vient de s’ouvrir $emoji';
  }

  @override
  String get ntRead => 'Touche pour la lire';

  @override
  String ntSurprise(String name) {
    return '$name t’a envoyé une surprise 🎁';
  }

  @override
  String get ntUnwrap => 'Touche pour la déballer';

  @override
  String ntGoodnight(String name) {
    return '$name a dit bonne nuit 🌙';
  }

  @override
  String get ntSweet => 'Faites de beaux rêves, tous les deux 💫';

  @override
  String get ntSayBack => 'Répondre bonne nuit';

  @override
  String ntGuessed(String name) {
    return '$name a fini de deviner 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name t’a envoyé une partie — à toi !';
  }

  @override
  String ntGameTurn(String name) {
    return '$name a fini — à toi !';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Score : $num/$total. Vois les résultats';
  }

  @override
  String get ntGameHow => 'Connais-tu bien ta personne ?';

  @override
  String ntBegan(String time) {
    return 'Ça a commencé à $time';
  }

  @override
  String get ntOnline => 'En ligne';

  @override
  String get ntInPerson => 'En vrai';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'C’est l’heure de votre sortie !',
      'romantic': 'C’est l’heure de votre rendez-vous !',
      'meetup': 'C’est l’heure de vous retrouver !',
      'trip': 'C’est l’heure de partir en voyage !',
      'call': 'C’est l’heure de votre appel !',
      'birthday': 'C’est un anniversaire aujourd’hui !',
      'anniversary': 'C’est votre anniversaire !',
      'other': 'C’est l’heure !',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Votre sortie est aujourd’hui !',
      'romantic': 'Votre rendez-vous est aujourd’hui !',
      'meetup': 'Vous vous retrouvez aujourd’hui !',
      'trip': 'Votre voyage commence aujourd’hui !',
      'call': 'Votre appel est aujourd’hui !',
      'birthday': 'C’est un anniversaire aujourd’hui !',
      'anniversary': 'C’est votre anniversaire !',
      'other': 'C’est aujourd’hui !',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'le $date';
  }

  @override
  String get adSponsored => 'Sponsorisé';

  @override
  String adRewardCountdown(String seconds) {
    return 'Publicité de test — ta récompense se débloque dans $seconds s';
  }

  @override
  String get adSkipNoReward => 'Passer (sans récompense)';

  @override
  String get pwDemoNoCharge => 'Mode démo : aucun paiement réel.';

  @override
  String get pwDemoNothingRestore => 'Aucun achat à restaurer en mode démo';

  @override
  String get widgetHelpSamsungBattery =>
      'Paramètres → Applications → Duosy → Batterie → Sans restriction';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Paramètres → Applications → Gérer les applications → Duosy → Démarrage automatique : Activé';

  @override
  String get widgetHelpXiaomiBattery =>
      'Économiseur de batterie → Aucune restriction';

  @override
  String get widgetHelpOppoBattery =>
      'Paramètres → Batterie → Duosy → Autoriser l’activité en arrière-plan';

  @override
  String get widgetHelpOppoAutostart =>
      'Paramètres → Applications → Duosy → Lancement automatique : Activé';

  @override
  String get widgetHelpVivoBattery =>
      'Paramètres → Batterie → Consommation en arrière-plan → Duosy : Autoriser';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Gestionnaire d’applications → Démarrage automatique → Duosy : Activé';

  @override
  String get widgetHelpPixelBattery =>
      'Paramètres → Applications → Duosy → Utilisation de la batterie → Sans restriction';

  @override
  String get startupTitle => 'Réessayons';

  @override
  String get startupErrorBody => 'Duosy n’a pas pu démarrer. Réessaie.';

  @override
  String get startupTimeoutBody =>
      'Duosy met plus de temps que prévu à démarrer. Réessaie.';

  @override
  String get diagTitle => 'État des widgets';

  @override
  String get diagIntro =>
      'Vérifiez ce qui peut retarder les widgets de votre écran d’accueil.';

  @override
  String get diagLastUpdate => 'Dernière mise à jour des données';

  @override
  String get diagNever => 'Aucune mise à jour enregistrée';

  @override
  String get diagSyncHint =>
      'Enregistrées sur ce téléphone ; l’écran d’accueil peut s’actualiser plus tard.';

  @override
  String get diagPending => 'Envois en attente';

  @override
  String get diagQueueHint =>
      'Les envois enregistrés attendent Internet. Réessayez les messages en échec dans Chat.';

  @override
  String get diagNotifications => 'Autorisation des notifications';

  @override
  String get diagAllowed => 'Autorisées';

  @override
  String get diagBlocked => 'Bloquées';

  @override
  String get diagUnknown => 'Vérification impossible';

  @override
  String get diagBattery => 'Activité en arrière-plan';

  @override
  String get diagBatteryRestricted => 'Utilisation en arrière-plan restreinte';

  @override
  String get diagBatterySaver => 'Économie de batterie activée';

  @override
  String get diagBatteryExempt => 'Optimisation de batterie exclue';

  @override
  String get diagBatteryOptimized => 'Optimisation de batterie active';

  @override
  String get diagBatteryHint =>
      'Les réglages de batterie ou de démarrage automatique du téléphone peuvent encore retarder les mises à jour.';

  @override
  String get diagRefresh => 'Vérifier à nouveau';

  @override
  String get diagChecking => 'Vérification…';

  @override
  String get diagSettingsFailed =>
      'Impossible d’ouvrir les réglages. Consultez l’aide pour votre téléphone.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending en attente · $failed en échec';
  }

  @override
  String get metricsTitle => 'Utilisation et performances';

  @override
  String get metricsBody =>
      'Mesure Firebase facultative de l’association, des widgets et de la vitesse. Utilise un identifiant d’instance de l’appli, jamais vos messages, photos, nom ou code d’invitation. Désactivée par défaut ; modifiable à tout moment.';

  @override
  String get metricsSaveFailed =>
      'Impossible d’enregistrer votre choix. Réessayez.';

  @override
  String get previewTitle => 'Aperçu des notifications';

  @override
  String get previewHint =>
      'Sur ce téléphone, verrouillé ou non. Les modes privés masquent photos et bulles de chat. Android peut en masquer davantage. Les widgets et écrans d’alarme sont indépendants.';

  @override
  String get previewFull => 'Contenu complet';

  @override
  String get previewFullHint => 'Affiche l’expéditeur, le texte et les photos.';

  @override
  String get previewName => 'Nom uniquement';

  @override
  String get previewNameHint =>
      'Affiche le nom avec un message générique. Si l’expéditeur est inconnu, affiche Duosy.';

  @override
  String get previewGeneric => 'Message générique';

  @override
  String get previewGenericHint =>
      'Affiche Duosy et un message générique, sans nom, texte privé ni photo.';

  @override
  String get previewSaving => 'Enregistrement…';

  @override
  String get previewSaveFailed =>
      'Impossible d’enregistrer. Connectez-vous à Internet et réessayez.';

  @override
  String get ntPrivatePreview => 'Ouvrez Duosy pour voir votre notification.';

  @override
  String get libraryTitle => 'Rechercher dans la discussion';

  @override
  String get libraryRefresh => 'Actualiser';

  @override
  String get librarySearch => 'Rechercher messages et légendes';

  @override
  String get libraryAll => 'Tout';

  @override
  String get libraryStarred => 'Favoris';

  @override
  String get libraryText => 'Texte';

  @override
  String get libraryPhotos => 'Photos';

  @override
  String get libraryVoice => 'Voix';

  @override
  String get libraryPrivateHint =>
      'Les étoiles sont synchronisées en privé avec votre compte. Elles ne conservent pas les messages éphémères.';

  @override
  String get libraryHint =>
      'La recherche se fait sur cet appareil. Chargez les anciens messages pour remonter plus loin.';

  @override
  String get libraryError => 'Impossible de charger les messages. Actualisez.';

  @override
  String get libraryStarEmpty => 'Aucun message favori disponible.';

  @override
  String get libraryEmpty => 'Aucun résultat dans les messages chargés.';

  @override
  String get libraryOffline =>
      'Historique en cache affiché. Connectez-vous et actualisez pour des résultats à jour.';

  @override
  String get libraryStop => 'Arrêter';

  @override
  String get libraryOlder => 'Chercher les anciens messages';

  @override
  String get librarySearching => 'Recherche des anciens messages…';

  @override
  String get libraryUnstar => 'Retirer des favoris';

  @override
  String get libraryStar => 'Ajouter aux favoris privés';

  @override
  String get libraryStarFailed =>
      'Impossible de modifier le favori. Réessayez.';

  @override
  String get libraryUnavailable =>
      'Ce message ou cette discussion n’est plus disponible.';
}
