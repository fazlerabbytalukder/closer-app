// Firestore security rules (../firestore.rules), against the emulator.
// Run from the repo root: tool/test_rules.sh
import assert from "node:assert/strict";
import {readFileSync} from "node:fs";
import {after, before, beforeEach, describe, test} from "node:test";
import {assertFails, assertSucceeds, initializeTestEnvironment} from "@firebase/rules-unit-testing";
import {
  addDoc,
  arrayRemove,
  arrayUnion,
  collection,
  deleteDoc,
  deleteField,
  doc,
  getDoc,
  getDocs,
  query,
  orderBy,
  documentId,
  limit,
  startAt,
  startAfter,
  increment,
  serverTimestamp,
  setDoc,
  Timestamp,
  updateDoc,
} from "firebase/firestore";

const PAIR = "p1";
let env;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: "demo-duosy-rules",
    firestore: {rules: readFileSync(new URL("../firestore.rules", import.meta.url), "utf8")},
  });
});

after(() => env?.cleanup());

const alice = () => env.authenticatedContext("alice").firestore();
const bob = () => env.authenticatedContext("bob").firestore();
const eve = () => env.authenticatedContext("eve").firestore();
const nobody = () => env.unauthenticatedContext().firestore();

function textMessage(senderId, extra = {}) {
  return {
    senderId,
    type: "text",
    text: "hi",
    mediaPath: null,
    durationMs: 0,
    replyTo: null,
    reactions: {},
    deletedAt: null,
    viewLimit: 0,
    views: 0,
    ttl: "day",
    createdAt: serverTimestamp(),
    ...extra,
  };
}

function question(authorUid, extra = {}) {
  return {
    authorUid,
    text: "My favourite season?",
    options: ["Spring", "Summer", "Autumn", "Winter"],
    answer: 2,
    createdAt: serverTimestamp(),
    ...extra,
  };
}

beforeEach(async () => {
  await env.clearFirestore();
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, `pairs/${PAIR}`), {memberIds: ["alice", "bob"], status: "active", mode: "couple"});
    await setDoc(doc(db, "users/alice"), {displayName: "Alice", pairId: PAIR});
    await setDoc(doc(db, "users/bob"), {displayName: "Bob", pairId: PAIR});
    await setDoc(doc(db, "users/eve"), {displayName: "Eve", pairId: null});
    await setDoc(doc(db, `pairs/${PAIR}/messages/m1`), {...textMessage("alice"), createdAt: new Date()});
    await setDoc(doc(db, `pairs/${PAIR}/calls/c1`), {callerId: "alice", calleeId: "bob", status: "ringing"});
    await setDoc(doc(db, `pairs/${PAIR}/games/g1`), {status: "subjectTurn"});
    await setDoc(doc(db, `pairs/${PAIR}/games/g1/private/answers`), {answers: [1, 2, 3]});
    await setDoc(doc(db, `pairs/${PAIR}/myQuestions/q1`), {...question("alice"), createdAt: new Date()});
  });
});

describe("users", () => {
  test("you and your partner can read your profile, others can't", async () => {
    await assertSucceeds(getDoc(doc(alice(), "users/alice")));
    await assertSucceeds(getDoc(doc(bob(), "users/alice")));
    await assertFails(getDoc(doc(eve(), "users/alice")));
    await assertFails(getDoc(doc(nobody(), "users/alice")));
  });

  test("nobody can put themselves in a pair", async () => {
    await assertFails(updateDoc(doc(eve(), "users/eve"), {pairId: PAIR}));
    await assertSucceeds(updateDoc(doc(eve(), "users/eve"), {displayName: "Evelyn"}));
  });

  test("you can't edit someone else's profile", async () => {
    await assertFails(updateDoc(doc(bob(), "users/alice"), {displayName: "Hacked"}));
  });
});

describe("pairs", () => {
  test("only members read the pair", async () => {
    await assertSucceeds(getDoc(doc(alice(), `pairs/${PAIR}`)));
    await assertFails(getDoc(doc(eve(), `pairs/${PAIR}`)));
  });

  test("members change settings, not membership", async () => {
    await assertSucceeds(updateDoc(doc(alice(), `pairs/${PAIR}`), {mode: "friends"}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}`), {memberIds: ["alice", "eve"]}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}`), {status: "ended"}));
    await assertFails(updateDoc(doc(eve(), `pairs/${PAIR}`), {mode: "friends"}));
  });

  test("the removed pet feature can't be written any more", async () => {
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}`), {pet: {species: "fox", name: "Ziggy"}}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}`), {home: {spent: 0}}));
  });

  test("the disappearing setting belongs to whoever set it", async () => {
    await assertSucceeds(updateDoc(doc(alice(), `pairs/${PAIR}`), {chatTtl: "week", chatTtlBy: "alice"}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}`), {chatTtl: "never", chatTtlBy: "bob"}));
  });
});

describe("messages", () => {
  test("only members read messages", async () => {
    await assertSucceeds(getDoc(doc(bob(), `pairs/${PAIR}/messages/m1`)));
    await assertFails(getDoc(doc(eve(), `pairs/${PAIR}/messages/m1`)));
  });

  test("you send as yourself only", async () => {
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/messages/m2`), textMessage("alice")));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/m3`), textMessage("bob")));
    await assertFails(setDoc(doc(eve(), `pairs/${PAIR}/messages/m4`), textMessage("eve")));
  });

  test("no empty texts, no fake reactions or call lines", async () => {
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/m2`), textMessage("alice", {text: ""})));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/m3`), textMessage("alice", {reactions: {bob: "❤️"}})));
    await assertFails(
      setDoc(doc(alice(), `pairs/${PAIR}/messages/m4`), textMessage("alice", {type: "event", event: "call", text: "ended"})),
    );
  });

  test("photos picked together carry their album (photos only, well-formed)", async () => {
    const photo = (album) =>
      textMessage("alice", {type: "photo", text: "", mediaPath: `pairs/${PAIR}/media/alice/p1.jpg`, album});
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/messages/a1`), photo("k3x9q2abcd.0")));
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/messages/a2`), photo("k3x9q2abcd.9")));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/a3`), photo("no-dots")));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/a4`), photo("x.1")));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/a5`), photo({id: "k3x9q2abcd"})));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/a6`), textMessage("alice", {album: "k3x9q2abcd.0"})));
  });

  test("media shows at once as uploading, then only its sender fills in the file", async () => {
    const path = (p) => doc(alice(), `pairs/${PAIR}/messages/${p}`);
    const up = (extra) => textMessage("alice", {type: "photo", text: "", uploading: true, ...extra});
    await assertSucceeds(setDoc(path("u1"), up({})));
    await assertSucceeds(setDoc(path("u2"), up({type: "snap", viewLimit: 1})));
    await assertSucceeds(setDoc(path("u3"), up({type: "voice", durationMs: 3000})));
    // Not on text, not with a file already, only `true`.
    await assertFails(setDoc(path("u4"), up({type: "text", text: "hi"})));
    await assertFails(setDoc(path("u5"), up({mediaPath: `pairs/${PAIR}/media/alice/p1.jpg`})));
    await assertFails(setDoc(path("u6"), up({uploading: false})));
    // No file and not uploading: still refused.
    await assertFails(setDoc(path("u7"), textMessage("alice", {type: "photo", text: ""})));

    // The partner can't fill it in, open the snap yet, or delete it.
    const file = {mediaPath: `pairs/${PAIR}/media/alice/u1.jpg`, uploading: deleteField()};
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/u1`), file));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/u2`), {views: 1}));
    await assertFails(deleteDoc(doc(bob(), `pairs/${PAIR}/messages/u1`)));
    // The sender: the file only, a valid one of their own, uploading gone.
    await assertFails(updateDoc(path("u1"), {...file, text: "sneaky"}));
    await assertFails(updateDoc(path("u1"), {mediaPath: `pairs/${PAIR}/media/bob/u1.jpg`, uploading: deleteField()}));
    await assertFails(updateDoc(path("u1"), {mediaPath: `pairs/${PAIR}/media/alice/u1.jpg`}));
    await assertSucceeds(updateDoc(path("u1"), file));
    // Filled in: no second time, and it can't be deleted as "uploading".
    await assertFails(updateDoc(path("u1"), {mediaPath: `pairs/${PAIR}/media/alice/x.jpg`}));
    await assertFails(deleteDoc(path("u1")));
    // A stopped upload: its sender takes it back.
    await assertSucceeds(deleteDoc(path("u3")));
    // Once the snap's video is up, the partner opens it.
    await assertSucceeds(updateDoc(path("u2"), {mediaPath: `pairs/${PAIR}/media/alice/u2.mp4`, uploading: deleteField()}));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/messages/u2`), {views: increment(1)}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/u2`), {views: increment(1)}));
  });

  test("an ended pair can't send", async () => {
    await env.withSecurityRulesDisabled((ctx) => updateDoc(doc(ctx.firestore(), `pairs/${PAIR}`), {status: "ended"}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/messages/m2`), textMessage("alice")));
  });

  test("each member sets only their own reaction", async () => {
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/messages/m1`), {"reactions.bob": "❤️"}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/m1`), {"reactions.alice": "❤️"}));
  });

  test("only the sender deletes (unsends) a message", async () => {
    const unsend = {text: "", mediaPath: null, deletedAt: serverTimestamp()};
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/m1`), unsend));
    await assertSucceeds(updateDoc(doc(alice(), `pairs/${PAIR}/messages/m1`), unsend));
  });

  test("the partner can't edit your text", async () => {
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/m1`), {text: "changed"}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}/messages/m1`), {text: "changed"}));
  });

  test("timed messages can't be deleted by hand", async () => {
    await assertFails(deleteDoc(doc(alice(), `pairs/${PAIR}/messages/m1`)));
  });
});

describe("chat state", () => {
  test("you write only your own", async () => {
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {readAt: serverTimestamp()}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/bob`), {readAt: serverTimestamp()}));
    // Read up to a message's time, never ahead of the clock.
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {readAt: Timestamp.fromMillis(Date.now() - 60000)}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {readAt: Timestamp.fromMillis(Date.now() + 3600000)}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {other: 1}));
    // Seen "after viewing" messages hidden for her alone (left while he stayed).
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {hidden: ['m1', 'm2']}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {hidden: 'm1'}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {hidden: Array.from({length: 501}, (_, i) => `m${i}`)}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/bob`), {hidden: ['m1']}, {merge: true}));
  });
});

describe("calls", () => {
  test("members follow a call; nobody writes it from the app", async () => {
    await assertSucceeds(getDoc(doc(bob(), `pairs/${PAIR}/calls/c1`)));
    await assertFails(getDoc(doc(eve(), `pairs/${PAIR}/calls/c1`)));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/calls/c1`), {status: "accepted"}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/calls/c2`), {callerId: "alice", calleeId: "bob", status: "ringing"}));
  });
});

describe("my questions", () => {
  test("only the author sees them (the partner meets them in a game)", async () => {
    await assertSucceeds(getDoc(doc(alice(), `pairs/${PAIR}/myQuestions/q1`)));
    await assertFails(getDoc(doc(bob(), `pairs/${PAIR}/myQuestions/q1`)));
    await assertFails(getDoc(doc(eve(), `pairs/${PAIR}/myQuestions/q1`)));
  });

  test("a valid question can be written, as yourself", async () => {
    await assertSucceeds(setDoc(doc(bob(), `pairs/${PAIR}/myQuestions/q2`), question("bob")));
    await assertFails(setDoc(doc(bob(), `pairs/${PAIR}/myQuestions/q3`), question("alice")));
  });

  test("bad questions are refused", async () => {
    const path = `pairs/${PAIR}/myQuestions/q2`;
    await assertFails(setDoc(doc(bob(), path), question("bob", {options: ["Only one"], answer: 0})));
    await assertFails(setDoc(doc(bob(), path), question("bob", {options: ["a", "b", "c", "d", "e"], answer: 0})));
    await assertFails(setDoc(doc(bob(), path), question("bob", {answer: 4})));
    await assertFails(setDoc(doc(bob(), path), question("bob", {text: "x".repeat(141)})));
    await assertFails(setDoc(doc(bob(), path), question("bob", {options: ["", "b"], answer: 0})));
    await assertFails(setDoc(doc(bob(), path), question("bob", {extra: true})));
  });

  test("only the author edits or deletes", async () => {
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/myQuestions/q1`), {answer: 0}));
    await assertFails(deleteDoc(doc(bob(), `pairs/${PAIR}/myQuestions/q1`)));
    await assertSucceeds(updateDoc(doc(alice(), `pairs/${PAIR}/myQuestions/q1`), {answer: 0}));
    await assertSucceeds(deleteDoc(doc(alice(), `pairs/${PAIR}/myQuestions/q1`)));
  });
});

describe("games", () => {
  test("members read a game, but never the hidden answers", async () => {
    await assertSucceeds(getDoc(doc(bob(), `pairs/${PAIR}/games/g1`)));
    await assertFails(getDoc(doc(bob(), `pairs/${PAIR}/games/g1/private/answers`)));
    await assertFails(getDoc(doc(alice(), `pairs/${PAIR}/games/g1/private/answers`)));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/games/g1`), {status: "done"}));
  });
});

describe("time capsules", () => {
  async function seedCapsule(id, unlockAt) {
    await env.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      await setDoc(doc(db, `pairs/${PAIR}/capsules/${id}`), {
        kind: "letter", authorId: "alice", forUid: "bob", title: "For later", surpriseType: null,
        createdAt: new Date(), unlockAt, openedAt: null, notified: false,
      });
      await setDoc(doc(db, `pairs/${PAIR}/capsules/${id}/content/main`), {text: "secret", photoPath: null, giftId: null});
    });
  }

  test("the letter stays sealed until it unlocks", async () => {
    await seedCapsule("later", new Date(Date.now() + 86_400_000));
    await assertSucceeds(getDoc(doc(bob(), `pairs/${PAIR}/capsules/later`)));
    await assertFails(getDoc(doc(bob(), `pairs/${PAIR}/capsules/later/content/main`)));
    await assertSucceeds(getDoc(doc(alice(), `pairs/${PAIR}/capsules/later/content/main`)));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/capsules/later`), {openedAt: serverTimestamp()}));
  });

  test("once unlocked, the receiver reads and opens it", async () => {
    await seedCapsule("now", new Date(Date.now() - 60_000));
    await assertSucceeds(getDoc(doc(bob(), `pairs/${PAIR}/capsules/now/content/main`)));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/capsules/now`), {openedAt: serverTimestamp()}));
    await assertFails(getDoc(doc(eve(), `pairs/${PAIR}/capsules/now/content/main`)));
  });

  test("you can't move the unlock date or write as your partner", async () => {
    await seedCapsule("later", new Date(Date.now() + 86_400_000));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/capsules/later`), {unlockAt: new Date()}));
    await assertFails(
      setDoc(doc(bob(), `pairs/${PAIR}/capsules/fake`), {
        kind: "letter", authorId: "alice", forUid: "bob", title: "x", surpriseType: null,
        createdAt: serverTimestamp(), unlockAt: new Date(), openedAt: null, notified: false,
      }),
    );
  });
});

describe("function-only data", () => {
  test("invites, devices and entitlements stay closed", async () => {
    await assertFails(getDoc(doc(alice(), "invites/ABC123")));
    await assertFails(setDoc(doc(alice(), "invites/ABC123"), {pairId: PAIR}));
    await assertFails(getDoc(doc(alice(), "devices/alice")));
    await assertFails(setDoc(doc(alice(), "entitlements/alice"), {premium: true}));
  });
});

describe("day keys (all-day dates both partners read the same)", () => {
  test("a to-do may carry its due day as a key", async () => {
    const todo = {listId: "", text: "Book tickets", assignee: null, due: new Date(2026, 11, 25),
      dueKey: "2026-12-25", doneBy: null, doneAt: null, createdBy: "alice", createdAt: serverTimestamp()};
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/todos/t1`), todo));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/todos/t2`), {...todo, dueKey: "25/12/2026"}));
  });

  test("an event may carry its end day as a key", async () => {
    const event = {title: "Trip", date: new Date(2026, 11, 25), dateKey: "2026-12-25",
      endDate: new Date(2026, 11, 27), endDateKey: "2026-12-27", createdBy: "alice",
      createdAt: serverTimestamp(), updatedAt: serverTimestamp()};
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/c1`), event));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/c2`), {...event, endDateKey: "soon"}));
    // Rings as an alarm on both phones.
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/c4`), {...event, alarm: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/c5`), {...event, alarm: "yes"}));
  });

  test("a to-do the reminder job has marked can still be ticked off", async () => {
    const todo = {listId: "", text: "Book tickets", assignee: null, due: new Date(2026, 11, 25),
      dueKey: "2026-12-25", doneBy: null, doneAt: null, createdBy: "alice", createdAt: new Date(),
      remindedFor: {alice: "2026-12-25"}};
    await env.withSecurityRulesDisabled((ctx) => setDoc(doc(ctx.firestore(), `pairs/${PAIR}/todos/t9`), todo));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/todos/t9`), {doneBy: "bob", doneAt: new Date()}));
  });

  test("a phone may say it's on a call", async () => {
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {inCallAt: serverTimestamp()}, {merge: true}));
    // A leftover inCallUntil (one older build) doesn't block writes, and can be cleared.
    await env.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), `pairs/${PAIR}/chatState/alice`), {inCallUntil: new Date()}, {merge: true});
    });
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {openUntil: new Date()}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {inCallUntil: new Date(Date.now() + 3_600_000)}, {merge: true}));
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {inCallUntil: null}, {merge: true}));
    // Other fields still write while the mark stands.
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {openUntil: new Date()}, {merge: true}));
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {readAt: serverTimestamp()}, {merge: true}));
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {inCallAt: null}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {inCallAt: new Date(Date.now() + 3_600_000)}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/bob`), {inCallAt: serverTimestamp()}, {merge: true}));
  });

  test("an event the reminder job has marked can still be edited", async () => {
    const event = {title: "Trip", date: new Date(2026, 11, 25), dateKey: "2026-12-25", createdBy: "alice",
      createdAt: new Date(), updatedAt: new Date(), remindedFor: {alice: "2026-12-25:1"}};
    await env.withSecurityRulesDisabled((ctx) => setDoc(doc(ctx.firestore(), `pairs/${PAIR}/countdowns/c3`), event));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/countdowns/c3`), {title: "Beach trip"}));
    // The job's marks: kept or dropped by an edit, never written by the app.
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/countdowns/c3`), {remindedFor: {bob: "2026-12-25:1"}}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/countdowns/c3`), {lastRemindedFor: "x"}));
    const {remindedFor: _, ...fresh} = event;
    await assertSucceeds(setDoc(doc(bob(), `pairs/${PAIR}/countdowns/c3`), fresh));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/c6`), event));
  });

  test("an event's next reminder can't be long past", async () => {
    const event = {title: "Call", date: new Date(Date.now() + 3_600_000), createdBy: "alice",
      createdAt: serverTimestamp(), updatedAt: serverTimestamp()};
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/r1`),
      {...event, nextRemindAt: new Date(Date.now() + 600_000)}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/countdowns/r2`),
      {...event, nextRemindAt: new Date(Date.now() - 3 * 86_400_000)}));
  });
});

describe("reasons queue", () => {
  test("the author moves a sealed reason up, never open and never for someone else", async () => {
    const soon = (h) => Timestamp.fromMillis(Date.now() + h * 3_600_000);
    await env.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      await setDoc(doc(db, `pairs/${PAIR}/capsules/r2`), {authorId: "alice", forUid: "bob", kind: "reason", unlockAt: soon(48), createdAt: new Date()});
      await setDoc(doc(db, `pairs/${PAIR}/capsules/l1`), {authorId: "alice", forUid: "bob", kind: "letter", unlockAt: soon(48), createdAt: new Date()});
    });
    await assertSucceeds(updateDoc(doc(alice(), `pairs/${PAIR}/capsules/r2`), {unlockAt: soon(24)}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}/capsules/r2`), {unlockAt: soon(-1)}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}/capsules/r2`), {unlockAt: soon(72)}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/capsules/r2`), {unlockAt: soon(12)}));
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}/capsules/l1`), {unlockAt: soon(24)}));
  });
});

describe("chat state by the server's clock", () => {
  test("openAt and typingAt are the server's now, or cleared", async () => {
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {openAt: serverTimestamp(), typingAt: serverTimestamp()}, {merge: true}));
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {readAt: serverTimestamp()}, {merge: true}));
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {openAt: null}, {merge: true}));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/chatState/alice`), {openAt: new Date(Date.now() + 3_600_000)}, {merge: true}));
  });
});

describe("chat housekeeping", () => {
  test("a reply quotes someone in this pair", async () => {
    await assertSucceeds(addDoc(collection(alice(), `pairs/${PAIR}/messages`),
      textMessage("alice", {replyTo: {id: "m1", senderId: "alice", preview: "hi"}})));
    await assertFails(addDoc(collection(alice(), `pairs/${PAIR}/messages`),
      textMessage("alice", {replyTo: {id: "m1", senderId: "eve", preview: "hi"}})));
  });

  test("an ended pair can't clear 'after viewing' messages", async () => {
    await env.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), `pairs/${PAIR}/messages/v1`), {...textMessage("alice"), ttl: "viewed", createdAt: new Date()});
      await setDoc(doc(ctx.firestore(), `pairs/${PAIR}/messages/v2`), {...textMessage("alice"), ttl: "viewed", createdAt: new Date()});
    });
    await assertSucceeds(deleteDoc(doc(bob(), `pairs/${PAIR}/messages/v1`)));
    await env.withSecurityRulesDisabled((ctx) => updateDoc(doc(ctx.firestore(), `pairs/${PAIR}`), {status: "ended"}));
    await assertFails(deleteDoc(doc(bob(), `pairs/${PAIR}/messages/v2`)));
  });
});

describe("wish photos", () => {
  const wish = (photoPath) => ({title: "Trip", category: "travel", note: "", url: "", price: "", photoPath,
    ownerUid: null, createdBy: "alice", doneAt: null, createdAt: serverTimestamp()});

  test("a wish may only get a photo from its editor's own uploads", async () => {
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/wishes/w1`), wish(`pairs/${PAIR}/media/alice/a1.jpg`)));
    // Pointing at the partner's photo would let deleting the wish delete it.
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/wishes/w2`), wish(`pairs/${PAIR}/media/bob/b1.jpg`)));
  });

  test("the partner edits a shared wish: the photo stays, or becomes one of theirs", async () => {
    await setDoc(doc(alice(), `pairs/${PAIR}/wishes/w3`), wish(`pairs/${PAIR}/media/alice/a1.jpg`));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/wishes/w3`), {note: "yes!"}));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/wishes/w3`), {photoPath: `pairs/${PAIR}/media/bob/b2.jpg`}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/wishes/w3`), {photoPath: `pairs/${PAIR}/media/alice/a9.jpg`}));
  });
});

describe("snaps and voice notes in 'after viewing' chats", () => {
  const seed = (id, data) => env.withSecurityRulesDisabled((ctx) =>
    setDoc(doc(ctx.firestore(), `pairs/${PAIR}/messages/${id}`), {...textMessage("alice"), createdAt: new Date(), ...data}));
  const save = {ttl: "never", saved: true, savedBy: "bob", savedFrom: "viewed"};

  test("a snap opened its last time can't be saved", async () => {
    await seed("s1", {type: "snap", mediaPath: `pairs/${PAIR}/media/alice/s1.jpg`, viewLimit: 1, views: 1, ttl: "viewed"});
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/s1`), save));
    await seed("s2", {type: "snap", mediaPath: `pairs/${PAIR}/media/alice/s2.jpg`, viewLimit: 2, views: 1, ttl: "viewed"});
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/messages/s2`), save));
  });

  test("only the recipient marks a voice note played", async () => {
    await seed("v1", {type: "voice", mediaPath: `pairs/${PAIR}/audio/alice/v1.m4a`, durationMs: 3000, ttl: "viewed"});
    await assertFails(updateDoc(doc(alice(), `pairs/${PAIR}/messages/v1`), {played: true}));
    await assertFails(updateDoc(doc(bob(), `pairs/${PAIR}/messages/v1`), {played: true, text: "x"}));
    await assertSucceeds(updateDoc(doc(bob(), `pairs/${PAIR}/messages/v1`), {played: true}));
  });
});

describe("a message deleted for one of them only", () => {
  const seed = (id, data = {}) => env.withSecurityRulesDisabled((ctx) =>
    setDoc(doc(ctx.firestore(), `pairs/${PAIR}/messages/${id}`), {...textMessage("alice"), createdAt: new Date(), ...data}));
  const at = (who, id) => doc(who, `pairs/${PAIR}/messages/${id}`);

  test("either member hides it for themselves and takes it back", async () => {
    await seed("h1");
    await assertSucceeds(updateDoc(at(bob(), "h1"), {hiddenFor: arrayUnion("bob")}));
    await assertSucceeds(updateDoc(at(alice(), "h1"), {hiddenFor: arrayUnion("alice")}));
    await assertSucceeds(updateDoc(at(bob(), "h1"), {hiddenFor: arrayRemove("bob")}));
    // A saved one too, and it can still be deleted for both after.
    await seed("h2", {ttl: "never", saved: true, savedBy: "bob", savedFrom: "day", hiddenFor: ["bob"]});
    await assertSucceeds(updateDoc(at(alice(), "h2"), {hiddenFor: arrayUnion("alice")}));
    await assertSucceeds(updateDoc(at(alice(), "h2"), {text: "", mediaPath: null, deletedAt: serverTimestamp(),
      ttl: "day", saved: deleteField(), savedBy: deleteField(), savedFrom: deleteField()}));
  });

  test("never for the other one, and nothing else changes with it", async () => {
    await seed("h3", {hiddenFor: ["alice"]});
    await assertFails(updateDoc(at(bob(), "h3"), {hiddenFor: arrayRemove("alice")}));
    await assertFails(updateDoc(at(bob(), "h3"), {hiddenFor: ["bob"]}));
    await assertFails(updateDoc(at(bob(), "h3"), {hiddenFor: ["alice", "x"]}));
    await assertFails(updateDoc(at(bob(), "h3"), {hiddenFor: "bob"}));
    await assertFails(updateDoc(at(bob(), "h3"), {hiddenFor: arrayUnion("bob"), text: "changed"}));
    await seed("h4");
    await assertFails(updateDoc(at(bob(), "h4"), {hiddenFor: arrayUnion("alice")}));
  });
});

describe("shrines", () => {
  const shrine = (extra = {}) => ({
    title: "For you",
    theme: "rose",
    coverPath: null,
    photos: [],
    favorites: [],
    messages: [],
    pinnedItemIds: [],
    updatedAt: serverTimestamp(),
    ...extra,
  });

  test("photos must be this pair's own files", async () => {
    const mine = `pairs/${PAIR}/media/alice/a1.jpg`;
    await assertSucceeds(setDoc(doc(alice(), `pairs/${PAIR}/shrines/alice`), shrine({coverPath: mine, photos: [mine, mine]})));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/shrines/alice`), shrine({coverPath: "pairs/p2/media/carol/c1.jpg"})));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/shrines/alice`), shrine({photos: [mine, "exports/eve/all.zip"]})));
    await assertFails(setDoc(doc(alice(), `pairs/${PAIR}/shrines/alice`), shrine({photos: [mine, mine, mine, mine, mine, mine, mine, mine, "x"]})));
  });
});

describe("private chat stars", () => {
  const path = `users/alice/chatStars/${PAIR}/messages/m1`;
  test("only the owner reads and writes their pointers", async () => {
    await assertSucceeds(setDoc(doc(alice(), path), {starredAt: serverTimestamp()}));
    await assertSucceeds(getDoc(doc(alice(), path)));
    await assertSucceeds(getDocs(collection(alice(), `users/alice/chatStars/${PAIR}/messages`)));
    await assertFails(getDocs(collection(bob(), `users/alice/chatStars/${PAIR}/messages`)));
    for (const db of [bob(), eve(), nobody()]) {
      await assertFails(getDoc(doc(db, path)));
      await assertFails(setDoc(doc(db, path), {starredAt: serverTimestamp()}));
      await assertFails(deleteDoc(doc(db, path)));
    }
    await assertSucceeds(updateDoc(doc(alice(), path), {starredAt: serverTimestamp()}));
    await assertSucceeds(deleteDoc(doc(alice(), path)));
  });
  test("same-account clients share stars while the partner keeps an independent set", async () => {
    const writer = alice();
    const secondClient = alice();
    const source = doc(writer, `pairs/${PAIR}/messages/m1`);
    const before = (await getDoc(source)).data();
    await assertSucceeds(setDoc(doc(writer, path), {starredAt: serverTimestamp()}));
    const synced = await assertSucceeds(getDoc(doc(secondClient, path)));
    assert.deepEqual(Object.keys(synced.data()), ['starredAt']);
    const partnerPath = `users/bob/chatStars/${PAIR}/messages/m1`;
    await assertSucceeds(setDoc(doc(bob(), partnerPath), {starredAt: serverTimestamp()}));
    await assertSucceeds(deleteDoc(doc(secondClient, path)));
    assert.equal((await getDoc(doc(writer, path))).exists(), false);
    assert.equal((await assertSucceeds(getDoc(doc(bob(), partnerPath)))).exists(), true);
    assert.deepEqual((await getDoc(source)).data(), before);
  });
  test("a star cannot copy content or change its timestamp arbitrarily", async () => {
    for (const extra of [{text: 'secret'}, {mediaPath: 'secret.jpg'}, {ttl: 'never'}]) {
      await assertFails(setDoc(doc(alice(), path), {starredAt: serverTimestamp(), ...extra}));
    }
    await assertFails(setDoc(doc(alice(), path), {}));
    await assertFails(setDoc(doc(alice(), path), {starredAt: Timestamp.fromMillis(1)}));
    await assertFails(setDoc(doc(alice(), `users/alice/chatStars/${PAIR}/messages/missing`), {starredAt: serverTimestamp()}));
  });
  for (const extra of [{type: 'snap'}, {type: 'event'}, {deletedAt: new Date()}, {uploading: true}, {hiddenFor: ['alice']}]) {
    test(`rejects unavailable source ${JSON.stringify(extra)}`, async () => {
      await env.withSecurityRulesDisabled(ctx => updateDoc(doc(ctx.firestore(), `pairs/${PAIR}/messages/m1`), extra));
      await assertFails(setDoc(doc(alice(), path), {starredAt: serverTimestamp()}));
    });
  }
  test("an ended pair cannot read or add stars, but its owner can remove them", async () => {
    await assertSucceeds(setDoc(doc(alice(), path), {starredAt: serverTimestamp()}));
    await env.withSecurityRulesDisabled(ctx => updateDoc(doc(ctx.firestore(), `pairs/${PAIR}`), {status: 'ended'}));
    await assertFails(getDoc(doc(alice(), path)));
    await assertFails(setDoc(doc(alice(), path), {starredAt: serverTimestamp()}));
    await assertSucceeds(deleteDoc(doc(alice(), path)));
  });
});


describe("chat history cursors", () => {
  test("same-second nanoseconds and ID ties paginate without skipping messages", async () => {
    await env.withSecurityRulesDisabled(async ctx => {
      const db = ctx.firestore();
      await deleteDoc(doc(db, `pairs/${PAIR}/messages/m1`));
      for (const [id, nanos] of [['z', 125000], ['b', 124000], ['a', 124000], ['old', 123000]]) {
        await setDoc(doc(db, `pairs/${PAIR}/messages/${id}`), {...textMessage('alice'), createdAt: new Timestamp(10, nanos)});
      }
    });
    const base = query(collection(alice(), `pairs/${PAIR}/messages`), orderBy('createdAt', 'desc'), orderBy(documentId(), 'desc'));
    const first = await assertSucceeds(getDocs(query(base, startAt(new Timestamp(10, 125000), 'z'), limit(2))));
    const last = first.docs.at(-1);
    const second = await assertSucceeds(getDocs(query(base, startAfter(last.data().createdAt, last.id), limit(2))));
    const ids = [...first.docs, ...second.docs].map(d => d.id).join(',');
    if (ids !== 'z,b,a,old') throw new Error(`Incorrect pagination: ${ids}`);
  });
});
