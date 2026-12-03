import 'dart:io';

import 'package:closer_app/core/services/push_types.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every push `type` the server sends: the string literals on lines that set
/// a type (`type: "…"`, ternaries included) or name a tag constant.
Set<String> _serverTypes() {
  final found = <String>{};
  final literal = RegExp('"([a-z_]+)"');
  for (final f in Directory('functions/src').listSync(recursive: true).whereType<File>()) {
    if (!f.path.endsWith('.ts')) continue;
    for (final line in f.readAsLinesSync()) {
      if (!line.contains('type:') && !line.contains('_TAG')) continue;
      found.addAll(literal.allMatches(line).map((m) => m.group(1)!));
    }
  }
  return found;
}

void main() {
  test('every push type the app relies on is still sent by the server', () {
    final server = _serverTypes();
    // The scan found the server code at all.
    expect(server, contains('chat'));
    final missing = PushTypes.all.where((t) => !server.contains(t)).toList();
    expect(missing, isEmpty, reason: 'renamed or removed in functions/src: $missing');
  });

  test('the app shows no notification under a made-up tag', () {
    // Tags passed to NotificationService.show must come from PushTypes, so
    // a typo can't sneak back in (a plain string literal would).
    final src = File('lib/core/services/live_sync.dart').readAsStringSync();
    expect(RegExp(r"tag:\s*'").hasMatch(src), isFalse);
  });
}
