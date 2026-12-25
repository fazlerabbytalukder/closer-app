import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/features/insights/insights_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Answers the counts when told to: three chat messages each, in every week.
class _Counting extends Fake implements CloserBackend {
  Completer<int> answer = Completer<int>();
  int asked = 0;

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
  }) {
    asked++;
    return answer.future.then((n) => kind == ActivityKind.chat ? n : 0);
  }
}

Future<_Counting> _open(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(411, 2400);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final backend = _Counting();
  final since = DateTime(2026, 11, 20);
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        backendProvider.overrideWithValue(backend),
        prefsProvider.overrideWithValue(prefs),
        authUidProvider.overrideWith((_) => Stream.value('me')),
        pairIdProvider.overrideWithValue('p'),
        meProvider.overrideWith((_) => Stream.value(AppUser(uid: 'me', displayName: 'Istiak', createdAt: since))),
        pairProvider.overrideWith(
          (_) => Stream.value(Pair(id: 'p', memberIds: const ['me', 'them'], mode: PairMode.friends, pairedAt: since)),
        ),
        partnerProvider.overrideWith((_) => Stream.value(AppUser(uid: 'them', displayName: 'App', createdAt: since))),
      ],
      child: MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.friends),
        builder: (context, child) =>
            MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
        home: const InsightsScreen(),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  return backend;
}

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump();
  await tester.pump(const Duration(seconds: 2));
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 20));
}

final _shared = find.textContaining('shared in 8 weeks');
final _tryAgain = find.textContaining('tap to try again');

void main() {
  tearDown(() => ChatMediaCache.online.value = true);

  testWidgets('no number until it is counted, then the real one', (tester) async {
    final backend = await _open(tester);
    expect(_shared, findsNothing);
    expect(find.byType(SkeletonBox), findsWidgets);
    expect(find.textContaining('Start sharing'), findsNothing);

    backend.answer.complete(3);
    await _settle(tester);
    // 3 each, over 8 weeks.
    expect(find.text('48 things shared in 8 weeks'), findsOneWidget);
    expect(find.text('Chat messages'), findsOneWidget);
    expect(find.byType(SkeletonBox), findsNothing);
    expect(tester.takeException(), isNull);
    await _close(tester);
  });

  testWidgets('a real 0 is still a 0', (tester) async {
    final backend = await _open(tester);
    backend.answer.complete(0);
    await _settle(tester);
    expect(find.text('0 things shared in 8 weeks'), findsOneWidget);
    expect(find.textContaining('Start sharing'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('without internet it says so; a tap counts again', (tester) async {
    final backend = await _open(tester);
    backend.answer.completeError(Exception('unavailable'));
    await _settle(tester);
    expect(_shared, findsNothing);
    expect(_tryAgain, findsNWidgets(2));

    backend.answer = Completer<int>();
    await tester.tap(_tryAgain.first);
    await _settle(tester);
    // Counting again, not stuck on the message.
    expect(_tryAgain, findsNothing);
    expect(_shared, findsNothing);
    backend.answer.complete(1);
    await _settle(tester);
    expect(find.text('16 things shared in 8 weeks'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('an answer that never comes ends in the message; back online it counts by itself', (tester) async {
    ChatMediaCache.online.value = false;
    final backend = await _open(tester);
    expect(_tryAgain, findsNothing);
    await tester.pump(const Duration(seconds: 3));
    await _settle(tester);
    expect(_tryAgain, findsNWidgets(2));

    backend.answer = Completer<int>()..complete(2);
    ChatMediaCache.online.value = true;
    await _settle(tester);
    expect(find.text('32 things shared in 8 weeks'), findsOneWidget);

    // Counted: another change of network doesn't count it all again.
    final asked = backend.asked;
    ChatMediaCache.online.value = false;
    ChatMediaCache.online.value = true;
    await _settle(tester);
    expect(backend.asked, asked);
    await _close(tester);
  });
}
