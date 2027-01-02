import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/chat/chat_message_menu.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:closer_app/features/chat/chat_style.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const me = 'me';
const sam = 'sam';

/// The bit of a backend the chat talks to: remembers what was sent.
class ChatBackend extends Fake implements CloserBackend {
  @override
  Stream<Set<String>> watchStarredMessageIds(String pairId) => Stream.value({});
  final sent = <ChatDraft>[];
  final reactions = <(String, String?)>[];
  final hidden = <(String, bool)>[];
  final deleted = <String>[];

  @override
  bool get isSimulated => true;
  @override
  Future<void> clearViewedMessages() async {}
  @override
  Future<void> setChatOpen({required bool open}) async {}
  @override
  Future<void> markChatRead({required DateTime upTo}) async {}
  @override
  Future<void> setTyping({required bool typing}) async {}
  @override
  Future<String?> resolveImage(String? ref) async => null;
  @override
  Future<void> deleteMessage(ChatMessage message) async => deleted.add(message.id);
  @override
  Future<void> hideMessage(String messageId, {required bool hidden}) async => this.hidden.add((messageId, hidden));
  @override
  Future<void> reactToMessage(String messageId, String? emoji) async => reactions.add((messageId, emoji));
  @override
  Future<void> sendMessage(ChatDraft draft, {UploadControl? control}) async => sent.add(draft);
}

final _inChat = ValueNotifier(true);

/// Opens the chat with [messages] (oldest first) on a phone with a status
/// bar and a gesture bar.
Future<ChatBackend> openChat(
  WidgetTester tester, {
  List<ChatMessage> messages = const [],
  Map<String, ChatState> states = const {},
  Size size = const Size(411, 914),
  double text = 1,
  String name = 'Sam',
  bool dark = false,
  bool inBubble = false,
  bool still = true,
  PairMode mode = PairMode.couple,
  ChatTtl ttl = ChatTtl.day,
  Mood? mood,
  double keyboard = 0,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.view.padding = FakeViewPadding(top: 52, bottom: keyboard > 0 ? 0 : 24);
  tester.view.viewPadding = const FakeViewPadding(top: 52, bottom: 24);
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final backend = ChatBackend();
  _inChat.value = true;
  final since = DateTime(2026, 11, 20);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        backendProvider.overrideWithValue(backend),
        prefsProvider.overrideWithValue(prefs),
        authUidProvider.overrideWith((_) => Stream.value(me)),
        pairIdProvider.overrideWithValue('p'),
        meProvider.overrideWith((_) => Stream.value(AppUser(uid: me, displayName: 'Alex', createdAt: since))),
        pairProvider.overrideWith(
          (_) => Stream.value(
            Pair(id: 'p', memberIds: const [me, sam], mode: mode, pairedAt: since, chatTtl: ttl, chatTtlBy: me),
          ),
        ),
        partnerProvider.overrideWith(
          (_) => Stream.value(AppUser(uid: sam, displayName: name, createdAt: since, mood: mood)),
        ),
        messagesProvider.overrideWith((_) => Stream.value(messages)),
        chatStateProvider.overrideWith((_) => Stream.value(states)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(dark ? Brightness.dark : Brightness.light, mode),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still, textScaler: TextScaler.linear(text)),
          child: StatusBarIcons(child: child!),
        ),
        home: ValueListenableBuilder(
          valueListenable: _inChat,
          builder: (_, on, _) => on ? ChatScreen(inBubble: inBubble) : const Scaffold(),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  return backend;
}

/// Leaves the chat first, as in the app, then the app: the chat's timers
/// (its "still here" beat) end with it.
Future<void> closeChat(WidgetTester tester) async {
  _inChat.value = false;
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 6));
}

ChatMessage text(
  String id,
  String from,
  String words,
  int minutesAgo, {
  ReplyRef? replyTo,
  bool saved = false,
  Set<String> hiddenFor = const {},
}) => ChatMessage(
  id: id,
  senderId: from,
  text: words,
  createdAt: DateTime.now().subtract(Duration(minutes: minutesAgo)),
  replyTo: replyTo,
  ttl: ChatTtl.never,
  savedBy: saved ? me : null,
  hiddenFor: hiddenFor,
);

void main() {
  testWidgets('an empty chat says hi and offers a first line, which waits in the box', (tester) async {
    final backend = await openChat(tester);
    expect(find.text('Say hi to Sam'), findsOneWidget);
    expect(find.text('Messages disappear after 24 hours.'), findsOneWidget);
    await tester.tap(find.text('Thinking of you 🥰'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, 'Thinking of you 🥰');
    expect(backend.sent, isEmpty, reason: 'nothing goes out on that tap');

    await tester.tap(find.byTooltip('Send'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(backend.sent.single.text, 'Thinking of you 🥰');
    expect(find.byTooltip('Record a voice message'), findsOneWidget);
    await closeChat(tester);
  });

  testWidgets('friends get their own first lines', (tester) async {
    await openChat(tester, mode: PairMode.friends);
    expect(find.text('Thinking of you 🥰'), findsNothing);
    expect(find.text('Hey you 👋'), findsOneWidget);
    await closeChat(tester);
  });

  testWidgets('typing puts the snap button away and keeps the photo one', (tester) async {
    await openChat(tester);
    expect(find.byTooltip('Send a disappearing snap'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'hello');
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byTooltip('Send a disappearing snap'), findsNothing);
    expect(find.byTooltip('Send a photo'), findsOneWidget);
    expect(find.byTooltip('Send'), findsOneWidget);
    await closeChat(tester);
  });

  testWidgets('the newest message sits just above the message box, also with the keyboard up', (tester) async {
    for (final keyboard in [0.0, 300.0]) {
      await openChat(
        tester,
        messages: [for (var i = 0; i < 30; i++) text('m$i', i.isEven ? me : sam, 'Message $i', 120 - i)],
        keyboard: keyboard,
      );
      final box = tester.getRect(find.byType(TextField));
      expect(box.bottom, lessThanOrEqualTo(914 - keyboard - (keyboard > 0 ? 0 : 24)));
      final newest = tester.getRect(find.text('Message 29'));
      expect(newest.bottom, lessThan(box.top));
      expect(box.top - newest.bottom, lessThan(70), reason: 'no empty band between them');
      await closeChat(tester);
    }
  });

  testWidgets('scrolled up: a button leads back to the newest message', (tester) async {
    await openChat(
      tester,
      messages: [for (var i = 0; i < 60; i++) text('m$i', i.isEven ? me : sam, 'Message $i', 300 - i * 4)],
    );
    expect(find.byTooltip('Newest messages').hitTestable(), findsNothing);
    await tester.drag(find.byType(ListView), const Offset(0, 1200));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Message 59'), findsNothing);
    await tester.tap(find.byTooltip('Newest messages').hitTestable());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Message 59'), findsOneWidget);
    expect(find.byTooltip('Newest messages').hitTestable(), findsNothing);
    await closeChat(tester);
  });

  testWidgets('the auto-delete sheet is slim, and each choice is still an easy tap', (tester) async {
    await openChat(tester, ttl: ChatTtl.never);
    await tester.tap(find.byTooltip('Disappearing messages: Never'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(BottomSheet)).height, lessThan(914 * 0.42));
    for (final t in ChatTtl.values) {
      final choice = find.bySemanticsLabel(RegExp('^${t.label}( |\$)'));
      expect(tester.getSize(choice).height, greaterThanOrEqualTo(48), reason: t.label);
    }
    await tester.tapAt(const Offset(200, 60));
    await tester.pumpAndSettle();
    await closeChat(tester);
  });

  testWidgets('long-press: react and act on a message', (tester) async {
    final backend = await openChat(tester, messages: [text('m1', sam, 'Dinner at eight?', 5)]);
    await tester.longPress(find.text('Dinner at eight?'));
    await tester.pumpAndSettle();
    for (final button in ['Reply', 'Copy', 'Save', 'Delete']) {
      expect(find.text(button), findsOneWidget);
    }
    // The reactions are right above the message, not over it.
    final message = tester.getRect(find.text('Dinner at eight?'));
    final reactions = tester.getRect(find.text('😍'));
    expect(reactions.bottom, lessThan(message.top));
    expect(reactions.bottom, greaterThan(message.top - 60));
    expect(tester.getRect(find.text('Reply')).top, greaterThan(message.bottom));
    await tester.tap(find.text('😍'));
    await tester.pumpAndSettle();
    expect(backend.reactions, [('m1', '😍')]);

    await tester.longPress(find.text('Dinner at eight?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    expect(find.text('Replying to Sam'), findsOneWidget);
    await tester.tap(find.byTooltip('Cancel reply'));
    await tester.pumpAndSettle();
    expect(find.text('Replying to Sam'), findsNothing);
    await closeChat(tester);
  });

  testWidgets('"+" has more reactions, and one from there can be taken back', (tester) async {
    final backend = await openChat(tester, messages: [text('m1', sam, 'Dinner at eight?', 5)]);
    await tester.longPress(find.text('Dinner at eight?'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More reactions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('🔥'));
    await tester.pumpAndSettle();
    expect(backend.reactions, [('m1', '🔥')]);
    await closeChat(tester);

    final again = await openChat(
      tester,
      messages: [
        ChatMessage(id: 'm1', senderId: sam, text: 'Hot', createdAt: DateTime.now(), reactions: const {me: '🔥'}),
      ],
    );
    await tester.longPress(find.text('Hot'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('🔥').last);
    await tester.pumpAndSettle();
    expect(again.reactions, [('m1', null)]);
    await closeChat(tester);
  });

  testWidgets('the message menu fits a small phone with big text, in a dark chat too', (tester) async {
    for (final dark in [false, true]) {
      await openChat(
        tester,
        size: const Size(320, 640),
        text: 2,
        dark: dark,
        messages: [text('m1', sam, 'Dinner at eight?', 5), text('m2', me, 'Yes please', 4)],
      );
      await tester.longPress(find.text('Yes please'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(tester.getRect(find.text('😍')).bottom, lessThan(tester.getRect(find.text('Reply')).top));
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Delete (1)'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Delete for both of us'), findsOneWidget);
      await tester.tapAt(const Offset(160, 20));
      await tester.pumpAndSettle();
      await closeChat(tester);
    }
  });

  testWidgets('choose messages and delete them for me, then take it back', (tester) async {
    final backend = await openChat(
      tester,
      messages: [text('m1', sam, 'Dinner at eight?', 5), text('m2', me, 'Yes please', 4), text('m3', me, 'Or nine', 3)],
    );
    await tester.longPress(find.text('Dinner at eight?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete messages'), findsOneWidget);
    expect(find.text('Delete (1)'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('Yes please'), warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete (2)'));
    await tester.pumpAndSettle();
    expect(find.text('Sam still has them'), findsOneWidget);
    expect(find.text('Delete for both of us'), findsNothing, reason: 'one of them isn’t yours');
    await tester.tap(find.text('Delete for me'));
    await tester.pumpAndSettle();
    expect(backend.hidden, [('m1', true), ('m2', true)]);
    expect(find.text('Delete messages'), findsNothing);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(backend.hidden.skip(2), [('m1', false), ('m2', false)]);
    expect(backend.deleted, isEmpty);
    await closeChat(tester);
  });

  testWidgets('only your own go for both; Back stops choosing, not the chat', (tester) async {
    final backend = await openChat(tester, messages: [text('m1', me, 'Yes please', 4), text('m2', me, 'Or nine', 3)]);
    await tester.longPress(find.text('Yes please'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    // Unticked: nothing to delete.
    await tester.tap(find.text('Yes please'), warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete (0)'));
    await tester.pumpAndSettle();
    expect(find.text('Delete for me'), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Delete messages'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);

    await tester.longPress(find.text('Or nine'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes please'), warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete (2)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete for both of us'));
    await tester.pumpAndSettle();
    expect(backend.deleted, ['m1', 'm2']);
    expect(backend.hidden, isEmpty);
    await closeChat(tester);
  });

  testWidgets('a "Message deleted" line has nothing to tick, but can be held to remove it', (tester) async {
    final now = DateTime.now();
    final backend = await openChat(
      tester,
      messages: [
        ChatMessage(id: 'm1', senderId: sam, createdAt: now.subtract(const Duration(minutes: 9)), deletedAt: now),
        text('m2', sam, 'Dinner at eight?', 5),
      ],
    );
    final line = find.text('🚫 Message deleted');
    await tester.longPress(find.text('Dinner at eight?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.byType(ChatSelectRow), findsOneWidget);
    expect(tester.getTopLeft(line).dx, tester.getTopLeft(find.text('Dinner at eight?')).dx);
    await tester.tap(line, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text('Delete (1)'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    await tester.longPress(line);
    await tester.pumpAndSettle();
    expect(find.text('Delete messages'), findsNothing);
    expect(find.text('Remove this line?'), findsOneWidget);
    expect(find.text('Delete for both of us'), findsNothing);
    await tester.tap(find.text('Remove for me'));
    await tester.pumpAndSettle();
    expect(backend.hidden, [('m1', true)]);
    await closeChat(tester);
  });

  testWidgets('a message is gone only for who deleted it', (tester) async {
    await openChat(
      tester,
      messages: [
        text('a', sam, 'mine to hide', 5, hiddenFor: {me}),
        text('b', sam, 'theirs to hide', 4, hiddenFor: {sam}),
      ],
    );
    expect(find.text('mine to hide'), findsNothing);
    expect(find.text('theirs to hide'), findsOneWidget);
    await closeChat(tester);
  });

  testWidgets('a run of messages shares one photo and one time; yours says it was seen', (tester) async {
    final now = DateTime.now();
    await openChat(
      tester,
      messages: [
        text('a', sam, 'one', 9),
        text('b', sam, 'two', 9),
        text('c', me, 'three', 5),
        text('d', me, 'four', 5),
      ],
      states: {sam: ChatState(readAt: now)},
    );
    expect(find.text('Seen'), findsOneWidget);
    // Their run: the photo is level with the last bubble only.
    final two = tester.getRect(find.text('two'));
    final one = tester.getRect(find.text('one'));
    expect(one.left, two.left);
    expect(two.left, greaterThan(40), reason: 'room for the photo beside it');
    expect(tester.getRect(find.text('four')).right, greaterThan(360));
    await closeChat(tester);
  });

  testWidgets('emoji alone are big, with no bubble', (tester) async {
    await openChat(tester, messages: [text('a', me, '😍😍', 5), text('b', me, 'ok 😍', 4)]);
    expect(tester.widget<Text>(find.text('😍😍')).style!.fontSize, greaterThan(40));
    expect(tester.widget<Text>(find.text('ok 😍')).style!.fontSize, lessThan(20));
    // The second one's bubble only.
    expect(find.byType(ChatFlow), findsOneWidget);
    await closeChat(tester);
  });

  test('which messages are only emoji', () {
    expect(chatEmojiCount('😍'), 1);
    expect(chatEmojiCount('❤️ 👍🏽'), 2);
    expect(chatEmojiCount('👨‍👩‍👧🇧🇩💜'), 3);
    for (final words in ['', ' ', '😍😍😍😍', 'hi 😍', '1', '12', '1️⃣', ':)', '…']) {
      expect(chatEmojiCount(words), 0, reason: '"$words"');
    }
  });

  testWidgets('nothing overflows: small phone, big text, a long name', (tester) async {
    final long = text('l', me, 'A much longer message that has to wrap over several lines, twice at least. ' * 2, 6);
    final messages = [
      text('a', sam, 'Hello', 90),
      ChatMessage(
        id: 'e1',
        senderId: sam,
        type: MessageType.event,
        event: ChatEvent.screenshot,
        createdAt: DateTime.now(),
      ),
      ChatMessage(
        id: 'e2',
        senderId: sam,
        type: MessageType.event,
        event: ChatEvent.ttlRequest,
        text: 'week',
        createdAt: DateTime.now(),
      ),
      long,
      text(
        'r',
        sam,
        'Yes!',
        3,
        replyTo: ReplyRef(id: 'l', senderId: me, preview: long.text),
      ),
      text('s', sam, 'Keep this one', 2, saved: true),
    ];
    for (final (size, scale) in [
      (const Size(320, 640), 1.0),
      (const Size(320, 640), 1.6),
      (const Size(800, 1280), 1.0),
    ]) {
      for (final inBubble in [false, true]) {
        for (final list in [const <ChatMessage>[], messages]) {
          await openChat(
            tester,
            messages: list,
            size: size,
            text: scale,
            inBubble: inBubble,
            name: 'Alexandria-Josephine Montgomery',
            states: {sam: ChatState(typingUntil: DateTime.now().add(const Duration(minutes: 1)))},
          );
          expect(tester.takeException(), isNull, reason: '$size ×$scale, bubble: $inBubble, ${list.length} messages');
          await closeChat(tester);
        }
      }
    }
  });

  testWidgets('the clock and battery can be read: dark on the light chat, white in dark mode', (tester) async {
    for (final dark in [false, true]) {
      await openChat(tester, dark: dark);
      final style = tester.widget<AnnotatedRegion<SystemUiOverlayStyle>>(
        find.byType(AnnotatedRegion<SystemUiOverlayStyle>).first,
      );
      expect(style.value.statusBarIconBrightness, dark ? Brightness.light : Brightness.dark);
      await closeChat(tester);
    }
  });
}
