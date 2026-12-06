import 'dart:io';

import 'package:closer_app/core/data/content.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

/// Emoji from Unicode 13 and later: older Android phones show an empty box.
final _newer = RegExp(r'[\u{1F972}\u{1F979}\u{1FA70}-\u{1FAFF}]', unicode: true);

void main() {
  test('the reaction and mood pickers use only emoji older phones can draw', () {
    for (final e in [...reactionEmojis, for (final m in moodOptions) m.$1]) {
      expect(_newer.hasMatch(e), isFalse, reason: e);
    }
  });

  test('saved reactions and moods with newer emoji show a look-alike', () {
    expect(drawableEmoji('🥹'), '🥺');
    expect(drawableEmoji('Aww 🫠🫶'), 'Aww 😩🤗');
    expect(drawableEmoji('❤️'), '❤️');
    expect(Mood.fromJson(const {'emoji': '🫠', 'label': 'Tired'}).emoji, '😩');
  });

  test('what people type shows a look-alike too (chat, status, notes)', () {
    final m = ChatMessage.fromJson('m', const {'senderId': 'a', 'type': 'text', 'text': 'lol 🫠 ok 🫶🏽 🩷'});
    expect(m.text, 'lol 😩 ok 🤗🏽 💗');
    expect(StatusText.fromJson(const {'text': 'chilling 🫖'}).text, 'chilling 🍵');
    expect(drawableEmoji('Plain text, Bangla আমি, 😀👍🏻❤️‍🔥'), 'Plain text, Bangla আমি, 😀👍🏻❤️‍🔥');
  });

  test('no screen of the app itself uses an emoji older phones draw as a box', () {
    final bad = <String>[];
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart')) continue;
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        // The swap table itself lists them.
        if (line.trimLeft().startsWith('0x')) continue;
        if (drawableEmoji(line) != line) bad.add('${f.path}:${i + 1}: ${line.trim()}');
      }
    }
    expect(bad, isEmpty);
  });

  group('on this phone', () {
    tearDown(() => setUndrawableEmoji(null));

    test('a phone that draws them all shows them as sent', () {
      setUndrawableEmoji({});
      expect(drawableEmoji('🫠🥹🩷'), '🫠🥹🩷');
    });

    test('only what the phone lacks is swapped', () {
      setUndrawableEmoji({0x1FAE0});
      expect(drawableEmoji('🫠🥹'), '😩🥹');
    });
  });

  test('the server swaps the same emoji the same way (functions/src/emoji.ts)', () {
    final ts = File('functions/src/emoji.ts').readAsStringSync();
    final server = {
      for (final m in RegExp('^  "([^"]+)": "([^"]+)",', multiLine: true).allMatches(ts)) m[1]!: m[2]!,
    };
    final app = {for (final e in newerEmojiSwaps.entries) String.fromCharCode(e.key): e.value};
    expect(server, app);
  });
}
