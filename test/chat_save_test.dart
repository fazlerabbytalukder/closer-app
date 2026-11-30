import 'package:closer_app/core/data/local/local_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('saved messages (model)', () {
    final sent = DateTime(2026, 11, 1, 12);

    test('a saved message keeps its old setting and never expires', () {
      final m = ChatMessage.fromJson('m', {
        'senderId': 'a',
        'type': 'text',
        'text': 'hi',
        'ttl': 'never',
        'saved': true,
        'savedBy': 'b',
        'savedFrom': 'day',
        'createdAt': sent.millisecondsSinceEpoch,
      });
      expect(m.isSaved, isTrue);
      expect(m.savedBy, 'b');
      expect(m.savedFrom, ChatTtl.day);
      expect(m.isExpired(sent.add(const Duration(days: 400))), isFalse);
    });

    test('saved fields round-trip through json; unsaved messages have none', () {
      final saved = ChatMessage(
        id: 'm',
        senderId: 'a',
        text: 'hi',
        createdAt: sent,
        ttl: ChatTtl.never,
        savedBy: 'b',
        savedFrom: ChatTtl.week,
      );
      final back = ChatMessage.fromJson('m', saved.toJson());
      expect(back.isSaved, isTrue);
      expect(back.savedFrom, ChatTtl.week);

      final plain = ChatMessage(id: 'm', senderId: 'a', text: 'hi', createdAt: sent, ttl: ChatTtl.day);
      expect(plain.toJson().containsKey('saved'), isFalse);
      expect(ChatMessage.fromJson('m', plain.toJson()).isSaved, isFalse);
    });

    test('text, photo, voice and snap messages can be saved; events and deleted ones cannot', () {
      ChatMessage of(MessageType t, {DateTime? deletedAt, bool pending = false}) => ChatMessage(
        id: 'm',
        senderId: 'a',
        type: t,
        text: 'x',
        mediaPath: 'p',
        viewLimit: t == MessageType.snap ? 1 : 0,
        createdAt: sent,
        deletedAt: deletedAt,
        pending: pending,
      );
      expect(of(MessageType.text).canSave, isTrue);
      expect(of(MessageType.photo).canSave, isTrue);
      expect(of(MessageType.voice).canSave, isTrue);
      expect(of(MessageType.snap).canSave, isTrue);
      expect(of(MessageType.event).canSave, isFalse);
      expect(of(MessageType.text, deletedAt: sent).canSave, isFalse);
      expect(of(MessageType.text, pending: true).canSave, isFalse);
    });
  });

  group('saved messages (local backend)', () {
    late LocalBackend backend;

    setUp(() => backend = LocalBackend(dbFileName: 'chat_save_test.json'));

    Future<ChatMessage> read(String id) async =>
        (await backend.watchMessages('p').first).firstWhere((m) => m.id == id);

    test('saving sets "never" and unsaving brings the old setting back', () async {
      final m = backend.writeMessage('p', 'a', const ChatDraft(text: 'hi', ttl: ChatTtl.week));

      backend.setMessageSavedFor('p', 'b', m.id, saved: true);
      var now = await read(m.id);
      expect(now.isSaved, isTrue);
      expect(now.savedBy, 'b');
      expect(now.ttl, ChatTtl.never);
      expect(now.savedFrom, ChatTtl.week);

      backend.setMessageSavedFor('p', 'a', m.id, saved: false);
      now = await read(m.id);
      expect(now.isSaved, isFalse);
      expect(now.ttl, ChatTtl.week);
      expect(now.savedFrom, isNull);
    });

    test('a saved "after viewing" message survives leaving the chat', () async {
      final kept = backend.writeMessage('p', 'a', const ChatDraft(text: 'keep me', ttl: ChatTtl.viewed));
      final gone = backend.writeMessage('p', 'a', const ChatDraft(text: 'bye', ttl: ChatTtl.viewed));
      backend
        ..setMessageSavedFor('p', 'b', kept.id, saved: true)
        ..clearViewedFor('p', 'b');

      final ids = (await backend.watchMessages('p').first).map((m) => m.id);
      expect(ids, contains(kept.id));
      expect(ids, isNot(contains(gone.id)));
    });

    test('a saved snap skips the schedule but keeps its view limit', () async {
      final m = backend.writeMessage(
        'p',
        'a',
        const ChatDraft(type: MessageType.snap, localPath: 'x.jpg', viewLimit: 2, ttl: ChatTtl.day),
        mediaPath: 'x.jpg',
      );
      backend.setMessageSavedFor('p', 'b', m.id, saved: true);
      final saved = await read(m.id);
      expect(saved.isSaved, isTrue);
      expect(saved.ttl, ChatTtl.never);
      expect(saved.viewLimit, 2);
      expect(saved.snapViewsLeft, 2);
    });
  });
}
