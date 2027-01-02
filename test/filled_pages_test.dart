import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:closer_app/app/nav_dock.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/app/startup_app.dart';
import 'package:closer_app/app/update_gate.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/content_bn.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/chat_library.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/widget_diagnostics.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/chat/chat_library_screen.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:closer_app/features/home/home_screen.dart';
import 'package:closer_app/features/insights/insights_screen.dart';
import 'package:closer_app/features/lock/app_lock_screen.dart';
import 'package:closer_app/features/love/goodnight_screen.dart';
import 'package:closer_app/features/love/letters_screens.dart';
import 'package:closer_app/features/love/reasons_screen.dart';
import 'package:closer_app/features/love/shrine_screen.dart';
import 'package:closer_app/features/love/surprise_screens.dart';
import 'package:closer_app/features/love/timeline_screens.dart';
import 'package:closer_app/features/me/always_with_me_screen.dart';
import 'package:closer_app/features/me/me_screen.dart';
import 'package:closer_app/features/me/mood_screen.dart';
import 'package:closer_app/features/me/notification_preview_screen.dart';
import 'package:closer_app/features/me/partner_profile_screen.dart';
import 'package:closer_app/features/me/relationship_screen.dart';
import 'package:closer_app/features/me/settings_screens.dart';
import 'package:closer_app/features/me/usage_metrics_setting.dart';
import 'package:closer_app/features/me/widget_diagnostics_screen.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:closer_app/features/me/widgets_screen.dart';
import 'package:closer_app/features/memories/memories_screen.dart';
import 'package:closer_app/features/onboarding/email_sign_in_screen.dart';
import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:closer_app/features/onboarding/onboarding_screens.dart';
import 'package:closer_app/features/onboarding/pairing_screens.dart';
import 'package:closer_app/features/onboarding/widget_tutorial_screen.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:closer_app/features/plan/date_planner_screen.dart';
import 'package:closer_app/features/plan/todo_screen.dart';
import 'package:closer_app/features/plan/wishlist_screens.dart';
import 'package:closer_app/features/premium/paywall_screen.dart';
import 'package:closer_app/features/send/reply_screen.dart';
import 'package:closer_app/features/send/send_screen.dart';
import 'package:closer_app/features/together/game_screens.dart';
import 'package:closer_app/features/together/game_setup_screens.dart';
import 'package:closer_app/features/together/miss_meter_screen.dart';
import 'package:closer_app/features/together/plant_screen.dart';
import 'package:closer_app/features/together/question_screens.dart';
import 'package:closer_app/features/together/together_screen.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pages as they look after months of use, with a long name: empty pages
/// don't show what gets cut or runs over.

const _name = 'Christopher';

// tool/check_layout_languages.sh supplies pinned Android fallback fonts for
// every script. Both the CI audit and the normal suite run without a device.
const _scriptFontDirectory = String.fromEnvironment('CLOSER_LAYOUT_FONT_DIR');
const _screenshotsDirectory = String.fromEnvironment('CLOSER_LAYOUT_SCREENSHOTS');
const _captureKey = ValueKey('layout-capture');
final _pageVisible = ValueNotifier(true);
const _scriptFonts = {
  'LayoutBengali': ['NotoSansBengali-VF.ttf'],
  'LayoutDevanagari': ['NotoSansDevanagari-VF.ttf'],
  'LayoutThai': ['NotoSansThai-Regular.ttf', 'NotoSansThai-Bold.ttf'],
  'LayoutArabic': ['NotoNaskhArabic-Regular.ttf', 'NotoNaskhArabic-Bold.ttf'],
  'LayoutCJK': ['NotoSansCJK-Regular.ttc'],
};

ThemeData _layoutTheme(Brightness brightness, PairMode mode) {
  final theme = AppTheme.build(brightness, mode);
  if (_scriptFontDirectory.isEmpty) return theme;
  return theme.copyWith(
    textTheme: theme.textTheme.apply(fontFamilyFallback: [..._scriptFonts.keys, ...AppTheme.emojiFallback]),
  );
}

class _Backend extends Fake implements CloserBackend {
  ChatMessage get libraryMessage => ChatMessage(
    id: 'library-1',
    senderId: 'me',
    createdAt: DateTime(2027),
    text: 'An ordinary afternoon together, a long caption with many beautiful memories.',
  );
  @override
  Future<ChatHistoryCursor?> chatHistoryAnchor(String pairId) async => ChatHistoryCursor.local(libraryMessage);
  @override
  Stream<ChatHistoryPage> watchChatHistoryPage(
    String pairId, {
    required ChatHistoryCursor anchor,
    ChatHistoryCursor? before,
    int limit = 100,
  }) => Stream.value(
    ChatHistoryPage(
      messages: before == null ? [libraryMessage] : [],
      last: ChatHistoryCursor.local(libraryMessage),
      hasMore: before == null,
    ),
  );
  @override
  Stream<Set<String>> watchStarredMessageIds(String pairId) => Stream.value({'library-1'});
  @override
  Stream<List<ChatMessage>> watchMessagesByIds(String pairId, Set<String> ids) =>
      Stream.value([if (ids.contains(libraryMessage.id)) libraryMessage]);

  @override
  bool get isSimulated => true;
  @override
  Future<String?> resolveImage(String? ref) async => null;
  @override
  Future<int> countActivity(
    String pairId,
    ActivityKind kind, {
    required String uid,
    required DateTime from,
    required DateTime to,
  }) async => 37;
  @override
  Future<CapsuleContent> openCapsule(Capsule c) async => const CapsuleContent(
    text: 'You make every ordinary Tuesday feel like a holiday. Thank you for always picking up, even at 3 am.',
  );
  @override
  Future<void> markCapsuleOpened(String id) async {}
  @override
  Stream<int> watchQueuedSends() => Stream.value(0);
  @override
  Stream<List<FailedSend>> watchFailedSends() => Stream.value(const []);
  @override
  Future<void> clearViewedMessages() async {}
  @override
  Future<void> setChatOpen({required bool open}) async {}
  @override
  Future<void> markChatRead({required DateTime upTo}) async {}
  @override
  Future<void> setTyping({required bool typing}) async {}
  @override
  Future<Invite> createInvite(PairMode mode) async =>
      Invite(code: 'ABC234', inviterUid: 'me', mode: mode, expiresAt: DateTime.now().add(const Duration(hours: 20)));
}

/// The app's own fonts: with the test font nothing fits where it does on a phone.
Future<void> _loadFonts() async {
  final families = json.decode(await rootBundle.loadString('FontManifest.json')) as List<dynamic>;
  for (final f in families.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(f['family'] as String);
    for (final a in (f['fonts'] as List<dynamic>).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(a['asset'] as String));
    }
    await loader.load();
  }
  if (_scriptFontDirectory.isNotEmpty) {
    for (final MapEntry(:key, :value) in _scriptFonts.entries) {
      final loader = FontLoader(key);
      for (final name in value) {
        loader.addFont(File('$_scriptFontDirectory/$name').readAsBytes().then(ByteData.sublistView));
      }
      await loader.load();
    }
  }
}

bool _cut(WidgetTester tester, Finder text) => tester
    .renderObject<RenderParagraph>(find.descendant(of: text, matching: find.byType(RichText)).first)
    .didExceedMaxLines;

final _appLabels = {
  for (final language in AppLanguage.values)
    language: (json.decode(File('lib/l10n/app_${language.name}.arb').readAsStringSync()) as Map<String, dynamic>)
        .entries
        .where((e) => !e.key.startsWith('@') && e.value is String)
        .map((e) => e.value as String)
        .toSet(),
};

List<String> _clippedAppLabels(WidgetTester tester, AppLanguage language) => [
  for (final paragraph in tester.allRenderObjects.whereType<RenderParagraph>())
    if (paragraph.didExceedMaxLines && _appLabels[language]!.contains(paragraph.text.toPlainText()))
      paragraph.text.toPlainText(),
];

Future<void> _capture(WidgetTester tester, String name) async {
  if (_screenshotsDirectory.isEmpty) return;
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(_captureKey));
  await tester.runAsync(() async {
    final snapshot = await boundary.toImage();
    final data = await snapshot.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$_screenshotsDirectory/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(data!.buffer.asUint8List());
    snapshot.dispose();
  });
}

Future<void> _checkLayout(WidgetTester tester, AppLanguage language, String screenshot, {bool capture = false}) async {
  final error = tester.takeException();
  final squeezed = _squeezed(tester);
  final clipped = _scriptFontDirectory.isEmpty ? <String>[] : _clippedAppLabels(tester, language);
  if (capture || error != null || squeezed.isNotEmpty || clipped.isNotEmpty) {
    await _capture(tester, screenshot);
  }
  expect(error, isNull, reason: screenshot);
  expect(squeezed, isEmpty, reason: screenshot);
  expect(clipped, isEmpty, reason: screenshot);
}

/// Words in a box lower than they are, so their feet are cut off. (An emoji or
/// a number in a circle only loses the empty space of its line.)
List<String> _squeezed(WidgetTester tester) => [
  for (final p in tester.allRenderObjects.whereType<RenderParagraph>())
    if (p.textSize.height > p.size.height + 0.6 &&
        RegExp('[a-zA-Z\u00c0-\u024f\u0600-\u06ff\u0900-\u09ff\u0e00-\u0e7f\u3040-\u30ff\u4e00-\u9fff\uac00-\ud7af]{2}')
            .hasMatch(p.text.toPlainText()))
      '"${p.text.toPlainText()}" ${p.textSize.height} in ${p.size.height}',
];

/// Words too long for their line, so they go on halfway in the next one.
List<String> _broken(WidgetTester tester, Finder within) => [
  for (final e in find.descendant(of: within, matching: find.byType(RichText)).evaluate())
    if (e.renderObject! case final RenderParagraph p
        when p.maxLines == null && p.getMinIntrinsicWidth(double.infinity) > p.size.width + 0.6)
      '"${p.text.toPlainText()}" ${p.getMinIntrinsicWidth(double.infinity)} in ${p.size.width}',
];

/// The app's English texts that have another one in [language], as patterns.
List<RegExp> _englishFor(AppLanguage language) {
  Map<String, dynamic> arb(String l) =>
      json.decode(File('lib/l10n/app_$l.arb').readAsStringSync()) as Map<String, dynamic>;
  final (en, other) = (arb('en'), arb(language.name));
  final l10n = lookupAppLocalizations(language.locale);
  return [
    for (final MapEntry(:key, :value) in en.entries)
      if (value is String && value != other[key] && !value.contains(', plural,') && !value.contains(', select,'))
        if (value.replaceAll(RegExp(r'\{\w+\}'), '').contains(RegExp('[A-Za-z]([^A-Za-z]*[A-Za-z]){11}')) ||
            !value.contains('{') && value.contains(RegExp('[A-Za-z]{2,}')))
          RegExp('^${value.split(RegExp(r'\{\w+\}')).map(RegExp.escape).join('.+')}\$'),
    for (final english in contentBn.keys)
      if (english != l10n.content(english)) RegExp('^${RegExp.escape(english)}\$'),
  ];
}

final _english = {for (final l in _others) l: _englishFor(l)};

final _others = AppLanguage.values.where((l) => l != AppLanguage.en);

/// The fonts here have no Bangla, Hindi, Japanese, Korean, Thai or Arabic, so
/// running over says nothing in them.
bool _hasFont(AppLanguage l) =>
    _scriptFontDirectory.isNotEmpty || !const {'bn', 'hi', 'ja', 'ko', 'th', 'ar'}.contains(l.name);

/// The couple's own words, though the app has the same ones to offer.
const _theirs = {
  'Japan',
  'Iceland',
  'Long call',
  'This weekend',
  'Our first conversation',
  'Open on your birthday',
  'Open when you’re sad',
  'Open when you can’t sleep',
};

/// The app's own English still on the page.
List<String> _englishLeft(WidgetTester tester, AppLanguage language) => [
  for (final t in tester.widgetList<RichText>(find.byType(RichText)))
    if (t.text.toPlainText(includePlaceholders: false) case final shown
        when !_theirs.contains(shown) && _english[language]!.any((e) => e.hasMatch(shown)))
      shown,
];

void main() {
  setUpAll(_loadFonts);
  setUp(() {
    // The voice recorder and the network state have no phone to ask.
    for (final channel in ['com.llfbandit.record/messages', 'dev.fluttercommunity.plus/connectivity_status']) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        MethodChannel(channel),
        (_) async => null,
      );
    }
  });

  final now = DateTime.now();
  // Calendar days: 800 times 24 hours can end a day off where clocks change.
  DateTime ago(int d, [int h = 0]) =>
      DateTime(now.year, now.month, now.day - d, now.hour, now.minute, now.second).subtract(Duration(hours: h));
  final since = ago(140);
  const q = [
    GameQuestion(
      text: 'My favourite way to spend a rainy Sunday is…',
      options: ['Sleeping in', 'A film marathon', 'Cooking something slow', 'Going out anyway'],
    ),
    GameQuestion(text: 'I would never eat…', options: ['Olives', 'Liver', 'Blue cheese', 'Anything raw']),
    GameQuestion(text: 'My dream trip is…', options: ['Japan', 'Iceland', 'Peru', 'Back home']),
    GameQuestion(text: 'When I’m stressed I…', options: ['Go quiet', 'Clean', 'Talk a lot', 'Eat']),
    GameQuestion(text: 'My phone battery is usually…', options: ['Full', 'Half', 'Under 20%', 'Dead']),
  ];
  Game game(String id, GameStatus s, String subject, int d) => Game(
    id: id,
    subjectUid: subject,
    guesserUid: subject == 'me' ? 'them' : 'me',
    questions: q,
    createdAt: ago(d, 1),
    status: s,
    subjectAnswers: s == GameStatus.subjectTurn ? const [] : const [0, 1, 2, 3, 0],
    guesses: s == GameStatus.done ? const [0, 1, 1, 3, 2] : const [],
  );
  final games = [
    game('g1', GameStatus.subjectTurn, 'me', 0),
    game('g2', GameStatus.guesserTurn, 'them', 0),
    game('g3', GameStatus.done, 'me', 3),
    game('g4', GameStatus.done, 'them', 9),
  ];
  final items = [
    for (var i = 0; i < 14; i++)
      Item(
        id: 'i$i',
        type: ItemType.values[i % 3 == 1 ? 1 : 0],
        senderId: i.isEven ? 'me' : 'them',
        createdAt: ago(i * 5),
        caption: i % 3 == 0 ? 'The view from the top of the hill, worth every step' : '',
        text: i % 3 == 1 ? 'Don’t forget your umbrella, and call me when you land!' : null,
        reactions: i == 2 ? const {'me': '😍'} : const {},
      ),
  ];
  final timeline = [
    for (final (i, (d, t, n)) in [
      (138, 'Our first conversation', 'We talked until 4 am about absolutely everything and nothing.'),
      (
        120,
        'The trip to Cox’s Bazar that nobody believed would happen',
        'Rain, a broken-down bus, and the best fish of my life. We still laugh about the hotel with no door handles.',
      ),
      (60, 'Moved in', ''),
      (12, 'New puppy', 'Her name is Biscuit.'),
    ].indexed)
      TimelineEntry(id: 't$i', date: ago(d), title: t, note: n, createdBy: i.isEven ? 'me' : 'them'),
  ];
  Capsule cap(
    String id,
    CapsuleKind k,
    String by,
    int openDays, {
    String title = '',
    SurpriseType? s,
    bool opened = false,
    int made = 20,
  }) => Capsule(
    id: id,
    kind: k,
    authorId: by,
    forUid: by == 'me' ? 'them' : 'me',
    createdAt: ago(made),
    unlockAt: now.add(Duration(days: openDays, minutes: -5)),
    title: title,
    surpriseType: s,
    openedAt: opened ? ago(1) : null,
  );
  final capsules = [
    for (var i = 0; i < 7; i++) cap('r$i', CapsuleKind.reason, i.isEven ? 'them' : 'me', -i, opened: i > 2),
    cap('l1', CapsuleKind.letter, 'them', 12, title: 'Open when you miss me more than you can say out loud'),
    cap('l2', CapsuleKind.letter, 'them', -1, title: 'Open on your birthday'),
    cap('l3', CapsuleKind.letter, 'them', -9, title: 'Open when you’re sad', opened: true),
    cap('l4', CapsuleKind.letter, 'me', 200, title: 'Open when you can’t sleep'),
    cap('l5', CapsuleKind.letter, 'me', -6, title: 'For your first day', opened: true),
    cap('s1', CapsuleKind.surprise, 'them', -1, s: SurpriseType.gift),
    cap('s2', CapsuleKind.surprise, 'them', 3, s: SurpriseType.photo),
    cap('s3', CapsuleKind.surprise, 'me', -3, s: SurpriseType.compliment, opened: true),
    cap('s4', CapsuleKind.surprise, 'me', 8, s: SurpriseType.note),
  ];
  Countdown ev(
    String id,
    String t,
    int d,
    EventCategory c, {
    String e = '🎬',
    bool all = false,
    Map<String, int> r = const {},
    bool cd = false,
    bool alarm = false,
    String place = '',
  }) => Countdown(
    id: id,
    title: t,
    date: DateTime(now.year, now.month, now.day + d, all ? 0 : 19, all ? 0 : 30),
    hasTime: !all,
    createdBy: 'them',
    emoji: e,
    category: c,
    ratings: r,
    showAsCountdown: cd,
    alarm: alarm,
    place: place,
  );
  final events = [
    ev(
      'e1',
      'Dinner at Luigi’s with everyone from work',
      3,
      EventCategory.date,
      cd: true,
      alarm: true,
      place: 'Luigi’s, 14 Harbour Street, second floor',
    ),
    ev('e2', 'Paris', 41, EventCategory.trip, all: true, cd: true),
    ev('e3', 'Movie night', -4, EventCategory.date),
    ev('e4', 'Picnic by the lake', -15, EventCategory.date, r: const {'me': 5, 'them': 4}),
    ev('e5', 'Mum’s birthday', 0, EventCategory.birthday, all: true),
    ev('e6', 'Long call', 0, EventCategory.call),
  ];
  const lists = [
    TodoList(id: 'l1', title: 'This weekend', createdBy: 'me', emoji: '🧺'),
    TodoList(id: 'l2', title: 'Things to fix around the new apartment', createdBy: 'them', emoji: '🔧'),
  ];
  final todos = [
    Todo(
      id: '1',
      listId: 'l1',
      text: 'Book the restaurant for Saturday before they fill up again like last time',
      createdBy: 'me',
      assignee: 'me',
      due: ago(1),
    ),
    Todo(id: '2', listId: 'l1', text: 'Pick a movie', createdBy: 'them', due: now.add(const Duration(days: 1))),
    const Todo(id: '3', listId: 'l1', text: 'Buy snacks', createdBy: 'them', assignee: 'them'),
    Todo(id: '4', listId: 'l1', text: 'Call the landlord', createdBy: 'me', doneBy: 'them', doneAt: ago(0, 2)),
    const Todo(id: '5', listId: 'l2', text: 'Kitchen tap', createdBy: 'me'),
  ];
  final wishes = [
    const Wish(
      id: 'w1',
      title: 'Sunset picnic by the lake',
      createdBy: 'me',
      category: WishCategory.date,
      note: 'With the blue blanket and that lemonade you like',
    ),
    const Wish(
      id: 'w2',
      title: 'Weekend in Lisbon',
      createdBy: 'them',
      category: WishCategory.travel,
      price: '€400',
      url: 'https://example.com/x',
    ),
    const Wish(
      id: 'w3',
      title: 'Fluffy winter socks',
      createdBy: 'them',
      ownerUid: 'them',
      category: WishCategory.gift,
      price: '€12',
      note: 'The really soft ones',
    ),
    const Wish(
      id: 'w4',
      title: 'Noise-cancelling headphones',
      createdBy: 'me',
      ownerUid: 'me',
      category: WishCategory.gift,
    ),
    Wish(id: 'w5', title: 'That ramen place', createdBy: 'me', category: WishCategory.restaurant, doneAt: ago(5)),
  ];
  DailyQuestion dq(int d, {bool shown = true, bool mine = true}) => DailyQuestion(
    date: dayKey(ago(d)),
    questionId: 'q$d',
    text: 'What’s one small thing I did this month that you still think about?',
    answeredBy: shown ? const ['me', 'them'] : (mine ? const ['me'] : const ['them']),
    revealed: shown,
    answers: shown
        ? const {
            'me': 'When you waited for me outside in the rain, without saying anything about it.',
            'them': 'The soup.',
          }
        : const {},
    myAnswer: mine ? 'When you waited for me outside in the rain.' : null,
    dayNumber: 40 - d,
  );
  final nights = [
    for (var i = 0; i < 5; i++)
      Goodnight(
        night: Goodnight.keyFor(ago(i)),
        entries: {
          'them': GoodnightEntry(
            message: 'Sleep well, see you in my dreams',
            moment: 'Lunch in the park with you',
            kiss: i.isEven,
            sentAt: ago(i),
          ),
          if (i != 0) 'me': GoodnightEntry(message: 'Night night', sentAt: ago(i)),
        },
      ),
  ];
  final meters = [
    for (var i = 0; i < 9; i++)
      MissMeter(
        date: dayKey(ago(i)),
        answeredBy: i == 0 ? const ['them'] : const ['me', 'them'],
        revealed: i > 0,
        values: i > 0 ? {'me': 40 + i * 6, 'them': 95 - i * 5} : const {},
      ),
  ];
  final moods = [
    for (var i = 0; i < 12; i++)
      for (final u in ['me', 'them'])
        MoodEntry(uid: u, date: dayKey(ago(i)), emoji: '😊', label: i.isEven ? 'Happy' : 'Tired'),
  ];
  final shrine = {
    for (final u in ['me', 'them'])
      u: Shrine(
        ownerUid: u,
        title: 'All the reasons this one is my favourite human',
        photos: const ['a', 'b', 'c'],
        favorites: const [
          ShrineFavorite('Song', 'Something by the Beatles'),
          ShrineFavorite('Food', 'Kacchi biryani, extra potato'),
        ],
        messages: const [
          'You laugh at my worst jokes.',
          'You remember every tiny thing I tell you, even the boring ones.',
        ],
        pinnedItemIds: const ['i1', 'i4'],
      ),
  };

  Future<void> open(
    WidgetTester tester,
    Widget page, {
    PairMode mode = PairMode.couple,
    double width = 360,
    double height = 800,
    double text = 1,
    Brightness brightness = Brightness.light,
    List<String> frozen = const [],
    String? language,
  }) async {
    _pageVisible.value = true;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, height);
    const bars = FakeViewPadding(top: 35, bottom: 24);
    tester.view
      ..padding = bars
      ..viewPadding = bars;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'app_language': ?language});
    final prefs = await SharedPreferences.getInstance();
    final pair = Pair(
      id: 'p',
      memberIds: const ['me', 'them'],
      mode: mode,
      pairedAt: since,
      anniversary: ago(800),
      streak: Streak(
        count: 34,
        best: 51,
        activeToday: const ['them'],
        activeDate: dayKey(now),
        lastBothActiveDate: dayKey(ago(1)),
        frozenDates: frozen,
      ),
      plant: const Plant(stage: 5),
      stats: const PairStats(itemsSent: 214, questionsAnswered: 66, tapsSent: 1240, goodnightsBoth: 48),
      dateGoal: const DateGoal(count: 2),
      lastMetAt: ago(9),
      timezone: 'Asia/Dhaka',
    );

    AppTheme.useHeadingFontFor(language ?? 'en');
    addTearDown(() => AppTheme.useHeadingFontFor('en'));
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          widgetDeviceStatusProvider.overrideWith(
            (_) async => const WidgetDeviceStatus(
              notifications: false,
              batteryExempt: false,
              backgroundRestricted: true,
              powerSave: true,
            ),
          ),
          widgetLastUpdateProvider.overrideWith((_) async => DateTime(2026, 12, 31, 23, 59)),
          savedSendStatusProvider.overrideWith((_) => const AsyncData((waiting: 123, failed: 12))),
          backendProvider.overrideWithValue(_Backend()),
          prefsProvider.overrideWithValue(prefs),
          authUidProvider.overrideWith((_) => Stream.value('me')),
          pairIdProvider.overrideWithValue('p'),
          meProvider.overrideWith(
            (_) => Stream.value(
              AppUser(
                uid: 'me',
                displayName: 'Alexandra',
                createdAt: since,
                pairId: 'p',
                timezone: 'Asia/Dhaka',
                mood: Mood(emoji: '😊', label: 'Happy', updatedAt: now),
              ),
            ),
          ),
          pairProvider.overrideWith((_) => Stream.value(pair)),
          partnerProvider.overrideWith(
            (_) => Stream.value(
              AppUser(
                uid: 'them',
                displayName: _name,
                createdAt: since,
                pairId: 'p',
                timezone: 'America/Los_Angeles',
                mood: Mood(emoji: '🥰', label: 'Missing you', updatedAt: ago(0, 1)),
                status: StatusText(text: 'In a meeting that could have been an email', updatedAt: ago(0, 1)),
              ),
            ),
          ),
          goodnightsProvider.overrideWith((_) => Stream.value(nights)),
          timelineProvider.overrideWith((_) => Stream.value(timeline)),
          gamesProvider.overrideWith((_) => Stream.value(games)),
          myQuestionsProvider.overrideWith(
            (_) => Stream.value([
              for (var i = 0; i < 4; i++)
                MyQuestion(
                  id: 'm$i',
                  authorUid: 'me',
                  text: q[i].text,
                  options: q[i].options,
                  answer: 1,
                  createdAt: ago(i),
                ),
            ]),
          ),
          itemsProvider.overrideWith((_) => Stream.value(items)),
          firstItemProvider.overrideWith((_) async => items.last),
          onThisDayProvider.overrideWith((_) async => null),
          eventsProvider.overrideWith((_) => Stream.value(events)),
          todayQuestionProvider.overrideWith((_) => Stream.value(dq(0, shown: false))),
          pastQuestionsProvider.overrideWith((_) => Stream.value([for (var i = 1; i < 8; i++) dq(i)])),
          wishesProvider.overrideWith((_) => Stream.value(wishes)),
          wishClaimsProvider.overrideWith((_) => Stream.value({'w3'})),
          capsulesProvider.overrideWith((_) => Stream.value(capsules)),
          missMetersProvider.overrideWith((_) => Stream.value(meters)),
          moodLogProvider.overrideWith((_) => Stream.value(moods)),
          shrinesProvider.overrideWith((_) => Stream.value(shrine)),
          todoListsProvider.overrideWith((_) => Stream.value(lists)),
          todosProvider.overrideWith((_) => Stream.value(todos)),
          messagesProvider.overrideWith((_) => Stream.value(const [])),
          chatStateProvider.overrideWith((_) => Stream.value(const {})),
          latestTapProvider.overrideWith((_) => Stream.value(null)),
        ],
        child: MaterialApp(
          theme: _layoutTheme(brightness, mode),
          localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
          supportedLocales: [for (final l in AppLanguage.values) l.locale],
          locale: Locale(language ?? 'en'),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true, textScaler: TextScaler.linear(text)),
            child: StatusBarIcons(child: child!),
          ),
          home: Builder(
            builder: (context) => RepaintBoundary(
              key: _captureKey,
              child: ColoredBox(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: ValueListenableBuilder(
                  valueListenable: _pageVisible,
                  builder: (_, visible, _) => visible ? page : const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> close(WidgetTester tester) async {
    _pageVisible.value = false;
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 20));
  }

  final pages = <(String, Widget)>[
    ('home', const HomeScreen()),
    ('together', const TogetherScreen()),
    ('me', const MeScreen()),
    ('memories', const MemoriesScreen()),
    ('insights', const InsightsScreen()),
    ('games', const GamesScreen()),
    ('game_subject', const GamePlayScreen(gameId: 'g1')),
    ('game_guess', const GamePlayScreen(gameId: 'g2')),
    ('game_done', const GamePlayScreen(gameId: 'g3')),
    ('myquestions', const MyQuestionsScreen()),
    ('dates', const DatePlannerScreen()),
    ('calendar', const CalendarScreen()),
    ('event', const EventEditScreen(category: EventCategory.trip)),
    ('todos', const TodoScreen()),
    ('wishlist', const WishlistScreen()),
    ('timeline', const TimelineScreen()),
    ('timeline_edit', const TimelineEditScreen(entryId: 't1')),
    ('letters', const LettersScreen()),
    ('letter_open', const LetterScreen(capsuleId: 'l3')),
    ('letter_sealed', const LetterScreen(capsuleId: 'l1')),
    ('reasons', const ReasonsScreen()),
    ('surprises', const SurprisesScreen()),
    ('shrine', const ShrineScreen()),
    ('goodnight', const GoodnightScreen()),
    ('question', const QuestionScreen()),
    ('question_history', const QuestionHistoryScreen()),
    ('miss', const MissMeterScreen()),
    ('plant', const PlantScreen()),
    ('partner', const PartnerProfileScreen()),
    ('relationship', const RelationshipScreen()),
  ];

  final layoutPages = [
    ...pages,
    ('notification_preview', const NotificationPreviewScreen()),
    ('chat_library', const ChatLibraryScreen()),
    (
      'usage_consent',
      const Scaffold(
        body: SafeArea(child: SingleChildScrollView(child: UsageMetricsSetting(pairing: true))),
      ),
    ),
    ('widget_status', const WidgetDiagnosticsScreen()),
    ('startup_error', StartupErrorScreen(timedOut: false, onRetry: () {})),
    ('startup_timeout', StartupErrorScreen(timedOut: true, onRetry: () {})),
    ('settings', const SettingsScreen()),
    ('privacy', const PrivacyScreen()),
    ('help', const HelpScreen()),
    ('widget_help', const WidgetHelpScreen()),
    ('widgets', const WidgetsScreen()),
    ('always', const AlwaysWithMeScreen()),
    ('mood', const MoodScreen()),
    ('plus', const PaywallScreen(trigger: 'calls')),
    ('lock', const AppLockScreen()),
    ('schedule', const GameScheduleScreen()),
    ('question_new', const MyQuestionEditor()),
    ('wish_new', const WishEditScreen()),
    ('surprise_new', const NewSurpriseScreen(type: SurpriseType.note)),
    ('welcome', const WelcomeScreen()),
    ('email', const EmailSignInScreen()),
    ('intro', const IntroScreen()),
    ('profile', const ProfileScreen(editing: true)),
    ('pair_mode', const ModeScreen()),
    ('invite', const InviteScreen()),
    ('pair_code', const CodeScreen()),
    ('paired', const PairedScreen()),
    ('widget_tutorial', const WidgetTutorialScreen()),
    ('notification_permission', const NotificationsPermissionScreen()),
    ('send_photo', const SendScreen()),
    ('send_note', const SendScreen(initialTab: 'note')),
    ('send_doodle', const SendScreen(initialTab: 'doodle')),
    ('chat', const ChatScreen()),
  ];

  if (_scriptFontDirectory.isNotEmpty) {
    group('localized controls fit:', () {
      for (final language in AppLanguage.values) {
        testWidgets(language.name, (tester) async {
          for (final selected in [0, 1, 3, 4]) {
            await open(
              tester,
              Scaffold(
                bottomNavigationBar: NavDock(selected: selected, onSelect: (_) {}),
              ),
              width: 320,
              height: 640,
              text: 1.5,
              language: language.name,
            );
            await _checkLayout(tester, language, '${language.name}_nav_$selected');
            await close(tester);
          }
          await open(tester, const MeScreen(), width: 320, height: 640, text: 1.5, language: language.name);
          final title = lookupAppLocalizations(language.locale).settingsLanguage;
          final pageScroll = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
          while (find.text(title).hitTestable().evaluate().isEmpty) {
            expect(pageScroll.pixels, lessThan(pageScroll.maxScrollExtent));
            pageScroll.jumpTo((pageScroll.pixels + 120).clamp(0, pageScroll.maxScrollExtent));
            await tester.pump(const Duration(milliseconds: 500));
          }
          await tester.tap(find.text(title).hitTestable());
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          expect(find.byType(BottomSheet), findsOneWidget);
          await _checkLayout(tester, language, '${language.name}_language_picker', capture: true);
          final list = tester
              .stateList<ScrollableState>(
                find.descendant(of: find.byType(BottomSheet), matching: find.byType(Scrollable)),
              )
              .where((s) => s.position.axis == Axis.vertical)
              .first;
          while (list.position.pixels < list.position.maxScrollExtent) {
            list.position.jumpTo((list.position.pixels + 250).clamp(0, list.position.maxScrollExtent));
            await tester.pump();
            await _checkLayout(tester, language, '${language.name}_language_picker_${list.position.pixels.round()}');
          }
          await close(tester);
        });
      }
    });
    group('localized streak summaries keep whole words:', () {
      for (final language in AppLanguage.values) {
        testWidgets(language.name, (tester) async {
          await open(tester, const TogetherScreen(), width: 320, height: 640, text: 1.5, language: language.name);
          final title = find.text(lookupAppLocalizations(language.locale).togDayStreak(34));
          final paragraph = tester.renderObject<RenderParagraph>(
            find.descendant(of: title, matching: find.byType(RichText)).first,
          );
          expect(paragraph.getMinIntrinsicWidth(double.infinity), lessThanOrEqualTo(paragraph.size.width + 0.6));
          expect(tester.takeException(), isNull);
          expect(_squeezed(tester), isEmpty);
          await _capture(tester, '${language.name}_320_1.5_together');
          await close(tester);
          await open(tester, const HomeScreen(), width: 320, height: 640, text: 1.5, language: language.name);
          final progressTitle = find.text(lookupAppLocalizations(language.locale).homeProgress);
          final progress = tester.renderObject<RenderParagraph>(
            find.descendant(of: progressTitle, matching: find.byType(RichText)).first,
          );
          expect(progress.getMinIntrinsicWidth(double.infinity), lessThanOrEqualTo(progress.size.width + 0.6));
          expect(tester.takeException(), isNull);
          expect(_squeezed(tester), isEmpty);
          await _capture(tester, '${language.name}_320_1.5_home');
          await close(tester);
        });
      }
    });
  }

  for (final (mode, width, height, text, brightness, language) in [
    (PairMode.friends, 360.0, 800.0, 1.3, Brightness.light, AppLanguage.en),
    if (_scriptFontDirectory.isNotEmpty)
      for (final l in AppLanguage.values) (PairMode.friends, 411.0, 914.0, 1.0, Brightness.light, l),
    for (final l in AppLanguage.values.where(_hasFont)) (PairMode.couple, 320.0, 640.0, 1.5, Brightness.dark, l),
  ]) {
    group('nothing runs over at ${width.round()} wide, text $text, ${language.name}:', () {
      for (final (name, page) in _scriptFontDirectory.isEmpty ? pages : layoutPages) {
        testWidgets(name, (tester) async {
          await open(
            tester,
            page,
            mode: mode,
            width: width,
            height: height,
            text: text,
            brightness: brightness,
            language: language.name,
          );
          final screenshot = '${language.name}_${width.round()}_${text}_$name';
          await _checkLayout(
            tester,
            language,
            screenshot,
            capture: const {
              'home',
              'me',
              'settings',
              'together',
              'calendar',
              'widgets',
              'widget_status',
              'notification_preview',
              'chat_library',
            }.contains(name),
          );
          // On to the end: lists build what comes into view.
          final list = tester
              .stateList<ScrollableState>(find.byType(Scrollable))
              .where((s) => s.position.axis == Axis.vertical && s.position.hasContentDimensions)
              .where((s) => s.position.maxScrollExtent > 0)
              .firstOrNull;
          while (list != null && list.position.pixels < list.position.maxScrollExtent) {
            list.position.jumpTo((list.position.pixels + height / 2).clamp(0, list.position.maxScrollExtent));
            await tester.pump(const Duration(milliseconds: 500));
            await _checkLayout(tester, language, '${screenshot}_${list.position.pixels.round()}');
          }
          await close(tester);
        });
      }
    });
  }

  // What people wrote themselves stays as it is; the app's own words don't.
  group('no English left:', () {
    for (final (language, mode) in [
      for (final l in _others)
        for (final m in PairMode.values) (l, m),
    ]) {
      for (final (name, page) in [
        ...pages,
        ('widgets', const WidgetsScreen()),
        ('always', const AlwaysWithMeScreen()),
        ('mood', const MoodScreen()),
        ('plus', const PaywallScreen(trigger: 'calls')),
        ('lock', const AppLockScreen()),
        ('schedule', const GameScheduleScreen()),
        ('question_new', const MyQuestionEditor()),
        ('question_edit', const MyQuestionEditor(questionId: 'm1')),
        ('wish_new', const WishEditScreen()),
        ('wish_gift', const WishEditScreen(category: WishCategory.gift)),
        ('wish_edit', const WishEditScreen(wishId: 'w2')),
        for (final t in SurpriseType.values) ('surprise_${t.name}', NewSurpriseScreen(type: t)),
        ('timeline_new', const TimelineEditScreen()),
        ('packs', const QuestionScreen(choosePack: true)),
        ('update', const UpdatePage(url: '')),
        ('widget_status', const WidgetDiagnosticsScreen()),
        ('notification_preview', const NotificationPreviewScreen()),
        ('chat_library', const ChatLibraryScreen()),
        (
          'usage_consent',
          const Scaffold(
            body: SafeArea(child: SingleChildScrollView(child: UsageMetricsSetting(pairing: true))),
          ),
        ),
      ]) {
        testWidgets('$name (${language.name}, ${mode.name})', (tester) async {
          await open(
            tester,
            page,
            mode: mode,
            width: _hasFont(language) ? 320 : 411,
            height: 5200,
            language: language.name,
          );
          final error = tester.takeException();
          if (error != null) expect(_hasFont(language) ? error : null, isNull);
          if (error != null) expect('$error', contains('overflowed'));
          expect(_englishLeft(tester, language), isEmpty);
          await close(tester);
        });
      }
    }
  });

  group('read whole at the normal text size:', () {
    testWidgets('the goodnight buttons', (tester) async {
      for (final width in [320.0, 360.0, 411.0]) {
        await open(tester, const GoodnightScreen(), width: width, height: 1600);
        final (photo, voice) = (find.text('Add a photo'), find.text('Voice note'));
        expect(_cut(tester, photo), isFalse, reason: '$width');
        expect(_cut(tester, voice), isFalse, reason: '$width');
        // Side by side but on the smallest phones.
        expect(tester.getCenter(photo).dy == tester.getCenter(voice).dy, width > 320, reason: '$width');
        await close(tester);
      }
    });

    testWidgets('who sent a surprise', (tester) async {
      for (final width in [320.0, 360.0]) {
        await open(tester, const SurprisesScreen(), width: width, height: 1600);
        final words = find.text('$_name sent you a surprise!');
        expect(_cut(tester, words), isFalse);
        final mascot = find.descendant(
          of: find.ancestor(of: words, matching: find.byType(Stack)).first,
          matching: find.byType(Image),
        );
        expect(tester.getRect(words).overlaps(tester.getRect(mascot).deflate(6)), isFalse, reason: '$width');
        await close(tester);
      }
    });

    testWidgets('the day a letter opens, with its year', (tester) async {
      await open(tester, const LettersScreen(), height: 1600);
      final date = find.textContaining('Opens for $_name');
      expect(tester.widget<Text>(date).data, contains(RegExp(r'\d{4}$')));
      expect(_cut(tester, date), isFalse);
      await close(tester);
    });

    testWidgets('a rated date’s title and both ratings', (tester) async {
      await open(tester, const DatePlannerScreen(), height: 1600);
      final title = find.text('Picnic by the lake');
      expect(_cut(tester, title), isFalse);
      final card = find.ancestor(of: title, matching: find.byType(InkWell)).first;
      final names = find.descendant(of: card, matching: find.text(_name));
      expect(_cut(tester, names), isFalse);
      expect(tester.getRect(names).top, greaterThan(tester.getRect(title).bottom));
      await close(tester);
    });

    testWidgets('a letter’s title', (tester) async {
      await open(tester, const LettersScreen(), height: 1600);
      expect(_cut(tester, find.textContaining('Open when you miss me')), isFalse);
      await close(tester);
    });

    testWidgets('the place of a plan', (tester) async {
      for (final page in [const CalendarScreen(), const DatePlannerScreen()]) {
        await open(tester, page, height: 2400);
        expect(_cut(tester, find.textContaining(RegExp(r'7:30\sPM · Luigi'))), isFalse, reason: '$page');
        await close(tester);
      }
    });

    testWidgets('names in the miss-o-meter’s past days', (tester) async {
      await open(tester, const MissMeterScreen(), width: 320, height: 1600, text: 1.5);
      final pills = find.textContaining('$_name 9');
      final line = tester.getSize(find.textContaining('You 46%')).height;
      expect(tester.getSize(pills.first).height, line);
      await close(tester);
    });
  });

  testWidgets('a day a freeze covered has its own mark in the week', (tester) async {
    // The pair's own week, in its time zone: Sunday is always in it, but
    // when that's today it can't have been missed yet.
    final today = wallClockIn('Asia/Dhaka');
    final sunday = startOfWeek(DateTime(today.year, today.month, today.day));
    await open(tester, const TogetherScreen(), text: 1.5);
    expect(find.text('❄️'), findsNothing);
    await close(tester);
    await open(tester, const TogetherScreen(), text: 1.5, frozen: [dayKey(sunday)]);
    expect(tester.takeException(), isNull);
    expect(find.text('❄️'), sunday.day == today.day ? findsNothing : findsOneWidget);
    expect(find.text('❄️ A freeze covered Sun'), findsOneWidget);
    await close(tester);
  });

  testWidgets('Together starts with at most three things for today', (tester) async {
    await open(tester, const TogetherScreen(), height: 2400);
    expect(find.text('For today'), findsOneWidget);
    final titles = [
      'Read your letter',
      'Unwrap your surprise',
      'Your turn to play',
      'Answer today’s question',
      'Say goodnight back',
      'Open today’s reason',
      'Say how much you miss $_name',
    ];
    final shown = titles.where((t) => find.text(t).evaluate().isNotEmpty).length;
    expect(shown, inInclusiveRange(1, 3));
    await close(tester);
  });

  testWidgets('big text: today’s rituals and your partner’s time read whole', (tester) async {
    await open(tester, const HomeScreen(), width: 320, height: 3200, text: 1.5);
    for (final t in [
      'Answer today’s question',
      'Land on $_name’s home screen',
      'A soft buzz that says “thinking of you”',
    ]) {
      expect(_cut(tester, find.text(t)), isFalse, reason: t);
    }
    await close(tester);
    await open(tester, const CalendarScreen(), width: 320, height: 3200, text: 1.5);
    expect(
      _cut(tester, find.descendant(of: find.byType(EventTile), matching: find.textContaining('Dinner at'))),
      isFalse,
    );
    final times = find.textContaining('for $_name');
    expect(times, findsWidgets);
    for (var i = 0; i < times.evaluate().length; i++) {
      expect(_cut(tester, times.at(i)), isFalse);
    }
    await close(tester);
  });

  testWidgets('an opened letter can be shared, after seeing the picture', (tester) async {
    final share = find.text('Share this letter');
    // Sealed for you, or written by you and not out yet: nothing to share.
    for (final id in ['l1', 'l4']) {
      await open(tester, LetterScreen(capsuleId: id));
      expect(share, findsNothing, reason: id);
      await close(tester);
    }
    for (final (id, by) in [('l3', _name), ('l5', 'Alexandra')]) {
      for (final (width, text) in [(360.0, 1.0), (320.0, 1.5)]) {
        await open(
          tester,
          LetterScreen(capsuleId: id),
          width: width,
          text: text,
        );
        await tester.scrollUntilVisible(share, 200, scrollable: find.byType(Scrollable).first);
        await tester.pump(const Duration(seconds: 1));
        await tester.tap(share);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
        final sheet = find.byType(BottomSheet);
        Finder inSheet(Finder f) => find.descendant(of: sheet, matching: f);
        expect(inSheet(find.textContaining('ordinary Tuesday')), findsOneWidget);
        expect(inSheet(find.textContaining('— $by, ')), findsOneWidget);
        expect(inSheet(find.text('An app for couples & besties')), findsOneWidget);
        expect(tester.getRect(inSheet(find.text('Share'))).bottom, lessThan(800));
        await close(tester);
      }
    }
  });

  testWidgets('big text: the widget gallery has whole names and lines', (tester) async {
    for (final (width, text) in [(360.0, 1.0), (360.0, 1.3), (320.0, 1.5)]) {
      await open(tester, const WidgetsScreen(), width: width, height: 3600, text: text);
      final tiles = find.byWidgetPredicate((w) => '${w.runtimeType}' == '_TileView');
      expect(tiles, findsNWidgets(4));
      expect(_broken(tester, tiles), isEmpty, reason: '$width, $text');
      expect(_squeezed(tester), isEmpty, reason: '$width, $text');
      for (final t in ['$_name, on your home\u00A0screen', 'Love photo', 'Countdown', 'Love plant', 'Always with me']) {
        expect(_cut(tester, find.text(t)), isFalse, reason: '$t at $width, $text');
      }
      // The countdown sits beside the photo, and the photo ends level with the
      // plant; one under the other on the smallest phone with the biggest text.
      final [photo, countdown, plant, _] = [for (var i = 0; i < 4; i++) tester.getRect(tiles.at(i))];
      expect(photo.top == countdown.top, width == 360, reason: '$width, $text');
      if (width == 360) expect(photo.bottom, moreOrLessEquals(plant.bottom, epsilon: 0.1));
      await close(tester);
    }
  });

  // (The "Chat heads" row is the same, but is only there on Android.)
  testWidgets('big text: a notification setting isn’t squeezed by the tag beside it', (tester) async {
    for (final (text, under) in [(1.0, false), (1.3, true)]) {
      await open(tester, const SettingsScreen(), height: 3600, text: text);
      final words = tester.getRect(find.text('Always delivered to your widget. Change the sound in Android settings.'));
      expect(tester.getRect(find.text('Always on')).top > words.bottom, under, reason: '$text');
      if (under) expect(words.width, greaterThan(200));
      await close(tester);
    }
  });

  testWidgets('big text: both times for a surprise read whole', (tester) async {
    await open(tester, const NewSurpriseScreen(type: SurpriseType.note), width: 320, height: 1600, text: 1.5);
    final (now, later) = (find.text('Right now'), find.text('Surprise them'));
    expect(_cut(tester, later), isFalse);
    double height(Finder f) =>
        tester.getSize(find.ancestor(of: f, matching: find.byType(AnimatedContainer)).first).height;
    expect(height(now), height(later));
    await close(tester);
  });

  testWidgets('big text: the relationship line keeps its icon, and the nickname’s hint is whole', (tester) async {
    for (final mode in PairMode.values) {
      await open(tester, const RelationshipScreen(), mode: mode, width: 320, height: 1600, text: 1.5);
      final line = find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().contains(' for 800 days'));
      expect(line, findsOneWidget);
      final icon = find.descendant(of: line, matching: find.byType(AppIcon));
      expect(tester.widget<AppIcon>(icon).icon, mode == PairMode.couple ? AppIcons.favorite : AppIcons.people);
      expect(_cut(tester, find.text('Their nickname')), isFalse);
      await close(tester);
    }
  });

  testWidgets('today’s plans are not listed again under "Coming up"', (tester) async {
    await open(tester, const CalendarScreen(), height: 2400);
    final birthday = find.widgetWithText(EventTile, 'Mum’s birthday');
    expect(birthday, findsOneWidget);
    expect(tester.getRect(birthday).top, lessThan(tester.getRect(find.text('Coming up')).top));
    // Another day picked: today's are still to come.
    await tester.tap(find.text('${now.day == 15 ? 16 : 15}'));
    await tester.pump(const Duration(seconds: 1));
    expect(birthday, findsOneWidget);
    expect(tester.getRect(birthday).top, greaterThan(tester.getRect(find.text('Coming up')).top));
    await close(tester);
  });

  testWidgets('your own answer has your initial, not the one of "You"', (tester) async {
    for (final page in [const QuestionScreen(), const QuestionHistoryScreen()]) {
      await open(tester, page, height: 1600);
      expect(find.text('You'), findsWidgets);
      expect(find.text('Y'), findsNothing);
      // Yours on pink, your partner's on violet.
      Color? behind(String letter) {
        final circle = find.ancestor(of: find.text(letter), matching: find.byType(Container)).first;
        return (tester.widget<Container>(circle).decoration as BoxDecoration?)?.color;
      }

      expect(behind('A'), const Color(0xFFFF8CC6), reason: '$page');
      if (page is QuestionHistoryScreen) expect(behind('C'), Brand.royal);
      await close(tester);
    }
  });

  testWidgets('the Love tab’s count shows in full', (tester) async {
    for (final (width, text) in [(360.0, 1.0), (360.0, 1.3), (320.0, 1.5)]) {
      await open(tester, const TogetherScreen(), width: width, text: text);
      final count = tester.getRect(
        find.descendant(
          of: find.ancestor(of: find.text('Love'), matching: find.byType(FittedBox)),
          matching: find.text('4'),
        ),
      );
      final next = tester.getRect(find.ancestor(of: find.text('Plan'), matching: find.byType(AnimatedContainer)));
      expect(count.right, lessThan(next.left), reason: '$width, $text');
      await close(tester);
    }
  });

  test('a tap between best friends has no heart, a chosen one keeps its emoji', () {
    expect(TapKind.heart.line(PairMode.couple), 'is thinking of you 💗');
    expect(TapKind.heart.line(PairMode.friends), 'is thinking of you ✨');
    expect(TapKind.byId('hug').line(PairMode.friends), 'sent you a big warm hug 🤗');
  });

  testWidgets('best friends’ pages have no couple hearts', (tester) async {
    for (final (page, preview) in <(Widget, Type)>[
      (const AlwaysWithMeScreen(), AlwaysWidgetPreview),
      (const WidgetsScreen(), CountdownWidgetPreview),
      (const WidgetsScreen(), PhotoWidgetPreview),
      (const LettersScreen(), LettersScreen),
      (const SurprisesScreen(), SurprisesScreen),
      (const WishlistScreen(), WishlistScreen),
      (const NotificationsPermissionScreen(), NotificationsPermissionScreen),
      (const PaywallScreen(trigger: 'me'), PaywallScreen),
      (const ReplyScreen(), ReplyScreen),
    ]) {
      for (final mode in PairMode.values) {
        await open(tester, page, mode: mode, height: 3000);
        expect(find.byType(preview), findsWidgets);
        final hearts = find.textContaining(RegExp('💕|💞|💗|💌|💖'));
        expect(hearts, mode == PairMode.couple ? findsWidgets : findsNothing, reason: '$page, $mode');
        await close(tester);
      }
    }
  });
}
