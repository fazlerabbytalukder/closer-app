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

const {quietHoursEnd} = createRequire(import.meta.url)("../lib/common.js");
const {settle, initialStreak, INITIAL_PLANT} = createRequire(import.meta.url)("../lib/streaks.js");

test("quiet hours end: the first quarter hour outside them", () => {
  const prefs = {quietHours: {start: 22, end: 7}};
  // 23:10 UTC: quiet until 07:00.
  const end = quietHoursEnd(prefs, "UTC", new Date("2026-12-06T23:10:00Z"));
  assert.equal(end.toISOString(), "2026-12-07T07:00:00.000Z");
  // Not in quiet hours: now.
  const now = new Date("2026-12-06T12:05:00Z");
  assert.equal(quietHoursEnd(prefs, "UTC", now).getTime(), now.getTime());
});

test("a missed last day of the month uses that month's freeze, not the next one's", () => {
  // Nov 29 both active; Nov 30 missed with November's freeze already spent.
  const streak = {
    ...initialStreak("2026-11-29", false),
    count: 10, lastBothActiveDate: "2026-11-29", checkedThrough: "2026-11-29", freezesLeft: 0, freezesMonth: "2026-11",
  };
  const s = settle(streak, INITIAL_PLANT, "2026-12-01", false);
  assert.equal(s.broke, true, "no freeze left in November: it ends");
  assert.equal(s.streak.freezesLeft, 1, "December's freeze is untouched");
  assert.equal(s.streak.freezesMonth, "2026-12");
  assert.deepEqual(s.streak.notice, {kind: "broken", days: 0, sentTo: []});
});

test("a freeze left in the month covers its last day, and December still gets its own", () => {
  const streak = {
    ...initialStreak("2026-11-29", false),
    count: 10, lastBothActiveDate: "2026-11-29", checkedThrough: "2026-11-29", freezesLeft: 1, freezesMonth: "2026-11",
  };
  const s = settle(streak, INITIAL_PLANT, "2026-12-01", false);
  assert.equal(s.broke, false);
  assert.equal(s.frozeDays, 1);
  assert.equal(s.streak.freezesLeft, 1, "a fresh one for December");
  assert.deepEqual(s.streak.notice, {kind: "frozen", days: 1, sentTo: []});
});

const {quietSince, IN_CALL_MS} = createRequire(import.meta.url)("../lib/calls.js");

test("a call whose phones both went quiet ends at the last sign of life", () => {
  const answered = Date.parse("2026-12-06T10:00:00Z");
  const now = Date.parse("2026-12-06T10:30:00Z");
  // Last "on the call" from either phone at 10:12 (lasting 3 minutes).
  const marks = [Date.parse("2026-12-06T10:10:00Z") + IN_CALL_MS, Date.parse("2026-12-06T10:12:00Z") + IN_CALL_MS];
  assert.equal(new Date(quietSince(answered, marks, now)).toISOString(), "2026-12-06T10:12:00.000Z");
  // One phone still on it: not over.
  assert.equal(quietSince(answered, [...marks, now + 60_000], now), null);
  // Only marks from an earlier call (older apps): unknown.
  assert.equal(quietSince(answered, [answered - 1], now), null);
});

test("an all-day event reminded at a picked time: that once, never 'It's time!' at midnight", () => {
  const {planTimedReminder} = createRequire(import.meta.url)("../lib/streaks.js");
  // Dec 8 (all day, from Dhaka: 18:00 UTC the day before), reminded at 20:00 the evening before.
  const day = new Date("2026-12-07T18:00:00Z");
  const at = new Date("2026-12-07T14:00:00Z");
  const now = new Date("2026-12-07T14:00:10Z");
  const once = planTimedReminder(day, at, 240, false, now, true);
  assert.equal(once.isMoment, false);
  assert.equal(once.next, null, "nothing at midnight");
  const yearly = planTimedReminder(day, at, 240, true, now, true, "Asia/Dhaka");
  assert.equal(yearly.next.toISOString(), "2027-12-07T14:00:00.000Z", "same time next year");
});

test("a yearly 29 February: the 28th in other years, back on the 29th in leap years", () => {
  const {nextOccurrence, planTimedReminder} = createRequire(import.meta.url)("../lib/streaks.js");
  assert.equal(nextOccurrence("2024-02-29", true, "2027-01-10"), "2027-02-28");
  assert.equal(nextOccurrence("2024-02-29", true, "2027-03-01"), "2028-02-29");
  const first = new Date("2024-02-29T18:00:00Z");
  const r = planTimedReminder(first, new Date("2027-02-28T18:00:00Z"), 0, true, new Date("2027-02-28T18:00:05Z"));
  assert.equal(r.occurrence.toISOString(), "2027-02-28T18:00:00.000Z");
  assert.equal(r.next.toISOString(), "2028-02-29T18:00:00.000Z");
});

test("yearly reminders keep the creator's calendar day and clock (east of UTC, DST)", () => {
  const {planTimedReminder, nextOccurrence} = createRequire(import.meta.url)("../lib/streaks.js");
  // 1 March all day in Dhaka (18:00 UTC on 28 Feb), reminded at 20:00 the evening before.
  const day = new Date("2027-02-28T18:00:00Z");
  const at = new Date("2027-02-28T14:00:00Z");
  const y = planTimedReminder(day, at, 240, true, new Date("2027-02-28T14:00:05Z"), true, "Asia/Dhaka");
  // 2028 is a leap year: still the evening of 29 Feb, before 1 March.
  assert.equal(y.next.toISOString(), "2028-02-29T14:00:00.000Z");
  // A week before 2 April 19:00 in London rings at 19:00 London time next year too.
  const ev = new Date("2027-04-02T18:00:00Z"); // 19:00 BST
  const l = planTimedReminder(ev, ev, 10080, true, new Date("2027-04-02T18:00:05Z"), false, "Europe/London");
  assert.equal(l.next.toISOString(), "2028-03-26T18:00:00.000Z", "26 Mar 2028 is BST: 19:00 local");
  // A first date more than a year away: that one, not this year's.
  assert.equal(nextOccurrence("2028-05-01", true, "2026-12-08"), "2028-05-01");
});
