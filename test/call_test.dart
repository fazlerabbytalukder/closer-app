import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:flutter_test/flutter_test.dart';

ChatMessage _callLine(String status, {int ms = 0}) => ChatMessage(
  id: 'c',
  senderId: 'caller',
  createdAt: DateTime(2026),
  type: MessageType.event,
  event: ChatEvent.call,
  text: status,
  durationMs: ms,
);

void main() {
  test('call lengths read like a clock', () {
    expect(callLength(0), '0:00');
    expect(callLength(42 * 1000), '0:42');
    expect(callLength((12 * 60 + 5) * 1000), '12:05');
    expect(callLength((3600 + 2 * 60 + 10) * 1000), '1:02:10');
  });

  test('only a missed call is worth a notice', () {
    expect(_callLine('missed').noticeText, '📞 Missed call');
    expect(_callLine('ended', ms: 5000).preview, '📞 Call');
    expect(_callLine('declined').preview, '📞 Missed call');
  });

  test('only a missed call counts as unread', () {
    expect(_callLine('missed').isQuietCall, isFalse);
    expect(_callLine('ended', ms: 5000).isQuietCall, isTrue);
    expect(_callLine('declined').isQuietCall, isTrue);
  });

  test('call status parsing', () {
    expect(CallStatus.parse('ringing').isOver, isFalse);
    expect(CallStatus.parse('accepted').isOver, isFalse);
    expect(CallStatus.parse('declined').isOver, isTrue);
    expect(CallStatus.parse('junk'), CallStatus.ended);
  });

  test("a call knows when the partner's phone started ringing", () {
    expect(Call.fromJson('c', const {'status': 'ringing'}).ringingAt, isNull);
    final rang = Call.fromJson('c', const {'status': 'ringing', 'ringingAt': 1767225600000});
    expect(rang.ringingAt, isNotNull);
  });

  test('join info from the server', () {
    final j = CallJoin.fromJson(const {'callId': 'abc', 'appId': 'app', 'token': 't', 'uid': 2, 'ringMs': 45000});
    expect(j.callId, 'abc');
    expect(j.uid, 2);
    expect(j.ringMs, 45000);
  });
}
