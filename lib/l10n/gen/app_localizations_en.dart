// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navTogether => 'Together';

  @override
  String get navSend => 'Send';

  @override
  String get navSendHint => 'Send to their widget';

  @override
  String get navMemories => 'Memories';

  @override
  String get navMe => 'Me';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => 'Something went wrong. Please try again.';

  @override
  String get commonOn => 'On';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'your person';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Discard this letter?',
      'surprise': 'Discard this surprise?',
      'changes': 'Discard your changes?',
      'question': 'Discard this question?',
      'other': 'Discard this?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'What you’ve written here will be lost.';

  @override
  String get discardOk => 'Discard';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Girlfriend',
      'boyfriend': 'Boyfriend',
      'partner': 'Partner',
      'wife': 'Wife',
      'husband': 'Husband',
      'fiance': 'Fiancé(e)',
      'best_friend': 'Best friend',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Sibling',
      'other': 'Partner',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Not connected';

  @override
  String meIsYour(String name, String label) {
    return '$name is your $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'Couple with $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Best friends with $name';
  }

  @override
  String get meSinceToday => 'since today';

  @override
  String meSinceDate(String date) {
    return 'since $date';
  }

  @override
  String get meSetMood => 'Set your mood';

  @override
  String meAddStatus(String name) {
    return 'Add a status for $name';
  }

  @override
  String get meWidgets => 'Widgets';

  @override
  String get meWidgetsThemes => 'My widgets & themes';

  @override
  String get widgetHelpTitle => 'Widget not updating?';

  @override
  String get settingsTitle => 'Settings';

  @override
  String mePartnerProfile(String name) {
    return '$name’s profile';
  }

  @override
  String get settingsRelationship => 'Relationship';

  @override
  String get meInsights => 'Our insights';

  @override
  String get meNotificationsAppearance => 'Notifications & appearance';

  @override
  String get privacyTitle => 'Privacy & data';

  @override
  String get helpTitle => 'Help & feedback';

  @override
  String get signOut => 'Sign out';

  @override
  String get meDemoMode => 'demo mode (on-device)';

  @override
  String get meEditProfile => 'Edit profile';

  @override
  String get mePlusActive => 'Duosy Plus is active';

  @override
  String get mePlusGet => 'Get Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'Shared with $name';
  }

  @override
  String get mePlusPitch =>
      'Unlimited sends, all packs, every memory — for both of you';

  @override
  String get settingsRelationshipRow =>
      'Relationship type, labels & anniversary';

  @override
  String get settingsCouple => 'Couple';

  @override
  String get settingsBestFriends => 'Best friends';

  @override
  String get settingsNicknameFriends => 'Nickname, friends since';

  @override
  String get settingsNicknameCouple => 'Nickname, together since';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsTaps => 'Thinking-of-you taps';

  @override
  String get settingsDailyQuestion => 'Daily question';

  @override
  String get settingsChat => 'Chat & goodnights';

  @override
  String get settingsReminders => 'Plant & calendar reminders';

  @override
  String get settingsPhotos => 'Photos, notes & doodles';

  @override
  String get settingsPhotosHint =>
      'Always delivered to your widget. Change the sound in Android settings.';

  @override
  String get settingsAlwaysOn => 'Always on';

  @override
  String get settingsQuietHours => 'Quiet hours';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · widget still updates silently';
  }

  @override
  String get settingsQuietOff => 'Pause notifications at night';

  @override
  String get settingsFrom => 'From';

  @override
  String get settingsTo => 'To';

  @override
  String get settingsQuietStartSame => 'Pick a start different from the end';

  @override
  String get settingsQuietEndSame => 'Pick an end different from the start';

  @override
  String get settingsAllowNotifications => 'Allow notifications';

  @override
  String get settingsAndroidPermission => 'Android permission';

  @override
  String get settingsNotificationsOn => 'Notifications are on';

  @override
  String get settingsNotificationsOff =>
      'Notifications are off. You can turn them on here any time.';

  @override
  String get settingsTurnOnAllow => 'Turn on “Allow notifications” for Duosy';

  @override
  String get settingsEnableInAndroid =>
      'Enable notifications in Android settings';

  @override
  String get settingsCallPopup => 'Incoming call pop-up';

  @override
  String get settingsCallPopupHint => 'Let calls show on top of the screen';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSheetHint =>
      'For Duosy on this phone. Your person keeps their own language.';

  @override
  String get settingsLanguagePhone => 'Same as phone';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsTextSize =>
      'Text size follows your Android font size setting.';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutBody =>
      'Your widgets will show “Open Duosy to connect” until you sign in again.';

  @override
  String get deleteTitle => 'Delete your account?';

  @override
  String get deleteBody =>
      'This permanently deletes your profile, everything you sent and your pairing. This cannot be undone.';

  @override
  String get deleteOk => 'Delete forever';

  @override
  String get deleteProgress =>
      'Deleting your account… This can take a few minutes.';

  @override
  String get exportBusy =>
      'Your export is still being made. It opens when it’s ready.';

  @override
  String get exportStarted =>
      'Making your export… This can take a few minutes. It opens when it’s ready.';

  @override
  String get exportEmpty => 'Nothing to export yet';

  @override
  String get exportShareText => 'Duosy memories export';

  @override
  String get privacyOnPhone => 'On this phone';

  @override
  String get privacyAppLock => 'App lock';

  @override
  String get privacyAppLockHint => 'Ask for a PIN to open Duosy';

  @override
  String get privacyYourMemories => 'Your memories';

  @override
  String get privacyExport => 'Export our memories';

  @override
  String get privacyExportHint => 'Photos + a JSON file';

  @override
  String privacyUnpair(String name) {
    return 'Unpair from $name';
  }

  @override
  String get privacyUnpairHint => 'Shared memories are deleted after 7 days';

  @override
  String privacyUnpairTitle(String name) {
    return 'Unpair from $name?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Your shared memories, questions, countdowns and plant are deleted after 7 days. Until then you can both still export them, or pair again with each other to keep everything. $name will be notified.';
  }

  @override
  String get privacyUnpairOk => 'Unpair';

  @override
  String get privacyAccount => 'Account';

  @override
  String get privacyDelete => 'Delete my account';

  @override
  String get privacyDeleteHint => 'Permanently, with everything you sent';

  @override
  String get privacyLegal => 'Legal';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get privacyTerms => 'Terms of use';

  @override
  String get privacyByDesign => 'Private by design';

  @override
  String privacyPromise(String name) {
    return 'No public profiles, no search, no strangers. Only you and $name can see what you share. Photo location data is removed. Data is encrypted in transit and at rest (not end-to-end).';
  }

  @override
  String get privacyNoStrangers => 'No strangers';

  @override
  String get privacyNoLocation => 'No photo location';

  @override
  String get privacyEncrypted => 'Encrypted';

  @override
  String get helpCommon => 'Common questions';

  @override
  String get helpFastQ => 'How fast do photos arrive?';

  @override
  String get helpFastA =>
      'Usually within a few seconds. Some phones delay background work to save battery — see “Widget not updating?”.';

  @override
  String get helpPlusQ => 'Is Duosy Plus shared?';

  @override
  String get helpPlusA =>
      'Yes. One subscription covers both of you. If you unpair, Plus stays with whoever bought it.';

  @override
  String get helpConnectQ => 'How do we connect?';

  @override
  String get helpConnectA =>
      'One of you taps “Invite your person” and sends the 6-character code (or link). The other taps “I have a code” and enters it. You’re connected as soon as the code is accepted, as a couple or as best friends, whichever the inviter chose. You can change the relationship type later in Settings → Relationship.';

  @override
  String get helpStreakQ => 'What counts for the streak?';

  @override
  String get helpStreakA =>
      'Sending something, a heart tap, or answering the daily question. A day counts when you both do something.';

  @override
  String get helpChangeQ => 'Can I change my person?';

  @override
  String get helpChangeA =>
      'Unpair in Privacy & data, then invite someone new.';

  @override
  String get helpTouch => 'Get in touch';

  @override
  String get helpReport => 'Report a problem';

  @override
  String get helpReportHint => 'Tell us what went wrong';

  @override
  String get helpRate => 'Rate Duosy';

  @override
  String get helpRateHint => 'It really helps us grow';

  @override
  String get helpHeroTitle => 'How can we help?';

  @override
  String get helpHeroBody =>
      'Quick answers below, or write to us. We read every message.';

  @override
  String get widgetHelpRefresh => 'Refresh my widgets now';

  @override
  String get widgetHelpRefreshed => 'Widgets refreshed';

  @override
  String get widgetHelpStuck =>
      'Still stuck? Remove the widget and add it again, or restart your phone. Opening Duosy always refreshes the widget.';

  @override
  String get widgetHelpNote =>
      'Some phones pause apps in the background to save battery, which can delay your widget. These steps fix it on most devices:';

  @override
  String get chatHeads => 'Chat heads';

  @override
  String get chatHeadsOff => 'Messages float over other apps, like Messenger';

  @override
  String get chatHeadsOn => 'Messages float over other apps · tap to chat';

  @override
  String get chatHeadsBlocked => 'Bubbles are off for Duosy · tap “Allow”';

  @override
  String get chatHeadsAllow => 'Allow';

  @override
  String get bubbleNotPaired =>
      'Open Duosy to connect with your person first 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Settings → Battery → Background usage limits → remove Duosy from “Sleeping apps”';

  @override
  String get widgetHelpXiaomiLock => 'In Recents, long-press Duosy → lock it';

  @override
  String get widgetHelpHuaweiManual =>
      'Settings → Battery → App launch → Duosy → Manage manually, enable all three';

  @override
  String get widgetHelpPixel => 'Google Pixel & others';

  @override
  String get homeFindWidgets => 'You’ll find widgets in the Me tab';

  @override
  String homeLatestFrom(String name) {
    return 'Latest from $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString waiting to send · they’ll go out when you’re back online';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Your photo couldn’t be sent',
      'note': 'Your note couldn’t be sent',
      'doodle': 'Your doodle couldn’t be sent',
      'voice_message': 'Your voice message couldn’t be sent',
      'heart_tap': 'Your heart tap couldn’t be sent',
      'letter': 'Your letter couldn’t be sent',
      'surprise': 'Your surprise couldn’t be sent',
      'answer': 'Your answer couldn’t be sent',
      'snap': 'Your snap couldn’t be sent',
      'tap': 'Your tap couldn’t be sent',
      'other': 'Your message couldn’t be sent',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString sends couldn’t go out';
  }

  @override
  String get homeMorning => 'Good morning';

  @override
  String get homeHey => 'Hey';

  @override
  String get homeEvening => 'Good evening';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name feels $mood';
  }

  @override
  String homeReady(String name) {
    return 'Ready for a good day with $name?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Happy',
      'Loved': 'Loved',
      'Sleepy': 'Sleepy',
      'Sick': 'Sick',
      'Stressed': 'Stressed',
      'Excited': 'Excited',
      'Sad': 'Sad',
      'Busy': 'Busy',
      'Calm': 'Calm',
      'Hungry': 'Hungry',
      'Cold': 'Cold',
      'Tired': 'Tired',
      'other': 'Happy',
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
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Plant';

  @override
  String get homePlantWilted => 'needs love';

  @override
  String get homePlantOf => 'of 8 grown';

  @override
  String get homeCountdown => 'Countdown';

  @override
  String get homeNextUp => 'Next up';

  @override
  String get homeNextDate => 'Next date';

  @override
  String get homeToday => 'Today';

  @override
  String get homeAddOne => 'add one';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days left',
      one: 'day left',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'You & $name';
  }

  @override
  String get homeSendPhoto => 'Send a photo';

  @override
  String homeSendPhotoHint(String name) {
    return 'Land on $name’s home screen';
  }

  @override
  String get homeAnswerToday => 'Answer today’s question';

  @override
  String get homeNewQuestion => 'A new one every morning';

  @override
  String get homeSendTap => 'Send a heart tap';

  @override
  String get homeSendTapHint => 'A soft buzz that says “thinking of you”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name will feel that $emoji';
  }

  @override
  String get homeProgress => 'Today’s progress';

  @override
  String get homeAllDone => 'All done 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString left';
  }

  @override
  String homeNext(String title) {
    return 'Next: $title';
  }

  @override
  String get homeRituals => 'Today’s rituals';

  @override
  String get homeWidgetNudge =>
      'Add the Duosy widget to your home screen so you never miss a thing';

  @override
  String homeWaitingPhoto(String name) {
    return 'Waiting for $name’s first photo';
  }

  @override
  String get homeSendFirst => 'Why not send one first?';

  @override
  String get homeSecret => 'Secret admirer';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Latest from $name. $caption. Open to reply';
  }

  @override
  String get homeReply => 'Reply';

  @override
  String homeTapSent(String label, String emoji) {
    return 'Sent “$label” $emoji';
  }

  @override
  String get homeHeartTap => 'Heart tap';

  @override
  String get homeLoveTap => 'Love tap';

  @override
  String homeThinkingOf(String name) {
    return 'Thinking of $name?';
  }

  @override
  String get homeTapHint => 'Tap the heart, or send a little message';

  @override
  String homeTapSpoken(String name) {
    return 'Send a thinking-of-you tap to $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Heart',
      'thinking': 'Thinking of you',
      'miss': 'Miss you',
      'hug': 'Hug',
      'kiss': 'Kiss',
      'proud': 'Proud of you',
      'love': 'Love you',
      'other': 'Heart',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name can’t stop thinking about you',
      'miss': '$name misses you so much',
      'hug': '$name sent you a big warm hug',
      'kiss': '$name sent you a kiss',
      'proud': '$name is so proud of you',
      'love': '$name loves you',
      'other': '$name is thinking of you',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'Both answered — tap to see! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'Waiting for $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name answered. Your turn!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Answer to unlock $name’s answer';
  }

  @override
  String get homeQuestionOfDay => 'Question of the day';

  @override
  String get homeChat => 'Chat';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chat, $countString unread';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name said goodnight 💤';
  }

  @override
  String get homeGoodnight => 'Goodnight ritual';

  @override
  String get homeGoodnightHint => 'Share the best moment of your day';

  @override
  String homeLetterOpened(String name) {
    return 'A letter from $name just opened';
  }

  @override
  String homeSurprise(String name) {
    return '$name sent you a surprise';
  }

  @override
  String homeReason(String name) {
    return 'Today’s reason from $name is here';
  }

  @override
  String get homeTapOpen => 'Tap to open';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Tap to open · $countString more waiting';
  }

  @override
  String get homeOnThisDay => 'On this day';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString years ago',
      one: '1 year ago',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'just now';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}m ago';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}h ago';
  }

  @override
  String get agoYesterday => 'Yesterday';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '${countString}d ago';
  }

  @override
  String get popupShow => 'Show events on your screen';

  @override
  String get popupShowHint =>
      'So each one opens by itself at its time, even on the lock screen. Tap to allow.';

  @override
  String get popupAlarms => 'Allow alarms';

  @override
  String get popupAlarmsHint =>
      'So your events open and ring right on time on this phone. Tap to allow.';

  @override
  String get popupLater => 'You can still turn this on from the calendar';

  @override
  String get popupAlarmTitle => 'See your alarm when it rings';

  @override
  String get popupMissTitle => 'Never miss it';

  @override
  String get popupAlarmBody =>
      'It can open on your screen, even when your phone is locked, so you can turn it off or have it ring again later.';

  @override
  String get popupMissBody =>
      'When it’s time, Duosy can open it on your screen, even over other apps or when your phone is locked. No sound.';

  @override
  String get popupOverlayStep =>
      'Your phone’s Settings open next: find Duosy, turn on “Allow display over other apps”, then come back.';

  @override
  String get popupExactTitle => 'Right on time';

  @override
  String get popupExactBody =>
      'So your events open and ring on the minute. Your phone’s Settings open next: turn on “Allow setting alarms and reminders” for Duosy, then come back.';

  @override
  String get popupOpenSettings => 'Open settings';

  @override
  String get popupNoSettings =>
      'Couldn’t open Settings. Open them yourself and look for Duosy under Apps.';

  @override
  String get introBadge => 'Couple & Bestie Widget';

  @override
  String get introHomeTitle => 'Right on Their Home Screen';

  @override
  String get introHomeBody =>
      'Send a photo, note or doodle that lands straight on their widget.';

  @override
  String get introTwoTitle => 'For Couples & Besties';

  @override
  String get introTwoBody =>
      'Countdowns, streaks, a shared plant and daily questions, made for two.';

  @override
  String get introPrivateTitle => 'Private, Just for Two';

  @override
  String get introPrivateBody =>
      'No strangers, no public profiles. Only you and your person.';

  @override
  String get introSkip => 'Skip';

  @override
  String get introStart => 'Get Started';

  @override
  String get introNext => 'Next';

  @override
  String get introNewNote => 'NEW NOTE';

  @override
  String get introThinking => 'Thinking\nof you';

  @override
  String get introSent => 'Sent';

  @override
  String get introCountdown => 'COUNTDOWN';

  @override
  String get introDaysToGo => 'days to go';

  @override
  String get introStreak => 'STREAK';

  @override
  String get introDaysRow => 'days in a row';

  @override
  String get introPlant => 'OUR PLANT';

  @override
  String get introWatered => 'Watered\ntoday';

  @override
  String get introQuestion => 'DAILY QUESTION';

  @override
  String get introQuestionSample => 'What made you smile today?';

  @override
  String get emailTypeFirst =>
      'Type your email first, then tap “Forgot password?”';

  @override
  String get emailResetSent =>
      'If that email has an account, a link is on its way. Check spam too.';

  @override
  String get commonBack => 'Back';

  @override
  String get emailCreateTitle => 'Create your account';

  @override
  String get emailSignInTitle => 'Sign in with email';

  @override
  String get emailCreateHint =>
      'We’ll send you a link to confirm your email. You can start right away.';

  @override
  String get emailSignInHint =>
      'Used Google before? Go back and tap Continue with Google.';

  @override
  String get emailEmail => 'Email';

  @override
  String get emailPassword => 'Password';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'At least $countString characters';
  }

  @override
  String get emailShow => 'Show';

  @override
  String get emailHide => 'Hide';

  @override
  String get emailCreate => 'Create account';

  @override
  String get emailSignIn => 'Sign in';

  @override
  String get emailBusy =>
      'Getting your account ready. This can take up to a minute.';

  @override
  String get emailHave => 'Have an account? Sign in';

  @override
  String get emailNew => 'New here? Create an account';

  @override
  String get emailForgot => 'Forgot password?';

  @override
  String get welcomeAddGoogle => 'Add a Google account';

  @override
  String get welcomeAddGoogleBody =>
      'There’s no Google account on this phone yet. Add one in your phone’s settings, then come back and tap Continue with Google.';

  @override
  String get welcomeAddAccount => 'Add account';

  @override
  String get welcomeOpenSettings =>
      'Open Settings › Accounts › Add account › Google';

  @override
  String get welcomeTitle =>
      'Your favourite person,\nright on your home\nscreen';

  @override
  String get welcomeBody =>
      'Send photos, notes and doodles that appear on their widget in seconds. For couples and best friends.';

  @override
  String get welcomeGoogle => 'Continue with Google';

  @override
  String get welcomeDemo =>
      'Demo mode: your account stays on this device and a simulated partner joins you.';

  @override
  String get welcomeAgree => 'By continuing you agree to our ';

  @override
  String get welcomeTerms => 'Terms';

  @override
  String get welcomeAnd => ' and ';

  @override
  String get welcomePrivacy => 'Privacy Policy';

  @override
  String get welcomeAge => '. 18+ only.';

  @override
  String get welcomeEmail => 'Sign in or sign up with email';

  @override
  String get welcomeMissYou => 'Miss you!';

  @override
  String get profileName => 'Your name';

  @override
  String get profileHint => 'e.g. Jamie';

  @override
  String get profileSave => 'Save';

  @override
  String get profileTitle => 'What should your person call you?';

  @override
  String get profileShows => 'This shows on their widget.';

  @override
  String get profileContinue => 'Continue';

  @override
  String get profileDelete => 'Delete account';

  @override
  String get profilePhoto => 'Change photo';

  @override
  String get profileTapPhoto => 'Tap the photo to change it';

  @override
  String get profileAge => 'I confirm I am 18 or older';

  @override
  String connectedTitle(String name) {
    return 'You and $name are connected!';
  }

  @override
  String get connectedBody =>
      'Now add the Duosy widget so their photos land right on your home screen.';

  @override
  String get connectedSetUp => 'Set up my widget';

  @override
  String askNotifyTitle(String name) {
    return 'Know when $name is thinking of you';
  }

  @override
  String askNotifyBody(String name) {
    return 'We only notify you for things from $name: new photos, heart taps, question reveals and your plant. You can fine-tune this anytime.';
  }

  @override
  String get askNotifyOn => 'Turn on notifications';

  @override
  String get commonNotNow => 'Not now';

  @override
  String get askNotifySample => 'New photo 📸';

  @override
  String get pairWho => 'Who are you connecting with?';

  @override
  String get pairWhoHint => 'Duosy is just for two. You can change this later.';

  @override
  String get pairPartner => 'My partner';

  @override
  String get pairPartnerHint =>
      'Couple mode — love notes, spicy questions, anniversaries';

  @override
  String get pairFriend => 'My best friend';

  @override
  String get pairFriendHint =>
      'Best-friend mode — inside jokes, BFF questions, trips';

  @override
  String pairSaveMemories(String name) {
    return 'Save your memories with $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'They’re deleted after $date. Export your photos and answers before then.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'They’re deleted after $date. Export your photos and answers before then, or pair with $name again to get everything back.';
  }

  @override
  String get pairExport => 'Export memories';

  @override
  String get pairTheyAre => 'They are my… (optional)';

  @override
  String get pairHow =>
      'One of you sends an invite code, the other enters it. That’s it, you’re connected.';

  @override
  String get pairInvite => 'Invite your person';

  @override
  String get pairHaveCode => 'I have a code';

  @override
  String pairInviteYour(String label) {
    return 'Invite your $label';
  }

  @override
  String get pairInviteHint =>
      'Send them this code (or the link). When they enter it in Duosy, you’re connected.';

  @override
  String get pairInviteFailed => 'Couldn’t make your invite code';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get pairYourCode => 'Your code';

  @override
  String pairCodeSpoken(String code) {
    return 'Invite code $code';
  }

  @override
  String get pairCodeCopied => 'Code copied';

  @override
  String get pairCopyCode => 'Copy code';

  @override
  String get pairNewCode => 'Get a new code';

  @override
  String get pairShareLink => 'Share invite link';

  @override
  String pairShareText(String link, String code) {
    return 'Join me on Duosy 👋 so we can send things to each other’s home screen: $link (code $code)';
  }

  @override
  String get pairWaiting => 'Waiting for them to join…';

  @override
  String get pairDemoJoin =>
      'Demo mode: a simulated partner will join in a few seconds.';

  @override
  String get pairEnterCode => 'Enter their code';

  @override
  String get pairDemoCode =>
      'Demo mode: any 6 characters connect you with a simulated partner.';

  @override
  String get pairFindCode =>
      'Find it in their Duosy app under “Invite your person”.';

  @override
  String get pairInviteCode => 'Invite code';

  @override
  String get pairConnect => 'Connect';

  @override
  String get pairExpired => 'This code has expired';

  @override
  String get pairExpiresMinute => 'Expires in a minute';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Expires in $countString minutes';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Expires in $countString hours';
  }

  @override
  String tutorialSpoken(String name) {
    return 'A phone’s home screen with a photo from $name on the Duosy widget';
  }

  @override
  String get tutorialSentPhoto => 'sent a photo';

  @override
  String get tutorialNow => 'now';

  @override
  String get tutorialPutBefore => 'Put ';

  @override
  String get tutorialPutAfter => ' on your home screen';

  @override
  String get tutorialSetBefore => 'All set! ';

  @override
  String get tutorialSetAfter => ' is on your home screen';

  @override
  String get tutorialSetBody =>
      'Everything they send now shows up there, no app to open.';

  @override
  String get tutorialPutBody =>
      'The widget is the heart of Duosy. Everything they send shows up here instantly.';

  @override
  String get tutorialOrPlace => 'Or place it yourself';

  @override
  String get tutorialHow => 'How to add it';

  @override
  String get tutorialBigger => 'Want bigger photos?';

  @override
  String get tutorialBiggerHint => 'Long-press the widget and drag its edges.';

  @override
  String get tutorialAdd => 'Add to home screen';

  @override
  String get commonDone => 'Done';

  @override
  String get tutorialLater => 'I’ll do it later';

  @override
  String get stepHold => 'Hold';

  @override
  String get stepHoldHint => 'an empty home screen spot';

  @override
  String get stepFind => 'Find';

  @override
  String get stepFindHint => '“Duosy” under Widgets';

  @override
  String get stepDrop => 'Drop';

  @override
  String get stepDropHint => 'the photo widget in place';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'After viewing',
      'day': '24 hours',
      'week': '7 days',
      'month': '1 month',
      'year': '1 year',
      'other': 'Never',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Seen',
      'day': '24h',
      'week': '7d',
      'month': '1mo',
      'year': '1y',
      'other': 'Off',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'after seen',
      'day': '24 hours',
      'week': '7 days',
      'month': '1 month',
      'year': '1 year',
      'other': 'off',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (default)';
  }

  @override
  String get chatYou => 'You';

  @override
  String get chatTtlTitle => 'Disappearing messages';

  @override
  String get chatTtlFirst =>
      'New messages go this long after they’re sent, for both of you. Once you set it, only you can change it.';

  @override
  String get chatTtlMine =>
      'New messages go this long after they’re sent, for both of you. Only you can change it.';

  @override
  String chatTtlTheirs(String name) {
    return '$name set this, so only $name can change it. Pick one to ask $name for it.';
  }

  @override
  String get chatTtlViewedHint =>
      'After viewing: gone once seen and the chat is closed.';

  @override
  String chatTtlAsked(String name) {
    return 'Asked $name. It changes when $name accepts.';
  }

  @override
  String get chatSendPhoto => 'Send a photo';

  @override
  String chatSendPhotoHint(String name) {
    return 'It shows up in your chat with $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Opened $countString times of $limit',
      one: 'Opened once of $limit',
      zero: 'Not opened yet of $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'This snap is gone';

  @override
  String get chatPhotoLocked => 'You’ve seen this photo. It’s locked 🔒';

  @override
  String get chatSavedPhotos => 'Saved to your photos';

  @override
  String get chatMicOff => 'Turn on the microphone to send voice messages';

  @override
  String get chatRecordFailed => 'Couldn’t start recording';

  @override
  String get chatHoldLonger => 'Hold on a bit longer to record';

  @override
  String get chatSavedToast => 'Saved. This message won’t disappear';

  @override
  String chatUnsaved(String what) {
    return 'Unsaved. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'It disappears in $label';
  }

  @override
  String get chatGoesSeen => 'It disappears once it’s been seen';

  @override
  String get chatStays => 'It stays until you delete it';

  @override
  String chatDownloadNote(String name) {
    return '$name will see it if you download the photo';
  }

  @override
  String get chatReply => 'Reply';

  @override
  String get chatCopy => 'Copy';

  @override
  String get chatDownload => 'Download';

  @override
  String get chatSave => 'Save';

  @override
  String get chatUnsave => 'Unsave';

  @override
  String get chatDelete => 'Delete';

  @override
  String get chatCopied => 'Copied';

  @override
  String get chatMoreReactions => 'More reactions';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Delete $countString messages?';
  }

  @override
  String get chatRemoveLine => 'Remove this line?';

  @override
  String get chatDeleteOne => 'Delete this message?';

  @override
  String get chatRemoveForMe => 'Remove for me';

  @override
  String get chatDeleteForMe => 'Delete for me';

  @override
  String chatStillHasMany(String name) {
    return '$name still has them';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name still has it';
  }

  @override
  String get chatDeleteBoth => 'Delete for both of us';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString messages deleted for you';
  }

  @override
  String get chatDeletedOne => 'Deleted for you';

  @override
  String get chatUndo => 'Undo';

  @override
  String get chatStopChoosing => 'Stop choosing';

  @override
  String get chatDeleteMessages => 'Delete messages';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Delete ($countString)';
  }

  @override
  String get chatTyping => 'typing…';

  @override
  String get chatJustTwo => 'Just you two';

  @override
  String get chatAudioCall => 'Audio call';

  @override
  String get chatOpenInDuosy => 'Open in Duosy';

  @override
  String get chatReplyingSelf => 'Replying to yourself';

  @override
  String chatReplyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Message $name';
  }

  @override
  String get chatRecordVoice => 'Record a voice message';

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
      'mineOwn': 'You screenshotted your own $what',
      'mineTheirs': 'You screenshotted $name’s $what',
      'theirsOwn': '$name screenshotted their own $what',
      'other': '$name screenshotted your $what',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'You recorded your own $what',
      'mineTheirs': 'You recorded $name’s $what',
      'theirsOwn': '$name recorded their own $what',
      'other': '$name recorded your $what',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'You saved your own photo',
      'mineTheirs': 'You saved $name’s photo',
      'theirsOwn': '$name saved their own photo',
      'other': '$name saved your photo',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'You took a screenshot',
      'recording': 'You recorded the screen',
      'saved': 'You saved a photo',
      'ttlOff': 'You turned auto-delete off',
      'ttlAskOff': 'You asked for auto-delete off',
      'other': 'You kept auto-delete as is',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name took a screenshot',
      'recording': '$name recorded the screen',
      'saved': '$name saved a photo',
      'ttlOff': '$name turned auto-delete off',
      'ttlAskOff': '$name asked for auto-delete off',
      'other': '$name kept auto-delete as is',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'You set auto-delete: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name set auto-delete: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'You asked for auto-delete: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name asked for auto-delete: $choice';
  }

  @override
  String get chatCallNotConnected => 'Call didn’t connect';

  @override
  String get chatCallNoAnswer => 'Call · No answer';

  @override
  String get chatCallMissed => 'Missed call';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name declined the call';
  }

  @override
  String get chatCallYouDeclined => 'You declined the call';

  @override
  String chatCallYou(String length) {
    return 'You called · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name called · $length';
  }

  @override
  String get chatUpdateApp => 'Update the app to see this';

  @override
  String get chatCallAgain => 'Call again';

  @override
  String get chatCallBack => 'Call back';

  @override
  String get chatView => 'View';

  @override
  String get chatTtlChanged => '✓ Changed';

  @override
  String chatTtlTheyKept(String name) {
    return '$name kept it';
  }

  @override
  String get chatTtlYouKept => 'You kept it';

  @override
  String chatTtlTheyOff(String name) {
    return '$name turned it off';
  }

  @override
  String get chatTtlYouOff => 'You turned it off';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name picked $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'You picked $choice';
  }

  @override
  String get chatTtlReplaced => 'Replaced';

  @override
  String get chatDecline => 'Decline';

  @override
  String get chatAccept => 'Accept';

  @override
  String chatWaitingFor(String name) {
    return 'Waiting for $name';
  }

  @override
  String get chatNotChanged => 'Not changed';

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
      other: '$countString views left',
      one: '1 view left',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Sending…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString times',
      two: 'twice',
      one: 'once',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Delivered';

  @override
  String chatDeliveredOpens(String times) {
    return 'Delivered · opens $times';
  }

  @override
  String get chatOpened => 'Opened';

  @override
  String get chatSeenLocked => 'Seen · locked';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Seen $seen/$limit · locked';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Seen $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit seen · $left';
  }

  @override
  String get chatTapDownload => 'Tap to download';

  @override
  String get chatDownloadsOnline => 'Downloads when you’re online';

  @override
  String chatLoadingPct(String percent) {
    return 'Loading… $percent%';
  }

  @override
  String get chatLoading => 'Loading…';

  @override
  String get chatTapView => 'Tap to view';

  @override
  String get chatTapViewPhoto => 'Tap to view photo';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString photos didn’t send · tap to retry',
      one: '1 photo didn’t send · tap it to retry',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'Waiting for internet';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Sending $countString photos…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Sending $number of $total…';
  }

  @override
  String get chatRemove => 'Remove';

  @override
  String get chatStopSending => 'Stop sending';

  @override
  String chatTapRetry(String error) {
    return '$error · Tap to retry';
  }

  @override
  String get chatWaiting => 'Waiting…';

  @override
  String chatPreparing(String percent) {
    return 'Getting it ready… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Sending… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Voice · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Photo',
      'voice': '🎤 Voice message',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Message deleted';

  @override
  String get chatSaved => 'Saved';

  @override
  String get chatSeen => 'Seen';

  @override
  String chatTtlTip(String label) {
    return 'Disappearing messages: $label';
  }

  @override
  String get chatCancelReply => 'Cancel reply';

  @override
  String get chatSendSnapTip => 'Send a disappearing snap';

  @override
  String callLengthSec(String s) {
    return '$s sec';
  }

  @override
  String callLengthMin(String m) {
    return '$m min';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m min $s sec';
  }

  @override
  String callLengthHr(String h) {
    return '$h hr';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h hr $m min';
  }

  @override
  String get chatSaveToPhone => 'Save to phone';

  @override
  String get chatKept => 'Messages are kept. Tap to make them disappear.';

  @override
  String get chatGoViewed =>
      'Messages disappear once they’re seen and the chat is closed.';

  @override
  String chatGoAfter(String label) {
    return 'Messages disappear after $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Hey you 💜';

  @override
  String get chatStarterThinking => 'Thinking of you 🥰';

  @override
  String get chatStarterDay => 'How’s your day going?';

  @override
  String get chatStarterHeyFriend => 'Hey you 👋';

  @override
  String get chatStarterGuess => 'Guess what happened 😄';

  @override
  String chatSayHi(String name) {
    return 'Say hi to $name';
  }

  @override
  String get chatOnlyTwo =>
      'Just the two of you. No one else can see this chat.';

  @override
  String get chatNewest => 'Newest messages';

  @override
  String get snapNoCamera => 'This phone has no camera';

  @override
  String get snapAllowCamera => 'Allow the camera in Settings to send a snap';

  @override
  String get snapAllowMic => 'Allow the microphone in Settings to send a snap';

  @override
  String get snapCameraFailed => 'The camera couldn’t start';

  @override
  String get snapTapStart => 'Tap to start, tap again to stop';

  @override
  String get commonOpenSettings => 'Open Settings';

  @override
  String get commonClose => 'Close';

  @override
  String snapSeconds(String seconds) {
    return '${seconds}s snap';
  }

  @override
  String get snapStop => 'Stop recording';

  @override
  String get snapStart => 'Start recording';

  @override
  String get snapSwitch => 'Switch camera';

  @override
  String get snapTapStop => 'Tap to stop';

  @override
  String snapTapRecord(String seconds) {
    return 'Tap to record, up to $seconds seconds';
  }

  @override
  String get photoCamera => 'Camera';

  @override
  String get photoGallery => 'Gallery';

  @override
  String get photoStaysHint => 'It stays in your chat like any other message.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name can open it $times, then it locks. They can’t save it, and you’ll know if they screenshot it.';
  }

  @override
  String get photoNoLimit => 'No limit';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'times',
      one: 'time',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'View $times';
  }

  @override
  String get photoSend => 'Send photo';

  @override
  String get snapSendTitle => 'Send a snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name can watch it $times, then it’s gone. They can’t save it, and you’ll know if they screenshot it.';
  }

  @override
  String get snapSend => 'Send snap';

  @override
  String get snapOpenFailed => 'Couldn’t open this. Try again.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap from $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Photo from $name';
  }

  @override
  String get snapLast => 'Last time, then it’s gone';

  @override
  String get photoLast => 'Last view, then it locks 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString views left after this',
      one: '1 view left after this',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · tap to close';
  }

  @override
  String get voiceCancel => 'Cancel recording';

  @override
  String get voiceSend => 'Send voice message';

  @override
  String get voiceFailed => 'Couldn’t play that voice message';

  @override
  String get voicePause => 'Pause';

  @override
  String get voicePlay => 'Play voice message';

  @override
  String voiceSpeed(String speed) {
    return 'Playback speed $speed';
  }

  @override
  String get cameraOffTitle => 'Camera is off for Duosy';

  @override
  String get cameraOffBody =>
      'Turn on the camera for Duosy in Settings to take a photo.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name reacted $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name reacted $emoji too';
  }

  @override
  String reactRemove(String emoji) {
    return 'Remove reaction $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'React with $emoji';
  }

  @override
  String get replyLove => 'Love it 😍';

  @override
  String get replyMissFriend => 'Miss you 🤗';

  @override
  String get replyMissCouple => 'Miss you 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Call me? 📞';

  @override
  String get replyAww => 'Aww 🥺';

  @override
  String get replySame => 'Same! ✨';

  @override
  String get sendQueued =>
      'No connection. It’ll send by itself when you’re back online 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Sent to $name $emoji';
  }

  @override
  String get replyFromSecret => 'From a secret admirer 🕵️';

  @override
  String replyFrom(String name) {
    return 'From $name';
  }

  @override
  String get replyNothing => 'Nothing yet';

  @override
  String get replyNothingHint =>
      'When they send something, it shows up here and on your widget.';

  @override
  String get replyQuick => 'Quick reply';

  @override
  String get replyHeart => 'Send a heart';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Besties',
      'Love': 'Love',
      'Fun': 'Fun',
      'Cozy': 'Cozy',
      'other': 'Seasonal',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Another photo';

  @override
  String get sendAnotherHint => 'Stickers and your caption stay.';

  @override
  String get sendLocationBuild =>
      'Location isn’t ready in this build — stop the app and run it again.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Couldn’t open the camera or location ($error).';
  }

  @override
  String get sendLocationNotFound => 'Couldn’t find your location. Try again.';

  @override
  String get sendAnonymous =>
      'Sent anonymously 🕵️ Reveal it from Memories when you’re ready';

  @override
  String sendDone(String name, String emoji) {
    return 'Sent to $name’s widget $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'You’ve sent $countString today';
  }

  @override
  String sendLimitAd(String number) {
    return 'Get unlimited sends with Duosy Plus — for both of you. Or watch a short ad for +$number more today.';
  }

  @override
  String get sendLimitTomorrow =>
      'Get unlimited sends with Duosy Plus — for both of you. Or send more tomorrow.';

  @override
  String sendWatchAd(String number) {
    return 'Watch an ad for +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number sends unlocked for today';
  }

  @override
  String get sendSaveMemories => 'Also save to Memories';

  @override
  String get sendSecret => 'Send as a secret admirer 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name won’t see it’s from you until you reveal it';
  }

  @override
  String sendToWidget(String name) {
    return 'Send to $name’s widget';
  }

  @override
  String sendLeftToday(String left, String total) {
    return '$left of $total left today';
  }

  @override
  String get sendNote => 'Note';

  @override
  String get sendDoodle => 'Doodle';

  @override
  String get sendLocation => 'Location';

  @override
  String get sendPhotoHint =>
      'Pinch to resize, drag to move, double-tap to fit or fill';

  @override
  String get sendStickerHint =>
      'Drag stickers to move, pinch to resize, long-press to remove';

  @override
  String get sendShareMoment => 'Share a moment';

  @override
  String get sendRotate => 'Rotate';

  @override
  String get sendAddSticker => 'Add sticker';

  @override
  String get sendOtherPhoto => 'Choose another photo';

  @override
  String get sendPenSize => 'Pen size';

  @override
  String get sendEraser => 'Eraser';

  @override
  String get sendDrawOver => 'Draw over a photo';

  @override
  String get sendRemovePhoto => 'Remove photo';

  @override
  String get sendWhere => 'Show where you are';

  @override
  String get sendWhereHint =>
      'Snap a photo — we’ll stamp it with your place and time.';

  @override
  String get sendOpenCamera => 'Open camera';

  @override
  String get sendUpdateLocation => 'Update location';

  @override
  String get sendRetake => 'Retake photo';

  @override
  String get sendFinding => 'Finding your location…';

  @override
  String get sendNoLocation => 'Location unavailable';

  @override
  String get sendHere => 'Here right now';

  @override
  String get sendPenColour => 'Pen colour';

  @override
  String get sendCaption => 'Add a caption';

  @override
  String get sendWriteSweet => 'Write something sweet…';

  @override
  String sendBackground(String name) {
    return 'Background $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Rounded',
      'serif': 'Serif',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Memories';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Photo',
      'note': 'Note',
      'doodle': 'Doodle',
      'location': 'Location',
      'other': 'Memory',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha I love this 😂';

  @override
  String get memStart => 'Your scrapbook starts here';

  @override
  String get memStartBody =>
      'Everything you two send is saved here, month by month.';

  @override
  String get memSend => 'Send something';

  @override
  String get memAdmirer => 'A secret admirer 🕵️';

  @override
  String get commonShare => 'Share';

  @override
  String get memTakeBack => 'Take back';

  @override
  String get memTakeBackTitle => 'Take this back?';

  @override
  String memTakeBackBody(String name) {
    return 'It disappears for both of you, and from $name’s widget.';
  }

  @override
  String get memTakenBack => 'Taken back';

  @override
  String get memNotFound => 'Not found';

  @override
  String get memYouRevealed => 'You revealed yourself 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Your secret admirer was $name 💘';
  }

  @override
  String get memGuess => 'From a secret admirer… any guesses? 👀';

  @override
  String get memSentSecret => 'Sent anonymously · Reveal it was you';

  @override
  String get memRevealTitle => 'Reveal yourself?';

  @override
  String memRevealBody(String name) {
    return '$name will find out this was from you.';
  }

  @override
  String get memReveal => 'Reveal';

  @override
  String get memRevealed => 'Revealed! 💘';

  @override
  String get calTitle => 'Our calendar';

  @override
  String get commonAdd => 'Add';

  @override
  String get calComingUp => 'Coming up';

  @override
  String get calTodayBang => 'Today!';

  @override
  String get calNothing => 'Nothing planned';

  @override
  String get calNothingHint => 'Tap to plan something together 💫';

  @override
  String get calPlanSomething => 'Plan something';

  @override
  String get calPrevMonth => 'Previous month';

  @override
  String get calNextMonth => 'Next month';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString events',
      one: '1 event',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time for $name';
  }

  @override
  String get calDeleteTitle => 'Delete it?';

  @override
  String calDeleteBody(String title) {
    return '“$title” will be removed for both of you.';
  }

  @override
  String calUntilIn(String date) {
    return 'until $date';
  }

  @override
  String get calAllDay => 'All day';

  @override
  String get calAllDayIn => 'all day';

  @override
  String get calEveryYearIn => 'every year';

  @override
  String get calOnlineIn => 'online';

  @override
  String get calInPersonIn => 'in person';

  @override
  String calDaysShort(String days) {
    return '${days}d';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Delete $title';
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
      other: 'hours',
      one: 'hour',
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
      other: 'days',
      one: 'day',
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
      other: 'weeks',
      one: 'week',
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
      other: '$countString hours',
      one: '1 hour',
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
      other: '$countString weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'At the time';

  @override
  String get remindOnDay => 'On the day';

  @override
  String get remindAtTimeIn => 'at the time';

  @override
  String get remindOnDayIn => 'on the day';

  @override
  String remindBefore(String span) {
    return '$span before';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days before at $time',
      one: 'The day before at $time',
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
      other: '$countString days before at $time',
      one: 'the day before at $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when at $clock';
  }

  @override
  String get remindTitle => 'Remind us before';

  @override
  String remindNow(String when, String again) {
    return 'Now: $when, and again $again.';
  }

  @override
  String remindBoth(String again) {
    return 'You both get a notification, and again $again.';
  }

  @override
  String get remindCustom => 'Custom';

  @override
  String remindWholeDays(String when) {
    return 'All-day reminders are in whole days: $when';
  }

  @override
  String get calPickEmoji => 'Pick an emoji';

  @override
  String get calPickEmojiHint => 'It shows on the calendar and the countdown';

  @override
  String get calPlanWhat => 'What’s the plan?';

  @override
  String get calChangeEmoji => 'Change the emoji';

  @override
  String get calPlaceOnline => 'Call link or app (optional)';

  @override
  String get calPlace => 'Where (optional)';

  @override
  String get calSetNotes => 'Notes';

  @override
  String get calSetYearly => 'Every year';

  @override
  String get calSetCountdown => 'Countdown';

  @override
  String get calMoreDate => 'Notes, repeat, countdown';

  @override
  String get calMoreAll => 'Place, notes, repeat, countdown';

  @override
  String get calNameFirst => 'Give it a name first';

  @override
  String get calHintDate => 'Dinner at Luigi’s';

  @override
  String get calHintTrip => 'Paris trip';

  @override
  String get calHintCall => 'Long call';

  @override
  String get calHintBirthday => 'Sam’s birthday';

  @override
  String get calHintOther => 'What’s happening?';

  @override
  String get calAddOurs => 'Add to our calendar';

  @override
  String get commonEdit => 'Edit';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Plan a hangout',
      'other': 'Plan a date',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Add to calendar';

  @override
  String get calPassed => 'This has already passed. Tap to change it.';

  @override
  String calTheirsNote(String theirs) {
    return 'That’s $theirs. Reminders reach you both at the same moment.';
  }

  @override
  String get calInPerson => 'In person';

  @override
  String get calOnline => 'Online';

  @override
  String get calRemindUs => 'Remind us';

  @override
  String get calAlarm => 'Ring as an alarm';

  @override
  String get calAlarmHint => 'Both phones ring until it’s stopped';

  @override
  String calRings(String when) {
    return 'Your phones ring $when, even with no internet.';
  }

  @override
  String calNotified(String when) {
    return 'You both get a notification $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'You both get a notification $when, and again $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'On the day at $clock it also opens on both your screens, without a sound.';
  }

  @override
  String get calOpensTime =>
      'At its time it also opens on both your screens, without a sound.';

  @override
  String get calMore => 'More options';

  @override
  String get calRepeats => 'Repeats every year';

  @override
  String get calRepeatsHint => 'Birthdays, anniversaries';

  @override
  String get calShowCountdown => 'Show as a countdown';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Free plan includes $countString countdowns',
      one: 'Free plan includes 1 countdown',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'Big on Home and on the countdown widget';

  @override
  String get calNotesHint => 'Notes (optional)';

  @override
  String get remindTooClose =>
      'It’s too close: you’ll both be reminded on the day';

  @override
  String get remindPassed => 'This has passed';

  @override
  String get remindHelpOn => 'Remind us on';

  @override
  String get remindHelpAt => 'Remind us at';

  @override
  String get remindErrBefore => 'Pick a time before the event';

  @override
  String get remindErrMax => 'Pick something up to 60 days before';

  @override
  String get remindErrPassed => 'That time has already passed';

  @override
  String get remindErrMidnight => 'Pick a time after midnight';

  @override
  String get remindAskDays =>
      'How many days before should we both get a nudge?';

  @override
  String get remindAskLong => 'How long before should we both get a nudge?';

  @override
  String get remindLongHint => 'How long before';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'minutes',
      'hours': 'hours',
      'other': 'days',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Pick something up to 60 days';

  @override
  String get remindOrDay => 'Or pick a day & time';

  @override
  String get remindOrDate => 'Or pick a date & time';

  @override
  String get commonSet => 'Set';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Date',
      'hangout': 'Hangout',
      'meetup': 'Meet-up',
      'trip': 'Trip',
      'call': 'Call',
      'birthday': 'Birthday',
      'anniversary': 'Anniversary',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'When is it?';

  @override
  String get whenTime => 'At a time';

  @override
  String get whenDays => 'Several days';

  @override
  String whenFrom(String date) {
    return 'From $date';
  }

  @override
  String whenUntil(String date) {
    return 'Until $date';
  }

  @override
  String get whenHour => 'Hour';

  @override
  String get whenMinute => 'Minute';

  @override
  String get opensReady => 'Ready to open';

  @override
  String opensWhen(String when) {
    return 'Opens $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Opens for $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'in $minutes min';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'today at $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'tomorrow at $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day at $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time their time';
  }

  @override
  String get photoAdd => 'Add a photo';

  @override
  String get photoChange => 'Change photo';

  @override
  String get capsuleFailed => 'Couldn’t open this one. Try again later.';

  @override
  String get lettersTitle => 'Letters from the future';

  @override
  String get lettersEmpty => 'Write to the future';

  @override
  String lettersEmptyBody(String name) {
    return 'Seal a letter, a photo or a promise for $name. It opens on the day you choose: an anniversary, a trip, or just a random Tuesday.';
  }

  @override
  String get lettersWrite => 'Write a letter';

  @override
  String lettersForYou(String name) {
    return 'For you from $name';
  }

  @override
  String letterFrom(String name) {
    return 'A letter from $name';
  }

  @override
  String letterFor(String name) {
    return 'A letter for $name';
  }

  @override
  String letterOpened(String date) {
    return 'Opened $date';
  }

  @override
  String get lettersByYou => 'Written by you';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name read it $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Delivered — waiting for $name to open it';
  }

  @override
  String get letterTitleMiss => 'Open when you miss me';

  @override
  String get letterTitleSad => 'Open when you’re sad';

  @override
  String get letterTitleSleep => 'Open when you can’t sleep';

  @override
  String get letterTitleFriends => 'Open on our friendiversary';

  @override
  String get letterTitleCouple => 'Open on our anniversary';

  @override
  String get letterTitleLaugh => 'Open when you need a laugh';

  @override
  String get letterTitleBirthday => 'Open on your birthday';

  @override
  String get letterTomorrow => 'Tomorrow';

  @override
  String get letterInWeek => 'In a week';

  @override
  String get letterInMonth => 'In a month';

  @override
  String get letterInYear => 'In a year';

  @override
  String get letterOurFriends => 'Our friendiversary 👯';

  @override
  String get letterOurCouple => 'Our anniversary 💞';

  @override
  String get letterWhenHelp => 'When should it open?';

  @override
  String get letterFuture => 'Pick a moment in the future';

  @override
  String get letterChoose => 'Choose when it opens';

  @override
  String letterSealed(String emoji, String when) {
    return 'Sealed $emoji opens $when';
  }

  @override
  String get letterEnvelope => 'On the envelope';

  @override
  String get letterYours => 'Your letter';

  @override
  String letterDear(String name) {
    return 'Dear $name,';
  }

  @override
  String get letterPhoto => 'Tuck a photo inside';

  @override
  String get letterWhen => 'When does it open?';

  @override
  String get letterPickDate => 'Pick a date';

  @override
  String get letterSeal => 'Seal the letter';

  @override
  String letterSealHint(String name) {
    return '$name will see the envelope, but not what’s inside, until it opens.';
  }

  @override
  String get letterTitle => 'Letter';

  @override
  String get letterGone => 'This letter is gone';

  @override
  String get letterGoneBody =>
      'It was deleted, so there is nothing to open here.';

  @override
  String get letterMe => 'Me';

  @override
  String letterYoursFor(String name) {
    return 'Your letter for $name';
  }

  @override
  String get letterDelete => 'Delete letter';

  @override
  String get letterDeleteTitle => 'Delete this letter?';

  @override
  String letterDeleteBody(String name) {
    return '$name won’t get it.';
  }

  @override
  String get letterYou => 'you';

  @override
  String get letterShare => 'Share this letter';

  @override
  String get letterNoPeek => 'No peeking! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n d';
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
    return 'Sealed until $date';
  }

  @override
  String letterToGo(String left) {
    return '$left to go';
  }

  @override
  String letterWritten(String date) {
    return 'Written $date';
  }

  @override
  String get letterOpen => 'Open the letter';

  @override
  String letterShareText(String emoji, String url) {
    return 'A letter that waited for its day $emoji\nDuosy is an app for couples and best friends: write a letter now, and it opens on the day you choose. Try it with your person: $url';
  }

  @override
  String get letterSharePicture => 'This is the picture people will see';

  @override
  String get plusBanner =>
      'Unlimited sends and more with Duosy Plus — for both of you ✨';

  @override
  String get todoNewList => 'New list';

  @override
  String get todoEditList => 'Edit list';

  @override
  String get todoNewListHint =>
      'Groceries, trip prep, the house… one list for each';

  @override
  String get todoEditListHint => 'Rename it or pick a new emoji';

  @override
  String get todoListExample => 'Groceries, Trip prep…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Save list';

  @override
  String get todoDeleteList => 'Delete list';

  @override
  String commonDeleteNamed(String title) {
    return 'Delete “$title”?';
  }

  @override
  String get todoDeleteListBody =>
      'Its tasks are deleted too, for both of you.';

  @override
  String get todoTitle => 'Our to-dos';

  @override
  String get todoNewTask => 'New task';

  @override
  String get todoEditTask => 'Edit task';

  @override
  String get todoForWho => 'For you, for them, or for both of you';

  @override
  String get todoShowAll => 'Show everything';

  @override
  String get todoShowMine => 'Show only mine';

  @override
  String get commonAll => 'All';

  @override
  String get todoToDo => 'To do';

  @override
  String todoForYou(String num) {
    return '$num for you';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num overdue';
  }

  @override
  String get todoAllDone => 'All done!';

  @override
  String todoLeft(String num) {
    return '$num to do';
  }

  @override
  String get todoTeamwork => 'Nothing left here. Nice teamwork 💜';

  @override
  String get todoJustYours => 'Just your tasks';

  @override
  String get todoTogether => 'Tick them off together';

  @override
  String get todoNoneYou => 'Nothing for you!';

  @override
  String get todoNone => 'Nothing to do!';

  @override
  String get todoNoneBody =>
      'Add a task for yourself, for them, or for both of you.';

  @override
  String get todoBoth => 'Both';

  @override
  String get todoFirst => 'Add your first task';

  @override
  String get commonAllDoneHere => 'All done here';

  @override
  String get todoTicked => 'Everything on this list is ticked off';

  @override
  String todoDoneCount(String num) {
    return 'Done ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Overdue · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Done by $name';
  }

  @override
  String get todoMarkUndone => 'Mark as not done';

  @override
  String get todoMarkDone => 'Mark as done';

  @override
  String get todoAdd => 'Add a task';

  @override
  String get todoWeekend => 'This weekend';

  @override
  String get todoWhat => 'What needs doing?';

  @override
  String get todoList => 'List';

  @override
  String get todoWho => 'Who’s on it?';

  @override
  String get commonWhen => 'When?';

  @override
  String get todoNoDate => 'No date';

  @override
  String get todoAddTask => 'Add task';

  @override
  String get todoDeleteTask => 'Delete task';

  @override
  String get wishTitle => 'Wishlist';

  @override
  String get wishTogether => 'Together';

  @override
  String get wishGifts => 'Gifts';

  @override
  String get wishIdeas => 'Ideas to try';

  @override
  String get wishNothing => 'Nothing here yet';

  @override
  String get wishAddBelow => 'Add one with the button below';

  @override
  String get wishAllDone => 'You did everything on this list together';

  @override
  String wishTheirs(String name) {
    return '$name wishes for';
  }

  @override
  String get wishHint => 'Drop a hint that this list exists 😉';

  @override
  String get wishYours => 'You wish for';

  @override
  String get wishAddLove => 'Add things you’d love to get';

  @override
  String wishOnlyYou(String name) {
    return 'Only you can edit them. $name sees the list.';
  }

  @override
  String get wishDreamsDone => 'All dreams done!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ideas to try',
      one: '1 idea to try',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Pick one and make it happen 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '$num done together so far $emoji';
  }

  @override
  String get wishSecretTitle => 'Secret gift list 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name can secretly mark a gift as “I’ll get this”. You’ll never see which ones.';
  }

  @override
  String get wishDream => 'Dream up things to do';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Restaurants to try, places to go, hangout ideas, experiences. Add them here and tick them off together.',
      'other': 'Restaurants to try, places to go, date ideas, experiences. Add them here and tick them off together.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Add a wish';

  @override
  String get wishOrStart => 'Or start with…';

  @override
  String wishDoneTogether(String num) {
    return 'Done together ($num)';
  }

  @override
  String get wishClaimed => 'You’re getting this 🤫';

  @override
  String get wishClaim => 'I’ll get this';

  @override
  String get wishGot => 'Got it 🎉';

  @override
  String get wishDone => 'Done ✓';

  @override
  String get wishIGot => 'I got it';

  @override
  String get wishWeDid => 'We did it!';

  @override
  String get commonOpenLink => 'Open link';

  @override
  String get wishAddGift => 'Add a gift wish';

  @override
  String get wishDeleteTitle => 'Delete this wish?';

  @override
  String get commonRemovedBoth => 'It’s removed for both of you.';

  @override
  String get wishNewGift => 'New gift wish';

  @override
  String get wishNew => 'New wish';

  @override
  String get wishGiftIdea => 'Gift idea';

  @override
  String get wishEdit => 'Edit wish';

  @override
  String get wishKind => 'What kind?';

  @override
  String get wishGiftForMe => 'Gift for me';

  @override
  String get wishOnlyYouTitle => 'Only you can edit it';

  @override
  String wishCanSay(String name) {
    return '$name can secretly say “I’ll get this”.';
  }

  @override
  String get wishWhatGift => 'What would you love to get?';

  @override
  String get wishWhichRestaurant => 'Which restaurant?';

  @override
  String get wishWhereTo => 'Where to?';

  @override
  String get wishWhatIsIt => 'What is it?';

  @override
  String get wishNotes => 'Notes (size, colour, why…)';

  @override
  String get wishLink => 'Link (optional)';

  @override
  String get wishPrice => 'Price (optional)';

  @override
  String get wishAddTo => 'Add to wishlist';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'What kind of hangout?',
      'other': 'What kind of date?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Pick an idea, or plan one of your own';

  @override
  String get dateGoalHangout => 'Your hangout goal';

  @override
  String get dateGoalDate => 'Your date goal';

  @override
  String get dateOftenHangout => 'How often do you want to hang out?';

  @override
  String get dateOftenDate => 'How often do you want a date night together?';

  @override
  String get datePerWeek => 'Per week';

  @override
  String get datePerMonth => 'Per month';

  @override
  String get dateFewer => 'Fewer';

  @override
  String get dateMore => 'More';

  @override
  String get dateSaveGoal => 'Save goal';

  @override
  String get dateRemoveGoal => 'Remove goal';

  @override
  String get dateHangouts => 'Hangouts';

  @override
  String get dateNight => 'Date night';

  @override
  String get dateThisMonth => 'this month';

  @override
  String get dateHangoutsIn => 'hangouts';

  @override
  String get dateDatesIn => 'dates';

  @override
  String get dateSoFar => 'dates so far';

  @override
  String get dateAvg => 'avg rating';

  @override
  String get dateHow => 'How was it?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Rate your hangout, just for you two',
      'other': 'Rate your date, just for you two',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Calendar';

  @override
  String get dateOurHangouts => 'Our hangouts';

  @override
  String get dateOurDates => 'Our dates';

  @override
  String get datePlanHangout => 'Plan a hangout';

  @override
  String get datePlanDate => 'Plan a date';

  @override
  String get dateSetHangout => 'Set a hangout goal';

  @override
  String get dateSetDate => 'Set a date-night goal';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Like one hangout a week. We’ll keep track together.',
      'other': 'Like one date a week. We’ll keep track together.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Set goal';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Goal reached this month! $emoji',
      'other': 'Goal reached this week! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$n more planned this month',
      'other': '$n more planned this week',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$n to go this month',
      'other': '$n to go this week',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n months in a row',
      'other': '🔥 $n weeks in a row',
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
      other: '$countString hangouts a month',
      one: '1 hangout a month',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hangouts a week',
      one: '1 hangout a week',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dates a month',
      one: '1 date a month',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dates a week',
      one: '1 date a week',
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
      other: '$countString hearts',
      one: '1 heart',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Sounds like a great one $emoji';
  }

  @override
  String get dateNoted => 'Thanks! Noted for next time';

  @override
  String get dateNoneHangout => 'No hangouts planned yet';

  @override
  String get dateNoneDate => 'No dates planned yet';

  @override
  String get datePutIn => 'Pick an idea and put it in the calendar 💫';

  @override
  String get dateFromWish => 'From your wishlist';

  @override
  String get dateIdeas => 'Ideas';

  @override
  String get dateOwn => 'My own idea';

  @override
  String get surTitle => 'Surprise me';

  @override
  String surFor(String name) {
    return 'Surprise $name';
  }

  @override
  String get surForYou => 'For you';

  @override
  String get surUnwrapped => 'Unwrapped';

  @override
  String get surSent => 'Sent by you';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name unwrapped it $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Delivered $date';
  }

  @override
  String surArrives(String when) {
    return 'Arrives as a surprise $when';
  }

  @override
  String get surCallOffTitle => 'Call off this surprise?';

  @override
  String surCallOffBody(String name) {
    return 'It won’t arrive. $name never knew it was coming.';
  }

  @override
  String get surCallOff => 'Call it off';

  @override
  String get surCalledOff => 'Called off';

  @override
  String surSentYou(String name) {
    return '$name sent you a surprise!';
  }

  @override
  String get surTap => 'Tap to unwrap';

  @override
  String surFrom(String name, String emoji) {
    return 'From $name $emoji';
  }

  @override
  String get surHeartBack => 'Send a heart back';

  @override
  String get surScheduled => 'Scheduled 🤫 They won’t see it coming';

  @override
  String get surSentToast => 'Surprise sent 🎁';

  @override
  String surNoteFor(String name) {
    return 'A secret note for $name…';
  }

  @override
  String get surPickPhoto => 'Pick a photo';

  @override
  String get surMessage => 'Add a message (optional)';

  @override
  String get surCompliment => 'Write a compliment';

  @override
  String get surOrPick => 'Or pick one';

  @override
  String get surNow => 'Right now';

  @override
  String get surThem => 'Surprise them';

  @override
  String surRandom(String name) {
    return 'It arrives at a random moment in the next 24 hours. $name won’t know when.';
  }

  @override
  String surStraight(String name) {
    return '$name gets it straight away.';
  }

  @override
  String get surSchedule => 'Schedule the surprise';

  @override
  String get surSend => 'Send the surprise';

  @override
  String get timeFriends => 'Our friendship timeline';

  @override
  String get timeLove => 'Our love timeline';

  @override
  String get timeFriendsHint =>
      'Add the moments that matter: the day you met, your first trip, the nights you still laugh about. Both of you can add and edit them.';

  @override
  String get timeLoveHint =>
      'Add the moments that matter: your first conversation, first date, trips, the day everything changed. Both of you can add and edit them.';

  @override
  String get timeAdd => 'Add a moment';

  @override
  String get timeDelete => 'Delete this moment?';

  @override
  String get commonGoneBoth => 'It disappears for both of you.';

  @override
  String get timeEdit => 'Edit moment';

  @override
  String get timeNew => 'New moment';

  @override
  String get timeWhat => 'What happened?';

  @override
  String get timeStory => 'The story (optional)';

  @override
  String get timeAddOurs => 'Add to our timeline';

  @override
  String get timeTapDate => 'Tap to change the date';

  @override
  String get togTitle => 'Together';

  @override
  String get togQuestion => 'Question of the day';

  @override
  String get togNewEvery => 'A new question every morning';

  @override
  String get togRevealedAnswers => 'Revealed — see both answers';

  @override
  String commonWaitingFor(String name) {
    return 'Waiting for $name';
  }

  @override
  String get togKnowMe => 'How well do you know me?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString games waiting for you',
      one: '1 game waiting for you',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Answer about yourself, $name guesses';
  }

  @override
  String get togAdmirer => 'Secret admirer';

  @override
  String togAdmirerBody(String name) {
    return 'Send $name an anonymous note or photo, reveal yourself later';
  }

  @override
  String get togPast => 'Past questions';

  @override
  String get commonSeeAll => 'See all';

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
      other: '$countString new messages from $name',
      one: '1 new message from $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Messages, photos and voice notes, just for you two';

  @override
  String get togNightRitual => 'Goodnight ritual';

  @override
  String get togBothSaid => 'You both said goodnight 💫';

  @override
  String togSaidTurn(String name) {
    return '$name said goodnight. Your turn!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Goodnight messages, best moments and a hug',
      'other': 'Goodnight messages, best moments and a kiss',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 reasons I love you';

  @override
  String get reasonsSpecial => '100 reasons you’re special';

  @override
  String togNewReason(String name) {
    return 'A new reason from $name is waiting!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num of 100 from $name · one opens every day';
  }

  @override
  String get togLetters => 'Letters from the future';

  @override
  String get togLetterOpened => 'A letter just opened for you!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sealed letters waiting for you',
      one: '1 sealed letter waiting for you',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Write something $name can open later';
  }

  @override
  String get togToUnwrap => 'You have a surprise to unwrap!';

  @override
  String get togSurBody => 'Secret notes, photos, compliments and gifts';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'First chat, first trip, every big moment',
      'other': 'First chat, first date, every big moment',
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
      other: '$countString moments so far',
      one: '1 moment so far',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Friendship shrine';

  @override
  String get shrineLove => 'Love shrine';

  @override
  String togShrineBuilt(String name) {
    return '$name built a shrine for you ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'A little space dedicated to $name';
  }

  @override
  String get alwaysTitle => 'Always with me';

  @override
  String get togCalendar => 'Our calendar';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Hangouts, trips, birthdays and countdowns',
      'other': 'Dates, trips, birthdays and countdowns',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'today';

  @override
  String get lowTomorrow => 'tomorrow';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $countString days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n so far this month',
      'other': '$goal · $n so far this week',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Next: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Plan a hangout with $name, in person or online',
      'other': 'Plan a date with $name, in person or online',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'Shared lists for chores, trips and plans';

  @override
  String togOpen(String num) {
    return '$num open';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num open · $num2 for you';
  }

  @override
  String get insightsTitle => 'Our insights';

  @override
  String get togInsightsBody => 'Milestones, moods and who does what';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Gifts, restaurants, trips and hangout ideas',
      'other': 'Gifts, restaurants, trips and date ideas',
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
      other: '$countString wishes to make come true',
      one: '1 wish to make come true',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Your plant';

  @override
  String togStreak(String num, String num2) {
    return '🔥 $num day streak · best $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString new messages',
      one: '1 new message',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'From $name';
  }

  @override
  String get togReadLetter => 'Read your letter';

  @override
  String togLetterFrom(String name) {
    return 'One from $name just opened';
  }

  @override
  String get togUnwrap => 'Unwrap your surprise';

  @override
  String get togIsToday => 'It’s today';

  @override
  String get togYourTurn => 'Your turn to play';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString games with $name waiting',
      one: '1 game with $name waiting',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Answer today’s question';

  @override
  String get togNightBack => 'Say goodnight back';

  @override
  String togAlready(String name) {
    return '$name already did';
  }

  @override
  String get togOpenReason => 'Open today’s reason';

  @override
  String togNewOne(String name) {
    return 'A new one from $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString to-dos for you',
      one: '1 to-do for you',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'On your shared list';

  @override
  String togSayMiss(String name) {
    return 'Say how much you miss $name';
  }

  @override
  String get togSecond => 'It takes a second';

  @override
  String get togForToday => 'For today';

  @override
  String get togPlay => 'Play';

  @override
  String get togLove => 'Love';

  @override
  String get togPlan => 'Plan';

  @override
  String get togBothPick => 'Both pick how much, then reveal together';

  @override
  String get togWhoMore => 'Revealed — see who misses who more';

  @override
  String togWaitDots(String name) {
    return 'Waiting for $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name answered. Your turn!';
  }

  @override
  String get togHowMiss => 'How much do you miss me?';

  @override
  String get togCollect => 'Answered questions will collect here.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Days Streak',
      one: '1 Day Streak',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Start a streak';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Best $best · $countString freezes left',
      one: 'Best $best · 1 freeze left',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Both send something today to begin';

  @override
  String togFreezeCovered(String days) {
    return '❄️ A freeze covered $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a and $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, covered by a freeze';
  }

  @override
  String plantStreak(String num) {
    return '🔥 $num day streak';
  }

  @override
  String get plantBest => 'Best streak';

  @override
  String get plantStage => 'Stage';

  @override
  String get plantFreezes => 'Freezes left';

  @override
  String get plantToday => 'Today';

  @override
  String get plantYou => 'You interacted';

  @override
  String plantThem(String name) {
    return '$name interacted';
  }

  @override
  String get plantCounts =>
      'Sending something, a heart tap, or answering the daily question all count. A day counts when you both show up before midnight.';

  @override
  String get plantFreezesTitle => 'Streak freezes';

  @override
  String plantRefills(String date) {
    return 'Refills $date';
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
          'You get $countString freezes a month$extra. If a day is missed, one is used automatically and your streak is kept. Unused freezes don’t carry over.',
      one:
          'You get 1 freeze a month$extra. If a day is missed, one is used automatically and your streak is kept. Unused freezes don’t carry over.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 with Plus)';

  @override
  String get plantGetMore => 'Get more freezes with Plus';

  @override
  String get plantMilestones => 'Milestones';

  @override
  String get commonYear1 => '1 year';

  @override
  String plantYears(String num) {
    return '🌸 $num years';
  }

  @override
  String get plantHow => 'How does the plant work?';

  @override
  String get plantThirsty =>
      'Your plant is thirsty. Both of you interact today to revive it 💧';

  @override
  String get plantBloomKeep => 'Full bloom 🌸 Keep your streak going together';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bloom year $year: $countString more days to go 🌸',
      one: 'Bloom year $year: 1 more day to go 🌸',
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
      other: '$countString more days until it grows into a $stage',
      one: '1 more day until it grows into a $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'yesterday';

  @override
  String plantEnded(String num, String day) {
    return 'Your $num-day streak ended $day';
  }

  @override
  String get plantEndedBody =>
      'No freeze was left. Your plant kept its size and your best streak is saved. Both show up today to revive it.';

  @override
  String plantCovered(String day) {
    return 'A freeze covered $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Nobody lost anything: your $num-day streak is safe.';
  }

  @override
  String get plantTodayCounts => 'Today counts!';

  @override
  String plantComeBack(String num) {
    return 'Come back tomorrow to make it $num days.';
  }

  @override
  String get plantBothNeed => 'Both of you still need to show up.';

  @override
  String plantTheyIn(String name) {
    return '$name is in. Your turn!';
  }

  @override
  String plantYouIn(String name) {
    return 'You’re in. Waiting for $name.';
  }

  @override
  String get plantRevive => 'Revive your plant today';

  @override
  String get plantStart => 'Start your streak today';

  @override
  String plantTimeLeft(String time) {
    return '$time left today';
  }

  @override
  String plantHm(String num, String num2) {
    return '${num}h ${num2}m';
  }

  @override
  String plantM(String num) {
    return '${num}m';
  }

  @override
  String plantRisky(String who) {
    return '$who No freezes left: if today is missed, the streak ends.';
  }

  @override
  String plantSafe(String who) {
    return '$who If today is missed, a freeze is used automatically.';
  }

  @override
  String get plantG1 => 'Show up every day, both of you';

  @override
  String plantG1b(String name) {
    return 'Send a photo, note or voice, tap the heart, or answer the daily question. A day counts once you AND $name have done one of these before midnight.';
  }

  @override
  String get plantG2 => 'Your streak grows by one each day';

  @override
  String get plantG2b =>
      'Doing more on the same day doesn’t add more. One day together = +1.';

  @override
  String get plantG3 => 'The plant grows at milestones';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 and 100 days, then full bloom at 1 year (365 days). It never shrinks.';

  @override
  String get plantG4 => 'A reminder at 8 pm';

  @override
  String get plantG4b =>
      'If your streak is running and someone hasn’t shown up yet, they get a gentle nudge.';

  @override
  String get plantG5 => 'Missed a day? A freeze saves you';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'A freeze is used automatically and your streak is kept (it just doesn’t grow that day). You get 3 freezes each month. They refill on the 1st and don’t carry over.',
      'other': 'A freeze is used automatically and your streak is kept (it just doesn’t grow that day). You get 1 freeze (3 with Plus) each month. They refill on the 1st and don’t carry over.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'No freezes left? The plant gets thirsty';

  @override
  String get plantG6b =>
      'The streak goes back to 0 and the plant wilts. It never dies and keeps its size, and your best streak is saved. Show up together the next day to revive it. It grows again once your new streak reaches its next milestone.';

  @override
  String get plantG7 => 'After one year: bloom years';

  @override
  String get plantG7b =>
      'At 365 days the plant is in full bloom. Keep going and every extra year together earns a bloom year: 2 years at 730 days, 3 years at 1,095 days and so on. You both get a notification on each one.';

  @override
  String get plantHowTitle => 'How your plant works';

  @override
  String get plantHowBody => 'You grow it together, one day at a time.';

  @override
  String get commonGotIt => 'Got it';

  @override
  String plantThirstyStage(String stage) {
    return '💧 Thirsty $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Full bloom · year $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Stage $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Guessed $guess';
  }

  @override
  String get gameAnswer5 => 'Answer 5 questions about yourself';

  @override
  String gameSwap(String name) {
    return '$name tries to guess your answers. Then swap!';
  }

  @override
  String get gameStart => 'Start a new game';

  @override
  String get gameMine => 'My questions';

  @override
  String get gameWriteOwn => 'Write your own';

  @override
  String gameWritten(String num) {
    return '$num written';
  }

  @override
  String get gameSchedule => 'Schedule';

  @override
  String get gameNone => 'No games yet.';

  @override
  String get gameAboutYou => 'About you';

  @override
  String gameAbout(String name) {
    return 'About $name';
  }

  @override
  String get gameYourTurn => 'Your turn';

  @override
  String get gameScores => 'Your scores';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString games',
      one: '1 game',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num perfect';
  }

  @override
  String gameYouKnow(String name) {
    return 'You know $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name knows you';
  }

  @override
  String get gameSAnswer => 'Answer about yourself';

  @override
  String gameSWaitAnswer(String name) {
    return 'Waiting for $name to answer';
  }

  @override
  String gameSGuess(String name) {
    return 'Guess $name’s answers';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'Waiting for $name to guess';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Score $num/$total';
  }

  @override
  String get gameSExpired => 'Expired · nobody played for 2 days';

  @override
  String get gameSYou => 'You cancelled it';

  @override
  String gameSThey(String name) {
    return '$name cancelled it';
  }

  @override
  String get commonOff => 'Off';

  @override
  String get commonSoon => 'Soon';

  @override
  String get commonTomorrow => 'Tomorrow';

  @override
  String gameNext(String when) {
    return 'Next: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Next: $when · about you';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Next: $when · about $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 How well do you know me? I scored $num/$total about $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 How well do you know me? $name scored $num/$total about me. $verdict';
  }

  @override
  String get gameSent => 'Sent to the chat';

  @override
  String get gameCancelTitle => 'Cancel this game?';

  @override
  String get gameCancelBody =>
      'Nobody gets a score. You can start a new one any time.';

  @override
  String get gameCancel => 'Cancel game';

  @override
  String get gameKeep => 'Keep playing';

  @override
  String get gameNotFound => 'Game not found';

  @override
  String get gameNotFoundBody => 'It may have been from an earlier pairing.';

  @override
  String get gameExpired => 'This game expired';

  @override
  String get gameCancelled => 'Game cancelled';

  @override
  String get commonSending => 'Sending…';

  @override
  String get gameGuessesSent => 'Guesses sent';

  @override
  String get gameGetting => 'Getting your score…';

  @override
  String get gameAllAnswered => 'All answered';

  @override
  String get gameSendThem => 'Send them, or go back to change your last one.';

  @override
  String get gameSendMine => 'Send my answers';

  @override
  String get gameChangeLast => 'Change my last answer';

  @override
  String gameAsked(String name) {
    return '$name asked you ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'What would $name say?';
  }

  @override
  String get gamePrev => 'Previous question';

  @override
  String gameLeaveGuess(String name) {
    return 'You can leave, the game stays open. We’ll let you know when $name has guessed.';
  }

  @override
  String get gameLeaveTurn =>
      'You can leave, the game stays open. We’ll let you know when it’s your turn to guess.';

  @override
  String get gameLeave => 'Leave for now';

  @override
  String gameV1(String emoji) {
    return 'Soulmates! $emoji';
  }

  @override
  String get gameV2 => 'Nearly perfect ✨';

  @override
  String get gameV3 => 'Pretty close 😊';

  @override
  String get gameV4 => 'Room to learn 😅';

  @override
  String get gameV5 => 'Time for a deep talk 🙈';

  @override
  String get gameYouScored => 'You scored';

  @override
  String gameTheyScored(String name) {
    return '$name scored';
  }

  @override
  String get gameAnswers => 'The answers';

  @override
  String get gameShare => 'Share result';

  @override
  String gameShareText(String link) {
    return 'How well do we know each other? We played on Duosy, an app for couples and best friends. Try it with your person: $link';
  }

  @override
  String get gameToChat => 'Send to chat';

  @override
  String get gameAgain => 'Play again — your turn to answer';

  @override
  String get gsWhich => 'Which questions?';

  @override
  String get gsGuesses => 'Your partner guesses your answers.';

  @override
  String get gs5of100 => '5 of our 100 questions, new ones each time';

  @override
  String get gsWriteFirst => 'Write your own questions first';

  @override
  String get gsUpTo5 => 'Pick up to 5 of yours. Ours fill the rest';

  @override
  String get gs2plus3 => '2 of yours + 3 of ours';

  @override
  String get gsWriteOne => 'Write a question of your own first';

  @override
  String gsPickUpTo(String num) {
    return 'Pick up to $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num picked · $num2 of ours make it 5';
  }

  @override
  String get gsPicked5 => '5 picked · all yours';

  @override
  String get gsPickOne => 'Pick at least one';

  @override
  String get gsStart => 'Start game';

  @override
  String get gsNew => 'New question';

  @override
  String get gsAskSelf => 'Ask about yourself';

  @override
  String gsAskSelfBody(String name) {
    return 'Write questions only you know the answer to. $name guesses them in a game.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Only you can see these. $name meets them in a game.';
  }

  @override
  String get gsTapTrue => 'Now tap the answer that’s true for you';

  @override
  String get gsWriteQ => 'Write the question';

  @override
  String get gsFillAll => 'Fill in every option';

  @override
  String get gsTapAnswer => 'Tap the answer that’s true for you';

  @override
  String get gsDelete => 'Delete this question?';

  @override
  String get gsDeleteBody => 'It won’t come up in games any more.';

  @override
  String get gsEdit => 'Edit question';

  @override
  String get gsIdea => 'Need an idea? Tap one';

  @override
  String get gsQuestion => 'Question';

  @override
  String get gsOptions => 'Options · tap the one that’s true for you';

  @override
  String gsHasToGuess(String name) {
    return '$name has to guess it.';
  }

  @override
  String get gsAddOption => 'Add option';

  @override
  String get gsAdd => 'Add question';

  @override
  String get gsPickDay => 'Pick at least one day';

  @override
  String gsWillArrive(String days, String time) {
    return 'Games will arrive $days at $time';
  }

  @override
  String get gsOff => 'Schedule turned off';

  @override
  String get gsTitle => 'Game schedule';

  @override
  String get gsAuto => 'Send games automatically';

  @override
  String gsTurns(String name) {
    return 'Taking turns: about you, then about $name.';
  }

  @override
  String get gsDays => 'Days';

  @override
  String get gsEveryDay => 'Every day';

  @override
  String get gsTime => 'Time';

  @override
  String get commonChange => 'Change';

  @override
  String get gsQuestions => 'Questions';

  @override
  String get gs5short => '5 of our 100 questions';

  @override
  String get gsEach => 'Each person’s own questions (ours if they have none)';

  @override
  String get gs2their => '2 of their own + 3 of ours';

  @override
  String get gsWaits => 'A new game waits until the last one is finished.';

  @override
  String get gsMyAnswer => 'This is my answer';

  @override
  String gsOption(String num) {
    return 'Option $num';
  }

  @override
  String get gsRemoveOption => 'Remove option';

  @override
  String get missTitle => 'Miss-o-meter';

  @override
  String get missPast => 'Past days';

  @override
  String missHow(String name) {
    return 'How much do you miss $name today?';
  }

  @override
  String missAlready(String name) {
    return '$name already answered 👀 Your turn!';
  }

  @override
  String missSecret(String name) {
    return 'Your answer stays secret until $name answers too';
  }

  @override
  String get missLock => 'Lock in my answer';

  @override
  String missLocked(String num, String emoji) {
    return 'Locked in: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'Waiting for $name to answer. You’ll both see the results at the same time.';
  }

  @override
  String missSync(String emoji) {
    return 'Perfectly in sync $emoji You miss each other just the same.';
  }

  @override
  String missWin(String name) {
    return 'You win this round — you miss $name more 🥺';
  }

  @override
  String missTheyMore(String name) {
    return '$name misses you more today 🥺';
  }

  @override
  String get missIn => 'The results are in!';

  @override
  String get missTomorrow => 'Come back tomorrow for a new round';

  @override
  String missPillYou(String num, String emoji) {
    return 'You $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'Year $num';
  }

  @override
  String qDay(String num) {
    return 'Day $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Day $num of $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Year $num · Day $num2 of $total';
  }

  @override
  String qCount(String num) {
    return '$num questions';
  }

  @override
  String get qUpdated => 'Answer updated';

  @override
  String qShare(String emoji, String link) {
    return 'Our question of the day on Duosy $emoji\nIt’s an app for couples and best friends: a new question every day, and you see each other’s answers once you’ve both replied. Try it with your person: $link';
  }

  @override
  String get qChangePack => 'Change question pack';

  @override
  String get qStillOpen => 'STILL OPEN FROM YESTERDAY';

  @override
  String get qOfDay => 'QUESTION OF THE DAY';

  @override
  String qEarlier(String name) {
    return '$name answered this earlier — answer to unlock';
  }

  @override
  String qAnswered(String name) {
    return '$name answered — answer to unlock';
  }

  @override
  String get qHint => 'Your answer… only revealed when you both answer';

  @override
  String get qUpdate => 'Update my answer';

  @override
  String get qEditMine => 'Edit my answer';

  @override
  String qNudge(String name) {
    return 'Nudge $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'Nudged $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Reacted $emoji';
  }

  @override
  String get qShareCard => 'Share this card';

  @override
  String get qStayOpen => 'Unanswered questions stay open for a few days.';

  @override
  String get qArrives => 'A new question arrives every morning.';

  @override
  String qReact(String emoji) {
    return 'React $emoji';
  }

  @override
  String get qNoPast => 'No past questions yet';

  @override
  String get qNoPastBody =>
      'Answer together each day to build your collection.';

  @override
  String get q18 => 'Are you 18 or older?';

  @override
  String get q18Body => 'The Spicy pack contains mature questions for adults.';

  @override
  String get q18Ok => 'I’m 18+';

  @override
  String qConfirmToo(String name) {
    return '$name needs to confirm too';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack is for adults, so you both confirm you’re 18+. We’ll ask $name to pick it too.';
  }

  @override
  String qAsk(String name) {
    return 'Ask $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Asked $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name has confirmed. Pick $pack again.';
  }

  @override
  String qNight(String name) {
    return 'It’s night for $name. Try again in their morning.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'You already asked $name today.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack starts with your next question';
  }

  @override
  String qPackOn(String pack) {
    return '$pack pack selected';
  }

  @override
  String get qPacks => 'Question packs';

  @override
  String get qPacksBody => 'What kind of questions you two get';

  @override
  String get gnTitle => 'Goodnight';

  @override
  String get gnSweet => 'Sweet dreams, you two 💫';

  @override
  String get gnTime => 'Time to say goodnight';

  @override
  String get gnBoth => 'You both said goodnight tonight.';

  @override
  String gnShare(String name) {
    return 'Share the best part of your day with $name.';
  }

  @override
  String get gnEarly =>
      'The ritual is for the evening, but you can say goodnight early.';

  @override
  String gnNotYet(String name) {
    return '$name hasn’t said goodnight yet';
  }

  @override
  String gnWaiting(String name) {
    return 'Waiting for $name’s goodnight…';
  }

  @override
  String get gnPast => 'Past nights';

  @override
  String get gnP1 => 'Sweet dreams 💤';

  @override
  String get gnP2 => 'Goodnight, my friend 🌙';

  @override
  String get gnP3 => 'Goodnight, love you 🌙';

  @override
  String get gnP4 => 'Can’t wait for tomorrow ✨';

  @override
  String get gnP5 => 'Sleep tight 🧸';

  @override
  String get gnMic => 'Allow the microphone to record a voice note';

  @override
  String get gnNoRecord => 'Couldn’t start recording';

  @override
  String get gnSent => 'Goodnight sent 🌙';

  @override
  String get gnYours => 'Your goodnight';

  @override
  String gnFor(String name) {
    return 'Goodnight message for $name';
  }

  @override
  String get gnBest => 'Best moment of my day';

  @override
  String get gnSmile => 'Something that made you smile today';

  @override
  String get gnRemoveVoice => 'Remove voice note';

  @override
  String get gnVoice => 'Voice note';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Hug included $emoji',
      'other': 'Kiss included $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Add a goodnight hug',
      'other': 'Add a goodnight kiss',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Say goodnight';

  @override
  String get gnBestMoment => '✨ Best moment';

  @override
  String get rsByYou => 'Written by you';

  @override
  String get rsNone => 'No reasons yet';

  @override
  String rsNoneBody(String name) {
    return 'When $name writes reasons for you, one opens here every day.';
  }

  @override
  String get rsSoFar => 'Your reasons so far';

  @override
  String rsOf(String num, String total) {
    return '$num of $total reasons';
  }

  @override
  String rsMore(String name) {
    return '$name has more to write ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num waiting · next $when';
  }

  @override
  String rsHere(String num) {
    return 'Reason #$num is here!';
  }

  @override
  String get rsTap => 'Tap to open it';

  @override
  String get rsI1 => 'The way you…';

  @override
  String get rsI2 => 'You always…';

  @override
  String get rsI3 => 'I love it when you…';

  @override
  String get rsI4 => 'You make me feel…';

  @override
  String get rsI5 => 'Nobody else can…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when for $name $emoji';
  }

  @override
  String get rsFirst => 'Write your first reason';

  @override
  String rsFirstBody(String name) {
    return 'Add as many as you like, up to 100. $name gets one every morning.';
  }

  @override
  String get rsAdd => 'Add a reason';

  @override
  String get rsDelete => 'Delete this reason?';

  @override
  String rsDeleteBody(String name) {
    return '$name won’t get it.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num of $total written · $num2 read by $name';
  }

  @override
  String rsRead(String name) {
    return 'Read by $name ✓';
  }

  @override
  String get rsDelivered => 'Delivered, not read yet';

  @override
  String rsNumber(String num) {
    return 'Reason #$num';
  }

  @override
  String get rsWhy => 'Why are they special?';

  @override
  String get rsAddBtn => 'Add reason';

  @override
  String shFor(String name) {
    return 'For $name';
  }

  @override
  String shMade(String name) {
    return 'Made for you by $name';
  }

  @override
  String shBestie(String name) {
    return 'For $name, my bestie';
  }

  @override
  String shWithLove(String name) {
    return 'For $name, with love';
  }

  @override
  String shNotBuilt(String name) {
    return '$name hasn’t built your shrine yet';
  }

  @override
  String get shBuildHint =>
      'Build one for them first. Maybe they’ll take the hint 😉';

  @override
  String get shBuild => 'Build theirs';

  @override
  String get shFavTitle => 'A favourite thing';

  @override
  String get shFavSub => 'What is it about them?';

  @override
  String shFav(String thing) {
    return 'Favourite $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'Their favourite $thing';
  }

  @override
  String get shWriteHere => 'Write it here';

  @override
  String get shMessage => 'A message for them';

  @override
  String get shHeart => 'Something from the heart';

  @override
  String get shName => 'Name your shrine';

  @override
  String get shRemovePhoto => 'Remove this photo?';

  @override
  String get shLeaves => 'It leaves the shrine.';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonPhotos => 'Photos';

  @override
  String shAddUpTo(String num) {
    return 'Add up to $num photos of them';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num of $total photos';
  }

  @override
  String get shFavs => 'Favourite things';

  @override
  String get shFavsBody => 'Their favourite song, food, place…';

  @override
  String get shMessages => 'Messages';

  @override
  String get shMessagesBody => 'Leave little messages to read anytime';

  @override
  String get shMemories => 'Shared memories';

  @override
  String get shMemoriesBody => 'Pin favourite memories you sent each other';

  @override
  String get shLongPress =>
      'Long-press anything to remove it. Your person sees this shrine in their “From you” tab.';

  @override
  String get shNoPhotos => 'No photos yet';

  @override
  String get shNoMessages => 'No messages yet';

  @override
  String get shNoPinned => 'No memories pinned yet';

  @override
  String get commonRename => 'Rename';

  @override
  String shTheme(String name) {
    return '$name theme';
  }

  @override
  String get shPin => 'Pin a memory';

  @override
  String get shPinBody => 'Pick one you sent each other';

  @override
  String get shNoMemories => 'No memories yet';

  @override
  String get inOnDuosy => 'on Duosy';

  @override
  String get inTogether => 'together';

  @override
  String get inFriendship => 'of friendship';

  @override
  String get tallyTogether => 'together';

  @override
  String get tallyFriends => 'as friends';

  @override
  String get inWeeks => 'Time together, week by week';

  @override
  String get inWho => 'Who does what';

  @override
  String get inMood => 'Mood, last 2 weeks';

  @override
  String get inNumbers => 'By the numbers';

  @override
  String get inMoments => 'Memorable moments';

  @override
  String inStreak(String num, String num2) {
    return '$num day streak · best $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString heart taps',
      one: '1 heart tap',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString love taps',
      one: '1 love tap',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Connected on Duosy';

  @override
  String get inFirstPhoto => 'First photo';

  @override
  String get inSendOne => 'Send one!';

  @override
  String get in7 => '7-day streak';

  @override
  String get in30 => '30-day streak';

  @override
  String get in100 => '100-day streak';

  @override
  String get inYear => 'A whole year';

  @override
  String get inBloom => 'Full bloom!';

  @override
  String get in100Mem => '100 shared memories';

  @override
  String get inFirstHang => 'First hangout planned & done';

  @override
  String get inFirstDate => 'First date planned & done';

  @override
  String get inPlanOne => 'Plan one';

  @override
  String get inFirstLetter => 'First letter opened';

  @override
  String get inWriteOne => 'Write one';

  @override
  String get in25 => '25 reasons revealed';

  @override
  String get in50 => '50 daily questions';

  @override
  String inReached(String num, String total) {
    return '$num of $total reached';
  }

  @override
  String get inOffline =>
      'This needs the internet. Check your connection, then tap to try again.';

  @override
  String get inCounting => 'Counting';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString things shared in 8 weeks',
      one: '1 thing shared in 8 weeks',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Photos, notes, messages, letters, goodnights and finished to-dos',
      'other':
          'Photos, notes, messages, love notes, goodnights and finished to-dos',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Photos & notes';

  @override
  String get inW2 => 'Chat messages';

  @override
  String get inW3 => 'Reasons, letters & surprises';

  @override
  String get inW4 => 'Goodnights';

  @override
  String get inW5 => 'To-dos finished';

  @override
  String get inWNone => 'Start sharing and you’ll see who does what here.';

  @override
  String get inMoodNone =>
      'Set your mood each day and your trends show up here 😊';

  @override
  String inCommonYou(String mood) {
    return 'Your most common mood: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return '$name’s most common mood: $mood';
  }

  @override
  String get inN1 => 'photos, notes & doodles';

  @override
  String get inN2 => 'heart taps';

  @override
  String get inN3 => 'love taps';

  @override
  String get inN4 => 'questions answered together';

  @override
  String get inN5 => 'average quiz score';

  @override
  String inN6(String name) {
    return 'miss-o-meter (you · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · $avg ❤️ avg';
  }

  @override
  String get inN7 => 'nights you both said goodnight';

  @override
  String get inN8 => 'reasons, letters & surprises';

  @override
  String get inMomentsNone =>
      'React to photos and add moments to your timeline to see them here.';

  @override
  String get clSpeaker => 'Speaker';

  @override
  String get clPhone => 'Phone';

  @override
  String get clHeadphones => 'Headphones';

  @override
  String clBusy(String name) {
    return '$name is busy';
  }

  @override
  String clLeft(String time) {
    return '$time left today';
  }

  @override
  String get clGoChat => 'Go to chat (the call keeps going)';

  @override
  String clOffline(String name) {
    return '$name’s phone may be offline';
  }

  @override
  String clMuted(String name) {
    return '$name muted';
  }

  @override
  String get clWeakYou => 'Your connection is weak';

  @override
  String clWeak(String name) {
    return '$name’s connection is weak';
  }

  @override
  String get clSettings => 'Open settings';

  @override
  String get clPath => 'Permissions › Microphone › Allow';

  @override
  String get clUnmute => 'Unmute';

  @override
  String get clMute => 'Mute';

  @override
  String get clEnd => 'End';

  @override
  String get haOff =>
      'Notifications are off for Duosy, so calls can’t ring. Turn them on, then calls pop up on top.';

  @override
  String get haFull =>
      'Android needs your OK to show a call on top of the screen and on the lock screen. Turn on “Allow full screen notifications” for Duosy.';

  @override
  String get haQuiet =>
      'Calls are set to arrive quietly. In “Incoming calls”, turn on pop-up (or set it to Urgent).';

  @override
  String get haFloat =>
      'On this phone new apps can’t pop up until you allow it. In “Incoming calls”, turn on “Floating notifications” / “Banners” (and lock screen), so calls show on top.';

  @override
  String get haFine =>
      'Calls should already pop up on top. If one didn’t, check “Incoming calls” in Duosy’s notification settings.';

  @override
  String get haTitle => 'Let calls pop up';

  @override
  String get haHint => 'Open Settings › Notifications › Duosy › Incoming calls';

  @override
  String ocSemantics(String name, String status) {
    return 'Call with $name, $status. Tap to return to the call.';
  }

  @override
  String get ocTap => 'Tap to return';

  @override
  String get pwCalls => '1 hour of calls a day';

  @override
  String get pwPhotos => 'Unlimited photos, notes & doodles';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'All question packs — deep talk, long distance, spicy',
      'other': 'All question packs — deep talk, long distance',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Unlimited countdowns';

  @override
  String get pwMemories => 'Every memory, forever';

  @override
  String get pwThemes => 'All widget themes & sticker packs';

  @override
  String get pwFreezes => '3 streak freezes a month';

  @override
  String get pwH1 => 'Hear each other every day';

  @override
  String get pwH2 => 'Keep the love flowing';

  @override
  String get pwH3 => 'Count down to everything';

  @override
  String get pwH4 => 'Keep every memory';

  @override
  String get pwH5 => 'Unlock every question pack';

  @override
  String get pwH6 => 'Make your widget yours';

  @override
  String pwWelcome(String name) {
    return 'Welcome to Duosy Plus ✨ — $name has it too';
  }

  @override
  String pwOne(String name) {
    return 'One subscription for both you and $name.';
  }

  @override
  String get pwYearly => 'Yearly';

  @override
  String get pwPerYear => '/ year';

  @override
  String pwNote(String price) {
    return '$price / month · save 50%';
  }

  @override
  String get pwBest => 'Best value';

  @override
  String get pwMonthly => 'Monthly';

  @override
  String get pwPerMonth => '/ month';

  @override
  String get pwCancel => 'Cancel anytime';

  @override
  String pwHave(String name, String emoji) {
    return 'You and $name have Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Manage subscription';

  @override
  String get pwDemoTurnOff => 'Demo: turn Plus off';

  @override
  String get pwSubscribe => 'Subscribe';

  @override
  String pwPriceYear(String price) {
    return '$price/year. Cancel anytime in Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/month. Cancel anytime in Google Play.';
  }

  @override
  String get pwRestoring => 'Restoring purchases…';

  @override
  String get pwRestore => 'Restore purchases';

  @override
  String get pwOn => 'Plus is on';

  @override
  String get lkOffPin => 'Enter your PIN to turn the lock off';

  @override
  String get lkOff => 'App lock is off';

  @override
  String get lkOn => 'App lock is on';

  @override
  String get lkNow => 'Enter your PIN now';

  @override
  String get lkChanged => 'PIN changed';

  @override
  String get lkTitle => 'App lock';

  @override
  String get lkLock => 'Lock Duosy';

  @override
  String get lkAsk => 'Ask for a PIN to open it on this phone';

  @override
  String get lkFinger => 'Fingerprint or face';

  @override
  String get lkQuicker => 'Quicker than the PIN, which still works';

  @override
  String get lkChange => 'Change PIN';

  @override
  String get lkAgain => 'Ask again after leaving';

  @override
  String get lkRight => 'Right away';

  @override
  String get lkWidgets =>
      'Widgets and notifications still show on your home and lock screen. Forgot your PIN? Signing in again turns the lock off.';

  @override
  String lkTooMany(String time) {
    return 'Too many tries. Try again in $time.';
  }

  @override
  String get lkWrong => 'That’s not your PIN';

  @override
  String get lkChoose => 'Choose a PIN';

  @override
  String get lkOnce => 'Type it once more';

  @override
  String get lk4 => '4 digits you’ll remember';

  @override
  String get lkSure => 'To be sure it’s right';

  @override
  String get lkNoMatch => 'Those didn’t match. Choose a PIN again.';

  @override
  String get lkOpen => 'Open Duosy';

  @override
  String get lkLocked => 'Duosy is locked';

  @override
  String get lkEnter => 'Enter your PIN';

  @override
  String get lkForgot => 'Forgot PIN?';

  @override
  String get lkForgotYour => 'Forgot your PIN?';

  @override
  String get lkForgotBody =>
      'Sign out, then sign in again with your account. That turns the lock off, and nothing you shared is lost.';

  @override
  String lkTyped(String num, String total) {
    return '$num of $total digits typed';
  }

  @override
  String get lkUseFinger => 'Use fingerprint or face';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString seconds',
      one: 'a second',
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
  String get tallyDay1 => 'Day 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days $what',
      one: 'day $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Plant at stage $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Plant at stage $num, wilted';
  }

  @override
  String get relToCouple => 'Switch to couple?';

  @override
  String get relToFriends => 'Switch to best friends?';

  @override
  String relSwitchBody(String name) {
    return 'This changes it for both of you: colours, question packs and how the app talks about you two. $name will see the change too.';
  }

  @override
  String get relSwitch => 'Switch';

  @override
  String get relNowCouple => 'You’re a couple now 💑';

  @override
  String get relNowFriends => 'You’re best friends now 👯';

  @override
  String get relTogetherSince => 'Together since';

  @override
  String get relFriendsSince => 'Friends since';

  @override
  String get relDateSaved => 'Date saved';

  @override
  String get relAnniversary => 'Our anniversary';

  @override
  String get relFriendiversary => 'Our friendiversary';

  @override
  String get relAdded => 'Added to your countdowns 📅';

  @override
  String get relTitle => 'Relationship';

  @override
  String relYouAnd(String name) {
    return 'You & $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'together since today',
      'other': 'friends since today',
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
      other: 'together for $countString days',
      one: 'together for 1 day',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'friends for $countString days',
      one: 'friends for 1 day',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'connected $date';
  }

  @override
  String get relType => 'Relationship type';

  @override
  String get relCouple => 'Couple';

  @override
  String get relBestFriends => 'Best friends';

  @override
  String relShared(String name) {
    return 'Shared with $name. It sets the colours, the question packs and how Duosy talks about you two.';
  }

  @override
  String relIsMy(String name) {
    return '$name is my…';
  }

  @override
  String relNotPicked(String name) {
    return '$name hasn’t picked what you are to them yet.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name calls you their $label $emoji';
  }

  @override
  String get relNickname => 'Nickname';

  @override
  String get relTheirNick => 'Their nickname';

  @override
  String get relRemoveNick => 'Remove nickname';

  @override
  String get relNickRemoved => 'Nickname removed';

  @override
  String get relNickSaved => 'Nickname saved';

  @override
  String get relSaveNick => 'Save nickname';

  @override
  String get relOnlyYou =>
      'Only you see it. It replaces their name in your app and on your widget.';

  @override
  String get relAddDate => 'Add the date you got together';

  @override
  String get relRemoveDate => 'Remove date';

  @override
  String get relDateRemoved => 'Date removed';

  @override
  String get relCountAnn => 'Count down to our anniversary';

  @override
  String get relCountFr => 'Count down to our friendiversary';

  @override
  String relConnectedOn(String date) {
    return 'Connected in Duosy on $date.';
  }

  @override
  String get relConnection => 'Connection';

  @override
  String relUnpairQ(String name) {
    return 'Unpair from $name?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Your shared memories, questions, countdowns and plant are deleted after 7 days. Until then you can both still export them, or pair again with each other to keep everything. $name will be notified.';
  }

  @override
  String get relUnpair => 'Unpair';

  @override
  String relUnpairFrom(String name) {
    return 'Unpair from $name';
  }

  @override
  String get relUnpairWhat =>
      'Deletes your shared memories, questions, countdowns and plant';

  @override
  String get ppProfile => 'Profile';

  @override
  String get ppNot => 'Not connected';

  @override
  String get ppNotBody => 'Connect with your person to see their profile.';

  @override
  String get ppPhoto => 'Profile photo';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Your $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'Calls you their $label';
  }

  @override
  String get ppCoupleChip => '💞 Couple';

  @override
  String get ppFriendsChip => '✨ Best friends';

  @override
  String get ppMessage => 'Message';

  @override
  String get ppCall => 'Call';

  @override
  String get ppSnap => 'Send a snap';

  @override
  String get ppLove => 'Send love';

  @override
  String ppHow(String name) {
    return 'How $name is';
  }

  @override
  String get ppNoMood => 'No mood today';

  @override
  String get ppNotSet => 'Hasn’t set one yet';

  @override
  String ppSet(String when) {
    return 'Set $when';
  }

  @override
  String get ppYouTwo => 'You two';

  @override
  String ppSince(String date) {
    return 'Since $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return '$num day streak · best $num2';
  }

  @override
  String ppStreakYet(String num) {
    return '$num day streak · your best yet';
  }

  @override
  String ppLast(String date) {
    return 'Last together $date';
  }

  @override
  String get ppNick => 'Nickname & what you call each other';

  @override
  String get ppInSettings => 'In relationship settings';

  @override
  String get ppSameTime => 'Same time as you';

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
    return '$span ahead of you';
  }

  @override
  String ppBehind(String span) {
    return '$span behind you';
  }

  @override
  String ppIts(String time) {
    return 'It’s $time there';
  }

  @override
  String ppStatus(String when) {
    return 'Status · $when';
  }

  @override
  String mdSee(String name) {
    return '$name can see it now';
  }

  @override
  String get mdTitle => 'Mood & status';

  @override
  String mdTheirs(String name, String mood) {
    return '$name’s mood: $mood';
  }

  @override
  String get mdHow => 'How are you feeling?';

  @override
  String get mdStatus => 'Status';

  @override
  String get mdUpTo => 'What are you up to?';

  @override
  String get commonClear => 'Clear';

  @override
  String mdShare(String name) {
    return 'Share with $name';
  }

  @override
  String get alWhen => 'When did you last see each other?';

  @override
  String alSaved(String emoji) {
    return 'Saved $emoji';
  }

  @override
  String alTell(String name) {
    return 'Tell Duosy when you last saw $name and the widget counts the time for you.';
  }

  @override
  String alLast(String when) {
    return 'Last met $when';
  }

  @override
  String alNow(String emoji) {
    return 'We’re together right now $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Enjoy every minute $emoji';
  }

  @override
  String get alPick => 'Pick when we last met';

  @override
  String get alShows => 'What it shows';

  @override
  String get alS1 =>
      'A different memory photo every day, from what you two saved';

  @override
  String alS2(String name) {
    return 'A sweet line of the day, or $name’s latest one-tap message';
  }

  @override
  String get alS3 => 'How long since you last saw each other';

  @override
  String get wdAdd => 'Add to home screen';

  @override
  String get alPath =>
      'Long-press your home screen → Widgets → Duosy → Always with me';

  @override
  String alChip(String emoji) {
    return '$emoji Always with me';
  }

  @override
  String get asNever => 'When did you last meet?';

  @override
  String asNow(String emoji) {
    return 'Together right now $emoji';
  }

  @override
  String asHours(String num) {
    return 'Saw each other $num h ago';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days since we met',
      one: '1 day since we met',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title is on your home screen $emoji';
  }

  @override
  String get wdTheme => 'Theme';

  @override
  String wdUnlock(String name) {
    return 'Unlock $name with Plus';
  }

  @override
  String get wdAd => 'Watch an ad to try it for 24 h';

  @override
  String wdTrying(String name, String emoji) {
    return 'Trying $name for 24 hours $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Use $name on my widgets';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Your widgets are $name now $emoji';
  }

  @override
  String get wdHelp => 'Widget help';

  @override
  String wdOnYour(String name) {
    return '$name, on your home screen';
  }

  @override
  String get wdTapSizes => 'Tap a widget to see its sizes, or + to add it';

  @override
  String get wdLatest => 'Latest photo';

  @override
  String get wdLove => 'Love photo';

  @override
  String wdLatestBody(String name) {
    return '$name’s latest photo, note or doodle';
  }

  @override
  String get wdCountdown => 'Countdown';

  @override
  String get wdCountBody => 'Days until you’re together';

  @override
  String get wdStreakPlant => 'Streak plant';

  @override
  String get wdLovePlant => 'Love plant';

  @override
  String get wdPlantBody => 'Your shared plant and streak';

  @override
  String get wdAlwaysBody => 'A memory, a sweet line, time apart';

  @override
  String get wdAdded => 'Added';

  @override
  String wdSizes(String num) {
    return '$num sizes';
  }

  @override
  String wdIsAdded(String title) {
    return '$title is added';
  }

  @override
  String wdAddNamed(String title) {
    return 'Add $title';
  }

  @override
  String wdWaiting(String name) {
    return 'Waiting for $name’s first photo';
  }

  @override
  String get wdAddDate => 'Add a date';

  @override
  String get wdToday => 'Today!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days to $title',
      one: 'day to $title',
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
      other: 'days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Day 1';

  @override
  String get wdThinking => 'Thinking of you 💭';

  @override
  String get wdNextUp => '🎉 Next up';

  @override
  String get wdNextDate => '💕 Next date';

  @override
  String get wdOurStreak => '🌱 Our streak plant';

  @override
  String get wdOurLove => '🌱 Our love plant';

  @override
  String get wdStartStreak => 'Start your streak today 🌱';

  @override
  String get wdNeeds => 'Needs some love 💧';

  @override
  String get wdAtSize => 'Added at this size. Long-press it there to resize.';

  @override
  String wdAddedSize(String size) {
    return 'Added $size. Long-press it and drag its edges.';
  }

  @override
  String get wdAnother => 'Add another one';

  @override
  String get wdHow => 'How to add it';

  @override
  String wdDrop(String title) {
    return '“$title” in place';
  }

  @override
  String get wdSetMet => 'Set when you last met';

  @override
  String get ugTime => 'Time for an update';

  @override
  String get ugBody =>
      'This version of Duosy is too old to keep in step with your partner. Update to carry on — everything you’ve shared is safe.';

  @override
  String get ugUpdate => 'Update Duosy';

  @override
  String get uiLoading => 'Loading';

  @override
  String get uiOffline =>
      'No internet · What you send goes out once you’re back';

  @override
  String get uiOnline => 'Back online';

  @override
  String get uiHide => 'Hide this';

  @override
  String get uiNotNow => 'Not now';

  @override
  String uiOf(String num, String total) {
    return '$num of $total done';
  }

  @override
  String get wdOnHomeShort => 'On your home screen';

  @override
  String get appTagline => 'An app for couples & besties';

  @override
  String get ntPerson => 'Your person';

  @override
  String ntCallWith(String name) {
    return 'Call with $name';
  }

  @override
  String get ntMissedCall => 'Missed call';

  @override
  String get ntCallBack => 'Call back';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString new messages',
      one: '1 new message',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Secret admirer 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name sent you a note',
      'doodle': '$name sent you a doodle',
      'location': '$name sent you where they are',
      'other': '$name sent you a photo',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'A secret admirer sent you a note 🕵️',
      'doodle': 'A secret admirer sent you a doodle 🕵️',
      'location': 'A secret admirer sent you where they are 🕵️',
      'other': 'A secret admirer sent you a photo 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'It’s on your home screen now';

  @override
  String get ntTapOneBack => 'Tap to send one back';

  @override
  String get ntTapBack => 'Tap back to let them know.';

  @override
  String get ntRevealed => 'Answers revealed! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'See what $name said to “$question”';
  }

  @override
  String get ntMissRevealed => 'Miss-o-meter revealed 🥺';

  @override
  String ntMissHow(String name) {
    return 'How much do you miss $name?';
  }

  @override
  String get ntMissWho => 'See who misses who more';

  @override
  String ntMissAnswered(String name) {
    return '$name already answered. Answer to see theirs 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'A new reason from $name $emoji';
  }

  @override
  String get ntReasonReady => 'Today’s reason is ready. Tap to read it.';

  @override
  String ntLetter(String name, String emoji) {
    return 'A letter from $name just opened $emoji';
  }

  @override
  String get ntRead => 'Tap to read it';

  @override
  String ntSurprise(String name) {
    return '$name sent you a surprise 🎁';
  }

  @override
  String get ntUnwrap => 'Tap to unwrap it';

  @override
  String ntGoodnight(String name) {
    return '$name said goodnight 🌙';
  }

  @override
  String get ntSweet => 'Sweet dreams, you two 💫';

  @override
  String get ntSayBack => 'Say goodnight back';

  @override
  String ntGuessed(String name) {
    return '$name finished guessing 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name sent you a game — your turn!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name finished — your turn!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'They got $num/$total. See results';
  }

  @override
  String get ntGameHow => 'How well do you know them?';

  @override
  String ntBegan(String time) {
    return 'This began at $time';
  }

  @override
  String get ntOnline => 'Online';

  @override
  String get ntInPerson => 'In person';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'It’s time to hang out!',
      'romantic': 'It’s time for your date!',
      'meetup': 'It’s time to meet up!',
      'trip': 'It’s time for your trip!',
      'call': 'It’s time for your call!',
      'birthday': 'It’s a birthday today!',
      'anniversary': 'It’s your anniversary!',
      'other': 'It’s time!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'You’re hanging out today!',
      'romantic': 'Your date is today!',
      'meetup': 'You’re meeting up today!',
      'trip': 'Your trip starts today!',
      'call': 'Your call is today!',
      'birthday': 'It’s a birthday today!',
      'anniversary': 'It’s your anniversary!',
      'other': 'It’s today!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get adSponsored => 'Sponsored';

  @override
  String adRewardCountdown(String seconds) {
    return 'Test ad — your reward unlocks in $seconds s';
  }

  @override
  String get adSkipNoReward => 'Skip (no reward)';

  @override
  String get pwDemoNoCharge => 'Demo mode: no real charge.';

  @override
  String get pwDemoNothingRestore => 'Nothing to restore in demo mode';

  @override
  String get widgetHelpSamsungBattery =>
      'Settings → Apps → Duosy → Battery → Unrestricted';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Settings → Apps → Manage apps → Duosy → Autostart: On';

  @override
  String get widgetHelpXiaomiBattery => 'Battery saver → No restrictions';

  @override
  String get widgetHelpOppoBattery =>
      'Settings → Battery → Duosy → Allow background activity';

  @override
  String get widgetHelpOppoAutostart =>
      'Settings → Apps → Duosy → Auto launch: On';

  @override
  String get widgetHelpVivoBattery =>
      'Settings → Battery → Background power consumption → Duosy: Allow';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → App manager → Autostart → Duosy: On';

  @override
  String get widgetHelpPixelBattery =>
      'Settings → Apps → Duosy → App battery usage → Unrestricted';

  @override
  String get startupTitle => 'Let’s try that again';

  @override
  String get startupErrorBody =>
      'Duosy couldn’t finish starting. Please try again.';

  @override
  String get startupTimeoutBody =>
      'Duosy is taking longer than expected to start. Please try again.';

  @override
  String get diagTitle => 'Widget status';

  @override
  String get diagIntro => 'Check what may delay your home-screen widgets.';

  @override
  String get diagLastUpdate => 'Last widget data update';

  @override
  String get diagNever => 'No update recorded yet';

  @override
  String get diagSyncHint =>
      'Saved on this phone; the home screen may refresh later.';

  @override
  String get diagPending => 'Pending sends';

  @override
  String get diagQueueHint =>
      'Saved sends wait for internet. Retry failed chat messages in Chat.';

  @override
  String get diagNotifications => 'Notification permission';

  @override
  String get diagAllowed => 'Allowed';

  @override
  String get diagBlocked => 'Blocked';

  @override
  String get diagUnknown => 'Couldn’t check';

  @override
  String get diagBattery => 'Background activity';

  @override
  String get diagBatteryRestricted => 'Background use restricted';

  @override
  String get diagBatterySaver => 'Battery saver is on';

  @override
  String get diagBatteryExempt => 'Battery optimization excluded';

  @override
  String get diagBatteryOptimized => 'Battery optimization active';

  @override
  String get diagBatteryHint =>
      'Phone-specific battery or autostart settings may still delay updates.';

  @override
  String get diagRefresh => 'Check again';

  @override
  String get diagChecking => 'Checking…';

  @override
  String get diagSettingsFailed =>
      'Couldn’t open settings. Try the phone-specific help.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending waiting · $failed failed';
  }

  @override
  String get metricsTitle => 'Usage & performance';

  @override
  String get metricsBody =>
      'Optional Firebase measurement of pairing, widget setup and speed. Uses an app-instance ID, never your messages, photos, name or invite code. Off by default; change this anytime.';

  @override
  String get metricsSaveFailed =>
      'Couldn’t save your choice. Please try again.';

  @override
  String get previewTitle => 'Notification previews';

  @override
  String get previewHint =>
      'For this phone, on the lock screen and when unlocked. Private modes hide photos and chat heads. Android may hide more. Widgets and alarm screens are separate.';

  @override
  String get previewFull => 'Full content';

  @override
  String get previewFullHint => 'Show the sender, message text and photos.';

  @override
  String get previewName => 'Name only';

  @override
  String get previewNameHint =>
      'Show the sender’s name with a generic message. If no sender is known, show Duosy.';

  @override
  String get previewGeneric => 'Generic message';

  @override
  String get previewGenericHint =>
      'Show Duosy and a generic message, without a name, private text or photo.';

  @override
  String get previewSaving => 'Saving…';

  @override
  String get previewSaveFailed =>
      'Couldn’t save. Connect to the internet and try again.';

  @override
  String get ntPrivatePreview => 'Open Duosy to see your notification.';

  @override
  String get libraryTitle => 'Search chat';

  @override
  String get libraryRefresh => 'Refresh';

  @override
  String get librarySearch => 'Search messages and captions';

  @override
  String get libraryAll => 'All';

  @override
  String get libraryStarred => 'Starred';

  @override
  String get libraryText => 'Text';

  @override
  String get libraryPhotos => 'Photos';

  @override
  String get libraryVoice => 'Voice';

  @override
  String get libraryPrivateHint =>
      'Stars sync privately to your account. They do not keep disappearing messages.';

  @override
  String get libraryHint =>
      'Search runs on this device. Load older messages to search further back.';

  @override
  String get libraryError => 'Could not load messages. Please refresh.';

  @override
  String get libraryStarEmpty => 'No available starred messages.';

  @override
  String get libraryEmpty => 'No matching messages in loaded history.';

  @override
  String get libraryOffline =>
      'Showing cached history. Connect and refresh for current results.';

  @override
  String get libraryStop => 'Stop';

  @override
  String get libraryOlder => 'Search older messages';

  @override
  String get librarySearching => 'Searching older messages…';

  @override
  String get libraryUnstar => 'Remove star';

  @override
  String get libraryStar => 'Star privately';

  @override
  String get libraryStarFailed => 'Could not update star. Please try again.';

  @override
  String get libraryUnavailable =>
      'This message or chat is no longer available.';
}
