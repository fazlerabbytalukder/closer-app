import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

ChatMessage _event(ChatEvent e, {ReplyRef? about}) =>
    ChatMessage(id: 'm', senderId: 'p', createdAt: DateTime(2026), type: MessageType.event, event: e, replyTo: about);

void main() {
  const photo = ReplyRef(id: 'x', senderId: 'me', preview: '📷 Photo');
  const snap = ReplyRef(id: 'y', senderId: 'me', preview: ReplyRef.snap);

  test('screenshot notices say what was captured, like the push', () {
    expect(_event(ChatEvent.screenshot).noticeText, '📸 Took a screenshot of the chat');
    expect(_event(ChatEvent.screenshot, about: photo).noticeText, '📸 Took a screenshot of your photo');
    expect(_event(ChatEvent.screenshot, about: snap).noticeText, '📸 Took a screenshot of your snap');
  });

  test('recording notices say what was recorded', () {
    expect(_event(ChatEvent.recording).noticeText, '🔴 Recorded the chat screen');
    expect(_event(ChatEvent.recording, about: snap).noticeText, '🔴 Recorded the screen on your snap');
  });

  test('a snap has no ghost, not even in an old message', () {
    final snapMessage = ChatMessage(
      id: 'm',
      senderId: 'p',
      createdAt: DateTime(2026),
      type: MessageType.snap,
      durationMs: 4000,
    );
    expect(snapMessage.preview, '🎥 Snap');
    expect(snapMessage.noticeText, '🎥 Sent you a snap');
    final old = ReplyRef.fromJson(const {'id': 'y', 'senderId': 'me', 'preview': '👻 Snap'});
    expect(old.preview, '🎥 Snap');
    expect(_event(ChatEvent.screenshot, about: old).noticeText, '📸 Took a screenshot of your snap');
    // Something they typed stays as they typed it.
    expect(ReplyRef.fromJson(const {'preview': '👻 boo'}).preview, '👻 boo');
  });

  test('plain messages use their preview', () {
    final m = ChatMessage(id: 'm', senderId: 'p', createdAt: DateTime(2026), text: 'hi');
    expect(m.noticeText, 'hi');
  });
}
