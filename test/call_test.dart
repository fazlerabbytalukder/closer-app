import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/calls.dart';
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
  test('call lengths read in words', () {
    expect(callLength(0), '0 sec');
    expect(callLength(42 * 1000), '42 sec');
    expect(callLength((12 * 60 + 5) * 1000), '12 min 5 sec');
    expect(callLength(12 * 60 * 1000), '12 min');
    expect(callLength((3600 + 2 * 60 + 10) * 1000), '1 hr 2 min');
    expect(callLength(2 * 3600 * 1000), '2 hr');
  });

  test('only a missed call is worth a notice', () {
    expect(_callLine('missed').noticeText, 'Missed call');
    expect(_callLine('ended', ms: 5000).preview, 'Call');
    expect(_callLine('declined').preview, 'Missed call');
    expect(_callLine('missed').isMissedCall, isTrue);
    expect(_callLine('ended', ms: 5000).isMissedCall, isFalse);
  });

  test('picked up but never connected: not a missed call', () {
    final m = ChatMessage.fromJson('m', {..._callLine('missed').toJson(), 'answered': true});
    expect(m.callAnswered, isTrue);
    expect(m.isMissedCall, isFalse);
    expect(m.isQuietCall, isTrue);
    expect(m.preview, 'Call');
    expect(m.noticeText, isNot('Missed call'));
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

  test('a weak connection shows only after two bad reports in a row', () {
    final audio = CallAudio();
    const good = QualityType.qualityGood;
    const bad = QualityType.qualityBad;
    audio.onQuality(2, bad, good);
    expect(audio.weak.value, isNull);
    audio.onQuality(2, bad, good);
    expect(audio.weak.value, WeakLink.partner);
    audio
      ..onQuality(0, bad, bad)
      ..onQuality(0, QualityType.qualityVbad, good);
    expect(audio.weak.value, WeakLink.you);
    // A bad downlink alone (no sound coming: a quiet or muted partner) isn't.
    audio
      ..onQuality(0, good, bad)
      ..onQuality(2, good, bad)
      ..onQuality(0, good, bad)
      ..onQuality(2, good, bad);
    expect(audio.weak.value, isNull);
    audio
      ..onQuality(0, good, good)
      ..onQuality(2, good, good);
    expect(audio.weak.value, isNull);
    // Unknown (no data yet) isn't bad.
    audio
      ..onQuality(2, QualityType.qualityUnknown, QualityType.qualityUnknown)
      ..onQuality(2, QualityType.qualityUnknown, QualityType.qualityUnknown);
    expect(audio.weak.value, isNull);
  });

  test("Agora's audio routes map to what the Speaker button shows", () {
    expect(AudioOutput.fromRouting(1), AudioOutput.phone);
    expect(AudioOutput.fromRouting(-1), AudioOutput.phone);
    expect(AudioOutput.fromRouting(3), AudioOutput.speaker);
    expect(AudioOutput.fromRouting(4), AudioOutput.speaker);
    expect(AudioOutput.fromRouting(0), AudioOutput.headphones);
    expect(AudioOutput.fromRouting(2), AudioOutput.headphones);
    expect(AudioOutput.fromRouting(5), AudioOutput.bluetooth);
    expect(AudioOutput.fromRouting(10), AudioOutput.bluetooth);
    expect(AudioOutput.speaker.route, 3);
    expect(AudioOutput.bluetooth.route, 5);
  });

  test('the loudspeaker plays louder; ear and headsets stay normal', () {
    expect(AudioOutput.speaker.playbackVolume, greaterThan(100));
    expect(AudioOutput.speaker.playbackVolume, lessThanOrEqualTo(400));
    expect(AudioOutput.phone.playbackVolume, 100);
    expect(AudioOutput.headphones.playbackVolume, 100);
    expect(AudioOutput.bluetooth.playbackVolume, 100);
  });
}
