import 'package:closer_app/core/data/local/local_backend.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final backend = LocalBackend(dbFileName: 'chat_media_offline_test.json');

  tearDown(() => ChatMediaCache.setOnline(online: true));

  test('offline: nothing spins, a download button waits instead', () {
    ChatMediaCache.setOnline(online: false);
    const ref = 'pairs/p/media/u/offline1.jpg';
    ChatMediaCache.ensure(backend, ref, photo: true);
    expect(ChatMediaCache.isLoading(ref), isFalse);
    expect(ChatMediaCache.isReady(ref), isFalse);
    expect(ChatMediaCache.waiting(ref), isTrue);
  });

  test('back online: what was waiting downloads by itself', () async {
    ChatMediaCache.setOnline(online: false);
    // The local backend hands back the path itself: "downloaded" at once.
    const ref = 'pairs/p/media/u/offline2.jpg';
    ChatMediaCache.ensure(backend, ref, photo: true);
    expect(ChatMediaCache.isReady(ref), isFalse);

    ChatMediaCache.setOnline(online: true);
    await pumpEventQueue();
    expect(ChatMediaCache.isReady(ref), isTrue);
    expect(ChatMediaCache.waiting(ref), isFalse);
  });

  test('online and not tried yet: a ring, not a download button', () {
    expect(ChatMediaCache.waiting('pairs/p/media/u/never-asked.jpg'), isFalse);
  });
}
