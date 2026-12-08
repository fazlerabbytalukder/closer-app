// Android notification tags: which pushes replace each other. Pure.
// Run after `npm --prefix functions run build`:
//   node --test functions/test/notification_tag.test.mjs
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {test} from "node:test";

const require = createRequire(import.meta.url);
const {notificationTag} = require("../lib/common.js");

test("two countdowns or to-dos the same day get their own tags", () => {
  assert.equal(notificationTag("countdown", {countdownId: "a", pairId: "p"}), "countdown:a");
  assert.notEqual(notificationTag("countdown", {countdownId: "a"}), notificationTag("countdown", {countdownId: "b"}));
  assert.equal(notificationTag("todo_due", {todoId: "t1"}), "todo_due:t1");
  assert.equal(notificationTag("reaction", {itemId: "i1"}), "reaction:i1");
});

test("kinds the app also shows itself keep the bare type", () => {
  assert.equal(notificationTag("letter_unlocked", {capsuleId: "c1"}), "letter_unlocked");
  assert.equal(notificationTag("game_turn", {gameId: "g"}), "game_turn");
  assert.equal(notificationTag("countdown"), "countdown");
});
