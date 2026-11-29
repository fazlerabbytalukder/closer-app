import 'dart:convert';
import 'dart:io';

import 'package:closer_app/core/data/firebase/send_queue.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late Directory tmp;
  late File image;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    tmp = await Directory.systemTemp.createTemp('send_queue_test');
    image = await File('${tmp.path}/render.png').writeAsBytes([1, 2, 3]);
  });

  tearDown(() => tmp.delete(recursive: true));

  Future<SendQueue> newQueue() async => SendQueue(prefs: await SharedPreferences.getInstance(), dir: () async => tmp);

  SendRequest note(String text) => SendRequest(
    type: ItemType.note,
    imagePath: image.path,
    text: text,
    noteStyle: const NoteStyle(bg: 'pink', font: 'rounded'),
    secret: true,
  );

  test('keeps sends in order with their own image copy', () async {
    final q = await newQueue();
    await q.add(itemId: 'a', pairId: 'p', uid: 'me', request: note('one'));
    await q.add(itemId: 'b', pairId: 'p', uid: 'me', request: note('two'));
    await image.delete(); // the screen's temp render can disappear

    final items = await q.items();
    expect(items.map((e) => e.itemId), ['a', 'b']);
    expect(File(items.first.file!).existsSync(), isTrue);
    expect(items.first.request!.imagePath, items.first.file);
  });

  test('survives an app restart with every field intact', () async {
    await (await newQueue()).add(itemId: 'a', pairId: 'p', uid: 'me', request: note('hello'));

    final e = (await (await newQueue()).items()).single;
    expect(e.kind, QueuedKind.item);
    expect(e.pairId, 'p');
    expect(e.uid, 'me');
    expect(e.request!.type, ItemType.note);
    expect(e.request!.text, 'hello');
    expect(e.request!.noteStyle?.bg, 'pink');
    expect(e.request!.secret, isTrue);
    expect(e.request!.saveToMemories, isTrue);
  });

  test('loads entries saved before chat and taps were queued as items', () async {
    final copy = await image.copy('${tmp.path}/old.png');
    SharedPreferences.setMockInitialValues({
      'send_queue_v1': [
        jsonEncode({
          'itemId': 'old',
          'pairId': 'p',
          'uid': 'me',
          'file': copy.path,
          'queuedAt': 0,
          'type': 'photo',
          'caption': 'hi',
          'saveToMemories': true,
          'secret': false,
        }),
      ],
    });
    final e = (await (await newQueue()).items()).single;
    expect(e.kind, QueuedKind.item);
    expect(e.request!.type, ItemType.photo);
    expect(e.request!.caption, 'hi');
  });

  test('queues a chat voice message with its own audio copy', () async {
    final audio = await File('${tmp.path}/rec.m4a').writeAsBytes([9, 9]);
    await (await newQueue()).addChat(
      messageId: 'm1',
      pairId: 'p',
      uid: 'me',
      draft: ChatDraft(
        type: MessageType.voice,
        localPath: audio.path,
        durationMs: 4200,
        replyTo: const ReplyRef(id: 'r', senderId: 'them', preview: 'hey'),
        ttl: ChatTtl.week,
      ),
    );
    await audio.delete();

    final e = (await (await newQueue()).items()).single;
    final d = e.chatDraft;
    expect(e.kind, QueuedKind.chat);
    expect(e.itemId, 'm1');
    expect(e.file, endsWith('m1.m4a'));
    expect(File(e.file!).existsSync(), isTrue);
    expect(d.type, MessageType.voice);
    expect(d.localPath, e.file);
    expect(d.durationMs, 4200);
    expect(d.replyTo?.preview, 'hey');
    expect(d.ttl, ChatTtl.week);
    expect(d.isImage, isFalse);
  });

  test('queues a tap without a file', () async {
    await (await newQueue()).addTap(tapId: 't1', pairId: 'p', uid: 'me', tapKind: 'love');
    final e = (await (await newQueue()).items()).single;
    expect(e.kind, QueuedKind.tap);
    expect(e.tapKind, 'love');
    expect(e.file, isNull);
  });

  test('counts every kind for the signed-in user and updates on change', () async {
    final q = await newQueue();
    await q.add(itemId: 'a', pairId: 'p', uid: 'me', request: note('x'));
    await q.addTap(tapId: 't', pairId: 'p', uid: 'me', tapKind: 'heart');
    await q.add(itemId: 'b', pairId: 'p', uid: 'someone-else', request: note('y'));

    final counts = <int>[];
    final sub = q.watchCount('me').listen(counts.add);
    await pumpEventQueue();
    await q.remove('a');
    await pumpEventQueue();
    await sub.cancel();

    expect(counts, [2, 1]);
    expect(await q.watchCount(null).first, 0);
  });

  test('remove deletes the file copy, and works for taps without one', () async {
    final q = await newQueue();
    final e = await q.add(itemId: 'a', pairId: 'p', uid: 'me', request: note('x'));
    await q.addTap(tapId: 't', pairId: 'p', uid: 'me', tapKind: 'heart');
    await q.remove('a');
    await q.remove('t');
    expect(await q.items(), isEmpty);
    expect(File(e.file!).existsSync(), isFalse);
  });

  test('fail drops the send and remembers why, per user', () async {
    final q = await newQueue();
    final note1 = await q.add(itemId: 'a', pairId: 'p', uid: 'me', request: note('x'));
    final tap = await q.addTap(tapId: 't', pairId: 'p', uid: 'me', tapKind: 'heart');
    final theirs = await q.addTap(tapId: 'o', pairId: 'p', uid: 'someone-else', tapKind: 'love');

    await q.fail(note1, 'You’ve used today’s free sends.');
    await q.fail(tap, 'You’re not connected to anyone yet.');
    await q.fail(theirs, 'Nope.');

    expect(await q.items(), isEmpty);
    expect(File(note1.file!).existsSync(), isFalse);
    final mine = await q.watchFailed('me').first;
    expect(mine.map((f) => f.what), ['note', 'heart tap']);
    expect(mine.first.reason, 'You’ve used today’s free sends.');
    expect((await q.watchFailed('someone-else').first).single.what, 'tap');
    expect(await q.watchFailed(null).first, isEmpty);
  });

  test('dismissing clears only that user, survives restart, and updates live', () async {
    final q = await newQueue();
    await q.fail(await q.addTap(tapId: 't', pairId: 'p', uid: 'me', tapKind: 'heart'), 'x');
    await q.fail(await q.addTap(tapId: 'o', pairId: 'p', uid: 'other', tapKind: 'heart'), 'y');

    final seen = <int>[];
    final sub = q.watchFailed('me').listen((l) => seen.add(l.length));
    await pumpEventQueue();
    await q.dismissFailed('me');
    await pumpEventQueue();
    await sub.cancel();

    expect(seen, [1, 0]);
    final again = await newQueue();
    expect(await again.watchFailed('me').first, isEmpty);
    expect((await again.watchFailed('other').first).length, 1);
  });

  test('names each kind for the user', () async {
    final q = await newQueue();
    final audio = await File('${tmp.path}/v.m4a').writeAsBytes([1]);
    expect((await q.add(itemId: 'a', pairId: 'p', uid: 'me', request: note('x'))).what, 'note');
    expect(
      (await q.addChat(
        messageId: 'v',
        pairId: 'p',
        uid: 'me',
        draft: ChatDraft(type: MessageType.voice, localPath: audio.path),
      )).what,
      'voice message',
    );
    expect(
      (await q.addChat(
        messageId: 's',
        pairId: 'p',
        uid: 'me',
        draft: ChatDraft(type: MessageType.snap, localPath: image.path, viewLimit: 1),
      )).what,
      'snap',
    );
    expect((await q.addTap(tapId: 't', pairId: 'p', uid: 'me', tapKind: 'heart')).what, 'heart tap');
  });

  test('skips an unreadable saved entry instead of failing', () async {
    SharedPreferences.setMockInitialValues({
      'send_queue_v1': ['not json'],
    });
    expect(await (await newQueue()).items(), isEmpty);
  });
}
