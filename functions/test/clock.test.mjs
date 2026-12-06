// Day boundaries in a timezone. Pure: no emulator needed.
// Run after `npm --prefix functions run build`:
//   node --test functions/test/clock.test.mjs
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {test} from "node:test";

const {nextLocalMidnight} = createRequire(import.meta.url)("../lib/common.js");

test("the next local midnight on a daylight-saving change day", () => {
  // 00:30 BST on Sunday Oct 25 2026; clocks go back at 02:00, so the next
  // midnight is 00:00 GMT on the 26th, 24 h 30 min later.
  const at = nextLocalMidnight(new Date("2026-10-24T23:30:00Z"), "Europe/London");
  assert.equal(at.toISOString(), "2026-10-26T00:00:00.000Z");
});

test("the next local midnight on an ordinary day", () => {
  const at = nextLocalMidnight(new Date("2026-12-06T10:00:00Z"), "Asia/Dhaka");
  assert.equal(at.toISOString(), "2026-12-06T18:00:00.000Z");
});
