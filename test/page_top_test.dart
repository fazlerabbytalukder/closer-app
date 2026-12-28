import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/ads.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/home/home_screen.dart';
import 'package:closer_app/features/insights/insights_screen.dart';
import 'package:closer_app/features/me/widgets_screen.dart';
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
}

/// The app's own fonts: with the test font every letter is a square, so
/// nothing would fit where it does on a phone.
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

Future<void> _open(
  WidgetTester tester,
  Widget page, {
  Size size = const Size(411, 914),
  double text = 1,
  String partner = 'App',
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.view.padding = const FakeViewPadding(top: 52, bottom: 24);
  tester.view.viewPadding = const FakeViewPadding(top: 52, bottom: 24);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final since = DateTime(2026, 11, 20);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        backendProvider.overrideWithValue(_NoBackend()),
        prefsProvider.overrideWithValue(prefs),
        isPlusProvider.overrideWithValue(false),
        authUidProvider.overrideWith((_) => Stream.value('me')),
        pairIdProvider.overrideWithValue('p'),
        meProvider.overrideWith((_) => Stream.value(AppUser(uid: 'me', displayName: 'Istiak Ahmed', createdAt: since))),
        pairProvider.overrideWith(
          (_) => Stream.value(Pair(id: 'p', memberIds: const ['me', 'them'], mode: PairMode.friends, pairedAt: since)),
        ),
        partnerProvider.overrideWith((_) => Stream.value(AppUser(uid: 'them', displayName: partner, createdAt: since))),
      ],
      child: MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.friends),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true, textScaler: TextScaler.linear(text)),
          child: StatusBarIcons(child: child!),
        ),
        home: page,
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 6));
}

/// The clock's colour as the phone gets it: the style under the middle of the
/// status bar.
bool _whiteClock(WidgetTester tester) {
  final style = tester.binding.renderViews.first.debugLayer!.find<SystemUiOverlayStyle>(const Offset(205, 26));
  return style!.statusBarIconBrightness == Brightness.light;
}

/// The strip behind the clock; null while there is none.
Color? _strip(WidgetTester tester) {
  for (final e in find.descendant(of: find.byType(ClockFade), matching: find.byType(DecoratedBox)).evaluate()) {
    final d = (e.widget as DecoratedBox).decoration;
    final box = e.renderObject! as RenderBox;
    if (d is BoxDecoration && d.gradient != null && box.size == const Size(411, 66)) {
      if (box.localToGlobal(Offset.zero) == Offset.zero) return d.gradient!.colors.first;
    }
  }
  return null;
}

bool _cut(WidgetTester tester, Finder text) =>
    tester.renderObject<RenderParagraph>(find.descendant(of: text, matching: find.byType(RichText))).didExceedMaxLines;

void main() {
  setUpAll(_loadFonts);

  group('the clock on a page that scrolls', () {
    Widget page({required bool violet}) => Scaffold(
      body: ClockFade(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            if (violet) const VioletPageHeader(title: 'My widgets') else const PlainPageHeader(title: 'Your plant'),
            for (var i = 0; i < 40; i++) SizedBox(height: 60, child: Text('Row $i')),
          ],
        ),
      ),
    );

    testWidgets('a violet strip on the violet header, then one like the page', (tester) async {
      await _open(tester, page(violet: true));
      expect(_strip(tester), isNull);
      expect(_whiteClock(tester), isTrue);

      final list = tester.state<ScrollableState>(find.byType(Scrollable).first).position..jumpTo(60);
      await tester.pump();
      expect(_strip(tester), Brand.royal);
      expect(_whiteClock(tester), isTrue);

      // The header (52 + 104 tall) is gone.
      list.jumpTo(400);
      await tester.pump();
      final surface = Theme.of(tester.element(find.byType(ClockFade))).scaffoldBackgroundColor;
      expect(_strip(tester), surface);
      expect(_whiteClock(tester), isFalse);

      // Back at the top.
      list.jumpTo(0);
      await tester.pump();
      expect(_strip(tester), isNull);
      expect(_whiteClock(tester), isTrue);
      await _close(tester);
    });

    testWidgets('a plain page only ever gets its own colour', (tester) async {
      await _open(tester, page(violet: false));
      expect(_whiteClock(tester), isFalse);
      tester.state<ScrollableState>(find.byType(Scrollable).first).position.jumpTo(30);
      await tester.pump();
      expect(_strip(tester), Theme.of(tester.element(find.byType(ClockFade))).scaffoldBackgroundColor);
      expect(_whiteClock(tester), isFalse);
      await _close(tester);
    });
  });

  group('weeks', () {
    test('start on Sunday', () {
      expect(startOfWeek(DateTime(2026, 12, 25, 16)), DateTime(2026, 12, 20));
      expect(startOfWeek(DateTime(2026, 12, 20)), DateTime(2026, 12, 20));
      expect(startOfWeek(DateTime(2027, 1, 2)), DateTime(2026, 12, 27));
    });

    test('the insights chart ends with this week', () {
      final weeks = chartWeeks(DateTime(2026, 12, 25, 16));
      expect(weeks.last, (DateTime(2026, 12, 20), DateTime(2026, 12, 27)));
      expect(weeks.first.$1, DateTime(2026, 11));
      for (final (from, to) in weeks) {
        expect([from.weekday, to.weekday], [DateTime.sunday, DateTime.sunday]);
      }
    });
  });

  testWidgets('My widgets: the theme bar stays in view and never covers the end of the list', (tester) async {
    await _open(tester, const WidgetsScreen(), size: const Size(360, 640));
    expect(find.text('Theme').hitTestable(), findsOneWidget);
    Finder button() => find.textContaining(RegExp('^(Use|Unlock) '));
    expect(button(), findsNothing);
    // Trying a theme on brings its button.
    await tester.tap(find.bySemanticsLabel('Blush theme'));
    await tester.pumpAndSettle();
    expect(find.text('Use Blush on my widgets').hitTestable(), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Mint theme, Plus'));
    await tester.pumpAndSettle();
    expect(find.text('Unlock Mint with Plus').hitTestable(), findsOneWidget);

    final list = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    list.jumpTo(list.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(find.text('Always with me').last.hitTestable(), findsOneWidget);
    expect(tester.getBottomLeft(find.byType(AdBanner)).dy, lessThan(tester.getTopLeft(find.text('Theme')).dy));
    await _close(tester);
  });

  group('Home with big text', () {
    for (final (size, text, partner) in const [
      (Size(411, 914), 1.0, 'App'),
      (Size(411, 914), 1.0, 'Istiak Ahmed'),
      (Size(320, 712), 1.3, 'App'),
      (Size(320, 640), 1.0, 'Istiak Ahmed'),
      (Size(360, 760), 2.0, 'Istiak Ahmed'),
    ]) {
      testWidgets('${size.width.round()} wide, text ×$text, with $partner', (tester) async {
        await _open(tester, const HomeScreen(), size: size, text: text, partner: partner);
        expect(tester.takeException(), isNull);
        for (final t in ['Streak', 'Plant', 'Next up', 'days', 'of 8 grown', 'add one']) {
          expect(_cut(tester, find.text(t)), isFalse, reason: t);
        }
        // The three tiles stay the same height.
        final tiles = [for (var i = 0; i < 3; i++) tester.getSize(find.byType(StatTile).at(i)).height];
        expect(tiles.toSet(), hasLength(1), reason: '$tiles');
        // The couple's names: whole, or not there.
        final names = find.textContaining('You & ');
        if (names.evaluate().isNotEmpty) expect(_cut(tester, names.first), isFalse);
        expect(_cut(tester, find.textContaining('Ready for a good day')), isFalse);
        await _close(tester);
      });
    }

    testWidgets('before the partner’s name is there, no half of "your person"', (tester) async {
      await _open(tester, const HomeScreen(), partner: '');
      expect(find.text('You & your'), findsNothing);
      await _close(tester);
    });

    testWidgets('a long name beside the photos: the first name alone', (tester) async {
      await _open(tester, const HomeScreen(), partner: 'Istiak Ahmed');
      expect(find.text('You & Istiak'), findsOneWidget);
      await _close(tester);
    });
  });
}
