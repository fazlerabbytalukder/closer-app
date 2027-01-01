import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:closer_app/features/plan/when_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// "Add to calendar": the name, when, and the reminder; the rest waits under
/// "More options".
void main() {
  Future<void> open(
    WidgetTester tester,
    Widget page, {
    Size size = const Size(411, 914),
    double text = 1,
    List<Countdown> events = const [],
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isPlusProvider.overrideWithValue(false),
          eventsProvider.overrideWithValue(AsyncData(events)),
          countdownsProvider.overrideWithValue(const AsyncData([])),
          partnerProvider.overrideWith((_) => Stream.value(null)),
          partnerNameProvider.overrideWithValue('Sam'),
          pairModeProvider.overrideWithValue(PairMode.couple),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
            child: child!,
          ),
          home: page,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final now = DateTime.now();
  final tomorrow = DateTime(now.year, now.month, now.day + 1);

  test('a plan for today starts at a time still to come', () {
    final day = DateTime(2026, 12, 27);
    expect(firstTimeFor(day, DateTime(2026, 12, 27, 12)), const TimeOfDay(hour: 19, minute: 0));
    expect(firstTimeFor(day, DateTime(2026, 12, 27, 20, 41)), const TimeOfDay(hour: 21, minute: 0));
    expect(firstTimeFor(day, DateTime(2026, 12, 27, 19)), const TimeOfDay(hour: 20, minute: 0));
    expect(firstTimeFor(day, DateTime(2026, 12, 27, 23, 10)), isNull);
    expect(firstTimeFor(day, DateTime(2026, 12, 26, 23, 10)), const TimeOfDay(hour: 19, minute: 0));

    const seven = TimeOfDay(hour: 19, minute: 0);
    TimeOfDay at(int hour, int minute) => timeStillToCome(day, DateTime(2026, 12, 27, hour, minute), seven);
    expect(at(12, 0), seven);
    expect(at(20, 41), const TimeOfDay(hour: 21, minute: 0));
    expect(at(23, 19), const TimeOfDay(hour: 23, minute: 20));
    expect(at(23, 20), const TimeOfDay(hour: 23, minute: 25));
    expect(at(23, 57), seven);
  });

  test('days read with the year only when it is another one', () {
    final now = DateTime(2026, 12, 28);
    expect(dayLabel(DateTime(2026, 12, 29), now: now), 'Tuesday 29 December');
    expect(dayLabel(DateTime(2027, 1, 2), now: now), 'Sat 2 January 2027');
    expect(rangeLabel(DateTime(2026, 12, 29), DateTime(2026, 12, 31), now: now), '29 Dec – 31 Dec');
    expect(rangeLabel(DateTime(2026, 12, 30), DateTime(2027, 1, 2), now: now), '30 Dec 2026 – 2 Jan 2027');
    expect(daysCovered(DateTime(2026, 12, 30), DateTime(2027, 1, 2)), 4);
  });

  testWidgets('adding for today never opens on a time that has passed', (tester) async {
    await open(tester, EventEditScreen(initialDate: DateTime(now.year, now.month, now.day)));
    expect(find.textContaining('already passed'), findsNothing);
  });

  testWidgets('nor after changing the kind from an all-day one', (tester) async {
    final today = DateTime(now.year, now.month, now.day);
    await open(tester, EventEditScreen(initialDate: today, category: EventCategory.birthday));
    await tester.tap(find.text('Meet-up'));
    await tester.pumpAndSettle();
    expect(find.textContaining('already passed'), findsNothing);
  });

  testWidgets('the date shows once, and the rest waits under "More options"', (tester) async {
    await open(tester, EventEditScreen(initialDate: tomorrow));
    expect(find.text(dayLabel(tomorrow)), findsOneWidget);
    expect(find.byType(Switch), findsNothing);
    expect(find.text('Repeats every year'), findsNothing);
    expect(find.text('Notes (optional)'), findsNothing);
    // In reach without scrolling.
    expect(find.text('Add to our calendar').hitTestable(), findsOneWidget);
    await tester.ensureVisible(find.text('More options'));
    await tester.tap(find.text('More options'));
    await tester.pumpAndSettle();
    expect(find.text('Repeats every year'), findsOneWidget);
    expect(find.text('Show as a countdown'), findsOneWidget);
  });

  testWidgets('without a name it asks for one', (tester) async {
    await open(tester, EventEditScreen(initialDate: tomorrow));
    await tester.tap(find.text('Add to our calendar'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Give it a name first'), findsOneWidget);
    // It doesn't cover the button.
    expect(find.text('Add to our calendar').hitTestable(), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField).first).focusNode!.hasFocus, isTrue);
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('day and time are picked in one sheet', (tester) async {
    await open(tester, EventEditScreen(initialDate: tomorrow));
    await tester.tap(find.text(dayLabel(tomorrow)));
    await tester.pumpAndSettle();
    expect(find.byType(CalendarDatePicker), findsOneWidget);
    expect(find.byType(TimeWheels), findsOneWidget);
    await tester.ensureVisible(find.text('AM'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('AM'));
    await tester.pumpAndSettle();
    // One hour on.
    final wheel = find.byType(ListWheelScrollView).first;
    final row = tester.widget<ListWheelScrollView>(wheel).itemExtent;
    await tester.timedDrag(wheel, Offset(0, -row), const Duration(seconds: 1));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.textContaining(RegExp(r'^8:00\sAM$')), findsOneWidget);
  });

  testWidgets('rolling the hour past 11 turns PM into AM, and back', (tester) async {
    var time = const TimeOfDay(hour: 22, minute: 0);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.couple),
        home: Scaffold(
          body: StatefulBuilder(
            builder: (_, set) => TimeWheels(time: time, onChanged: (t) => set(() => time = t)),
          ),
        ),
      ),
    );
    final wheel = find.byType(ListWheelScrollView).first;
    final row = tester.widget<ListWheelScrollView>(wheel).itemExtent;
    Future<void> roll(int by) async {
      await tester.timedDrag(wheel, Offset(0, -row * by), const Duration(seconds: 1));
      await tester.pumpAndSettle();
    }

    await roll(1);
    expect(time.hour, 23);
    await roll(1);
    expect(time.hour, 0);
    await roll(-1);
    expect(time.hour, 23);
    await tester.tap(find.text('AM'));
    await tester.pumpAndSettle();
    expect(time.hour, 11);
    await roll(1);
    expect(time.hour, 12);
  });

  testWidgets('several days: first the first day, then the last', (tester) async {
    await open(tester, EventEditScreen(initialDate: tomorrow));
    await tester.tap(find.text(dayLabel(tomorrow)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Several days'));
    await tester.pumpAndSettle();
    expect(find.byType(TimeWheels), findsNothing);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('3 days'), findsOneWidget);
    expect(find.text(rangeLabel(tomorrow, DateTime(now.year, now.month, now.day + 3))), findsOneWidget);
    // Whole days now: so is the reminder.
    expect(find.text('On the day'), findsWidgets);
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('the emoji is picked in a sheet', (tester) async {
    await open(tester, EventEditScreen(initialDate: tomorrow));
    await tester.tap(find.byTooltip('Change the emoji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('🎬'));
    await tester.pumpAndSettle();
    expect(find.text('🎬'), findsOneWidget);
  });

  testWidgets('an event with notes opens with them in sight', (tester) async {
    final e = Countdown(id: 'e', title: 'Dinner', date: tomorrow, hasTime: true, createdBy: 'me', note: 'Bring wine');
    await open(
      tester,
      const EventEditScreen(eventId: 'e'),
      events: [e],
      size: const Size(411, 1600),
    );
    expect(find.text('Bring wine'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
  });

  testWidgets('day, time and Done are all in sight, nothing to scroll', (tester) async {
    for (final (size, text) in [
      (const Size(360, 640), 1.0),
      (const Size(360, 740), 1.3),
      (const Size(360, 800), 1.0),
      (const Size(411, 914), 1.0),
      (const Size(411, 914), 1.3),
    ]) {
      final why = '$size $text';
      await open(
        tester,
        EventEditScreen(initialDate: tomorrow),
        size: size,
        text: text,
      );
      await tester.ensureVisible(find.text(dayLabel(tomorrow)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(dayLabel(tomorrow)));
      await tester.pumpAndSettle();
      for (final kind in ['At a time', 'All day', 'Several days']) {
        await tester.tap(find.text(kind));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$why $kind');
        final calendar = tester.getRect(find.byType(CalendarDatePicker));
        final done = tester.getRect(find.byType(PillButton).last);
        expect(
          find.ancestor(of: find.byType(CalendarDatePicker), matching: find.byType(SingleChildScrollView)),
          findsNothing,
          reason: '$why $kind',
        );
        // Rows you can still hit.
        expect((calendar.height - 52) / 7, greaterThanOrEqualTo(24), reason: '$why $kind');
        if (kind == 'At a time') {
          final wheels = tester.getRect(find.byType(TimeWheels));
          expect(wheels.top, greaterThanOrEqualTo(calendar.bottom), reason: why);
          expect(wheels.bottom, lessThanOrEqualTo(done.top), reason: why);
        } else {
          expect(calendar.bottom, lessThanOrEqualTo(done.top), reason: '$why $kind');
        }
        expect(done.bottom, lessThanOrEqualTo(size.height), reason: '$why $kind');
      }
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('it fits small phones and big text, the sheet too', (tester) async {
    for (final (size, text) in [
      (const Size(320, 568), 1.0),
      (const Size(360, 640), 1.5),
      (const Size(360, 760), 2.0),
    ]) {
      for (final c in EventCategory.values) {
        await open(
          tester,
          EventEditScreen(initialDate: tomorrow, category: c),
          size: size,
          text: text,
        );
        expect(tester.takeException(), isNull, reason: '$size $text $c');
        await tester.pumpWidget(const SizedBox.shrink());
      }
      await open(
        tester,
        EventEditScreen(initialDate: tomorrow),
        size: size,
        text: text,
      );
      await tester.ensureVisible(find.text(dayLabel(tomorrow)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(dayLabel(tomorrow)));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'sheet $size $text');
      expect(find.text('Done').hitTestable(), findsOneWidget);
      await tester.tap(find.text('Several days'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'days $size $text');
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });
}
