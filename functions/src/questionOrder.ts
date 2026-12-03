/**
 * Which question of a pack a pair gets on its n-th day with that pack.
 *
 * Cycle 0 (the first year) walks the pack in its written order, so the
 * monthly themes play out as planned. Every later cycle is a shuffle seeded
 * by pair, pack and cycle: no question repeats within a cycle, each pair and
 * each year gets its own order, and a cycle never opens with the question
 * the previous one ended on.
 *
 * Mirrored in lib/core/data/question_order.dart for the local backend.
 */

/** 32-bit string hash (same as the Dart side). */
export function hashString(s: string): number {
  let h = 0;
  for (let i = 0; i < s.length; i++) h = (Math.imul(h, 31) + s.charCodeAt(i)) >>> 0;
  return h;
}

/** mulberry32: small seeded PRNG returning floats in [0, 1). */
function mulberry32(seed: number): () => number {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

/** The order of question indexes for one cycle through a pack of [len]. */
export function cycleOrder(pairId: string, packId: string, cycle: number, len: number): number[] {
  const order = Array.from({length: len}, (_, i) => i);
  if (cycle <= 0 || len < 2) return order;
  const rand = mulberry32(hashString(`${pairId}:${packId}:${cycle}`));
  for (let i = len - 1; i > 0; i--) {
    const j = Math.floor(rand() * (i + 1));
    [order[i], order[j]] = [order[j], order[i]];
  }
  const prevLast = lastOfCycle(pairId, packId, cycle - 1, len);
  if (order[0] === prevLast) [order[0], order[1]] = [order[1], order[0]];
  return order;
}

function lastOfCycle(pairId: string, packId: string, cycle: number, len: number): number {
  // The boundary swap only touches the first two slots, so for len > 2 the
  // last slot of a cycle is fixed by its shuffle alone.
  return cycleOrder(pairId, packId, cycle, len)[len - 1];
}

/** Index into the pack's questions for the pair's [cursor]-th day (0-based). */
export function questionIndex(pairId: string, packId: string, cursor: number, len: number): number {
  if (len <= 0) return 0;
  const c = Math.max(0, Math.floor(cursor));
  return cycleOrder(pairId, packId, Math.floor(c / len), len)[c % len];
}
