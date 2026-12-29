import 'dart:convert';
import 'dart:math' as math;

import 'package:closer_app/app/nav_dock.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/note_renderer.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/insights/insights_screen.dart';
import 'package:closer_app/features/love/goodnight_screen.dart';
import 'package:closer_app/features/love/letters_screens.dart';
import 'package:closer_app/features/love/surprise_screens.dart';
import 'package:closer_app/features/love/timeline_screens.dart';
import 'package:closer_app/features/me/always_with_me_screen.dart';
import 'package:closer_app/features/me/mood_screen.dart';
import 'package:closer_app/features/me/relationship_screen.dart';
import 'package:closer_app/features/me/widgets_screen.dart';
import 'package:closer_app/features/memories/memories_screen.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:closer_app/features/plan/date_planner_screen.dart';
import 'package:closer_app/features/plan/wishlist_screens.dart';
import 'package:closer_app/features/send/doodle_canvas.dart';
import 'package:closer_app/features/send/send_screen.dart';
import 'package:closer_app/features/together/game_screens.dart';
import 'package:closer_app/features/together/game_setup_screens.dart';
import 'package:closer_app/features/together/question_screens.dart';
import 'package:closer_app/features/together/together_screen.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoBackend extends Fake implements CloserBackend {
  static final deleted = <String>[];
  @override
  Future<void> deleteCountdown(String id) async => deleted.add(id);
  @override
  Future<void> submitGameAnswers(String gameId, List<int> answers) async {}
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
  }) async => 0;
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
}

/// Text sizes as Android 14 and later scales them: small text grows more
/// than big text, unlike [TextScaler.linear].
class _PhoneText extends TextScaler {
  const _PhoneText(this._shown, this.textScaleFactor);

  static const large = _PhoneText([12, 15, 18, 22, 24, 26, 28, 30, 100], 1.5);
  static const largest = _PhoneText([16, 20, 24, 26, 30, 34, 36, 38, 100], 2);

  static const _sizes = <double>[8, 10, 12, 14, 18, 20, 24, 30, 100];
  final List<double> _shown;

  @override
  final double textScaleFactor;

  @override
  double scale(double fontSize) {
    if (fontSize <= _sizes.first) return fontSize * _shown.first / _sizes.first;
    if (fontSize >= _sizes.last) return fontSize;
    final i = _sizes.indexWhere((s) => s >= fontSize);
    final part = (fontSize - _sizes[i - 1]) / (_sizes[i] - _sizes[i - 1]);
    return _shown[i - 1] + part * (_shown[i] - _shown[i - 1]);
  }
}

Future<void> _open(
  WidgetTester tester,
  Widget page, {
  PairMode mode = PairMode.friends,
  TextScaler text = TextScaler.noScaling,
  double width = 411,
  double height = 914,
  Brightness brightness = Brightness.light,
  DateTime? pairedAt,
  List<Goodnight> nights = const [],
  List<Wish> wishes = const [],
  List<Capsule> capsules = const [],
  List<Countdown> events = const [],
  DailyQuestion? question,
  List<MyQuestion> mine = const [],
  List<Game> games = const [],
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, height);
  // The small phone has a smaller camera hole.
  final bars = FakeViewPadding(top: width < 400 ? 35 : 52, bottom: 24);
  tester.view
    ..padding = bars
    ..viewPadding = bars;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final since = pairedAt ?? DateTime(2026, 11, 20);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        backendProvider.overrideWithValue(_NoBackend()),
        prefsProvider.overrideWithValue(prefs),
        authUidProvider.overrideWith((_) => Stream.value('me')),
        pairIdProvider.overrideWithValue('p'),
        meProvider.overrideWith((_) => Stream.value(AppUser(uid: 'me', displayName: 'Istiak', createdAt: since))),
        pairProvider.overrideWith(
          (_) => Stream.value(Pair(id: 'p', memberIds: const ['me', 'them'], mode: mode, pairedAt: since)),
        ),
        partnerProvider.overrideWith((_) => Stream.value(AppUser(uid: 'them', displayName: 'App', createdAt: since))),
        goodnightsProvider.overrideWith((_) => Stream.value(nights)),
        timelineProvider.overrideWith((_) => Stream.value(const [])),
        gamesProvider.overrideWith((_) => Stream.value(games)),
        myQuestionsProvider.overrideWith((_) => Stream.value(mine)),
        itemsProvider.overrideWith((_) => Stream.value(const [])),
        eventsProvider.overrideWith((_) => Stream.value(events)),
        todayQuestionProvider.overrideWith((_) => Stream.value(question)),
        wishesProvider.overrideWith((_) => Stream.value(wishes)),
        capsulesProvider.overrideWith((_) => Stream.value(capsules)),
      ],
      child: MaterialApp(
        theme: AppTheme.build(brightness, mode),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true, textScaler: text),
          child: StatusBarIcons(child: child!),
        ),
        home: page,
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 1));
}

/// [page] as a tab of the app, with the dock over its end.
Widget _inShell(Widget page) => Scaffold(
  extendBody: true,
  body: page,
  bottomNavigationBar: NavDock(selected: 2, onSelect: (_) {}),
);

/// The part of the screen the dock's bar leaves free (its Send button sticks
/// out above it).
double _dockTop(WidgetTester tester) => tester.getRect(find.byType(NavDock)).top;

/// How well [a] stands out on [b]: 1 is not at all, 3 is enough for an icon.
double _contrast(Color a, Color b) {
  final (x, y) = (a.computeLuminance(), b.computeLuminance());
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 20));
}

bool _cut(WidgetTester tester, Finder text) =>
    tester.renderObject<RenderParagraph>(find.descendant(of: text, matching: find.byType(RichText))).didExceedMaxLines;

void main() {
  setUpAll(_loadFonts);

  group('best friends', () {
    test('no kisses, dates or rings in what is suggested', () {
      String all(PairMode m) => [
        for (final (_, title) in TimelineEntry.presetsFor(m)) title,
        for (final k in TapKind.choicesFor(m)) k.label,
      ].join(' ').toLowerCase();
      for (final word in ['kiss', 'engaged', 'official', 'date']) {
        expect(all(PairMode.friends), isNot(contains(word)), reason: word);
        expect(all(PairMode.couple), contains(word), reason: word);
      }
      expect(TapKind.choicesFor(PairMode.couple), isNot(contains(TapKind.heart)));
    });

    testWidgets('say goodnight with a hug, a couple with a kiss', (tester) async {
      final night = Goodnight.keyFor(DateTime.now());
      final nights = [
        Goodnight(
          night: night,
          entries: const {'them': GoodnightEntry(message: 'Sleep well', kiss: true)},
        ),
      ];
      await _open(tester, const GoodnightScreen(), nights: nights, height: 1600);
      expect(find.text('Add a goodnight hug'), findsOneWidget);
      expect(find.textContaining('love you'), findsNothing);
      expect(find.text('🤗'), findsOneWidget);
      expect(find.text('💋'), findsNothing);
      await _close(tester);

      await _open(tester, const GoodnightScreen(), nights: nights, height: 1600, mode: PairMode.couple);
      expect(find.text('Add a goodnight kiss'), findsOneWidget);
      expect(find.text('Goodnight, love you 🌙'), findsOneWidget);
      expect(find.text('💋'), findsOneWidget);
      await _close(tester);
    });

    testWidgets('a new moment starts with an emoji from the row', (tester) async {
      for (final (mode, emoji) in [(PairMode.friends, '🤝'), (PairMode.couple, '💞')]) {
        await _open(tester, const TimelineEditScreen(), mode: mode, height: 1600);
        expect(find.text('Our first kiss'), mode == PairMode.couple ? findsOneWidget : findsNothing);
        final row = find.ancestor(
          of: find.text(emoji),
          matching: find.byWidgetPredicate((w) => w is Semantics && w.properties.selected == true),
        );
        expect(row, findsWidgets, reason: '$mode');
        await _close(tester);
      }
    });
  });

  testWidgets('goodnight: no star behind text or a button', (tester) async {
    await _open(tester, const GoodnightScreen());
    final stars = [
      for (final e in find.byWidgetPredicate((w) => w is Text && (w.data == '✦' || w.data == '·')).evaluate())
        tester.getRect(find.byWidget(e.widget)),
    ];
    expect(stars.length, greaterThan(20));
    final page = [
      for (final e in find.byType(Text).evaluate())
        if ((e.widget as Text).data case final t? when t != '✦' && t != '·')
          (t, tester.getRect(find.byWidget(e.widget))),
      ('back', tester.getRect(find.byType(HeaderIconButton))),
      ('message', tester.getRect(find.byType(TextField).first)),
    ];
    for (final s in stars) {
      for (final (what, r) in page) {
        expect(s.overlaps(r), isFalse, reason: 'a star at $s is behind "$what" at $r');
      }
    }
    await _close(tester);
  });

  group('big phone text', () {
    for (final (name, text) in [('1.5', _PhoneText.large), ('2.0', _PhoneText.largest)]) {
      testWidgets('insights fit at $name', (tester) async {
        await _open(tester, const InsightsScreen(), text: text, height: 2400);
        expect(tester.takeException(), isNull);
        expect(_cut(tester, find.text('Connected on Duosy')), isFalse);
        await _close(tester);
      });

      testWidgets('widget themes fit at $name', (tester) async {
        await _open(tester, const WidgetsScreen(), text: text, height: 2400);
        expect(tester.takeException(), isNull);
        await _close(tester);
      });

      testWidgets('the game page is not cut at $name', (tester) async {
        await _open(tester, const GamesScreen(), text: text, height: 1600);
        expect(tester.takeException(), isNull);
        for (final t in ['How well do you know me?', 'Start a new game']) {
          expect(_cut(tester, find.text(t)), isFalse, reason: t);
        }
        // And it stays off the round ends of the button.
        final button = tester.getRect(find.byType(PillButton));
        final label = tester.getRect(find.descendant(of: find.byType(PillButton), matching: find.byType(FittedBox)));
        expect(label.left - button.left, greaterThanOrEqualTo(14));
        expect(button.right - label.right, greaterThanOrEqualTo(14));
        await _close(tester);
      });

      testWidgets('ideas for a letter fit at $name', (tester) async {
        await _open(tester, const WriteLetterScreen(), text: text, height: 1600);
        expect(tester.takeException(), isNull);
        expect(_cut(tester, find.text('Open on our friendiversary')), isFalse);
        await _close(tester);
      });

      testWidgets('ideas for a question fit at $name', (tester) async {
        await _open(tester, const MyQuestionEditor(), text: text, height: 1600);
        expect(tester.takeException(), isNull);
        expect(_cut(tester, find.text('The song stuck in my head lately is…')), isFalse);
        await _close(tester);
      });

      testWidgets('stat and ritual tiles show all their words at $name', (tester) async {
        await _open(
          tester,
          const Scaffold(
            body: Column(
              children: [
                SizedBox(
                  width: 115,
                  child: StatTile(
                    icon: Icons.eco,
                    iconColor: Brand.royal,
                    tint: Colors.white,
                    label: 'Next date',
                    value: '1',
                    unit: 'of 8 grown',
                  ),
                ),
                RitualTile(
                  icon: Icons.sunny,
                  iconColor: Brand.royal,
                  title: 'Answer today’s question',
                  subtitle: 'Land on App’s home screen',
                ),
              ],
            ),
          ),
          text: text,
        );
        expect(tester.takeException(), isNull);
        for (final t in ['Next date', 'of 8 grown', 'Answer today’s question', 'Land on App’s home screen']) {
          expect(_cut(tester, find.text(t)), isFalse, reason: t);
        }
        await _close(tester);
      });
    }

    testWidgets('a very long title still ends in dots', (tester) async {
      await _open(tester, Scaffold(body: PlainPageHeader(title: 'A letter for ' * 12)));
      expect(_cut(tester, find.byType(FitText)), isTrue);
      expect(tester.takeException(), isNull);
      await _close(tester);
    });
  });

  group('the first day', () {
    test('is Day 1, not 0 days', () {
      expect((const DayTally(0, 'together').big, const DayTally(0, 'together').words), ('Day 1', 'together'));
      expect((const DayTally(1, 'together').big, const DayTally(1, 'together').words), ('1', 'day together'));
      expect((const DayTally(12, 'on Duosy').big, const DayTally(12, 'on Duosy').words), ('12', 'days on Duosy'));
    });

    testWidgets('on the insights page', (tester) async {
      await _open(tester, const InsightsScreen(), pairedAt: DateTime.now());
      expect(find.text('Day 1'), findsOneWidget);
      expect(find.text('on Duosy'), findsOneWidget);
      await _close(tester);
    });
  });

  group('small phone', () {
    const phones = [
      (name: 'a small phone', width: 360.0, height: 640.0, text: TextScaler.noScaling),
      (name: 'a long narrow phone', width: 360.0, height: 780.0, text: TextScaler.noScaling),
      (name: 'a normal phone', width: 411.0, height: 914.0, text: TextScaler.noScaling),
      (name: 'a small phone with big text', width: 360.0, height: 640.0, text: _PhoneText.large),
      (name: 'a normal phone with the biggest text', width: 411.0, height: 914.0, text: _PhoneText.largest),
    ];
    for (final p in phones) {
      for (final tab in [true, false]) {
        final where = '${p.name}${tab ? '' : ', opened over the app'}';
        Future<void> open(WidgetTester tester) => _open(
          tester,
          tab ? _inShell(const SendScreen(inTab: true)) : const SendScreen(),
          width: p.width,
          height: p.height,
          text: p.text,
        );
        // Between the kinds on top and the dock.
        void onView(WidgetTester tester, Finder f) {
          final r = tester.getRect(f);
          expect(r.top, greaterThanOrEqualTo(tester.getRect(find.byType(TabBarView)).top - 0.5));
          final end = tab ? _dockTop(tester) : tester.getRect(find.byType(TabBarView)).bottom;
          expect(r.bottom, lessThanOrEqualTo(end + 0.5));
        }

        // At the end of every kind, not stuck over it.
        Future<void> sendAtTheEnd(WidgetTester tester) async {
          final button = find.widgetWithText(PillButton, 'Send to App’s widget');
          expect(button, findsOneWidget);
          expect(find.ancestor(of: button, matching: find.byType(SingleChildScrollView)), findsOneWidget);
          await tester.ensureVisible(find.text('Also save to Memories'));
          await tester.pump(const Duration(seconds: 1));
          await tester.drag(find.text('Also save to Memories'), const Offset(0, -3000));
          await tester.pump(const Duration(seconds: 1));
          await tester.pump(const Duration(seconds: 1));
          onView(tester, button);
          expect(tester.takeException(), isNull);
        }

        testWidgets('Send has its photo buttons in view on $where', (tester) async {
          await open(tester);
          expect(tester.takeException(), isNull);
          onView(tester, find.widgetWithText(InkWell, 'Camera'));
          onView(tester, find.widgetWithText(InkWell, 'Gallery'));
          await tester.ensureVisible(find.text('Send as a secret admirer 🕵️'));
          await tester.pump();
          expect(find.text('Send as a secret admirer 🕵️').hitTestable(), findsOneWidget);
          await sendAtTheEnd(tester);
          await _close(tester);
        });

        testWidgets('there is room to write a note on $where', (tester) async {
          await open(tester);
          await tester.tap(find.text('Note'));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull);
          if (p.text == TextScaler.noScaling) {
            onView(tester, find.byType(TextField));
            // The colours were hidden behind the options.
            onView(tester, find.bySemanticsLabel(RegExp('background', caseSensitive: false)).first);
          }
          // Shown smaller where it has to be, but sent at its full size.
          expect(tester.renderObject<RenderBox>(find.byType(NoteCard)).size, Size.square(p.width - 84));
          await sendAtTheEnd(tester);
          // Scrolled away, but still there to be turned into the picture.
          expect(tester.renderObject<RenderBox>(find.byType(NoteCard)).size, Size.square(p.width - 84));
          await _close(tester);
        });

        testWidgets('Location has its camera button in view on $where', (tester) async {
          await open(tester);
          await tester.tap(find.text('Location'));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull);
          if (p.text == TextScaler.noScaling) onView(tester, find.byType(PillButton).first);
          expect(find.text('Send as a secret admirer 🕵️'), findsNothing);
          await sendAtTheEnd(tester);
          await _close(tester);
        });

        testWidgets('there is room to draw on $where', (tester) async {
          await open(tester);
          await tester.tap(find.text('Doodle'));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull);
          final canvas = tester.getRect(find.byType(DoodleCanvas));
          expect(canvas.width, greaterThanOrEqualTo(140));
          onView(tester, find.byType(DoodleCanvas));
          // Drawing downwards draws; it doesn't scroll the page.
          await tester.timedDragFrom(
            canvas.topCenter + const Offset(0, 20),
            const Offset(0, 90),
            const Duration(milliseconds: 300),
          );
          await tester.pump();
          expect(tester.getRect(find.byType(DoodleCanvas)), canvas);
          expect(tester.widget<DoodleCanvas>(find.byType(DoodleCanvas)).controller.strokes, hasLength(1));
          await sendAtTheEnd(tester);
          expect(tester.widget<DoodleCanvas>(find.byType(DoodleCanvas)).controller.strokes, hasLength(1));
          await _close(tester);
        });
      }
    }

    testWidgets('the shared question card says what Duosy is', (tester) async {
      const q = DailyQuestion(
        date: '2026-12-28',
        questionId: 'x',
        text: 'What was the best part of your day so far?',
        answeredBy: ['me', 'them'],
        revealed: true,
        answers: {'me': 'Lunch', 'them': 'A quiet morning together, with nowhere to be.'},
      );
      for (final text in [TextScaler.noScaling, _PhoneText.largest]) {
        await _open(tester, const QuestionScreen(), width: 360, height: 1400, text: text, question: q);
        expect(tester.takeException(), isNull);
        for (final t in ['Duosy · an app for two', 'A new question to share every day. Get it on Google Play.']) {
          expect(find.text(t), findsOneWidget);
          expect(_cut(tester, find.text(t)), isFalse, reason: t);
        }
        await _close(tester);
      }
    });

    testWidgets('every question pack can be seen', (tester) async {
      for (final text in [TextScaler.noScaling, _PhoneText.largest]) {
        await _open(tester, const QuestionScreen(choosePack: true), width: 360, height: 640, text: text);
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
        expect(find.text('Question packs'), findsOneWidget);
        await tester.ensureVisible(find.text('Best friends'));
        await tester.pump();
        expect(tester.getRect(find.text('Best friends')).bottom, lessThan(640 - 24));
        await _close(tester);
      }
    });

    testWidgets('the wishlist button covers nothing', (tester) async {
      await _open(tester, const WishlistScreen(), width: 360, height: 640);
      expect(find.text('Add a wish'), findsOneWidget);
      expect(tester.getRect(find.widgetWithText(PillButton, 'Add a wish')).bottom, lessThan(640 - 24));
      await tester.ensureVisible(find.text('Other'));
      await tester.pump();
      await tester.tap(find.text('Gifts'));
      await tester.pumpAndSettle();
      expect(find.text('Add a gift wish'), findsOneWidget);
      await _close(tester);

      const wish = Wish(id: 'w', title: 'See the sea', createdBy: 'me');
      await _open(tester, const WishlistScreen(), width: 360, height: 640, wishes: const [wish]);
      expect(find.text('Add a wish'), findsOneWidget);
      expect(find.byType(PillButton), findsNothing);
      await _close(tester);
    });

    for (final (width, height) in [(360.0, 640.0), (411.0, 914.0)]) {
      testWidgets('the dock leaves the empty Memories button free at $height', (tester) async {
        await _open(tester, _inShell(const MemoriesScreen()), width: width, height: height);
        expect(tester.takeException(), isNull);
        expect(tester.getRect(find.byType(PillButton)).bottom, lessThan(_dockTop(tester)));
        await _close(tester);
      });
    }
  });

  testWidgets('one button to write a letter', (tester) async {
    await _open(tester, const LettersScreen());
    expect(find.text('Write a letter'), findsOneWidget);
    await _close(tester);
    final letter = Capsule(
      id: 'c',
      kind: CapsuleKind.letter,
      authorId: 'me',
      forUid: 'them',
      createdAt: DateTime(2026, 12),
      unlockAt: DateTime(2030),
    );
    await _open(tester, const LettersScreen(), capsules: [letter]);
    expect(find.text('Write a letter'), findsOneWidget);
    await _close(tester);
  });

  for (final brightness in Brightness.values) {
    testWidgets('the "connected" icon stands out in $brightness', (tester) async {
      Color icon() =>
          tester.widget<AppIcon>(find.byWidgetPredicate((w) => w is AppIcon && w.icon == AppIcons.smartphone)).color!;
      for (final page in const [InsightsScreen(), TimelineScreen()]) {
        await _open(tester, page, brightness: brightness, height: 2400);
        final card = Theme.of(tester.element(find.byType(Scaffold).first)).extension<CloserColors>()!.card;
        expect(_contrast(icon(), card), greaterThan(3), reason: '$page');
        await _close(tester);
      }
    });
  }

  testWidgets('best friends read no "love" where a couple does', (tester) async {
    for (final mode in PairMode.values) {
      final couple = mode == PairMode.couple;
      await _open(tester, const InsightsScreen(), mode: mode, height: 6000);
      expect(find.textContaining('love tap'), couple ? findsWidgets : findsNothing);
      expect(find.textContaining('heart tap'), couple ? findsNothing : findsWidgets);
      expect(find.textContaining('love notes'), couple ? findsOneWidget : findsNothing);
      await _close(tester);
      await _open(tester, const WidgetsScreen(), mode: mode, height: 2400);
      expect(find.textContaining('Love'), couple ? findsNWidgets(2) : findsNothing);
      await _close(tester);
    }
  });

  testWidgets('an event is deleted from its card, after asking', (tester) async {
    _NoBackend.deleted.clear();
    final event = Countdown(
      id: 'e',
      title: 'A long weekend by the sea',
      date: DateTime.now().add(const Duration(days: 50)),
      hasTime: true,
      createdBy: 'me',
    );
    for (final text in [TextScaler.noScaling, _PhoneText.large, _PhoneText.largest]) {
      await _open(tester, const CalendarScreen(), text: text, width: 360, height: 3000, events: [event]);
      expect(tester.takeException(), isNull);
      final bin = find.byTooltip('Delete A long weekend by the sea');
      expect(bin, findsOneWidget);
      final button = find.ancestor(of: bin, matching: find.byType(IconButton));
      expect(tester.getSize(button).shortestSide, greaterThanOrEqualTo(44));
      await _close(tester);
    }
    await _open(tester, const CalendarScreen(), height: 3000, events: [event]);
    final bin = find.byTooltip('Delete A long weekend by the sea');
    await tester.tap(bin);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Cancel'));
    await tester.pump(const Duration(seconds: 1));
    expect(_NoBackend.deleted, isEmpty);
    await tester.tap(bin);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Delete'));
    await tester.pump(const Duration(seconds: 1));
    expect(_NoBackend.deleted, ['e']);
    await _close(tester);
  });

  group('planning', () {
    final soon = DateTime.now().add(const Duration(days: 3));
    final planned = [
      Countdown(id: 'e', title: 'Picnic', date: soon, hasTime: true, category: EventCategory.date, createdBy: 'me'),
    ];
    const idea = Wish(id: 'w', title: 'Picnic', category: WishCategory.date, createdBy: 'me');

    testWidgets('best friends hang out where a couple dates', (tester) async {
      Finder words(String word) => find.byWidgetPredicate(
        (w) => w is Text && RegExp('\\b${word}s?\\b', caseSensitive: false).hasMatch(w.data ?? ''),
      );
      for (final mode in PairMode.values) {
        final couple = mode == PairMode.couple;
        for (final (page, events, wishes) in <(Widget, List<Countdown>, List<Wish>)>[
          (const DatePlannerScreen(), const [], const []),
          (const DatePlannerScreen(), planned, const []),
          (const WishlistScreen(), const [], const []),
          (const WishlistScreen(), const [], [idea]),
          (const WishEditScreen(), const [], const []),
          (const EventEditScreen(category: EventCategory.date), const [], const []),
          (const TogetherScreen(), const [], const []),
          (const TogetherScreen(), const [], [idea]),
          (const InsightsScreen(), const [], const []),
        ]) {
          await _open(tester, page, mode: mode, height: 6000, events: events, wishes: wishes);
          if (page is TogetherScreen) {
            await tester.tap(find.text('Plan'));
            await tester.pump(const Duration(seconds: 1));
          }
          final why = '$page, $mode, ${events.length} events, ${wishes.length} wishes';
          expect(words('date'), couple ? findsWidgets : findsNothing, reason: why);
          expect(words('hangout'), couple ? findsNothing : findsWidgets, reason: why);
          expect(find.textContaining('💑'), couple ? anything : findsNothing, reason: why);
          await _close(tester);
        }
      }
      expect(dateIdeasFor(PairMode.couple), dateIdeas);
      expect(dateIdeasFor(PairMode.friends).map((i) => i.title), isNot(contains('Breakfast in bed')));
      expect(dateIdeasFor(PairMode.friends), hasLength(dateIdeas.length));
    });

    testWidgets('the button to plan a date covers nothing on a small phone', (tester) async {
      for (final text in [TextScaler.noScaling, _PhoneText.large, _PhoneText.largest]) {
        await _open(tester, const DatePlannerScreen(), mode: PairMode.couple, text: text, width: 360, height: 640);
        await tester.scrollUntilVisible(find.text('Plan a date'), 100);
        await tester.drag(find.byType(ListView), const Offset(0, -400));
        await tester.pump(const Duration(seconds: 1));
        final button = tester.getRect(find.widgetWithText(PillButton, 'Plan a date'));
        for (final t in ['No dates planned yet', 'Pick an idea and put it in the calendar 💫']) {
          expect(tester.getRect(find.text(t)).overlaps(button), isFalse, reason: '$t at $text');
        }
        expect(button.bottom, lessThanOrEqualTo(640 - 24));
        expect(tester.takeException(), isNull);
        await _close(tester);
      }
      // With one planned it floats in the corner again.
      await _open(tester, const DatePlannerScreen(), mode: PairMode.couple, events: planned);
      expect(find.text('Plan a date'), findsOneWidget);
      expect(find.byType(PillButton), findsNothing);
      await _close(tester);
    });
  });

  testWidgets('the field comes right after its ideas on a small phone', (tester) async {
    for (final text in [TextScaler.noScaling, _PhoneText.large]) {
      for (final (page, field) in <(Widget, Finder)>[
        (const TimelineEditScreen(), find.byType(TextField).first),
        (const WriteLetterScreen(), find.byType(TextField).last),
        (const MyQuestionEditor(), find.byType(TextField).first),
      ]) {
        await _open(tester, page, text: text, width: 360, height: 640);
        expect(tester.takeException(), isNull, reason: '$page');
        // Its start, and room for a line, without scrolling.
        expect(tester.getRect(field).top, lessThan(640 * 0.62), reason: '$page at $text');
        await _close(tester);
      }
    }
  });

  testWidgets('typing never closes the keyboard', (tester) async {
    for (final page in const <Widget>[
      MyQuestionEditor(),
      TimelineEditScreen(),
      WriteLetterScreen(),
      WishEditScreen(),
      EventEditScreen(),
      NewSurpriseScreen(type: SurpriseType.note),
      NewSurpriseScreen(type: SurpriseType.gift),
      MoodScreen(),
      RelationshipScreen(),
    ]) {
      await _open(tester, page, height: 2400);
      final fields = find.byType(TextField);
      expect(fields, findsWidgets, reason: '$page');
      for (var i = 0; i < fields.evaluate().length; i++) {
        await tester.showKeyboard(fields.at(i));
        for (final text in ['G', 'Gg', '']) {
          tester.testTextInput.enterText(text);
          await tester.pump(const Duration(milliseconds: 400));
          expect(tester.testTextInput.isVisible, isTrue, reason: '$page, field $i, "$text"');
        }
      }
      await _close(tester);
    }
  });

  testWidgets('a question being written isn’t thrown away by Back', (tester) async {
    await _open(tester, const MyQuestionEditor());
    await tester.enterText(find.byType(TextField).first, 'My favourite tea is…');
    await tester.pump(const Duration(seconds: 1));
    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Discard this question?'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('Back from a saved question asks only if it was changed', (tester) async {
    const saved = MyQuestion(id: 'q', authorUid: 'me', text: 'Tea or coffee?', options: ['Tea', 'Coffee'], answer: 0);
    final asks = find.text('Discard this question?');
    for (final (what, change) in <(String, Future<void> Function()?)>[
      ('nothing', null),
      ('the question', () => tester.enterText(find.byType(TextField).first, 'Tea?')),
      ('an option', () => tester.enterText(find.byType(TextField).last, 'Water')),
      ('the answer', () => tester.tap(find.bySemanticsLabel('This is my answer').last)),
    ]) {
      await _open(tester, const MyQuestionEditor(questionId: 'q'), mine: [saved]);
      expect(find.text('Tea or coffee?'), findsOneWidget);
      await change?.call();
      await tester.pump(const Duration(seconds: 1));
      await tester.binding.handlePopRoute();
      await tester.pump(const Duration(seconds: 1));
      expect(asks, change == null ? findsNothing : findsOneWidget, reason: 'changed: $what');
      await _close(tester);
    }
  });

  testWidgets('waiting in a game, you can leave without cancelling it', (tester) async {
    for (final status in [GameStatus.subjectTurn, GameStatus.guesserTurn]) {
      for (final text in [TextScaler.noScaling, _PhoneText.largest]) {
        final game = Game(
          id: 'g',
          subjectUid: status == GameStatus.subjectTurn ? 'them' : 'me',
          guesserUid: status == GameStatus.subjectTurn ? 'me' : 'them',
          questions: const [
            GameQuestion(text: 'Tea or coffee?', options: ['Tea', 'Coffee']),
          ],
          createdAt: DateTime.now(),
          status: status,
        );
        await _open(tester, const Text('before'), width: 360, height: 640, text: text, games: [game]);

        Navigator.of(tester.element(find.text('before')))
            .push(MaterialPageRoute<void>(builder: (_) => const GamePlayScreen(gameId: 'g')));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
        expect(find.text('Waiting for App'), findsOneWidget);
        // No cross that looks like a way out but cancels.
        expect(find.byTooltip('Cancel game'), findsNothing);
        await tester.ensureVisible(find.text('Cancel game'));
        await tester.tap(find.text('Cancel game'));
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('Cancel this game?'), findsOneWidget);
        await tester.tap(find.text('Keep playing'));
        await tester.pump(const Duration(seconds: 1));
        await tester.ensureVisible(find.text('Leave for now'));
        await tester.tap(find.byTooltip('Back'));
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('before'), findsOneWidget);
        await _close(tester);
      }
    }
  });

  testWidgets('with the guesses sent, there is nothing left to wait for or cancel', (tester) async {
    final game = Game(
      id: 'g',
      subjectUid: 'them',
      guesserUid: 'me',
      questions: const [
        GameQuestion(text: 'Tea or coffee?', options: ['Tea', 'Coffee']),
      ],
      createdAt: DateTime.now(),
      status: GameStatus.guesserTurn,
    );
    await _open(tester, const GamePlayScreen(gameId: 'g'), games: [game]);
    await tester.tap(find.text('Tea'));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Send my answers'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Guesses sent'), findsOneWidget);
    expect(find.text('Cancel game'), findsNothing);
    await _close(tester);
  });

  testWidgets('the compliment page fits on one screen, and every idea can be picked', (tester) async {
    for (final text in [TextScaler.noScaling, _PhoneText.largest]) {
      await _open(tester, const NewSurpriseScreen(type: SurpriseType.compliment), text: text);
      expect(tester.takeException(), isNull);
      if (text == TextScaler.noScaling) {
        expect(tester.getRect(find.text('Send the surprise')).bottom, lessThan(914 - 24));
      }
      final field = find.byType(TextField);
      expect(tester.getRect(field).bottom, lessThan(tester.getRect(find.text('Or pick one')).top));
      for (final c in compliments) {
        final chip = find.widgetWithText(ChoiceChip, c);
        await tester.ensureVisible(chip);
        await tester.pump(const Duration(milliseconds: 400));
        await tester.tap(chip);
        await tester.pump(const Duration(milliseconds: 400));
        expect(tester.widget<TextField>(field).controller!.text, c);
      }
      expect(tester.takeException(), isNull);
      await _close(tester);
    }
  });

  testWidgets('every idea can be reached and tapped', (tester) async {
    await _open(tester, const TimelineEditScreen(), width: 360, height: 640);
    final (_, last) = TimelineEntry.presetsFor(PairMode.friends).last;
    expect(tester.getRect(find.text(last)).left, greaterThan(360));
    await tester.ensureVisible(find.text(last));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(last));
    await tester.pump(const Duration(seconds: 1));
    expect(find.widgetWithText(TextField, last), findsOneWidget);
    await _close(tester);
  });

  testWidgets('the "Always with me" preview looks the same at any text size', (tester) async {
    final heights = <double>[];
    for (final text in [TextScaler.noScaling, _PhoneText.large, _PhoneText.largest]) {
      for (final width in [320.0, 411.0]) {
        await _open(tester, const AlwaysWithMeScreen(), text: text, width: width, height: 1600);
        final preview = find.byType(AlwaysWidgetPreview);
        Rect line(Pattern p) => tester.getRect(find.descendant(of: preview, matching: find.textContaining(p)));
        final (quote, since) = (line(RegExp('^“')), line('When did you last meet?'));
        expect(quote.bottom, lessThanOrEqualTo(since.top), reason: '$text, $width');
        expect(since.bottom, lessThanOrEqualTo(tester.getRect(preview).bottom), reason: '$text, $width');
        if (width == 411) heights.add(quote.height);
        await _close(tester);
      }
    }
    expect(heights.toSet(), hasLength(1));
  });

  testWidgets('the game button stays clear of the mascot', (tester) async {
    for (final width in [320.0, 360.0, 411.0]) {
      for (final text in [TextScaler.noScaling, _PhoneText.large, _PhoneText.largest]) {
        await _open(tester, const GamesScreen(), text: text, width: width, height: 1200);
        final button = tester.getRect(find.widgetWithText(PillButton, 'Start a new game'));
        final mascot = tester.getRect(find.byType(Image).first);
        expect(button.right, lessThanOrEqualTo(mascot.left + 1), reason: '$text, $width');
        expect(tester.takeException(), isNull);
        await _close(tester);
      }
    }
  });

  testWidgets('game days start on Sunday', (tester) async {
    await _open(tester, const GameScheduleScreen());
    final x = {for (final d in GameSchedule.dayNames) d: tester.getTopLeft(find.text(d))};
    final order = GameSchedule.dayNames.toList()
      ..sort((a, b) => x[a]!.dy != x[b]!.dy ? x[a]!.dy.compareTo(x[b]!.dy) : x[a]!.dx.compareTo(x[b]!.dx));
    expect(order, ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']);
    expect(const GameSchedule(days: {0, 1, 3}).daysLabel, 'Sun, Mon, Wed');
    await _close(tester);
  });
}
