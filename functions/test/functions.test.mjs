// Cloud Functions against the emulators (auth, firestore, functions), called
// the way the app calls them. Run from the repo root: tool/test_functions.sh
import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {after, before, beforeEach, describe, test} from "node:test";
import {initializeApp} from "firebase-admin/app";
import {getFirestore, FieldValue, Timestamp} from "firebase-admin/firestore";

const require = createRequire(import.meta.url);
const {questionsFor} = require("../lib/content/games.js");

const PROJECT = process.env.GCLOUD_PROJECT || "demo-duosy-fns";
const REGION = "europe-west1";
const AUTH = `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST || "127.0.0.1:9099"}`;
const FUNCTIONS = `http://${process.env.FUNCTIONS_EMULATOR_HOST || "127.0.0.1:5001"}/${PROJECT}/${REGION}`;

initializeApp({projectId: PROJECT});
const db = getFirestore();
// After initializeApp, so the functions' code shares this app (and emulator).
const {assignQuestionForPair, notifyQuestionMembers, isDaytime, QUESTION_PLAN} = require("../lib/questions.js");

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
  /** As if the few seconds between one person's calls had gone by. */
  const later = () => db.doc(`callLocks/${pairId}`).delete();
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

  test("answered but never connected: missed, marked answered (no 'missed call' alert)", async () => {
    const {callId} = await call(alice, "startCall");
    await call(bob, "answerCall", {callId});
    await call(alice, "endCall", {callId, reason: "failed"});
    const [line] = await callLines();
    assert.equal(line.text, "missed");
    assert.equal(line.answered, true);
  });

  test("never answered: not marked answered", async () => {
    const {callId} = await call(alice, "startCall");
    await call(alice, "endCall", {callId, reason: "timeout"});
    assert.equal((await callLines())[0].answered, undefined);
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
    await later();
    const second = await call(alice, "startCall");
    assert.equal((await callDoc(first.callId)).status, "missed");
    assert.equal((await callDoc(second.callId)).status, "ringing");
  });

  test("calling while they're calling you picks up their call", async () => {
    const theirs = await call(alice, "startCall");
    const mine = await call(bob, "startCall");
    assert.equal(mine.callId, theirs.callId);
    assert.equal(mine.answered, true);
    assert.equal(mine.uid, 2);
    assert.equal((await callDoc(theirs.callId)).status, "accepted");
    assert.equal((await pairRef.collection("calls").get()).size, 1);
  });

  test("both calling at the same moment: one call, picked up by the other", async () => {
    const [a, b] = await Promise.all([call(alice, "startCall"), call(bob, "startCall")]);
    assert.equal(a.callId, b.callId);
    assert.equal([a.answered, b.answered].filter(Boolean).length, 1);
    assert.equal((await callDoc(a.callId)).status, "accepted");
    assert.equal((await pairRef.collection("calls").get()).size, 1);
  });

  test("an old ringing call of theirs isn't picked up", async () => {
    const old = await call(alice, "startCall");
    await pairRef.collection("calls").doc(old.callId).update({createdAt: Timestamp.fromMillis(Date.now() - 60_000)});
    const mine = await call(bob, "startCall");
    assert.notEqual(mine.callId, old.callId);
    assert.equal((await callDoc(old.callId)).status, "missed");
  });

  test("calling again within a few seconds is refused", async () => {
    await call(alice, "startCall");
    await rejects(call(alice, "startCall"), "RESOURCE_EXHAUSTED");
    await later();
    await call(alice, "startCall");
  });

  test("the callee couldn't pick up (microphone blocked): didn't connect, not missed", async () => {
    const {callId} = await call(alice, "startCall");
    await call(bob, "endCall", {callId, reason: "failed"});
    const c = await callDoc(callId);
    assert.equal(c.status, "missed");
    assert.ok(c.answeredAt);
    assert.equal((await callLines())[0].answered, true);
  });

  test("the day's call time: counted when a call ends, no new call once it's used up", async () => {
    // Monetization off here: every pair has the Plus cap (60 minutes).
    const limit = 60 * 60_000;
    const first = await call(alice, "startCall");
    assert.equal(first.limitMs, limit);
    await call(bob, "answerCall", {callId: first.callId});
    // As if they had talked two minutes.
    await pairRef.collection("calls").doc(first.callId).update({answeredAt: Timestamp.fromMillis(Date.now() - 120_000)});
    await call(alice, "endCall", {callId: first.callId});
    const usage = (await pairRef.collection("callUsage").get()).docs;
    assert.equal(usage.length, 1);
    const used = usage[0].get("ms");
    assert.ok(used >= 119_000 && used < 130_000, `used ${used}`);

    await later();
    const second = await call(alice, "startCall");
    assert.ok(Math.abs(second.limitMs - (limit - used)) < 1000);
    await call(alice, "endCall", {callId: second.callId, reason: "timeout"});
    // A call that never connected costs nothing.
    assert.equal((await usage[0].ref.get()).get("ms"), used);

    await usage[0].ref.set({ms: limit});
    await later();
    await rejects(call(alice, "startCall"), "RESOURCE_EXHAUSTED");
    await rejects(call(bob, "startCall"), "RESOURCE_EXHAUSTED");
  });

  test("a fresh token only for a call that's on, only for its two people", async () => {
    const {callId} = await call(alice, "startCall");
    await rejects(call(alice, "renewCallToken", {callId}), "FAILED_PRECONDITION");
    await call(bob, "answerCall", {callId});
    assert.ok((await call(alice, "renewCallToken", {callId})).token);
    assert.ok((await call(bob, "renewCallToken", {callId})).token);
    await call(alice, "endCall", {callId});
    await rejects(call(bob, "renewCallToken", {callId}), "FAILED_PRECONDITION");
  });

  test("a call missed in quiet hours is told when they end", async () => {
    // Earlier calls' notices may still be landing: let them, then start clean.
    await new Promise((r) => setTimeout(r, 1500));
    for (const d of (await db.collection("deferredNotices").where("uid", "==", bob.uid).get()).docs) await d.ref.delete();
    const h = new Date().getUTCHours();
    await db.doc(`users/${bob.uid}`).update({
      timezone: "UTC", notificationPrefs: {quietHours: {start: h, end: (h + 2) % 24}},
    });
    const {callId} = await call(alice, "startCall");
    await call(alice, "endCall", {callId, reason: "timeout"});
    let held = [];
    for (let i = 0; i < 50 && held.length === 0; i++) {
      await new Promise((r) => setTimeout(r, 300));
      held = (await db.collection("deferredNotices").where("uid", "==", bob.uid).where("kind", "==", "chat").get()).docs;
    }
    assert.equal(held.length, 1);
    assert.equal(held[0].get("data.callBack"), "1");
    for (const d of held) await d.ref.delete();
    await db.doc(`users/${bob.uid}`).update({notificationPrefs: FieldValue.delete()});
  });

  test("the 'is calling you' nudge: caller only, once, only while unconfirmed", async () => {
    const {callId} = await call(alice, "startCall");
    assert.equal((await call(bob, "nudgeCall", {callId})).sent, false);
    // No phone registered in the emulator: the nudge is recorded, nothing sent.
    await call(alice, "nudgeCall", {callId});
    assert.ok((await callDoc(callId)).nudgedAt);
    assert.equal((await call(alice, "nudgeCall", {callId})).sent, false);

    await later();
    const other = await call(alice, "startCall");
    await call(bob, "callRinging", {callId: other.callId});
    assert.equal((await call(alice, "nudgeCall", {callId: other.callId})).sent, false);
    assert.equal((await callDoc(other.callId)).nudgedAt, undefined);
  });
});

describe("daily question assignment", () => {
  const assign = () => assignQuestionForPair(pairRef, {force: true});
  const today = async () => {
    const q = await pairRef.collection("dailyQuestions").get();
    assert.equal(q.size, 1);
    return q.docs[0];
  };
  const nextDay = async () => (await today()).ref.delete();

  test("a pair from before the 365-day plan starts each pack again at day 1", async () => {
    await freshPair();
    await pairRef.update({questionPack: "everyday", questionCursor: {everyday: 40, deep: 7}});
    assert.equal(await assign(), true);
    assert.equal((await today()).get("questionId"), "ev_001");
    let pair = (await pairRef.get()).data();
    assert.deepEqual(pair.questionCursor, {everyday: 1});
    assert.equal(pair.questionPlan, QUESTION_PLAN);

    await nextDay();
    await assign();
    assert.equal((await today()).get("questionId"), "ev_002");
    pair = (await pairRef.get()).data();
    assert.deepEqual(pair.questionCursor, {everyday: 2});
  });

  test("a pair on the current plan keeps its place in every pack", async () => {
    await freshPair();
    await pairRef.update({questionPack: "deep", questionCursor: {everyday: 9, deep: 4}, questionPlan: QUESTION_PLAN});
    await assign();
    assert.equal((await today()).get("questionId"), "dp_005");
    assert.deepEqual((await pairRef.get()).data().questionCursor, {everyday: 9, deep: 5});
  });

  test("best friends never get the couples-only After dark pack", async () => {
    await freshPair("friends");
    for (const u of [alice, bob]) await db.doc(`users/${u.uid}`).update({ageConfirmed18: true});
    await pairRef.update({questionPack: "spicy", questionPlan: QUESTION_PLAN});
    await assign();
    assert.equal((await today()).get("packId"), "everyday");
  });

  test("couples don't get the friends-only Best friends pack", async () => {
    await freshPair("couple");
    await pairRef.update({questionPack: "bestFriends", questionPlan: QUESTION_PLAN});
    await assign();
    assert.equal((await today()).get("packId"), "everyday");
  });

  test("a pack made for both modes is kept", async () => {
    await freshPair("friends");
    await pairRef.update({questionPack: "longDistance", questionPlan: QUESTION_PLAN});
    await assign();
    assert.equal((await today()).get("questionId"), "ld_001");
  });
});

describe("unanswered questions and per-timezone notices", () => {
  const assign = (opts = {}) => assignQuestionForPair(pairRef, {force: true, ...opts});
  const only = async () => {
    const q = await pairRef.collection("dailyQuestions").get();
    assert.equal(q.size, 1);
    return q.docs[0];
  };
  /** Moves today's question into the past, as if a day went by. */
  async function dayPasses(patch = {}) {
    const d = await todayDoc();
    const moved = pairRef.collection("dailyQuestions").doc(`2000-01-${String(++past).padStart(2, "0")}`);
    await moved.set({...d.data(), ...patch});
    for (const p of (await d.ref.collection("private").get()).docs) {
      await moved.collection("private").doc(p.id).set(p.data());
      await p.ref.delete();
    }
    await d.ref.delete();
  }
  let past = 0;
  const todayDoc = async () => {
    const q = await pairRef.collection("dailyQuestions").orderBy("assignedAt", "desc").limit(1).get();
    return q.docs[0];
  };

  test("nobody answered: the same question comes back and the pack doesn't move on", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    assert.equal((await only()).get("questionId"), "ev_001");
    await dayPasses();
    await assign();
    const again = await todayDoc();
    assert.equal(again.get("questionId"), "ev_001");
    assert.equal(again.get("carried"), true);
    assert.equal(again.get("dayNumber"), 1, "a carried question keeps its day");
    assert.deepEqual((await pairRef.get()).data().questionCursor, {everyday: 1});
  });

  test("both answered: the next question comes", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    await dayPasses({answeredBy: [alice.uid, bob.uid], revealed: true});
    await assign();
    const next = await todayDoc();
    assert.equal(next.get("questionId"), "ev_002");
    assert.equal(next.get("carried"), false);
    assert.equal(next.get("dayNumber"), 2);
  });

  test("one answered: the question stays open with that answer, and the other's answer reveals both", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    await call(alice, "submitAnswer", {date: (await only()).id, answer: "Alice's answer"});
    await dayPasses();
    await assign();
    const kept = await todayDoc();
    assert.equal(kept.get("questionId"), "ev_001");
    assert.deepEqual(kept.get("answeredBy"), [alice.uid]);
    assert.deepEqual(kept.get("answeredEarlier"), [alice.uid]);
    assert.equal(kept.get("carryDays"), 1);
    assert.deepEqual((await pairRef.get()).data().questionCursor, {everyday: 1});

    const r = await call(bob, "submitAnswer", {date: kept.id, answer: "Bob's answer"});
    assert.equal(r.revealed, true);
    const shown = (await kept.ref.get()).data().answers;
    assert.deepEqual(shown, {[alice.uid]: "Alice's answer", [bob.uid]: "Bob's answer"});
  });

  test("an answer written for a question that has since changed is refused", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    const q = await only();
    await rejects(call(alice, "submitAnswer", {date: q.id, questionId: "not_this_one", answer: "A"}), "FAILED_PRECONDITION");
    await call(alice, "submitAnswer", {date: q.id, questionId: q.get("questionId"), answer: "A"});
    assert.deepEqual((await q.ref.get()).get("answeredBy"), [alice.uid]);
  });

  test("a half-answered question stays open 2 extra days, then the pair moves on", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    await call(alice, "submitAnswer", {date: (await only()).id, answer: "A"});
    for (let day = 1; day <= 2; day++) {
      await dayPasses();
      await assign();
      assert.equal((await todayDoc()).get("questionId"), "ev_001", `day ${day}`);
    }
    await dayPasses();
    await assign();
    const next = await todayDoc();
    assert.equal(next.get("questionId"), "ev_002");
    assert.deepEqual(next.get("answeredBy"), []);
  });

  test("answered after days nobody did: still 2 extra days from that answer", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    for (let day = 1; day <= 2; day++) {
      await dayPasses();
      await assign();
    }
    // Day 3 of the same question (carryDays 2): now Alice answers.
    await call(alice, "submitAnswer", {date: (await todayDoc()).id, answer: "A"});
    for (let day = 1; day <= 2; day++) {
      await dayPasses();
      await assign();
      const kept = await todayDoc();
      assert.equal(kept.get("questionId"), "ev_001", `extra day ${day}`);
      assert.deepEqual(kept.get("answeredBy"), [alice.uid]);
    }
    await dayPasses();
    await assign();
    assert.equal((await todayDoc()).get("questionId"), "ev_002");
  });

  test("a new pack starts fresh even if the last question went unanswered", async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assign();
    await dayPasses();
    await pairRef.update({questionPack: "deep"});
    await assign();
    assert.equal((await todayDoc()).get("questionId"), "dp_001");
  });

  test("the first question of a new pair sends no notice", async () => {
    await freshPair();
    await assign({silent: true});
    assert.deepEqual([...(await only()).get("notifiedUids")].sort(), [alice.uid, bob.uid].sort());
  });

  test("each partner hears about it in their own daytime, once", async () => {
    await freshPair();
    await db.doc(`users/${alice.uid}`).update({timezone: "Asia/Dhaka"});
    await db.doc(`users/${bob.uid}`).update({timezone: "Europe/London"});
    const pair = (await pairRef.get()).data();
    await pairRef.collection("dailyQuestions").doc("2026-06-01").set({
      questionId: "ev_001", text: "Q?", packId: "everyday", answeredBy: [], notifiedUids: [],
    });
    const q = () => pairRef.collection("dailyQuestions").doc("2026-06-01").get();

    // 03:00 in London, 08:00 in Dhaka: only the Dhaka partner is told.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-06-01T02:00:00Z")), 1);
    assert.deepEqual((await q()).get("notifiedUids"), [alice.uid]);
    // 08:00 in London: now the London partner too, and nobody twice.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-06-01T07:00:00Z")), 1);
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-06-01T08:00:00Z")), 0);
    assert.deepEqual([...(await q()).get("notifiedUids")].sort(), [alice.uid, bob.uid].sort());
  });

  test("questions from before per-member notices aren't announced again", async () => {
    await freshPair();
    const pair = (await pairRef.get()).data();
    await pairRef.collection("dailyQuestions").doc("2026-06-01").set({
      questionId: "ev_001", text: "Q?", packId: "everyday", answeredBy: [],
    });
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-06-01T09:00:00Z")), 0);
  });

  test("daytime is 07:00–21:59 in the person's own timezone", () => {
    // 01:30 UTC in winter: 07:30 in Dhaka, 01:30 in London.
    const t = new Date("2026-01-15T01:30:00Z");
    assert.equal(isDaytime("Asia/Dhaka", t), true);
    assert.equal(isDaytime("Europe/London", t), false);
    assert.equal(isDaytime("Europe/London", new Date("2026-01-15T21:59:00Z")), true);
    assert.equal(isDaytime("Europe/London", new Date("2026-01-15T22:00:00Z")), false);
  });

  test("quiet hours hold the notice back until they end, instead of dropping it", async () => {
    await freshPair();
    await db.doc(`users/${bob.uid}`).update({notificationPrefs: {quietHours: {start: 7, end: 9}}});
    const pair = (await pairRef.get()).data();
    await pairRef.collection("dailyQuestions").doc("2026-01-15").set({
      questionId: "ev_001", text: "Q?", packId: "everyday", answeredBy: [alice.uid], notifiedUids: [],
    });
    // 07:30 in London (winter, UTC+0): Bob is in his quiet hours.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T07:30:00Z")), 0);
    // 09:30: quiet hours are over, so now he hears about it.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T09:30:00Z")), 1);
  });

  test("evening reminder: once, to the one who hasn't answered, not right after the answer", async () => {
    await freshPair();
    const pair = (await pairRef.get()).data();
    const ref = pairRef.collection("dailyQuestions").doc("2026-01-15");
    const at = (iso) => Timestamp.fromDate(new Date(iso));
    await ref.set({
      questionId: "ev_001", text: "Q?", packId: "everyday", answeredBy: [alice.uid],
      notifiedUids: [alice.uid, bob.uid], lastAnswerAt: at("2026-01-15T10:00:00Z"),
    });
    // 18:30 in London: too early.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T18:30:00Z")), 0);
    // 19:30: Bob is reminded; Alice (answered) is not; and only once.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T19:30:00Z")), 1);
    assert.deepEqual((await ref.get()).get("remindedUids"), [bob.uid]);
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T20:30:00Z")), 0);

    // An answer just now (its own push went out): no reminder on top of it.
    await ref.update({remindedUids: [], lastAnswerAt: at("2026-01-15T19:00:00Z")});
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T19:30:00Z")), 0);
    // Nobody answered: no reminder at all.
    await ref.update({answeredBy: [], lastAnswerAt: FieldValue.delete()});
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-01-15T21:30:00Z")), 0);
  });

  test("no notice late at night, and none for someone who already answered", async () => {
    await freshPair();
    const pair = (await pairRef.get()).data();
    await pairRef.collection("dailyQuestions").doc("2026-06-01").set({
      questionId: "ev_001", text: "Q?", packId: "everyday", answeredBy: [alice.uid], notifiedUids: [],
    });
    // 23:00 in London.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-06-01T22:00:00Z")), 0);
    // 13:00 the same day: Bob is told; Alice already answered, so she is not.
    assert.equal(await notifyQuestionMembers(pairRef, pair, new Date("2026-06-01T12:00:00Z")), 1);
    const told = (await pairRef.collection("dailyQuestions").doc("2026-06-01").get()).get("notifiedUids");
    assert.deepEqual(told, [bob.uid]);
  });
});

describe("setQuestionPack", () => {
  beforeEach(async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
  });
  const today = async () => {
    const q = await pairRef.collection("dailyQuestions").get();
    assert.equal(q.size, 1);
    return q.docs[0];
  };

  test("nobody answered yet: today's question switches to the new pack, nobody is told twice", async () => {
    await assignQuestionForPair(pairRef, {force: true, silent: true});
    assert.equal((await today()).get("questionId"), "ev_001");
    const r = await call(alice, "setQuestionPack", {packId: "deep"});
    assert.equal(r.swapped, true);
    const q = await today();
    assert.equal(q.get("questionId"), "dp_001");
    assert.deepEqual([...q.get("notifiedUids")].sort(), [alice.uid, bob.uid].sort());
    const pair = (await pairRef.get()).data();
    assert.equal(pair.questionPack, "deep");
    // ev_001 went back to Everyday, so it isn't skipped.
    assert.deepEqual(pair.questionCursor, {everyday: 0, deep: 1});

    await call(alice, "setQuestionPack", {packId: "everyday"});
    assert.equal((await today()).get("questionId"), "ev_001");
  });

  test("someone already answered: today's stays, the new pack starts tomorrow", async () => {
    await assignQuestionForPair(pairRef, {force: true});
    await call(bob, "submitAnswer", {date: (await today()).id, answer: "B"});
    const r = await call(alice, "setQuestionPack", {packId: "deep"});
    assert.equal(r.swapped, false);
    assert.equal((await today()).get("questionId"), "ev_001");
    assert.equal((await pairRef.get()).data().questionPack, "deep");
  });

  test("Spicy needs both partners' 18+ confirmation, and says who to ask", async () => {
    await db.doc(`users/${alice.uid}`).update({ageConfirmed18: true});
    await assert.rejects(call(alice, "setQuestionPack", {packId: "spicy"}), (e) => {
      assert.equal(e.status, "FAILED_PRECONDITION");
      assert.match(e.message, /Bob needs to confirm/);
      return true;
    });
    await db.doc(`users/${bob.uid}`).update({ageConfirmed18: true});
    await call(bob, "setQuestionPack", {packId: "spicy"});
    assert.equal((await pairRef.get()).data().questionPack, "spicy");
  });

  test("packs that don't exist or don't fit the mode are refused", async () => {
    await rejects(call(alice, "setQuestionPack", {packId: "nope"}), "INVALID_ARGUMENT");
    await rejects(call(alice, "setQuestionPack", {packId: "bestFriends"}), "FAILED_PRECONDITION");
    await rejects(call(alice, "setQuestionPack", {packId: "spicy"}), "FAILED_PRECONDITION");
    assert.equal((await pairRef.get()).data().questionPack, undefined);
  });
});

describe("askAdultConfirm", () => {
  beforeEach(() => freshPair());
  // A timezone where it's day (or night) right now, so the test doesn't depend on the clock.
  const zones = ["Pacific/Kiritimati", "Asia/Tokyo", "Asia/Dhaka", "Europe/London", "America/New_York", "Pacific/Honolulu"];
  const zone = (day) => zones.find((z) => isDaytime(z) === day);

  test("asks once, from someone who confirmed, and never touches the user docs", async () => {
    await rejects(call(alice, "askAdultConfirm"), "FAILED_PRECONDITION");
    await db.doc(`users/${alice.uid}`).update({ageConfirmed18: true});
    await db.doc(`users/${bob.uid}`).update({timezone: zone(true)});

    assert.deepEqual(await call(alice, "askAdultConfirm"), {sent: true});
    assert.ok((await pairRef.get()).data().adultAskAt[alice.uid]);
    assert.equal((await db.doc(`users/${alice.uid}`).get()).data().adultAskAt, undefined);
    assert.deepEqual(await call(alice, "askAdultConfirm"), {sent: false, reason: "recent"});

    await db.doc(`users/${bob.uid}`).update({ageConfirmed18: true});
    assert.deepEqual(await call(alice, "askAdultConfirm"), {sent: false, reason: "already"});
  });

  test("not at the partner's night", async () => {
    await db.doc(`users/${alice.uid}`).update({ageConfirmed18: true});
    await db.doc(`users/${bob.uid}`).update({timezone: zone(false)});
    assert.deepEqual(await call(alice, "askAdultConfirm"), {sent: false, reason: "night"});
  });
});

describe("changing an answer", () => {
  beforeEach(async () => {
    await freshPair();
    await pairRef.update({questionPlan: QUESTION_PLAN});
    await assignQuestionForPair(pairRef, {force: true});
  });
  const today = async () => (await pairRef.collection("dailyQuestions").get()).docs[0];

  test("can be changed until the partner answers, and the new one is what gets revealed", async () => {
    const date = (await today()).id;
    await call(alice, "submitAnswer", {date, answer: "First try"});
    await call(alice, "submitAnswer", {date, answer: "Better answer"});
    assert.deepEqual((await today()).get("answeredBy"), [alice.uid]);
    const r = await call(bob, "submitAnswer", {date, answer: "Bob"});
    assert.equal(r.revealed, true);
    assert.equal((await today()).get("answers")[alice.uid], "Better answer");
  });

  test("can't be changed once both are revealed", async () => {
    const date = (await today()).id;
    await call(alice, "submitAnswer", {date, answer: "A"});
    await call(bob, "submitAnswer", {date, answer: "B"});
    await rejects(call(alice, "submitAnswer", {date, answer: "Changed"}), "FAILED_PRECONDITION");
    assert.equal((await today()).get("answers")[alice.uid], "A");
  });
});

describe("recentPair (saving memories after unpairing)", () => {
  beforeEach(() => freshPair());

  test("while paired: nothing to offer", async () => {
    assert.deepEqual(await call(alice, "recentPair"), {pair: null});
  });

  test("after unpairing, both get the old pair for 7 days, with the other's name", async () => {
    await call(alice, "unpair");
    const a = (await call(alice, "recentPair")).pair;
    const b = (await call(bob, "recentPair")).pair;
    assert.equal(a.pairId, pairId);
    assert.equal(a.partnerName, "Bob");
    assert.equal(b.partnerName, "Alice");
    const days = (a.until - Date.now()) / 86_400_000;
    assert.ok(days > 6.9 && days <= 7, `until is ${days} days away`);
  });

  test("once the 7 days are over: nothing", async () => {
    await call(alice, "unpair");
    // Every pair Alice left (earlier tests' too) is past its 7 days.
    const all = await db.collection("pairs").where("memberIds", "array-contains", alice.uid).get();
    for (const p of all.docs) {
      if (p.get("status") === "unpaired") await p.ref.update({deleteAfter: Timestamp.fromMillis(Date.now() - 1000)});
    }
    assert.deepEqual(await call(alice, "recentPair"), {pair: null});
  });
});

describe("goodnight reminder", () => {
  const {remindGoodnight} = require("../lib/chat.js");
  const remind = async (iso) => remindGoodnight(pairRef, (await pairRef.get()).data(), new Date(iso));
  /** Polls until [check] returns a truthy value (triggers run asynchronously). */
  async function eventually(check, ms = 15000) {
    const end = Date.now() + ms;
    for (;;) {
      const v = await check();
      if (v || Date.now() > end) return v;
      await new Promise((r) => setTimeout(r, 300));
    }
  }
  const zones = async () => (await pairRef.get()).get("memberTimezones") ?? {};
  /** Sets the profiles' timezones and waits for onUserTimezone to copy them. */
  async function livesIn(a, b) {
    await db.doc(`users/${alice.uid}`).update({timezone: a});
    await db.doc(`users/${bob.uid}`).update({timezone: b});
    const z = await eventually(async () => {
      const m = await zones();
      return m[alice.uid] === a && m[bob.uid] === b && m;
    });
    assert.deepEqual(z, {[alice.uid]: a, [bob.uid]: b});
  }

  test("each partner is nudged at 21:00 in their own timezone", async () => {
    await freshPair();
    await livesIn("Asia/Dhaka", "Europe/London");
    // 21:00 in Dhaka, 16:00 in London: only Alice.
    assert.equal(await remind("2026-06-01T15:00:00Z"), 1);
    // 21:00 in London, 02:00 in Dhaka: only Bob.
    assert.equal(await remind("2026-06-01T20:00:00Z"), 1);
    // 21:00 in neither.
    assert.equal(await remind("2026-06-01T12:00:00Z"), 0);
  });

  test("not once they've said goodnight on their own phone's date", async () => {
    await freshPair();
    await livesIn("Asia/Dhaka", "Europe/London");
    await pairRef.collection("goodnights").doc("2026-06-01").set({entries: {[alice.uid]: {message: "gn"}}});
    assert.equal(await remind("2026-06-01T15:00:00Z"), 0);
  });

  test("the timezones on the pair are what count, not a profile read", async () => {
    await freshPair();
    await livesIn("Europe/London", "Europe/London");
    // Only the pair doc says Dhaka: 21:00 there, 16:00 on the profile.
    await pairRef.update({[`memberTimezones.${alice.uid}`]: "Asia/Dhaka"});
    assert.equal(await remind("2026-06-01T15:00:00Z"), 1);
  });

  test("an older pair without them reads the profiles once and keeps them", async () => {
    await freshPair();
    await livesIn("Asia/Dhaka", "Europe/London");
    await pairRef.update({memberTimezones: FieldValue.delete()});
    assert.equal(await remind("2026-06-01T15:00:00Z"), 1);
    assert.deepEqual(await zones(), {[alice.uid]: "Asia/Dhaka", [bob.uid]: "Europe/London"});
  });

  test("a night you both said goodnight is counted once", async () => {
    await freshPair();
    const night = pairRef.collection("goodnights").doc("2026-06-02");
    const counted = async () => (await pairRef.get()).get("stats.goodnightsBoth") ?? 0;
    const start = await counted();
    await night.set({entries: {[alice.uid]: {message: "gn"}}});
    await night.set({entries: {[alice.uid]: {message: "gn"}, [bob.uid]: {message: "gn"}}});
    assert.equal(await eventually(async () => (await counted()) === start + 1), true);
    // An edit later doesn't count it again.
    await night.set({entries: {[alice.uid]: {message: "gn ❤️"}, [bob.uid]: {message: "gn"}}});
    await new Promise((r) => setTimeout(r, 1500));
    assert.equal(await counted(), start + 1);
  });
});

describe("deleteAccount", () => {
  test("the partner's replies lose the deleted person's words, and their reactions go", async () => {
    const carol = await signUp("carol");
    const dave = await signUp("dave");
    const ref = db.collection("pairs").doc();
    await ref.set({memberIds: [carol.uid, dave.uid], status: "active", mode: "couple", timezone: "Europe/London"});
    for (const u of [carol, dave]) await db.doc(`users/${u.uid}`).set({displayName: u.name, pairId: ref.id});
    const msg = (o) => ({type: "text", mediaPath: null, durationMs: 0, replyTo: null, reactions: {}, deletedAt: null,
      viewLimit: 0, views: 0, ttl: "never", createdAt: Timestamp.now(), ...o});
    const mine = await ref.collection("messages").add(msg({senderId: carol.uid, text: "a secret"}));
    const reply = await ref.collection("messages").add(msg({senderId: dave.uid, text: "ok",
      replyTo: {id: mine.id, senderId: carol.uid, preview: "a secret"}}));
    const liked = await ref.collection("messages").add(msg({senderId: dave.uid, text: "hi",
      reactions: {[carol.uid]: "❤️", [dave.uid]: "😂"}}));

    await call(carol, "deleteAccount");

    assert.equal((await mine.get()).exists, false);
    assert.equal((await reply.get()).get("replyTo.preview"), "🚫 Message deleted");
    assert.deepEqual((await liked.get()).get("reactions"), {[dave.uid]: "😂"});
  });
});

describe("emoji older phones can't draw", () => {
  test("notification preview choices stay with each token and legacy refresh does not weaken them", async () => {
    const a = await signUp("preview");
    const ack = await call(a, "registerFcmToken", {token: "preview-a", notificationPreview: "generic"});
    assert.equal(ack.notificationPreview, "generic");
    await call(a, "registerFcmToken", {token: "preview-b", notificationPreview: "name"});
    await call(a, "registerFcmToken", {token: "preview-a"});
    let device = (await db.doc(`devices/${a.uid}`).get()).data();
    assert.deepEqual(Object.fromEntries(device.notificationPreviews.map((p) => [p.token, p.mode])), {"preview-a": "generic", "preview-b": "name"});
    await call(a, "registerFcmToken", {token: "preview-a", notificationPreview: "full"});
    device = (await db.doc(`devices/${a.uid}`).get()).data();
    assert.equal(device.notificationPreviews.find((p) => p.token === "preview-a").mode, "full");
    await call(a, "registerFcmToken", {token: "preview-a", remove: true});
    device = (await db.doc(`devices/${a.uid}`).get()).data();
    assert.deepEqual(device.notificationPreviews, [{token: "preview-b", mode: "name"}]);
    await assert.rejects(call(a, "registerFcmToken", {token: "preview-b", notificationPreview: "bad"}));
    const b = await signUp("preview-other");
    await call(b, "registerFcmToken", {token: "preview-b", notificationPreview: "full"});
    assert.deepEqual((await db.doc(`devices/${a.uid}`).get()).get("notificationPreviews"), []);
  });
  test("a phone says which it lacks; its notifications swap only those", async () => {
    const {forPhone} = require("../lib/common.js");
    const a = await signUp("emoji");
    // Only table emoji are kept, each once.
    await call(a, "registerFcmToken", {token: "tok-emoji-1", missingEmoji: "🫠🫠🥹x😀"});
    const device = (await db.doc(`devices/${a.uid}`).get()).data();
    assert.equal(device.missingEmoji, "🫠🥹");
    assert.deepEqual(device.tokens, ["tok-emoji-1"]);
    const msg = forPhone({notification: {title: "Sagor 🫠", body: "hi 🥹 🩷"}, data: {body: "🫠!"}}, device.missingEmoji);
    // 🩷 is drawn on this phone: kept.
    assert.deepEqual(msg.notification, {title: "Sagor 😩", body: "hi 🥺 🩷"});
    assert.deepEqual(msg.data, {body: "😩!"});
    // A phone that draws them all gets the message untouched.
    const same = {notification: {title: "🫠", body: ""}};
    assert.equal(forPhone(same, ""), same);
  });
});

describe("calendar alarms", () => {
  test("only writes that move an alarm or a pop-up wake the phones", () => {
    const {alarmChanged} = require("../lib/shared.js");
    const e = {title: "Dinner", alarm: true, date: 1, remindMinutesBefore: 30};
    assert.equal(alarmChanged(undefined, e), true);
    assert.equal(alarmChanged(e, undefined), true);
    assert.equal(alarmChanged(e, {...e, remindMinutesBefore: 60}), true);
    assert.equal(alarmChanged(e, {...e, alarm: false}), true);
    // A note or a rating changes no alarm.
    assert.equal(alarmChanged(e, {...e, note: "bring flowers"}), false);
    // Without an alarm it still opens a pop-up at its time.
    const quiet = {...e, alarm: false};
    assert.equal(alarmChanged(quiet, {...quiet, date: 2}), true);
    assert.equal(alarmChanged(undefined, quiet), true);
    assert.equal(alarmChanged(quiet, {...quiet, place: "Luigi's"}), true);
    assert.equal(alarmChanged(quiet, {...quiet, ratings: {a: 5}}), false);
  });
});

describe("the hourly job reads little", () => {
  const {questionHour} = require("../lib/questions.js");
  const {countdownHour} = require("../lib/streaks.js");
  const {memberTimezonesOf} = require("../lib/common.js");
  beforeEach(() => freshPair());

  test("a pair without memberTimezones gets them from the profiles, once", async () => {
    await db.doc(`users/${alice.uid}`).update({timezone: "Asia/Dhaka"});
    await pairRef.update({memberTimezones: FieldValue.delete()});
    const tzs = await memberTimezonesOf(pairRef, (await pairRef.get()).data());
    assert.equal(tzs[alice.uid], "Asia/Dhaka");
    assert.equal((await pairRef.get()).get(`memberTimezones.${alice.uid}`), "Asia/Dhaka");
  });

  test("the daily question is assigned once; later hours skip the pair", async () => {
    const now = new Date();
    await pairRef.update({timezone: "Etc/GMT-14"}); // past 07:00 there almost always
    const pair = (await pairRef.get()).data();
    const hour = Number(new Intl.DateTimeFormat("en-GB", {hour: "numeric", hourCycle: "h23", timeZone: "Etc/GMT-14"}).format(now));
    if (hour < 7) return; // too early in that zone for a question (rare)
    await questionHour(pairRef, pair, now, {});
    const day = (await pairRef.get()).get("lastQuestionDate");
    assert.ok(day, "recorded");
    const q = await pairRef.collection("dailyQuestions").doc(day).get();
    assert.ok(q.exists);
    // Gone (as if deleted): the next hour trusts lastQuestionDate and reads nothing.
    await q.ref.delete();
    await questionHour(pairRef, (await pairRef.get()).data(), now, {});
    assert.equal((await pairRef.collection("dailyQuestions").doc(day).get()).exists, false);
  });

  test("countdown reminders use each member's timezone from the pair", async () => {
    // 08:00 in Dhaka, 03:00 in London.
    const now = new Date("2026-06-01T02:00:00Z");
    // As the app writes it: the day (dateKey) and its moment (date).
    const c = await pairRef.collection("countdowns").add({
      title: "Trip", dateKey: "2026-06-01", date: Timestamp.fromDate(new Date("2026-05-31T18:00:00Z")), remindDaysBefore: 1,
    });
    // Long past: not read by the morning job at all.
    await pairRef.collection("countdowns").add({
      title: "Old", dateKey: "2025-01-01", date: Timestamp.fromDate(new Date("2024-12-31T18:00:00Z")), remindDaysBefore: 0,
    });
    const pair = (await pairRef.get()).data();
    await countdownHour(pairRef, pair, now, {[alice.uid]: "Asia/Dhaka", [bob.uid]: "Europe/London"});
    const sent = (await c.get()).get("remindedFor") ?? {};
    assert.equal(sent[alice.uid], "2026-06-01:0");
    assert.equal(sent[bob.uid], undefined);
  });
});

describe("deleteItem (taking a sent item back)", () => {
  beforeEach(() => freshPair());

  async function sent(by, id, minutesAgo) {
    const createdAt = Timestamp.fromMillis(Date.now() - minutesAgo * 60_000);
    await pairRef.collection("items").doc(id).set({
      type: "note", senderId: by.uid, storagePath: null, thumbPath: null, caption: id, text: "hi",
      secret: false, revealedAt: null, reactions: {}, createdAt,
    });
    await pairRef.update({[`latestItemByUser.${by.uid}`]: {itemId: id, type: "note", thumbPath: null, caption: id, secret: false, sentAt: createdAt}});
  }

  test("the sender takes the newest back: the one before is the newest again", async () => {
    await sent(alice, "itemOne1", 10);
    await sent(alice, "itemTwo2", 1);
    await call(alice, "deleteItem", {itemId: "itemTwo2"});
    assert.equal((await pairRef.collection("items").doc("itemTwo2").get()).exists, false);
    const latest = (await pairRef.get()).get(`latestItemByUser.${alice.uid}`);
    assert.equal(latest.itemId, "itemOne1");
  });

  test("the last one taken back: nothing is the newest", async () => {
    await sent(alice, "itemOnly", 1);
    await call(alice, "deleteItem", {itemId: "itemOnly"});
    assert.equal((await pairRef.get()).get(`latestItemByUser.${alice.uid}`), undefined);
  });

  test("only the sender can take it back", async () => {
    await sent(alice, "itemMine", 1);
    await rejects(call(bob, "deleteItem", {itemId: "itemMine"}), "PERMISSION_DENIED");
    assert.equal((await pairRef.collection("items").doc("itemMine").get()).exists, true);
  });
});
