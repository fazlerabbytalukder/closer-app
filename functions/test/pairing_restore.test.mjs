// Pairing again after an accidental unpair, and notifications held back by
// quiet hours. Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getFirestore, Timestamp} from "firebase-admin/firestore";

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";
const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/europe-west1`;

initializeApp({projectId: PROJECT});
const db = getFirestore();

async function signUp(name) {
  const res = await fetch(`${AUTH}/identitytoolkit.googleapis.com/v1/accounts:signUp?key=fake`, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify({email: `${name}-${Date.now()}@test.dev`, password: "secret123", returnSecureToken: true}),
  });
  const j = await res.json();
  return {uid: j.localId, token: j.idToken};
}

async function call(user, fn, data = {}) {
  const res = await fetch(`${FUNCTIONS}/${fn}`, {
    method: "POST",
    headers: {"Content-Type": "application/json", "Authorization": `Bearer ${user.token}`},
    body: JSON.stringify({data}),
  });
  const j = await res.json();
  if (j.error) throw Object.assign(new Error(j.error.message), {status: j.error.status});
  return j.result;
}

async function pairUp(a, b) {
  const {code} = await call(a, "createInvite");
  return (await call(b, "acceptInvite", {code})).pairId;
}

test("pairing again with the same person within 7 days brings everything back", async () => {
  const a = await signUp("ann");
  const b = await signUp("ben");
  await db.doc(`users/${a.uid}`).set({displayName: "Ann", timezone: "Europe/London"});
  await db.doc(`users/${b.uid}`).set({displayName: "Ben", timezone: "Europe/London"});
  const first = await pairUp(a, b);
  await db.doc(`pairs/${first}/timeline/t1`).set({title: "First date"});
  await db.doc(`pairs/${first}`).update({"streak.count": 12, "streak.lastBothActiveDate": "2020-01-01"});

  await call(a, "unpair");
  assert.equal((await db.doc(`pairs/${first}`).get()).get("status"), "unpaired");

  const again = await pairUp(b, a);
  assert.equal(again, first, "the same pair");
  const pair = await db.doc(`pairs/${first}`).get();
  assert.equal(pair.get("status"), "active");
  assert.equal(pair.get("deleteAfter"), undefined, "no longer scheduled for deletion");
  assert.equal(pair.get("streak.count"), 12, "the days apart don't break the streak");
  assert.equal((await db.doc(`pairs/${first}/timeline/t1`).get()).get("title"), "First date");
  assert.equal((await db.doc(`users/${a.uid}`).get()).get("pairId"), first);
  assert.equal((await db.doc(`users/${b.uid}`).get()).get("pairId"), first);
});

test("someone else, or after the 7 days: a new pair", async () => {
  const a = await signUp("cat");
  const b = await signUp("dan");
  await db.doc(`users/${a.uid}`).set({displayName: "Cat"});
  await db.doc(`users/${b.uid}`).set({displayName: "Dan"});
  const first = await pairUp(a, b);
  await call(a, "unpair");
  await db.doc(`pairs/${first}`).update({deleteAfter: Timestamp.fromMillis(Date.now() - 1000)});
  const again = await pairUp(a, b);
  assert.notEqual(again, first);
});

test("in quiet hours a notification waits for them to end", async () => {
  const a = await signUp("eve");
  const b = await signUp("fay");
  const h = new Date().getUTCHours();
  await db.doc(`users/${a.uid}`).set({displayName: "Eve", timezone: "UTC"});
  // Fay's quiet hours are now (UTC) for the next two hours.
  await db.doc(`users/${b.uid}`).set({
    displayName: "Fay", timezone: "UTC", notificationPrefs: {quietHours: {start: h, end: (h + 2) % 24}},
  });
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({memberIds: [a.uid, b.uid], status: "active", mode: "couple", timezone: "UTC"});
  await db.doc(`users/${a.uid}`).update({pairId: pairRef.id});
  await db.doc(`users/${b.uid}`).update({pairId: pairRef.id});
  await pairRef.collection("items").doc("secret1").set({senderId: a.uid, type: "note", secret: true, revealedAt: null});

  await call(a, "revealAdmirer", {itemId: "secret1"});
  const held = await db.collection("deferredNotices").where("uid", "==", b.uid).get();
  assert.equal(held.size, 1);
  assert.equal(held.docs[0].get("type"), "admirer_revealed");
  const sendAt = held.docs[0].get("sendAt").toDate();
  const end = new Date();
  end.setUTCHours((h + 2) % 24, 0, 0, 0);
  if (end <= new Date()) end.setUTCDate(end.getUTCDate() + 1);
  assert.equal(sendAt.toISOString(), end.toISOString(), "sent when the quiet hours end");
});

test("codes can't be guessed: 10 tries an hour", async () => {
  const guesser = await signUp("gus");
  await db.doc(`users/${guesser.uid}`).set({displayName: "Gus", timezone: "Europe/London"});
  for (let i = 0; i < 10; i++) {
    await assert.rejects(call(guesser, "acceptInvite", {code: "ZZZZZZ"}), (e) => e.status === "NOT_FOUND");
  }
  await assert.rejects(call(guesser, "acceptInvite", {code: "ZZZZZZ"}), (e) => e.status === "RESOURCE_EXHAUSTED");
  // An hour later the tries are back.
  await db.doc(`inviteTries/${guesser.uid}`).update({since: Timestamp.fromMillis(Date.now() - 3600_000)});
  await assert.rejects(call(guesser, "acceptInvite", {code: "ZZZZZZ"}), (e) => e.status === "NOT_FOUND");
});
