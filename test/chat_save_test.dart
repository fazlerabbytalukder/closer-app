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
      expect(plain.toJson().containsKey('unsavedAt'), isFalse);

      final unsaved = ChatMessage(
        id: 'm',
        senderId: 'a',
        text: 'hi',
        createdAt: sent,
        ttl: ChatTtl.day,
        unsavedAt: sent.add(const Duration(days: 5)),
      );
      final again = ChatMessage.fromJson('m', unsaved.toJson());
      expect(again.unsavedAt, unsaved.unsavedAt);
      expect(again.expiresAt, sent.add(const Duration(days: 6)));

      // Firestore shows a pending server time as null: count from now.
      final pending = ChatMessage.fromJson('m', {...plain.toJson(), 'unsavedAt': null});
      expect(pending.unsavedAt, isNotNull);
      expect(pending.isExpired(DateTime.now()), isFalse);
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
      expect(now.unsavedAt, isNotNull);
    });

    test('an old message unsaved late gets its full time again', () async {
      final m = backend.writeMessage('p', 'a', const ChatDraft(text: 'old', ttl: ChatTtl.day));
      backend
        ..setMessageSavedFor('p', 'b', m.id, saved: true)
        ..setMessageSavedFor('p', 'b', m.id, saved: false);
      final now = await read(m.id);
      // Pretend it was sent 3 days ago: still counts from the unsave.
      final old = ChatMessage.fromJson(m.id, {
        ...now.toJson(),
        'createdAt': DateTime.now().subtract(const Duration(days: 3)).millisecondsSinceEpoch,
      });
      expect(old.isExpired(DateTime.now()), isFalse);
      expect(old.isExpired(DateTime.now().add(const Duration(hours: 25))), isTrue);
    });

    test('deleting a saved message unsaves it back to its old setting', () async {
      final m = backend.writeMessage('p', 'a', const ChatDraft(text: 'bye', ttl: ChatTtl.week));
      backend
        ..setMessageSavedFor('p', 'b', m.id, saved: true)
        ..deleteMessageFor('p', 'a', m.id);
      final now = await read(m.id);
      expect(now.isDeleted, isTrue);
      expect(now.isSaved, isFalse);
      expect(now.ttl, ChatTtl.week);
    });

    test('deleted for one stays for the other, and comes back on undo', () async {
      final m = backend.writeMessage('p', 'a', const ChatDraft(text: 'hi', ttl: ChatTtl.week));
      backend
        ..hideMessageFor('p', 'a', m.id, hidden: true)
        ..hideMessageFor('p', 'b', m.id, hidden: true)
        ..hideMessageFor('p', 'b', m.id, hidden: true)
        ..hideMessageFor('p', 'a', m.id, hidden: false);
      final now = await read(m.id);
      expect(now.hiddenFor, {'b'});
      expect(now.text, 'hi');
      expect(now.isDeleted, isFalse);
    });

    test('a saved "after viewing" message survives leaving the chat', () async {
      final kept = backend.writeMessage('p', 'a', const ChatDraft(text: 'keep me', ttl: ChatTtl.viewed));
      final gone = backend.writeMessage('p', 'a', const ChatDraft(text: 'bye', ttl: ChatTtl.viewed));
      // Leaving the chat marks what's on screen read, then clears.
      backend
        ..setMessageSavedFor('p', 'b', kept.id, saved: true)
        ..markChatReadFor('p', 'b')
        ..clearViewedFor('p', 'b');

      final ids = (await backend.watchMessages('p').first).map((m) => m.id);
      expect(ids, contains(kept.id));
      expect(ids, isNot(contains(gone.id)));
    });

    test('an "after viewing" message nobody has read yet is kept', () async {
      final unread = backend.writeMessage('p', 'a', const ChatDraft(text: 'later', ttl: ChatTtl.viewed));
      backend.clearViewedFor('p', 'b');

      final ids = (await backend.watchMessages('p').first).map((m) => m.id);
      expect(ids, contains(unread.id));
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

    ChatMessage snap(int viewLimit) => backend.writeMessage(
      'p',
      'a',
      ChatDraft(type: MessageType.snap, localPath: 'x.jpg', viewLimit: viewLimit, ttl: ChatTtl.day),
      mediaPath: 'x.jpg',
    );

    test('a saved snap still opens only as many times as its sender chose', () async {
      final m = snap(2);
      backend
        ..setMessageSavedFor('p', 'b', m.id, saved: true)
        ..openSnapFor('p', 'b', m.id);
      expect((await read(m.id)).views, 1);
      expect((await read(m.id)).snapUsedUp, isFalse);
      backend.openSnapFor('p', 'b', m.id);
      final now = await read(m.id);
      expect(now.views, 2);
      expect(now.mediaPath, isNull, reason: 'the photo goes after the last view');
      expect(now.snapUsedUp, isTrue);
      expect(() => backend.openSnapFor('p', 'b', m.id), throwsA(isA<CloserException>()));
    });

    test('saving and unsaving a snap keeps its count', () async {
      final m = snap(2);
      backend
        ..setMessageSavedFor('p', 'b', m.id, saved: true)
        ..openSnapFor('p', 'b', m.id)
        ..setMessageSavedFor('p', 'b', m.id, saved: false)
        ..openSnapFor('p', 'b', m.id);
      final now = await read(m.id);
      expect(now.views, 2);
      expect(now.mediaPath, isNull);
      expect(now.snapUsedUp, isTrue);
    });

    test('a saved snap that was opened its last time is used up', () {
      final m = ChatMessage(
        id: 'm',
        senderId: 'a',
        type: MessageType.snap,
        mediaPath: 'x.jpg',
        viewLimit: 1,
        views: 1,
        createdAt: DateTime(2026),
        ttl: ChatTtl.never,
        savedBy: 'b',
        savedFrom: ChatTtl.day,
      );
      expect(m.snapUsedUp, isTrue);
      expect(m.canSave, isFalse);
    });

    test('a used-up snap cannot be saved', () async {
      final m = snap(1);
      backend.openSnapFor('p', 'b', m.id);
      final used = await read(m.id);
      expect(used.canSave, isFalse);
      backend.setMessageSavedFor('p', 'b', m.id, saved: true);
      expect((await read(m.id)).isSaved, isFalse);
    });
  });
}
