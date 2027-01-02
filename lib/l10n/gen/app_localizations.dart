import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navTogether.
  ///
  /// In en, this message translates to:
  /// **'Together'**
  String get navTogether;

  /// No description provided for @navSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get navSend;

  /// No description provided for @navSendHint.
  ///
  /// In en, this message translates to:
  /// **'Send to their widget'**
  String get navSendHint;

  /// No description provided for @navMemories.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get navMemories;

  /// No description provided for @navMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get navMe;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get commonSomethingWrong;

  /// No description provided for @commonOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get commonOn;

  /// No description provided for @commonDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String commonDays(int count);

  /// No description provided for @unknownPartner.
  ///
  /// In en, this message translates to:
  /// **'your person'**
  String get unknownPartner;

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'{what, select, letter{Discard this letter?} surprise{Discard this surprise?} changes{Discard your changes?} question{Discard this question?} other{Discard this?}}'**
  String discardTitle(String what);

  /// No description provided for @discardBody.
  ///
  /// In en, this message translates to:
  /// **'What you’ve written here will be lost.'**
  String get discardBody;

  /// No description provided for @discardOk.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardOk;

  /// No description provided for @relationLabel.
  ///
  /// In en, this message translates to:
  /// **'{id, select, girlfriend{Girlfriend} boyfriend{Boyfriend} partner{Partner} wife{Wife} husband{Husband} fiance{Fiancé(e)} best_friend{Best friend} bff{BFF} bestie{Bestie} sibling{Sibling} other{Partner}}'**
  String relationLabel(String id);

  /// No description provided for @meNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get meNotConnected;

  /// No description provided for @meIsYour.
  ///
  /// In en, this message translates to:
  /// **'{name} is your {label}'**
  String meIsYour(String name, String label);

  /// No description provided for @meCoupleWith.
  ///
  /// In en, this message translates to:
  /// **'Couple with {name}'**
  String meCoupleWith(String name);

  /// No description provided for @meFriendsWith.
  ///
  /// In en, this message translates to:
  /// **'Best friends with {name}'**
  String meFriendsWith(String name);

  /// No description provided for @meSinceToday.
  ///
  /// In en, this message translates to:
  /// **'since today'**
  String get meSinceToday;

  /// No description provided for @meSinceDate.
  ///
  /// In en, this message translates to:
  /// **'since {date}'**
  String meSinceDate(String date);

  /// No description provided for @meSetMood.
  ///
  /// In en, this message translates to:
  /// **'Set your mood'**
  String get meSetMood;

  /// No description provided for @meAddStatus.
  ///
  /// In en, this message translates to:
  /// **'Add a status for {name}'**
  String meAddStatus(String name);

  /// No description provided for @meWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get meWidgets;

  /// No description provided for @meWidgetsThemes.
  ///
  /// In en, this message translates to:
  /// **'My widgets & themes'**
  String get meWidgetsThemes;

  /// No description provided for @widgetHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Widget not updating?'**
  String get widgetHelpTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @mePartnerProfile.
  ///
  /// In en, this message translates to:
  /// **'{name}’s profile'**
  String mePartnerProfile(String name);

  /// No description provided for @settingsRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get settingsRelationship;

  /// No description provided for @meInsights.
  ///
  /// In en, this message translates to:
  /// **'Our insights'**
  String get meInsights;

  /// No description provided for @meNotificationsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Notifications & appearance'**
  String get meNotificationsAppearance;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & data'**
  String get privacyTitle;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & feedback'**
  String get helpTitle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @meDemoMode.
  ///
  /// In en, this message translates to:
  /// **'demo mode (on-device)'**
  String get meDemoMode;

  /// No description provided for @meEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get meEditProfile;

  /// No description provided for @mePlusActive.
  ///
  /// In en, this message translates to:
  /// **'Duosy Plus is active'**
  String get mePlusActive;

  /// No description provided for @mePlusGet.
  ///
  /// In en, this message translates to:
  /// **'Get Duosy Plus'**
  String get mePlusGet;

  /// No description provided for @mePlusShared.
  ///
  /// In en, this message translates to:
  /// **'Shared with {name}'**
  String mePlusShared(String name);

  /// No description provided for @mePlusPitch.
  ///
  /// In en, this message translates to:
  /// **'Unlimited sends, all packs, every memory — for both of you'**
  String get mePlusPitch;

  /// No description provided for @settingsRelationshipRow.
  ///
  /// In en, this message translates to:
  /// **'Relationship type, labels & anniversary'**
  String get settingsRelationshipRow;

  /// No description provided for @settingsCouple.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get settingsCouple;

  /// No description provided for @settingsBestFriends.
  ///
  /// In en, this message translates to:
  /// **'Best friends'**
  String get settingsBestFriends;

  /// No description provided for @settingsNicknameFriends.
  ///
  /// In en, this message translates to:
  /// **'Nickname, friends since'**
  String get settingsNicknameFriends;

  /// No description provided for @settingsNicknameCouple.
  ///
  /// In en, this message translates to:
  /// **'Nickname, together since'**
  String get settingsNicknameCouple;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsTaps.
  ///
  /// In en, this message translates to:
  /// **'Thinking-of-you taps'**
  String get settingsTaps;

  /// No description provided for @settingsDailyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Daily question'**
  String get settingsDailyQuestion;

  /// No description provided for @settingsChat.
  ///
  /// In en, this message translates to:
  /// **'Chat & goodnights'**
  String get settingsChat;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Plant & calendar reminders'**
  String get settingsReminders;

  /// No description provided for @settingsPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos, notes & doodles'**
  String get settingsPhotos;

  /// No description provided for @settingsPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Always delivered to your widget. Change the sound in Android settings.'**
  String get settingsPhotosHint;

  /// No description provided for @settingsAlwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get settingsAlwaysOn;

  /// No description provided for @settingsQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get settingsQuietHours;

  /// No description provided for @settingsQuietOn.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to} · widget still updates silently'**
  String settingsQuietOn(String from, String to);

  /// No description provided for @settingsQuietOff.
  ///
  /// In en, this message translates to:
  /// **'Pause notifications at night'**
  String get settingsQuietOff;

  /// No description provided for @settingsFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get settingsFrom;

  /// No description provided for @settingsTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get settingsTo;

  /// No description provided for @settingsQuietStartSame.
  ///
  /// In en, this message translates to:
  /// **'Pick a start different from the end'**
  String get settingsQuietStartSame;

  /// No description provided for @settingsQuietEndSame.
  ///
  /// In en, this message translates to:
  /// **'Pick an end different from the start'**
  String get settingsQuietEndSame;

  /// No description provided for @settingsAllowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get settingsAllowNotifications;

  /// No description provided for @settingsAndroidPermission.
  ///
  /// In en, this message translates to:
  /// **'Android permission'**
  String get settingsAndroidPermission;

  /// No description provided for @settingsNotificationsOn.
  ///
  /// In en, this message translates to:
  /// **'Notifications are on'**
  String get settingsNotificationsOn;

  /// No description provided for @settingsNotificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off. You can turn them on here any time.'**
  String get settingsNotificationsOff;

  /// No description provided for @settingsTurnOnAllow.
  ///
  /// In en, this message translates to:
  /// **'Turn on “Allow notifications” for Duosy'**
  String get settingsTurnOnAllow;

  /// No description provided for @settingsEnableInAndroid.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications in Android settings'**
  String get settingsEnableInAndroid;

  /// No description provided for @settingsCallPopup.
  ///
  /// In en, this message translates to:
  /// **'Incoming call pop-up'**
  String get settingsCallPopup;

  /// No description provided for @settingsCallPopupHint.
  ///
  /// In en, this message translates to:
  /// **'Let calls show on top of the screen'**
  String get settingsCallPopupHint;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageSheetHint.
  ///
  /// In en, this message translates to:
  /// **'For Duosy on this phone. Your person keeps their own language.'**
  String get settingsLanguageSheetHint;

  /// No description provided for @settingsLanguagePhone.
  ///
  /// In en, this message translates to:
  /// **'Same as phone'**
  String get settingsLanguagePhone;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size follows your Android font size setting.'**
  String get settingsTextSize;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutBody.
  ///
  /// In en, this message translates to:
  /// **'Your widgets will show “Open Duosy to connect” until you sign in again.'**
  String get signOutBody;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteTitle;

  /// No description provided for @deleteBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your profile, everything you sent and your pairing. This cannot be undone.'**
  String get deleteBody;

  /// No description provided for @deleteOk.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteOk;

  /// No description provided for @deleteProgress.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account… This can take a few minutes.'**
  String get deleteProgress;

  /// No description provided for @exportBusy.
  ///
  /// In en, this message translates to:
  /// **'Your export is still being made. It opens when it’s ready.'**
  String get exportBusy;

  /// No description provided for @exportStarted.
  ///
  /// In en, this message translates to:
  /// **'Making your export… This can take a few minutes. It opens when it’s ready.'**
  String get exportStarted;

  /// No description provided for @exportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export yet'**
  String get exportEmpty;

  /// No description provided for @exportShareText.
  ///
  /// In en, this message translates to:
  /// **'Duosy memories export'**
  String get exportShareText;

  /// No description provided for @privacyOnPhone.
  ///
  /// In en, this message translates to:
  /// **'On this phone'**
  String get privacyOnPhone;

  /// No description provided for @privacyAppLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get privacyAppLock;

  /// No description provided for @privacyAppLockHint.
  ///
  /// In en, this message translates to:
  /// **'Ask for a PIN to open Duosy'**
  String get privacyAppLockHint;

  /// No description provided for @privacyYourMemories.
  ///
  /// In en, this message translates to:
  /// **'Your memories'**
  String get privacyYourMemories;

  /// No description provided for @privacyExport.
  ///
  /// In en, this message translates to:
  /// **'Export our memories'**
  String get privacyExport;

  /// No description provided for @privacyExportHint.
  ///
  /// In en, this message translates to:
  /// **'Photos + a JSON file'**
  String get privacyExportHint;

  /// No description provided for @privacyUnpair.
  ///
  /// In en, this message translates to:
  /// **'Unpair from {name}'**
  String privacyUnpair(String name);

  /// No description provided for @privacyUnpairHint.
  ///
  /// In en, this message translates to:
  /// **'Shared memories are deleted after 7 days'**
  String get privacyUnpairHint;

  /// No description provided for @privacyUnpairTitle.
  ///
  /// In en, this message translates to:
  /// **'Unpair from {name}?'**
  String privacyUnpairTitle(String name);

  /// No description provided for @privacyUnpairBody.
  ///
  /// In en, this message translates to:
  /// **'Your shared memories, questions, countdowns and plant are deleted after 7 days. Until then you can both still export them, or pair again with each other to keep everything. {name} will be notified.'**
  String privacyUnpairBody(String name);

  /// No description provided for @privacyUnpairOk.
  ///
  /// In en, this message translates to:
  /// **'Unpair'**
  String get privacyUnpairOk;

  /// No description provided for @privacyAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get privacyAccount;

  /// No description provided for @privacyDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get privacyDelete;

  /// No description provided for @privacyDeleteHint.
  ///
  /// In en, this message translates to:
  /// **'Permanently, with everything you sent'**
  String get privacyDeleteHint;

  /// No description provided for @privacyLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get privacyLegal;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @privacyTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get privacyTerms;

  /// No description provided for @privacyByDesign.
  ///
  /// In en, this message translates to:
  /// **'Private by design'**
  String get privacyByDesign;

  /// No description provided for @privacyPromise.
  ///
  /// In en, this message translates to:
  /// **'No public profiles, no search, no strangers. Only you and {name} can see what you share. Photo location data is removed. Data is encrypted in transit and at rest (not end-to-end).'**
  String privacyPromise(String name);

  /// No description provided for @privacyNoStrangers.
  ///
  /// In en, this message translates to:
  /// **'No strangers'**
  String get privacyNoStrangers;

  /// No description provided for @privacyNoLocation.
  ///
  /// In en, this message translates to:
  /// **'No photo location'**
  String get privacyNoLocation;

  /// No description provided for @privacyEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Encrypted'**
  String get privacyEncrypted;

  /// No description provided for @helpCommon.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get helpCommon;

  /// No description provided for @helpFastQ.
  ///
  /// In en, this message translates to:
  /// **'How fast do photos arrive?'**
  String get helpFastQ;

  /// No description provided for @helpFastA.
  ///
  /// In en, this message translates to:
  /// **'Usually within a few seconds. Some phones delay background work to save battery — see “Widget not updating?”.'**
  String get helpFastA;

  /// No description provided for @helpPlusQ.
  ///
  /// In en, this message translates to:
  /// **'Is Duosy Plus shared?'**
  String get helpPlusQ;

  /// No description provided for @helpPlusA.
  ///
  /// In en, this message translates to:
  /// **'Yes. One subscription covers both of you. If you unpair, Plus stays with whoever bought it.'**
  String get helpPlusA;

  /// No description provided for @helpConnectQ.
  ///
  /// In en, this message translates to:
  /// **'How do we connect?'**
  String get helpConnectQ;

  /// No description provided for @helpConnectA.
  ///
  /// In en, this message translates to:
  /// **'One of you taps “Invite your person” and sends the 6-character code (or link). The other taps “I have a code” and enters it. You’re connected as soon as the code is accepted, as a couple or as best friends, whichever the inviter chose. You can change the relationship type later in Settings → Relationship.'**
  String get helpConnectA;

  /// No description provided for @helpStreakQ.
  ///
  /// In en, this message translates to:
  /// **'What counts for the streak?'**
  String get helpStreakQ;

  /// No description provided for @helpStreakA.
  ///
  /// In en, this message translates to:
  /// **'Sending something, a heart tap, or answering the daily question. A day counts when you both do something.'**
  String get helpStreakA;

  /// No description provided for @helpChangeQ.
  ///
  /// In en, this message translates to:
  /// **'Can I change my person?'**
  String get helpChangeQ;

  /// No description provided for @helpChangeA.
  ///
  /// In en, this message translates to:
  /// **'Unpair in Privacy & data, then invite someone new.'**
  String get helpChangeA;

  /// No description provided for @helpTouch.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get helpTouch;

  /// No description provided for @helpReport.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get helpReport;

  /// No description provided for @helpReportHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what went wrong'**
  String get helpReportHint;

  /// No description provided for @helpRate.
  ///
  /// In en, this message translates to:
  /// **'Rate Duosy'**
  String get helpRate;

  /// No description provided for @helpRateHint.
  ///
  /// In en, this message translates to:
  /// **'It really helps us grow'**
  String get helpRateHint;

  /// No description provided for @helpHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'How can we help?'**
  String get helpHeroTitle;

  /// No description provided for @helpHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Quick answers below, or write to us. We read every message.'**
  String get helpHeroBody;

  /// No description provided for @widgetHelpRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh my widgets now'**
  String get widgetHelpRefresh;

  /// No description provided for @widgetHelpRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Widgets refreshed'**
  String get widgetHelpRefreshed;

  /// No description provided for @widgetHelpStuck.
  ///
  /// In en, this message translates to:
  /// **'Still stuck? Remove the widget and add it again, or restart your phone. Opening Duosy always refreshes the widget.'**
  String get widgetHelpStuck;

  /// No description provided for @widgetHelpNote.
  ///
  /// In en, this message translates to:
  /// **'Some phones pause apps in the background to save battery, which can delay your widget. These steps fix it on most devices:'**
  String get widgetHelpNote;

  /// No description provided for @chatHeads.
  ///
  /// In en, this message translates to:
  /// **'Chat heads'**
  String get chatHeads;

  /// No description provided for @chatHeadsOff.
  ///
  /// In en, this message translates to:
  /// **'Messages float over other apps, like Messenger'**
  String get chatHeadsOff;

  /// No description provided for @chatHeadsOn.
  ///
  /// In en, this message translates to:
  /// **'Messages float over other apps · tap to chat'**
  String get chatHeadsOn;

  /// No description provided for @chatHeadsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Bubbles are off for Duosy · tap “Allow”'**
  String get chatHeadsBlocked;

  /// No description provided for @chatHeadsAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get chatHeadsAllow;

  /// No description provided for @bubbleNotPaired.
  ///
  /// In en, this message translates to:
  /// **'Open Duosy to connect with your person first 💞'**
  String get bubbleNotPaired;

  /// No description provided for @widgetHelpSamsungSleeping.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Background usage limits → remove Duosy from “Sleeping apps”'**
  String get widgetHelpSamsungSleeping;

  /// No description provided for @widgetHelpXiaomiLock.
  ///
  /// In en, this message translates to:
  /// **'In Recents, long-press Duosy → lock it'**
  String get widgetHelpXiaomiLock;

  /// No description provided for @widgetHelpHuaweiManual.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → App launch → Duosy → Manage manually, enable all three'**
  String get widgetHelpHuaweiManual;

  /// No description provided for @widgetHelpPixel.
  ///
  /// In en, this message translates to:
  /// **'Google Pixel & others'**
  String get widgetHelpPixel;

  /// No description provided for @homeFindWidgets.
  ///
  /// In en, this message translates to:
  /// **'You’ll find widgets in the Me tab'**
  String get homeFindWidgets;

  /// No description provided for @homeLatestFrom.
  ///
  /// In en, this message translates to:
  /// **'Latest from {name}'**
  String homeLatestFrom(String name);

  /// No description provided for @homeQueued.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting to send · they’ll go out when you’re back online'**
  String homeQueued(int count);

  /// No description provided for @homeFailedOne.
  ///
  /// In en, this message translates to:
  /// **'{what, select, photo{Your photo couldn’t be sent} note{Your note couldn’t be sent} doodle{Your doodle couldn’t be sent} voice_message{Your voice message couldn’t be sent} heart_tap{Your heart tap couldn’t be sent} letter{Your letter couldn’t be sent} surprise{Your surprise couldn’t be sent} answer{Your answer couldn’t be sent} snap{Your snap couldn’t be sent} tap{Your tap couldn’t be sent} other{Your message couldn’t be sent}}'**
  String homeFailedOne(String what);

  /// No description provided for @homeFailedMany.
  ///
  /// In en, this message translates to:
  /// **'{count} sends couldn’t go out'**
  String homeFailedMany(int count);

  /// No description provided for @homeMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeMorning;

  /// No description provided for @homeHey.
  ///
  /// In en, this message translates to:
  /// **'Hey'**
  String get homeHey;

  /// No description provided for @homeEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeEvening;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String homeGreeting(String greeting, String name);

  /// No description provided for @homeFeels.
  ///
  /// In en, this message translates to:
  /// **'{name} feels {mood}'**
  String homeFeels(String name, String mood);

  /// No description provided for @homeReady.
  ///
  /// In en, this message translates to:
  /// **'Ready for a good day with {name}?'**
  String homeReady(String name);

  /// No description provided for @moodLabel.
  ///
  /// In en, this message translates to:
  /// **'{mood, select, Happy{Happy} Loved{Loved} Sleepy{Sleepy} Sick{Sick} Stressed{Stressed} Excited{Excited} Sad{Sad} Busy{Busy} Calm{Calm} Hungry{Hungry} Cold{Cold} Tired{Tired} other{Happy}}'**
  String moodLabel(String mood);

  /// No description provided for @homeStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get homeStreak;

  /// No description provided for @homeDayUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String homeDayUnit(int count);

  /// No description provided for @homePlant.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get homePlant;

  /// No description provided for @homePlantWilted.
  ///
  /// In en, this message translates to:
  /// **'needs love'**
  String get homePlantWilted;

  /// No description provided for @homePlantOf.
  ///
  /// In en, this message translates to:
  /// **'of 8 grown'**
  String get homePlantOf;

  /// No description provided for @homeCountdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get homeCountdown;

  /// No description provided for @homeNextUp.
  ///
  /// In en, this message translates to:
  /// **'Next up'**
  String get homeNextUp;

  /// No description provided for @homeNextDate.
  ///
  /// In en, this message translates to:
  /// **'Next date'**
  String get homeNextDate;

  /// No description provided for @homeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// No description provided for @homeAddOne.
  ///
  /// In en, this message translates to:
  /// **'add one'**
  String get homeAddOne;

  /// No description provided for @homeDaysLeftUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day left} other{days left}}'**
  String homeDaysLeftUnit(int count);

  /// No description provided for @homeYouAnd.
  ///
  /// In en, this message translates to:
  /// **'You & {name}'**
  String homeYouAnd(String name);

  /// No description provided for @homeSendPhoto.
  ///
  /// In en, this message translates to:
  /// **'Send a photo'**
  String get homeSendPhoto;

  /// No description provided for @homeSendPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Land on {name}’s home screen'**
  String homeSendPhotoHint(String name);

  /// No description provided for @homeAnswerToday.
  ///
  /// In en, this message translates to:
  /// **'Answer today’s question'**
  String get homeAnswerToday;

  /// No description provided for @homeNewQuestion.
  ///
  /// In en, this message translates to:
  /// **'A new one every morning'**
  String get homeNewQuestion;

  /// No description provided for @homeSendTap.
  ///
  /// In en, this message translates to:
  /// **'Send a heart tap'**
  String get homeSendTap;

  /// No description provided for @homeSendTapHint.
  ///
  /// In en, this message translates to:
  /// **'A soft buzz that says “thinking of you”'**
  String get homeSendTapHint;

  /// No description provided for @homeWillFeel.
  ///
  /// In en, this message translates to:
  /// **'{name} will feel that {emoji}'**
  String homeWillFeel(String name, String emoji);

  /// No description provided for @homeProgress.
  ///
  /// In en, this message translates to:
  /// **'Today’s progress'**
  String get homeProgress;

  /// No description provided for @homeAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done 🎉'**
  String get homeAllDone;

  /// No description provided for @homeLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String homeLeft(int count);

  /// No description provided for @homeNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {title}'**
  String homeNext(String title);

  /// No description provided for @homeRituals.
  ///
  /// In en, this message translates to:
  /// **'Today’s rituals'**
  String get homeRituals;

  /// No description provided for @homeWidgetNudge.
  ///
  /// In en, this message translates to:
  /// **'Add the Duosy widget to your home screen so you never miss a thing'**
  String get homeWidgetNudge;

  /// No description provided for @homeWaitingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}’s first photo'**
  String homeWaitingPhoto(String name);

  /// No description provided for @homeSendFirst.
  ///
  /// In en, this message translates to:
  /// **'Why not send one first?'**
  String get homeSendFirst;

  /// No description provided for @homeSecret.
  ///
  /// In en, this message translates to:
  /// **'Secret admirer'**
  String get homeSecret;

  /// No description provided for @homeLatestSpoken.
  ///
  /// In en, this message translates to:
  /// **'Latest from {name}. {caption}. Open to reply'**
  String homeLatestSpoken(String name, String caption);

  /// No description provided for @homeReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get homeReply;

  /// No description provided for @homeTapSent.
  ///
  /// In en, this message translates to:
  /// **'Sent “{label}” {emoji}'**
  String homeTapSent(String label, String emoji);

  /// No description provided for @homeHeartTap.
  ///
  /// In en, this message translates to:
  /// **'Heart tap'**
  String get homeHeartTap;

  /// No description provided for @homeLoveTap.
  ///
  /// In en, this message translates to:
  /// **'Love tap'**
  String get homeLoveTap;

  /// No description provided for @homeThinkingOf.
  ///
  /// In en, this message translates to:
  /// **'Thinking of {name}?'**
  String homeThinkingOf(String name);

  /// No description provided for @homeTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart, or send a little message'**
  String get homeTapHint;

  /// No description provided for @homeTapSpoken.
  ///
  /// In en, this message translates to:
  /// **'Send a thinking-of-you tap to {name}'**
  String homeTapSpoken(String name);

  /// No description provided for @tapLabel.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, heart{Heart} thinking{Thinking of you} miss{Miss you} hug{Hug} kiss{Kiss} proud{Proud of you} love{Love you} other{Heart}}'**
  String tapLabel(String kind);

  /// No description provided for @tapLine.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, thinking{{name} can’t stop thinking about you} miss{{name} misses you so much} hug{{name} sent you a big warm hug} kiss{{name} sent you a kiss} proud{{name} is so proud of you} love{{name} loves you} other{{name} is thinking of you}}'**
  String tapLine(String kind, String name);

  /// No description provided for @homeBothAnswered.
  ///
  /// In en, this message translates to:
  /// **'Both answered — tap to see! 👀'**
  String get homeBothAnswered;

  /// No description provided for @homeWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}…'**
  String homeWaitingFor(String name);

  /// No description provided for @homeTheyAnswered.
  ///
  /// In en, this message translates to:
  /// **'{name} answered. Your turn!'**
  String homeTheyAnswered(String name);

  /// No description provided for @homeUnlockAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer to unlock {name}’s answer'**
  String homeUnlockAnswer(String name);

  /// No description provided for @homeQuestionOfDay.
  ///
  /// In en, this message translates to:
  /// **'Question of the day'**
  String get homeQuestionOfDay;

  /// No description provided for @homeChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get homeChat;

  /// No description provided for @homeChatUnread.
  ///
  /// In en, this message translates to:
  /// **'Chat, {count} unread'**
  String homeChatUnread(int count);

  /// No description provided for @homeSaidGoodnight.
  ///
  /// In en, this message translates to:
  /// **'{name} said goodnight 💤'**
  String homeSaidGoodnight(String name);

  /// No description provided for @homeGoodnight.
  ///
  /// In en, this message translates to:
  /// **'Goodnight ritual'**
  String get homeGoodnight;

  /// No description provided for @homeGoodnightHint.
  ///
  /// In en, this message translates to:
  /// **'Share the best moment of your day'**
  String get homeGoodnightHint;

  /// No description provided for @homeLetterOpened.
  ///
  /// In en, this message translates to:
  /// **'A letter from {name} just opened'**
  String homeLetterOpened(String name);

  /// No description provided for @homeSurprise.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a surprise'**
  String homeSurprise(String name);

  /// No description provided for @homeReason.
  ///
  /// In en, this message translates to:
  /// **'Today’s reason from {name} is here'**
  String homeReason(String name);

  /// No description provided for @homeTapOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to open'**
  String get homeTapOpen;

  /// No description provided for @homeTapOpenMore.
  ///
  /// In en, this message translates to:
  /// **'Tap to open · {count} more waiting'**
  String homeTapOpenMore(int count);

  /// No description provided for @homeOnThisDay.
  ///
  /// In en, this message translates to:
  /// **'On this day'**
  String get homeOnThisDay;

  /// No description provided for @homeYearsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year ago} other{{count} years ago}}'**
  String homeYearsAgo(int count);

  /// No description provided for @agoNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get agoNow;

  /// No description provided for @agoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String agoMinutes(int count);

  /// No description provided for @agoHours.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String agoHours(int count);

  /// No description provided for @agoYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get agoYesterday;

  /// No description provided for @agoDays.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String agoDays(int count);

  /// No description provided for @popupShow.
  ///
  /// In en, this message translates to:
  /// **'Show events on your screen'**
  String get popupShow;

  /// No description provided for @popupShowHint.
  ///
  /// In en, this message translates to:
  /// **'So each one opens by itself at its time, even on the lock screen. Tap to allow.'**
  String get popupShowHint;

  /// No description provided for @popupAlarms.
  ///
  /// In en, this message translates to:
  /// **'Allow alarms'**
  String get popupAlarms;

  /// No description provided for @popupAlarmsHint.
  ///
  /// In en, this message translates to:
  /// **'So your events open and ring right on time on this phone. Tap to allow.'**
  String get popupAlarmsHint;

  /// No description provided for @popupLater.
  ///
  /// In en, this message translates to:
  /// **'You can still turn this on from the calendar'**
  String get popupLater;

  /// No description provided for @popupAlarmTitle.
  ///
  /// In en, this message translates to:
  /// **'See your alarm when it rings'**
  String get popupAlarmTitle;

  /// No description provided for @popupMissTitle.
  ///
  /// In en, this message translates to:
  /// **'Never miss it'**
  String get popupMissTitle;

  /// No description provided for @popupAlarmBody.
  ///
  /// In en, this message translates to:
  /// **'It can open on your screen, even when your phone is locked, so you can turn it off or have it ring again later.'**
  String get popupAlarmBody;

  /// No description provided for @popupMissBody.
  ///
  /// In en, this message translates to:
  /// **'When it’s time, Duosy can open it on your screen, even over other apps or when your phone is locked. No sound.'**
  String get popupMissBody;

  /// No description provided for @popupOverlayStep.
  ///
  /// In en, this message translates to:
  /// **'Your phone’s Settings open next: find Duosy, turn on “Allow display over other apps”, then come back.'**
  String get popupOverlayStep;

  /// No description provided for @popupExactTitle.
  ///
  /// In en, this message translates to:
  /// **'Right on time'**
  String get popupExactTitle;

  /// No description provided for @popupExactBody.
  ///
  /// In en, this message translates to:
  /// **'So your events open and ring on the minute. Your phone’s Settings open next: turn on “Allow setting alarms and reminders” for Duosy, then come back.'**
  String get popupExactBody;

  /// No description provided for @popupOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get popupOpenSettings;

  /// No description provided for @popupNoSettings.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open Settings. Open them yourself and look for Duosy under Apps.'**
  String get popupNoSettings;

  /// No description provided for @introBadge.
  ///
  /// In en, this message translates to:
  /// **'Couple & Bestie Widget'**
  String get introBadge;

  /// No description provided for @introHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Right on Their Home Screen'**
  String get introHomeTitle;

  /// No description provided for @introHomeBody.
  ///
  /// In en, this message translates to:
  /// **'Send a photo, note or doodle that lands straight on their widget.'**
  String get introHomeBody;

  /// No description provided for @introTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'For Couples & Besties'**
  String get introTwoTitle;

  /// No description provided for @introTwoBody.
  ///
  /// In en, this message translates to:
  /// **'Countdowns, streaks, a shared plant and daily questions, made for two.'**
  String get introTwoBody;

  /// No description provided for @introPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Private, Just for Two'**
  String get introPrivateTitle;

  /// No description provided for @introPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'No strangers, no public profiles. Only you and your person.'**
  String get introPrivateBody;

  /// No description provided for @introSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get introSkip;

  /// No description provided for @introStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get introStart;

  /// No description provided for @introNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get introNext;

  /// No description provided for @introNewNote.
  ///
  /// In en, this message translates to:
  /// **'NEW NOTE'**
  String get introNewNote;

  /// No description provided for @introThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking\nof you'**
  String get introThinking;

  /// No description provided for @introSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get introSent;

  /// No description provided for @introCountdown.
  ///
  /// In en, this message translates to:
  /// **'COUNTDOWN'**
  String get introCountdown;

  /// No description provided for @introDaysToGo.
  ///
  /// In en, this message translates to:
  /// **'days to go'**
  String get introDaysToGo;

  /// No description provided for @introStreak.
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get introStreak;

  /// No description provided for @introDaysRow.
  ///
  /// In en, this message translates to:
  /// **'days in a row'**
  String get introDaysRow;

  /// No description provided for @introPlant.
  ///
  /// In en, this message translates to:
  /// **'OUR PLANT'**
  String get introPlant;

  /// No description provided for @introWatered.
  ///
  /// In en, this message translates to:
  /// **'Watered\ntoday'**
  String get introWatered;

  /// No description provided for @introQuestion.
  ///
  /// In en, this message translates to:
  /// **'DAILY QUESTION'**
  String get introQuestion;

  /// No description provided for @introQuestionSample.
  ///
  /// In en, this message translates to:
  /// **'What made you smile today?'**
  String get introQuestionSample;

  /// No description provided for @emailTypeFirst.
  ///
  /// In en, this message translates to:
  /// **'Type your email first, then tap “Forgot password?”'**
  String get emailTypeFirst;

  /// No description provided for @emailResetSent.
  ///
  /// In en, this message translates to:
  /// **'If that email has an account, a link is on its way. Check spam too.'**
  String get emailResetSent;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @emailCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get emailCreateTitle;

  /// No description provided for @emailSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email'**
  String get emailSignInTitle;

  /// No description provided for @emailCreateHint.
  ///
  /// In en, this message translates to:
  /// **'We’ll send you a link to confirm your email. You can start right away.'**
  String get emailCreateHint;

  /// No description provided for @emailSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Used Google before? Go back and tap Continue with Google.'**
  String get emailSignInHint;

  /// No description provided for @emailEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailEmail;

  /// No description provided for @emailPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get emailPassword;

  /// No description provided for @emailAtLeast.
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String emailAtLeast(int count);

  /// No description provided for @emailShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get emailShow;

  /// No description provided for @emailHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get emailHide;

  /// No description provided for @emailCreate.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get emailCreate;

  /// No description provided for @emailSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get emailSignIn;

  /// No description provided for @emailBusy.
  ///
  /// In en, this message translates to:
  /// **'Getting your account ready. This can take up to a minute.'**
  String get emailBusy;

  /// No description provided for @emailHave.
  ///
  /// In en, this message translates to:
  /// **'Have an account? Sign in'**
  String get emailHave;

  /// No description provided for @emailNew.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get emailNew;

  /// No description provided for @emailForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get emailForgot;

  /// No description provided for @welcomeAddGoogle.
  ///
  /// In en, this message translates to:
  /// **'Add a Google account'**
  String get welcomeAddGoogle;

  /// No description provided for @welcomeAddGoogleBody.
  ///
  /// In en, this message translates to:
  /// **'There’s no Google account on this phone yet. Add one in your phone’s settings, then come back and tap Continue with Google.'**
  String get welcomeAddGoogleBody;

  /// No description provided for @welcomeAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get welcomeAddAccount;

  /// No description provided for @welcomeOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings › Accounts › Add account › Google'**
  String get welcomeOpenSettings;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your favourite person,\nright on your home\nscreen'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Send photos, notes and doodles that appear on their widget in seconds. For couples and best friends.'**
  String get welcomeBody;

  /// No description provided for @welcomeGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get welcomeGoogle;

  /// No description provided for @welcomeDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: your account stays on this device and a simulated partner joins you.'**
  String get welcomeDemo;

  /// No description provided for @welcomeAgree.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to our '**
  String get welcomeAgree;

  /// No description provided for @welcomeTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get welcomeTerms;

  /// No description provided for @welcomeAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get welcomeAnd;

  /// No description provided for @welcomePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get welcomePrivacy;

  /// No description provided for @welcomeAge.
  ///
  /// In en, this message translates to:
  /// **'. 18+ only.'**
  String get welcomeAge;

  /// No description provided for @welcomeEmail.
  ///
  /// In en, this message translates to:
  /// **'Sign in or sign up with email'**
  String get welcomeEmail;

  /// No description provided for @welcomeMissYou.
  ///
  /// In en, this message translates to:
  /// **'Miss you!'**
  String get welcomeMissYou;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profileName;

  /// No description provided for @profileHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jamie'**
  String get profileHint;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSave;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'What should your person call you?'**
  String get profileTitle;

  /// No description provided for @profileShows.
  ///
  /// In en, this message translates to:
  /// **'This shows on their widget.'**
  String get profileShows;

  /// No description provided for @profileContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get profileContinue;

  /// No description provided for @profileDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profileDelete;

  /// No description provided for @profilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get profilePhoto;

  /// No description provided for @profileTapPhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap the photo to change it'**
  String get profileTapPhoto;

  /// No description provided for @profileAge.
  ///
  /// In en, this message translates to:
  /// **'I confirm I am 18 or older'**
  String get profileAge;

  /// No description provided for @connectedTitle.
  ///
  /// In en, this message translates to:
  /// **'You and {name} are connected!'**
  String connectedTitle(String name);

  /// No description provided for @connectedBody.
  ///
  /// In en, this message translates to:
  /// **'Now add the Duosy widget so their photos land right on your home screen.'**
  String get connectedBody;

  /// No description provided for @connectedSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set up my widget'**
  String get connectedSetUp;

  /// No description provided for @askNotifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Know when {name} is thinking of you'**
  String askNotifyTitle(String name);

  /// No description provided for @askNotifyBody.
  ///
  /// In en, this message translates to:
  /// **'We only notify you for things from {name}: new photos, heart taps, question reveals and your plant. You can fine-tune this anytime.'**
  String askNotifyBody(String name);

  /// No description provided for @askNotifyOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get askNotifyOn;

  /// No description provided for @commonNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get commonNotNow;

  /// No description provided for @askNotifySample.
  ///
  /// In en, this message translates to:
  /// **'New photo 📸'**
  String get askNotifySample;

  /// No description provided for @pairWho.
  ///
  /// In en, this message translates to:
  /// **'Who are you connecting with?'**
  String get pairWho;

  /// No description provided for @pairWhoHint.
  ///
  /// In en, this message translates to:
  /// **'Duosy is just for two. You can change this later.'**
  String get pairWhoHint;

  /// No description provided for @pairPartner.
  ///
  /// In en, this message translates to:
  /// **'My partner'**
  String get pairPartner;

  /// No description provided for @pairPartnerHint.
  ///
  /// In en, this message translates to:
  /// **'Couple mode — love notes, spicy questions, anniversaries'**
  String get pairPartnerHint;

  /// No description provided for @pairFriend.
  ///
  /// In en, this message translates to:
  /// **'My best friend'**
  String get pairFriend;

  /// No description provided for @pairFriendHint.
  ///
  /// In en, this message translates to:
  /// **'Best-friend mode — inside jokes, BFF questions, trips'**
  String get pairFriendHint;

  /// No description provided for @pairSaveMemories.
  ///
  /// In en, this message translates to:
  /// **'Save your memories with {name}'**
  String pairSaveMemories(String name);

  /// No description provided for @pairDeletedAfter.
  ///
  /// In en, this message translates to:
  /// **'They’re deleted after {date}. Export your photos and answers before then.'**
  String pairDeletedAfter(String date);

  /// No description provided for @pairDeletedAfterOr.
  ///
  /// In en, this message translates to:
  /// **'They’re deleted after {date}. Export your photos and answers before then, or pair with {name} again to get everything back.'**
  String pairDeletedAfterOr(String date, String name);

  /// No description provided for @pairExport.
  ///
  /// In en, this message translates to:
  /// **'Export memories'**
  String get pairExport;

  /// No description provided for @pairTheyAre.
  ///
  /// In en, this message translates to:
  /// **'They are my… (optional)'**
  String get pairTheyAre;

  /// No description provided for @pairHow.
  ///
  /// In en, this message translates to:
  /// **'One of you sends an invite code, the other enters it. That’s it, you’re connected.'**
  String get pairHow;

  /// No description provided for @pairInvite.
  ///
  /// In en, this message translates to:
  /// **'Invite your person'**
  String get pairInvite;

  /// No description provided for @pairHaveCode.
  ///
  /// In en, this message translates to:
  /// **'I have a code'**
  String get pairHaveCode;

  /// No description provided for @pairInviteYour.
  ///
  /// In en, this message translates to:
  /// **'Invite your {label}'**
  String pairInviteYour(String label);

  /// No description provided for @pairInviteHint.
  ///
  /// In en, this message translates to:
  /// **'Send them this code (or the link). When they enter it in Duosy, you’re connected.'**
  String get pairInviteHint;

  /// No description provided for @pairInviteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t make your invite code'**
  String get pairInviteFailed;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @pairYourCode.
  ///
  /// In en, this message translates to:
  /// **'Your code'**
  String get pairYourCode;

  /// No description provided for @pairCodeSpoken.
  ///
  /// In en, this message translates to:
  /// **'Invite code {code}'**
  String pairCodeSpoken(String code);

  /// No description provided for @pairCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get pairCodeCopied;

  /// No description provided for @pairCopyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get pairCopyCode;

  /// No description provided for @pairNewCode.
  ///
  /// In en, this message translates to:
  /// **'Get a new code'**
  String get pairNewCode;

  /// No description provided for @pairShareLink.
  ///
  /// In en, this message translates to:
  /// **'Share invite link'**
  String get pairShareLink;

  /// No description provided for @pairShareText.
  ///
  /// In en, this message translates to:
  /// **'Join me on Duosy 👋 so we can send things to each other’s home screen: {link} (code {code})'**
  String pairShareText(String link, String code);

  /// No description provided for @pairWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for them to join…'**
  String get pairWaiting;

  /// No description provided for @pairDemoJoin.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: a simulated partner will join in a few seconds.'**
  String get pairDemoJoin;

  /// No description provided for @pairEnterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter their code'**
  String get pairEnterCode;

  /// No description provided for @pairDemoCode.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: any 6 characters connect you with a simulated partner.'**
  String get pairDemoCode;

  /// No description provided for @pairFindCode.
  ///
  /// In en, this message translates to:
  /// **'Find it in their Duosy app under “Invite your person”.'**
  String get pairFindCode;

  /// No description provided for @pairInviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get pairInviteCode;

  /// No description provided for @pairConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get pairConnect;

  /// No description provided for @pairExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired'**
  String get pairExpired;

  /// No description provided for @pairExpiresMinute.
  ///
  /// In en, this message translates to:
  /// **'Expires in a minute'**
  String get pairExpiresMinute;

  /// No description provided for @pairExpiresMinutes.
  ///
  /// In en, this message translates to:
  /// **'Expires in {count} minutes'**
  String pairExpiresMinutes(int count);

  /// No description provided for @pairExpiresHours.
  ///
  /// In en, this message translates to:
  /// **'Expires in {count} hours'**
  String pairExpiresHours(int count);

  /// No description provided for @tutorialSpoken.
  ///
  /// In en, this message translates to:
  /// **'A phone’s home screen with a photo from {name} on the Duosy widget'**
  String tutorialSpoken(String name);

  /// No description provided for @tutorialSentPhoto.
  ///
  /// In en, this message translates to:
  /// **'sent a photo'**
  String get tutorialSentPhoto;

  /// No description provided for @tutorialNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get tutorialNow;

  /// No description provided for @tutorialPutBefore.
  ///
  /// In en, this message translates to:
  /// **'Put '**
  String get tutorialPutBefore;

  /// No description provided for @tutorialPutAfter.
  ///
  /// In en, this message translates to:
  /// **' on your home screen'**
  String get tutorialPutAfter;

  /// No description provided for @tutorialSetBefore.
  ///
  /// In en, this message translates to:
  /// **'All set! '**
  String get tutorialSetBefore;

  /// No description provided for @tutorialSetAfter.
  ///
  /// In en, this message translates to:
  /// **' is on your home screen'**
  String get tutorialSetAfter;

  /// No description provided for @tutorialSetBody.
  ///
  /// In en, this message translates to:
  /// **'Everything they send now shows up there, no app to open.'**
  String get tutorialSetBody;

  /// No description provided for @tutorialPutBody.
  ///
  /// In en, this message translates to:
  /// **'The widget is the heart of Duosy. Everything they send shows up here instantly.'**
  String get tutorialPutBody;

  /// No description provided for @tutorialOrPlace.
  ///
  /// In en, this message translates to:
  /// **'Or place it yourself'**
  String get tutorialOrPlace;

  /// No description provided for @tutorialHow.
  ///
  /// In en, this message translates to:
  /// **'How to add it'**
  String get tutorialHow;

  /// No description provided for @tutorialBigger.
  ///
  /// In en, this message translates to:
  /// **'Want bigger photos?'**
  String get tutorialBigger;

  /// No description provided for @tutorialBiggerHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press the widget and drag its edges.'**
  String get tutorialBiggerHint;

  /// No description provided for @tutorialAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to home screen'**
  String get tutorialAdd;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @tutorialLater.
  ///
  /// In en, this message translates to:
  /// **'I’ll do it later'**
  String get tutorialLater;

  /// No description provided for @stepHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get stepHold;

  /// No description provided for @stepHoldHint.
  ///
  /// In en, this message translates to:
  /// **'an empty home screen spot'**
  String get stepHoldHint;

  /// No description provided for @stepFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get stepFind;

  /// No description provided for @stepFindHint.
  ///
  /// In en, this message translates to:
  /// **'“Duosy” under Widgets'**
  String get stepFindHint;

  /// No description provided for @stepDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop'**
  String get stepDrop;

  /// No description provided for @stepDropHint.
  ///
  /// In en, this message translates to:
  /// **'the photo widget in place'**
  String get stepDropHint;

  /// No description provided for @ttlLabel.
  ///
  /// In en, this message translates to:
  /// **'{ttl, select, viewed{After viewing} day{24 hours} week{7 days} month{1 month} year{1 year} other{Never}}'**
  String ttlLabel(String ttl);

  /// No description provided for @ttlShort.
  ///
  /// In en, this message translates to:
  /// **'{ttl, select, viewed{Seen} day{24h} week{7d} month{1mo} year{1y} other{Off}}'**
  String ttlShort(String ttl);

  /// No description provided for @ttlChoice.
  ///
  /// In en, this message translates to:
  /// **'{ttl, select, viewed{after seen} day{24 hours} week{7 days} month{1 month} year{1 year} other{off}}'**
  String ttlChoice(String ttl);

  /// No description provided for @ttlDefault.
  ///
  /// In en, this message translates to:
  /// **'{label} (default)'**
  String ttlDefault(String label);

  /// No description provided for @chatYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatYou;

  /// No description provided for @chatTtlTitle.
  ///
  /// In en, this message translates to:
  /// **'Disappearing messages'**
  String get chatTtlTitle;

  /// No description provided for @chatTtlFirst.
  ///
  /// In en, this message translates to:
  /// **'New messages go this long after they’re sent, for both of you. Once you set it, only you can change it.'**
  String get chatTtlFirst;

  /// No description provided for @chatTtlMine.
  ///
  /// In en, this message translates to:
  /// **'New messages go this long after they’re sent, for both of you. Only you can change it.'**
  String get chatTtlMine;

  /// No description provided for @chatTtlTheirs.
  ///
  /// In en, this message translates to:
  /// **'{name} set this, so only {name} can change it. Pick one to ask {name} for it.'**
  String chatTtlTheirs(String name);

  /// No description provided for @chatTtlViewedHint.
  ///
  /// In en, this message translates to:
  /// **'After viewing: gone once seen and the chat is closed.'**
  String get chatTtlViewedHint;

  /// No description provided for @chatTtlAsked.
  ///
  /// In en, this message translates to:
  /// **'Asked {name}. It changes when {name} accepts.'**
  String chatTtlAsked(String name);

  /// No description provided for @chatSendPhoto.
  ///
  /// In en, this message translates to:
  /// **'Send a photo'**
  String get chatSendPhoto;

  /// No description provided for @chatSendPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'It shows up in your chat with {name}.'**
  String chatSendPhotoHint(String name);

  /// No description provided for @chatSnapSeen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not opened yet of {limit}} =1{Opened once of {limit}} other{Opened {count} times of {limit}}}'**
  String chatSnapSeen(int count, String limit);

  /// No description provided for @chatSnapGone.
  ///
  /// In en, this message translates to:
  /// **'This snap is gone'**
  String get chatSnapGone;

  /// No description provided for @chatPhotoLocked.
  ///
  /// In en, this message translates to:
  /// **'You’ve seen this photo. It’s locked 🔒'**
  String get chatPhotoLocked;

  /// No description provided for @chatSavedPhotos.
  ///
  /// In en, this message translates to:
  /// **'Saved to your photos'**
  String get chatSavedPhotos;

  /// No description provided for @chatMicOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on the microphone to send voice messages'**
  String get chatMicOff;

  /// No description provided for @chatRecordFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t start recording'**
  String get chatRecordFailed;

  /// No description provided for @chatHoldLonger.
  ///
  /// In en, this message translates to:
  /// **'Hold on a bit longer to record'**
  String get chatHoldLonger;

  /// No description provided for @chatSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Saved. This message won’t disappear'**
  String get chatSavedToast;

  /// No description provided for @chatUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Unsaved. {what}'**
  String chatUnsaved(String what);

  /// No description provided for @chatGoesIn.
  ///
  /// In en, this message translates to:
  /// **'It disappears in {label}'**
  String chatGoesIn(String label);

  /// No description provided for @chatGoesSeen.
  ///
  /// In en, this message translates to:
  /// **'It disappears once it’s been seen'**
  String get chatGoesSeen;

  /// No description provided for @chatStays.
  ///
  /// In en, this message translates to:
  /// **'It stays until you delete it'**
  String get chatStays;

  /// No description provided for @chatDownloadNote.
  ///
  /// In en, this message translates to:
  /// **'{name} will see it if you download the photo'**
  String chatDownloadNote(String name);

  /// No description provided for @chatReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get chatReply;

  /// No description provided for @chatCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get chatCopy;

  /// No description provided for @chatDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get chatDownload;

  /// No description provided for @chatSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get chatSave;

  /// No description provided for @chatUnsave.
  ///
  /// In en, this message translates to:
  /// **'Unsave'**
  String get chatUnsave;

  /// No description provided for @chatDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get chatDelete;

  /// No description provided for @chatCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get chatCopied;

  /// No description provided for @chatMoreReactions.
  ///
  /// In en, this message translates to:
  /// **'More reactions'**
  String get chatMoreReactions;

  /// No description provided for @chatDeleteMany.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} messages?'**
  String chatDeleteMany(int count);

  /// No description provided for @chatRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove this line?'**
  String get chatRemoveLine;

  /// No description provided for @chatDeleteOne.
  ///
  /// In en, this message translates to:
  /// **'Delete this message?'**
  String get chatDeleteOne;

  /// No description provided for @chatRemoveForMe.
  ///
  /// In en, this message translates to:
  /// **'Remove for me'**
  String get chatRemoveForMe;

  /// No description provided for @chatDeleteForMe.
  ///
  /// In en, this message translates to:
  /// **'Delete for me'**
  String get chatDeleteForMe;

  /// No description provided for @chatStillHasMany.
  ///
  /// In en, this message translates to:
  /// **'{name} still has them'**
  String chatStillHasMany(String name);

  /// No description provided for @chatStillHasOne.
  ///
  /// In en, this message translates to:
  /// **'{name} still has it'**
  String chatStillHasOne(String name);

  /// No description provided for @chatDeleteBoth.
  ///
  /// In en, this message translates to:
  /// **'Delete for both of us'**
  String get chatDeleteBoth;

  /// No description provided for @chatDeletedMany.
  ///
  /// In en, this message translates to:
  /// **'{count} messages deleted for you'**
  String chatDeletedMany(int count);

  /// No description provided for @chatDeletedOne.
  ///
  /// In en, this message translates to:
  /// **'Deleted for you'**
  String get chatDeletedOne;

  /// No description provided for @chatUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get chatUndo;

  /// No description provided for @chatStopChoosing.
  ///
  /// In en, this message translates to:
  /// **'Stop choosing'**
  String get chatStopChoosing;

  /// No description provided for @chatDeleteMessages.
  ///
  /// In en, this message translates to:
  /// **'Delete messages'**
  String get chatDeleteMessages;

  /// No description provided for @chatDeleteCount.
  ///
  /// In en, this message translates to:
  /// **'Delete ({count})'**
  String chatDeleteCount(int count);

  /// No description provided for @chatTyping.
  ///
  /// In en, this message translates to:
  /// **'typing…'**
  String get chatTyping;

  /// No description provided for @chatJustTwo.
  ///
  /// In en, this message translates to:
  /// **'Just you two'**
  String get chatJustTwo;

  /// No description provided for @chatAudioCall.
  ///
  /// In en, this message translates to:
  /// **'Audio call'**
  String get chatAudioCall;

  /// No description provided for @chatOpenInDuosy.
  ///
  /// In en, this message translates to:
  /// **'Open in Duosy'**
  String get chatOpenInDuosy;

  /// No description provided for @chatReplyingSelf.
  ///
  /// In en, this message translates to:
  /// **'Replying to yourself'**
  String get chatReplyingSelf;

  /// No description provided for @chatReplyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to {name}'**
  String chatReplyingTo(String name);

  /// No description provided for @chatMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Message {name}'**
  String chatMessageHint(String name);

  /// No description provided for @chatRecordVoice.
  ///
  /// In en, this message translates to:
  /// **'Record a voice message'**
  String get chatRecordVoice;

  /// No description provided for @chatNounOf.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, snap{snap} other{photo}}'**
  String chatNounOf(String kind);

  /// No description provided for @chatShotOf.
  ///
  /// In en, this message translates to:
  /// **'{who, select, mineOwn{You screenshotted your own {what}} mineTheirs{You screenshotted {name}’s {what}} theirsOwn{{name} screenshotted their own {what}} other{{name} screenshotted your {what}}}'**
  String chatShotOf(String who, String name, String what);

  /// No description provided for @chatRecordedOf.
  ///
  /// In en, this message translates to:
  /// **'{who, select, mineOwn{You recorded your own {what}} mineTheirs{You recorded {name}’s {what}} theirsOwn{{name} recorded their own {what}} other{{name} recorded your {what}}}'**
  String chatRecordedOf(String who, String name, String what);

  /// No description provided for @chatSavedOf.
  ///
  /// In en, this message translates to:
  /// **'{who, select, mineOwn{You saved your own photo} mineTheirs{You saved {name}’s photo} theirsOwn{{name} saved their own photo} other{{name} saved your photo}}'**
  String chatSavedOf(String who, String name);

  /// No description provided for @chatEventYou.
  ///
  /// In en, this message translates to:
  /// **'{event, select, screenshot{You took a screenshot} recording{You recorded the screen} saved{You saved a photo} ttlOff{You turned auto-delete off} ttlAskOff{You asked for auto-delete off} other{You kept auto-delete as is}}'**
  String chatEventYou(String event);

  /// No description provided for @chatEventThey.
  ///
  /// In en, this message translates to:
  /// **'{event, select, screenshot{{name} took a screenshot} recording{{name} recorded the screen} saved{{name} saved a photo} ttlOff{{name} turned auto-delete off} ttlAskOff{{name} asked for auto-delete off} other{{name} kept auto-delete as is}}'**
  String chatEventThey(String event, String name);

  /// No description provided for @chatTtlYouSet.
  ///
  /// In en, this message translates to:
  /// **'You set auto-delete: {choice}'**
  String chatTtlYouSet(String choice);

  /// No description provided for @chatTtlTheySet.
  ///
  /// In en, this message translates to:
  /// **'{name} set auto-delete: {choice}'**
  String chatTtlTheySet(String name, String choice);

  /// No description provided for @chatTtlYouAsked.
  ///
  /// In en, this message translates to:
  /// **'You asked for auto-delete: {choice}'**
  String chatTtlYouAsked(String choice);

  /// No description provided for @chatTtlTheyAsked.
  ///
  /// In en, this message translates to:
  /// **'{name} asked for auto-delete: {choice}'**
  String chatTtlTheyAsked(String name, String choice);

  /// No description provided for @chatCallNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Call didn’t connect'**
  String get chatCallNotConnected;

  /// No description provided for @chatCallNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'Call · No answer'**
  String get chatCallNoAnswer;

  /// No description provided for @chatCallMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed call'**
  String get chatCallMissed;

  /// No description provided for @chatCallTheyDeclined.
  ///
  /// In en, this message translates to:
  /// **'{name} declined the call'**
  String chatCallTheyDeclined(String name);

  /// No description provided for @chatCallYouDeclined.
  ///
  /// In en, this message translates to:
  /// **'You declined the call'**
  String get chatCallYouDeclined;

  /// No description provided for @chatCallYou.
  ///
  /// In en, this message translates to:
  /// **'You called · {length}'**
  String chatCallYou(String length);

  /// No description provided for @chatCallThey.
  ///
  /// In en, this message translates to:
  /// **'{name} called · {length}'**
  String chatCallThey(String name, String length);

  /// No description provided for @chatUpdateApp.
  ///
  /// In en, this message translates to:
  /// **'Update the app to see this'**
  String get chatUpdateApp;

  /// No description provided for @chatCallAgain.
  ///
  /// In en, this message translates to:
  /// **'Call again'**
  String get chatCallAgain;

  /// No description provided for @chatCallBack.
  ///
  /// In en, this message translates to:
  /// **'Call back'**
  String get chatCallBack;

  /// No description provided for @chatView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get chatView;

  /// No description provided for @chatTtlChanged.
  ///
  /// In en, this message translates to:
  /// **'✓ Changed'**
  String get chatTtlChanged;

  /// No description provided for @chatTtlTheyKept.
  ///
  /// In en, this message translates to:
  /// **'{name} kept it'**
  String chatTtlTheyKept(String name);

  /// No description provided for @chatTtlYouKept.
  ///
  /// In en, this message translates to:
  /// **'You kept it'**
  String get chatTtlYouKept;

  /// No description provided for @chatTtlTheyOff.
  ///
  /// In en, this message translates to:
  /// **'{name} turned it off'**
  String chatTtlTheyOff(String name);

  /// No description provided for @chatTtlYouOff.
  ///
  /// In en, this message translates to:
  /// **'You turned it off'**
  String get chatTtlYouOff;

  /// No description provided for @chatTtlTheyPicked.
  ///
  /// In en, this message translates to:
  /// **'{name} picked {choice}'**
  String chatTtlTheyPicked(String name, String choice);

  /// No description provided for @chatTtlYouPicked.
  ///
  /// In en, this message translates to:
  /// **'You picked {choice}'**
  String chatTtlYouPicked(String choice);

  /// No description provided for @chatTtlReplaced.
  ///
  /// In en, this message translates to:
  /// **'Replaced'**
  String get chatTtlReplaced;

  /// No description provided for @chatDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get chatDecline;

  /// No description provided for @chatAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get chatAccept;

  /// No description provided for @chatWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}'**
  String chatWaitingFor(String name);

  /// No description provided for @chatNotChanged.
  ///
  /// In en, this message translates to:
  /// **'Not changed'**
  String get chatNotChanged;

  /// No description provided for @chatSnap.
  ///
  /// In en, this message translates to:
  /// **'Snap'**
  String get chatSnap;

  /// No description provided for @chatPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatPhoto;

  /// No description provided for @chatViewsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 view left} other{{count} views left}}'**
  String chatViewsLeft(int count);

  /// No description provided for @chatSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get chatSending;

  /// No description provided for @chatTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{once} =2{twice} other{{count} times}}'**
  String chatTimes(int count);

  /// No description provided for @chatDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get chatDelivered;

  /// No description provided for @chatDeliveredOpens.
  ///
  /// In en, this message translates to:
  /// **'Delivered · opens {times}'**
  String chatDeliveredOpens(String times);

  /// No description provided for @chatOpened.
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get chatOpened;

  /// No description provided for @chatSeenLocked.
  ///
  /// In en, this message translates to:
  /// **'Seen · locked'**
  String get chatSeenLocked;

  /// No description provided for @chatSeenAllLocked.
  ///
  /// In en, this message translates to:
  /// **'Seen {seen}/{limit} · locked'**
  String chatSeenAllLocked(String seen, String limit);

  /// No description provided for @chatSeenLeft.
  ///
  /// In en, this message translates to:
  /// **'Seen {seen}/{limit} · {left}'**
  String chatSeenLeft(String seen, String limit, String left);

  /// No description provided for @chatSeenByMe.
  ///
  /// In en, this message translates to:
  /// **'{seen}/{limit} seen · {left}'**
  String chatSeenByMe(String seen, String limit, String left);

  /// No description provided for @chatTapDownload.
  ///
  /// In en, this message translates to:
  /// **'Tap to download'**
  String get chatTapDownload;

  /// No description provided for @chatDownloadsOnline.
  ///
  /// In en, this message translates to:
  /// **'Downloads when you’re online'**
  String get chatDownloadsOnline;

  /// No description provided for @chatLoadingPct.
  ///
  /// In en, this message translates to:
  /// **'Loading… {percent}%'**
  String chatLoadingPct(String percent);

  /// No description provided for @chatLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get chatLoading;

  /// No description provided for @chatTapView.
  ///
  /// In en, this message translates to:
  /// **'Tap to view'**
  String get chatTapView;

  /// No description provided for @chatTapViewPhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to view photo'**
  String get chatTapViewPhoto;

  /// No description provided for @chatPhotosFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo didn’t send · tap it to retry} other{{count} photos didn’t send · tap to retry}}'**
  String chatPhotosFailed(int count);

  /// No description provided for @chatWaitingInternet.
  ///
  /// In en, this message translates to:
  /// **'Waiting for internet'**
  String get chatWaitingInternet;

  /// No description provided for @chatSendingPhotos.
  ///
  /// In en, this message translates to:
  /// **'Sending {count} photos…'**
  String chatSendingPhotos(int count);

  /// No description provided for @chatSendingOf.
  ///
  /// In en, this message translates to:
  /// **'Sending {number} of {total}…'**
  String chatSendingOf(String number, String total);

  /// No description provided for @chatRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get chatRemove;

  /// No description provided for @chatStopSending.
  ///
  /// In en, this message translates to:
  /// **'Stop sending'**
  String get chatStopSending;

  /// No description provided for @chatTapRetry.
  ///
  /// In en, this message translates to:
  /// **'{error} · Tap to retry'**
  String chatTapRetry(String error);

  /// No description provided for @chatWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting…'**
  String get chatWaiting;

  /// No description provided for @chatPreparing.
  ///
  /// In en, this message translates to:
  /// **'Getting it ready… {percent}%'**
  String chatPreparing(String percent);

  /// No description provided for @chatSendingPct.
  ///
  /// In en, this message translates to:
  /// **'Sending… {percent}%'**
  String chatSendingPct(String percent);

  /// No description provided for @chatVoiceLength.
  ///
  /// In en, this message translates to:
  /// **'🎤 Voice · {length}'**
  String chatVoiceLength(String length);

  /// No description provided for @chatPreview.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, photo{📷 Photo} voice{🎤 Voice message} other{🎥 Snap}}'**
  String chatPreview(String kind);

  /// No description provided for @chatDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'🚫 Message deleted'**
  String get chatDeletedMessage;

  /// No description provided for @chatSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get chatSaved;

  /// No description provided for @chatSeen.
  ///
  /// In en, this message translates to:
  /// **'Seen'**
  String get chatSeen;

  /// No description provided for @chatTtlTip.
  ///
  /// In en, this message translates to:
  /// **'Disappearing messages: {label}'**
  String chatTtlTip(String label);

  /// No description provided for @chatCancelReply.
  ///
  /// In en, this message translates to:
  /// **'Cancel reply'**
  String get chatCancelReply;

  /// No description provided for @chatSendSnapTip.
  ///
  /// In en, this message translates to:
  /// **'Send a disappearing snap'**
  String get chatSendSnapTip;

  /// No description provided for @callLengthSec.
  ///
  /// In en, this message translates to:
  /// **'{s} sec'**
  String callLengthSec(String s);

  /// No description provided for @callLengthMin.
  ///
  /// In en, this message translates to:
  /// **'{m} min'**
  String callLengthMin(String m);

  /// No description provided for @callLengthMinSec.
  ///
  /// In en, this message translates to:
  /// **'{m} min {s} sec'**
  String callLengthMinSec(String m, String s);

  /// No description provided for @callLengthHr.
  ///
  /// In en, this message translates to:
  /// **'{h} hr'**
  String callLengthHr(String h);

  /// No description provided for @callLengthHrMin.
  ///
  /// In en, this message translates to:
  /// **'{h} hr {m} min'**
  String callLengthHrMin(String h, String m);

  /// No description provided for @chatSaveToPhone.
  ///
  /// In en, this message translates to:
  /// **'Save to phone'**
  String get chatSaveToPhone;

  /// No description provided for @chatKept.
  ///
  /// In en, this message translates to:
  /// **'Messages are kept. Tap to make them disappear.'**
  String get chatKept;

  /// No description provided for @chatGoViewed.
  ///
  /// In en, this message translates to:
  /// **'Messages disappear once they’re seen and the chat is closed.'**
  String get chatGoViewed;

  /// No description provided for @chatGoAfter.
  ///
  /// In en, this message translates to:
  /// **'Messages disappear after {label}.'**
  String chatGoAfter(String label);

  /// No description provided for @chatStarterHeyCouple.
  ///
  /// In en, this message translates to:
  /// **'Hey you 💜'**
  String get chatStarterHeyCouple;

  /// No description provided for @chatStarterThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking of you 🥰'**
  String get chatStarterThinking;

  /// No description provided for @chatStarterDay.
  ///
  /// In en, this message translates to:
  /// **'How’s your day going?'**
  String get chatStarterDay;

  /// No description provided for @chatStarterHeyFriend.
  ///
  /// In en, this message translates to:
  /// **'Hey you 👋'**
  String get chatStarterHeyFriend;

  /// No description provided for @chatStarterGuess.
  ///
  /// In en, this message translates to:
  /// **'Guess what happened 😄'**
  String get chatStarterGuess;

  /// No description provided for @chatSayHi.
  ///
  /// In en, this message translates to:
  /// **'Say hi to {name}'**
  String chatSayHi(String name);

  /// No description provided for @chatOnlyTwo.
  ///
  /// In en, this message translates to:
  /// **'Just the two of you. No one else can see this chat.'**
  String get chatOnlyTwo;

  /// No description provided for @chatNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest messages'**
  String get chatNewest;

  /// No description provided for @snapNoCamera.
  ///
  /// In en, this message translates to:
  /// **'This phone has no camera'**
  String get snapNoCamera;

  /// No description provided for @snapAllowCamera.
  ///
  /// In en, this message translates to:
  /// **'Allow the camera in Settings to send a snap'**
  String get snapAllowCamera;

  /// No description provided for @snapAllowMic.
  ///
  /// In en, this message translates to:
  /// **'Allow the microphone in Settings to send a snap'**
  String get snapAllowMic;

  /// No description provided for @snapCameraFailed.
  ///
  /// In en, this message translates to:
  /// **'The camera couldn’t start'**
  String get snapCameraFailed;

  /// No description provided for @snapTapStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to start, tap again to stop'**
  String get snapTapStart;

  /// No description provided for @commonOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get commonOpenSettings;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @snapSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s snap'**
  String snapSeconds(String seconds);

  /// No description provided for @snapStop.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get snapStop;

  /// No description provided for @snapStart.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get snapStart;

  /// No description provided for @snapSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get snapSwitch;

  /// No description provided for @snapTapStop.
  ///
  /// In en, this message translates to:
  /// **'Tap to stop'**
  String get snapTapStop;

  /// No description provided for @snapTapRecord.
  ///
  /// In en, this message translates to:
  /// **'Tap to record, up to {seconds} seconds'**
  String snapTapRecord(String seconds);

  /// No description provided for @photoCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get photoCamera;

  /// No description provided for @photoGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get photoGallery;

  /// No description provided for @photoStaysHint.
  ///
  /// In en, this message translates to:
  /// **'It stays in your chat like any other message.'**
  String get photoStaysHint;

  /// No description provided for @photoViewsHint.
  ///
  /// In en, this message translates to:
  /// **'{name} can open it {times}, then it locks. They can’t save it, and you’ll know if they screenshot it.'**
  String photoViewsHint(String name, String times);

  /// No description provided for @photoNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get photoNoLimit;

  /// No description provided for @photoTimesUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{time} other{times}}'**
  String photoTimesUnit(int count);

  /// No description provided for @photoViewTimes.
  ///
  /// In en, this message translates to:
  /// **'View {times}'**
  String photoViewTimes(String times);

  /// No description provided for @photoSend.
  ///
  /// In en, this message translates to:
  /// **'Send photo'**
  String get photoSend;

  /// No description provided for @snapSendTitle.
  ///
  /// In en, this message translates to:
  /// **'Send a snap'**
  String get snapSendTitle;

  /// No description provided for @snapSendHint.
  ///
  /// In en, this message translates to:
  /// **'{name} can watch it {times}, then it’s gone. They can’t save it, and you’ll know if they screenshot it.'**
  String snapSendHint(String name, String times);

  /// No description provided for @snapSend.
  ///
  /// In en, this message translates to:
  /// **'Send snap'**
  String get snapSend;

  /// No description provided for @snapOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open this. Try again.'**
  String get snapOpenFailed;

  /// No description provided for @snapFrom.
  ///
  /// In en, this message translates to:
  /// **'🎥 Snap from {name}'**
  String snapFrom(String name);

  /// No description provided for @photoFrom.
  ///
  /// In en, this message translates to:
  /// **'📷 Photo from {name}'**
  String photoFrom(String name);

  /// No description provided for @snapLast.
  ///
  /// In en, this message translates to:
  /// **'Last time, then it’s gone'**
  String get snapLast;

  /// No description provided for @photoLast.
  ///
  /// In en, this message translates to:
  /// **'Last view, then it locks 🔒'**
  String get photoLast;

  /// No description provided for @snapLeftAfter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 view left after this} other{{count} views left after this}}'**
  String snapLeftAfter(int count);

  /// No description provided for @photoTapClose.
  ///
  /// In en, this message translates to:
  /// **'{text} · tap to close'**
  String photoTapClose(String text);

  /// No description provided for @voiceCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel recording'**
  String get voiceCancel;

  /// No description provided for @voiceSend.
  ///
  /// In en, this message translates to:
  /// **'Send voice message'**
  String get voiceSend;

  /// No description provided for @voiceFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t play that voice message'**
  String get voiceFailed;

  /// No description provided for @voicePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get voicePause;

  /// No description provided for @voicePlay.
  ///
  /// In en, this message translates to:
  /// **'Play voice message'**
  String get voicePlay;

  /// No description provided for @voiceSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed {speed}'**
  String voiceSpeed(String speed);

  /// No description provided for @cameraOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera is off for Duosy'**
  String get cameraOffTitle;

  /// No description provided for @cameraOffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on the camera for Duosy in Settings to take a photo.'**
  String get cameraOffBody;

  /// No description provided for @reactedOne.
  ///
  /// In en, this message translates to:
  /// **'{name} reacted {emoji}'**
  String reactedOne(String name, String emoji);

  /// No description provided for @reactedToo.
  ///
  /// In en, this message translates to:
  /// **'{name} reacted {emoji} too'**
  String reactedToo(String name, String emoji);

  /// No description provided for @reactRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove reaction {emoji}'**
  String reactRemove(String emoji);

  /// No description provided for @reactWith.
  ///
  /// In en, this message translates to:
  /// **'React with {emoji}'**
  String reactWith(String emoji);

  /// No description provided for @replyLove.
  ///
  /// In en, this message translates to:
  /// **'Love it 😍'**
  String get replyLove;

  /// No description provided for @replyMissFriend.
  ///
  /// In en, this message translates to:
  /// **'Miss you 🤗'**
  String get replyMissFriend;

  /// No description provided for @replyMissCouple.
  ///
  /// In en, this message translates to:
  /// **'Miss you 💕'**
  String get replyMissCouple;

  /// No description provided for @replyHaha.
  ///
  /// In en, this message translates to:
  /// **'Haha 😂'**
  String get replyHaha;

  /// No description provided for @replyCallMe.
  ///
  /// In en, this message translates to:
  /// **'Call me? 📞'**
  String get replyCallMe;

  /// No description provided for @replyAww.
  ///
  /// In en, this message translates to:
  /// **'Aww 🥺'**
  String get replyAww;

  /// No description provided for @replySame.
  ///
  /// In en, this message translates to:
  /// **'Same! ✨'**
  String get replySame;

  /// No description provided for @sendQueued.
  ///
  /// In en, this message translates to:
  /// **'No connection. It’ll send by itself when you’re back online 📶'**
  String get sendQueued;

  /// No description provided for @replySent.
  ///
  /// In en, this message translates to:
  /// **'Sent to {name} {emoji}'**
  String replySent(String name, String emoji);

  /// No description provided for @replyFromSecret.
  ///
  /// In en, this message translates to:
  /// **'From a secret admirer 🕵️'**
  String get replyFromSecret;

  /// No description provided for @replyFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String replyFrom(String name);

  /// No description provided for @replyNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get replyNothing;

  /// No description provided for @replyNothingHint.
  ///
  /// In en, this message translates to:
  /// **'When they send something, it shows up here and on your widget.'**
  String get replyNothingHint;

  /// No description provided for @replyQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick reply'**
  String get replyQuick;

  /// No description provided for @replyHeart.
  ///
  /// In en, this message translates to:
  /// **'Send a heart'**
  String get replyHeart;

  /// No description provided for @stickerPack.
  ///
  /// In en, this message translates to:
  /// **'{pack, select, Besties{Besties} Love{Love} Fun{Fun} Cozy{Cozy} other{Seasonal}}'**
  String stickerPack(String pack);

  /// No description provided for @sendAnotherPhoto.
  ///
  /// In en, this message translates to:
  /// **'Another photo'**
  String get sendAnotherPhoto;

  /// No description provided for @sendAnotherHint.
  ///
  /// In en, this message translates to:
  /// **'Stickers and your caption stay.'**
  String get sendAnotherHint;

  /// No description provided for @sendLocationBuild.
  ///
  /// In en, this message translates to:
  /// **'Location isn’t ready in this build — stop the app and run it again.'**
  String get sendLocationBuild;

  /// No description provided for @sendLocationOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the camera or location ({error}).'**
  String sendLocationOpenFailed(String error);

  /// No description provided for @sendLocationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t find your location. Try again.'**
  String get sendLocationNotFound;

  /// No description provided for @sendAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Sent anonymously 🕵️ Reveal it from Memories when you’re ready'**
  String get sendAnonymous;

  /// No description provided for @sendDone.
  ///
  /// In en, this message translates to:
  /// **'Sent to {name}’s widget {emoji}'**
  String sendDone(String name, String emoji);

  /// No description provided for @sendLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'You’ve sent {count} today'**
  String sendLimitTitle(int count);

  /// No description provided for @sendLimitAd.
  ///
  /// In en, this message translates to:
  /// **'Get unlimited sends with Duosy Plus — for both of you. Or watch a short ad for +{number} more today.'**
  String sendLimitAd(String number);

  /// No description provided for @sendLimitTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Get unlimited sends with Duosy Plus — for both of you. Or send more tomorrow.'**
  String get sendLimitTomorrow;

  /// No description provided for @sendWatchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad for +{number}'**
  String sendWatchAd(String number);

  /// No description provided for @sendUnlocked.
  ///
  /// In en, this message translates to:
  /// **'+{number} sends unlocked for today'**
  String sendUnlocked(String number);

  /// No description provided for @sendSaveMemories.
  ///
  /// In en, this message translates to:
  /// **'Also save to Memories'**
  String get sendSaveMemories;

  /// No description provided for @sendSecret.
  ///
  /// In en, this message translates to:
  /// **'Send as a secret admirer 🕵️'**
  String get sendSecret;

  /// No description provided for @sendSecretHint.
  ///
  /// In en, this message translates to:
  /// **'{name} won’t see it’s from you until you reveal it'**
  String sendSecretHint(String name);

  /// No description provided for @sendToWidget.
  ///
  /// In en, this message translates to:
  /// **'Send to {name}’s widget'**
  String sendToWidget(String name);

  /// No description provided for @sendLeftToday.
  ///
  /// In en, this message translates to:
  /// **'{left} of {total} left today'**
  String sendLeftToday(String left, String total);

  /// No description provided for @sendNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get sendNote;

  /// No description provided for @sendDoodle.
  ///
  /// In en, this message translates to:
  /// **'Doodle'**
  String get sendDoodle;

  /// No description provided for @sendLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get sendLocation;

  /// No description provided for @sendPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Pinch to resize, drag to move, double-tap to fit or fill'**
  String get sendPhotoHint;

  /// No description provided for @sendStickerHint.
  ///
  /// In en, this message translates to:
  /// **'Drag stickers to move, pinch to resize, long-press to remove'**
  String get sendStickerHint;

  /// No description provided for @sendShareMoment.
  ///
  /// In en, this message translates to:
  /// **'Share a moment'**
  String get sendShareMoment;

  /// No description provided for @sendRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get sendRotate;

  /// No description provided for @sendAddSticker.
  ///
  /// In en, this message translates to:
  /// **'Add sticker'**
  String get sendAddSticker;

  /// No description provided for @sendOtherPhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose another photo'**
  String get sendOtherPhoto;

  /// No description provided for @sendPenSize.
  ///
  /// In en, this message translates to:
  /// **'Pen size'**
  String get sendPenSize;

  /// No description provided for @sendEraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get sendEraser;

  /// No description provided for @sendDrawOver.
  ///
  /// In en, this message translates to:
  /// **'Draw over a photo'**
  String get sendDrawOver;

  /// No description provided for @sendRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get sendRemovePhoto;

  /// No description provided for @sendWhere.
  ///
  /// In en, this message translates to:
  /// **'Show where you are'**
  String get sendWhere;

  /// No description provided for @sendWhereHint.
  ///
  /// In en, this message translates to:
  /// **'Snap a photo — we’ll stamp it with your place and time.'**
  String get sendWhereHint;

  /// No description provided for @sendOpenCamera.
  ///
  /// In en, this message translates to:
  /// **'Open camera'**
  String get sendOpenCamera;

  /// No description provided for @sendUpdateLocation.
  ///
  /// In en, this message translates to:
  /// **'Update location'**
  String get sendUpdateLocation;

  /// No description provided for @sendRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get sendRetake;

  /// No description provided for @sendFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding your location…'**
  String get sendFinding;

  /// No description provided for @sendNoLocation.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable'**
  String get sendNoLocation;

  /// No description provided for @sendHere.
  ///
  /// In en, this message translates to:
  /// **'Here right now'**
  String get sendHere;

  /// No description provided for @sendPenColour.
  ///
  /// In en, this message translates to:
  /// **'Pen colour'**
  String get sendPenColour;

  /// No description provided for @sendCaption.
  ///
  /// In en, this message translates to:
  /// **'Add a caption'**
  String get sendCaption;

  /// No description provided for @sendWriteSweet.
  ///
  /// In en, this message translates to:
  /// **'Write something sweet…'**
  String get sendWriteSweet;

  /// No description provided for @sendBackground.
  ///
  /// In en, this message translates to:
  /// **'Background {name}'**
  String sendBackground(String name);

  /// No description provided for @sendFont.
  ///
  /// In en, this message translates to:
  /// **'{font, select, rounded{Rounded} serif{Serif} other{Mono}}'**
  String sendFont(String font);

  /// No description provided for @memTitle.
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get memTitle;

  /// No description provided for @memKind.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, photo{Photo} note{Note} doodle{Doodle} location{Location} other{Memory}}'**
  String memKind(String kind);

  /// No description provided for @memSampleHaha.
  ///
  /// In en, this message translates to:
  /// **'Haha I love this 😂'**
  String get memSampleHaha;

  /// No description provided for @memStart.
  ///
  /// In en, this message translates to:
  /// **'Your scrapbook starts here'**
  String get memStart;

  /// No description provided for @memStartBody.
  ///
  /// In en, this message translates to:
  /// **'Everything you two send is saved here, month by month.'**
  String get memStartBody;

  /// No description provided for @memSend.
  ///
  /// In en, this message translates to:
  /// **'Send something'**
  String get memSend;

  /// No description provided for @memAdmirer.
  ///
  /// In en, this message translates to:
  /// **'A secret admirer 🕵️'**
  String get memAdmirer;

  /// No description provided for @commonShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get commonShare;

  /// No description provided for @memTakeBack.
  ///
  /// In en, this message translates to:
  /// **'Take back'**
  String get memTakeBack;

  /// No description provided for @memTakeBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Take this back?'**
  String get memTakeBackTitle;

  /// No description provided for @memTakeBackBody.
  ///
  /// In en, this message translates to:
  /// **'It disappears for both of you, and from {name}’s widget.'**
  String memTakeBackBody(String name);

  /// No description provided for @memTakenBack.
  ///
  /// In en, this message translates to:
  /// **'Taken back'**
  String get memTakenBack;

  /// No description provided for @memNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get memNotFound;

  /// No description provided for @memYouRevealed.
  ///
  /// In en, this message translates to:
  /// **'You revealed yourself 💘'**
  String get memYouRevealed;

  /// No description provided for @memAdmirerWas.
  ///
  /// In en, this message translates to:
  /// **'Your secret admirer was {name} 💘'**
  String memAdmirerWas(String name);

  /// No description provided for @memGuess.
  ///
  /// In en, this message translates to:
  /// **'From a secret admirer… any guesses? 👀'**
  String get memGuess;

  /// No description provided for @memSentSecret.
  ///
  /// In en, this message translates to:
  /// **'Sent anonymously · Reveal it was you'**
  String get memSentSecret;

  /// No description provided for @memRevealTitle.
  ///
  /// In en, this message translates to:
  /// **'Reveal yourself?'**
  String get memRevealTitle;

  /// No description provided for @memRevealBody.
  ///
  /// In en, this message translates to:
  /// **'{name} will find out this was from you.'**
  String memRevealBody(String name);

  /// No description provided for @memReveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get memReveal;

  /// No description provided for @memRevealed.
  ///
  /// In en, this message translates to:
  /// **'Revealed! 💘'**
  String get memRevealed;

  /// No description provided for @calTitle.
  ///
  /// In en, this message translates to:
  /// **'Our calendar'**
  String get calTitle;

  /// No description provided for @commonAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonAdd;

  /// No description provided for @calComingUp.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get calComingUp;

  /// No description provided for @calTodayBang.
  ///
  /// In en, this message translates to:
  /// **'Today!'**
  String get calTodayBang;

  /// No description provided for @calNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned'**
  String get calNothing;

  /// No description provided for @calNothingHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to plan something together 💫'**
  String get calNothingHint;

  /// No description provided for @calPlanSomething.
  ///
  /// In en, this message translates to:
  /// **'Plan something'**
  String get calPlanSomething;

  /// No description provided for @calPrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get calPrevMonth;

  /// No description provided for @calNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get calNextMonth;

  /// No description provided for @calEvents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 event} other{{count} events}}'**
  String calEvents(int count);

  /// No description provided for @calTimeFor.
  ///
  /// In en, this message translates to:
  /// **'{time} for {name}'**
  String calTimeFor(String time, String name);

  /// No description provided for @calDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete it?'**
  String get calDeleteTitle;

  /// No description provided for @calDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be removed for both of you.'**
  String calDeleteBody(String title);

  /// No description provided for @calUntilIn.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String calUntilIn(String date);

  /// No description provided for @calAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get calAllDay;

  /// No description provided for @calAllDayIn.
  ///
  /// In en, this message translates to:
  /// **'all day'**
  String get calAllDayIn;

  /// No description provided for @calEveryYearIn.
  ///
  /// In en, this message translates to:
  /// **'every year'**
  String get calEveryYearIn;

  /// No description provided for @calOnlineIn.
  ///
  /// In en, this message translates to:
  /// **'online'**
  String get calOnlineIn;

  /// No description provided for @calInPersonIn.
  ///
  /// In en, this message translates to:
  /// **'in person'**
  String get calInPersonIn;

  /// No description provided for @calDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String calDaysShort(String days);

  /// No description provided for @calDeleteNamed.
  ///
  /// In en, this message translates to:
  /// **'Delete {title}'**
  String calDeleteNamed(String title);

  /// No description provided for @unitMin.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get unitMin;

  /// No description provided for @unitHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{hour} other{hours}}'**
  String unitHours(int count);

  /// No description provided for @unitDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String unitDays(int count);

  /// No description provided for @unitWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{week} other{weeks}}'**
  String unitWeeks(int count);

  /// No description provided for @spanMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String spanMinutes(int count);

  /// No description provided for @spanHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour} other{{count} hours}}'**
  String spanHours(int count);

  /// No description provided for @spanWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String spanWeeks(int count);

  /// No description provided for @remindAtTime.
  ///
  /// In en, this message translates to:
  /// **'At the time'**
  String get remindAtTime;

  /// No description provided for @remindOnDay.
  ///
  /// In en, this message translates to:
  /// **'On the day'**
  String get remindOnDay;

  /// No description provided for @remindAtTimeIn.
  ///
  /// In en, this message translates to:
  /// **'at the time'**
  String get remindAtTimeIn;

  /// No description provided for @remindOnDayIn.
  ///
  /// In en, this message translates to:
  /// **'on the day'**
  String get remindOnDayIn;

  /// No description provided for @remindBefore.
  ///
  /// In en, this message translates to:
  /// **'{span} before'**
  String remindBefore(String span);

  /// No description provided for @remindDayAt.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The day before at {time}} other{{count} days before at {time}}}'**
  String remindDayAt(int count, String time);

  /// No description provided for @remindDayAtIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{the day before at {time}} other{{count} days before at {time}}}'**
  String remindDayAtIn(int count, String time);

  /// No description provided for @remindWhenAt.
  ///
  /// In en, this message translates to:
  /// **'{when} at {clock}'**
  String remindWhenAt(String when, String clock);

  /// No description provided for @remindTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind us before'**
  String get remindTitle;

  /// No description provided for @remindNow.
  ///
  /// In en, this message translates to:
  /// **'Now: {when}, and again {again}.'**
  String remindNow(String when, String again);

  /// No description provided for @remindBoth.
  ///
  /// In en, this message translates to:
  /// **'You both get a notification, and again {again}.'**
  String remindBoth(String again);

  /// No description provided for @remindCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get remindCustom;

  /// No description provided for @remindWholeDays.
  ///
  /// In en, this message translates to:
  /// **'All-day reminders are in whole days: {when}'**
  String remindWholeDays(String when);

  /// No description provided for @calPickEmoji.
  ///
  /// In en, this message translates to:
  /// **'Pick an emoji'**
  String get calPickEmoji;

  /// No description provided for @calPickEmojiHint.
  ///
  /// In en, this message translates to:
  /// **'It shows on the calendar and the countdown'**
  String get calPickEmojiHint;

  /// No description provided for @calPlanWhat.
  ///
  /// In en, this message translates to:
  /// **'What’s the plan?'**
  String get calPlanWhat;

  /// No description provided for @calChangeEmoji.
  ///
  /// In en, this message translates to:
  /// **'Change the emoji'**
  String get calChangeEmoji;

  /// No description provided for @calPlaceOnline.
  ///
  /// In en, this message translates to:
  /// **'Call link or app (optional)'**
  String get calPlaceOnline;

  /// No description provided for @calPlace.
  ///
  /// In en, this message translates to:
  /// **'Where (optional)'**
  String get calPlace;

  /// No description provided for @calSetNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get calSetNotes;

  /// No description provided for @calSetYearly.
  ///
  /// In en, this message translates to:
  /// **'Every year'**
  String get calSetYearly;

  /// No description provided for @calSetCountdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get calSetCountdown;

  /// No description provided for @calMoreDate.
  ///
  /// In en, this message translates to:
  /// **'Notes, repeat, countdown'**
  String get calMoreDate;

  /// No description provided for @calMoreAll.
  ///
  /// In en, this message translates to:
  /// **'Place, notes, repeat, countdown'**
  String get calMoreAll;

  /// No description provided for @calNameFirst.
  ///
  /// In en, this message translates to:
  /// **'Give it a name first'**
  String get calNameFirst;

  /// No description provided for @calHintDate.
  ///
  /// In en, this message translates to:
  /// **'Dinner at Luigi’s'**
  String get calHintDate;

  /// No description provided for @calHintTrip.
  ///
  /// In en, this message translates to:
  /// **'Paris trip'**
  String get calHintTrip;

  /// No description provided for @calHintCall.
  ///
  /// In en, this message translates to:
  /// **'Long call'**
  String get calHintCall;

  /// No description provided for @calHintBirthday.
  ///
  /// In en, this message translates to:
  /// **'Sam’s birthday'**
  String get calHintBirthday;

  /// No description provided for @calHintOther.
  ///
  /// In en, this message translates to:
  /// **'What’s happening?'**
  String get calHintOther;

  /// No description provided for @calAddOurs.
  ///
  /// In en, this message translates to:
  /// **'Add to our calendar'**
  String get calAddOurs;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @calPlanA.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{Plan a hangout} other{Plan a date}}'**
  String calPlanA(String kind);

  /// No description provided for @calAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to calendar'**
  String get calAdd;

  /// No description provided for @calPassed.
  ///
  /// In en, this message translates to:
  /// **'This has already passed. Tap to change it.'**
  String get calPassed;

  /// No description provided for @calTheirsNote.
  ///
  /// In en, this message translates to:
  /// **'That’s {theirs}. Reminders reach you both at the same moment.'**
  String calTheirsNote(String theirs);

  /// No description provided for @calInPerson.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get calInPerson;

  /// No description provided for @calOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get calOnline;

  /// No description provided for @calRemindUs.
  ///
  /// In en, this message translates to:
  /// **'Remind us'**
  String get calRemindUs;

  /// No description provided for @calAlarm.
  ///
  /// In en, this message translates to:
  /// **'Ring as an alarm'**
  String get calAlarm;

  /// No description provided for @calAlarmHint.
  ///
  /// In en, this message translates to:
  /// **'Both phones ring until it’s stopped'**
  String get calAlarmHint;

  /// No description provided for @calRings.
  ///
  /// In en, this message translates to:
  /// **'Your phones ring {when}, even with no internet.'**
  String calRings(String when);

  /// No description provided for @calNotified.
  ///
  /// In en, this message translates to:
  /// **'You both get a notification {when}.'**
  String calNotified(String when);

  /// No description provided for @calNotifiedTwice.
  ///
  /// In en, this message translates to:
  /// **'You both get a notification {when}, and again {again}.'**
  String calNotifiedTwice(String when, String again);

  /// No description provided for @calOpensDay.
  ///
  /// In en, this message translates to:
  /// **'On the day at {clock} it also opens on both your screens, without a sound.'**
  String calOpensDay(String clock);

  /// No description provided for @calOpensTime.
  ///
  /// In en, this message translates to:
  /// **'At its time it also opens on both your screens, without a sound.'**
  String get calOpensTime;

  /// No description provided for @calMore.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get calMore;

  /// No description provided for @calRepeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats every year'**
  String get calRepeats;

  /// No description provided for @calRepeatsHint.
  ///
  /// In en, this message translates to:
  /// **'Birthdays, anniversaries'**
  String get calRepeatsHint;

  /// No description provided for @calShowCountdown.
  ///
  /// In en, this message translates to:
  /// **'Show as a countdown'**
  String get calShowCountdown;

  /// No description provided for @calCountdownFree.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Free plan includes 1 countdown} other{Free plan includes {count} countdowns}}'**
  String calCountdownFree(int count);

  /// No description provided for @calCountdownHint.
  ///
  /// In en, this message translates to:
  /// **'Big on Home and on the countdown widget'**
  String get calCountdownHint;

  /// No description provided for @calNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get calNotesHint;

  /// No description provided for @remindTooClose.
  ///
  /// In en, this message translates to:
  /// **'It’s too close: you’ll both be reminded on the day'**
  String get remindTooClose;

  /// No description provided for @remindPassed.
  ///
  /// In en, this message translates to:
  /// **'This has passed'**
  String get remindPassed;

  /// No description provided for @remindHelpOn.
  ///
  /// In en, this message translates to:
  /// **'Remind us on'**
  String get remindHelpOn;

  /// No description provided for @remindHelpAt.
  ///
  /// In en, this message translates to:
  /// **'Remind us at'**
  String get remindHelpAt;

  /// No description provided for @remindErrBefore.
  ///
  /// In en, this message translates to:
  /// **'Pick a time before the event'**
  String get remindErrBefore;

  /// No description provided for @remindErrMax.
  ///
  /// In en, this message translates to:
  /// **'Pick something up to 60 days before'**
  String get remindErrMax;

  /// No description provided for @remindErrPassed.
  ///
  /// In en, this message translates to:
  /// **'That time has already passed'**
  String get remindErrPassed;

  /// No description provided for @remindErrMidnight.
  ///
  /// In en, this message translates to:
  /// **'Pick a time after midnight'**
  String get remindErrMidnight;

  /// No description provided for @remindAskDays.
  ///
  /// In en, this message translates to:
  /// **'How many days before should we both get a nudge?'**
  String get remindAskDays;

  /// No description provided for @remindAskLong.
  ///
  /// In en, this message translates to:
  /// **'How long before should we both get a nudge?'**
  String get remindAskLong;

  /// No description provided for @remindLongHint.
  ///
  /// In en, this message translates to:
  /// **'How long before'**
  String get remindLongHint;

  /// No description provided for @remindUnit.
  ///
  /// In en, this message translates to:
  /// **'{unit, select, minutes{minutes} hours{hours} other{days}}'**
  String remindUnit(String unit);

  /// No description provided for @remindMax.
  ///
  /// In en, this message translates to:
  /// **'Pick something up to 60 days'**
  String get remindMax;

  /// No description provided for @remindOrDay.
  ///
  /// In en, this message translates to:
  /// **'Or pick a day & time'**
  String get remindOrDay;

  /// No description provided for @remindOrDate.
  ///
  /// In en, this message translates to:
  /// **'Or pick a date & time'**
  String get remindOrDate;

  /// No description provided for @commonSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get commonSet;

  /// No description provided for @eventCategory.
  ///
  /// In en, this message translates to:
  /// **'{category, select, romantic{Date} hangout{Hangout} meetup{Meet-up} trip{Trip} call{Call} birthday{Birthday} anniversary{Anniversary} other{Other}}'**
  String eventCategory(String category);

  /// No description provided for @whenTitle.
  ///
  /// In en, this message translates to:
  /// **'When is it?'**
  String get whenTitle;

  /// No description provided for @whenTime.
  ///
  /// In en, this message translates to:
  /// **'At a time'**
  String get whenTime;

  /// No description provided for @whenDays.
  ///
  /// In en, this message translates to:
  /// **'Several days'**
  String get whenDays;

  /// No description provided for @whenFrom.
  ///
  /// In en, this message translates to:
  /// **'From {date}'**
  String whenFrom(String date);

  /// No description provided for @whenUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String whenUntil(String date);

  /// No description provided for @whenHour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get whenHour;

  /// No description provided for @whenMinute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get whenMinute;

  /// No description provided for @opensReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to open'**
  String get opensReady;

  /// No description provided for @opensWhen.
  ///
  /// In en, this message translates to:
  /// **'Opens {when}'**
  String opensWhen(String when);

  /// No description provided for @opensForWhen.
  ///
  /// In en, this message translates to:
  /// **'Opens for {name} {when}'**
  String opensForWhen(String name, String when);

  /// No description provided for @opensMin.
  ///
  /// In en, this message translates to:
  /// **'in {minutes} min'**
  String opensMin(String minutes);

  /// No description provided for @opensDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{in 1 day} other{in {count} days}}'**
  String opensDays(int count);

  /// No description provided for @opensToday.
  ///
  /// In en, this message translates to:
  /// **'today at {time}'**
  String opensToday(String time);

  /// No description provided for @opensTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow at {time}'**
  String opensTomorrow(String time);

  /// No description provided for @opensDayAt.
  ///
  /// In en, this message translates to:
  /// **'{day} at {time}'**
  String opensDayAt(String day, String time);

  /// No description provided for @timeTheirs.
  ///
  /// In en, this message translates to:
  /// **'{time} their time'**
  String timeTheirs(String time);

  /// No description provided for @photoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get photoAdd;

  /// No description provided for @photoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get photoChange;

  /// No description provided for @capsuleFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open this one. Try again later.'**
  String get capsuleFailed;

  /// No description provided for @lettersTitle.
  ///
  /// In en, this message translates to:
  /// **'Letters from the future'**
  String get lettersTitle;

  /// No description provided for @lettersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Write to the future'**
  String get lettersEmpty;

  /// No description provided for @lettersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Seal a letter, a photo or a promise for {name}. It opens on the day you choose: an anniversary, a trip, or just a random Tuesday.'**
  String lettersEmptyBody(String name);

  /// No description provided for @lettersWrite.
  ///
  /// In en, this message translates to:
  /// **'Write a letter'**
  String get lettersWrite;

  /// No description provided for @lettersForYou.
  ///
  /// In en, this message translates to:
  /// **'For you from {name}'**
  String lettersForYou(String name);

  /// No description provided for @letterFrom.
  ///
  /// In en, this message translates to:
  /// **'A letter from {name}'**
  String letterFrom(String name);

  /// No description provided for @letterFor.
  ///
  /// In en, this message translates to:
  /// **'A letter for {name}'**
  String letterFor(String name);

  /// No description provided for @letterOpened.
  ///
  /// In en, this message translates to:
  /// **'Opened {date}'**
  String letterOpened(String date);

  /// No description provided for @lettersByYou.
  ///
  /// In en, this message translates to:
  /// **'Written by you'**
  String get lettersByYou;

  /// No description provided for @letterRead.
  ///
  /// In en, this message translates to:
  /// **'{name} read it {date} {emoji}'**
  String letterRead(String name, String date, String emoji);

  /// No description provided for @letterDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered — waiting for {name} to open it'**
  String letterDelivered(String name);

  /// No description provided for @letterTitleMiss.
  ///
  /// In en, this message translates to:
  /// **'Open when you miss me'**
  String get letterTitleMiss;

  /// No description provided for @letterTitleSad.
  ///
  /// In en, this message translates to:
  /// **'Open when you’re sad'**
  String get letterTitleSad;

  /// No description provided for @letterTitleSleep.
  ///
  /// In en, this message translates to:
  /// **'Open when you can’t sleep'**
  String get letterTitleSleep;

  /// No description provided for @letterTitleFriends.
  ///
  /// In en, this message translates to:
  /// **'Open on our friendiversary'**
  String get letterTitleFriends;

  /// No description provided for @letterTitleCouple.
  ///
  /// In en, this message translates to:
  /// **'Open on our anniversary'**
  String get letterTitleCouple;

  /// No description provided for @letterTitleLaugh.
  ///
  /// In en, this message translates to:
  /// **'Open when you need a laugh'**
  String get letterTitleLaugh;

  /// No description provided for @letterTitleBirthday.
  ///
  /// In en, this message translates to:
  /// **'Open on your birthday'**
  String get letterTitleBirthday;

  /// No description provided for @letterTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get letterTomorrow;

  /// No description provided for @letterInWeek.
  ///
  /// In en, this message translates to:
  /// **'In a week'**
  String get letterInWeek;

  /// No description provided for @letterInMonth.
  ///
  /// In en, this message translates to:
  /// **'In a month'**
  String get letterInMonth;

  /// No description provided for @letterInYear.
  ///
  /// In en, this message translates to:
  /// **'In a year'**
  String get letterInYear;

  /// No description provided for @letterOurFriends.
  ///
  /// In en, this message translates to:
  /// **'Our friendiversary 👯'**
  String get letterOurFriends;

  /// No description provided for @letterOurCouple.
  ///
  /// In en, this message translates to:
  /// **'Our anniversary 💞'**
  String get letterOurCouple;

  /// No description provided for @letterWhenHelp.
  ///
  /// In en, this message translates to:
  /// **'When should it open?'**
  String get letterWhenHelp;

  /// No description provided for @letterFuture.
  ///
  /// In en, this message translates to:
  /// **'Pick a moment in the future'**
  String get letterFuture;

  /// No description provided for @letterChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose when it opens'**
  String get letterChoose;

  /// No description provided for @letterSealed.
  ///
  /// In en, this message translates to:
  /// **'Sealed {emoji} opens {when}'**
  String letterSealed(String emoji, String when);

  /// No description provided for @letterEnvelope.
  ///
  /// In en, this message translates to:
  /// **'On the envelope'**
  String get letterEnvelope;

  /// No description provided for @letterYours.
  ///
  /// In en, this message translates to:
  /// **'Your letter'**
  String get letterYours;

  /// No description provided for @letterDear.
  ///
  /// In en, this message translates to:
  /// **'Dear {name},'**
  String letterDear(String name);

  /// No description provided for @letterPhoto.
  ///
  /// In en, this message translates to:
  /// **'Tuck a photo inside'**
  String get letterPhoto;

  /// No description provided for @letterWhen.
  ///
  /// In en, this message translates to:
  /// **'When does it open?'**
  String get letterWhen;

  /// No description provided for @letterPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get letterPickDate;

  /// No description provided for @letterSeal.
  ///
  /// In en, this message translates to:
  /// **'Seal the letter'**
  String get letterSeal;

  /// No description provided for @letterSealHint.
  ///
  /// In en, this message translates to:
  /// **'{name} will see the envelope, but not what’s inside, until it opens.'**
  String letterSealHint(String name);

  /// No description provided for @letterTitle.
  ///
  /// In en, this message translates to:
  /// **'Letter'**
  String get letterTitle;

  /// No description provided for @letterGone.
  ///
  /// In en, this message translates to:
  /// **'This letter is gone'**
  String get letterGone;

  /// No description provided for @letterGoneBody.
  ///
  /// In en, this message translates to:
  /// **'It was deleted, so there is nothing to open here.'**
  String get letterGoneBody;

  /// No description provided for @letterMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get letterMe;

  /// No description provided for @letterYoursFor.
  ///
  /// In en, this message translates to:
  /// **'Your letter for {name}'**
  String letterYoursFor(String name);

  /// No description provided for @letterDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete letter'**
  String get letterDelete;

  /// No description provided for @letterDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this letter?'**
  String get letterDeleteTitle;

  /// No description provided for @letterDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{name} won’t get it.'**
  String letterDeleteBody(String name);

  /// No description provided for @letterYou.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get letterYou;

  /// No description provided for @letterShare.
  ///
  /// In en, this message translates to:
  /// **'Share this letter'**
  String get letterShare;

  /// No description provided for @letterNoPeek.
  ///
  /// In en, this message translates to:
  /// **'No peeking! 🙈'**
  String get letterNoPeek;

  /// No description provided for @letterLeftDays.
  ///
  /// In en, this message translates to:
  /// **'{n} d'**
  String letterLeftDays(String n);

  /// No description provided for @letterLeftHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String letterLeftHours(String n);

  /// No description provided for @letterLeftMin.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String letterLeftMin(String n);

  /// No description provided for @letterSealedUntil.
  ///
  /// In en, this message translates to:
  /// **'Sealed until {date}'**
  String letterSealedUntil(String date);

  /// No description provided for @letterToGo.
  ///
  /// In en, this message translates to:
  /// **'{left} to go'**
  String letterToGo(String left);

  /// No description provided for @letterWritten.
  ///
  /// In en, this message translates to:
  /// **'Written {date}'**
  String letterWritten(String date);

  /// No description provided for @letterOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the letter'**
  String get letterOpen;

  /// No description provided for @letterShareText.
  ///
  /// In en, this message translates to:
  /// **'A letter that waited for its day {emoji}\nDuosy is an app for couples and best friends: write a letter now, and it opens on the day you choose. Try it with your person: {url}'**
  String letterShareText(String emoji, String url);

  /// No description provided for @letterSharePicture.
  ///
  /// In en, this message translates to:
  /// **'This is the picture people will see'**
  String get letterSharePicture;

  /// No description provided for @plusBanner.
  ///
  /// In en, this message translates to:
  /// **'Unlimited sends and more with Duosy Plus — for both of you ✨'**
  String get plusBanner;

  /// No description provided for @todoNewList.
  ///
  /// In en, this message translates to:
  /// **'New list'**
  String get todoNewList;

  /// No description provided for @todoEditList.
  ///
  /// In en, this message translates to:
  /// **'Edit list'**
  String get todoEditList;

  /// No description provided for @todoNewListHint.
  ///
  /// In en, this message translates to:
  /// **'Groceries, trip prep, the house… one list for each'**
  String get todoNewListHint;

  /// No description provided for @todoEditListHint.
  ///
  /// In en, this message translates to:
  /// **'Rename it or pick a new emoji'**
  String get todoEditListHint;

  /// No description provided for @todoListExample.
  ///
  /// In en, this message translates to:
  /// **'Groceries, Trip prep…'**
  String get todoListExample;

  /// No description provided for @commonEmoji.
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get commonEmoji;

  /// No description provided for @todoSaveList.
  ///
  /// In en, this message translates to:
  /// **'Save list'**
  String get todoSaveList;

  /// No description provided for @todoDeleteList.
  ///
  /// In en, this message translates to:
  /// **'Delete list'**
  String get todoDeleteList;

  /// No description provided for @commonDeleteNamed.
  ///
  /// In en, this message translates to:
  /// **'Delete “{title}”?'**
  String commonDeleteNamed(String title);

  /// No description provided for @todoDeleteListBody.
  ///
  /// In en, this message translates to:
  /// **'Its tasks are deleted too, for both of you.'**
  String get todoDeleteListBody;

  /// No description provided for @todoTitle.
  ///
  /// In en, this message translates to:
  /// **'Our to-dos'**
  String get todoTitle;

  /// No description provided for @todoNewTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get todoNewTask;

  /// No description provided for @todoEditTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get todoEditTask;

  /// No description provided for @todoForWho.
  ///
  /// In en, this message translates to:
  /// **'For you, for them, or for both of you'**
  String get todoForWho;

  /// No description provided for @todoShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show everything'**
  String get todoShowAll;

  /// No description provided for @todoShowMine.
  ///
  /// In en, this message translates to:
  /// **'Show only mine'**
  String get todoShowMine;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @todoToDo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get todoToDo;

  /// No description provided for @todoForYou.
  ///
  /// In en, this message translates to:
  /// **'{num} for you'**
  String todoForYou(String num);

  /// No description provided for @todoOverdueCount.
  ///
  /// In en, this message translates to:
  /// **'{num} overdue'**
  String todoOverdueCount(String num);

  /// No description provided for @todoAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done!'**
  String get todoAllDone;

  /// No description provided for @todoLeft.
  ///
  /// In en, this message translates to:
  /// **'{num} to do'**
  String todoLeft(String num);

  /// No description provided for @todoTeamwork.
  ///
  /// In en, this message translates to:
  /// **'Nothing left here. Nice teamwork 💜'**
  String get todoTeamwork;

  /// No description provided for @todoJustYours.
  ///
  /// In en, this message translates to:
  /// **'Just your tasks'**
  String get todoJustYours;

  /// No description provided for @todoTogether.
  ///
  /// In en, this message translates to:
  /// **'Tick them off together'**
  String get todoTogether;

  /// No description provided for @todoNoneYou.
  ///
  /// In en, this message translates to:
  /// **'Nothing for you!'**
  String get todoNoneYou;

  /// No description provided for @todoNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing to do!'**
  String get todoNone;

  /// No description provided for @todoNoneBody.
  ///
  /// In en, this message translates to:
  /// **'Add a task for yourself, for them, or for both of you.'**
  String get todoNoneBody;

  /// No description provided for @todoBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get todoBoth;

  /// No description provided for @todoFirst.
  ///
  /// In en, this message translates to:
  /// **'Add your first task'**
  String get todoFirst;

  /// No description provided for @commonAllDoneHere.
  ///
  /// In en, this message translates to:
  /// **'All done here'**
  String get commonAllDoneHere;

  /// No description provided for @todoTicked.
  ///
  /// In en, this message translates to:
  /// **'Everything on this list is ticked off'**
  String get todoTicked;

  /// No description provided for @todoDoneCount.
  ///
  /// In en, this message translates to:
  /// **'Done ({num})'**
  String todoDoneCount(String num);

  /// No description provided for @todoOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue · {date}'**
  String todoOverdue(String date);

  /// No description provided for @todoDoneBy.
  ///
  /// In en, this message translates to:
  /// **'Done by {name}'**
  String todoDoneBy(String name);

  /// No description provided for @todoMarkUndone.
  ///
  /// In en, this message translates to:
  /// **'Mark as not done'**
  String get todoMarkUndone;

  /// No description provided for @todoMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get todoMarkDone;

  /// No description provided for @todoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a task'**
  String get todoAdd;

  /// No description provided for @todoWeekend.
  ///
  /// In en, this message translates to:
  /// **'This weekend'**
  String get todoWeekend;

  /// No description provided for @todoWhat.
  ///
  /// In en, this message translates to:
  /// **'What needs doing?'**
  String get todoWhat;

  /// No description provided for @todoList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get todoList;

  /// No description provided for @todoWho.
  ///
  /// In en, this message translates to:
  /// **'Who’s on it?'**
  String get todoWho;

  /// No description provided for @commonWhen.
  ///
  /// In en, this message translates to:
  /// **'When?'**
  String get commonWhen;

  /// No description provided for @todoNoDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get todoNoDate;

  /// No description provided for @todoAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get todoAddTask;

  /// No description provided for @todoDeleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get todoDeleteTask;

  /// No description provided for @wishTitle.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishTitle;

  /// No description provided for @wishTogether.
  ///
  /// In en, this message translates to:
  /// **'Together'**
  String get wishTogether;

  /// No description provided for @wishGifts.
  ///
  /// In en, this message translates to:
  /// **'Gifts'**
  String get wishGifts;

  /// No description provided for @wishIdeas.
  ///
  /// In en, this message translates to:
  /// **'Ideas to try'**
  String get wishIdeas;

  /// No description provided for @wishNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get wishNothing;

  /// No description provided for @wishAddBelow.
  ///
  /// In en, this message translates to:
  /// **'Add one with the button below'**
  String get wishAddBelow;

  /// No description provided for @wishAllDone.
  ///
  /// In en, this message translates to:
  /// **'You did everything on this list together'**
  String get wishAllDone;

  /// No description provided for @wishTheirs.
  ///
  /// In en, this message translates to:
  /// **'{name} wishes for'**
  String wishTheirs(String name);

  /// No description provided for @wishHint.
  ///
  /// In en, this message translates to:
  /// **'Drop a hint that this list exists 😉'**
  String get wishHint;

  /// No description provided for @wishYours.
  ///
  /// In en, this message translates to:
  /// **'You wish for'**
  String get wishYours;

  /// No description provided for @wishAddLove.
  ///
  /// In en, this message translates to:
  /// **'Add things you’d love to get'**
  String get wishAddLove;

  /// No description provided for @wishOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you can edit them. {name} sees the list.'**
  String wishOnlyYou(String name);

  /// No description provided for @wishDreamsDone.
  ///
  /// In en, this message translates to:
  /// **'All dreams done!'**
  String get wishDreamsDone;

  /// No description provided for @wishToTry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 idea to try} other{{count} ideas to try}}'**
  String wishToTry(int count);

  /// No description provided for @wishPick.
  ///
  /// In en, this message translates to:
  /// **'Pick one and make it happen 💫'**
  String get wishPick;

  /// No description provided for @wishDoneSoFar.
  ///
  /// In en, this message translates to:
  /// **'{num} done together so far {emoji}'**
  String wishDoneSoFar(String num, String emoji);

  /// No description provided for @wishSecretTitle.
  ///
  /// In en, this message translates to:
  /// **'Secret gift list 🤫'**
  String get wishSecretTitle;

  /// No description provided for @wishSecretBody.
  ///
  /// In en, this message translates to:
  /// **'{name} can secretly mark a gift as “I’ll get this”. You’ll never see which ones.'**
  String wishSecretBody(String name);

  /// No description provided for @wishDream.
  ///
  /// In en, this message translates to:
  /// **'Dream up things to do'**
  String get wishDream;

  /// No description provided for @wishDreamBody.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{Restaurants to try, places to go, hangout ideas, experiences. Add them here and tick them off together.} other{Restaurants to try, places to go, date ideas, experiences. Add them here and tick them off together.}}'**
  String wishDreamBody(String kind);

  /// No description provided for @wishAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a wish'**
  String get wishAdd;

  /// No description provided for @wishOrStart.
  ///
  /// In en, this message translates to:
  /// **'Or start with…'**
  String get wishOrStart;

  /// No description provided for @wishDoneTogether.
  ///
  /// In en, this message translates to:
  /// **'Done together ({num})'**
  String wishDoneTogether(String num);

  /// No description provided for @wishClaimed.
  ///
  /// In en, this message translates to:
  /// **'You’re getting this 🤫'**
  String get wishClaimed;

  /// No description provided for @wishClaim.
  ///
  /// In en, this message translates to:
  /// **'I’ll get this'**
  String get wishClaim;

  /// No description provided for @wishGot.
  ///
  /// In en, this message translates to:
  /// **'Got it 🎉'**
  String get wishGot;

  /// No description provided for @wishDone.
  ///
  /// In en, this message translates to:
  /// **'Done ✓'**
  String get wishDone;

  /// No description provided for @wishIGot.
  ///
  /// In en, this message translates to:
  /// **'I got it'**
  String get wishIGot;

  /// No description provided for @wishWeDid.
  ///
  /// In en, this message translates to:
  /// **'We did it!'**
  String get wishWeDid;

  /// No description provided for @commonOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get commonOpenLink;

  /// No description provided for @wishAddGift.
  ///
  /// In en, this message translates to:
  /// **'Add a gift wish'**
  String get wishAddGift;

  /// No description provided for @wishDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this wish?'**
  String get wishDeleteTitle;

  /// No description provided for @commonRemovedBoth.
  ///
  /// In en, this message translates to:
  /// **'It’s removed for both of you.'**
  String get commonRemovedBoth;

  /// No description provided for @wishNewGift.
  ///
  /// In en, this message translates to:
  /// **'New gift wish'**
  String get wishNewGift;

  /// No description provided for @wishNew.
  ///
  /// In en, this message translates to:
  /// **'New wish'**
  String get wishNew;

  /// No description provided for @wishGiftIdea.
  ///
  /// In en, this message translates to:
  /// **'Gift idea'**
  String get wishGiftIdea;

  /// No description provided for @wishEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit wish'**
  String get wishEdit;

  /// No description provided for @wishKind.
  ///
  /// In en, this message translates to:
  /// **'What kind?'**
  String get wishKind;

  /// No description provided for @wishGiftForMe.
  ///
  /// In en, this message translates to:
  /// **'Gift for me'**
  String get wishGiftForMe;

  /// No description provided for @wishOnlyYouTitle.
  ///
  /// In en, this message translates to:
  /// **'Only you can edit it'**
  String get wishOnlyYouTitle;

  /// No description provided for @wishCanSay.
  ///
  /// In en, this message translates to:
  /// **'{name} can secretly say “I’ll get this”.'**
  String wishCanSay(String name);

  /// No description provided for @wishWhatGift.
  ///
  /// In en, this message translates to:
  /// **'What would you love to get?'**
  String get wishWhatGift;

  /// No description provided for @wishWhichRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Which restaurant?'**
  String get wishWhichRestaurant;

  /// No description provided for @wishWhereTo.
  ///
  /// In en, this message translates to:
  /// **'Where to?'**
  String get wishWhereTo;

  /// No description provided for @wishWhatIsIt.
  ///
  /// In en, this message translates to:
  /// **'What is it?'**
  String get wishWhatIsIt;

  /// No description provided for @wishNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (size, colour, why…)'**
  String get wishNotes;

  /// No description provided for @wishLink.
  ///
  /// In en, this message translates to:
  /// **'Link (optional)'**
  String get wishLink;

  /// No description provided for @wishPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (optional)'**
  String get wishPrice;

  /// No description provided for @wishAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to wishlist'**
  String get wishAddTo;

  /// No description provided for @dateWhat.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{What kind of hangout?} other{What kind of date?}}'**
  String dateWhat(String kind);

  /// No description provided for @datePickIdea.
  ///
  /// In en, this message translates to:
  /// **'Pick an idea, or plan one of your own'**
  String get datePickIdea;

  /// No description provided for @dateGoalHangout.
  ///
  /// In en, this message translates to:
  /// **'Your hangout goal'**
  String get dateGoalHangout;

  /// No description provided for @dateGoalDate.
  ///
  /// In en, this message translates to:
  /// **'Your date goal'**
  String get dateGoalDate;

  /// No description provided for @dateOftenHangout.
  ///
  /// In en, this message translates to:
  /// **'How often do you want to hang out?'**
  String get dateOftenHangout;

  /// No description provided for @dateOftenDate.
  ///
  /// In en, this message translates to:
  /// **'How often do you want a date night together?'**
  String get dateOftenDate;

  /// No description provided for @datePerWeek.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get datePerWeek;

  /// No description provided for @datePerMonth.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get datePerMonth;

  /// No description provided for @dateFewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer'**
  String get dateFewer;

  /// No description provided for @dateMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get dateMore;

  /// No description provided for @dateSaveGoal.
  ///
  /// In en, this message translates to:
  /// **'Save goal'**
  String get dateSaveGoal;

  /// No description provided for @dateRemoveGoal.
  ///
  /// In en, this message translates to:
  /// **'Remove goal'**
  String get dateRemoveGoal;

  /// No description provided for @dateHangouts.
  ///
  /// In en, this message translates to:
  /// **'Hangouts'**
  String get dateHangouts;

  /// No description provided for @dateNight.
  ///
  /// In en, this message translates to:
  /// **'Date night'**
  String get dateNight;

  /// No description provided for @dateThisMonth.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get dateThisMonth;

  /// No description provided for @dateHangoutsIn.
  ///
  /// In en, this message translates to:
  /// **'hangouts'**
  String get dateHangoutsIn;

  /// No description provided for @dateDatesIn.
  ///
  /// In en, this message translates to:
  /// **'dates'**
  String get dateDatesIn;

  /// No description provided for @dateSoFar.
  ///
  /// In en, this message translates to:
  /// **'dates so far'**
  String get dateSoFar;

  /// No description provided for @dateAvg.
  ///
  /// In en, this message translates to:
  /// **'avg rating'**
  String get dateAvg;

  /// No description provided for @dateHow.
  ///
  /// In en, this message translates to:
  /// **'How was it?'**
  String get dateHow;

  /// No description provided for @dateRate.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{Rate your hangout, just for you two} other{Rate your date, just for you two}}'**
  String dateRate(String kind);

  /// No description provided for @dateCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get dateCalendar;

  /// No description provided for @dateOurHangouts.
  ///
  /// In en, this message translates to:
  /// **'Our hangouts'**
  String get dateOurHangouts;

  /// No description provided for @dateOurDates.
  ///
  /// In en, this message translates to:
  /// **'Our dates'**
  String get dateOurDates;

  /// No description provided for @datePlanHangout.
  ///
  /// In en, this message translates to:
  /// **'Plan a hangout'**
  String get datePlanHangout;

  /// No description provided for @datePlanDate.
  ///
  /// In en, this message translates to:
  /// **'Plan a date'**
  String get datePlanDate;

  /// No description provided for @dateSetHangout.
  ///
  /// In en, this message translates to:
  /// **'Set a hangout goal'**
  String get dateSetHangout;

  /// No description provided for @dateSetDate.
  ///
  /// In en, this message translates to:
  /// **'Set a date-night goal'**
  String get dateSetDate;

  /// No description provided for @dateLikeOne.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{Like one hangout a week. We’ll keep track together.} other{Like one date a week. We’ll keep track together.}}'**
  String dateLikeOne(String kind);

  /// No description provided for @dateSetGoal.
  ///
  /// In en, this message translates to:
  /// **'Set goal'**
  String get dateSetGoal;

  /// No description provided for @dateReached.
  ///
  /// In en, this message translates to:
  /// **'{period, select, month{Goal reached this month! {emoji}} other{Goal reached this week! {emoji}}}'**
  String dateReached(String period, String emoji);

  /// No description provided for @datePlanned.
  ///
  /// In en, this message translates to:
  /// **'{period, select, month{{n} more planned this month} other{{n} more planned this week}}'**
  String datePlanned(String period, String n);

  /// No description provided for @dateToGo.
  ///
  /// In en, this message translates to:
  /// **'{period, select, month{{n} to go this month} other{{n} to go this week}}'**
  String dateToGo(String period, String n);

  /// No description provided for @dateStreak.
  ///
  /// In en, this message translates to:
  /// **'{period, select, month{🔥 {n} months in a row} other{🔥 {n} weeks in a row}}'**
  String dateStreak(String period, String n);

  /// No description provided for @dateGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangoutMonth{{count, plural, =1{1 hangout a month} other{{count} hangouts a month}}} hangoutWeek{{count, plural, =1{1 hangout a week} other{{count} hangouts a week}}} dateMonth{{count, plural, =1{1 date a month} other{{count} dates a month}}} other{{count, plural, =1{1 date a week} other{{count} dates a week}}}}'**
  String dateGoalLabel(String kind, int count);

  /// No description provided for @dateHearts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 heart} other{{count} hearts}}'**
  String dateHearts(int count);

  /// No description provided for @dateGreat.
  ///
  /// In en, this message translates to:
  /// **'Sounds like a great one {emoji}'**
  String dateGreat(String emoji);

  /// No description provided for @dateNoted.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Noted for next time'**
  String get dateNoted;

  /// No description provided for @dateNoneHangout.
  ///
  /// In en, this message translates to:
  /// **'No hangouts planned yet'**
  String get dateNoneHangout;

  /// No description provided for @dateNoneDate.
  ///
  /// In en, this message translates to:
  /// **'No dates planned yet'**
  String get dateNoneDate;

  /// No description provided for @datePutIn.
  ///
  /// In en, this message translates to:
  /// **'Pick an idea and put it in the calendar 💫'**
  String get datePutIn;

  /// No description provided for @dateFromWish.
  ///
  /// In en, this message translates to:
  /// **'From your wishlist'**
  String get dateFromWish;

  /// No description provided for @dateIdeas.
  ///
  /// In en, this message translates to:
  /// **'Ideas'**
  String get dateIdeas;

  /// No description provided for @dateOwn.
  ///
  /// In en, this message translates to:
  /// **'My own idea'**
  String get dateOwn;

  /// No description provided for @surTitle.
  ///
  /// In en, this message translates to:
  /// **'Surprise me'**
  String get surTitle;

  /// No description provided for @surFor.
  ///
  /// In en, this message translates to:
  /// **'Surprise {name}'**
  String surFor(String name);

  /// No description provided for @surForYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get surForYou;

  /// No description provided for @surUnwrapped.
  ///
  /// In en, this message translates to:
  /// **'Unwrapped'**
  String get surUnwrapped;

  /// No description provided for @surSent.
  ///
  /// In en, this message translates to:
  /// **'Sent by you'**
  String get surSent;

  /// No description provided for @surTheyUnwrapped.
  ///
  /// In en, this message translates to:
  /// **'{name} unwrapped it {emoji}'**
  String surTheyUnwrapped(String name, String emoji);

  /// No description provided for @surDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered {date}'**
  String surDelivered(String date);

  /// No description provided for @surArrives.
  ///
  /// In en, this message translates to:
  /// **'Arrives as a surprise {when}'**
  String surArrives(String when);

  /// No description provided for @surCallOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Call off this surprise?'**
  String get surCallOffTitle;

  /// No description provided for @surCallOffBody.
  ///
  /// In en, this message translates to:
  /// **'It won’t arrive. {name} never knew it was coming.'**
  String surCallOffBody(String name);

  /// No description provided for @surCallOff.
  ///
  /// In en, this message translates to:
  /// **'Call it off'**
  String get surCallOff;

  /// No description provided for @surCalledOff.
  ///
  /// In en, this message translates to:
  /// **'Called off'**
  String get surCalledOff;

  /// No description provided for @surSentYou.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a surprise!'**
  String surSentYou(String name);

  /// No description provided for @surTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to unwrap'**
  String get surTap;

  /// No description provided for @surFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name} {emoji}'**
  String surFrom(String name, String emoji);

  /// No description provided for @surHeartBack.
  ///
  /// In en, this message translates to:
  /// **'Send a heart back'**
  String get surHeartBack;

  /// No description provided for @surScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled 🤫 They won’t see it coming'**
  String get surScheduled;

  /// No description provided for @surSentToast.
  ///
  /// In en, this message translates to:
  /// **'Surprise sent 🎁'**
  String get surSentToast;

  /// No description provided for @surNoteFor.
  ///
  /// In en, this message translates to:
  /// **'A secret note for {name}…'**
  String surNoteFor(String name);

  /// No description provided for @surPickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Pick a photo'**
  String get surPickPhoto;

  /// No description provided for @surMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a message (optional)'**
  String get surMessage;

  /// No description provided for @surCompliment.
  ///
  /// In en, this message translates to:
  /// **'Write a compliment'**
  String get surCompliment;

  /// No description provided for @surOrPick.
  ///
  /// In en, this message translates to:
  /// **'Or pick one'**
  String get surOrPick;

  /// No description provided for @surNow.
  ///
  /// In en, this message translates to:
  /// **'Right now'**
  String get surNow;

  /// No description provided for @surThem.
  ///
  /// In en, this message translates to:
  /// **'Surprise them'**
  String get surThem;

  /// No description provided for @surRandom.
  ///
  /// In en, this message translates to:
  /// **'It arrives at a random moment in the next 24 hours. {name} won’t know when.'**
  String surRandom(String name);

  /// No description provided for @surStraight.
  ///
  /// In en, this message translates to:
  /// **'{name} gets it straight away.'**
  String surStraight(String name);

  /// No description provided for @surSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule the surprise'**
  String get surSchedule;

  /// No description provided for @surSend.
  ///
  /// In en, this message translates to:
  /// **'Send the surprise'**
  String get surSend;

  /// No description provided for @timeFriends.
  ///
  /// In en, this message translates to:
  /// **'Our friendship timeline'**
  String get timeFriends;

  /// No description provided for @timeLove.
  ///
  /// In en, this message translates to:
  /// **'Our love timeline'**
  String get timeLove;

  /// No description provided for @timeFriendsHint.
  ///
  /// In en, this message translates to:
  /// **'Add the moments that matter: the day you met, your first trip, the nights you still laugh about. Both of you can add and edit them.'**
  String get timeFriendsHint;

  /// No description provided for @timeLoveHint.
  ///
  /// In en, this message translates to:
  /// **'Add the moments that matter: your first conversation, first date, trips, the day everything changed. Both of you can add and edit them.'**
  String get timeLoveHint;

  /// No description provided for @timeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a moment'**
  String get timeAdd;

  /// No description provided for @timeDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this moment?'**
  String get timeDelete;

  /// No description provided for @commonGoneBoth.
  ///
  /// In en, this message translates to:
  /// **'It disappears for both of you.'**
  String get commonGoneBoth;

  /// No description provided for @timeEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit moment'**
  String get timeEdit;

  /// No description provided for @timeNew.
  ///
  /// In en, this message translates to:
  /// **'New moment'**
  String get timeNew;

  /// No description provided for @timeWhat.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get timeWhat;

  /// No description provided for @timeStory.
  ///
  /// In en, this message translates to:
  /// **'The story (optional)'**
  String get timeStory;

  /// No description provided for @timeAddOurs.
  ///
  /// In en, this message translates to:
  /// **'Add to our timeline'**
  String get timeAddOurs;

  /// No description provided for @timeTapDate.
  ///
  /// In en, this message translates to:
  /// **'Tap to change the date'**
  String get timeTapDate;

  /// No description provided for @togTitle.
  ///
  /// In en, this message translates to:
  /// **'Together'**
  String get togTitle;

  /// No description provided for @togQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question of the day'**
  String get togQuestion;

  /// No description provided for @togNewEvery.
  ///
  /// In en, this message translates to:
  /// **'A new question every morning'**
  String get togNewEvery;

  /// No description provided for @togRevealedAnswers.
  ///
  /// In en, this message translates to:
  /// **'Revealed — see both answers'**
  String get togRevealedAnswers;

  /// No description provided for @commonWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}'**
  String commonWaitingFor(String name);

  /// No description provided for @togKnowMe.
  ///
  /// In en, this message translates to:
  /// **'How well do you know me?'**
  String get togKnowMe;

  /// No description provided for @togGamesWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 game waiting for you} other{{count} games waiting for you}}'**
  String togGamesWaiting(int count);

  /// No description provided for @togAnswerSelf.
  ///
  /// In en, this message translates to:
  /// **'Answer about yourself, {name} guesses'**
  String togAnswerSelf(String name);

  /// No description provided for @togAdmirer.
  ///
  /// In en, this message translates to:
  /// **'Secret admirer'**
  String get togAdmirer;

  /// No description provided for @togAdmirerBody.
  ///
  /// In en, this message translates to:
  /// **'Send {name} an anonymous note or photo, reveal yourself later'**
  String togAdmirerBody(String name);

  /// No description provided for @togPast.
  ///
  /// In en, this message translates to:
  /// **'Past questions'**
  String get togPast;

  /// No description provided for @commonSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get commonSeeAll;

  /// No description provided for @togChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get togChat;

  /// No description provided for @togUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new message from {name}} other{{count} new messages from {name}}}'**
  String togUnread(int count, String name);

  /// No description provided for @togChatBody.
  ///
  /// In en, this message translates to:
  /// **'Messages, photos and voice notes, just for you two'**
  String get togChatBody;

  /// No description provided for @togNightRitual.
  ///
  /// In en, this message translates to:
  /// **'Goodnight ritual'**
  String get togNightRitual;

  /// No description provided for @togBothSaid.
  ///
  /// In en, this message translates to:
  /// **'You both said goodnight 💫'**
  String get togBothSaid;

  /// No description provided for @togSaidTurn.
  ///
  /// In en, this message translates to:
  /// **'{name} said goodnight. Your turn!'**
  String togSaidTurn(String name);

  /// No description provided for @togNightBody.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hug{Goodnight messages, best moments and a hug} other{Goodnight messages, best moments and a kiss}}'**
  String togNightBody(String kind);

  /// No description provided for @reasonsLove.
  ///
  /// In en, this message translates to:
  /// **'100 reasons I love you'**
  String get reasonsLove;

  /// No description provided for @reasonsSpecial.
  ///
  /// In en, this message translates to:
  /// **'100 reasons you’re special'**
  String get reasonsSpecial;

  /// No description provided for @togNewReason.
  ///
  /// In en, this message translates to:
  /// **'A new reason from {name} is waiting!'**
  String togNewReason(String name);

  /// No description provided for @togReasonsOf.
  ///
  /// In en, this message translates to:
  /// **'{num} of 100 from {name} · one opens every day'**
  String togReasonsOf(String num, String name);

  /// No description provided for @togLetters.
  ///
  /// In en, this message translates to:
  /// **'Letters from the future'**
  String get togLetters;

  /// No description provided for @togLetterOpened.
  ///
  /// In en, this message translates to:
  /// **'A letter just opened for you!'**
  String get togLetterOpened;

  /// No description provided for @togSealed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sealed letter waiting for you} other{{count} sealed letters waiting for you}}'**
  String togSealed(int count);

  /// No description provided for @togWriteLater.
  ///
  /// In en, this message translates to:
  /// **'Write something {name} can open later'**
  String togWriteLater(String name);

  /// No description provided for @togToUnwrap.
  ///
  /// In en, this message translates to:
  /// **'You have a surprise to unwrap!'**
  String get togToUnwrap;

  /// No description provided for @togSurBody.
  ///
  /// In en, this message translates to:
  /// **'Secret notes, photos, compliments and gifts'**
  String get togSurBody;

  /// No description provided for @togTimelineEmpty.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, friends{First chat, first trip, every big moment} other{First chat, first date, every big moment}}'**
  String togTimelineEmpty(String kind);

  /// No description provided for @togMoments.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 moment so far} other{{count} moments so far}}'**
  String togMoments(int count);

  /// No description provided for @shrineFriends.
  ///
  /// In en, this message translates to:
  /// **'Friendship shrine'**
  String get shrineFriends;

  /// No description provided for @shrineLove.
  ///
  /// In en, this message translates to:
  /// **'Love shrine'**
  String get shrineLove;

  /// No description provided for @togShrineBuilt.
  ///
  /// In en, this message translates to:
  /// **'{name} built a shrine for you ✨'**
  String togShrineBuilt(String name);

  /// No description provided for @togShrineBody.
  ///
  /// In en, this message translates to:
  /// **'A little space dedicated to {name}'**
  String togShrineBody(String name);

  /// No description provided for @alwaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Always with me'**
  String get alwaysTitle;

  /// No description provided for @togCalendar.
  ///
  /// In en, this message translates to:
  /// **'Our calendar'**
  String get togCalendar;

  /// No description provided for @togCalendarBody.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, friends{Hangouts, trips, birthdays and countdowns} other{Dates, trips, birthdays and countdowns}}'**
  String togCalendarBody(String kind);

  /// No description provided for @lowToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get lowToday;

  /// No description provided for @lowTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get lowTomorrow;

  /// No description provided for @inDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{in 1 day} other{in {count} days}}'**
  String inDays(int count);

  /// No description provided for @togGoalSoFar.
  ///
  /// In en, this message translates to:
  /// **'{period, select, month{{goal} · {n} so far this month} other{{goal} · {n} so far this week}}'**
  String togGoalSoFar(String period, String goal, String n);

  /// No description provided for @togNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {title}'**
  String togNext(String title);

  /// No description provided for @togPlanWith.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, friends{Plan a hangout with {name}, in person or online} other{Plan a date with {name}, in person or online}}'**
  String togPlanWith(String kind, String name);

  /// No description provided for @togTodosBody.
  ///
  /// In en, this message translates to:
  /// **'Shared lists for chores, trips and plans'**
  String get togTodosBody;

  /// No description provided for @togOpen.
  ///
  /// In en, this message translates to:
  /// **'{num} open'**
  String togOpen(String num);

  /// No description provided for @togOpenMine.
  ///
  /// In en, this message translates to:
  /// **'{num} open · {num2} for you'**
  String togOpenMine(String num, String num2);

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Our insights'**
  String get insightsTitle;

  /// No description provided for @togInsightsBody.
  ///
  /// In en, this message translates to:
  /// **'Milestones, moods and who does what'**
  String get togInsightsBody;

  /// No description provided for @togWishBody.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, friends{Gifts, restaurants, trips and hangout ideas} other{Gifts, restaurants, trips and date ideas}}'**
  String togWishBody(String kind);

  /// No description provided for @togWishes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 wish to make come true} other{{count} wishes to make come true}}'**
  String togWishes(int count);

  /// No description provided for @plantTitle.
  ///
  /// In en, this message translates to:
  /// **'Your plant'**
  String get plantTitle;

  /// No description provided for @togStreak.
  ///
  /// In en, this message translates to:
  /// **'🔥 {num} day streak · best {num2}'**
  String togStreak(String num, String num2);

  /// No description provided for @togNewMessages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new message} other{{count} new messages}}'**
  String togNewMessages(int count);

  /// No description provided for @commonFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String commonFrom(String name);

  /// No description provided for @togReadLetter.
  ///
  /// In en, this message translates to:
  /// **'Read your letter'**
  String get togReadLetter;

  /// No description provided for @togLetterFrom.
  ///
  /// In en, this message translates to:
  /// **'One from {name} just opened'**
  String togLetterFrom(String name);

  /// No description provided for @togUnwrap.
  ///
  /// In en, this message translates to:
  /// **'Unwrap your surprise'**
  String get togUnwrap;

  /// No description provided for @togIsToday.
  ///
  /// In en, this message translates to:
  /// **'It’s today'**
  String get togIsToday;

  /// No description provided for @togYourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn to play'**
  String get togYourTurn;

  /// No description provided for @togGamesWith.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 game with {name} waiting} other{{count} games with {name} waiting}}'**
  String togGamesWith(int count, String name);

  /// No description provided for @togAnswerToday.
  ///
  /// In en, this message translates to:
  /// **'Answer today’s question'**
  String get togAnswerToday;

  /// No description provided for @togNightBack.
  ///
  /// In en, this message translates to:
  /// **'Say goodnight back'**
  String get togNightBack;

  /// No description provided for @togAlready.
  ///
  /// In en, this message translates to:
  /// **'{name} already did'**
  String togAlready(String name);

  /// No description provided for @togOpenReason.
  ///
  /// In en, this message translates to:
  /// **'Open today’s reason'**
  String get togOpenReason;

  /// No description provided for @togNewOne.
  ///
  /// In en, this message translates to:
  /// **'A new one from {name}'**
  String togNewOne(String name);

  /// No description provided for @togTodosFor.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 to-do for you} other{{count} to-dos for you}}'**
  String togTodosFor(int count);

  /// No description provided for @togSharedList.
  ///
  /// In en, this message translates to:
  /// **'On your shared list'**
  String get togSharedList;

  /// No description provided for @togSayMiss.
  ///
  /// In en, this message translates to:
  /// **'Say how much you miss {name}'**
  String togSayMiss(String name);

  /// No description provided for @togSecond.
  ///
  /// In en, this message translates to:
  /// **'It takes a second'**
  String get togSecond;

  /// No description provided for @togForToday.
  ///
  /// In en, this message translates to:
  /// **'For today'**
  String get togForToday;

  /// No description provided for @togPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get togPlay;

  /// No description provided for @togLove.
  ///
  /// In en, this message translates to:
  /// **'Love'**
  String get togLove;

  /// No description provided for @togPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get togPlan;

  /// No description provided for @togBothPick.
  ///
  /// In en, this message translates to:
  /// **'Both pick how much, then reveal together'**
  String get togBothPick;

  /// No description provided for @togWhoMore.
  ///
  /// In en, this message translates to:
  /// **'Revealed — see who misses who more'**
  String get togWhoMore;

  /// No description provided for @togWaitDots.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}…'**
  String togWaitDots(String name);

  /// No description provided for @togAnswered.
  ///
  /// In en, this message translates to:
  /// **'{name} answered. Your turn!'**
  String togAnswered(String name);

  /// No description provided for @togHowMiss.
  ///
  /// In en, this message translates to:
  /// **'How much do you miss me?'**
  String get togHowMiss;

  /// No description provided for @togCollect.
  ///
  /// In en, this message translates to:
  /// **'Answered questions will collect here.'**
  String get togCollect;

  /// No description provided for @togDayStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Day Streak} other{{count} Days Streak}}'**
  String togDayStreak(int count);

  /// No description provided for @togStartStreak.
  ///
  /// In en, this message translates to:
  /// **'Start a streak'**
  String get togStartStreak;

  /// No description provided for @togBestFreezes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Best {best} · 1 freeze left} other{Best {best} · {count} freezes left}}'**
  String togBestFreezes(int count, String best);

  /// No description provided for @togBothSend.
  ///
  /// In en, this message translates to:
  /// **'Both send something today to begin'**
  String get togBothSend;

  /// No description provided for @togFreezeCovered.
  ///
  /// In en, this message translates to:
  /// **'❄️ A freeze covered {days}'**
  String togFreezeCovered(String days);

  /// No description provided for @commonAnd.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b}'**
  String commonAnd(String a, String b);

  /// No description provided for @togCoveredBy.
  ///
  /// In en, this message translates to:
  /// **'{num}, covered by a freeze'**
  String togCoveredBy(String num);

  /// No description provided for @plantStreak.
  ///
  /// In en, this message translates to:
  /// **'🔥 {num} day streak'**
  String plantStreak(String num);

  /// No description provided for @plantBest.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get plantBest;

  /// No description provided for @plantStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get plantStage;

  /// No description provided for @plantFreezes.
  ///
  /// In en, this message translates to:
  /// **'Freezes left'**
  String get plantFreezes;

  /// No description provided for @plantToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get plantToday;

  /// No description provided for @plantYou.
  ///
  /// In en, this message translates to:
  /// **'You interacted'**
  String get plantYou;

  /// No description provided for @plantThem.
  ///
  /// In en, this message translates to:
  /// **'{name} interacted'**
  String plantThem(String name);

  /// No description provided for @plantCounts.
  ///
  /// In en, this message translates to:
  /// **'Sending something, a heart tap, or answering the daily question all count. A day counts when you both show up before midnight.'**
  String get plantCounts;

  /// No description provided for @plantFreezesTitle.
  ///
  /// In en, this message translates to:
  /// **'Streak freezes'**
  String get plantFreezesTitle;

  /// No description provided for @plantRefills.
  ///
  /// In en, this message translates to:
  /// **'Refills {date}'**
  String plantRefills(String date);

  /// No description provided for @plantFreezeBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You get 1 freeze a month{extra}. If a day is missed, one is used automatically and your streak is kept. Unused freezes don’t carry over.} other{You get {count} freezes a month{extra}. If a day is missed, one is used automatically and your streak is kept. Unused freezes don’t carry over.}}'**
  String plantFreezeBody(int count, String extra);

  /// No description provided for @plantWithPlus.
  ///
  /// In en, this message translates to:
  /// **' (3 with Plus)'**
  String get plantWithPlus;

  /// No description provided for @plantGetMore.
  ///
  /// In en, this message translates to:
  /// **'Get more freezes with Plus'**
  String get plantGetMore;

  /// No description provided for @plantMilestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get plantMilestones;

  /// No description provided for @commonYear1.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get commonYear1;

  /// No description provided for @plantYears.
  ///
  /// In en, this message translates to:
  /// **'🌸 {num} years'**
  String plantYears(String num);

  /// No description provided for @plantHow.
  ///
  /// In en, this message translates to:
  /// **'How does the plant work?'**
  String get plantHow;

  /// No description provided for @plantThirsty.
  ///
  /// In en, this message translates to:
  /// **'Your plant is thirsty. Both of you interact today to revive it 💧'**
  String get plantThirsty;

  /// No description provided for @plantBloomKeep.
  ///
  /// In en, this message translates to:
  /// **'Full bloom 🌸 Keep your streak going together'**
  String get plantBloomKeep;

  /// No description provided for @plantBloomLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Bloom year {year}: 1 more day to go 🌸} other{Bloom year {year}: {count} more days to go 🌸}}'**
  String plantBloomLeft(int count, String year);

  /// No description provided for @plantUntil.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more day until it grows into a {stage}} other{{count} more days until it grows into a {stage}}}'**
  String plantUntil(int count, String stage);

  /// No description provided for @lowYesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get lowYesterday;

  /// No description provided for @plantEnded.
  ///
  /// In en, this message translates to:
  /// **'Your {num}-day streak ended {day}'**
  String plantEnded(String num, String day);

  /// No description provided for @plantEndedBody.
  ///
  /// In en, this message translates to:
  /// **'No freeze was left. Your plant kept its size and your best streak is saved. Both show up today to revive it.'**
  String get plantEndedBody;

  /// No description provided for @plantCovered.
  ///
  /// In en, this message translates to:
  /// **'A freeze covered {day}'**
  String plantCovered(String day);

  /// No description provided for @plantCoveredBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody lost anything: your {num}-day streak is safe.'**
  String plantCoveredBody(String num);

  /// No description provided for @plantTodayCounts.
  ///
  /// In en, this message translates to:
  /// **'Today counts!'**
  String get plantTodayCounts;

  /// No description provided for @plantComeBack.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow to make it {num} days.'**
  String plantComeBack(String num);

  /// No description provided for @plantBothNeed.
  ///
  /// In en, this message translates to:
  /// **'Both of you still need to show up.'**
  String get plantBothNeed;

  /// No description provided for @plantTheyIn.
  ///
  /// In en, this message translates to:
  /// **'{name} is in. Your turn!'**
  String plantTheyIn(String name);

  /// No description provided for @plantYouIn.
  ///
  /// In en, this message translates to:
  /// **'You’re in. Waiting for {name}.'**
  String plantYouIn(String name);

  /// No description provided for @plantRevive.
  ///
  /// In en, this message translates to:
  /// **'Revive your plant today'**
  String get plantRevive;

  /// No description provided for @plantStart.
  ///
  /// In en, this message translates to:
  /// **'Start your streak today'**
  String get plantStart;

  /// No description provided for @plantTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left today'**
  String plantTimeLeft(String time);

  /// No description provided for @plantHm.
  ///
  /// In en, this message translates to:
  /// **'{num}h {num2}m'**
  String plantHm(String num, String num2);

  /// No description provided for @plantM.
  ///
  /// In en, this message translates to:
  /// **'{num}m'**
  String plantM(String num);

  /// No description provided for @plantRisky.
  ///
  /// In en, this message translates to:
  /// **'{who} No freezes left: if today is missed, the streak ends.'**
  String plantRisky(String who);

  /// No description provided for @plantSafe.
  ///
  /// In en, this message translates to:
  /// **'{who} If today is missed, a freeze is used automatically.'**
  String plantSafe(String who);

  /// No description provided for @plantG1.
  ///
  /// In en, this message translates to:
  /// **'Show up every day, both of you'**
  String get plantG1;

  /// No description provided for @plantG1b.
  ///
  /// In en, this message translates to:
  /// **'Send a photo, note or voice, tap the heart, or answer the daily question. A day counts once you AND {name} have done one of these before midnight.'**
  String plantG1b(String name);

  /// No description provided for @plantG2.
  ///
  /// In en, this message translates to:
  /// **'Your streak grows by one each day'**
  String get plantG2;

  /// No description provided for @plantG2b.
  ///
  /// In en, this message translates to:
  /// **'Doing more on the same day doesn’t add more. One day together = +1.'**
  String get plantG2b;

  /// No description provided for @plantG3.
  ///
  /// In en, this message translates to:
  /// **'The plant grows at milestones'**
  String get plantG3;

  /// No description provided for @plantG3b.
  ///
  /// In en, this message translates to:
  /// **'1, 3, 7, 14, 30, 60 and 100 days, then full bloom at 1 year (365 days). It never shrinks.'**
  String get plantG3b;

  /// No description provided for @plantG4.
  ///
  /// In en, this message translates to:
  /// **'A reminder at 8 pm'**
  String get plantG4;

  /// No description provided for @plantG4b.
  ///
  /// In en, this message translates to:
  /// **'If your streak is running and someone hasn’t shown up yet, they get a gentle nudge.'**
  String get plantG4b;

  /// No description provided for @plantG5.
  ///
  /// In en, this message translates to:
  /// **'Missed a day? A freeze saves you'**
  String get plantG5;

  /// No description provided for @plantG5b.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, plus{A freeze is used automatically and your streak is kept (it just doesn’t grow that day). You get 3 freezes each month. They refill on the 1st and don’t carry over.} other{A freeze is used automatically and your streak is kept (it just doesn’t grow that day). You get 1 freeze (3 with Plus) each month. They refill on the 1st and don’t carry over.}}'**
  String plantG5b(String kind);

  /// No description provided for @plantG6.
  ///
  /// In en, this message translates to:
  /// **'No freezes left? The plant gets thirsty'**
  String get plantG6;

  /// No description provided for @plantG6b.
  ///
  /// In en, this message translates to:
  /// **'The streak goes back to 0 and the plant wilts. It never dies and keeps its size, and your best streak is saved. Show up together the next day to revive it. It grows again once your new streak reaches its next milestone.'**
  String get plantG6b;

  /// No description provided for @plantG7.
  ///
  /// In en, this message translates to:
  /// **'After one year: bloom years'**
  String get plantG7;

  /// No description provided for @plantG7b.
  ///
  /// In en, this message translates to:
  /// **'At 365 days the plant is in full bloom. Keep going and every extra year together earns a bloom year: 2 years at 730 days, 3 years at 1,095 days and so on. You both get a notification on each one.'**
  String get plantG7b;

  /// No description provided for @plantHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How your plant works'**
  String get plantHowTitle;

  /// No description provided for @plantHowBody.
  ///
  /// In en, this message translates to:
  /// **'You grow it together, one day at a time.'**
  String get plantHowBody;

  /// No description provided for @commonGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// No description provided for @plantThirstyStage.
  ///
  /// In en, this message translates to:
  /// **'💧 Thirsty {stage}'**
  String plantThirstyStage(String stage);

  /// No description provided for @plantBloomYear.
  ///
  /// In en, this message translates to:
  /// **'🌸 Full bloom · year {num}'**
  String plantBloomYear(String num);

  /// No description provided for @plantStageOf.
  ///
  /// In en, this message translates to:
  /// **'Stage {num} · {stage}'**
  String plantStageOf(String num, String stage);

  /// No description provided for @gameGuessed.
  ///
  /// In en, this message translates to:
  /// **'Guessed {guess}'**
  String gameGuessed(String guess);

  /// No description provided for @gameAnswer5.
  ///
  /// In en, this message translates to:
  /// **'Answer 5 questions about yourself'**
  String get gameAnswer5;

  /// No description provided for @gameSwap.
  ///
  /// In en, this message translates to:
  /// **'{name} tries to guess your answers. Then swap!'**
  String gameSwap(String name);

  /// No description provided for @gameStart.
  ///
  /// In en, this message translates to:
  /// **'Start a new game'**
  String get gameStart;

  /// No description provided for @gameMine.
  ///
  /// In en, this message translates to:
  /// **'My questions'**
  String get gameMine;

  /// No description provided for @gameWriteOwn.
  ///
  /// In en, this message translates to:
  /// **'Write your own'**
  String get gameWriteOwn;

  /// No description provided for @gameWritten.
  ///
  /// In en, this message translates to:
  /// **'{num} written'**
  String gameWritten(String num);

  /// No description provided for @gameSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get gameSchedule;

  /// No description provided for @gameNone.
  ///
  /// In en, this message translates to:
  /// **'No games yet.'**
  String get gameNone;

  /// No description provided for @gameAboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get gameAboutYou;

  /// No description provided for @gameAbout.
  ///
  /// In en, this message translates to:
  /// **'About {name}'**
  String gameAbout(String name);

  /// No description provided for @gameYourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn'**
  String get gameYourTurn;

  /// No description provided for @gameScores.
  ///
  /// In en, this message translates to:
  /// **'Your scores'**
  String get gameScores;

  /// No description provided for @gameCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 game} other{{count} games}}'**
  String gameCount(int count);

  /// No description provided for @gamePerfect.
  ///
  /// In en, this message translates to:
  /// **'{num} perfect'**
  String gamePerfect(String num);

  /// No description provided for @gameYouKnow.
  ///
  /// In en, this message translates to:
  /// **'You know {name}'**
  String gameYouKnow(String name);

  /// No description provided for @gameKnowsYou.
  ///
  /// In en, this message translates to:
  /// **'{name} knows you'**
  String gameKnowsYou(String name);

  /// No description provided for @gameSAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer about yourself'**
  String get gameSAnswer;

  /// No description provided for @gameSWaitAnswer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to answer'**
  String gameSWaitAnswer(String name);

  /// No description provided for @gameSGuess.
  ///
  /// In en, this message translates to:
  /// **'Guess {name}’s answers'**
  String gameSGuess(String name);

  /// No description provided for @gameSWaitGuess.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to guess'**
  String gameSWaitGuess(String name);

  /// No description provided for @gameSScore.
  ///
  /// In en, this message translates to:
  /// **'Score {num}/{total}'**
  String gameSScore(String num, String total);

  /// No description provided for @gameSExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired · nobody played for 2 days'**
  String get gameSExpired;

  /// No description provided for @gameSYou.
  ///
  /// In en, this message translates to:
  /// **'You cancelled it'**
  String get gameSYou;

  /// No description provided for @gameSThey.
  ///
  /// In en, this message translates to:
  /// **'{name} cancelled it'**
  String gameSThey(String name);

  /// No description provided for @commonOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get commonOff;

  /// No description provided for @commonSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get commonSoon;

  /// No description provided for @commonTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get commonTomorrow;

  /// No description provided for @gameNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {when}'**
  String gameNext(String when);

  /// No description provided for @gameNextAboutYou.
  ///
  /// In en, this message translates to:
  /// **'Next: {when} · about you'**
  String gameNextAboutYou(String when);

  /// No description provided for @gameNextAbout.
  ///
  /// In en, this message translates to:
  /// **'Next: {when} · about {name}'**
  String gameNextAbout(String when, String name);

  /// No description provided for @gameChatIScored.
  ///
  /// In en, this message translates to:
  /// **'🎯 How well do you know me? I scored {num}/{total} about {name}. {verdict}'**
  String gameChatIScored(String num, String total, String name, String verdict);

  /// No description provided for @gameChatTheyScored.
  ///
  /// In en, this message translates to:
  /// **'🎯 How well do you know me? {name} scored {num}/{total} about me. {verdict}'**
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  );

  /// No description provided for @gameSent.
  ///
  /// In en, this message translates to:
  /// **'Sent to the chat'**
  String get gameSent;

  /// No description provided for @gameCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this game?'**
  String get gameCancelTitle;

  /// No description provided for @gameCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody gets a score. You can start a new one any time.'**
  String get gameCancelBody;

  /// No description provided for @gameCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel game'**
  String get gameCancel;

  /// No description provided for @gameKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep playing'**
  String get gameKeep;

  /// No description provided for @gameNotFound.
  ///
  /// In en, this message translates to:
  /// **'Game not found'**
  String get gameNotFound;

  /// No description provided for @gameNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been from an earlier pairing.'**
  String get gameNotFoundBody;

  /// No description provided for @gameExpired.
  ///
  /// In en, this message translates to:
  /// **'This game expired'**
  String get gameExpired;

  /// No description provided for @gameCancelled.
  ///
  /// In en, this message translates to:
  /// **'Game cancelled'**
  String get gameCancelled;

  /// No description provided for @commonSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get commonSending;

  /// No description provided for @gameGuessesSent.
  ///
  /// In en, this message translates to:
  /// **'Guesses sent'**
  String get gameGuessesSent;

  /// No description provided for @gameGetting.
  ///
  /// In en, this message translates to:
  /// **'Getting your score…'**
  String get gameGetting;

  /// No description provided for @gameAllAnswered.
  ///
  /// In en, this message translates to:
  /// **'All answered'**
  String get gameAllAnswered;

  /// No description provided for @gameSendThem.
  ///
  /// In en, this message translates to:
  /// **'Send them, or go back to change your last one.'**
  String get gameSendThem;

  /// No description provided for @gameSendMine.
  ///
  /// In en, this message translates to:
  /// **'Send my answers'**
  String get gameSendMine;

  /// No description provided for @gameChangeLast.
  ///
  /// In en, this message translates to:
  /// **'Change my last answer'**
  String get gameChangeLast;

  /// No description provided for @gameAsked.
  ///
  /// In en, this message translates to:
  /// **'{name} asked you ✍️'**
  String gameAsked(String name);

  /// No description provided for @gameWhatSay.
  ///
  /// In en, this message translates to:
  /// **'What would {name} say?'**
  String gameWhatSay(String name);

  /// No description provided for @gamePrev.
  ///
  /// In en, this message translates to:
  /// **'Previous question'**
  String get gamePrev;

  /// No description provided for @gameLeaveGuess.
  ///
  /// In en, this message translates to:
  /// **'You can leave, the game stays open. We’ll let you know when {name} has guessed.'**
  String gameLeaveGuess(String name);

  /// No description provided for @gameLeaveTurn.
  ///
  /// In en, this message translates to:
  /// **'You can leave, the game stays open. We’ll let you know when it’s your turn to guess.'**
  String get gameLeaveTurn;

  /// No description provided for @gameLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave for now'**
  String get gameLeave;

  /// No description provided for @gameV1.
  ///
  /// In en, this message translates to:
  /// **'Soulmates! {emoji}'**
  String gameV1(String emoji);

  /// No description provided for @gameV2.
  ///
  /// In en, this message translates to:
  /// **'Nearly perfect ✨'**
  String get gameV2;

  /// No description provided for @gameV3.
  ///
  /// In en, this message translates to:
  /// **'Pretty close 😊'**
  String get gameV3;

  /// No description provided for @gameV4.
  ///
  /// In en, this message translates to:
  /// **'Room to learn 😅'**
  String get gameV4;

  /// No description provided for @gameV5.
  ///
  /// In en, this message translates to:
  /// **'Time for a deep talk 🙈'**
  String get gameV5;

  /// No description provided for @gameYouScored.
  ///
  /// In en, this message translates to:
  /// **'You scored'**
  String get gameYouScored;

  /// No description provided for @gameTheyScored.
  ///
  /// In en, this message translates to:
  /// **'{name} scored'**
  String gameTheyScored(String name);

  /// No description provided for @gameAnswers.
  ///
  /// In en, this message translates to:
  /// **'The answers'**
  String get gameAnswers;

  /// No description provided for @gameShare.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get gameShare;

  /// No description provided for @gameShareText.
  ///
  /// In en, this message translates to:
  /// **'How well do we know each other? We played on Duosy, an app for couples and best friends. Try it with your person: {link}'**
  String gameShareText(String link);

  /// No description provided for @gameToChat.
  ///
  /// In en, this message translates to:
  /// **'Send to chat'**
  String get gameToChat;

  /// No description provided for @gameAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again — your turn to answer'**
  String get gameAgain;

  /// No description provided for @gsWhich.
  ///
  /// In en, this message translates to:
  /// **'Which questions?'**
  String get gsWhich;

  /// No description provided for @gsGuesses.
  ///
  /// In en, this message translates to:
  /// **'Your partner guesses your answers.'**
  String get gsGuesses;

  /// No description provided for @gs5of100.
  ///
  /// In en, this message translates to:
  /// **'5 of our 100 questions, new ones each time'**
  String get gs5of100;

  /// No description provided for @gsWriteFirst.
  ///
  /// In en, this message translates to:
  /// **'Write your own questions first'**
  String get gsWriteFirst;

  /// No description provided for @gsUpTo5.
  ///
  /// In en, this message translates to:
  /// **'Pick up to 5 of yours. Ours fill the rest'**
  String get gsUpTo5;

  /// No description provided for @gs2plus3.
  ///
  /// In en, this message translates to:
  /// **'2 of yours + 3 of ours'**
  String get gs2plus3;

  /// No description provided for @gsWriteOne.
  ///
  /// In en, this message translates to:
  /// **'Write a question of your own first'**
  String get gsWriteOne;

  /// No description provided for @gsPickUpTo.
  ///
  /// In en, this message translates to:
  /// **'Pick up to {num}'**
  String gsPickUpTo(String num);

  /// No description provided for @gsPicked.
  ///
  /// In en, this message translates to:
  /// **'{num} picked · {num2} of ours make it 5'**
  String gsPicked(String num, String num2);

  /// No description provided for @gsPicked5.
  ///
  /// In en, this message translates to:
  /// **'5 picked · all yours'**
  String get gsPicked5;

  /// No description provided for @gsPickOne.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one'**
  String get gsPickOne;

  /// No description provided for @gsStart.
  ///
  /// In en, this message translates to:
  /// **'Start game'**
  String get gsStart;

  /// No description provided for @gsNew.
  ///
  /// In en, this message translates to:
  /// **'New question'**
  String get gsNew;

  /// No description provided for @gsAskSelf.
  ///
  /// In en, this message translates to:
  /// **'Ask about yourself'**
  String get gsAskSelf;

  /// No description provided for @gsAskSelfBody.
  ///
  /// In en, this message translates to:
  /// **'Write questions only you know the answer to. {name} guesses them in a game.'**
  String gsAskSelfBody(String name);

  /// No description provided for @gsOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you can see these. {name} meets them in a game.'**
  String gsOnlyYou(String name);

  /// No description provided for @gsTapTrue.
  ///
  /// In en, this message translates to:
  /// **'Now tap the answer that’s true for you'**
  String get gsTapTrue;

  /// No description provided for @gsWriteQ.
  ///
  /// In en, this message translates to:
  /// **'Write the question'**
  String get gsWriteQ;

  /// No description provided for @gsFillAll.
  ///
  /// In en, this message translates to:
  /// **'Fill in every option'**
  String get gsFillAll;

  /// No description provided for @gsTapAnswer.
  ///
  /// In en, this message translates to:
  /// **'Tap the answer that’s true for you'**
  String get gsTapAnswer;

  /// No description provided for @gsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this question?'**
  String get gsDelete;

  /// No description provided for @gsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It won’t come up in games any more.'**
  String get gsDeleteBody;

  /// No description provided for @gsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit question'**
  String get gsEdit;

  /// No description provided for @gsIdea.
  ///
  /// In en, this message translates to:
  /// **'Need an idea? Tap one'**
  String get gsIdea;

  /// No description provided for @gsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get gsQuestion;

  /// No description provided for @gsOptions.
  ///
  /// In en, this message translates to:
  /// **'Options · tap the one that’s true for you'**
  String get gsOptions;

  /// No description provided for @gsHasToGuess.
  ///
  /// In en, this message translates to:
  /// **'{name} has to guess it.'**
  String gsHasToGuess(String name);

  /// No description provided for @gsAddOption.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get gsAddOption;

  /// No description provided for @gsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add question'**
  String get gsAdd;

  /// No description provided for @gsPickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one day'**
  String get gsPickDay;

  /// No description provided for @gsWillArrive.
  ///
  /// In en, this message translates to:
  /// **'Games will arrive {days} at {time}'**
  String gsWillArrive(String days, String time);

  /// No description provided for @gsOff.
  ///
  /// In en, this message translates to:
  /// **'Schedule turned off'**
  String get gsOff;

  /// No description provided for @gsTitle.
  ///
  /// In en, this message translates to:
  /// **'Game schedule'**
  String get gsTitle;

  /// No description provided for @gsAuto.
  ///
  /// In en, this message translates to:
  /// **'Send games automatically'**
  String get gsAuto;

  /// No description provided for @gsTurns.
  ///
  /// In en, this message translates to:
  /// **'Taking turns: about you, then about {name}.'**
  String gsTurns(String name);

  /// No description provided for @gsDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get gsDays;

  /// No description provided for @gsEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get gsEveryDay;

  /// No description provided for @gsTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get gsTime;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @gsQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get gsQuestions;

  /// No description provided for @gs5short.
  ///
  /// In en, this message translates to:
  /// **'5 of our 100 questions'**
  String get gs5short;

  /// No description provided for @gsEach.
  ///
  /// In en, this message translates to:
  /// **'Each person’s own questions (ours if they have none)'**
  String get gsEach;

  /// No description provided for @gs2their.
  ///
  /// In en, this message translates to:
  /// **'2 of their own + 3 of ours'**
  String get gs2their;

  /// No description provided for @gsWaits.
  ///
  /// In en, this message translates to:
  /// **'A new game waits until the last one is finished.'**
  String get gsWaits;

  /// No description provided for @gsMyAnswer.
  ///
  /// In en, this message translates to:
  /// **'This is my answer'**
  String get gsMyAnswer;

  /// No description provided for @gsOption.
  ///
  /// In en, this message translates to:
  /// **'Option {num}'**
  String gsOption(String num);

  /// No description provided for @gsRemoveOption.
  ///
  /// In en, this message translates to:
  /// **'Remove option'**
  String get gsRemoveOption;

  /// No description provided for @missTitle.
  ///
  /// In en, this message translates to:
  /// **'Miss-o-meter'**
  String get missTitle;

  /// No description provided for @missPast.
  ///
  /// In en, this message translates to:
  /// **'Past days'**
  String get missPast;

  /// No description provided for @missHow.
  ///
  /// In en, this message translates to:
  /// **'How much do you miss {name} today?'**
  String missHow(String name);

  /// No description provided for @missAlready.
  ///
  /// In en, this message translates to:
  /// **'{name} already answered 👀 Your turn!'**
  String missAlready(String name);

  /// No description provided for @missSecret.
  ///
  /// In en, this message translates to:
  /// **'Your answer stays secret until {name} answers too'**
  String missSecret(String name);

  /// No description provided for @missLock.
  ///
  /// In en, this message translates to:
  /// **'Lock in my answer'**
  String get missLock;

  /// No description provided for @missLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked in: {num}% {emoji}'**
  String missLocked(String num, String emoji);

  /// No description provided for @missWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to answer. You’ll both see the results at the same time.'**
  String missWaiting(String name);

  /// No description provided for @missSync.
  ///
  /// In en, this message translates to:
  /// **'Perfectly in sync {emoji} You miss each other just the same.'**
  String missSync(String emoji);

  /// No description provided for @missWin.
  ///
  /// In en, this message translates to:
  /// **'You win this round — you miss {name} more 🥺'**
  String missWin(String name);

  /// No description provided for @missTheyMore.
  ///
  /// In en, this message translates to:
  /// **'{name} misses you more today 🥺'**
  String missTheyMore(String name);

  /// No description provided for @missIn.
  ///
  /// In en, this message translates to:
  /// **'The results are in!'**
  String get missIn;

  /// No description provided for @missTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Come back tomorrow for a new round'**
  String get missTomorrow;

  /// No description provided for @missPillYou.
  ///
  /// In en, this message translates to:
  /// **'You {num}% {emoji}'**
  String missPillYou(String num, String emoji);

  /// No description provided for @missPill.
  ///
  /// In en, this message translates to:
  /// **'{name} {num}% {emoji}'**
  String missPill(String name, String num, String emoji);

  /// No description provided for @qYear.
  ///
  /// In en, this message translates to:
  /// **'Year {num}'**
  String qYear(String num);

  /// No description provided for @qDay.
  ///
  /// In en, this message translates to:
  /// **'Day {num}'**
  String qDay(String num);

  /// No description provided for @qDayOf.
  ///
  /// In en, this message translates to:
  /// **'Day {num} of {total}'**
  String qDayOf(String num, String total);

  /// No description provided for @qYearDay.
  ///
  /// In en, this message translates to:
  /// **'Year {num} · Day {num2} of {total}'**
  String qYearDay(String num, String num2, String total);

  /// No description provided for @qCount.
  ///
  /// In en, this message translates to:
  /// **'{num} questions'**
  String qCount(String num);

  /// No description provided for @qUpdated.
  ///
  /// In en, this message translates to:
  /// **'Answer updated'**
  String get qUpdated;

  /// No description provided for @qShare.
  ///
  /// In en, this message translates to:
  /// **'Our question of the day on Duosy {emoji}\nIt’s an app for couples and best friends: a new question every day, and you see each other’s answers once you’ve both replied. Try it with your person: {link}'**
  String qShare(String emoji, String link);

  /// No description provided for @qChangePack.
  ///
  /// In en, this message translates to:
  /// **'Change question pack'**
  String get qChangePack;

  /// No description provided for @qStillOpen.
  ///
  /// In en, this message translates to:
  /// **'STILL OPEN FROM YESTERDAY'**
  String get qStillOpen;

  /// No description provided for @qOfDay.
  ///
  /// In en, this message translates to:
  /// **'QUESTION OF THE DAY'**
  String get qOfDay;

  /// No description provided for @qEarlier.
  ///
  /// In en, this message translates to:
  /// **'{name} answered this earlier — answer to unlock'**
  String qEarlier(String name);

  /// No description provided for @qAnswered.
  ///
  /// In en, this message translates to:
  /// **'{name} answered — answer to unlock'**
  String qAnswered(String name);

  /// No description provided for @qHint.
  ///
  /// In en, this message translates to:
  /// **'Your answer… only revealed when you both answer'**
  String get qHint;

  /// No description provided for @qUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update my answer'**
  String get qUpdate;

  /// No description provided for @qEditMine.
  ///
  /// In en, this message translates to:
  /// **'Edit my answer'**
  String get qEditMine;

  /// No description provided for @qNudge.
  ///
  /// In en, this message translates to:
  /// **'Nudge {name}'**
  String qNudge(String name);

  /// No description provided for @qNudged.
  ///
  /// In en, this message translates to:
  /// **'Nudged {name} {emoji}'**
  String qNudged(String name, String emoji);

  /// No description provided for @qReacted.
  ///
  /// In en, this message translates to:
  /// **'Reacted {emoji}'**
  String qReacted(String emoji);

  /// No description provided for @qShareCard.
  ///
  /// In en, this message translates to:
  /// **'Share this card'**
  String get qShareCard;

  /// No description provided for @qStayOpen.
  ///
  /// In en, this message translates to:
  /// **'Unanswered questions stay open for a few days.'**
  String get qStayOpen;

  /// No description provided for @qArrives.
  ///
  /// In en, this message translates to:
  /// **'A new question arrives every morning.'**
  String get qArrives;

  /// No description provided for @qReact.
  ///
  /// In en, this message translates to:
  /// **'React {emoji}'**
  String qReact(String emoji);

  /// No description provided for @qNoPast.
  ///
  /// In en, this message translates to:
  /// **'No past questions yet'**
  String get qNoPast;

  /// No description provided for @qNoPastBody.
  ///
  /// In en, this message translates to:
  /// **'Answer together each day to build your collection.'**
  String get qNoPastBody;

  /// No description provided for @q18.
  ///
  /// In en, this message translates to:
  /// **'Are you 18 or older?'**
  String get q18;

  /// No description provided for @q18Body.
  ///
  /// In en, this message translates to:
  /// **'The Spicy pack contains mature questions for adults.'**
  String get q18Body;

  /// No description provided for @q18Ok.
  ///
  /// In en, this message translates to:
  /// **'I’m 18+'**
  String get q18Ok;

  /// No description provided for @qConfirmToo.
  ///
  /// In en, this message translates to:
  /// **'{name} needs to confirm too'**
  String qConfirmToo(String name);

  /// No description provided for @qConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'{pack} is for adults, so you both confirm you’re 18+. We’ll ask {name} to pick it too.'**
  String qConfirmBody(String pack, String name);

  /// No description provided for @qAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask {name}'**
  String qAsk(String name);

  /// No description provided for @qAskedNow.
  ///
  /// In en, this message translates to:
  /// **'Asked {name} 🌶️'**
  String qAskedNow(String name);

  /// No description provided for @qConfirmed.
  ///
  /// In en, this message translates to:
  /// **'{name} has confirmed. Pick {pack} again.'**
  String qConfirmed(String name, String pack);

  /// No description provided for @qNight.
  ///
  /// In en, this message translates to:
  /// **'It’s night for {name}. Try again in their morning.'**
  String qNight(String name);

  /// No description provided for @qAlreadyAsked.
  ///
  /// In en, this message translates to:
  /// **'You already asked {name} today.'**
  String qAlreadyAsked(String name);

  /// No description provided for @qPackNext.
  ///
  /// In en, this message translates to:
  /// **'{pack} starts with your next question'**
  String qPackNext(String pack);

  /// No description provided for @qPackOn.
  ///
  /// In en, this message translates to:
  /// **'{pack} pack selected'**
  String qPackOn(String pack);

  /// No description provided for @qPacks.
  ///
  /// In en, this message translates to:
  /// **'Question packs'**
  String get qPacks;

  /// No description provided for @qPacksBody.
  ///
  /// In en, this message translates to:
  /// **'What kind of questions you two get'**
  String get qPacksBody;

  /// No description provided for @gnTitle.
  ///
  /// In en, this message translates to:
  /// **'Goodnight'**
  String get gnTitle;

  /// No description provided for @gnSweet.
  ///
  /// In en, this message translates to:
  /// **'Sweet dreams, you two 💫'**
  String get gnSweet;

  /// No description provided for @gnTime.
  ///
  /// In en, this message translates to:
  /// **'Time to say goodnight'**
  String get gnTime;

  /// No description provided for @gnBoth.
  ///
  /// In en, this message translates to:
  /// **'You both said goodnight tonight.'**
  String get gnBoth;

  /// No description provided for @gnShare.
  ///
  /// In en, this message translates to:
  /// **'Share the best part of your day with {name}.'**
  String gnShare(String name);

  /// No description provided for @gnEarly.
  ///
  /// In en, this message translates to:
  /// **'The ritual is for the evening, but you can say goodnight early.'**
  String get gnEarly;

  /// No description provided for @gnNotYet.
  ///
  /// In en, this message translates to:
  /// **'{name} hasn’t said goodnight yet'**
  String gnNotYet(String name);

  /// No description provided for @gnWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}’s goodnight…'**
  String gnWaiting(String name);

  /// No description provided for @gnPast.
  ///
  /// In en, this message translates to:
  /// **'Past nights'**
  String get gnPast;

  /// No description provided for @gnP1.
  ///
  /// In en, this message translates to:
  /// **'Sweet dreams 💤'**
  String get gnP1;

  /// No description provided for @gnP2.
  ///
  /// In en, this message translates to:
  /// **'Goodnight, my friend 🌙'**
  String get gnP2;

  /// No description provided for @gnP3.
  ///
  /// In en, this message translates to:
  /// **'Goodnight, love you 🌙'**
  String get gnP3;

  /// No description provided for @gnP4.
  ///
  /// In en, this message translates to:
  /// **'Can’t wait for tomorrow ✨'**
  String get gnP4;

  /// No description provided for @gnP5.
  ///
  /// In en, this message translates to:
  /// **'Sleep tight 🧸'**
  String get gnP5;

  /// No description provided for @gnMic.
  ///
  /// In en, this message translates to:
  /// **'Allow the microphone to record a voice note'**
  String get gnMic;

  /// No description provided for @gnNoRecord.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t start recording'**
  String get gnNoRecord;

  /// No description provided for @gnSent.
  ///
  /// In en, this message translates to:
  /// **'Goodnight sent 🌙'**
  String get gnSent;

  /// No description provided for @gnYours.
  ///
  /// In en, this message translates to:
  /// **'Your goodnight'**
  String get gnYours;

  /// No description provided for @gnFor.
  ///
  /// In en, this message translates to:
  /// **'Goodnight message for {name}'**
  String gnFor(String name);

  /// No description provided for @gnBest.
  ///
  /// In en, this message translates to:
  /// **'Best moment of my day'**
  String get gnBest;

  /// No description provided for @gnSmile.
  ///
  /// In en, this message translates to:
  /// **'Something that made you smile today'**
  String get gnSmile;

  /// No description provided for @gnRemoveVoice.
  ///
  /// In en, this message translates to:
  /// **'Remove voice note'**
  String get gnRemoveVoice;

  /// No description provided for @gnVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice note'**
  String get gnVoice;

  /// No description provided for @gnIncluded.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hug{Hug included {emoji}} other{Kiss included {emoji}}}'**
  String gnIncluded(String kind, String emoji);

  /// No description provided for @gnAddKiss.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hug{Add a goodnight hug} other{Add a goodnight kiss}}'**
  String gnAddKiss(String kind);

  /// No description provided for @gnSay.
  ///
  /// In en, this message translates to:
  /// **'Say goodnight'**
  String get gnSay;

  /// No description provided for @gnBestMoment.
  ///
  /// In en, this message translates to:
  /// **'✨ Best moment'**
  String get gnBestMoment;

  /// No description provided for @rsByYou.
  ///
  /// In en, this message translates to:
  /// **'Written by you'**
  String get rsByYou;

  /// No description provided for @rsNone.
  ///
  /// In en, this message translates to:
  /// **'No reasons yet'**
  String get rsNone;

  /// No description provided for @rsNoneBody.
  ///
  /// In en, this message translates to:
  /// **'When {name} writes reasons for you, one opens here every day.'**
  String rsNoneBody(String name);

  /// No description provided for @rsSoFar.
  ///
  /// In en, this message translates to:
  /// **'Your reasons so far'**
  String get rsSoFar;

  /// No description provided for @rsOf.
  ///
  /// In en, this message translates to:
  /// **'{num} of {total} reasons'**
  String rsOf(String num, String total);

  /// No description provided for @rsMore.
  ///
  /// In en, this message translates to:
  /// **'{name} has more to write ✍️'**
  String rsMore(String name);

  /// No description provided for @rsWaiting.
  ///
  /// In en, this message translates to:
  /// **'{num} waiting · next {when}'**
  String rsWaiting(String num, String when);

  /// No description provided for @rsHere.
  ///
  /// In en, this message translates to:
  /// **'Reason #{num} is here!'**
  String rsHere(String num);

  /// No description provided for @rsTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to open it'**
  String get rsTap;

  /// No description provided for @rsI1.
  ///
  /// In en, this message translates to:
  /// **'The way you…'**
  String get rsI1;

  /// No description provided for @rsI2.
  ///
  /// In en, this message translates to:
  /// **'You always…'**
  String get rsI2;

  /// No description provided for @rsI3.
  ///
  /// In en, this message translates to:
  /// **'I love it when you…'**
  String get rsI3;

  /// No description provided for @rsI4.
  ///
  /// In en, this message translates to:
  /// **'You make me feel…'**
  String get rsI4;

  /// No description provided for @rsI5.
  ///
  /// In en, this message translates to:
  /// **'Nobody else can…'**
  String get rsI5;

  /// No description provided for @rsToast.
  ///
  /// In en, this message translates to:
  /// **'{when} for {name} {emoji}'**
  String rsToast(String when, String name, String emoji);

  /// No description provided for @rsFirst.
  ///
  /// In en, this message translates to:
  /// **'Write your first reason'**
  String get rsFirst;

  /// No description provided for @rsFirstBody.
  ///
  /// In en, this message translates to:
  /// **'Add as many as you like, up to 100. {name} gets one every morning.'**
  String rsFirstBody(String name);

  /// No description provided for @rsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a reason'**
  String get rsAdd;

  /// No description provided for @rsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this reason?'**
  String get rsDelete;

  /// No description provided for @rsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{name} won’t get it.'**
  String rsDeleteBody(String name);

  /// No description provided for @rsWritten.
  ///
  /// In en, this message translates to:
  /// **'{num} of {total} written · {num2} read by {name}'**
  String rsWritten(String num, String total, String num2, String name);

  /// No description provided for @rsRead.
  ///
  /// In en, this message translates to:
  /// **'Read by {name} ✓'**
  String rsRead(String name);

  /// No description provided for @rsDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered, not read yet'**
  String get rsDelivered;

  /// No description provided for @rsNumber.
  ///
  /// In en, this message translates to:
  /// **'Reason #{num}'**
  String rsNumber(String num);

  /// No description provided for @rsWhy.
  ///
  /// In en, this message translates to:
  /// **'Why are they special?'**
  String get rsWhy;

  /// No description provided for @rsAddBtn.
  ///
  /// In en, this message translates to:
  /// **'Add reason'**
  String get rsAddBtn;

  /// No description provided for @shFor.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String shFor(String name);

  /// No description provided for @shMade.
  ///
  /// In en, this message translates to:
  /// **'Made for you by {name}'**
  String shMade(String name);

  /// No description provided for @shBestie.
  ///
  /// In en, this message translates to:
  /// **'For {name}, my bestie'**
  String shBestie(String name);

  /// No description provided for @shWithLove.
  ///
  /// In en, this message translates to:
  /// **'For {name}, with love'**
  String shWithLove(String name);

  /// No description provided for @shNotBuilt.
  ///
  /// In en, this message translates to:
  /// **'{name} hasn’t built your shrine yet'**
  String shNotBuilt(String name);

  /// No description provided for @shBuildHint.
  ///
  /// In en, this message translates to:
  /// **'Build one for them first. Maybe they’ll take the hint 😉'**
  String get shBuildHint;

  /// No description provided for @shBuild.
  ///
  /// In en, this message translates to:
  /// **'Build theirs'**
  String get shBuild;

  /// No description provided for @shFavTitle.
  ///
  /// In en, this message translates to:
  /// **'A favourite thing'**
  String get shFavTitle;

  /// No description provided for @shFavSub.
  ///
  /// In en, this message translates to:
  /// **'What is it about them?'**
  String get shFavSub;

  /// No description provided for @shFav.
  ///
  /// In en, this message translates to:
  /// **'Favourite {thing}'**
  String shFav(String thing);

  /// No description provided for @shTheirFav.
  ///
  /// In en, this message translates to:
  /// **'Their favourite {thing}'**
  String shTheirFav(String thing);

  /// No description provided for @shWriteHere.
  ///
  /// In en, this message translates to:
  /// **'Write it here'**
  String get shWriteHere;

  /// No description provided for @shMessage.
  ///
  /// In en, this message translates to:
  /// **'A message for them'**
  String get shMessage;

  /// No description provided for @shHeart.
  ///
  /// In en, this message translates to:
  /// **'Something from the heart'**
  String get shHeart;

  /// No description provided for @shName.
  ///
  /// In en, this message translates to:
  /// **'Name your shrine'**
  String get shName;

  /// No description provided for @shRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove this photo?'**
  String get shRemovePhoto;

  /// No description provided for @shLeaves.
  ///
  /// In en, this message translates to:
  /// **'It leaves the shrine.'**
  String get shLeaves;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get commonRemove;

  /// No description provided for @commonPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get commonPhotos;

  /// No description provided for @shAddUpTo.
  ///
  /// In en, this message translates to:
  /// **'Add up to {num} photos of them'**
  String shAddUpTo(String num);

  /// No description provided for @shPhotosOf.
  ///
  /// In en, this message translates to:
  /// **'{num} of {total} photos'**
  String shPhotosOf(String num, String total);

  /// No description provided for @shFavs.
  ///
  /// In en, this message translates to:
  /// **'Favourite things'**
  String get shFavs;

  /// No description provided for @shFavsBody.
  ///
  /// In en, this message translates to:
  /// **'Their favourite song, food, place…'**
  String get shFavsBody;

  /// No description provided for @shMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get shMessages;

  /// No description provided for @shMessagesBody.
  ///
  /// In en, this message translates to:
  /// **'Leave little messages to read anytime'**
  String get shMessagesBody;

  /// No description provided for @shMemories.
  ///
  /// In en, this message translates to:
  /// **'Shared memories'**
  String get shMemories;

  /// No description provided for @shMemoriesBody.
  ///
  /// In en, this message translates to:
  /// **'Pin favourite memories you sent each other'**
  String get shMemoriesBody;

  /// No description provided for @shLongPress.
  ///
  /// In en, this message translates to:
  /// **'Long-press anything to remove it. Your person sees this shrine in their “From you” tab.'**
  String get shLongPress;

  /// No description provided for @shNoPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get shNoPhotos;

  /// No description provided for @shNoMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get shNoMessages;

  /// No description provided for @shNoPinned.
  ///
  /// In en, this message translates to:
  /// **'No memories pinned yet'**
  String get shNoPinned;

  /// No description provided for @commonRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get commonRename;

  /// No description provided for @shTheme.
  ///
  /// In en, this message translates to:
  /// **'{name} theme'**
  String shTheme(String name);

  /// No description provided for @shPin.
  ///
  /// In en, this message translates to:
  /// **'Pin a memory'**
  String get shPin;

  /// No description provided for @shPinBody.
  ///
  /// In en, this message translates to:
  /// **'Pick one you sent each other'**
  String get shPinBody;

  /// No description provided for @shNoMemories.
  ///
  /// In en, this message translates to:
  /// **'No memories yet'**
  String get shNoMemories;

  /// No description provided for @inOnDuosy.
  ///
  /// In en, this message translates to:
  /// **'on Duosy'**
  String get inOnDuosy;

  /// No description provided for @inTogether.
  ///
  /// In en, this message translates to:
  /// **'together'**
  String get inTogether;

  /// No description provided for @inFriendship.
  ///
  /// In en, this message translates to:
  /// **'of friendship'**
  String get inFriendship;

  /// No description provided for @tallyTogether.
  ///
  /// In en, this message translates to:
  /// **'together'**
  String get tallyTogether;

  /// No description provided for @tallyFriends.
  ///
  /// In en, this message translates to:
  /// **'as friends'**
  String get tallyFriends;

  /// No description provided for @inWeeks.
  ///
  /// In en, this message translates to:
  /// **'Time together, week by week'**
  String get inWeeks;

  /// No description provided for @inWho.
  ///
  /// In en, this message translates to:
  /// **'Who does what'**
  String get inWho;

  /// No description provided for @inMood.
  ///
  /// In en, this message translates to:
  /// **'Mood, last 2 weeks'**
  String get inMood;

  /// No description provided for @inNumbers.
  ///
  /// In en, this message translates to:
  /// **'By the numbers'**
  String get inNumbers;

  /// No description provided for @inMoments.
  ///
  /// In en, this message translates to:
  /// **'Memorable moments'**
  String get inMoments;

  /// No description provided for @inStreak.
  ///
  /// In en, this message translates to:
  /// **'{num} day streak · best {num2}'**
  String inStreak(String num, String num2);

  /// No description provided for @inTaps.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, friends{{count, plural, =1{1 heart tap} other{{count} heart taps}}} other{{count, plural, =1{1 love tap} other{{count} love taps}}}}'**
  String inTaps(String kind, int count);

  /// No description provided for @inConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected on Duosy'**
  String get inConnected;

  /// No description provided for @inFirstPhoto.
  ///
  /// In en, this message translates to:
  /// **'First photo'**
  String get inFirstPhoto;

  /// No description provided for @inSendOne.
  ///
  /// In en, this message translates to:
  /// **'Send one!'**
  String get inSendOne;

  /// No description provided for @in7.
  ///
  /// In en, this message translates to:
  /// **'7-day streak'**
  String get in7;

  /// No description provided for @in30.
  ///
  /// In en, this message translates to:
  /// **'30-day streak'**
  String get in30;

  /// No description provided for @in100.
  ///
  /// In en, this message translates to:
  /// **'100-day streak'**
  String get in100;

  /// No description provided for @inYear.
  ///
  /// In en, this message translates to:
  /// **'A whole year'**
  String get inYear;

  /// No description provided for @inBloom.
  ///
  /// In en, this message translates to:
  /// **'Full bloom!'**
  String get inBloom;

  /// No description provided for @in100Mem.
  ///
  /// In en, this message translates to:
  /// **'100 shared memories'**
  String get in100Mem;

  /// No description provided for @inFirstHang.
  ///
  /// In en, this message translates to:
  /// **'First hangout planned & done'**
  String get inFirstHang;

  /// No description provided for @inFirstDate.
  ///
  /// In en, this message translates to:
  /// **'First date planned & done'**
  String get inFirstDate;

  /// No description provided for @inPlanOne.
  ///
  /// In en, this message translates to:
  /// **'Plan one'**
  String get inPlanOne;

  /// No description provided for @inFirstLetter.
  ///
  /// In en, this message translates to:
  /// **'First letter opened'**
  String get inFirstLetter;

  /// No description provided for @inWriteOne.
  ///
  /// In en, this message translates to:
  /// **'Write one'**
  String get inWriteOne;

  /// No description provided for @in25.
  ///
  /// In en, this message translates to:
  /// **'25 reasons revealed'**
  String get in25;

  /// No description provided for @in50.
  ///
  /// In en, this message translates to:
  /// **'50 daily questions'**
  String get in50;

  /// No description provided for @inReached.
  ///
  /// In en, this message translates to:
  /// **'{num} of {total} reached'**
  String inReached(String num, String total);

  /// No description provided for @inOffline.
  ///
  /// In en, this message translates to:
  /// **'This needs the internet. Check your connection, then tap to try again.'**
  String get inOffline;

  /// No description provided for @inCounting.
  ///
  /// In en, this message translates to:
  /// **'Counting'**
  String get inCounting;

  /// No description provided for @inShared.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 thing shared in 8 weeks} other{{count} things shared in 8 weeks}}'**
  String inShared(int count);

  /// No description provided for @inSharedWhat.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, friends{Photos, notes, messages, letters, goodnights and finished to-dos} other{Photos, notes, messages, love notes, goodnights and finished to-dos}}'**
  String inSharedWhat(String kind);

  /// No description provided for @inBar.
  ///
  /// In en, this message translates to:
  /// **'{name}: {num}'**
  String inBar(String name, String num);

  /// No description provided for @inW1.
  ///
  /// In en, this message translates to:
  /// **'Photos & notes'**
  String get inW1;

  /// No description provided for @inW2.
  ///
  /// In en, this message translates to:
  /// **'Chat messages'**
  String get inW2;

  /// No description provided for @inW3.
  ///
  /// In en, this message translates to:
  /// **'Reasons, letters & surprises'**
  String get inW3;

  /// No description provided for @inW4.
  ///
  /// In en, this message translates to:
  /// **'Goodnights'**
  String get inW4;

  /// No description provided for @inW5.
  ///
  /// In en, this message translates to:
  /// **'To-dos finished'**
  String get inW5;

  /// No description provided for @inWNone.
  ///
  /// In en, this message translates to:
  /// **'Start sharing and you’ll see who does what here.'**
  String get inWNone;

  /// No description provided for @inMoodNone.
  ///
  /// In en, this message translates to:
  /// **'Set your mood each day and your trends show up here 😊'**
  String get inMoodNone;

  /// No description provided for @inCommonYou.
  ///
  /// In en, this message translates to:
  /// **'Your most common mood: {mood}'**
  String inCommonYou(String mood);

  /// No description provided for @inCommon.
  ///
  /// In en, this message translates to:
  /// **'{name}’s most common mood: {mood}'**
  String inCommon(String name, String mood);

  /// No description provided for @inN1.
  ///
  /// In en, this message translates to:
  /// **'photos, notes & doodles'**
  String get inN1;

  /// No description provided for @inN2.
  ///
  /// In en, this message translates to:
  /// **'heart taps'**
  String get inN2;

  /// No description provided for @inN3.
  ///
  /// In en, this message translates to:
  /// **'love taps'**
  String get inN3;

  /// No description provided for @inN4.
  ///
  /// In en, this message translates to:
  /// **'questions answered together'**
  String get inN4;

  /// No description provided for @inN5.
  ///
  /// In en, this message translates to:
  /// **'average quiz score'**
  String get inN5;

  /// No description provided for @inN6.
  ///
  /// In en, this message translates to:
  /// **'miss-o-meter (you · {name})'**
  String inN6(String name);

  /// No description provided for @inAvg.
  ///
  /// In en, this message translates to:
  /// **'{what} · {avg} ❤️ avg'**
  String inAvg(String what, String avg);

  /// No description provided for @inN7.
  ///
  /// In en, this message translates to:
  /// **'nights you both said goodnight'**
  String get inN7;

  /// No description provided for @inN8.
  ///
  /// In en, this message translates to:
  /// **'reasons, letters & surprises'**
  String get inN8;

  /// No description provided for @inMomentsNone.
  ///
  /// In en, this message translates to:
  /// **'React to photos and add moments to your timeline to see them here.'**
  String get inMomentsNone;

  /// No description provided for @clSpeaker.
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get clSpeaker;

  /// No description provided for @clPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get clPhone;

  /// No description provided for @clHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Headphones'**
  String get clHeadphones;

  /// No description provided for @clBusy.
  ///
  /// In en, this message translates to:
  /// **'{name} is busy'**
  String clBusy(String name);

  /// No description provided for @clLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left today'**
  String clLeft(String time);

  /// No description provided for @clGoChat.
  ///
  /// In en, this message translates to:
  /// **'Go to chat (the call keeps going)'**
  String get clGoChat;

  /// No description provided for @clOffline.
  ///
  /// In en, this message translates to:
  /// **'{name}’s phone may be offline'**
  String clOffline(String name);

  /// No description provided for @clMuted.
  ///
  /// In en, this message translates to:
  /// **'{name} muted'**
  String clMuted(String name);

  /// No description provided for @clWeakYou.
  ///
  /// In en, this message translates to:
  /// **'Your connection is weak'**
  String get clWeakYou;

  /// No description provided for @clWeak.
  ///
  /// In en, this message translates to:
  /// **'{name}’s connection is weak'**
  String clWeak(String name);

  /// No description provided for @clSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get clSettings;

  /// No description provided for @clPath.
  ///
  /// In en, this message translates to:
  /// **'Permissions › Microphone › Allow'**
  String get clPath;

  /// No description provided for @clUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get clUnmute;

  /// No description provided for @clMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get clMute;

  /// No description provided for @clEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get clEnd;

  /// No description provided for @haOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Duosy, so calls can’t ring. Turn them on, then calls pop up on top.'**
  String get haOff;

  /// No description provided for @haFull.
  ///
  /// In en, this message translates to:
  /// **'Android needs your OK to show a call on top of the screen and on the lock screen. Turn on “Allow full screen notifications” for Duosy.'**
  String get haFull;

  /// No description provided for @haQuiet.
  ///
  /// In en, this message translates to:
  /// **'Calls are set to arrive quietly. In “Incoming calls”, turn on pop-up (or set it to Urgent).'**
  String get haQuiet;

  /// No description provided for @haFloat.
  ///
  /// In en, this message translates to:
  /// **'On this phone new apps can’t pop up until you allow it. In “Incoming calls”, turn on “Floating notifications” / “Banners” (and lock screen), so calls show on top.'**
  String get haFloat;

  /// No description provided for @haFine.
  ///
  /// In en, this message translates to:
  /// **'Calls should already pop up on top. If one didn’t, check “Incoming calls” in Duosy’s notification settings.'**
  String get haFine;

  /// No description provided for @haTitle.
  ///
  /// In en, this message translates to:
  /// **'Let calls pop up'**
  String get haTitle;

  /// No description provided for @haHint.
  ///
  /// In en, this message translates to:
  /// **'Open Settings › Notifications › Duosy › Incoming calls'**
  String get haHint;

  /// No description provided for @ocSemantics.
  ///
  /// In en, this message translates to:
  /// **'Call with {name}, {status}. Tap to return to the call.'**
  String ocSemantics(String name, String status);

  /// No description provided for @ocTap.
  ///
  /// In en, this message translates to:
  /// **'Tap to return'**
  String get ocTap;

  /// No description provided for @pwCalls.
  ///
  /// In en, this message translates to:
  /// **'1 hour of calls a day'**
  String get pwCalls;

  /// No description provided for @pwPhotos.
  ///
  /// In en, this message translates to:
  /// **'Unlimited photos, notes & doodles'**
  String get pwPhotos;

  /// No description provided for @pwPacks.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, couple{All question packs — deep talk, long distance, spicy} other{All question packs — deep talk, long distance}}'**
  String pwPacks(String kind);

  /// No description provided for @pwCountdowns.
  ///
  /// In en, this message translates to:
  /// **'Unlimited countdowns'**
  String get pwCountdowns;

  /// No description provided for @pwMemories.
  ///
  /// In en, this message translates to:
  /// **'Every memory, forever'**
  String get pwMemories;

  /// No description provided for @pwThemes.
  ///
  /// In en, this message translates to:
  /// **'All widget themes & sticker packs'**
  String get pwThemes;

  /// No description provided for @pwFreezes.
  ///
  /// In en, this message translates to:
  /// **'3 streak freezes a month'**
  String get pwFreezes;

  /// No description provided for @pwH1.
  ///
  /// In en, this message translates to:
  /// **'Hear each other every day'**
  String get pwH1;

  /// No description provided for @pwH2.
  ///
  /// In en, this message translates to:
  /// **'Keep the love flowing'**
  String get pwH2;

  /// No description provided for @pwH3.
  ///
  /// In en, this message translates to:
  /// **'Count down to everything'**
  String get pwH3;

  /// No description provided for @pwH4.
  ///
  /// In en, this message translates to:
  /// **'Keep every memory'**
  String get pwH4;

  /// No description provided for @pwH5.
  ///
  /// In en, this message translates to:
  /// **'Unlock every question pack'**
  String get pwH5;

  /// No description provided for @pwH6.
  ///
  /// In en, this message translates to:
  /// **'Make your widget yours'**
  String get pwH6;

  /// No description provided for @pwWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Duosy Plus ✨ — {name} has it too'**
  String pwWelcome(String name);

  /// No description provided for @pwOne.
  ///
  /// In en, this message translates to:
  /// **'One subscription for both you and {name}.'**
  String pwOne(String name);

  /// No description provided for @pwYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get pwYearly;

  /// No description provided for @pwPerYear.
  ///
  /// In en, this message translates to:
  /// **'/ year'**
  String get pwPerYear;

  /// No description provided for @pwNote.
  ///
  /// In en, this message translates to:
  /// **'{price} / month · save 50%'**
  String pwNote(String price);

  /// No description provided for @pwBest.
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get pwBest;

  /// No description provided for @pwMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get pwMonthly;

  /// No description provided for @pwPerMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get pwPerMonth;

  /// No description provided for @pwCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime'**
  String get pwCancel;

  /// No description provided for @pwHave.
  ///
  /// In en, this message translates to:
  /// **'You and {name} have Duosy Plus {emoji}'**
  String pwHave(String name, String emoji);

  /// No description provided for @pwManage.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get pwManage;

  /// No description provided for @pwDemoTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Demo: turn Plus off'**
  String get pwDemoTurnOff;

  /// No description provided for @pwSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get pwSubscribe;

  /// No description provided for @pwPriceYear.
  ///
  /// In en, this message translates to:
  /// **'{price}/year. Cancel anytime in Google Play.'**
  String pwPriceYear(String price);

  /// No description provided for @pwPriceMonth.
  ///
  /// In en, this message translates to:
  /// **'{price}/month. Cancel anytime in Google Play.'**
  String pwPriceMonth(String price);

  /// No description provided for @pwRestoring.
  ///
  /// In en, this message translates to:
  /// **'Restoring purchases…'**
  String get pwRestoring;

  /// No description provided for @pwRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get pwRestore;

  /// No description provided for @pwOn.
  ///
  /// In en, this message translates to:
  /// **'Plus is on'**
  String get pwOn;

  /// No description provided for @lkOffPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN to turn the lock off'**
  String get lkOffPin;

  /// No description provided for @lkOff.
  ///
  /// In en, this message translates to:
  /// **'App lock is off'**
  String get lkOff;

  /// No description provided for @lkOn.
  ///
  /// In en, this message translates to:
  /// **'App lock is on'**
  String get lkOn;

  /// No description provided for @lkNow.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN now'**
  String get lkNow;

  /// No description provided for @lkChanged.
  ///
  /// In en, this message translates to:
  /// **'PIN changed'**
  String get lkChanged;

  /// No description provided for @lkTitle.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get lkTitle;

  /// No description provided for @lkLock.
  ///
  /// In en, this message translates to:
  /// **'Lock Duosy'**
  String get lkLock;

  /// No description provided for @lkAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask for a PIN to open it on this phone'**
  String get lkAsk;

  /// No description provided for @lkFinger.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint or face'**
  String get lkFinger;

  /// No description provided for @lkQuicker.
  ///
  /// In en, this message translates to:
  /// **'Quicker than the PIN, which still works'**
  String get lkQuicker;

  /// No description provided for @lkChange.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get lkChange;

  /// No description provided for @lkAgain.
  ///
  /// In en, this message translates to:
  /// **'Ask again after leaving'**
  String get lkAgain;

  /// No description provided for @lkRight.
  ///
  /// In en, this message translates to:
  /// **'Right away'**
  String get lkRight;

  /// No description provided for @lkWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets and notifications still show on your home and lock screen. Forgot your PIN? Signing in again turns the lock off.'**
  String get lkWidgets;

  /// No description provided for @lkTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Try again in {time}.'**
  String lkTooMany(String time);

  /// No description provided for @lkWrong.
  ///
  /// In en, this message translates to:
  /// **'That’s not your PIN'**
  String get lkWrong;

  /// No description provided for @lkChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a PIN'**
  String get lkChoose;

  /// No description provided for @lkOnce.
  ///
  /// In en, this message translates to:
  /// **'Type it once more'**
  String get lkOnce;

  /// No description provided for @lk4.
  ///
  /// In en, this message translates to:
  /// **'4 digits you’ll remember'**
  String get lk4;

  /// No description provided for @lkSure.
  ///
  /// In en, this message translates to:
  /// **'To be sure it’s right'**
  String get lkSure;

  /// No description provided for @lkNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Those didn’t match. Choose a PIN again.'**
  String get lkNoMatch;

  /// No description provided for @lkOpen.
  ///
  /// In en, this message translates to:
  /// **'Open Duosy'**
  String get lkOpen;

  /// No description provided for @lkLocked.
  ///
  /// In en, this message translates to:
  /// **'Duosy is locked'**
  String get lkLocked;

  /// No description provided for @lkEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get lkEnter;

  /// No description provided for @lkForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN?'**
  String get lkForgot;

  /// No description provided for @lkForgotYour.
  ///
  /// In en, this message translates to:
  /// **'Forgot your PIN?'**
  String get lkForgotYour;

  /// No description provided for @lkForgotBody.
  ///
  /// In en, this message translates to:
  /// **'Sign out, then sign in again with your account. That turns the lock off, and nothing you shared is lost.'**
  String get lkForgotBody;

  /// No description provided for @lkTyped.
  ///
  /// In en, this message translates to:
  /// **'{num} of {total} digits typed'**
  String lkTyped(String num, String total);

  /// No description provided for @lkUseFinger.
  ///
  /// In en, this message translates to:
  /// **'Use fingerprint or face'**
  String get lkUseFinger;

  /// No description provided for @waitSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{a second} other{{count} seconds}}'**
  String waitSeconds(int count);

  /// No description provided for @waitMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String waitMinutes(int count);

  /// No description provided for @tallyDay1.
  ///
  /// In en, this message translates to:
  /// **'Day 1'**
  String get tallyDay1;

  /// No description provided for @tallyWords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day {what}} other{days {what}}}'**
  String tallyWords(int count, String what);

  /// No description provided for @plantArt.
  ///
  /// In en, this message translates to:
  /// **'Plant at stage {num}'**
  String plantArt(String num);

  /// No description provided for @plantArtWilted.
  ///
  /// In en, this message translates to:
  /// **'Plant at stage {num}, wilted'**
  String plantArtWilted(String num);

  /// No description provided for @relToCouple.
  ///
  /// In en, this message translates to:
  /// **'Switch to couple?'**
  String get relToCouple;

  /// No description provided for @relToFriends.
  ///
  /// In en, this message translates to:
  /// **'Switch to best friends?'**
  String get relToFriends;

  /// No description provided for @relSwitchBody.
  ///
  /// In en, this message translates to:
  /// **'This changes it for both of you: colours, question packs and how the app talks about you two. {name} will see the change too.'**
  String relSwitchBody(String name);

  /// No description provided for @relSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get relSwitch;

  /// No description provided for @relNowCouple.
  ///
  /// In en, this message translates to:
  /// **'You’re a couple now 💑'**
  String get relNowCouple;

  /// No description provided for @relNowFriends.
  ///
  /// In en, this message translates to:
  /// **'You’re best friends now 👯'**
  String get relNowFriends;

  /// No description provided for @relTogetherSince.
  ///
  /// In en, this message translates to:
  /// **'Together since'**
  String get relTogetherSince;

  /// No description provided for @relFriendsSince.
  ///
  /// In en, this message translates to:
  /// **'Friends since'**
  String get relFriendsSince;

  /// No description provided for @relDateSaved.
  ///
  /// In en, this message translates to:
  /// **'Date saved'**
  String get relDateSaved;

  /// No description provided for @relAnniversary.
  ///
  /// In en, this message translates to:
  /// **'Our anniversary'**
  String get relAnniversary;

  /// No description provided for @relFriendiversary.
  ///
  /// In en, this message translates to:
  /// **'Our friendiversary'**
  String get relFriendiversary;

  /// No description provided for @relAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your countdowns 📅'**
  String get relAdded;

  /// No description provided for @relTitle.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get relTitle;

  /// No description provided for @relYouAnd.
  ///
  /// In en, this message translates to:
  /// **'You & {name}'**
  String relYouAnd(String name);

  /// No description provided for @relSinceToday.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, couple{together since today} other{friends since today}}'**
  String relSinceToday(String kind);

  /// No description provided for @relForDays.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, couple{{count, plural, =1{together for 1 day} other{together for {count} days}}} other{{count, plural, =1{friends for 1 day} other{friends for {count} days}}}}'**
  String relForDays(String kind, int count);

  /// No description provided for @relConnected.
  ///
  /// In en, this message translates to:
  /// **'connected {date}'**
  String relConnected(String date);

  /// No description provided for @relType.
  ///
  /// In en, this message translates to:
  /// **'Relationship type'**
  String get relType;

  /// No description provided for @relCouple.
  ///
  /// In en, this message translates to:
  /// **'Couple'**
  String get relCouple;

  /// No description provided for @relBestFriends.
  ///
  /// In en, this message translates to:
  /// **'Best friends'**
  String get relBestFriends;

  /// No description provided for @relShared.
  ///
  /// In en, this message translates to:
  /// **'Shared with {name}. It sets the colours, the question packs and how Duosy talks about you two.'**
  String relShared(String name);

  /// No description provided for @relIsMy.
  ///
  /// In en, this message translates to:
  /// **'{name} is my…'**
  String relIsMy(String name);

  /// No description provided for @relNotPicked.
  ///
  /// In en, this message translates to:
  /// **'{name} hasn’t picked what you are to them yet.'**
  String relNotPicked(String name);

  /// No description provided for @relCallsYou.
  ///
  /// In en, this message translates to:
  /// **'{name} calls you their {label} {emoji}'**
  String relCallsYou(String name, String label, String emoji);

  /// No description provided for @relNickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get relNickname;

  /// No description provided for @relTheirNick.
  ///
  /// In en, this message translates to:
  /// **'Their nickname'**
  String get relTheirNick;

  /// No description provided for @relRemoveNick.
  ///
  /// In en, this message translates to:
  /// **'Remove nickname'**
  String get relRemoveNick;

  /// No description provided for @relNickRemoved.
  ///
  /// In en, this message translates to:
  /// **'Nickname removed'**
  String get relNickRemoved;

  /// No description provided for @relNickSaved.
  ///
  /// In en, this message translates to:
  /// **'Nickname saved'**
  String get relNickSaved;

  /// No description provided for @relSaveNick.
  ///
  /// In en, this message translates to:
  /// **'Save nickname'**
  String get relSaveNick;

  /// No description provided for @relOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only you see it. It replaces their name in your app and on your widget.'**
  String get relOnlyYou;

  /// No description provided for @relAddDate.
  ///
  /// In en, this message translates to:
  /// **'Add the date you got together'**
  String get relAddDate;

  /// No description provided for @relRemoveDate.
  ///
  /// In en, this message translates to:
  /// **'Remove date'**
  String get relRemoveDate;

  /// No description provided for @relDateRemoved.
  ///
  /// In en, this message translates to:
  /// **'Date removed'**
  String get relDateRemoved;

  /// No description provided for @relCountAnn.
  ///
  /// In en, this message translates to:
  /// **'Count down to our anniversary'**
  String get relCountAnn;

  /// No description provided for @relCountFr.
  ///
  /// In en, this message translates to:
  /// **'Count down to our friendiversary'**
  String get relCountFr;

  /// No description provided for @relConnectedOn.
  ///
  /// In en, this message translates to:
  /// **'Connected in Duosy on {date}.'**
  String relConnectedOn(String date);

  /// No description provided for @relConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get relConnection;

  /// No description provided for @relUnpairQ.
  ///
  /// In en, this message translates to:
  /// **'Unpair from {name}?'**
  String relUnpairQ(String name);

  /// No description provided for @relUnpairBody.
  ///
  /// In en, this message translates to:
  /// **'Your shared memories, questions, countdowns and plant are deleted after 7 days. Until then you can both still export them, or pair again with each other to keep everything. {name} will be notified.'**
  String relUnpairBody(String name);

  /// No description provided for @relUnpair.
  ///
  /// In en, this message translates to:
  /// **'Unpair'**
  String get relUnpair;

  /// No description provided for @relUnpairFrom.
  ///
  /// In en, this message translates to:
  /// **'Unpair from {name}'**
  String relUnpairFrom(String name);

  /// No description provided for @relUnpairWhat.
  ///
  /// In en, this message translates to:
  /// **'Deletes your shared memories, questions, countdowns and plant'**
  String get relUnpairWhat;

  /// No description provided for @ppProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get ppProfile;

  /// No description provided for @ppNot.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get ppNot;

  /// No description provided for @ppNotBody.
  ///
  /// In en, this message translates to:
  /// **'Connect with your person to see their profile.'**
  String get ppNotBody;

  /// No description provided for @ppPhoto.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get ppPhoto;

  /// No description provided for @ppYour.
  ///
  /// In en, this message translates to:
  /// **'{emoji} Your {label}'**
  String ppYour(String emoji, String label);

  /// No description provided for @ppCallsYou.
  ///
  /// In en, this message translates to:
  /// **'Calls you their {label}'**
  String ppCallsYou(String label);

  /// No description provided for @ppCoupleChip.
  ///
  /// In en, this message translates to:
  /// **'💞 Couple'**
  String get ppCoupleChip;

  /// No description provided for @ppFriendsChip.
  ///
  /// In en, this message translates to:
  /// **'✨ Best friends'**
  String get ppFriendsChip;

  /// No description provided for @ppMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get ppMessage;

  /// No description provided for @ppCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get ppCall;

  /// No description provided for @ppSnap.
  ///
  /// In en, this message translates to:
  /// **'Send a snap'**
  String get ppSnap;

  /// No description provided for @ppLove.
  ///
  /// In en, this message translates to:
  /// **'Send love'**
  String get ppLove;

  /// No description provided for @ppHow.
  ///
  /// In en, this message translates to:
  /// **'How {name} is'**
  String ppHow(String name);

  /// No description provided for @ppNoMood.
  ///
  /// In en, this message translates to:
  /// **'No mood today'**
  String get ppNoMood;

  /// No description provided for @ppNotSet.
  ///
  /// In en, this message translates to:
  /// **'Hasn’t set one yet'**
  String get ppNotSet;

  /// No description provided for @ppSet.
  ///
  /// In en, this message translates to:
  /// **'Set {when}'**
  String ppSet(String when);

  /// No description provided for @ppYouTwo.
  ///
  /// In en, this message translates to:
  /// **'You two'**
  String get ppYouTwo;

  /// No description provided for @ppSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String ppSince(String date);

  /// No description provided for @ppStreakBest.
  ///
  /// In en, this message translates to:
  /// **'{num} day streak · best {num2}'**
  String ppStreakBest(String num, String num2);

  /// No description provided for @ppStreakYet.
  ///
  /// In en, this message translates to:
  /// **'{num} day streak · your best yet'**
  String ppStreakYet(String num);

  /// No description provided for @ppLast.
  ///
  /// In en, this message translates to:
  /// **'Last together {date}'**
  String ppLast(String date);

  /// No description provided for @ppNick.
  ///
  /// In en, this message translates to:
  /// **'Nickname & what you call each other'**
  String get ppNick;

  /// No description provided for @ppInSettings.
  ///
  /// In en, this message translates to:
  /// **'In relationship settings'**
  String get ppInSettings;

  /// No description provided for @ppSameTime.
  ///
  /// In en, this message translates to:
  /// **'Same time as you'**
  String get ppSameTime;

  /// No description provided for @ppH.
  ///
  /// In en, this message translates to:
  /// **'{num} h'**
  String ppH(String num);

  /// No description provided for @ppMin.
  ///
  /// In en, this message translates to:
  /// **'{num} min'**
  String ppMin(String num);

  /// No description provided for @ppAhead.
  ///
  /// In en, this message translates to:
  /// **'{span} ahead of you'**
  String ppAhead(String span);

  /// No description provided for @ppBehind.
  ///
  /// In en, this message translates to:
  /// **'{span} behind you'**
  String ppBehind(String span);

  /// No description provided for @ppIts.
  ///
  /// In en, this message translates to:
  /// **'It’s {time} there'**
  String ppIts(String time);

  /// No description provided for @ppStatus.
  ///
  /// In en, this message translates to:
  /// **'Status · {when}'**
  String ppStatus(String when);

  /// No description provided for @mdSee.
  ///
  /// In en, this message translates to:
  /// **'{name} can see it now'**
  String mdSee(String name);

  /// No description provided for @mdTitle.
  ///
  /// In en, this message translates to:
  /// **'Mood & status'**
  String get mdTitle;

  /// No description provided for @mdTheirs.
  ///
  /// In en, this message translates to:
  /// **'{name}’s mood: {mood}'**
  String mdTheirs(String name, String mood);

  /// No description provided for @mdHow.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling?'**
  String get mdHow;

  /// No description provided for @mdStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get mdStatus;

  /// No description provided for @mdUpTo.
  ///
  /// In en, this message translates to:
  /// **'What are you up to?'**
  String get mdUpTo;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @mdShare.
  ///
  /// In en, this message translates to:
  /// **'Share with {name}'**
  String mdShare(String name);

  /// No description provided for @alWhen.
  ///
  /// In en, this message translates to:
  /// **'When did you last see each other?'**
  String get alWhen;

  /// No description provided for @alSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {emoji}'**
  String alSaved(String emoji);

  /// No description provided for @alTell.
  ///
  /// In en, this message translates to:
  /// **'Tell Duosy when you last saw {name} and the widget counts the time for you.'**
  String alTell(String name);

  /// No description provided for @alLast.
  ///
  /// In en, this message translates to:
  /// **'Last met {when}'**
  String alLast(String when);

  /// No description provided for @alNow.
  ///
  /// In en, this message translates to:
  /// **'We’re together right now {emoji}'**
  String alNow(String emoji);

  /// No description provided for @alEnjoy.
  ///
  /// In en, this message translates to:
  /// **'Enjoy every minute {emoji}'**
  String alEnjoy(String emoji);

  /// No description provided for @alPick.
  ///
  /// In en, this message translates to:
  /// **'Pick when we last met'**
  String get alPick;

  /// No description provided for @alShows.
  ///
  /// In en, this message translates to:
  /// **'What it shows'**
  String get alShows;

  /// No description provided for @alS1.
  ///
  /// In en, this message translates to:
  /// **'A different memory photo every day, from what you two saved'**
  String get alS1;

  /// No description provided for @alS2.
  ///
  /// In en, this message translates to:
  /// **'A sweet line of the day, or {name}’s latest one-tap message'**
  String alS2(String name);

  /// No description provided for @alS3.
  ///
  /// In en, this message translates to:
  /// **'How long since you last saw each other'**
  String get alS3;

  /// No description provided for @wdAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to home screen'**
  String get wdAdd;

  /// No description provided for @alPath.
  ///
  /// In en, this message translates to:
  /// **'Long-press your home screen → Widgets → Duosy → Always with me'**
  String get alPath;

  /// No description provided for @alChip.
  ///
  /// In en, this message translates to:
  /// **'{emoji} Always with me'**
  String alChip(String emoji);

  /// No description provided for @asNever.
  ///
  /// In en, this message translates to:
  /// **'When did you last meet?'**
  String get asNever;

  /// No description provided for @asNow.
  ///
  /// In en, this message translates to:
  /// **'Together right now {emoji}'**
  String asNow(String emoji);

  /// No description provided for @asHours.
  ///
  /// In en, this message translates to:
  /// **'Saw each other {num} h ago'**
  String asHours(String num);

  /// No description provided for @asDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day since we met} other{{count} days since we met}}'**
  String asDays(int count);

  /// No description provided for @wdOnHome.
  ///
  /// In en, this message translates to:
  /// **'{title} is on your home screen {emoji}'**
  String wdOnHome(String title, String emoji);

  /// No description provided for @wdTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get wdTheme;

  /// No description provided for @wdUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock {name} with Plus'**
  String wdUnlock(String name);

  /// No description provided for @wdAd.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad to try it for 24 h'**
  String get wdAd;

  /// No description provided for @wdTrying.
  ///
  /// In en, this message translates to:
  /// **'Trying {name} for 24 hours {emoji}'**
  String wdTrying(String name, String emoji);

  /// No description provided for @wdUse.
  ///
  /// In en, this message translates to:
  /// **'Use {name} on my widgets'**
  String wdUse(String name);

  /// No description provided for @wdNow.
  ///
  /// In en, this message translates to:
  /// **'Your widgets are {name} now {emoji}'**
  String wdNow(String name, String emoji);

  /// No description provided for @wdHelp.
  ///
  /// In en, this message translates to:
  /// **'Widget help'**
  String get wdHelp;

  /// No description provided for @wdOnYour.
  ///
  /// In en, this message translates to:
  /// **'{name}, on your home screen'**
  String wdOnYour(String name);

  /// No description provided for @wdTapSizes.
  ///
  /// In en, this message translates to:
  /// **'Tap a widget to see its sizes, or + to add it'**
  String get wdTapSizes;

  /// No description provided for @wdLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest photo'**
  String get wdLatest;

  /// No description provided for @wdLove.
  ///
  /// In en, this message translates to:
  /// **'Love photo'**
  String get wdLove;

  /// No description provided for @wdLatestBody.
  ///
  /// In en, this message translates to:
  /// **'{name}’s latest photo, note or doodle'**
  String wdLatestBody(String name);

  /// No description provided for @wdCountdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get wdCountdown;

  /// No description provided for @wdCountBody.
  ///
  /// In en, this message translates to:
  /// **'Days until you’re together'**
  String get wdCountBody;

  /// No description provided for @wdStreakPlant.
  ///
  /// In en, this message translates to:
  /// **'Streak plant'**
  String get wdStreakPlant;

  /// No description provided for @wdLovePlant.
  ///
  /// In en, this message translates to:
  /// **'Love plant'**
  String get wdLovePlant;

  /// No description provided for @wdPlantBody.
  ///
  /// In en, this message translates to:
  /// **'Your shared plant and streak'**
  String get wdPlantBody;

  /// No description provided for @wdAlwaysBody.
  ///
  /// In en, this message translates to:
  /// **'A memory, a sweet line, time apart'**
  String get wdAlwaysBody;

  /// No description provided for @wdAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get wdAdded;

  /// No description provided for @wdSizes.
  ///
  /// In en, this message translates to:
  /// **'{num} sizes'**
  String wdSizes(String num);

  /// No description provided for @wdIsAdded.
  ///
  /// In en, this message translates to:
  /// **'{title} is added'**
  String wdIsAdded(String title);

  /// No description provided for @wdAddNamed.
  ///
  /// In en, this message translates to:
  /// **'Add {title}'**
  String wdAddNamed(String title);

  /// No description provided for @wdWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name}’s first photo'**
  String wdWaiting(String name);

  /// No description provided for @wdAddDate.
  ///
  /// In en, this message translates to:
  /// **'Add a date'**
  String get wdAddDate;

  /// No description provided for @wdToday.
  ///
  /// In en, this message translates to:
  /// **'Today!'**
  String get wdToday;

  /// No description provided for @wdDaysTo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day to {title}} other{days to {title}}}'**
  String wdDaysTo(int count, String title);

  /// No description provided for @wdDaysWord.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day} other{days}}'**
  String wdDaysWord(int count);

  /// No description provided for @wdDay1.
  ///
  /// In en, this message translates to:
  /// **'🌱 Day 1'**
  String get wdDay1;

  /// No description provided for @wdThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking of you 💭'**
  String get wdThinking;

  /// No description provided for @wdNextUp.
  ///
  /// In en, this message translates to:
  /// **'🎉 Next up'**
  String get wdNextUp;

  /// No description provided for @wdNextDate.
  ///
  /// In en, this message translates to:
  /// **'💕 Next date'**
  String get wdNextDate;

  /// No description provided for @wdOurStreak.
  ///
  /// In en, this message translates to:
  /// **'🌱 Our streak plant'**
  String get wdOurStreak;

  /// No description provided for @wdOurLove.
  ///
  /// In en, this message translates to:
  /// **'🌱 Our love plant'**
  String get wdOurLove;

  /// No description provided for @wdStartStreak.
  ///
  /// In en, this message translates to:
  /// **'Start your streak today 🌱'**
  String get wdStartStreak;

  /// No description provided for @wdNeeds.
  ///
  /// In en, this message translates to:
  /// **'Needs some love 💧'**
  String get wdNeeds;

  /// No description provided for @wdAtSize.
  ///
  /// In en, this message translates to:
  /// **'Added at this size. Long-press it there to resize.'**
  String get wdAtSize;

  /// No description provided for @wdAddedSize.
  ///
  /// In en, this message translates to:
  /// **'Added {size}. Long-press it and drag its edges.'**
  String wdAddedSize(String size);

  /// No description provided for @wdAnother.
  ///
  /// In en, this message translates to:
  /// **'Add another one'**
  String get wdAnother;

  /// No description provided for @wdHow.
  ///
  /// In en, this message translates to:
  /// **'How to add it'**
  String get wdHow;

  /// No description provided for @wdDrop.
  ///
  /// In en, this message translates to:
  /// **'“{title}” in place'**
  String wdDrop(String title);

  /// No description provided for @wdSetMet.
  ///
  /// In en, this message translates to:
  /// **'Set when you last met'**
  String get wdSetMet;

  /// No description provided for @ugTime.
  ///
  /// In en, this message translates to:
  /// **'Time for an update'**
  String get ugTime;

  /// No description provided for @ugBody.
  ///
  /// In en, this message translates to:
  /// **'This version of Duosy is too old to keep in step with your partner. Update to carry on — everything you’ve shared is safe.'**
  String get ugBody;

  /// No description provided for @ugUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Duosy'**
  String get ugUpdate;

  /// No description provided for @uiLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get uiLoading;

  /// No description provided for @uiOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet · What you send goes out once you’re back'**
  String get uiOffline;

  /// No description provided for @uiOnline.
  ///
  /// In en, this message translates to:
  /// **'Back online'**
  String get uiOnline;

  /// No description provided for @uiHide.
  ///
  /// In en, this message translates to:
  /// **'Hide this'**
  String get uiHide;

  /// No description provided for @uiNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get uiNotNow;

  /// No description provided for @uiOf.
  ///
  /// In en, this message translates to:
  /// **'{num} of {total} done'**
  String uiOf(String num, String total);

  /// No description provided for @wdOnHomeShort.
  ///
  /// In en, this message translates to:
  /// **'On your home screen'**
  String get wdOnHomeShort;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'An app for couples & besties'**
  String get appTagline;

  /// No description provided for @ntPerson.
  ///
  /// In en, this message translates to:
  /// **'Your person'**
  String get ntPerson;

  /// No description provided for @ntCallWith.
  ///
  /// In en, this message translates to:
  /// **'Call with {name}'**
  String ntCallWith(String name);

  /// No description provided for @ntMissedCall.
  ///
  /// In en, this message translates to:
  /// **'Missed call'**
  String get ntMissedCall;

  /// No description provided for @ntCallBack.
  ///
  /// In en, this message translates to:
  /// **'Call back'**
  String get ntCallBack;

  /// No description provided for @ntNewMessages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new message} other{{count} new messages}}'**
  String ntNewMessages(int count);

  /// No description provided for @ntAdmirer.
  ///
  /// In en, this message translates to:
  /// **'Secret admirer 🕵️'**
  String get ntAdmirer;

  /// No description provided for @ntSent.
  ///
  /// In en, this message translates to:
  /// **'{what, select, note{{name} sent you a note} doodle{{name} sent you a doodle} location{{name} sent you where they are} other{{name} sent you a photo}}'**
  String ntSent(String what, String name);

  /// No description provided for @ntAdmirerSent.
  ///
  /// In en, this message translates to:
  /// **'{what, select, note{A secret admirer sent you a note 🕵️} doodle{A secret admirer sent you a doodle 🕵️} location{A secret admirer sent you where they are 🕵️} other{A secret admirer sent you a photo 🕵️}}'**
  String ntAdmirerSent(String what);

  /// No description provided for @ntOnHome.
  ///
  /// In en, this message translates to:
  /// **'It’s on your home screen now'**
  String get ntOnHome;

  /// No description provided for @ntTapOneBack.
  ///
  /// In en, this message translates to:
  /// **'Tap to send one back'**
  String get ntTapOneBack;

  /// No description provided for @ntTapBack.
  ///
  /// In en, this message translates to:
  /// **'Tap back to let them know.'**
  String get ntTapBack;

  /// No description provided for @ntRevealed.
  ///
  /// In en, this message translates to:
  /// **'Answers revealed! 👀'**
  String get ntRevealed;

  /// No description provided for @ntSeeWhat.
  ///
  /// In en, this message translates to:
  /// **'See what {name} said to “{question}”'**
  String ntSeeWhat(String name, String question);

  /// No description provided for @ntMissRevealed.
  ///
  /// In en, this message translates to:
  /// **'Miss-o-meter revealed 🥺'**
  String get ntMissRevealed;

  /// No description provided for @ntMissHow.
  ///
  /// In en, this message translates to:
  /// **'How much do you miss {name}?'**
  String ntMissHow(String name);

  /// No description provided for @ntMissWho.
  ///
  /// In en, this message translates to:
  /// **'See who misses who more'**
  String get ntMissWho;

  /// No description provided for @ntMissAnswered.
  ///
  /// In en, this message translates to:
  /// **'{name} already answered. Answer to see theirs 👀'**
  String ntMissAnswered(String name);

  /// No description provided for @ntReason.
  ///
  /// In en, this message translates to:
  /// **'A new reason from {name} {emoji}'**
  String ntReason(String name, String emoji);

  /// No description provided for @ntReasonReady.
  ///
  /// In en, this message translates to:
  /// **'Today’s reason is ready. Tap to read it.'**
  String get ntReasonReady;

  /// No description provided for @ntLetter.
  ///
  /// In en, this message translates to:
  /// **'A letter from {name} just opened {emoji}'**
  String ntLetter(String name, String emoji);

  /// No description provided for @ntRead.
  ///
  /// In en, this message translates to:
  /// **'Tap to read it'**
  String get ntRead;

  /// No description provided for @ntSurprise.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a surprise 🎁'**
  String ntSurprise(String name);

  /// No description provided for @ntUnwrap.
  ///
  /// In en, this message translates to:
  /// **'Tap to unwrap it'**
  String get ntUnwrap;

  /// No description provided for @ntGoodnight.
  ///
  /// In en, this message translates to:
  /// **'{name} said goodnight 🌙'**
  String ntGoodnight(String name);

  /// No description provided for @ntSweet.
  ///
  /// In en, this message translates to:
  /// **'Sweet dreams, you two 💫'**
  String get ntSweet;

  /// No description provided for @ntSayBack.
  ///
  /// In en, this message translates to:
  /// **'Say goodnight back'**
  String get ntSayBack;

  /// No description provided for @ntGuessed.
  ///
  /// In en, this message translates to:
  /// **'{name} finished guessing 🎯'**
  String ntGuessed(String name);

  /// No description provided for @ntGameSent.
  ///
  /// In en, this message translates to:
  /// **'{name} sent you a game — your turn!'**
  String ntGameSent(String name);

  /// No description provided for @ntGameTurn.
  ///
  /// In en, this message translates to:
  /// **'{name} finished — your turn!'**
  String ntGameTurn(String name);

  /// No description provided for @ntGameScore.
  ///
  /// In en, this message translates to:
  /// **'They got {num}/{total}. See results'**
  String ntGameScore(String num, String total);

  /// No description provided for @ntGameHow.
  ///
  /// In en, this message translates to:
  /// **'How well do you know them?'**
  String get ntGameHow;

  /// No description provided for @ntBegan.
  ///
  /// In en, this message translates to:
  /// **'This began at {time}'**
  String ntBegan(String time);

  /// No description provided for @ntOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get ntOnline;

  /// No description provided for @ntInPerson.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get ntInPerson;

  /// No description provided for @ntTime.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{It’s time to hang out!} romantic{It’s time for your date!} meetup{It’s time to meet up!} trip{It’s time for your trip!} call{It’s time for your call!} birthday{It’s a birthday today!} anniversary{It’s your anniversary!} other{It’s time!}}'**
  String ntTime(String kind);

  /// No description provided for @ntToday.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, hangout{You’re hanging out today!} romantic{Your date is today!} meetup{You’re meeting up today!} trip{Your trip starts today!} call{Your call is today!} birthday{It’s a birthday today!} anniversary{It’s your anniversary!} other{It’s today!}}'**
  String ntToday(String kind);

  /// A date inside "Opens {when}": "el 2 mar 2027", "am 2. März 2027".
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String onDate(String date);

  /// No description provided for @adSponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get adSponsored;

  /// No description provided for @adRewardCountdown.
  ///
  /// In en, this message translates to:
  /// **'Test ad — your reward unlocks in {seconds} s'**
  String adRewardCountdown(String seconds);

  /// No description provided for @adSkipNoReward.
  ///
  /// In en, this message translates to:
  /// **'Skip (no reward)'**
  String get adSkipNoReward;

  /// No description provided for @pwDemoNoCharge.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: no real charge.'**
  String get pwDemoNoCharge;

  /// No description provided for @pwDemoNothingRestore.
  ///
  /// In en, this message translates to:
  /// **'Nothing to restore in demo mode'**
  String get pwDemoNothingRestore;

  /// No description provided for @widgetHelpSamsungBattery.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Duosy → Battery → Unrestricted'**
  String get widgetHelpSamsungBattery;

  /// No description provided for @widgetHelpXiaomiAutostart.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Manage apps → Duosy → Autostart: On'**
  String get widgetHelpXiaomiAutostart;

  /// No description provided for @widgetHelpXiaomiBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery saver → No restrictions'**
  String get widgetHelpXiaomiBattery;

  /// No description provided for @widgetHelpOppoBattery.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Duosy → Allow background activity'**
  String get widgetHelpOppoBattery;

  /// No description provided for @widgetHelpOppoAutostart.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Duosy → Auto launch: On'**
  String get widgetHelpOppoAutostart;

  /// No description provided for @widgetHelpVivoBattery.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Background power consumption → Duosy: Allow'**
  String get widgetHelpVivoBattery;

  /// No description provided for @widgetHelpVivoAutostart.
  ///
  /// In en, this message translates to:
  /// **'i Manager → App manager → Autostart → Duosy: On'**
  String get widgetHelpVivoAutostart;

  /// No description provided for @widgetHelpPixelBattery.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Duosy → App battery usage → Unrestricted'**
  String get widgetHelpPixelBattery;

  /// Title of the recoverable app initialization error screen.
  ///
  /// In en, this message translates to:
  /// **'Let’s try that again'**
  String get startupTitle;

  /// Startup failed; no internal exception details are shown.
  ///
  /// In en, this message translates to:
  /// **'Duosy couldn’t finish starting. Please try again.'**
  String get startupErrorBody;

  /// Startup deadline elapsed; the user can retry without restarting services.
  ///
  /// In en, this message translates to:
  /// **'Duosy is taking longer than expected to start. Please try again.'**
  String get startupTimeoutBody;

  /// No description provided for @diagTitle.
  ///
  /// In en, this message translates to:
  /// **'Widget status'**
  String get diagTitle;

  /// No description provided for @diagIntro.
  ///
  /// In en, this message translates to:
  /// **'Check what may delay your home-screen widgets.'**
  String get diagIntro;

  /// No description provided for @diagLastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last widget data update'**
  String get diagLastUpdate;

  /// No description provided for @diagNever.
  ///
  /// In en, this message translates to:
  /// **'No update recorded yet'**
  String get diagNever;

  /// No description provided for @diagSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone; the home screen may refresh later.'**
  String get diagSyncHint;

  /// No description provided for @diagPending.
  ///
  /// In en, this message translates to:
  /// **'Pending sends'**
  String get diagPending;

  /// No description provided for @diagQueueHint.
  ///
  /// In en, this message translates to:
  /// **'Saved sends wait for internet. Retry failed chat messages in Chat.'**
  String get diagQueueHint;

  /// No description provided for @diagNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notification permission'**
  String get diagNotifications;

  /// No description provided for @diagAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get diagAllowed;

  /// No description provided for @diagBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get diagBlocked;

  /// No description provided for @diagUnknown.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t check'**
  String get diagUnknown;

  /// No description provided for @diagBattery.
  ///
  /// In en, this message translates to:
  /// **'Background activity'**
  String get diagBattery;

  /// No description provided for @diagBatteryRestricted.
  ///
  /// In en, this message translates to:
  /// **'Background use restricted'**
  String get diagBatteryRestricted;

  /// No description provided for @diagBatterySaver.
  ///
  /// In en, this message translates to:
  /// **'Battery saver is on'**
  String get diagBatterySaver;

  /// No description provided for @diagBatteryExempt.
  ///
  /// In en, this message translates to:
  /// **'Battery optimization excluded'**
  String get diagBatteryExempt;

  /// No description provided for @diagBatteryOptimized.
  ///
  /// In en, this message translates to:
  /// **'Battery optimization active'**
  String get diagBatteryOptimized;

  /// No description provided for @diagBatteryHint.
  ///
  /// In en, this message translates to:
  /// **'Phone-specific battery or autostart settings may still delay updates.'**
  String get diagBatteryHint;

  /// No description provided for @diagRefresh.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get diagRefresh;

  /// No description provided for @diagChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get diagChecking;

  /// No description provided for @diagSettingsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open settings. Try the phone-specific help.'**
  String get diagSettingsFailed;

  /// Saved sends awaiting connectivity, and retained failed sends; counts are localized separately.
  ///
  /// In en, this message translates to:
  /// **'{pending} waiting · {failed} failed'**
  String diagPendingCount(String pending, String failed);

  /// No description provided for @metricsTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage & performance'**
  String get metricsTitle;

  /// No description provided for @metricsBody.
  ///
  /// In en, this message translates to:
  /// **'Optional Firebase measurement of pairing, widget setup and speed. Uses an app-instance ID, never your messages, photos, name or invite code. Off by default; change this anytime.'**
  String get metricsBody;

  /// No description provided for @metricsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save your choice. Please try again.'**
  String get metricsSaveFailed;

  /// No description provided for @previewTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification previews'**
  String get previewTitle;

  /// No description provided for @previewHint.
  ///
  /// In en, this message translates to:
  /// **'For this phone, on the lock screen and when unlocked. Private modes hide photos and chat heads. Android may hide more. Widgets and alarm screens are separate.'**
  String get previewHint;

  /// No description provided for @previewFull.
  ///
  /// In en, this message translates to:
  /// **'Full content'**
  String get previewFull;

  /// No description provided for @previewFullHint.
  ///
  /// In en, this message translates to:
  /// **'Show the sender, message text and photos.'**
  String get previewFullHint;

  /// No description provided for @previewName.
  ///
  /// In en, this message translates to:
  /// **'Name only'**
  String get previewName;

  /// No description provided for @previewNameHint.
  ///
  /// In en, this message translates to:
  /// **'Show the sender’s name with a generic message. If no sender is known, show Duosy.'**
  String get previewNameHint;

  /// No description provided for @previewGeneric.
  ///
  /// In en, this message translates to:
  /// **'Generic message'**
  String get previewGeneric;

  /// No description provided for @previewGenericHint.
  ///
  /// In en, this message translates to:
  /// **'Show Duosy and a generic message, without a name, private text or photo.'**
  String get previewGenericHint;

  /// No description provided for @previewSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get previewSaving;

  /// No description provided for @previewSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save. Connect to the internet and try again.'**
  String get previewSaveFailed;

  /// No description provided for @ntPrivatePreview.
  ///
  /// In en, this message translates to:
  /// **'Open Duosy to see your notification.'**
  String get ntPrivatePreview;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Search chat'**
  String get libraryTitle;

  /// No description provided for @libraryRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get libraryRefresh;

  /// No description provided for @librarySearch.
  ///
  /// In en, this message translates to:
  /// **'Search messages and captions'**
  String get librarySearch;

  /// No description provided for @libraryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get libraryAll;

  /// No description provided for @libraryStarred.
  ///
  /// In en, this message translates to:
  /// **'Starred'**
  String get libraryStarred;

  /// No description provided for @libraryText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get libraryText;

  /// No description provided for @libraryPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get libraryPhotos;

  /// No description provided for @libraryVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get libraryVoice;

  /// No description provided for @libraryPrivateHint.
  ///
  /// In en, this message translates to:
  /// **'Stars sync privately to your account. They do not keep disappearing messages.'**
  String get libraryPrivateHint;

  /// No description provided for @libraryHint.
  ///
  /// In en, this message translates to:
  /// **'Search runs on this device. Load older messages to search further back.'**
  String get libraryHint;

  /// No description provided for @libraryError.
  ///
  /// In en, this message translates to:
  /// **'Could not load messages. Please refresh.'**
  String get libraryError;

  /// No description provided for @libraryStarEmpty.
  ///
  /// In en, this message translates to:
  /// **'No available starred messages.'**
  String get libraryStarEmpty;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching messages in loaded history.'**
  String get libraryEmpty;

  /// No description provided for @libraryOffline.
  ///
  /// In en, this message translates to:
  /// **'Showing cached history. Connect and refresh for current results.'**
  String get libraryOffline;

  /// No description provided for @libraryStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get libraryStop;

  /// No description provided for @libraryOlder.
  ///
  /// In en, this message translates to:
  /// **'Search older messages'**
  String get libraryOlder;

  /// No description provided for @librarySearching.
  ///
  /// In en, this message translates to:
  /// **'Searching older messages…'**
  String get librarySearching;

  /// No description provided for @libraryUnstar.
  ///
  /// In en, this message translates to:
  /// **'Remove star'**
  String get libraryUnstar;

  /// No description provided for @libraryStar.
  ///
  /// In en, this message translates to:
  /// **'Star privately'**
  String get libraryStar;

  /// No description provided for @libraryStarFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update star. Please try again.'**
  String get libraryStarFailed;

  /// No description provided for @libraryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This message or chat is no longer available.'**
  String get libraryUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'th',
    'tr',
    'vi',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
