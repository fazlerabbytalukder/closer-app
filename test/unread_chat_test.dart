import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('nothing is new until it is known what was read', () async {
    final now = DateTime.now();
    final states = StreamController<Map<String, ChatState>>();
    addTearDown(states.close);
    ChatMessage message(String id, int minutesAgo) => ChatMessage(
      id: id,
      senderId: 'them',
      text: id,
      createdAt: now.subtract(Duration(minutes: minutesAgo)),
      ttl: ChatTtl.never,
    );
    final container = ProviderContainer(
      overrides: [
        authUidProvider.overrideWith((_) => Stream.value('me')),
        messagesProvider.overrideWith((_) => Stream.value([message('a', 30), message('b', 20), message('c', 5)])),
        chatStateProvider.overrideWith((_) => states.stream),
      ],
    );
    addTearDown(container.dispose);
    final sub = container.listen(unreadChatProvider, (_, _) {});
    Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 100));
    await settle();
    expect(container.read(messagesProvider).value, hasLength(3));
    expect(sub.read(), 0);

    states.add({'me': ChatState(readAt: now.subtract(const Duration(minutes: 10)))});
    await settle();
    expect(sub.read(), 1);

    // Never opened the chat: all of them are new.
    states.add(const {});
    await settle();
    expect(sub.read(), 3);
  });
}
