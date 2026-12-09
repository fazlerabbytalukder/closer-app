/**
 * Audio calls between the two partners, carried by Agora.
 *
 * pairs/{pairId}/calls/{callId}: callerId, calleeId, status, createdAt,
 * answeredAt, endedAt, durationMs. Only these functions write it; both
 * members read it to follow the call. The Agora channel is the call id.
 *
 *   startCall  -> "ringing"; the partner's phone rings (data push "call").
 *   callRinging -> sets ringingAt: the partner's phone really is ringing
 *                 (until then the caller sees "Calling…", not "Ringing…").
 *   answerCall -> "accepted".
 *   endCall    -> "declined" (callee says no), "missed" (nobody answered,
 *                 the caller gave up, or the audio never connected: reason
 *                 "failed") or "ended" (hung up after talking).
 *
 * Every finished call leaves one line in the chat ("call" event; its text
 * is the status and durationMs the length).
 *
 * Calls are part of Plus: [FREE.plusCallMinutesPerDay] minutes a day
 * ([FREE.callMinutesPerDay] without it), counted in pairs/{pairId}/callUsage/{day}
 * (the pair's timezone, by the day the call was answered). The Agora token
 * runs out with the time left, so a call can't go past it.
 */
import {onCall} from "firebase-functions/v2/https";
import {defineSecret} from "firebase-functions/params";
import {RtcRole, RtcTokenBuilder} from "agora-token";
import {
  CALLABLE_OPTS,
  CALLS_ENABLED,
  FREE,
  limitError,
  FieldValue,
  PairDoc,
  Timestamp,
  db,
  firstName,
  getDevice,
  isPremium,
  localDateKey,
  logger,
  requireAuth,
  requirePair,
  sendMulticast,
  str,
  userError,
} from "./common";

/** Set with: firebase functions:secrets:set AGORA_APP_ID (and AGORA_APP_CERTIFICATE). */
export const AGORA_APP_ID = defineSecret("AGORA_APP_ID");
export const AGORA_APP_CERTIFICATE = defineSecret("AGORA_APP_CERTIFICATE");

const CALL_OPTS = {...CALLABLE_OPTS, secrets: [AGORA_APP_ID, AGORA_APP_CERTIFICATE]};

/** How long the partner's phone rings (the app uses the same). */
export const RING_MS = 45_000;

/** Shortest gap between two calls one person starts. */
export const START_GAP_MS = 3_000;

/** How long an Accept tapped on the ringing screen holds off the caller's ring-out. */
export const PICKING_UP_MS = 40_000;

/** An Agora token is good for this long; the app renews it (renewCallToken). */
const TOKEN_SECONDS = 4 * 3600;

type CallStatus = "ringing" | "accepted" | "declined" | "missed" | "ended";

interface CallDoc {
  callerId: string;
  calleeId: string;
  status: CallStatus;
  createdAt?: Timestamp;
  answeredAt?: Timestamp | null;
  ringingAt?: Timestamp | null;
  pickingUpAt?: Timestamp | null;
}

/** Slack on the token past the time left: the ring, and a minute's grace. */
const TOKEN_SLACK_SECONDS = RING_MS / 1000 + 60;

/** pairs/{pairId}/callUsage/{day}: {ms}, milliseconds talked that day. */
function usageRef(pairRef: FirebaseFirestore.DocumentReference, pair: PairDoc | undefined, at: Date) {
  return pairRef.collection("callUsage").doc(localDateKey(at, pair?.timezone ?? "UTC"));
}

export function callLimitMs(pair: PairDoc | undefined): number {
  return (isPremium(pair) ? FREE.plusCallMinutesPerDay : FREE.callMinutesPerDay) * 60_000;
}

/**
 * Milliseconds of calls left today: the day's limit, less what was talked
 * and [ongoingMs] of the call that's on now.
 */
async function callTimeLeft(
  pairRef: FirebaseFirestore.DocumentReference,
  pair: PairDoc,
  ongoingMs = 0,
  now = new Date(),
): Promise<number> {
  const used = ((await usageRef(pairRef, pair, now).get()).get("ms") as number | undefined) ?? 0;
  return callLimitMs(pair) - used - ongoingMs;
}

function callLimitError(pair: PairDoc) {
  if (isPremium(pair)) {
    return userError("resource-exhausted", "call-limit",
      `You've used today's ${minutesText(FREE.plusCallMinutesPerDay)} of calls. Calls are back tomorrow.`);
  }
  // The app opens the paywall for this one.
  return FREE.callMinutesPerDay > 0 ?
    limitError("calls", `You've used today's ${minutesText(FREE.callMinutesPerDay)} of calls. Duosy Plus has more.`) :
    limitError("calls", "Calls are part of Duosy Plus.");
}

/** "1 hour", "90 minutes". */
function minutesText(m: number): string {
  if (m % 60 === 0) return m === 60 ? "1 hour" : `${m / 60} hours`;
  return `${m} minutes`;
}

/** Agora wants a number per person: 1 and 2, by place in the pair. */
function agoraUid(memberIds: string[], uid: string): number {
  return memberIds.indexOf(uid) + 1;
}

/** Join details; the token lasts no longer than [leftMs] (time left today) and the slack. */
function joinInfo(callId: string, uid: number, leftMs: number) {
  const appId = AGORA_APP_ID.value();
  const seconds = Math.max(1, Math.min(TOKEN_SECONDS, Math.ceil(leftMs / 1000) + TOKEN_SLACK_SECONDS));
  const token = RtcTokenBuilder.buildTokenWithUid(
    appId,
    AGORA_APP_CERTIFICATE.value(),
    callId,
    uid,
    RtcRole.PUBLISHER,
    seconds,
    seconds,
  );
  return {callId, appId, token, uid, ringMs: RING_MS, limitMs: Math.max(0, leftMs)};
}

/**
 * High-priority data push, so the app can ring even when it's closed.
 * Phones that are gone (app removed) are dropped from the person's list.
 */
async function pushCall(uid: string, data: Record<string, string>, ttlMs: number): Promise<void> {
  await sendMulticast(uid, {
    data,
    android: {priority: "high", ttl: ttlMs},
    apns: {headers: {"apns-priority": "10"}, payload: {aps: {"content-available": 1}}},
  });
}

/**
 * Moves a call to its final status (once: a second call does nothing),
 * writes its chat line and tells the other phone to stop ringing.
 */
async function finish(
  pairId: string,
  callId: string,
  decide: (c: CallDoc) => CallStatus | null,
  endedAtMs?: number,
  pickedUp?: (c: CallDoc) => boolean,
): Promise<CallStatus | null> {
  const pairRef = db.doc(`pairs/${pairId}`);
  const callRef = pairRef.collection("calls").doc(callId);
  const result = await db.runTransaction(async (tx) => {
    const [callSnap, pairSnap] = await Promise.all([tx.get(callRef), tx.get(pairRef)]);
    const call = callSnap.data() as CallDoc | undefined;
    if (!call || (call.status !== "ringing" && call.status !== "accepted")) return null;
    const status = decide(call);
    if (!status) return null;
    const now = endedAtMs ?? Date.now();
    const durationMs = status === "ended" && call.answeredAt ? Math.max(0, now - call.answeredAt.toMillis()) : 0;
    // The callee tried to pick up but couldn't (microphone blocked): it
    // didn't connect, it wasn't missed.
    const tried = !call.answeredAt && (pickedUp?.(call) ?? false);
    tx.update(callRef, {
      status,
      endedAt: FieldValue.serverTimestamp(),
      durationMs,
      ...(tried ? {answeredAt: FieldValue.serverTimestamp()} : {}),
    });
    if (durationMs > 0 && call.answeredAt) {
      tx.set(
        usageRef(pairRef, pairSnap.data() as PairDoc | undefined, call.answeredAt.toDate()),
        {ms: FieldValue.increment(durationMs), updatedAt: FieldValue.serverTimestamp()},
        {merge: true},
      );
    }
    const ttl = String(pairSnap.data()?.chatTtl ?? "day");
    tx.create(pairRef.collection("messages").doc(), {
      senderId: call.callerId,
      type: "event",
      event: "call",
      text: status,
      mediaPath: null,
      durationMs,
      // Picked up, even if it never connected: not "missed" for the callee
      // (no "Missed call" notification, the line says it didn't connect).
      ...(call.answeredAt || tried ? {answered: true} : {}),
      replyTo: null,
      reactions: {},
      deletedAt: null,
      viewLimit: 0,
      views: 0,
      ttl,
      createdAt: FieldValue.serverTimestamp(),
    });
    return {status, call};
  });
  if (!result) return null;
  // Stop the ringing (or the call screen) on both phones.
  const {call} = result;
  await Promise.all(
    [call.callerId, call.calleeId].map((u) => pushCall(u, {type: "call_end", callId, pairId}, 60_000)),
  );
  return result.status;
}

export const startCall = onCall(CALL_OPTS, async (req) => {
  const uid = requireAuth(req);
  // Nothing to answer or renew without a started call.
  if (!CALLS_ENABLED) throw userError("failed-precondition", "calls-off", "Calls aren't available yet.");
  const ctx = await requirePair(uid);
  const partnerUid = ctx.partnerUid;
  if (!partnerUid) throw userError("failed-precondition", "not-paired", "You're not connected to anyone yet.");
  const left = await callTimeLeft(ctx.pairRef, ctx.pair);
  if (left <= 0) throw callLimitError(ctx.pair);
  const calls = ctx.pairRef.collection("calls");
  const callRef = calls.doc();
  // One start at a time per pair (both write the lock), so two partners
  // calling each other at once can't both create a call.
  const lockRef = db.doc(`callLocks/${ctx.pairId}`);
  const started = await db.runTransaction(async (tx) => {
    const lock = await tx.get(lockRef);
    // A few seconds between your own calls, so a script or a burst of taps
    // can't keep your partner's phone ringing.
    const mine = (lock.get(`startedBy.${uid}`) as Timestamp | undefined)?.toMillis() ?? 0;
    if (Date.now() - mine < START_GAP_MS) {
      throw userError("resource-exhausted", "too-soon", "Wait a moment before calling again.");
    }
    const open = await tx.get(calls.where("status", "in", ["ringing", "accepted"]));
    tx.set(lockRef, {at: FieldValue.serverTimestamp(), startedBy: {[uid]: Timestamp.now()}}, {merge: true});
    // They're calling me right now: pick that call up instead.
    const theirs = open.docs.find((d) => {
      const c = d.data() as CallDoc;
      const age = Date.now() - (c.createdAt?.toMillis() ?? 0);
      return c.status === "ringing" && c.callerId === partnerUid && c.calleeId === uid && age < RING_MS;
    });
    if (theirs) {
      tx.update(theirs.ref, {status: "accepted", answeredAt: FieldValue.serverTimestamp()});
      return {answered: theirs.id, stale: [] as string[]};
    }
    tx.create(callRef, {
      callerId: uid,
      calleeId: partnerUid,
      status: "ringing",
      createdAt: FieldValue.serverTimestamp(),
      answeredAt: null,
      ringingAt: null,
    });
    return {answered: null, stale: open.docs.map((d) => d.id)};
  });
  if (started.answered) {
    // As in answerCall: this person's other phones stop ringing for it.
    await pushCall(uid, {type: "call_answered", callId: started.answered, pairId: ctx.pairId}, RING_MS)
      .catch((e) => logger.warn("call_answered push failed", {e}));
    return {...joinInfo(started.answered, agoraUid(ctx.pair.memberIds, uid), left), answered: true};
  }
  // What's left of earlier calls ends, so only the new one rings.
  for (const id of started.stale) {
    await finish(ctx.pairId, id, (c) => (c.status === "accepted" ? "ended" : "missed"));
  }
  await pushCall(
    partnerUid,
    {
      type: "call",
      callId: callRef.id,
      pairId: ctx.pairId,
      callerName: firstName(ctx.user),
      callerPhoto: ctx.user.photoUrl ?? "",
      ringMs: String(RING_MS),
    },
    RING_MS,
  );
  return joinInfo(callRef.id, agoraUid(ctx.pair.memberIds, uid), left);
});

/**
 * The callee's phone got the push and is ringing. Returns ringing: false
 * when the call is already over (a push that arrived late), so that phone
 * stops ringing at once.
 */
export const callRinging = onCall({...CALLABLE_OPTS, invoker: "public"}, async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid);
  const callId = str(req.data?.callId, 64);
  if (!callId) throw userError("invalid-argument", "bad-call", "That call doesn't exist.");
  const callRef = ctx.pairRef.collection("calls").doc(callId);
  const ringing = await db.runTransaction(async (tx) => {
    const call = (await tx.get(callRef)).data() as CallDoc | undefined;
    if (!call || call.calleeId !== uid || call.status !== "ringing") return false;
    // pickingUp: Accept was tapped and the app is starting (answerCall comes
    // next): the caller's ring-out leaves the call alone for a while.
    const update: Record<string, unknown> = {};
    if (!call.ringingAt) update.ringingAt = FieldValue.serverTimestamp();
    if (req.data?.pickingUp === true) update.pickingUpAt = FieldValue.serverTimestamp();
    if (Object.keys(update).length > 0) tx.update(callRef, update);
    return true;
  });
  return {ringing};
});

/** Tag of the "is calling you" notification, so the app can clear it. */
export const NUDGE_TAG = "call_nudge";

/**
 * The caller still sees "Calling…" a while in: the ringing push may have
 * been held back (battery saver, a phone just back online). Sends an
 * ordinary notification, which Android shows on its own even then. Once
 * per call, and only while nobody's phone has confirmed it rings.
 */
export const nudgeCall = onCall(CALLABLE_OPTS, async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid);
  const callId = str(req.data?.callId, 64);
  if (!callId) throw userError("invalid-argument", "bad-call", "That call doesn't exist.");
  const callRef = ctx.pairRef.collection("calls").doc(callId);
  const send = await db.runTransaction(async (tx) => {
    const call = (await tx.get(callRef)).data() as (CallDoc & {nudgedAt?: Timestamp}) | undefined;
    if (!call || call.callerId !== uid || call.status !== "ringing" || call.ringingAt || call.nudgedAt) return null;
    tx.update(callRef, {nudgedAt: FieldValue.serverTimestamp()});
    return call.calleeId;
  });
  if (!send) return {sent: false};
  const {tokens} = await getDevice(send);
  if (tokens.length === 0) return {sent: false};
  const name = firstName(ctx.user);
  await sendMulticast(send, {
    notification: {title: `${name} is calling you`, body: "Tap to answer"},
    // A tap rings the call on that phone if it's still ringing (the app
    // reads callId and the caller's details); else it opens the chat.
    data: {
      type: NUDGE_TAG,
      callId,
      pairId: ctx.pairId,
      route: "/chat",
      callerName: name,
      callerPhoto: ctx.user.photoUrl ?? "",
      ringMs: String(RING_MS),
    },
    android: {
      priority: "high",
      // Stale after the ring time: then the "Missed call" one says it.
      ttl: RING_MS,
      notification: {channelId: "chat", tag: NUDGE_TAG},
    },
  });
  return {sent: true};
});

export const answerCall = onCall(CALL_OPTS, async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid);
  const callId = str(req.data?.callId, 64);
  if (!callId) throw userError("invalid-argument", "bad-call", "That call doesn't exist.");
  const callRef = ctx.pairRef.collection("calls").doc(callId);
  const left = await callTimeLeft(ctx.pairRef, ctx.pair);
  if (left <= 0) {
    // Out of time since it started ringing (a call just before ended): the
    // caller's phone stops ringing too.
    await finish(ctx.pairId, callId, (c) => (c.status === "ringing" && c.calleeId === uid ? "missed" : null));
    throw callLimitError(ctx.pair);
  }
  const ok = await db.runTransaction(async (tx) => {
    const call = (await tx.get(callRef)).data() as CallDoc | undefined;
    if (!call || call.calleeId !== uid || call.status !== "ringing") return false;
    tx.update(callRef, {status: "accepted", answeredAt: FieldValue.serverTimestamp()});
    return true;
  });
  if (!ok) throw userError("failed-precondition", "call-over", "This call has already ended.");
  // Your other phones stop ringing (the one that answered ignores it).
  await pushCall(uid, {type: "call_answered", callId, pairId: ctx.pairId}, RING_MS);
  return joinInfo(callId, agoraUid(ctx.pair.memberIds, uid), left);
});

/**
 * A fresh Agora token for a call that is still on: the first one lasts
 * [TOKEN_SECONDS] (or the call time left), and the app asks again just
 * before it runs out. Refused once today's call time is used up.
 */
export const renewCallToken = onCall(CALL_OPTS, async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid);
  const callId = str(req.data?.callId, 64);
  if (!callId) throw userError("invalid-argument", "bad-call", "That call doesn't exist.");
  const call = (await ctx.pairRef.collection("calls").doc(callId).get()).data() as CallDoc | undefined;
  if (!call || call.status !== "accepted" || (call.callerId !== uid && call.calleeId !== uid)) {
    throw userError("failed-precondition", "call-over", "This call has already ended.");
  }
  const talked = call.answeredAt ? Date.now() - call.answeredAt.toMillis() : 0;
  const left = await callTimeLeft(ctx.pairRef, ctx.pair, talked);
  if (left <= 0) throw callLimitError(ctx.pair);
  return {token: joinInfo(callId, agoraUid(ctx.pair.memberIds, uid), left).token};
});

export const endCall = onCall(CALL_OPTS, async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid);
  const callId = str(req.data?.callId, 64);
  if (!callId) throw userError("invalid-argument", "bad-call", "That call doesn't exist.");
  const status = await finish(ctx.pairId, callId, (c) => {
    if (c.callerId !== uid && c.calleeId !== uid) return null;
    const reason = req.data?.reason;
    if (c.status === "accepted") {
      // Another of the callee's devices still ringing for a call answered
      // elsewhere: its timeout or Decline mustn't drop the live call.
      if (reason === "timeout" || reason === "decline") return null;
      // Answered, but the audio never connected: nobody talked.
      return reason === "failed" ? "missed" : "ended";
    }
    // The caller's ring ran out just as the callee tapped Accept: wait for
    // their app to answer (the caller asks again a little later).
    if (reason === "timeout" && c.callerId === uid && c.pickingUpAt
      && Date.now() - c.pickingUpAt.toMillis() < PICKING_UP_MS) return null;
    // Still ringing: the callee said no, or the caller gave up / timed out.
    // "failed": the callee couldn't take it (microphone blocked): not a no.
    return c.calleeId === uid && reason !== "timeout" && reason !== "failed" ? "declined" : "missed";
  }, undefined, (c) => c.status === "ringing" && c.calleeId === uid && req.data?.reason === "failed");
  if (status) return {status};
  // Nothing changed: say where the call is. A caller whose ring ran out just
  // as the callee answered gets "accepted" and stays on instead of leaving.
  const now = (await db.doc(`pairs/${ctx.pairId}/calls/${callId}`).get()).get("status");
  return {status: null, current: typeof now === "string" ? now : null};
});

/** An answered call no phone ever marked as live is closed after this. */
export const NEVER_LIVE_MS = 10 * 60_000;

/** How long an "I'm on the call" from the app lasts (it's sent every minute). */
export const IN_CALL_MS = 3 * 60_000;

/**
 * When a live call really ended, from the phones' "I'm on the call" marks
 * (chatState.inCallAt + IN_CALL_MS): null while a phone may still be on it, or when
 * neither phone sent any (older apps: the token's life decides).
 */
export function quietSince(answeredAtMs: number, inCallUntil: number[], now: number): number | null {
  const marks = inCallUntil.filter((t) => t > answeredAtMs);
  if (marks.length === 0) return null;
  const last = Math.max(...marks);
  if (last > now) return null;
  // The last mark was sent IN_CALL_MS before it ran out.
  return Math.max(answeredAtMs, last - IN_CALL_MS);
}

/** Calls left open by phones that died mid-call. */
export async function runCallCleanup(): Promise<void> {
  const now = Date.now();
  const open = await db.collectionGroup("calls").where("status", "in", ["ringing", "accepted"]).get();
  let closed = 0;
  for (const d of open.docs) {
    const c = d.data() as CallDoc;
    const pairRef = d.ref.parent.parent;
    if (!pairRef) continue;
    const since = (c.answeredAt ?? c.createdAt)?.toMillis() ?? 0;
    let endedAt: number | undefined;
    if (c.status === "ringing") {
      if (now - since <= 2 * RING_MS) continue;
    } else {
      const states = await pairRef.collection("chatState").get();
      const marks = states.docs
        .map((s) => {
          const at = (s.get("inCallAt") as Timestamp | null | undefined)?.toMillis();
          return at ? at + IN_CALL_MS : 0;
        });
      const quiet = quietSince(since, marks, now);
      let neverLive = false;
      if (quiet !== null) {
        endedAt = quiet;
      } else if (!marks.some((t) => t > since) && now - since > NEVER_LIVE_MS) {
        // Answered, but neither phone ever said it was on the call (they
        // do from the moment it connects): it died while "Connecting…".
        // Nobody talked, so it isn't a call with a length.
        neverLive = true;
      } else if (marks.some((t) => t > since) || now - since <= TOKEN_SECONDS * 1000) {
        continue;
      }
      if (neverLive) {
        if (await finish(pairRef.id, d.id, () => "missed")) closed++;
        continue;
      }
    }
    if (await finish(pairRef.id, d.id, (x) => (x.status === "accepted" ? "ended" : "missed"), endedAt)) closed++;
  }
  if (closed > 0) logger.info("callCleanup closed calls", {closed});
}
