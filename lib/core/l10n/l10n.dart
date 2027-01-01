import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/content.dart';
import 'package:closer_app/core/l10n/content_ar.dart';
import 'package:closer_app/core/l10n/content_bn.dart';
import 'package:closer_app/core/l10n/content_de.dart';
import 'package:closer_app/core/l10n/content_es.dart';
import 'package:closer_app/core/l10n/content_fr.dart';
import 'package:closer_app/core/l10n/content_hi.dart';
import 'package:closer_app/core/l10n/content_id.dart';
import 'package:closer_app/core/l10n/content_it.dart';
import 'package:closer_app/core/l10n/content_ja.dart';
import 'package:closer_app/core/l10n/content_ko.dart';
import 'package:closer_app/core/l10n/content_pt.dart';
import 'package:closer_app/core/l10n/content_th.dart';
import 'package:closer_app/core/l10n/content_tr.dart';
import 'package:closer_app/core/l10n/content_vi.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/l10n/questions_ar.dart';
import 'package:closer_app/core/l10n/questions_bn.dart';
import 'package:closer_app/core/l10n/questions_de.dart';
import 'package:closer_app/core/l10n/questions_es.dart';
import 'package:closer_app/core/l10n/questions_fr.dart';
import 'package:closer_app/core/l10n/questions_hi.dart';
import 'package:closer_app/core/l10n/questions_id.dart';
import 'package:closer_app/core/l10n/questions_it.dart';
import 'package:closer_app/core/l10n/questions_ja.dart';
import 'package:closer_app/core/l10n/questions_ko.dart';
import 'package:closer_app/core/l10n/questions_pt.dart';
import 'package:closer_app/core/l10n/questions_th.dart';
import 'package:closer_app/core/l10n/questions_tr.dart';
import 'package:closer_app/core/l10n/questions_vi.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:shared_preferences/shared_preferences.dart';

export 'package:closer_app/l10n/gen/app_localizations.dart';

/// The languages the app has text for (`lib/l10n/app_<code>.arb`).
enum AppLanguage {
  en('English', ready: true),
  bn('বাংলা', ready: true),
  es('Español', ready: true),
  pt('Português (Brasil)', ready: true),
  id('Bahasa Indonesia', ready: true),
  fr('Français', ready: true),
  de('Deutsch', ready: true),
  hi('हिन्दी', ready: true),
  ja('日本語', ready: true),
  ko('한국어', ready: true),
  tr('Türkçe', ready: true),
  vi('Tiếng Việt', ready: true),
  th('ไทย', ready: true),
  it('Italiano', ready: true),
  ar('العربية', ready: true);

  AppLanguage(this.nativeName, {required this.ready});

  /// Its own name for itself, so people find it whatever the app is set to.
  final String nativeName;

  /// Whether every screen is translated. Until then it's offered in debug
  /// builds only: half a language on screen is worse than English.
  final bool ready;

  Locale get locale => Locale(name);

  /// English first: it's what a phone in any other language gets.
  static final List<AppLanguage> available = [
    for (final l in values)
      if (l.ready || kDebugMode) l,
  ];
}

/// The language picked in Settings; null follows the phone.
class AppLanguageNotifier extends Notifier<AppLanguage?> {
  static const _key = 'app_language';

  @override
  AppLanguage? build() {
    return _of(ref.watch(prefsProvider).getString(_key));
  }

  static AppLanguage? _of(String? code) => AppLanguage.available.where((l) => l.name == code).firstOrNull;

  Future<void> set(AppLanguage? language) async {
    final prefs = ref.read(prefsProvider);
    // Saved first: whoever listens reads it back with [backgroundL10n].
    final saved = language == null ? prefs.remove(_key) : prefs.setString(_key, language.name);
    state = language;
    await saved;
  }
}

final appLanguageProvider = NotifierProvider<AppLanguageNotifier, AppLanguage?>(AppLanguageNotifier.new);

/// For text made where there is no screen to ask for the language and no
/// [backgroundL10n] given.
final englishL10n = lookupAppLocalizations(const Locale('en'));

/// The app's language where there is no screen to ask: notifications, widgets
/// and a push with the app closed. The one picked in Settings, else the
/// phone's, as the screens have it.
AppLocalizations backgroundL10n(SharedPreferences prefs) =>
    lookupAppLocalizations(languageOnScreen(AppLanguageNotifier._of(prefs.getString(AppLanguageNotifier._key))).locale);

/// [picked] in Settings, else the phone's first language the app has.
AppLanguage languageOnScreen(AppLanguage? picked) =>
    picked ??
    PlatformDispatcher.instance.locales.map((l) => AppLanguageNotifier._of(l.languageCode)).nonNulls.firstOrNull ??
    AppLanguage.en;

extension L10nContext on BuildContext {
  /// The app's text in the current language (English where the app's
  /// delegate isn't set up, as in most widget tests).
  AppLocalizations get l10n => AppLocalizations.of(this) ?? englishL10n;
}

extension L10nNames on AppLocalizations {
  /// [name] as `partnerNameProvider` gives it, with its stand-in for "no
  /// name yet" in this language.
  String partnerName(String name) => name == unknownPartner ? this.unknownPartner : name;
}

/// Text kept by its English, per language: lists, labels that are saved or
/// sent, error messages from places with no screen, and the question packs.
const _contents = {
  'bn': [contentBn, questionsBn],
  'es': [contentEs, questionsEs],
  'pt': [contentPt, questionsPt],
  'id': [contentId, questionsId],
  'fr': [contentFr, questionsFr],
  'de': [contentDe, questionsDe],
  'hi': [contentHi, questionsHi],
  'ja': [contentJa, questionsJa],
  'ko': [contentKo, questionsKo],
  'tr': [contentTr, questionsTr],
  'vi': [contentVi, questionsVi],
  'th': [contentTh, questionsTh],
  'it': [contentIt, questionsIt],
  'ar': [contentAr, questionsAr],
};

extension L10nValues on AppLocalizations {
  /// [english] in this language, or as it is when it isn't known (what people
  /// wrote themselves, text from a newer version).
  String content(String english) {
    for (final texts in _contents[localeName] ?? const <Map<String, String>>[]) {
      if (texts[english] case final text?) return text;
    }
    return english;
  }

  /// Whether [content] knows [english] (it may be the same word here: "Pizza").
  @visibleForTesting
  bool hasContent(String english) =>
      _contents[localeName]?.any((texts) => texts.containsKey(english)) ?? localeName == 'en';

  /// [word] inside a sentence: small letters, but for German, whose nouns keep
  /// their capital. Turkish has two letters i, each with its own capital.
  String inside(String word) => switch (localeName) {
    'de' => word,
    'tr' => word.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase(),
    _ => word.toLowerCase(),
  };

  /// "Mon"; 0 is Sunday.
  String weekday(int day) => content(GameSchedule.dayNames[day]);

  /// "Weekdays", "Mon, Wed".
  String days(GameSchedule s) => s.daysLabel.split(', ').map(content).join(', ');

  /// [n] in this language's own digits.
  String digits(int n) => NumberFormat('0', localeName).format(n);

  /// "4.5".
  String decimal(num n) => NumberFormat('0.0', localeName).format(n);

  /// [text] with its digits in this language: "2 × 4".
  String inDigits(String text) => text.replaceAllMapped(RegExp('[0-9]'), (m) => digits(int.parse(m[0]!)));

  /// A number typed on any keyboard, or null.
  int? parseDigits(String text) => int.tryParse(
    [
      for (final c in text.runes)
        // Arabic, Persian, Hindi and Bangla digits.
        switch ([0x660, 0x6F0, 0x966, 0x9E6].where((zero) => c >= zero && c < zero + 10).firstOrNull) {
          null => String.fromCharCode(c),
          final zero => '${c - zero}',
        },
    ].join(),
  );

  /// [n] with at least two digits: "05".
  String twoDigits(int n) => NumberFormat('00', localeName).format(n);

  /// For [DateFormat]; null is its own default, English.
  String? get dateLocale {
    // 2027, not ٢٠٢٧: the digits everything else in Arabic has here. Set for
    // all of the app, as Flutter's own date picker asks for it too.
    if (localeName == 'ar') DateFormat.useNativeDigitsByDefaultFor('ar', false);
    return localeName == 'en' ? null : localeName;
  }

  /// A date format with this language's month and day names, written its way:
  /// "Freitag, 2. Januar", "viernes, 2 de enero de 2027".
  DateFormat date(String pattern) => DateFormat(_dateShape(pattern), dateLocale);

  String _dateShape(String pattern) {
    final comma = pattern.replaceAll('E d', 'E, d');
    return switch (localeName) {
      'de' => comma.replaceAll('d M', 'd. M'),
      'id' || 'hi' => comma,
      'vi' => comma.replaceAll('MMMM yyyy', 'MMMM, yyyy'),
      'ar' => pattern.replaceAll(RegExp('E,? d'), 'E، d'),
      'th' => pattern.replaceAll(RegExp('EEEE,? d'), "EEEE'ที่' d"),
      'es' || 'pt' => comma.replaceAll('MMMM yyyy', "MMMM 'de' yyyy").replaceAll('d MMMM', "d 'de' MMMM"),
      // The weekday comes last.
      'tr' => _weekdayLast(pattern, (weekday) => ' $weekday'),
      // Year, month, day, weekday; morning or afternoon before the hour.
      'ja' =>
        _weekdayLast(pattern, (_) => '(E)')
            .replaceAllMapped(_dayMonthYear, (m) => _yearFirst(m, '年', '月', '日'))
            .replaceAll('h:mm a', 'ah:mm')
            .replaceAll('h a', "ah'時'"),
      'ko' =>
        _weekdayLast(pattern, (weekday) => weekday == 'EEEE' ? ' EEEE' : ' (E)')
            .replaceAllMapped(_dayMonthYear, (m) => _yearFirst(m, '년 ', '월 ', '일').trim())
            .replaceAll('h:mm a', 'a h:mm')
            .replaceAll('h a', "a h'시'"),
      _ => pattern,
    };
  }

  static final _weekdayFirst = RegExp(r'^(E+),? (d .*)$');
  static final _dayMonthYear = RegExp('(d )?MMMM?( yyyy)?');

  static String _weekdayLast(String pattern, String Function(String weekday) shape) =>
      pattern.replaceFirstMapped(_weekdayFirst, (m) => '${m[2]}${shape(m[1]!)}');

  /// "2 January 2027" as "2027年1月2日"; the parts that aren't asked for stay out.
  static String _yearFirst(Match m, String year, String month, String day) =>
      "${m[2] == null ? '' : "yyyy'$year'"}M'$month'${m[1] == null ? '' : "d'$day'"}";

  /// A mood's name. Moods are saved by their English name; one this version
  /// doesn't know is shown as it is.
  String mood(String label) => moodOptions.any((m) => m.$2 == label) ? moodLabel(label) : label;
}

extension EventCategoryL10n on EventCategory {
  String labelIn(AppLocalizations l10n, PairMode mode) => l10n.eventCategory(switch (this) {
    // "date" is a word of the .arb format itself.
    EventCategory.date => mode == PairMode.friends ? 'hangout' : 'romantic',
    _ => name,
  });
}

extension DateGoalL10n on DateGoal {
  /// "2 dates a week"; best friends have hangouts.
  String labelIn(AppLocalizations l10n, PairMode mode) =>
      l10n.dateGoalLabel('${mode == PairMode.friends ? 'hangout' : 'date'}${perMonth ? 'Month' : 'Week'}', count);
}

extension DayTallyL10n on DayTally {
  String bigIn(AppLocalizations l10n) => days <= 0 ? l10n.tallyDay1 : l10n.digits(days);
  String wordsIn(AppLocalizations l10n) => days <= 0 ? of : l10n.tallyWords(days, of);
}

extension RemindL10n on AppLocalizations {
  /// "On the day", "15 minutes before", "The day before at 8:00 PM"...
  /// [inside] a sentence it starts small.
  String remindText(int minutes, {bool hasTime = true, bool h24 = false, bool inside = false}) {
    const day = Countdown.minutesPerDay;
    if (minutes <= 0) {
      if (hasTime) return inside ? remindAtTimeIn : remindAtTime;
      return inside ? remindOnDayIn : remindOnDay;
    }
    if (!hasTime && minutes % day != 0) {
      // A picked clock time on a day before: "The day before at 8:00 PM".
      final days = (minutes + day - 1) ~/ day;
      final time = date(h24 ? 'HH:mm' : 'h:mm a').format(DateTime(2026, 1, 1, 0, days * day - minutes));
      return inside ? remindDayAtIn(days, time) : remindDayAt(days, time);
    }
    if (minutes % (7 * day) == 0) return remindBefore(spanWeeks(minutes ~/ (7 * day)));
    // Picked as a date and time: "1 day 3 hours 30 minutes before".
    final (days, hours, mins) = (minutes ~/ day, minutes % day ~/ 60, minutes % 60);
    return remindBefore(
      [if (days > 0) commonDays(days), if (hours > 0) spanHours(hours), if (mins > 0) spanMinutes(mins)].join(' '),
    );
  }
}

extension ChatL10n on AppLocalizations {
  /// What a message quotes: "📷 Photo" and the like are saved in English.
  String replyPreview(String preview) => switch (preview) {
    '📷 Photo' => chatPreview('photo'),
    '🎤 Voice message' => chatPreview('voice'),
    ReplyRef.snap => chatPreview('snap'),
    _ => preview,
  };
}

extension ChatTtlL10n on ChatTtl {
  String labelIn(AppLocalizations l10n) => l10n.ttlLabel(name);
  String shortIn(AppLocalizations l10n) => l10n.ttlShort(name);
  String choiceIn(AppLocalizations l10n) => l10n.ttlChoice(name);
}

extension TapKindL10n on TapKind {
  String labelIn(AppLocalizations l10n) => l10n.tapLabel(id);

  /// What the partner reads: "Sam is thinking of you 💗".
  String saidBy(String name, AppLocalizations l10n, PairMode mode) => '${l10n.tapLine(id, name)} ${emojiFor(mode)}';
}

extension RelationLabelL10n on RelationLabel {
  String titleIn(AppLocalizations l10n) => l10n.relationLabel(id);
}

/// Which way something a person wrote reads, from its first letter: English in an
/// Arabic app keeps its full stop at the end, and the other way round. Null when
/// there are no letters, so the page decides.
TextDirection? writtenDirection(String text) {
  // Emoji out first: Bidi takes them for left-to-right letters.
  final letters = text.replaceAll(RegExp(r'[\uD800-\uDFFF\uFE0F]'), '');
  if (Bidi.startsWithRtl(letters)) return TextDirection.rtl;
  return Bidi.startsWithLtr(letters) ? TextDirection.ltr : null;
}
