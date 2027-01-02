import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/chat_library.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/features/chat/chat_library_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _pairsProvider = StreamProvider<String?>((ref) => Stream.value('pair'));

class _Backend extends Fake implements CloserBackend {
  final pages = <StreamController<ChatHistoryPage>>[];
  bool holdOlder = false;
  Error? starFailure;
  final stars = StreamController<Set<String>>.broadcast();
  final details = StreamController<List<ChatMessage>>.broadcast();
  final writes = <(String, bool)>[];
  final source = ChatMessage(
    id: 'first',
    senderId: 'partner',
    createdAt: DateTime.now(),
    text: 'Our picnic',
    ttl: ChatTtl.week,
  );
  @override
  Future<ChatHistoryCursor?> chatHistoryAnchor(String pairId) async => ChatHistoryCursor.local(source);
  @override
  Stream<ChatHistoryPage> watchChatHistoryPage(
    String pairId, {
    required ChatHistoryCursor anchor,
    ChatHistoryCursor? before,
    int limit = 100,
  }) {
    final page = StreamController<ChatHistoryPage>();
    pages.add(page);
    if (before != null && holdOlder) return page.stream;
    page.add(
      ChatHistoryPage(
        messages: before == null
            ? [source]
            : [
                ChatMessage(
                  id: 'old',
                  senderId: 'partner',
                  createdAt: source.createdAt.subtract(const Duration(days: 1)),
                  text: 'Old picnic photo',
                  type: MessageType.photo,
                ),
              ],
        last: ChatHistoryCursor.local(source),
        hasMore: before == null,
      ),
    );
    return page.stream;
  }

  @override
  Stream<Set<String>> watchStarredMessageIds(String pairId) async* {
    yield {};
    yield* stars.stream;
  }

  @override
  Stream<List<ChatMessage>> watchMessagesByIds(String pairId, Set<String> ids) async* {
    yield [if (ids.contains(source.id)) source];
    yield* details.stream;
  }

  @override
  Future<void> setMessageStarred(String pairId, String id, {required bool starred}) async {
    if (starFailure case final failure?) throw failure;
    writes.add((id, starred));
    stars.add(starred ? {id} : {});
  }
}

Future<_Backend> _open(
  WidgetTester tester, {
  double keyboard = 0,
  double scale = 1,
  Stream<String?>? auth,
  Stream<String?>? pairs,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(360, 850);
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final backend = _Backend();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        backendProvider.overrideWithValue(backend),
        prefsProvider.overrideWithValue(prefs),
        authUidProvider.overrideWith((_) => auth ?? Stream.value('me')),
        if (pairs != null) _pairsProvider.overrideWith((ref) => pairs),
        pairIdProvider.overrideWith((ref) => pairs == null ? 'pair' : ref.watch(_pairsProvider).value),
        chatStateProvider.overrideWith((_) => Stream.value({})),
      ],
      child: MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.couple),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: const ChatLibraryScreen(),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pump();
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    for (final p in backend.pages) {
      await p.close();
    }
    await backend.stars.close();
    await backend.details.close();
  });
  return backend;
}

void main() {
  testWidgets('a chosen filter has a light label on its violet pill', (tester) async {
    await _open(tester);
    Color? labelColor(String text) => tester
        .widget<RichText>(
          find.descendant(of: find.widgetWithText(RawChip, text), matching: find.byType(RichText)).first,
        )
        .text
        .style
        ?.color;
    for (final name in ['Starred', 'Photos']) {
      expect(labelColor(name), isNot(Colors.white));
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();
      expect(labelColor(name), Colors.white);
    }
  });
  testWidgets('result times follow the phone’s clock setting', (tester) async {
    addTearDown(tester.platformDispatcher.clearAlwaysUse24HourTestValue);
    for (final h24 in [false, true]) {
      tester.platformDispatcher.alwaysUse24HourFormatTestValue = h24;
      final backend = await _open(tester);
      expect(find.text(dateAndTime('d MMM yyyy', backend.source.createdAt)), findsOneWidget);
      expect(find.textContaining(RegExp(r'\d\s[AP]M$')), h24 ? findsNothing : findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    }
  });
  testWidgets('searches loaded and older history, then stars privately', (tester) async {
    final backend = await _open(tester);
    expect(find.text('Our picnic'), findsOneWidget);
    await tester.tap(find.byTooltip('Star privately'));
    await tester.pump();
    await tester.pump();
    expect(backend.writes, [('first', true)]);
    expect(backend.source.ttl, ChatTtl.week);
    expect(backend.source.isSaved, isFalse);
    await tester.tap(find.byTooltip('Remove star'));
    await tester.pump();
    await tester.pump();
    expect(backend.writes.last, ('first', false));
    await tester.enterText(find.byType(TextField), 'Old picnic');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Our picnic'), findsNothing);
    tester.testTextInput.hide();
    await tester.ensureVisible(find.text('Search older messages'));
    await tester.tap(find.text('Search older messages'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Old picnic photo'), findsOneWidget);
    expect(backend.pages, hasLength(2));
  });
  testWidgets('detail stops displaying a deleted source and account change clears search', (tester) async {
    final auth = StreamController<String?>();
    final backend = await _open(tester, auth: auth.stream);
    auth.add('me');
    await tester.pump();
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text('Our picnic'));
    await tester.pumpAndSettle();
    expect(find.byType(SelectableText), findsOneWidget);
    backend.details.add([]);
    await tester.pump();
    await tester.pump();
    expect(find.text('This message or chat is no longer available.'), findsOneWidget);
    auth.add(null);
    await tester.pump();
    await tester.pump();
    expect(find.byType(SelectableText), findsNothing);
    await auth.close();
  });
  testWidgets('starred tab resolves private references and unstar removes a result', (tester) async {
    final backend = await _open(tester);
    await tester.tap(find.byTooltip('Star privately'));
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text('Starred'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Our picnic'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove star'));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(find.text('Our picnic'), findsNothing);
    expect(find.text('No available starred messages.'), findsOneWidget);
    expect(backend.writes.last, ('first', false));
  });
  testWidgets('switching account discards typed query and old results', (tester) async {
    final auth = StreamController<String?>();
    await _open(tester, auth: auth.stream);
    auth.add('me');
    await tester.pump();
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'private query');
    await tester.pump(const Duration(milliseconds: 300));
    auth.add('other');
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
    await auth.close();
  });
  testWidgets('Stop prevents further older pages after the current request', (tester) async {
    final backend = await _open(tester);
    backend.holdOlder = true;
    await tester.enterText(find.byType(TextField), 'never found');
    await tester.pump(const Duration(milliseconds: 300));
    tester.testTextInput.hide();
    await tester.ensureVisible(find.text('Search older messages'));
    await tester.tap(find.text('Search older messages'));
    await tester.pump();
    await tester.pump();
    await tester.ensureVisible(find.text('Stop'));
    await tester.tap(find.text('Stop'));
    await tester.pump();
    backend.pages.last.add(const ChatHistoryPage(messages: [], hasMore: true, last: ChatHistoryCursor('older', 1, 0)));
    await tester.pump();
    await tester.pump();
    expect(backend.pages, hasLength(2));
    expect(find.text('Searching older messages…'), findsNothing);
  });
  testWidgets('photo and voice filters apply while searching older captions', (tester) async {
    final backend = await _open(tester);
    await tester.tap(find.text('Photos'));
    await tester.pump();
    expect(find.text('Our picnic'), findsNothing);
    await tester.ensureVisible(find.text('Search older messages'));
    await tester.tap(find.text('Search older messages'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Old picnic photo'), findsOneWidget);
    expect(backend.pages, hasLength(2));
    await tester.ensureVisible(find.text('Voice'));
    await tester.tap(find.text('Voice'));
    await tester.pump();
    expect(find.text('Old picnic photo'), findsNothing);
    await tester.tap(find.text('Photos'));
    await tester.pump();
    expect(find.text('Old picnic photo'), findsOneWidget);
  });
  testWidgets('starred search filters captions and hides an expired source update', (tester) async {
    final backend = await _open(tester);
    await tester.tap(find.byTooltip('Star privately'));
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text('Starred'));
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'unmatched');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Our picnic'), findsNothing);
    await tester.enterText(find.byType(TextField), 'PICNIC');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Our picnic'), findsOneWidget);
    backend.details.add([
      ChatMessage(
        id: 'first',
        senderId: 'partner',
        createdAt: DateTime.now().subtract(const Duration(days: 8)),
        ttl: ChatTtl.week,
        text: 'Our picnic',
      ),
    ]);
    await tester.pump();
    await tester.pump();
    expect(find.text('Our picnic'), findsNothing);
    expect(find.text('No available starred messages.'), findsOneWidget);
  });
  testWidgets('a message hidden for this viewer disappears from live search results', (tester) async {
    final backend = await _open(tester);
    backend.pages.first.add(
      ChatHistoryPage(
        messages: [
          ChatMessage(
            id: 'first',
            senderId: 'partner',
            createdAt: DateTime.now(),
            text: 'Our picnic',
            hiddenFor: const {'me'},
          ),
        ],
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Our picnic'), findsNothing);
    expect(find.text('No matching messages in loaded history.'), findsOneWidget);
  });
  testWidgets('failed star writes show a safe error and do not mark the message', (tester) async {
    final backend = await _open(tester);
    backend.starFailure = StateError('private internal detail');
    await tester.tap(find.byTooltip('Star privately'));
    await tester.pumpAndSettle();
    expect(find.text('Could not update star. Please try again.'), findsOneWidget);
    expect(find.textContaining('private internal detail'), findsNothing);
    expect(find.byTooltip('Remove star'), findsNothing);
    expect(backend.writes, isEmpty);
  });
  testWidgets('changing pair clears the query and leaving hides the library', (tester) async {
    final pairs = StreamController<String?>();
    await _open(tester, pairs: pairs.stream);
    pairs.add('pair');
    await tester.pump();
    await tester.pump();
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'old relationship query');
    await tester.pump(const Duration(milliseconds: 300));
    pairs.add('another-pair');
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
    pairs.add(null);
    await tester.pump();
    await tester.pump();
    expect(find.byType(TextField), findsNothing);
    expect(find.text('This message or chat is no longer available.'), findsOneWidget);
    await pairs.close();
  });
  testWidgets('small screen with keyboard and large text scrolls without overflow', (tester) async {
    await _open(tester, keyboard: 310, scale: 1.5);
    tester.view.physicalSize = const Size(320, 640);
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'picnic');
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
  });
}
