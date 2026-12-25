// Sending to the partner's widget against the emulators: what is stored, and
// the day's cap. Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {before, test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getFirestore, Timestamp} from "firebase-admin/firestore";
import {getStorage} from "firebase-admin/storage";

const require = createRequire(import.meta.url);
const sharp = require("sharp");

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";
const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/europe-west1`;

initializeApp({projectId: PROJECT, storageBucket: `${PROJECT}.appspot.com`});
const db = getFirestore();
const bucket = getStorage().bucket();
const {FREE} = require("../lib/common.js");

let uid;
let token;
let pairRef;

before(async () => {
  const res = await fetch(`${AUTH}/identitytoolkit.googleapis.com/v1/accounts:signUp?key=fake`, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify({email: `items-${Date.now()}@test.dev`, password: "secret123", returnSecureToken: true}),
  });
  const j = await res.json();
  uid = j.localId;
  token = j.idToken;
  pairRef = db.collection("pairs").doc();
  await pairRef.set({
    memberIds: [uid, "partner"], status: "active", mode: "couple", timezone: "Europe/London", pairedAt: Timestamp.now(),
  });
  await db.doc(`users/${uid}`).set({displayName: "Alice", pairId: pairRef.id, timezone: "Europe/London"});
  await db.doc("users/partner").set({displayName: "Bob", pairId: pairRef.id, timezone: "Europe/London"});
});

/** Uploads a PNG render, see-through on the left half, as older apps do. */
async function uploadPng(itemId) {
  const png = await sharp({create: {width: 400, height: 400, channels: 4, background: {r: 0, g: 0, b: 0, alpha: 0}}})
    .composite([{input: {create: {width: 200, height: 400, channels: 4, background: "#d6246e"}}, left: 200, top: 0}])
    .png().toBuffer();
  const file = bucket.file(`pairs/${pairRef.id}/raw/${itemId}.jpg`);
  await file.save(png, {contentType: "image/png", resumable: false});
  return file;
}

async function send(itemId) {
  const res = await fetch(`${FUNCTIONS}/sendItem`, {
    method: "POST",
    headers: {"Content-Type": "application/json", "Authorization": `Bearer ${token}`},
    body: JSON.stringify({data: {pairId: pairRef.id, itemId, type: "photo"}}),
  });
  return res.json();
}

test("a PNG upload is stored as a JPEG, white where it was see-through", async () => {
  const file = await uploadPng("pngItem1");
  let meta;
  for (let i = 0; i < 100; i++) {
    [meta] = await file.getMetadata();
    if (meta.metadata?.closerSanitized === "true") break;
    await new Promise((r) => setTimeout(r, 300));
  }
  assert.equal(meta.metadata?.closerSanitized, "true");
  assert.equal(meta.contentType, "image/jpeg");
  const [buf] = await file.download();
  assert.equal((await sharp(buf).metadata()).format, "jpeg");
  const {data, info} = await sharp(buf).raw().toBuffer({resolveWithObject: true});
  const at = (x, y) => [...data.subarray((y * info.width + x) * info.channels, (y * info.width + x) * info.channels + 3)];
  assert.ok(at(50, 200).every((v) => v > 245), `left: ${at(50, 200)}`);
  assert.ok(at(350, 200)[0] > 180 && at(350, 200)[1] < 80, `right: ${at(350, 200)}`);
});

test("the day's cap: the last one goes, the next is refused without a paywall", async () => {
  assert.equal(FREE.plusSendsPerDay, 100);
  await uploadPng("capItem1");
  const first = await send("capItem1");
  assert.equal(first.result?.id, "capItem1", JSON.stringify(first));
  const usage = (await db.collection("usage").where("uid", "==", uid).get()).docs[0].ref;
  await usage.update({sends: 99});
  await uploadPng("capItem2");
  assert.equal((await send("capItem2")).result?.id, "capItem2");
  await uploadPng("capItem3");
  const {error} = await send("capItem3");
  assert.equal(error.status, "RESOURCE_EXHAUSTED");
  assert.equal(error.message, "That's 100 for today! You can send more tomorrow.");
  // "limit" is what opens the paywall in the app.
  assert.equal(error.details.limit, undefined);
  assert.equal((await pairRef.collection("items").doc("capItem3").get()).exists, false);
});
