// Which member's Plus the pair gets. Pure: no emulator needed.
// Run after `npm --prefix functions run build`:
//   node --test functions/test/premium.test.mjs
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {test} from "node:test";

const require = createRequire(import.meta.url);
const {computePairPremium} = require("../lib/premium.js");
const {Timestamp} = require("firebase-admin/firestore");

const snap = (plus) => ({data: () => (plus ? {plus} : undefined)});
const inDays = (d) => Timestamp.fromMillis(Date.now() + d * 86_400_000);

test("the pair gets the Plus that lasts longest", () => {
  const {premium} = computePairPremium(["a", "b"], [snap({active: true, expiresAt: inDays(3)}), snap({active: true, expiresAt: inDays(300)})]);
  assert.equal(premium.ownerUid, "b");
});

test("Plus without an end date beats one that ends", () => {
  const {premium} = computePairPremium(["a", "b"], [snap({active: true, expiresAt: inDays(30)}), snap({active: true, expiresAt: null})]);
  assert.equal(premium.ownerUid, "b");
  assert.equal(premium.expiresAt, null);
});

test("an expired Plus doesn't count", () => {
  const {premium} = computePairPremium(["a", "b"], [snap({active: true, expiresAt: inDays(-1)}), snap(null)]);
  assert.equal(premium.active, false);
});
