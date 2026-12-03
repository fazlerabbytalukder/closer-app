// Question packs and the daily rotation. Pure: no emulator needed.
// Run after `npm --prefix functions run build`:
//   node --test functions/test/question_packs.test.mjs
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {describe, test} from "node:test";

const require = createRequire(import.meta.url);
const {QUESTION_PACKS, QUESTIONS_PER_YEAR} = require("../lib/content/questions.js");
const {questionIndex, cycleOrder} = require("../lib/questionOrder.js");

const norm = (t) => t.toLowerCase().replace(/[^a-z0-9 ]/g, "").replace(/\s+/g, " ").trim();

describe("question packs", () => {
  for (const pack of Object.values(QUESTION_PACKS)) {
    test(`${pack.id} holds a full year of questions`, () => {
      assert.equal(pack.questions.length, QUESTIONS_PER_YEAR);
      for (const q of pack.questions) {
        assert.match(q.id, /^[a-z]{2}_\d{3}$/);
        assert.ok(q.text.trim().length > 8, `too short: ${q.id}`);
        assert.ok(/[?.]$/.test(q.text.trim()), `no ending punctuation: ${q.id}`);
        assert.ok(typeof q.theme === "string" && q.theme.trim().length > 0, `no theme: ${q.id}`);
      }
    });
  }

  test("every id is unique", () => {
    const ids = Object.values(QUESTION_PACKS).flatMap((p) => p.questions.map((q) => q.id));
    assert.equal(new Set(ids).size, ids.length);
  });

  test("no question text repeats, in or across packs", () => {
    const seen = new Map();
    for (const p of Object.values(QUESTION_PACKS)) {
      for (const q of p.questions) {
        const k = norm(q.text);
        assert.ok(!seen.has(k), `"${q.text}" is both ${seen.get(k)} and ${q.id}`);
        seen.set(k, q.id);
      }
    }
  });

  test("ids keep their pack prefix and order", () => {
    for (const p of Object.values(QUESTION_PACKS)) {
      const prefix = p.questions[0].id.slice(0, 2);
      p.questions.forEach((q, i) => assert.equal(q.id, `${prefix}_${String(i + 1).padStart(3, "0")}`));
    }
  });
});

describe("daily rotation", () => {
  const len = QUESTIONS_PER_YEAR;

  test("the first year walks the pack in order", () => {
    for (let day = 0; day < len; day++) assert.equal(questionIndex("pair1", "everyday", day, len), day);
  });

  test("each later year uses every question exactly once", () => {
    for (const cycle of [1, 2, 3, 7]) {
      const order = cycleOrder("pair1", "deep", cycle, len);
      assert.equal(new Set(order).size, len);
      assert.ok(order.every((i) => i >= 0 && i < len));
    }
  });

  test("later years are shuffled, and differ per year and per pair", () => {
    const y2 = cycleOrder("pair1", "everyday", 1, len);
    const y3 = cycleOrder("pair1", "everyday", 2, len);
    const other = cycleOrder("pair2", "everyday", 1, len);
    const inPlace = (o) => o.filter((v, i) => v === i).length;
    assert.ok(inPlace(y2) < 20, "year 2 is barely shuffled");
    assert.notDeepEqual(y2, y3);
    assert.notDeepEqual(y2, other);
  });

  test("the same pair, pack and day always gets the same question", () => {
    assert.equal(questionIndex("pair1", "spicy", 900, len), questionIndex("pair1", "spicy", 900, len));
  });

  test("a new year never opens with the question the last one ended on", () => {
    for (const pair of ["a", "b", "c", "pairXyz", "p-42"]) {
      for (let cycle = 1; cycle < 6; cycle++) {
        const lastDay = cycle * len - 1;
        assert.notEqual(questionIndex(pair, "everyday", lastDay, len), questionIndex(pair, "everyday", lastDay + 1, len));
      }
    }
  });

  test("known values (kept in step with the Dart mirror)", () => {
    assert.equal(questionIndex("pairA", "everyday", 365, len), 18);
    assert.equal(questionIndex("pairA", "everyday", 366, len), 346);
    assert.equal(questionIndex("pairA", "everyday", 800, len), 181);
    assert.equal(questionIndex("pairXyz", "spicy", 1200, len), 266);
  });
});
