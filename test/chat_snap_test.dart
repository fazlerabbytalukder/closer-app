import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ChatMessage snap({int limit = 2, int views = 0, String? media = 'pairs/p/media/u/a.jpg'}) => ChatMessage.fromJson(
    'm',
    {'senderId': 'u', 'type': 'snap', 'mediaPath': media, 'viewLimit': limit, 'views': views},
  );

  test('snap counts views left and is used up at the limit', () {
    expect(snap().snapViewsLeft, 2);
    expect(snap(views: 1).snapUsedUp, isFalse);
    expect(snap(views: 2).snapUsedUp, isTrue);
    expect(snap(limit: 1, views: 1).snapUsedUp, isTrue);
  });

  test('snap with its photo deleted is used up', () {
    expect(snap(media: null).snapUsedUp, isTrue);
  });

  test('old messages without the new fields still parse', () {
    final m = ChatMessage.fromJson('m', const {'senderId': 'u', 'type': 'photo', 'mediaPath': 'x'});
    expect(m.viewLimit, 0);
    expect(m.event, isNull);
    expect(m.snapUsedUp, isFalse);
  });

  test('events round-trip through json', () {
    final m = ChatMessage(
      id: 'e',
      senderId: 'u',
      type: MessageType.event,
      event: ChatEvent.screenshot,
      createdAt: DateTime(2026),
    );
    final back = ChatMessage.fromJson('e', m.toJson());
    expect(back.isEvent, isTrue);
    expect(back.event, ChatEvent.screenshot);
  });

  test('an event from a newer app version asks for an update', () {
    final m = ChatMessage.fromJson('e', const {'senderId': 'u', 'type': 'event', 'event': 'somethingNew'});
    expect(m.event, isNull);
    expect(m.preview, contains('Update the app'));
  });

  test('snap drafts open 1 to 3 times', () {
    expect(
      () => checkMessage(const ChatDraft(type: MessageType.snap, localPath: 'a.jpg')),
      throwsA(isA<CloserException>()),
    );
    expect(
      () => checkMessage(const ChatDraft(type: MessageType.snap, localPath: 'a.jpg', viewLimit: 4)),
      throwsA(isA<CloserException>()),
    );
    checkMessage(const ChatDraft(type: MessageType.snap, localPath: 'a.jpg', viewLimit: 1));
    checkMessage(const ChatDraft(type: MessageType.snap, localPath: 'a.jpg', viewLimit: 3));
  });

  test('video snaps carry their length and upload as mp4', () {
    const video = ChatDraft(type: MessageType.snap, localPath: 'a.mp4', viewLimit: 1, durationMs: 8000);
    checkMessage(video);
    expect(video.isVideo, isTrue);
    expect(video.isImage, isFalse);
    const photo = ChatDraft(type: MessageType.snap, localPath: 'a.jpg', viewLimit: 2);
    expect(photo.isImage, isTrue);
    expect(
      () => checkMessage(const ChatDraft(type: MessageType.snap, localPath: 'a.mp4', viewLimit: 1, durationMs: 60000)),
      throwsA(isA<CloserException>()),
    );
    final m = ChatMessage(
      id: 'v',
      senderId: 'u',
      createdAt: DateTime(2026),
      type: MessageType.snap,
      viewLimit: 3,
      views: 1,
      mediaPath: 'x.jpg',
    );
    expect(m.isVideoSnap, isFalse);
    expect(m.preview, '📷 Photo');
    expect(m.snapViewsLeft, 2);
  });

  test('chat state knows when the partner has the chat open', () {
    final now = DateTime(2026, 11, 1, 12);
    expect(ChatState(openUntil: now.add(const Duration(seconds: 30))).isInChat(now), isTrue);
    expect(ChatState(openUntil: now.subtract(const Duration(seconds: 1))).isInChat(now), isFalse);
    expect(const ChatState().isInChat(now), isFalse);
  });

  group('disappearing messages', () {
    final sent = DateTime(2026, 11, 1, 12);
    ChatMessage msg(ChatTtl? ttl) => ChatMessage(id: 'm', senderId: 'u', createdAt: sent, text: 'hi', ttl: ttl);

    test('pairs default to 24 hours', () {
      expect(Pair.fromJson('p', const {}).chatTtl, ChatTtl.day);
      expect(Pair.fromJson('p', const {'chatTtl': 'week'}).chatTtl, ChatTtl.week);
    });

    test('a request to change the setting carries a valid setting', () {
      checkMessage(const ChatDraft(type: MessageType.event, event: ChatEvent.ttlRequest, text: 'week'));
      expect(
        () => checkMessage(const ChatDraft(type: MessageType.event, event: ChatEvent.ttlRequest, text: 'soon')),
        throwsA(isA<CloserException>()),
      );
      expect(ChatTtl.week.wish, 'auto-delete: 7 days');
      expect(ChatTtl.never.wish, 'auto-delete off');
      expect(ChatTtl.viewed.sentence, 'set auto-delete: after seen');
      expect(ChatTtl.never.sentence, 'turned auto-delete off');
      checkMessage(const ChatDraft(type: MessageType.event, event: ChatEvent.ttlDecline, text: 'week'));
      expect(
        () => checkMessage(const ChatDraft(type: MessageType.event, event: ChatEvent.ttlDecline)),
        throwsA(isA<CloserException>()),
      );
    });

    test('only whoever set the setting can change it', () {
      final unset = Pair.fromJson('p', const {});
      expect(unset.canChangeChatTtl('a'), isTrue);
      expect(unset.canChangeChatTtl('b'), isTrue);
      final setByA = Pair.fromJson('p', const {'chatTtl': 'viewed', 'chatTtlBy': 'a'});
      expect(setByA.canChangeChatTtl('a'), isTrue);
      expect(setByA.canChangeChatTtl('b'), isFalse);
      expect(setByA.canChangeChatTtl(null), isFalse);
    });

    test('timed messages expire after their duration', () {
      expect(msg(ChatTtl.day).isExpired(sent.add(const Duration(hours: 23))), isFalse);
      expect(msg(ChatTtl.day).isExpired(sent.add(const Duration(hours: 25))), isTrue);
      expect(msg(ChatTtl.week).expiresAt, sent.add(const Duration(days: 7)));
      expect(msg(ChatTtl.year).isExpired(sent.add(const Duration(days: 300))), isFalse);
    });

    test('never, after-viewing and older messages are not timed', () {
      final later = sent.add(const Duration(days: 9999));
      expect(msg(ChatTtl.never).isExpired(later), isFalse);
      expect(msg(ChatTtl.viewed).isExpired(later), isFalse);
      expect(msg(null).isExpired(later), isFalse);
    });

    test('ttl round-trips and old messages have none', () {
      expect(ChatMessage.fromJson('m', msg(ChatTtl.month).toJson()).ttl, ChatTtl.month);
      expect(ChatMessage.fromJson('m', const {'senderId': 'u', 'text': 'old'}).ttl, isNull);
    });

    test('a ttl event needs a known setting', () {
      expect(
        () => checkMessage(const ChatDraft(type: MessageType.event, event: ChatEvent.ttl, text: 'forever')),
        throwsA(isA<CloserException>()),
      );
      checkMessage(const ChatDraft(type: MessageType.event, event: ChatEvent.ttl, text: 'week'));
    });
  });
}
