import 'dart:io';

import 'package:closer_app/core/data/firebase/send_queue.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('a failed chat send is kept, shown with its reason, and retried on request', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final dir = await Directory.systemTemp.createTemp('queue_test');
    addTearDown(() => dir.delete(recursive: true));
    final photo = File('${dir.path}/p.jpg')..writeAsBytesSync([1, 2, 3]);
    final queue = SendQueue(prefs: prefs, dir: () async => dir);

    await queue.addChat(
      messageId: 'm1',
      pairId: 'p',
      uid: 'u',
      draft: ChatDraft(type: MessageType.photo, localPath: photo.path),
    );
    await queue.markFailed('m1', 'Upload failed (unauthorized)');

    final chats = await queue.watchChat('u', 'p').first;
    expect(chats.single.error, 'Upload failed (unauthorized)');
    expect(await queue.watchCount('u').first, 0, reason: 'failed sends wait for the user, not a connection');
    expect(File((await queue.items()).single.file!).existsSync(), isTrue, reason: 'the file is kept for a retry');

    // Survives a restart (a new queue reading the same storage).
    final again = SendQueue(prefs: prefs, dir: () async => dir);
    expect((await again.watchChat('u', 'p').first).single.error, isNotNull);

    await again.clearFailed('m1');
    expect((await again.watchChat('u', 'p').first).single.error, isNull);
    expect(await again.watchCount('u').first, 1);
  });
}
