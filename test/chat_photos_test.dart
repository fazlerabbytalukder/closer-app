import 'dart:ui' show Size;

import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/chat/chat_photos.dart';
import 'package:flutter_test/flutter_test.dart';

ChatMessage _photo(String id, {String sender = 'a', String? album, bool deleted = false, int minute = 0}) =>
    ChatMessage(
      id: id,
      senderId: sender,
      type: MessageType.photo,
      mediaPath: 'pairs/p/media/$sender/$id.jpg',
      createdAt: DateTime(2026, 1, 1, 12, minute),
      album: album,
      deletedAt: deleted ? DateTime(2026) : null,
    );

void main() {
  group('album grid rows (Messenger layout)', () {
    test('small albums', () {
      expect(albumRows(1), [1]);
      expect(albumRows(2), [2]);
      expect(albumRows(3), [3]);
      expect(albumRows(4), [2, 2]);
    });

    test('bigger albums: rows of three, pairs on top, never a lone photo', () {
      expect(albumRows(5), [2, 3]);
      expect(albumRows(6), [3, 3]);
      expect(albumRows(7), [2, 2, 3]);
      expect(albumRows(8), [2, 3, 3]);
      expect(albumRows(9), [3, 3, 3]);
      expect(albumRows(10), [2, 2, 3, 3]);
      for (var n = 1; n <= 10; n++) {
        final rows = albumRows(n);
        expect(rows.fold<int>(0, (a, b) => a + b), n, reason: '$n photos');
        if (n > 1) expect(rows.contains(1), isFalse, reason: '$n photos');
      }
    });
  });

  group('single photo size', () {
    const maxW = 240.0;

    test('keeps its shape inside the box', () {
      expect(chatPhotoSize(4 / 3, maxW), const Size(240, 180));
      expect(chatPhotoSize(1, maxW), const Size(240, 240));
      expect(chatPhotoSize(3 / 4, maxW), const Size(240, 320));
      expect(chatPhotoSize(9 / 16, maxW), const Size(180, 320));
    });

    test('extreme shapes get a usable crop, unknown shows square', () {
      expect(chatPhotoSize(10, maxW).height, maxW * 0.45);
      expect(chatPhotoSize(0.1, maxW).width, maxW * 0.5);
      expect(chatPhotoSize(null, maxW), const Size(240, 240));
      expect(chatPhotoSize(double.nan, maxW), const Size(240, 240));
    });

    test('never wider than two thirds of the screen (capped)', () {
      expect(chatPhotoMaxWidth(360), closeTo(244.8, 0.01));
      expect(chatPhotoMaxWidth(1000), 300);
    });
  });

  group('grouping the chat into albums', () {
    test('a run of one album becomes one row, in the order picked', () {
      final rows = groupChatAlbums([
        _photo('x'),
        _photo('b', album: 'abcd.1', minute: 1),
        _photo('a', album: 'abcd.0', minute: 2),
        _photo('c', album: 'abcd.2', minute: 3),
        _photo('y', minute: 4),
      ]);
      expect([for (final r in rows) r.map((m) => m.id).join()], ['x', 'abc', 'y']);
    });

    test('different albums, senders or a deleted photo split the run', () {
      final rows = groupChatAlbums([
        _photo('a', album: 'aaaa.0'),
        _photo('b', album: 'aaaa.1'),
        _photo('c', album: 'bbbb.0'),
        _photo('d', album: 'bbbb.1', sender: 'z'),
        _photo('e', album: 'cccc.0'),
        _photo('f', album: 'cccc.1', deleted: true),
        _photo('g', album: 'cccc.2'),
      ]);
      expect([for (final r in rows) r.map((m) => m.id).join()], ['ab', 'c', 'd', 'e', 'f', 'g']);
    });

    test('photos still uploading are in their album grid from the start', () {
      ChatMessage up(String id, String album) => ChatMessage(
        id: id,
        senderId: 'a',
        type: MessageType.photo,
        createdAt: DateTime(2026),
        album: album,
        uploading: true,
      );
      final rows = groupChatAlbums([up('a', 'abcd.0'), _photo('b', album: 'abcd.1'), up('c', 'abcd.2')]);
      expect([for (final r in rows) r.map((m) => m.id).join()], ['abc']);
      final back = ChatMessage.fromJson('a', up('a', 'abcd.0').toJson());
      expect(back.uploading, isTrue);
      expect(ChatMessage.fromJson('b', _photo('b').toJson()).uploading, isFalse);
    });

    test('a snap still uploading is not used up and can’t be saved yet', () {
      final snap = ChatMessage(
        id: 's',
        senderId: 'a',
        type: MessageType.snap,
        createdAt: DateTime(2026),
        viewLimit: 1,
        uploading: true,
      );
      expect(snap.snapUsedUp, isFalse);
      expect(snap.canSave, isFalse);
    });

    test('album ids and places parse; only photos have one', () {
      final m = _photo('a', album: 'k3x9q2.7');
      expect((m.albumId, m.albumIndex), ('k3x9q2', 7));
      expect(albumIdOf('k3x9q2.7'), 'k3x9q2');
      expect(albumIdOf(null), isNull);
      final voice = ChatMessage(
        id: 'v',
        senderId: 'a',
        type: MessageType.voice,
        createdAt: DateTime(2026),
        album: 'k3x9q2.1',
      );
      expect(voice.albumId, isNull);
    });

    test('the album survives json, the send queue copy and withTtl', () {
      final back = ChatMessage.fromJson('a', _photo('a', album: 'zzzz.3').toJson());
      expect(back.album, 'zzzz.3');
      const draft = ChatDraft(type: MessageType.photo, localPath: '/x.jpg', album: 'zzzz.3');
      expect(draft.withTtl(ChatTtl.week).album, 'zzzz.3');
    });
  });
}
