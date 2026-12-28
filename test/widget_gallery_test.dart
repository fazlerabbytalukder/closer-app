import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/me/add_widget_steps.dart';
import 'package:closer_app/features/me/widget_size_previews.dart';
import 'package:closer_app/features/me/widgets_screen.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// "My widgets": what is added already, each widget's sizes, and adding by hand.

class _Backend extends Fake implements CloserBackend {
  @override
  bool get isSimulated => true;
  @override
  Future<String?> resolveImage(String? ref) async => null;
}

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

void main() {
  setUpAll(_loadFonts);

  var installed = <String>{};

  Future<void> open(
    WidgetTester tester, {
    bool canPin = true,
    PairMode mode = PairMode.couple,
    Size size = const Size(411, 914),
    double text = 1,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final since = DateTime.now().subtract(const Duration(days: 40));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          prefsProvider.overrideWithValue(prefs),
          backendProvider.overrideWithValue(_Backend()),
          authUidProvider.overrideWith((_) => Stream.value('me')),
          pairIdProvider.overrideWithValue('p'),
          meProvider.overrideWith((_) => Stream.value(AppUser(uid: 'me', displayName: 'Alex', createdAt: since))),
          pairProvider.overrideWith(
            (_) => Stream.value(Pair(id: 'p', memberIds: const ['me', 'them'], mode: mode, pairedAt: since)),
          ),
          partnerProvider.overrideWith(
            (_) => Stream.value(AppUser(uid: 'them', displayName: 'Christopher', createdAt: since)),
          ),
          itemsProvider.overrideWith((_) => Stream.value(const [])),
          deepItemsProvider.overrideWith((_) async => const []),
          latestTapProvider.overrideWith((_) => Stream.value(null)),
          countdownsProvider.overrideWithValue(const AsyncData([])),
          canPinProvider.overrideWith((_) async => canPin),
          installedReceiversProvider.overrideWith((_) async => installed),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, mode),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true, textScaler: TextScaler.linear(text)),
            child: StatusBarIcons(child: child!),
          ),
          home: const WidgetsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 6));
  }

  setUp(() => installed = {});

  testWidgets('a widget added in the launcher is marked, and said so once', (tester) async {
    await open(tester);
    expect(find.text('Added'), findsNothing);
    expect(find.bySemanticsLabel('Add Countdown'), findsOneWidget);

    installed = {WidgetReceivers.countdown};
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Added'), findsOneWidget);
    expect(find.textContaining('Countdown is on your home screen'), findsOneWidget);
    await close(tester);

    // There when the page opens: marked, but no news.
    await open(tester);
    expect(find.text('Added'), findsOneWidget);
    expect(find.textContaining('is on your home screen'), findsNothing);
    // Its button tells so instead of adding a second one.
    await tester.tap(find.bySemanticsLabel('Countdown is added'));
    await tester.pumpAndSettle();
    expect(find.text('Add another one').hitTestable(), findsOneWidget);
    await close(tester);
  });

  testWidgets('a removed widget loses its mark, also when the launcher lets go of it late', (tester) async {
    installed = {WidgetReceivers.plant};
    await open(tester);
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('Added'), findsOneWidget);
    // The launcher's "Undo" is gone.
    installed = {};
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('Added'), findsNothing);
    expect(find.bySemanticsLabel('Add Love plant'), findsOneWidget);
    expect(find.textContaining('is on your home screen'), findsNothing);
    await close(tester);
  });

  testWidgets('a widget shows its own sizes', (tester) async {
    await open(tester);
    for (final (label, sizes, first) in [
      ('Love photo: Christopher’s latest photo, note or doodle', 3, WidgetSize.small),
      ('Countdown: Days until you’re together', 2, WidgetSize.small),
      ('Love plant: Your shared plant and streak', 2, WidgetSize.small),
      ('Always with me: A memory, a sweet line, time apart', 3, WidgetSize.medium),
    ]) {
      await tester.tap(find.bySemanticsLabel(label));
      await tester.pumpAndSettle();
      WidgetSize shown() => tester.widget<SizedWidgetPreview>(find.byType(SizedWidgetPreview)).size;
      expect(shown(), first, reason: label);
      for (final s in WidgetSize.values) {
        expect(find.text(s.label), s.index < sizes ? findsOneWidget : findsNothing, reason: label);
        if (s.index >= sizes) continue;
        await tester.tap(find.text(s.label));
        await tester.pumpAndSettle();
        expect(shown(), s);
        expect(tester.takeException(), isNull, reason: '$label $s');
      }
      expect(find.text('Set when you last met'), label.startsWith('Always') ? findsOneWidget : findsNothing);
      await tester.tapAt(const Offset(200, 20));
      await tester.pumpAndSettle();
    }
    await close(tester);
  });

  testWidgets('the launcher can’t add it: + shows the steps', (tester) async {
    await open(tester, canPin: false);
    await tester.tap(find.bySemanticsLabel('Add Love plant'));
    await tester.pumpAndSettle();
    expect(find.byType(AddWidgetSteps).hitTestable(), findsOneWidget);
    expect(find.text('“Love plant” in place'), findsOneWidget);
    expect(find.text('Add to home screen'), findsNothing);
    await close(tester);
  });

  testWidgets('sizes and steps fit small phones and big text, with no hearts for best friends', (tester) async {
    for (final mode in PairMode.values) {
      for (final (size, text) in [
        (const Size(320, 568), 1.0),
        (const Size(360, 760), 1.5),
        (const Size(320, 640), 2.0),
      ]) {
        await open(tester, canPin: false, mode: mode, size: size, text: text);
        // The first tile's picture: big text puts the tiles in rows.
        final photo = find.bySemanticsLabel(RegExp('^(Love|Latest) photo: '));
        await tester.ensureVisible(photo);
        await tester.pumpAndSettle();
        await tester.tapAt(tester.getTopLeft(photo) + const Offset(40, 40));
        await tester.pumpAndSettle();
        expect(find.byType(SizedWidgetPreview), findsOneWidget, reason: '$size $text');
        await tester.ensureVisible(find.text('Large'));
        await tester.tap(find.text('Large'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$size $text');
        for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
          final words = p.text.toPlainText();
          if (RegExp('[a-z]{2}').hasMatch(words)) {
            expect(p.textSize.height, lessThan(p.size.height + 0.7), reason: '"$words" $size $text');
          }
        }
        if (mode == PairMode.friends) expect(find.textContaining(RegExp('💕|💞|💗|💌|💖')), findsNothing);
        await close(tester);
      }
    }
  });
}
