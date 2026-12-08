// Chat triggers and the miss meter against the emulators.
// Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getFirestore, Timestamp, FieldValue} from "firebase-admin/firestore";
import {getStorage} from "firebase-admin/storage";

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";

initializeApp({projectId: PROJECT, storageBucket: `${PROJECT}.appspot.com`});
const db = getFirestore();
const bucket = getStorage().bucket();

/** Polls until [check] returns a truthy value (triggers run asynchronously). */
// 30s: with every test file running at once, a trigger can take over 15s to fire.
async function eventually(check, ms = 30000) {
  const end = Date.now() + ms;
  for (;;) {
    const v = await check();
    if (v || Date.now() > end) return v;
    await new Promise((r) => setTimeout(r, 300));
  }
}

test("unsend: replies lose their copy of the text, and the photo file goes", async () => {
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({memberIds: ["ua", "ub"], status: "active", mode: "couple", pairedAt: Timestamp.now()});
  const messages = pairRef.collection("messages");
  const mediaPath = `pairs/${pairRef.id}/media/ua/photo1.jpg`;
  await bucket.file(mediaPath).save(Buffer.from("jpeg"), {contentType: "image/jpeg"});

  const original = await messages.add({senderId: "ua", type: "photo", text: "secret", mediaPath, createdAt: Timestamp.now()});
  const reply = await messages.add({
    senderId: "ub", type: "text", text: "nice",
    replyTo: {id: original.id, senderId: "ua", preview: "secret"},
    createdAt: Timestamp.now(),
  });
  const notice = await messages.add({
    senderId: "ub", type: "event", event: "screenshot", text: "",
    replyTo: {id: original.id, senderId: "ua", preview: "📷 Photo"},
    createdAt: Timestamp.now(),
  });

  // What the app writes for "Delete for both of us".
  await original.update({text: "", mediaPath: null, deletedAt: FieldValue.serverTimestamp()});

  const preview = await eventually(async () => {
    const p = (await reply.get()).get("replyTo.preview");
    return p !== "secret" ? p : null;
  });
  assert.equal(preview, "🚫 Message deleted");
  assert.equal((await notice.get()).get("replyTo.preview"), "📷 Photo", "events keep theirs");
  const gone = await eventually(async () => !(await bucket.file(mediaPath).exists())[0]);
  assert.ok(gone, "the photo file is deleted");
});

const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/europe-west1`;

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

test("miss meter: partners whose own dates differ still share one day and reveal", async () => {
  const a = await signUp("nyc");
  const b = await signUp("dhaka");
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({
    memberIds: [a.uid, b.uid], status: "active", mode: "couple", pairedAt: Timestamp.now(), timezone: "Asia/Dhaka",
  });
  await db.doc(`users/${a.uid}`).set({displayName: "Ann", pairId: pairRef.id, timezone: "America/New_York"});
  await db.doc(`users/${b.uid}`).set({displayName: "Bo", pairId: pairRef.id, timezone: "Asia/Dhaka"});

  // Older apps send their own device date: a day apart here.
  const first = await call(a, "submitMissMeter", {value: 40, date: "2020-01-01"});
  const second = await call(b, "submitMissMeter", {value: 70, date: "2020-01-02"});
  assert.equal(first.date, second.date, "one shared day");
  assert.equal(second.revealed, true);
  assert.deepEqual(second.values, {[a.uid]: 40, [b.uid]: 70});
  const docs = await pairRef.collection("missMeters").get();
  assert.equal(docs.size, 1);
});

test("a photo still uploading counts once it lands, not before", async () => {
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({memberIds: ["pa", "pb"], status: "active", mode: "couple", pairedAt: Timestamp.now()});
  const active = async () => (await pairRef.get()).get("streak.activeToday") ?? [];

  const msg = await pairRef.collection("messages").add({
    senderId: "pa", type: "photo", text: "", uploading: true, createdAt: Timestamp.now(),
  });
  // The create trigger has had time to run: nothing announced yet.
  await new Promise((r) => setTimeout(r, 3000));
  assert.deepEqual(await active(), [], "a placeholder isn't announced");

  await msg.update({uploading: FieldValue.delete(), mediaPath: `pairs/${pairRef.id}/media/pa/x.jpg`});
  const after = await eventually(async () => ((await active()).includes("pa") ? await active() : null));
  assert.deepEqual(after, ["pa"], "announced when the upload finishes");
});

test("a refused send doesn't leave its upload in Storage", async () => {
  const a = await signUp("refused");
  const b = await signUp("partner");
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({memberIds: [a.uid, b.uid], status: "active", mode: "couple", pairedAt: Timestamp.now()});
  await db.doc(`users/${a.uid}`).set({displayName: "Ann", pairId: pairRef.id});
  await db.doc(`users/${b.uid}`).set({displayName: "Bo", pairId: pairRef.id});
  const raw = bucket.file(`pairs/${pairRef.id}/raw/itemrefused1.jpg`);
  await raw.save(Buffer.from("jpeg"), {contentType: "image/jpeg"});

  // A location without one: refused, and it won't ever go through.
  await assert.rejects(call(a, "sendItem", {pairId: pairRef.id, itemId: "itemrefused1", type: "location"}));
  assert.equal((await raw.exists())[0], false, "the upload is deleted");
});

test("a wish's photo goes when it is replaced or the wish is deleted", async () => {
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({memberIds: ["wa", "wb"], status: "active", mode: "couple", pairedAt: Timestamp.now()});
  const first = bucket.file(`pairs/${pairRef.id}/media/wa/wish1.jpg`);
  const second = bucket.file(`pairs/${pairRef.id}/media/wa/wish2.jpg`);
  await first.save(Buffer.from("1"), {contentType: "image/jpeg"});
  await second.save(Buffer.from("2"), {contentType: "image/jpeg"});
  const wish = await pairRef.collection("wishes").add({title: "Trip", category: "gift", photoPath: first.name});

  await wish.update({photoPath: second.name});
  assert.ok(await eventually(async () => !(await first.exists())[0]), "the replaced photo is deleted");
  assert.equal((await second.exists())[0], true, "the new one stays");

  await wish.delete();
  assert.ok(await eventually(async () => !(await second.exists())[0]), "deleting the wish deletes its photo");
});

test("a saved snap still goes after its last view", async () => {
  const pairRef = db.collection("pairs").doc();
  await pairRef.set({memberIds: ["sa", "sb"], status: "active", mode: "couple", pairedAt: Timestamp.now()});
  const file = bucket.file(`pairs/${pairRef.id}/media/sa/snap1.jpg`);
  await file.save(Buffer.from("snap"), {contentType: "image/jpeg"});
  const snap = await pairRef.collection("messages").add({
    senderId: "sa", type: "snap", mediaPath: file.name, viewLimit: 1, views: 0,
    ttl: "never", saved: true, savedBy: "sb", savedFrom: "day", createdAt: Timestamp.now(),
  });
  await snap.update({views: 1});
  assert.ok(await eventually(async () => !(await file.exists())[0]), "the photo is deleted");
  assert.ok(await eventually(async () => (await snap.get()).get("mediaPath") === null), "and its ref cleared");
});
