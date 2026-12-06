import 'package:closer_app/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('seen "after viewing" messages hidden for one member read back', () {
    final s = ChatState.fromJson(const {
      'hidden': ['a', 'b', 3],
    });
    expect(s.hidden, {'a', 'b'});
    expect(ChatState.fromJson(s.toJson()).hidden, {'a', 'b'});
  });

  test('no list means nothing hidden, and none is written', () {
    const s = ChatState();
    expect(ChatState.fromJson(const {}).hidden, isEmpty);
    expect(s.toJson().containsKey('hidden'), isFalse);
  });
}
