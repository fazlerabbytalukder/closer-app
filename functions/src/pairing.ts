/**
 * Pairing (F1): invites, accepting, unpairing.
 */
import {randomInt} from "node:crypto";
import {onCall} from "firebase-functions/v2/https";
import {
  db,
  CALLABLE_OPTS,
  FieldValue,
  Timestamp,
  PairDoc,
  PairMode,
  UserDoc,
  requireAuth,
  userError,
  safeTz,
  localDateKey,
  addDays,
  firstName,
  notify,
  sendWidgetData,
  logger,
  MONETIZATION_ENABLED,
} from "./common";

/** Relationship labels, keep in sync with RelationLabel in models.dart. */
const LABELS: Record<PairMode, string[]> = {
  couple: ["girlfriend", "boyfriend", "partner", "wife", "husband", "fiance"],
  friends: ["best_friend", "bff", "bestie", "sibling"],
};
import {readPairPremium} from "./premium";
import {initialStreak, INITIAL_PLANT, readStreak} from "./streaks";
import {assignQuestionForPair, QUESTION_PLAN} from "./questions";

/** No 0/O/1/I/L to keep codes easy to read aloud. */
const ALPHABET = "23456789ABCDEFGHJKMNPQRSTUVWXYZ";
const CODE_LEN = 6;
const INVITE_TTL_MS = 48 * 3600 * 1000;
export const UNPAIR_GRACE_MS = 7 * 86_400_000;
export const INVITE_BASE_URL = "https://duosy-f5bc2.web.app/i/";

function makeCode(): string {
  let s = "";
  for (let i = 0; i < CODE_LEN; i++) s += ALPHABET[randomInt(ALPHABET.length)];
  return s;
}

export function normaliseCode(raw: unknown): string {
  if (typeof raw !== "string") return "";
  // Accept full links too: https://duosy-f5bc2.web.app/i/ABC123
  const tail = raw.trim().split("/").filter(Boolean).pop() ?? "";
  return tail.toUpperCase().replace(/[^A-Z0-9]/g, "").slice(0, CODE_LEN);
}

export const createInvite = onCall<{mode?: string}>(CALLABLE_OPTS, async (req) => {
  const uid = requireAuth(req);
  const mode: PairMode = req.data?.mode === "friends" ? "friends" : "couple";
  const user = (await db.doc(`users/${uid}`).get()).data() as UserDoc | undefined;
  if (!user) throw userError("failed-precondition", "no-profile", "Finish your profile first.");
  if (user.pairId) throw userError("failed-precondition", "already-paired", "You're already connected.");

  const open = await db.collection("invites").where("inviterUid", "==", uid).where("usedBy", "==", null).get();
  // Opening the invite screen again hands back the code already shared, as
  // long as it has a day left: a new one would make that one stop working.
  const reusable = open.docs.find((d) => {
    const exp = d.get("expiresAt") as Timestamp | undefined;
    return d.get("mode") === mode && exp != null && exp.toMillis() - Date.now() > INVITE_TTL_MS / 2;
  });
  if (reusable) {
    if (user.pendingMode !== mode) await db.doc(`users/${uid}`).update({pendingMode: mode});
    return {
      code: reusable.id,
      inviterUid: uid,
      mode,
      expiresAt: (reusable.get("expiresAt") as Timestamp).toMillis(),
      usedBy: null,
      link: `${INVITE_BASE_URL}${reusable.id}`,
    };
  }

  const expiresAt = Timestamp.fromMillis(Date.now() + INVITE_TTL_MS);
  for (let attempt = 0; attempt < 8; attempt++) {
    const code = makeCode();
    const ref = db.doc(`invites/${code}`);
    try {
      await db.runTransaction(async (tx) => {
        const existing = await tx.get(ref);
        if (existing.exists) throw new Error("collision");
        tx.create(ref, {
          inviterUid: uid,
          mode,
          expiresAt,
          usedBy: null,
          createdAt: FieldValue.serverTimestamp(),
        });
        for (const d of open.docs) tx.update(d.ref, {usedBy: "superseded"});
        tx.update(db.doc(`users/${uid}`), {pendingMode: mode});
      });
      return {
        code,
        inviterUid: uid,
        mode,
        expiresAt: expiresAt.toMillis(),
        usedBy: null,
        link: `${INVITE_BASE_URL}${code}`,
      };
    } catch (e) {
      if (e instanceof Error && e.message === "collision") continue;
      throw e;
    }
  }
  throw userError("failed-precondition", "busy", "Couldn't create a code, please try again.");
});

/** Codes one person may try per hour, so codes can't be guessed by script. */
export const INVITE_TRIES_PER_HOUR = 10;

/** Counts a try at a code; throws once the hour's tries are used up. */
async function countInviteTry(uid: string): Promise<void> {
  const ref = db.doc(`inviteTries/${uid}`);
  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    const now = Date.now();
    const since = (snap.get("since") as Timestamp | undefined)?.toMillis() ?? 0;
    const fresh = now - since >= 3600_000;
    const count = fresh ? 0 : ((snap.get("count") as number | undefined) ?? 0);
    if (count >= INVITE_TRIES_PER_HOUR) {
      throw userError("resource-exhausted", "too-many-tries", "Too many tries. Please wait a bit and check the code with your person.");
    }
    tx.set(ref, {since: fresh ? Timestamp.fromMillis(now) : Timestamp.fromMillis(since), count: count + 1});
  });
}

export const acceptInvite = onCall<{code?: string}>(CALLABLE_OPTS, async (req) => {
  const uid = requireAuth(req);
  const code = normaliseCode(req.data?.code);
  if (code.length !== CODE_LEN) throw userError("invalid-argument", "bad-code", "That code doesn't look right.");
  await countInviteTry(uid);
  const inviteRef = db.doc(`invites/${code}`);

  const result = await db.runTransaction(async (tx) => {
    // ---- reads
    const invite = await tx.get(inviteRef);
    if (!invite.exists) throw userError("not-found", "unknown", "We couldn't find that code.");
    const inviterUid = invite.get("inviterUid") as string;
    const usedBy = invite.get("usedBy") as string | null;
    const expiresAt = invite.get("expiresAt") as Timestamp | undefined;

    if (inviterUid === uid) throw userError("invalid-argument", "self", "That's your own code — send it to your person.");

    const meRef = db.doc(`users/${uid}`);
    const themRef = db.doc(`users/${inviterUid}`);
    const [me, them] = await Promise.all([tx.get(meRef), tx.get(themRef)]);
    const myPair = me.get("pairId") as string | null | undefined;
    const theirPair = them.get("pairId") as string | null | undefined;

    // Idempotent: already paired with each other (e.g. double tap, or both
    // accepted each other's code at the same time).
    if (myPair && myPair === theirPair) return {pairId: myPair, created: false, restored: false, inviterUid};

    if (usedBy === "superseded") {
      throw userError("failed-precondition", "superseded", "That code was replaced by a newer one. Ask for their latest code.");
    }
    if (usedBy) {
      throw userError("already-exists", "used", "That code has already been used.");
    }
    if (!expiresAt || expiresAt.toMillis() < Date.now()) {
      throw userError("failed-precondition", "expired", "That code has expired. Ask for a new one.");
    }
    if (!me.exists) throw userError("failed-precondition", "no-profile", "Finish your profile first.");
    if (!them.exists) throw userError("not-found", "unknown", "We couldn't find that code.");
    if (myPair) throw userError("failed-precondition", "already-paired", "You're already connected to someone.");
    if (theirPair) {
      throw userError("failed-precondition", "inviter-paired", "This person is already connected to someone else.");
    }

    // Both inviting at once: retire any open invites from either person.
    const openMine = await tx.get(db.collection("invites").where("inviterUid", "==", uid).where("usedBy", "==", null));
    const openTheirs = await tx.get(
      db.collection("invites").where("inviterUid", "==", inviterUid).where("usedBy", "==", null),
    );
    const memberIds = [inviterUid, uid];
    const {premium, ownedPacks} = await readPairPremium(tx, memberIds);
    // The same two people unpaired less than 7 days ago: bring that pair
    // back (memories, letters, streak) instead of starting over.
    const mine = await tx.get(db.collection("pairs").where("memberIds", "array-contains", uid));
    const previous = mine.docs
      .filter((p) => p.get("status") === "unpaired" &&
        ((p.get("memberIds") as string[] | undefined) ?? []).includes(inviterUid) &&
        ((p.get("deleteAfter") as Timestamp | undefined)?.toMillis() ?? 0) > Date.now())
      .sort((a, b) => ((b.get("unpairedAt") as Timestamp | undefined)?.toMillis() ?? 0) -
        ((a.get("unpairedAt") as Timestamp | undefined)?.toMillis() ?? 0))[0];

    // ---- writes
    const clearPending = {pendingMode: FieldValue.delete(), pendingLabel: FieldValue.delete()};
    const retire = () => {
      tx.update(inviteRef, {usedBy: uid, usedAt: FieldValue.serverTimestamp()});
      for (const d of [...openMine.docs, ...openTheirs.docs]) {
        if (d.id !== code) tx.update(d.ref, {usedBy: "superseded"});
      }
    };
    if (previous) {
      const old = previous.data() as PairDoc;
      const tz = safeTz(old.timezone);
      // The days apart don't count against the streak.
      const streak = {...readStreak(old), checkedThrough: addDays(localDateKey(new Date(), tz), -1)};
      // Everything comes back, but as they chose this time: the invite's
      // mode, and each one's new label (old labels only where they fit).
      const mode: PairMode = (invite.get("mode") as PairMode) === "friends" ? "friends" : "couple";
      const relationLabels: Record<string, string> = {};
      for (const [memberUid, label] of Object.entries((previous.get("relationLabels") ?? {}) as Record<string, unknown>)) {
        if (typeof label === "string" && LABELS[mode].includes(label)) relationLabels[memberUid] = label;
      }
      for (const [memberUid, snap] of [[inviterUid, them], [uid, me]] as const) {
        const label = snap.get("pendingLabel");
        if (typeof label === "string" && LABELS[mode].includes(label)) relationLabels[memberUid] = label;
      }
      tx.update(previous.ref, {
        mode,
        relationLabels,
        status: "active",
        unpairedAt: FieldValue.delete(),
        unpairedBy: FieldValue.delete(),
        deleteAfter: FieldValue.delete(),
        premium,
        ownedPacks,
        streak,
      });
      tx.update(meRef, {pairId: previous.id, ...clearPending});
      tx.update(themRef, {pairId: previous.id, ...clearPending});
      retire();
      return {pairId: previous.id, created: false, restored: true, inviterUid, mode};
    }
    const pairRef = db.collection("pairs").doc();
    const timezone = safeTz((them.data() as UserDoc).timezone ?? (me.data() as UserDoc).timezone);
    const today = localDateKey(new Date(), timezone);
    const mode: PairMode = (invite.get("mode") as PairMode) === "friends" ? "friends" : "couple";
    // Each member's onboarding choice ("they are my girlfriend") carries over
    // when it fits the invite's mode.
    const relationLabels: Record<string, string> = {};
    for (const [memberUid, snap] of [[inviterUid, them], [uid, me]] as const) {
      const label = snap.get("pendingLabel");
      if (typeof label === "string" && LABELS[mode].includes(label)) relationLabels[memberUid] = label;
    }
    const pair: PairDoc & Record<string, unknown> = {
      memberIds,
      mode,
      status: "active",
      pairedAt: Timestamp.now(),
      timezone,
      relationLabels,
      nicknames: {},
      latestItemByUser: {},
      streak: {...initialStreak(today, premium.active || !MONETIZATION_ENABLED)},
      plant: {...INITIAL_PLANT},
      premium,
      ownedPacks,
      widgetTheme: {},
      stats: {itemsSent: 0, questionsAnswered: 0, tapsSent: 0, goodnightsBoth: 0},
      questionPack: "everyday",
      questionCursor: {},
      questionPlan: QUESTION_PLAN,
      lastTapByUser: {},
    };
    tx.create(pairRef, pair);
    // A status or mood left from someone before ("Miss you Sam 💕") isn't
    // for the new person.
    const fresh = {...clearPending, status: FieldValue.delete(), mood: FieldValue.delete()};
    tx.update(meRef, {pairId: pairRef.id, ...fresh});
    tx.update(themRef, {pairId: pairRef.id, ...fresh});
    retire();
    return {pairId: pairRef.id, created: true, restored: false, inviterUid, mode};
  });

  if (result.restored) {
    const me = (await db.doc(`users/${uid}`).get()).data() as UserDoc | undefined;
    await notify(result.inviterUid, {
      channel: "account",
      type: "paired",
      title: result.mode === "friends" ? "You're connected again 👯" : "You're back together 💞",
      body: `${firstName(me)} reconnected. All your memories are still here.`,
      data: {route: "/home", pairId: result.pairId},
    });
  } else if (result.created) {
    try {
      // Both are in the app right now: no "question is here" push for this one.
      await assignQuestionForPair(db.doc(`pairs/${result.pairId}`), {force: true, silent: true});
    } catch (e) {
      logger.error("first question failed", {pairId: result.pairId, e});
    }
    const me = (await db.doc(`users/${uid}`).get()).data() as UserDoc | undefined;
    await notify(result.inviterUid, {
      channel: "account",
      type: "paired",
      title: `You're connected ${result.mode === "friends" ? "👯" : "💞"}`,
      body: `${firstName(me)} joined you on Duosy.`,
      data: {route: "/home", pairId: result.pairId},
      ignoreQuiet: false,
    });
  }
  return {pairId: result.pairId};
});

/**
 * Unlinks both members from [pairId] and schedules its deletion after the
 * export window (see dailyCleanup). Used by `unpair` and `deleteAccount`.
 */
export async function unpairInternal(pairId: string, byUid: string): Promise<string[]> {
  const pairRef = db.doc(`pairs/${pairId}`);
  let members: string[] = [];
  await db.runTransaction(async (tx) => {
    const snap = await tx.get(pairRef);
    const pair = snap.data() as PairDoc | undefined;
    if (!pair) return;
    members = pair.memberIds ?? [];
    const users = await Promise.all(members.map((m) => tx.get(db.doc(`users/${m}`))));
    if (pair.status !== "unpaired") {
      tx.update(pairRef, {
        status: "unpaired",
        unpairedAt: FieldValue.serverTimestamp(),
        unpairedBy: byUid,
        deleteAfter: Timestamp.fromMillis(Date.now() + UNPAIR_GRACE_MS),
        // Plus stays with the buyer only (their entitlement is untouched).
        premium: {active: false, source: "subscription", ownerUid: null, expiresAt: null},
      });
    }
    users.forEach((u) => {
      if (u.exists && u.get("pairId") === pairId) tx.update(u.ref, {pairId: null});
    });
  });
  // Clear the widgets on both phones.
  await Promise.all(members.map((m) => sendWidgetData(m, {type: "unpaired", pairId})));
  return members;
}

export const unpair = onCall<{pairId?: string}>(CALLABLE_OPTS, async (req) => {
  const uid = requireAuth(req);
  const user = (await db.doc(`users/${uid}`).get()).data() as UserDoc | undefined;
  const pairId = user?.pairId;
  if (!pairId) return {ok: true};
  const members = await unpairInternal(pairId, uid);
  const partner = members.find((m) => m !== uid);
  if (partner) {
    await notify(partner, {
      channel: "account",
      type: "unpaired",
      title: "Duosy",
      body: `${firstName(user)} disconnected. Your memories are kept for 7 days: export them, ` +
        "or pair again with each other to keep everything.",
      data: {route: "/home", pairId},
    });
  }
  return {ok: true, deleteAfterMs: Date.now() + UNPAIR_GRACE_MS};
});
