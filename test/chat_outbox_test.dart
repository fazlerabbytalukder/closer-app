import 'dart:async';
import 'dart:typed_data';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/chat/chat_outbox.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_test/flutter_test.dart';

/// Only sendMessage matters here; it fails until [ok] is set.
class _FakeBackend implements CloserBackend {
  bool ok = false;
  int calls = 0;

  @override
  Future<void> sendMessage(ChatDraft draft, {UploadControl? control}) async {
    calls++;
    control?.report(0.4);
    if (!ok) throw const CloserException('Upload failed');
    control?.messageId = 'm$calls';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Announces (when [announce] completes) and records what's sent/discarded.
class _AnnouncingBackend implements CloserBackend {
  final announce = Completer<List<String>>();
  final sent = <String>[];
  final discarded = <String>[];
  CloserException? failWith;

  @override
  Future<List<String>> announceMessages(List<ChatDraft> drafts) => announce.future;

  @override
  Future<void> discardAnnounced(String messageId) async => discarded.add(messageId);

  @override
  Future<void> sendMessage(ChatDraft draft, {UploadControl? control}) async {
    if (control?.cancelled ?? false) throw const SendCancelledException();
    if (failWith case final e?) throw e;
    control?.messageId ??= 'new';
    sent.add(control!.messageId!);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('a photo preview survives the trip through Firestore', () {
    final t = PhotoThumb(width: 32, height: 24, jpeg: Uint8List.fromList([1, 2, 3, 250]));
    final back = PhotoThumb.parse(t.encode())!;
    expect(back.width, 32);
    expect(back.height, 24);
    expect(back.jpeg, [1, 2, 3, 250]);
    expect(back.aspectRatio, closeTo(1.333, 0.001));
  });

  test('a broken or oversized preview is ignored', () {
    expect(PhotoThumb.parse(null), isNull);
    expect(PhotoThumb.parse('nonsense'), isNull);
    expect(PhotoThumb.parse('0x10;AAAA'), isNull);
    expect(PhotoThumb.parse('10x10;***'), isNull);
    expect(PhotoThumb.parse('10x10;${'A' * PhotoThumb.maxLength}'), isNull);
  });

  test('an upload reports progress and can be stopped once', () {
    final seen = <double>[];
    var stops = 0;
    void progress(double p, {required bool preparing}) => seen.add(p);
    void stop() => stops++;
    final c = UploadControl()
      ..onProgress = progress
      ..report(0.5)
      ..report(1.7);
    expect(seen, [0.5, 1.0]);
    c
      ..onCancel = stop
      ..cancel()
      ..cancel();
    expect(c.cancelled, isTrue);
    expect(stops, 1);
  });

  test('chat messages read their preview', () {
    final t = PhotoThumb(width: 24, height: 32, jpeg: Uint8List.fromList([9]));
    final m = ChatMessage.fromJson('id', {'senderId': 'a', 'type': 'photo', 'thumb': t.encode()});
    expect(m.thumb?.height, 32);
    expect(ChatMessage.fromJson('id', const {'senderId': 'a'}).thumb, isNull);
  });

  test('a failed send stays with its reason, and a retry sends it', () async {
    final backend = _FakeBackend();
    final c = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(c.dispose);
    final outbox = c.read(chatOutboxProvider.notifier)
      ..send(const ChatDraft(type: MessageType.voice, localPath: '/tmp/v.m4a', durationMs: 3000));
    await pumpEventQueue();
    final failed = c.read(chatOutboxProvider).single;
    expect(failed.failed, isTrue);
    expect(failed.error, 'Upload failed');

    backend.ok = true;
    outbox.retry(failed.key);
    await pumpEventQueue();
    expect(c.read(chatOutboxProvider), isEmpty);
    expect(backend.calls, 2);
  });

  test('cancel drops a send at once', () async {
    final c = ProviderContainer(overrides: [backendProvider.overrideWithValue(_FakeBackend())]);
    addTearDown(c.dispose);
    final outbox = c.read(chatOutboxProvider.notifier)
      ..send(const ChatDraft(type: MessageType.voice, localPath: '/tmp/v.m4a', durationMs: 3000));
    final key = c.read(chatOutboxProvider).single.key;
    outbox.cancel(key);
    expect(c.read(chatOutboxProvider), isEmpty);
    await pumpEventQueue();
    expect(c.read(chatOutboxProvider), isEmpty);
  });

  test('after pairing with someone else, an old failed send is dropped, not sent', () async {
    final backend = _FakeBackend();
    final pairId = StateProvider<String?>((_) => 'pairA');
    final c = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(backend),
        pairIdProvider.overrideWith((ref) => ref.watch(pairId)),
      ],
    );
    addTearDown(c.dispose);
    final outbox = c.read(chatOutboxProvider.notifier)
      ..send(const ChatDraft(type: MessageType.voice, localPath: '/tmp/v.m4a', durationMs: 3000));
    await pumpEventQueue();
    final failed = c.read(chatOutboxProvider).single;
    expect(failed.pairId, 'pairA');

    c.read(pairId.notifier).state = 'pairB';
    backend.ok = true;
    outbox.retry(failed.key);
    await pumpEventQueue();
    expect(c.read(chatOutboxProvider), isEmpty);
    expect(backend.calls, 1);
  });

  test('photos picked together are announced together and filled in, in order', () async {
    final backend = _AnnouncingBackend();
    final c = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(c.dispose);
    c.read(chatOutboxProvider.notifier).sendAll(const [
      ChatDraft(type: MessageType.photo, localPath: '/a.jpg', album: 'abcd.0'),
      ChatDraft(type: MessageType.photo, localPath: '/b.jpg', album: 'abcd.1'),
    ]);
    backend.announce.complete(['m1', 'm2']);
    await pumpEventQueue();
    expect(backend.sent, ['m1', 'm2']);
    expect(backend.discarded, isEmpty);
    expect(c.read(chatOutboxProvider), isEmpty);
  });

  test('✕ while it is being put in the chat takes the stand-in back', () async {
    final backend = _AnnouncingBackend();
    final c = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(c.dispose);
    c.read(chatOutboxProvider.notifier)
      ..send(const ChatDraft(type: MessageType.voice, localPath: '/v.m4a', durationMs: 3000))
      ..cancel(c.read(chatOutboxProvider).single.key);
    backend.announce.complete(['m1']);
    await pumpEventQueue();
    expect(backend.discarded, ['m1']);
    expect(backend.sent, isEmpty);
  });

  test('a send that fails before it gets going takes its stand-in back; a retry sends it fresh', () async {
    final backend = _AnnouncingBackend()..failWith = const CloserException('Too long');
    final c = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(c.dispose);
    final outbox = c.read(chatOutboxProvider.notifier)
      ..send(const ChatDraft(type: MessageType.voice, localPath: '/v.m4a', durationMs: 3000));
    backend.announce.complete(['m1']);
    await pumpEventQueue();
    expect(backend.discarded, ['m1']);
    final failed = c.read(chatOutboxProvider).single;
    expect(failed.control.announced, isFalse);
    backend.failWith = null;
    outbox.retry(failed.key);
    await pumpEventQueue();
    // Not the taken-back id: a new message.
    expect(backend.sent, ['new']);
  });

  test('chat state knows when their phone got your messages', () {
    final s = ChatState.fromJson(const {'readAt': 1000, 'deliveredAt': 2000});
    expect(s.deliveredAt, DateTime.fromMillisecondsSinceEpoch(2000));
    expect(ChatState.fromJson(const {}).deliveredAt, isNull);
    expect(s.toJson()['deliveredAt'], 2000);
  });
}
