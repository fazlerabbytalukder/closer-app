// Cloud Functions against the emulators (auth, firestore, functions), called
// the way the app calls them. Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {after, before, beforeEach, describe, test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getFirestore} from "firebase-admin/firestore";

const require = createRequire(import.meta.url);
const {questionsFor} = require("../lib/content/games.js");

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";
const REGION = "europe-west1";
const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/${REGION}`;

initializeApp({projectId: PROJECT});
const db = getFirestore();

/** A signed-in test user: {uid, token}. */
async function signUp(name) {
  const res = await fetch(`${AUTH}/identitytoolkit.googleapis.com/v1/accounts:signUp?key=fake`, {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify({email: `${name}-${Date.now()}@test.dev`, password: "secret123", returnSecureToken: true}),
  });
  const j = await res.json();
  return {uid: j.localId, token: j.idToken, name};
}

/** Calls a callable function; returns its result or throws {status, message}. */
async function call(user, fn, data = {}) {
  const res = await fetch(`${FUNCTIONS}/${fn}`, {
    method: "POST",
    headers: {"Content-Type": "application/json", "Authorization": `Bearer ${user.token}`},
    body: JSON.stringify({data}),
  });
  const j = await res.json();
  if (j.error) throw Object.assign(new Error(j.error.message), {status: j.error.status, details: j.error.details});
  return j.result;
}

async function rejects(promise, status) {
  await assert.rejects(promise, (e) => {
    assert.equal(e.status, status, e.message);
    return true;
  });
}

let alice;
let bob;
let pairId;
let pairRef;

before(async () => {
  alice = await signUp("alice");
  bob = await signUp("bob");
});

after(async () => {
  // Let the functions' background triggers finish before the emulators stop.
  await new Promise((r) => setTimeout(r, 500));
});

async function freshPair(mode = "couple") {
  pairRef = db.collection("pairs").doc();
  pairId = pairRef.id;
  await pairRef.set({memberIds: [alice.uid, bob.uid], status: "active", mode, timezone: "Europe/London"});
  for (const u of [alice, bob]) {
    await db.doc(`users/${u.uid}`).set({displayName: u.name === "alice" ? "Alice" : "Bob", pairId, timezone: "Europe/London"});
  }
}

async function addOwnQuestions(user, n) {
  const ids = [];
  for (let i = 0; i < n; i++) {
    const ref = await pairRef.collection("myQuestions").add({
      authorUid: user.uid,
      text: `Own question ${i + 1}?`,
      options: ["A", "B", "C"],
      answer: i % 3,
      createdAt: new Date(Date.now() - i * 1000),
      lastUsedAt: null,
    });
    ids.push(ref.id);
  }
  return ids;
}

const game = async (id) => (await pairRef.collection("games").doc(id).get()).data();

describe("startGame", () => {
  beforeEach(() => freshPair());

  test("Duosy questions: 5 of ours, the subject answers first", async () => {
    const r = await call(alice, "startGame", {source: "duosy"});
    const g = await game(r.id);
    assert.equal(g.questions.length, 5);
    assert.ok(g.questions.every((q) => q.preset === false));
    assert.equal(g.status, "subjectTurn");
    assert.equal(g.subjectUid, alice.uid);
    assert.equal(g.guesserUid, bob.uid);
  });

  test("no question comes back in the next game", async () => {
    const a = await game((await call(alice, "startGame", {source: "duosy"})).id);
    const b = await game((await call(bob, "startGame", {source: "duosy"})).id);
    const texts = new Set([...a.questions, ...b.questions].map((q) => q.text));
    assert.equal(texts.size, 10);
  });

  test("best friends never get couple-only questions", async () => {
    await freshPair("friends");
    const allowed = new Set(questionsFor("friends").map((q) => q.text));
    for (let i = 0; i < 6; i++) {
      const g = await game((await call(alice, "startGame", {source: "duosy"})).id);
      for (const q of g.questions) assert.ok(allowed.has(q.text), `couple-only question in friends mode: ${q.text}`);
    }
  });

  test("own questions: none written yet is an error", async () => {
    await rejects(call(alice, "startGame", {source: "mine"}), "FAILED_PRECONDITION");
  });

  test("own questions: 2 of yours are topped up to 5 with ours", async () => {
    await addOwnQuestions(alice, 2);
    const g = await game((await call(alice, "startGame", {source: "mine"})).id);
    assert.equal(g.questions.length, 5);
    assert.equal(g.questions.filter((q) => q.preset).length, 2);
    // Ours still need answering.
    assert.equal(g.status, "subjectTurn");
  });

  test("own questions: 5 of yours go straight to the partner, answers hidden", async () => {
    await addOwnQuestions(alice, 5);
    const r = await call(alice, "startGame", {source: "mine"});
    const g = await game(r.id);
    assert.ok(g.questions.every((q) => q.preset));
    assert.equal(g.status, "guesserTurn");
    assert.equal(JSON.stringify(g).includes("answer\":"), false);
    const secret = (await pairRef.collection("games").doc(r.id).collection("private").doc("subject").get()).data();
    assert.equal(secret.answers.length, 5);
  });

  test("the questions you picked are the ones used", async () => {
    const ids = await addOwnQuestions(alice, 4);
    const g = await game((await call(alice, "startGame", {source: "mine", questionIds: [ids[3]]})).id);
    const own = g.questions.filter((q) => q.preset).map((q) => q.text);
    assert.deepEqual(own, ["Own question 4?"]);
  });

  test("mix: some of yours, some of ours", async () => {
    await addOwnQuestions(alice, 5);
    const g = await game((await call(alice, "startGame", {source: "mix"})).id);
    const own = g.questions.filter((q) => q.preset).length;
    assert.ok(own > 0 && own < 5, `own questions in a mix: ${own}`);
  });

  test("not paired: refused", async () => {
    await db.doc(`users/${alice.uid}`).update({pairId: null});
    await rejects(call(alice, "startGame", {source: "duosy"}), "FAILED_PRECONDITION");
  });
});

describe("playing a game", () => {
  beforeEach(() => freshPair());

  test("subject answers, guesser guesses, the score counts matches", async () => {
    const {id} = await call(alice, "startGame", {source: "duosy"});
    await call(alice, "submitGameAnswers", {gameId: id, answers: [0, 1, 2, 3, 0]});
    assert.equal((await game(id)).status, "guesserTurn");
    const r = await call(bob, "submitGameAnswers", {gameId: id, answers: [0, 1, 2, 0, 1]});
    assert.equal(r.score, 3);
    const g = await game(id);
    assert.equal(g.status, "done");
    assert.deepEqual(g.answers.subject, [0, 1, 2, 3, 0]);
    // The hidden answers are gone once they're shown.
    assert.equal((await pairRef.collection("games").doc(id).collection("private").doc("subject").get()).exists, false);
  });

  test("your own questions keep the answer you wrote", async () => {
    await addOwnQuestions(alice, 2);
    const {id} = await call(alice, "startGame", {source: "mine"});
    const g = await game(id);
    // Try to change the own answers to 2: the stored ones must win.
    await call(alice, "submitGameAnswers", {gameId: id, answers: g.questions.map(() => 2)});
    const secret = (await pairRef.collection("games").doc(id).collection("private").doc("subject").get()).data();
    g.questions.forEach((q, i) => {
      if (q.preset) assert.equal(secret.answers[i], Number(q.text.match(/\d+/)[0]) - 1);
    });
  });

  test("playing out of turn or with bad answers is refused", async () => {
    const {id} = await call(alice, "startGame", {source: "duosy"});
    await rejects(call(bob, "submitGameAnswers", {gameId: id, answers: [0, 0, 0, 0, 0]}), "FAILED_PRECONDITION");
    await rejects(call(alice, "submitGameAnswers", {gameId: id, answers: [0, 0, 0]}), "INVALID_ARGUMENT");
    await rejects(call(alice, "submitGameAnswers", {gameId: id, answers: [0, 0, 0, 0, 9]}), "INVALID_ARGUMENT");
  });

  test("either player can cancel, once", async () => {
    const {id} = await call(alice, "startGame", {source: "duosy"});
    await call(bob, "cancelGame", {gameId: id});
    const g = await game(id);
    assert.equal(g.status, "cancelled");
    assert.equal(g.cancelledBy, bob.uid);
    await rejects(call(alice, "cancelGame", {gameId: id}), "FAILED_PRECONDITION");
    await rejects(call(alice, "submitGameAnswers", {gameId: id, answers: [0, 0, 0, 0, 0]}), "FAILED_PRECONDITION");
  });
});

describe("setGameSchedule", () => {
  beforeEach(() => freshPair());

  test("needs a day and a real time", async () => {
    await rejects(call(alice, "setGameSchedule", {enabled: true, days: [], hour: 20, minute: 0}), "INVALID_ARGUMENT");
    await rejects(call(alice, "setGameSchedule", {enabled: true, days: [1], hour: 25, minute: 0}), "INVALID_ARGUMENT");
  });

  test("saves the schedule for the pair", async () => {
    await call(alice, "setGameSchedule", {enabled: true, days: [5, 1, 1, 9], hour: 20, minute: 30, source: "mix"});
    const s = (await pairRef.get()).data().gameSchedule;
    assert.deepEqual(s.days, [1, 5]);
    assert.equal(s.hour, 20);
    assert.equal(s.minute, 30);
    assert.equal(s.source, "mix");
    assert.equal(s.nextSubjectUid, alice.uid);
  });
});

describe("calls", () => {
  beforeEach(() => freshPair());

  const callDoc = async (id) => (await pairRef.collection("calls").doc(id).get()).data();
  const callLines = async () =>
    (await pairRef.collection("messages").where("event", "==", "call").get()).docs.map((d) => d.data());

  test("ring, answer, hang up: one 'ended' line in the chat", async () => {
    const join = await call(alice, "startCall");
    assert.ok(join.token && join.appId && join.uid === 1);
    assert.equal((await callDoc(join.callId)).status, "ringing");
    const answer = await call(bob, "answerCall", {callId: join.callId});
    assert.equal(answer.uid, 2);
    assert.equal((await callDoc(join.callId)).status, "accepted");
    await call(alice, "endCall", {callId: join.callId});
    assert.equal((await callDoc(join.callId)).status, "ended");
    const lines = await callLines();
    assert.equal(lines.length, 1);
    assert.equal(lines[0].text, "ended");
    assert.equal(lines[0].senderId, alice.uid);
    // A second hang-up changes nothing.
    await call(bob, "endCall", {callId: join.callId});
    assert.equal((await callLines()).length, 1);
  });

  test("the partner declines", async () => {
    const {callId} = await call(alice, "startCall");
    await call(bob, "endCall", {callId, reason: "decline"});
    assert.equal((await callDoc(callId)).status, "declined");
  });

  test("nobody answers: missed", async () => {
    const {callId} = await call(alice, "startCall");
    await call(alice, "endCall", {callId, reason: "timeout"});
    assert.equal((await callDoc(callId)).status, "missed");
    assert.equal((await callLines())[0].text, "missed");
  });

  test("only the person called can answer", async () => {
    const {callId} = await call(alice, "startCall");
    await rejects(call(alice, "answerCall", {callId}), "FAILED_PRECONDITION");
  });

  test("a late Decline from another device doesn't drop a live call", async () => {
    const {callId} = await call(alice, "startCall");
    await call(bob, "answerCall", {callId});
    await call(bob, "endCall", {callId, reason: "decline"});
    assert.equal((await callDoc(callId)).status, "accepted");
  });

  test("a new call ends the one left open", async () => {
    const first = await call(alice, "startCall");
    const second = await call(bob, "startCall");
    assert.equal((await callDoc(first.callId)).status, "missed");
    assert.equal((await callDoc(second.callId)).status, "ringing");
  });

  test("the 'is calling you' nudge: caller only, once, only while unconfirmed", async () => {
    const {callId} = await call(alice, "startCall");
    assert.equal((await call(bob, "nudgeCall", {callId})).sent, false);
    // No phone registered in the emulator: the nudge is recorded, nothing sent.
    await call(alice, "nudgeCall", {callId});
    assert.ok((await callDoc(callId)).nudgedAt);
    assert.equal((await call(alice, "nudgeCall", {callId})).sent, false);

    const other = await call(alice, "startCall");
    await call(bob, "callRinging", {callId: other.callId});
    assert.equal((await call(alice, "nudgeCall", {callId: other.callId})).sent, false);
    assert.equal((await callDoc(other.callId)).nudgedAt, undefined);
  });
});
