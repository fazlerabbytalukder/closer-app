import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/chat/chat_photos.dart';
import 'package:flutter_test/flutter_test.dart';

final _at = DateTime(2026, 12, 6, 10);

ChatMessage _photo(String id, {String from = 'b', bool deleted = false}) => ChatMessage(
  id: id,
  senderId: from,
  createdAt: _at,
  type: MessageType.photo,
  mediaPath: deleted ? null : 'pairs/p/media/$from/$id.jpg',
  deletedAt: deleted ? _at : null,
);

ChatMessage _snap(String id) => ChatMessage(
  id: id,
  senderId: 'b',
  createdAt: _at,
  type: MessageType.snap,
  mediaPath: 'pairs/p/media/b/$id.jpg',
  viewLimit: 1,
);

ChatMessage _line(ChatEvent event, ChatMessage about, {String by = 'a'}) => ChatMessage(
  id: 'line-${about.id}-$by-${event.name}',
  senderId: by,
  createdAt: _at,
  type: MessageType.event,
  event: event,
  replyTo: ReplyRef(id: about.id, senderId: about.senderId, preview: about.preview),
);

void main() {
  group('telling the sender about a save', () {
    final photo = _photo('p1');
    final other = _photo('p2');

    test('the first save of a photo tells them', () {
      expect(savedNoticeSent([photo], photo, 'a'), isFalse);
    });

    test('saving the same photo again stays quiet', () {
      expect(savedNoticeSent([photo, _line(ChatEvent.saved, photo)], photo, 'a'), isTrue);
    });

    test('each photo of an album is told once on its own', () {
      expect(savedNoticeSent([photo, other, _line(ChatEvent.saved, photo)], other, 'a'), isFalse);
    });

    test('their save or a screenshot does not count as yours', () {
      expect(savedNoticeSent([photo, _line(ChatEvent.saved, photo, by: 'b')], photo, 'a'), isFalse);
      expect(savedNoticeSent([photo, _line(ChatEvent.screenshot, photo)], photo, 'a'), isFalse);
    });
  });

  group('View on a saved / screenshot line', () {
    test('opens the photo it is about', () {
      final photo = _photo('p1');
      expect(photoBehindLine([photo, _line(ChatEvent.saved, photo)], _line(ChatEvent.saved, photo))?.id, 'p1');
      expect(photoBehindLine([photo], _line(ChatEvent.screenshot, photo))?.id, 'p1');
    });

    test('never opens a snap (that would get round its view limit)', () {
      final snap = _snap('s1');
      expect(photoBehindLine([snap], _line(ChatEvent.screenshot, snap)), isNull);
    });

    test('nothing to show once the photo is deleted or gone from the chat', () {
      final deleted = _photo('p1', deleted: true);
      expect(photoBehindLine([deleted], _line(ChatEvent.saved, deleted)), isNull);
      expect(photoBehindLine(const [], _line(ChatEvent.saved, _photo('p2'))), isNull);
    });

    test('a line about the whole chat (no photo) has no View', () {
      final chatShot = ChatMessage(
        id: 'l',
        senderId: 'a',
        createdAt: _at,
        type: MessageType.event,
        event: ChatEvent.screenshot,
      );
      expect(photoBehindLine([_photo('p1')], chatShot), isNull);
    });
  });
}
