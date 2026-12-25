// Best friends' notifications have no hearts or love letters. Everything is
// held back by the receiver's quiet hours, so the texts can be read. Run
// from the repo root: tool/test_functions.sh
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

/** The titles waiting for [uid], once there are [n] of them. */
async function titles(uid, n) {
  for (let i = 0; ; i++) {
    const held = await db.collection("deferredNotices").where("uid", "==", uid).get();
    if (held.size >= n || i === 60) return held.docs.map((d) => d.get("title")).sort();
    await new Promise((r) => setTimeout(r, 250));
  }
}

for (const [mode, expected] of [
  ["friends", [
    "A letter from Ivy just opened 📬", "A new reason from Ivy ✨", "Ivy wrote you a letter 📬",
    "You're connected 👯", "You're connected again 👯",
  ]],
  ["couple", [
    "A letter from Ivy just opened 💌", "A new reason from Ivy 💗", "Ivy wrote you a letter 💌",
    "You're back together 💞", "You're connected 💞",
  ]],
]) {
  test(`${mode}: what the notifications say`, async () => {
    const author = await signUp(`ivy-${mode}`);
    const reader = await signUp(`jon-${mode}`);
    const h = new Date().getUTCHours();
    await db.doc(`users/${author.uid}`).set({displayName: "Ivy", timezone: "UTC"});
    // The reader's quiet hours are now (UTC) for the next two hours.
    await db.doc(`users/${reader.uid}`).set({
      displayName: "Jon", timezone: "UTC", notificationPrefs: {quietHours: {start: h, end: (h + 2) % 24}},
    });
    const join = async () => {
      const {code} = await call(reader, "createInvite", {mode});
      return (await call(author, "acceptInvite", {code})).pairId;
    };
    const pairId = await join();
    const capsules = db.collection(`pairs/${pairId}/capsules`);
    const capsule = (kind, opens) => capsules.add({
      kind, authorId: author.uid, forUid: reader.uid, title: "",
      createdAt: Timestamp.now(), unlockAt: Timestamp.fromMillis(Date.now() + opens),
    });
    await Promise.all([capsule("reason", -1000), capsule("letter", -1000), capsule("letter", 86_400_000)]);
    await titles(reader.uid, 4);
    await call(author, "unpair");
    assert.equal(await join(), pairId, "the same pair again");
    // (Leaving is told as plain "Duosy".)
    assert.deepEqual(await titles(reader.uid, 6), ["Duosy", ...expected].sort());
  });
}
