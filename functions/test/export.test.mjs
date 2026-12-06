// "Export our memories" (exportMemories) against the emulators, with Storage:
// the zip it writes must hold memories.json and the photos.
// Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {execFileSync} from "node:child_process";
import {mkdtempSync, writeFileSync} from "node:fs";
import {tmpdir} from "node:os";
import {join} from "node:path";
import {before, test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getFirestore, Timestamp} from "firebase-admin/firestore";
import {getStorage} from "firebase-admin/storage";

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";
const REGION = "europe-west1";
const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/${REGION}`;

initializeApp({projectId: PROJECT, storageBucket: `${PROJECT}.appspot.com`});
const db = getFirestore();
const bucket = getStorage().bucket();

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

let alice;
let pairId;

before(async () => {
  alice = await signUp("alice");
  const bob = await signUp("bob");
  const pairRef = db.collection("pairs").doc();
  pairId = pairRef.id;
  await pairRef.set({memberIds: [alice.uid, bob.uid], status: "active", mode: "couple", pairedAt: Timestamp.now()});
  await db.doc(`users/${alice.uid}`).set({displayName: "Alice", pairId});
  // One photo, with its file in Storage. Not under raw/: that would start
  // the makeThumbnail trigger, which re-encodes it.
  const storagePath = `pairs/${pairId}/media/${alice.uid}/item1.jpg`;
  await bucket.file(storagePath).save(Buffer.from("not really a jpeg"), {contentType: "image/jpeg"});
  await pairRef.collection("items").doc("item1").set({
    senderId: alice.uid,
    type: "photo",
    caption: "Beach day",
    storagePath,
    createdAt: Timestamp.fromDate(new Date("2026-12-01T10:00:00Z")),
  });
  await pairRef.collection("messages").add({
    senderId: bob.uid,
    type: "text",
    text: "hello from the chat",
    createdAt: Timestamp.now(),
  });
  // A chat photo, and a view-once snap (never exported).
  const chatPhoto = `pairs/${pairId}/media/${bob.uid}/chat1.jpg`;
  await bucket.file(chatPhoto).save(Buffer.from("chat jpeg"), {contentType: "image/jpeg"});
  await pairRef.collection("messages").doc("chat1").set({
    senderId: bob.uid, type: "photo", text: "", mediaPath: chatPhoto,
    createdAt: Timestamp.fromDate(new Date("2026-12-02T10:00:00Z")),
  });
  const snapPath = `pairs/${pairId}/media/${bob.uid}/snap1.jpg`;
  await bucket.file(snapPath).save(Buffer.from("snap"), {contentType: "image/jpeg"});
  await pairRef.collection("messages").doc("snap1").set({
    senderId: bob.uid, type: "snap", mediaPath: snapPath, viewLimit: 1, views: 0, createdAt: Timestamp.now(),
  });
  // Alice's letter with a photo, and a sealed one to her that stays sealed.
  const letterPhoto = `pairs/${pairId}/media/${alice.uid}/letter1.jpg`;
  await bucket.file(letterPhoto).save(Buffer.from("letter jpeg"), {contentType: "image/jpeg"});
  const mine = pairRef.collection("capsules").doc("letter1");
  await mine.set({
    kind: "letter", authorId: alice.uid, forUid: bob.uid, title: "Open me",
    createdAt: Timestamp.fromDate(new Date("2026-12-03T10:00:00Z")), unlockAt: Timestamp.fromMillis(Date.now() + 86_400_000),
  });
  await mine.collection("content").doc("main").set({text: "Dear Bob", photoPath: letterPhoto, giftId: null});
  const sealed = pairRef.collection("capsules").doc("sealed1");
  await sealed.set({
    kind: "letter", authorId: bob.uid, forUid: alice.uid, title: "Not yet",
    createdAt: Timestamp.now(), unlockAt: Timestamp.fromMillis(Date.now() + 86_400_000),
  });
  await sealed.collection("content").doc("main").set({text: "Secret", photoPath: null, giftId: null});
});

test("export: a zip with memories.json and every photo", async () => {
  const r = await call(alice, "exportMemories");
  assert.equal(r.items, 1);
  assert.ok(r.url && r.expiresAt > Date.now());

  const [files] = await bucket.getFiles({prefix: `exports/${alice.uid}/`});
  assert.equal(files.length, 1, "one zip written");
  // Saved by the browser under a clean name, not the storage path.
  const [meta] = await files[0].getMetadata();
  assert.match(meta.contentDisposition, /^attachment; filename="Duosy memories \d{4}-\d{2}-\d{2}\.zip"$/);
  assert.match(files[0].name, /\/duosy-memories-/);
  const dir = mkdtempSync(join(tmpdir(), "duosy-export-"));
  const zip = join(dir, "memories.zip");
  const [bytes] = await files[0].download();
  writeFileSync(zip, bytes);

  const names = execFileSync("unzip", ["-Z1", zip], {encoding: "utf8"}).trim().split("\n");
  assert.deepEqual(names.sort(), [
    "chat/2026-12-02_chat1.jpg",
    "letters/2026-12-03_letter1.jpg",
    "memories.json",
    "photos/2026-12-01_item1.jpg",
  ]);
  const json = JSON.parse(execFileSync("unzip", ["-p", zip, "memories.json"], {encoding: "utf8"}));
  assert.equal(json.pair.id, pairId);
  assert.equal(json.items[0].caption, "Beach day");
  assert.ok(json.chat.some((m) => m.text === "hello from the chat"));
  assert.deepEqual(json.capsules.map((c) => c.id), ["letter1"], "a sealed letter to you stays sealed");
  assert.equal(json.capsules[0].content.text, "Dear Bob");
  assert.equal(execFileSync("unzip", ["-p", zip, "photos/2026-12-01_item1.jpg"], {encoding: "utf8"}), "not really a jpeg");
});

test("export: only members of the pair", async () => {
  const eve = await signUp("eve");
  await assert.rejects(call(eve, "exportMemories", {pairId}), (e) => e.status === "PERMISSION_DENIED");
});
