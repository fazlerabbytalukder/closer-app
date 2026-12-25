import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/insights/insights_screen.dart';
import 'package:closer_app/features/love/goodnight_screen.dart';
import 'package:closer_app/features/love/letters_screens.dart';
import 'package:closer_app/features/love/timeline_screens.dart';
import 'package:closer_app/features/me/widgets_screen.dart';
import 'package:closer_app/features/together/game_screens.dart';
import 'package:closer_app/features/together/game_setup_screens.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoBackend extends Fake implements CloserBackend {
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
  double height = 914,
  DateTime? pairedAt,
  List<Goodnight> nights = const [],
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(411, height);
  tester.view.padding = const FakeViewPadding(top: 52, bottom: 24);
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
        gamesProvider.overrideWith((_) => Stream.value(const [])),
        myQuestionsProvider.overrideWith((_) => Stream.value(const [])),
      ],
      child: MaterialApp(
        theme: AppTheme.build(Brightness.light, mode),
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
