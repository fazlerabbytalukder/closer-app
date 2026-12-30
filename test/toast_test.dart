import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<BuildContext> open(WidgetTester tester, {Brightness brightness = Brightness.light, double text = 1}) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(360, 800);
    addTearDown(tester.view.reset);
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(brightness, PairMode.couple),
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(text)),
          child: child!,
        ),
        home: Scaffold(
          body: Builder(
            builder: (c) {
              context = c;
              return const SizedBox.expand();
            },
          ),
        ),
      ),
    );
    return context;
  }

  Finder pill() => find.descendant(of: find.byType(ToastCard), matching: find.byType(Container)).first;
  Color ground(WidgetTester tester) => (tester.widget<Container>(pill()).decoration! as BoxDecoration).color!;

  for (final b in Brightness.values) {
    testWidgets('a toast is a small pill that can’t be taken for a card, ${b.name}', (tester) async {
      final context = await open(tester, brightness: b);
      showToast(context, 'Copied');
      await tester.pumpAndSettle();
      final box = tester.getRect(pill());
      expect(box.width, lessThan(220));
      expect(tester.widget<SnackBar>(find.byType(SnackBar)).clipBehavior, Clip.none);
      expect(box.center.dx, moreOrLessEquals(180, epsilon: 1));
      expect((ground(tester).computeLuminance() - context.cc.card.computeLuminance()).abs(), greaterThan(0.7));
      expect(tester.widget<AppIcon>(find.byType(AppIcon)).icon, AppIcons.check);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      expect(find.text('Copied'), findsNothing);
    });
  }

  testWidgets('a hint has no tick', (tester) async {
    showHint(await open(tester), 'Give it a name first');
    await tester.pumpAndSettle();
    expect(tester.widget<AppIcon>(find.byType(AppIcon)).icon, AppIcons.info);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });

  testWidgets('long words and a button fit in big text, and the button works', (tester) async {
    final context = await open(tester, text: 1.5);
    var undone = 0;
    showToastCard(
      ScaffoldMessenger.of(context),
      message: 'Turn on the microphone to send voice messages',
      actionLabel: 'Settings',
      onAction: () => undone++,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    final box = tester.getRect(pill());
    expect(box.left, greaterThanOrEqualTo(0));
    expect(box.right, lessThanOrEqualTo(360));
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(undone, 1);
    expect(find.byType(ToastCard), findsNothing);
  });
}
