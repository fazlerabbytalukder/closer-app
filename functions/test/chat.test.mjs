// Chat triggers against the emulators: deleting a message for both people.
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
async function eventually(check, ms = 15000) {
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
