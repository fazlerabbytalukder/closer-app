import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/event_popups.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/plan/event_popup_notice.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The yellow "Show events on your screen" card says where it leads before it
/// leaves the app for the phone's Settings.
void main() {
  late Set<PopupNeed> needs;
  late List<PopupNeed> opened;

  /// What the user allows in Settings.
  late bool allows;

  setUp(() {
    needs = {...PopupNeed.values};
    opened = [];
    allows = true;
    final (missing, open) = (EventPopups.missing, EventPopups.openSettings);
    addTearDown(() {
      EventPopups.missing = missing;
      EventPopups.openSettings = open;
    });
    EventPopups.missing = () async => PopupNeed.values.where(needs.contains).firstOrNull;
    EventPopups.openSettings = (need) async {
      opened.add(need);
      if (allows) needs.remove(need);
      return true;
    };
  });

  Future<void> open(WidgetTester tester, {Size size = const Size(411, 914), double text = 1}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    final soon = DateTime.now().add(const Duration(days: 3));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          eventsProvider.overrideWithValue(
            AsyncData([Countdown(id: 'e', title: 'Dinner', date: soon, hasTime: true, createdBy: 'me')]),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
            child: child!,
          ),
          home: const Scaffold(body: SingleChildScrollView(child: EventPopupNotice())),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show events on your screen'));
    await tester.pumpAndSettle();
  }

  testWidgets('it explains each page of Settings before opening it', (tester) async {
    await open(tester);
    expect(opened, isEmpty);
    expect(find.textContaining('Your phone’s Settings open next'), findsOneWidget);
    await tester.tap(find.text('Open settings'));
    await tester.pumpAndSettle();
    expect(opened, [PopupNeed.onTop]);
    // Back with that allowed: the next one, explained too.
    expect(find.text('Right on time'), findsOneWidget);
    await tester.tap(find.text('Open settings'));
    await tester.pumpAndSettle();
    expect(opened, PopupNeed.values);
    expect(find.text('Open settings'), findsNothing);
  });

  testWidgets('"Not now" stays in the app', (tester) async {
    await open(tester);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(opened, isEmpty);
    expect(find.text('Show events on your screen'), findsOneWidget);
  });

  testWidgets('back without allowing it: not asked again at once', (tester) async {
    allows = false;
    await open(tester);
    await tester.tap(find.text('Open settings'));
    await tester.pumpAndSettle();
    expect(opened, [PopupNeed.onTop]);
    expect(find.text('Open settings'), findsNothing);
  });

  testWidgets('a phone without that page says so', (tester) async {
    await open(tester);
    EventPopups.openSettings = (_) async => false;
    await tester.tap(find.text('Open settings'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.textContaining('Couldn’t open Settings'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('closed on Home it stays closed there, not in the calendar', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    Future<void> show({required bool onHome}) async {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            prefsProvider.overrideWithValue(prefs),
            eventsProvider.overrideWithValue(
              AsyncData([
                Countdown(
                  id: 'e',
                  title: 'Dinner',
                  date: DateTime.now().add(const Duration(days: 3)),
                  hasTime: true,
                  createdBy: 'me',
                ),
              ]),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.build(Brightness.light, PairMode.couple),
            home: Scaffold(body: EventPopupNotice(onHome: onHome)),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    final card = find.text('Show events on your screen');
    await show(onHome: true);
    await tester.tap(find.byType(CardCloseButton));
    await tester.pumpAndSettle();
    expect(card, findsNothing);
    expect(opened, isEmpty, reason: 'the ✕ must not open the card');
    expect(find.text('Your phone’s Settings open next'), findsNothing);
    await tester.pump(const Duration(seconds: 6));
    await show(onHome: true);
    expect(card, findsNothing);
    await show(onHome: false);
    expect(card, findsOneWidget);
    expect(find.byType(CardCloseButton), findsNothing);
  });

  testWidgets('it fits a small phone with big text', (tester) async {
    for (final (size, text) in [
      (const Size(320, 568), 1.0),
      (const Size(320, 640), 1.5),
      (const Size(360, 760), 2.0),
    ]) {
      await open(tester, size: size, text: text);
      expect(tester.takeException(), isNull, reason: '$size $text');
      expect(find.text('Open settings').hitTestable(), findsOneWidget, reason: '$size $text');
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });
}
