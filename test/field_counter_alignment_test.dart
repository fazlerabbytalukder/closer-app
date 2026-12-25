import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The "12/60" count sits level with the middle of its text field.
void main() {
  void expectCentred(WidgetTester tester, String count) {
    final counter = find.text(count);
    expect(counter, findsOneWidget);
    final field = find.ancestor(of: counter, matching: find.byType(TextField));
    // The drawn glyphs, not the Text's box: a stretched box is centred even
    // when its text sits at the top.
    final paragraph = tester.renderObject<RenderParagraph>(
      find.descendant(of: counter, matching: find.byType(RichText)),
    );
    final glyphs = paragraph
        .getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: count.length))
        .first
        .toRect();
    final middle = paragraph.localToGlobal(glyphs.center).dy;
    expect(middle, moreOrLessEquals(tester.getCenter(field).dy, epsilon: 1));
  }

  testWidgets('Plan a date: the title count is centred, empty and full', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isPlusProvider.overrideWithValue(false),
          eventsProvider.overrideWith((_) => Stream.value(const [])),
          countdownsProvider.overrideWithValue(const AsyncData([])),
          partnerProvider.overrideWith((_) => Stream.value(null)),
          partnerNameProvider.overrideWithValue('Sam'),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: const EventEditScreen(category: EventCategory.date),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expectCentred(tester, '0/${Countdown.maxTitle}');

    await tester.enterText(find.byType(TextField).first, 'd' * Countdown.maxTitle);
    await tester.pump(const Duration(milliseconds: 300));
    expectCentred(tester, '${Countdown.maxTitle}/${Countdown.maxTitle}');
  });

  testWidgets('shared soft field: the count is centred', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.couple),
        home: Scaffold(
          body: Builder(
            builder: (context) =>
                TextField(decoration: softFieldDecoration(context, hint: 'Title', max: 40, length: 5)),
          ),
        ),
      ),
    );
    expectCentred(tester, '5/40');
  });
}
