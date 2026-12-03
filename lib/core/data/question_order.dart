/// Which question of a pack a pair gets on its n-th day with that pack.
///
/// Mirrors functions/src/questionOrder.ts so the local backend behaves like
/// the server: cycle 0 (the first year) walks the pack in its written order;
/// every later cycle is a shuffle seeded by pair, pack and cycle, with no
/// repeats inside a cycle and never the previous cycle's last question first.
library;

/// 32-bit string hash (same as the server's).
int hashString(String s) {
  var h = 0;
  for (final c in s.codeUnits) {
    h = (h * 31 + c) & 0xffffffff;
  }
  return h;
}

int _imul(int a, int b) => (a * b) & 0xffffffff;

/// mulberry32: small seeded PRNG returning doubles in [0, 1).
double Function() _mulberry32(int seed) {
  var a = seed & 0xffffffff;
  return () {
    a = (a + 0x6d2b79f5) & 0xffffffff;
    var t = a;
    t = _imul(t ^ (t >> 15), t | 1);
    t ^= (t + _imul(t ^ (t >> 7), t | 61)) & 0xffffffff;
    return ((t ^ (t >> 14)) & 0xffffffff) / 4294967296;
  };
}

/// The order of question indexes for one cycle through a pack of [len].
List<int> cycleOrder(String pairId, String packId, int cycle, int len) {
  final order = List<int>.generate(len, (i) => i);
  if (cycle <= 0 || len < 2) return order;
  final rand = _mulberry32(hashString('$pairId:$packId:$cycle'));
  for (var i = len - 1; i > 0; i--) {
    final j = (rand() * (i + 1)).floor();
    final tmp = order[i];
    order[i] = order[j];
    order[j] = tmp;
  }
  final prevLast = cycleOrder(pairId, packId, cycle - 1, len)[len - 1];
  if (order[0] == prevLast) {
    order[0] = order[1];
    order[1] = prevLast;
  }
  return order;
}

/// Index into the pack's questions for the pair's [cursor]-th day (0-based).
int questionIndex(String pairId, String packId, int cursor, int len) {
  if (len <= 0) return 0;
  final c = cursor < 0 ? 0 : cursor;
  return cycleOrder(pairId, packId, c ~/ len, len)[c % len];
}
