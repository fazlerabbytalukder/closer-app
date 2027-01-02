import 'dart:async';

import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/chat_library.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/chat/chat_library.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

class _Backend extends Fake implements CloserBackend {
  final pages = <StreamController<ChatHistoryPage>>[];
  final cursors = <ChatHistoryCursor?>[];
  Completer<ChatHistoryCursor?>? pendingAnchor;
  @override
  Future<ChatHistoryCursor?> chatHistoryAnchor(String pairId) =>
      pendingAnchor?.future ?? Future.syncValue(const ChatHistoryCursor('z', 10, 123));
  @override
  Stream<ChatHistoryPage> watchChatHistoryPage(
    String pairId, {
    required ChatHistoryCursor anchor,
    ChatHistoryCursor? before,
    int limit = 100,
  }) {
    expect(anchor, const ChatHistoryCursor('z', 10, 123));
    cursors.add(before);
    final stream = StreamController<ChatHistoryPage>();
    pages.add(stream);
    return stream.stream;
  }
}

void main() {
  final now = DateTime(2027, 1, 2);
  ChatMessage message(String id, Map<String, dynamic> extra) => ChatMessage.fromJson(id, {
    'senderId': 'partner',
    'type': 'text',
    'createdAt': now.millisecondsSinceEpoch,
    'text': 'A Beautiful   afternoon',
    ...extra,
  });
  List<ChatMessage> find(
    Iterable<ChatMessage> messages, {
    String query = '',
    MessageType? type,
    Set<String> hidden = const {},
  }) => findLibraryMessages(messages, viewer: 'me', hidden: hidden, now: now, query: query, type: type);

  test('search matches normalized text and photo captions, filters and deduplicates', () {
    final photo = message('p', {'type': 'photo'});
    final text = message('t', {});
    expect(find([photo, text, text], query: 'beautiful afternoon').map((m) => m.id), ['t', 'p']);
    expect(find([photo, text], type: MessageType.photo).single.id, 'p');
    expect(find([text], query: 'unmatched'), isEmpty);
    expect(
      find([
        message('v', {'type': 'voice', 'text': ''}),
      ], query: 'afternoon'),
      isEmpty,
    );
  });
  for (final extra in <Map<String, dynamic>>[
    {'type': 'snap'},
    {'type': 'event'},
    {'deletedAt': now.millisecondsSinceEpoch},
    {'uploading': true},
    {
      'hiddenFor': ['me'],
    },
    {'ttl': 'day', 'createdAt': now.subtract(const Duration(days: 2)).millisecondsSinceEpoch},
  ]) {
    test('never resurfaces unavailable content $extra', () => expect(find([message('m', extra)]), isEmpty));
  }
  test('pending messages and consumed after-viewing content stay hidden', () {
    expect(find([ChatMessage(id: 'p', senderId: 'me', createdAt: now, pending: true)]), isEmpty);
    expect(
      find(
        [
          message('m', {'ttl': 'viewed'}),
        ],
        hidden: {'m'},
      ),
      isEmpty,
    );
    expect(
      find(
        [
          message('m', {'ttl': 'never', 'savedBy': 'partner', 'savedFrom': 'viewed'}),
        ],
        hidden: {'m'},
      ),
      hasLength(1),
    );
  });
  test('waits for hidden-state before exposing after-viewing messages', () {
    expect(
      libraryMessageVisible(
        message('m', {'ttl': 'viewed'}),
        viewer: 'me',
        hidden: {},
        now: now,
        viewingStateKnown: false,
      ),
      isFalse,
    );
  });
  test('does not search stale reply previews', () {
    final m = message('m', {
      'text': 'hello',
      'replyTo': {'id': 'old', 'senderId': 'partner', 'type': 'text', 'preview': 'secret'},
    });
    expect(find([m], query: 'secret'), isEmpty);
  });
  test('cursor keeps nanosecond and document ID tie breakers', () {
    const a = ChatHistoryCursor('a', 10, 123);
    const b = ChatHistoryCursor('b', 10, 123);
    const c = ChatHistoryCursor('a', 10, 124);
    expect(a.compareTo(b), lessThan(0));
    expect(b.compareTo(c), lessThan(0));
    expect(a, isNot(c));
  });
  test('browser pages by exact cursor and reflects live deletion and errors', () async {
    final backend = _Backend();
    final browser = ChatHistoryBrowser(backend, 'pair');
    final start = browser.start();
    await Future<void>.delayed(Duration.zero);
    const cursor = ChatHistoryCursor('m', 10, 111);
    backend.pages.first.add(ChatHistoryPage(messages: [message('m', {})], last: cursor, hasMore: true));
    await start;
    expect(browser.messages, hasLength(1));
    final older = browser.older();
    backend.pages.last.add(ChatHistoryPage(messages: [message('older', {})]));
    await older;
    expect(backend.cursors, [null, cursor]);
    expect(browser.messages, hasLength(2));
    backend.pages.first.add(const ChatHistoryPage(messages: []));
    await Future<void>.delayed(Duration.zero);
    expect(browser.messages.single.id, 'older');
    backend.pages.last.addError(StateError('permission denied'));
    await Future<void>.delayed(Duration.zero);
    expect(browser.failed, isTrue);
    expect(browser.messages, isEmpty);
    browser.dispose();
    for (final page in backend.pages) {
      await page.close();
    }
  });
  test('dispose and refresh discard late anchor results', () async {
    final backend = _Backend()..pendingAnchor = Completer();
    final browser = ChatHistoryBrowser(backend, 'pair');
    final start = browser.start();
    browser.dispose();
    backend.pendingAnchor!.complete(const ChatHistoryCursor('z', 10, 123));
    await start;
    expect(backend.pages, isEmpty);
  });
  test('refresh ignores an earlier anchor and completes pending page requests', () async {
    final backend = _Backend()..pendingAnchor = Completer();
    final browser = ChatHistoryBrowser(backend, 'pair');
    final oldAnchor = backend.pendingAnchor!;
    final oldStart = browser.start();
    backend.pendingAnchor = Completer();
    final freshStart = browser.start();
    oldAnchor.complete(const ChatHistoryCursor('z', 10, 123));
    await oldStart;
    expect(backend.pages, isEmpty);
    backend.pendingAnchor!.complete(const ChatHistoryCursor('z', 10, 123));
    await Future<void>.delayed(Duration.zero);
    backend.pages.single.add(
      ChatHistoryPage(messages: [message('fresh', {})], hasMore: true, last: const ChatHistoryCursor('fresh', 10, 1)),
    );
    await freshStart;
    final pendingOlder = browser.older();
    final refresh = browser.start();
    await Future<void>.delayed(Duration.zero);
    backend.pages.last.add(ChatHistoryPage(messages: [message('refreshed', {})]));
    await Future.wait([pendingOlder, refresh]);
    expect(browser.messages.single.id, 'refreshed');
    expect(browser.failed, isFalse);
    browser.dispose();
    for (final page in backend.pages) {
      await page.close();
    }
  });
  test('an unresponsive page times out and refresh can recover', () {
    fakeAsync((clock) {
      final backend = _Backend();
      final browser = ChatHistoryBrowser(backend, 'pair');
      unawaited(browser.start());
      clock.flushMicrotasks();
      expect(backend.pages, hasLength(1));
      clock
        ..elapse(const Duration(seconds: 13))
        ..flushMicrotasks();
      expect(browser.failed, isTrue);
      expect(browser.loading, isFalse);
      unawaited(browser.start());
      clock.flushMicrotasks();
      backend.pages.last.add(const ChatHistoryPage(messages: []));
      clock.flushMicrotasks();
      expect(browser.failed, isFalse);
      browser.dispose();
      for (final page in backend.pages) {
        unawaited(page.close());
      }
      clock.flushMicrotasks();
    });
  });
}
