// The demo account for Google Play's reviewers (functions/src/demo.ts).
// Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getAuth} from "firebase-admin/auth";
import {getFirestore, Timestamp} from "firebase-admin/firestore";
import {getStorage} from "firebase-admin/storage";

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";
const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/europe-west1`;
const EMAIL = "demo@duosy.test";
const PARTNER = "demo-partner";

initializeApp({projectId: PROJECT, storageBucket: `${PROJECT}.appspot.com`});
const db = getFirestore();

async function account(method, email) {
  const res = await fetch(`${AUTH}/identitytoolkit.googleapis.com/v1/accounts:${method}?key=fake`, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify({email, password: "local-test-only", returnSecureToken: true}),
  });
  const j = await res.json();
  if (j.error) throw new Error(j.error.message);
  return {uid: j.localId, token: j.idToken};
}

/** The account made by hand in the console, then the reviewer signing in. */
async function signInDemo() {
  await account("signUp", EMAIL).catch((e) => assert.match(e.message, /EMAIL_EXISTS/));
  return account("signInWithPassword", EMAIL);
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

const pairOf = async (uid) => (await db.doc(`users/${uid}`).get()).get("pairId");
const get = (path) => db.doc(path).get();

test("a reviewer is connected to a partner, with something in every part of the app", async () => {
  const me = await signInDemo();
  const r = await call(me, "openDemo", {timezone: "Asia/Tokyo"});
  assert.equal(r.demo, true);
  assert.equal(await pairOf(me.uid), r.pairId);
  assert.equal(await pairOf(PARTNER), r.pairId);
  const user = await get(`users/${me.uid}`);
  assert.equal(user.get("ageConfirmed18"), true, "no profile step");
  assert.ok(user.get("displayName"));
  const pair = await get(`pairs/${r.pairId}`);
  assert.equal(pair.get("status"), "active");
  assert.deepEqual(pair.get("memberIds"), [me.uid, PARTNER]);
  assert.equal(pair.get("timezone"), "Asia/Tokyo");
  for (const part of ["items", "messages", "countdowns", "timeline", "todos", "wishes", "capsules", "moods", "dailyQuestions"]) {
    assert.ok((await pair.ref.collection(part).get()).size > 0, part);
  }
  // Every picture that's pointed at is there.
  const bucket = getStorage().bucket();
  const items = await pair.ref.collection("items").get();
  const chat = await pair.ref.collection("messages").where("type", "==", "photo").get();
  const moments = await pair.ref.collection("timeline").get();
  const paths = [
    ...items.docs.flatMap((d) => [d.get("storagePath"), d.get("thumbPath")]),
    ...chat.docs.map((d) => d.get("mediaPath")),
    ...moments.docs.map((d) => d.get("photoPath")),
  ];
  assert.ok(paths.length >= 11);
  for (const p of paths) {
    const [meta] = await bucket.file(p).getMetadata();
    assert.ok(Number(meta.size) > 1000, p);
    assert.equal(meta.contentType, "image/jpeg", p);
  }
});

test("the reviewer's answer reveals both", async () => {
  const me = await signInDemo();
  const {pairId} = await call(me, "openDemo", {timezone: "UTC"});
  const q = (await db.collection(`pairs/${pairId}/dailyQuestions`).get()).docs[0];
  assert.deepEqual(q.get("answeredBy"), [PARTNER]);
  assert.equal(q.get("revealed"), false);
  const r = await call(me, "submitAnswer", {date: q.id, answer: "Breakfast by the sea"});
  assert.equal(r.revealed, true);
  assert.ok((await q.ref.get()).get(`answers.${PARTNER}`));
});

test("signing in again soon keeps the demo; a day later it's new", async () => {
  const me = await signInDemo();
  const first = await call(me, "openDemo", {timezone: "UTC"});
  const again = await call(me, "openDemo", {timezone: "UTC"});
  assert.deepEqual([again.pairId, again.built], [first.pairId, false]);
  await db.doc(`pairs/${first.pairId}`).update({demoBuiltAt: Timestamp.fromMillis(Date.now() - 25 * 3600_000)});
  const later = await call(me, "openDemo", {timezone: "UTC"});
  assert.notEqual(later.pairId, first.pairId);
  assert.equal(await pairOf(me.uid), later.pairId);
  const old = await get(`pairs/${first.pairId}`);
  assert.equal(old.get("status"), "unpaired");
  assert.ok(old.get("deleteAfter"), "dailyCleanup deletes it");
});

test("two phones at once get the same pair", async () => {
  const me = await signInDemo();
  const {pairId} = await call(me, "openDemo", {timezone: "UTC"});
  await db.doc(`pairs/${pairId}`).update({demoBuiltAt: Timestamp.fromMillis(Date.now() - 25 * 3600_000)});
  const [a, b] = await Promise.all([call(me, "openDemo"), call(me, "openDemo")]);
  assert.equal(a.pairId, b.pairId);
  assert.equal(await pairOf(me.uid), a.pairId);
  const active = await db.collection("pairs").where("memberIds", "array-contains", me.uid).where("status", "==", "active").get();
  assert.equal(active.size, 1);
  // Only the pictures of the pair that lost are deleted.
  for (const item of (await active.docs[0].ref.collection("items").get()).docs) {
    const [there] = await getStorage().bucket().file(item.get("storagePath")).exists();
    assert.ok(there, item.id);
  }
});

test("disconnecting or deleting the account doesn't lock the next reviewer out", async () => {
  const me = await signInDemo();
  await call(me, "openDemo", {timezone: "UTC"});
  await call(me, "unpair");
  assert.equal(await pairOf(me.uid), null);
  const back = await call(me, "openDemo", {timezone: "UTC"});
  assert.equal(await pairOf(me.uid), back.pairId);

  await call(me, "deleteAccount");
  assert.equal((await get(`users/${me.uid}`)).exists, false, "the profile is gone");
  assert.equal((await db.collection(`pairs/${back.pairId}/items`).where("senderId", "==", me.uid).get()).size, 0);
  const next = await signInDemo();
  assert.equal(next.uid, me.uid, "the same sign-in still works");
  assert.equal((await getAuth().getUser(next.uid)).disabled, false);
  const fresh = await call(next, "openDemo", {timezone: "UTC"});
  assert.equal(await pairOf(next.uid), fresh.pairId);
  assert.equal((await get(`pairs/${fresh.pairId}`)).get("status"), "active");
});

test("anyone else gets no demo, and their account is really deleted", async () => {
  const other = await account("signUp", `other-${Date.now()}@test.dev`);
  assert.deepEqual(await call(other, "openDemo", {timezone: "UTC"}), {demo: false});
  assert.equal((await get(`users/${other.uid}`)).exists, false);
  await db.doc(`users/${other.uid}`).set({displayName: "Other"});
  await call(other, "deleteAccount");
  await assert.rejects(getAuth().getUser(other.uid), /no user record|user-not-found/i);
});
