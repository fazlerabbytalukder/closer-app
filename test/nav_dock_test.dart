import 'package:closer_app/app/nav_dock.dart';
import 'package:closer_app/app/shell.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The bottom bar: every tab named, evenly spread and easy to hit, at any
/// width and text size.
void main() {
  const names = ['Home', 'Together', 'Send to their widget', 'Memories', 'Me'];

  Future<List<int>> pump(WidgetTester tester, {double width = 411, double text = 1, int start = 0}) async {
    tester.view.physicalSize = Size(width, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final taps = <int>[];
    var selected = start;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.couple),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
          child: child!,
        ),
        home: StatefulBuilder(
          builder: (context, setState) => Scaffold(
            extendBody: true,
            bottomNavigationBar: NavDock(
              selected: selected,
              onSelect: (slot) {
                taps.add(slot);
                setState(() => selected = slot);
              },
            ),
          ),
        ),
      ),
    );
    return taps;
  }

  testWidgets('each tab opens its own page and says it is the current one', (tester) async {
    final semantics = tester.ensureSemantics();
    final taps = await pump(tester);
    for (final slot in [1, 2, 3, 4, 0]) {
      await tester.tap(find.bySemanticsLabel(names[slot]));
      await tester.pumpAndSettle();
      for (var i = 0; i < names.length; i++) {
        expect(
          tester.getSemantics(find.bySemanticsLabel(names[i])),
          isSemantics(label: names[i], isButton: true, isSelected: i == slot),
        );
      }
    }
    expect(taps, [1, 2, 3, 4, 0]);
    semantics.dispose();
  });

  testWidgets('a tap in the middle of a glide goes on to the new tab', (tester) async {
    final taps = await pump(tester);
    await tester.tap(find.text('Me'));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.tap(find.text('Together'));
    await tester.pumpAndSettle();
    expect(taps, [4, 1]);
  });

  for (final (width, text) in [(320.0, 1.0), (320.0, 2.0), (411.0, 2.0), (900.0, 1.0)]) {
    testWidgets('fits at $width wide, text x$text', (tester) async {
      await pump(tester, width: width, text: text);
      expect(tester.takeException(), isNull);
      final semantics = tester.ensureSemantics();
      final slots = [for (final n in names) tester.getRect(find.bySemanticsLabel(n))];
      for (final r in slots) {
        expect(r.width, greaterThanOrEqualTo(48));
        expect(r.height, greaterThanOrEqualTo(48));
        expect(r.left, greaterThanOrEqualTo(0));
        expect(r.right, lessThanOrEqualTo(width));
      }
      for (var i = 1; i < slots.length; i++) {
        expect(slots[i].left, closeTo(slots[i - 1].right, 0.01), reason: 'no dead gaps between tabs');
      }
      expect(slots[2].center.dx, closeTo(width / 2, 0.01));
      semantics.dispose();
    });
  }

  group('while a page scrolls', () {
    Future<void> pumpShell(WidgetTester tester, {Widget? first}) async {
      final router = GoRouter(
        initialLocation: '/0',
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (_, _, shell) => AppShell(shell: shell),
            branches: [
              for (var i = 0; i < names.length; i++)
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/$i',
                      builder: (_, _) => i == 0 && first != null
                          ? first
                          : ListView(
                              children: [for (var k = 0; k < 30; k++) SizedBox(height: 100, child: Text('$i-$k'))],
                            ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(theme: AppTheme.build(Brightness.light, PairMode.couple), routerConfig: router),
      );
      await tester.pumpAndSettle();
    }

    /// Drags by [dy], slipping back 2 px as the finger lifts.
    Future<void> drag(WidgetTester tester, double dy) async {
      final finger = await tester.startGesture(tester.getCenter(find.byType(ListView)));
      for (var i = 0; i < 10; i++) {
        await finger.moveBy(Offset(0, dy / 10));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await finger.moveBy(Offset(0, -2 * dy.sign));
      await tester.pump(const Duration(milliseconds: 200));
      await finger.up();
      await tester.pumpAndSettle();
    }

    bool shown(WidgetTester tester) => tester.getTopLeft(find.byType(NavDock)).dy < 600;

    testWidgets('it hides on the way down and is back on the way up', (tester) async {
      await pumpShell(tester);
      expect(shown(tester), isTrue);
      await drag(tester, -200);
      expect(shown(tester), isFalse);
      await drag(tester, -200);
      expect(shown(tester), isFalse);
      await drag(tester, 100);
      expect(shown(tester), isTrue);
    });

    testWidgets('it is back when the page turns into one too short to scroll', (tester) async {
      final long = ValueNotifier(true);
      addTearDown(long.dispose);
      await pumpShell(
        tester,
        first: ValueListenableBuilder(
          valueListenable: long,
          builder: (_, isLong, _) => ListView(
            key: ValueKey(isLong),
            children: [SizedBox(height: isLong ? 3000 : 100)],
          ),
        ),
      );
      await drag(tester, -200);
      expect(shown(tester), isFalse);
      long.value = false;
      await tester.pumpAndSettle();
      expect(shown(tester), isTrue);
    });

    testWidgets('it is back at the very end, to reach the tabs', (tester) async {
      await pumpShell(tester);
      await tester.fling(find.byType(ListView), const Offset(0, -500), 9000);
      await tester.pumpAndSettle();
      expect(find.text('0-29'), findsOneWidget);
      expect(shown(tester), isTrue);
    });
  });
}
