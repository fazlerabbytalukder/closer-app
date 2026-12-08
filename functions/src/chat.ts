/**
 * Private chat (F11) and the goodnight ritual (F10).
 *
 * pairs/{pairId}/messages/{id}   written by the app (rules-checked)
 * pairs/{pairId}/chatState/{uid} readAt, typingUntil (each member their own)
 * pairs/{pairId}/goodnights/{yyyy-mm-dd} entries: {uid: {...}}
 *
 * These functions notify the partner, count chat and goodnights as streak
 * activity, and send the evening goodnight reminder.
 */
import {onDocumentCreated, onDocumentDeleted, onDocumentUpdated, onDocumentWritten} from "firebase-functions/v2/firestore";
import {DocumentData, DocumentReference, FieldValue, QueryDocumentSnapshot, Timestamp} from "firebase-admin/firestore";
import {getStorage} from "firebase-admin/storage";
import {onSchedule} from "firebase-functions/v2/scheduler";
import {db, REGION, PairDoc, UserDoc, getUser, firstName, notify, notifyChat, localDateKey, localHour, logger, sendMulticast} from "./common";
import {markActivity} from "./streaks";

/** Local hour the goodnight reminder goes out. */
const GOODNIGHT_HOUR = 21;

function preview(d: FirebaseFirestore.DocumentData): string {
  switch (d.type) {
    case "photo":
      return d.text ? `📷 ${String(d.text).slice(0, 80)}` : "📷 Photo";
    case "voice":
      return "🎤 Voice message";
    case "snap":
      // Video snaps carry their length; the others are view-limited photos.
      return Number(d.durationMs ?? 0) > 0 ? "👻 Sent you a snap" : "📷 Sent you a photo";
    case "event": {
      const snap = String(d.replyTo?.preview ?? "").startsWith("👻");
      if (d.event === "saved") return "⬇️ Saved your photo";
      if (d.event === "recording") {
        return d.replyTo ? `🔴 Recorded the screen on your ${snap ? "snap" : "photo"}` : "🔴 Recorded the chat screen";
      }
      if (d.event === "call") return "Missed call";
      if (d.event === "ttl") return "⏱️ Changed disappearing messages";
      if (d.event === "ttlRequest") return "⏱️ Asked you to change disappearing messages";
      if (d.event === "ttlDecline") return "⏱️ Kept disappearing messages as they are";
      return d.replyTo ? `📸 Took a screenshot of your ${snap ? "snap" : "photo"}` : "📸 Took a screenshot of the chat";
    }
    default: {
      const t = String(d.text ?? "");
      return t.length > 120 ? `${t.slice(0, 119)}…` : t;
    }
  }
}

export const onMessageCreated = onDocumentCreated(
  {document: "pairs/{pairId}/messages/{messageId}", region: REGION},
  async (event) => {
    const d = event.data?.data();
    if (!d) return;
    // A photo / voice / snap still uploading: told when the file is there
    // (onMessageUnsent sees the "uploading" mark go). A cancelled upload is
    // never announced.
    if (d.uploading === true) return;
    await announceMessage(event.params.pairId, event.params.messageId, d);
  },
);

/** Counts a new message for the streak and tells the partner. */
async function announceMessage(pairId: string, messageId: string, d: FirebaseFirestore.DocumentData): Promise<void> {
  const sender = String(d.senderId ?? "");
  const pair = (await db.doc(`pairs/${pairId}`).get()).data() as PairDoc | undefined;
  if (!pair || pair.status !== "active") return;
  const to = pair.memberIds.find((m) => m !== sender);
  // Screenshot / save notices aren't "talking" for the streak.
  if (d.type !== "event") {
    try {
      await markActivity(pairId, sender);
    } catch (e) {
      logger.warn("markActivity failed for chat", {pairId, e});
    }
  }
  if (!to) return;
  // A call rang already: only a missed one is worth a notification.
  if (d.type === "event" && d.event === "call" && (d.text !== "missed" || d.answered === true)) return;
  const user = await getUser(sender);
  // The app shows it as a chat head (Android) or iOS shows the alert.
  await notifyChat(to, {
    title: firstName(user),
    body: preview(d),
    data: {
      route: "/chat",
      pairId,
      messageId,
      senderPhoto: user.photoUrl ?? "",
      // A missed call: the app shows it with a "Call back" button.
      callBack: d.type === "event" && d.event === "call" ? "1" : "",
    },
  }, {
    // The call rang through quiet hours; the missed call is told when
    // they end instead of never.
    deferInQuiet: d.type === "event" && d.event === "call",
  });
}

/**
 * A snap that has been opened as many times as allowed: delete the photo
 * and clear its ref, so it can't be opened again. Saved or not: saving only
 * keeps it from disappearing on the chat's schedule.
 */
async function snapUsedUp(ref: DocumentReference, after: DocumentData): Promise<void> {
  if (after.type !== "snap" || !after.mediaPath) return;
  if (Number(after.views ?? 0) < Number(after.viewLimit ?? 1)) return;
  try {
    await getStorage().bucket().file(String(after.mediaPath)).delete({ignoreNotFound: true});
  } catch (e) {
    logger.warn("snap media delete failed", {path: after.mediaPath, e});
  }
  await ref.update({mediaPath: null});
}

/**
 * A saved message deleted by its sender (older app versions don't unsave
 * it themselves): put it back on its old disappearing setting, so the
 * "Message deleted" line doesn't stay forever.
 */
async function savedMessageDeleted(ref: DocumentReference, after: DocumentData): Promise<void> {
  if (after.saved !== true || after.deletedAt == null) return;
  await ref.update({
    ttl: typeof after.savedFrom === "string" ? after.savedFrom : "never",
    saved: FieldValue.delete(),
    savedBy: FieldValue.delete(),
    savedFrom: FieldValue.delete(),
  });
}

/**
 * A message its sender deleted ("unsend"): the partner's chat head or chat
 * notification may still show its text, so tell their phone to take it out.
 */
/** What a reply shows in place of a message that was deleted for both. */
export const UNSENT_PREVIEW = "🚫 Message deleted";

/**
 * Every update of a chat message, in one function (three separate ones ran
 * on every reaction, view and "played"): a used-up snap loses its photo, a
 * deleted saved message goes back to its old setting, a finished upload is
 * announced, and an unsent message is taken out of the partner's phone.
 */
export const onMessageUnsent = onDocumentUpdated(
  {document: "pairs/{pairId}/messages/{messageId}", region: REGION},
  async (event) => {
    const before = event.data?.before.data();
    const after = event.data?.after.data();
    if (!before || !after) return;
    const ref = event.data!.after.ref;
    await snapUsedUp(ref, after);
    await savedMessageDeleted(ref, after);
    // Also here (one trigger for updates): a photo / voice / snap whose file
    // finished uploading is announced now (onMessageCreated waited).
    if (before.uploading === true && after.uploading !== true && after.deletedAt == null) {
      await announceMessage(event.params.pairId, event.params.messageId, after);
      return;
    }
    if (before.deletedAt != null || after.deletedAt == null) return;
    const pairId = event.params.pairId;
    const messageId = event.params.messageId;
    // Replies keep a short copy of the message they answer (replyTo.preview):
    // the deleted text must not live on there. Events (screenshot notices)
    // only use it to tell a snap from a photo, so they keep theirs.
    const replies = await event.data!.after.ref.parent.where("replyTo.id", "==", messageId).get();
    const writer = db.bulkWriter();
    for (const r of replies.docs) {
      if (r.get("type") === "event") continue;
      writer.update(r.ref, {"replyTo.preview": UNSENT_PREVIEW}).catch((e) => logger.warn("reply preview", {e}));
    }
    await writer.close();
    // The photo / voice file goes too (the app only clears mediaPath).
    const path = before.mediaPath;
    if (typeof path === "string" && path.length > 0) {
      try {
        await getStorage().bucket().file(path).delete({ignoreNotFound: true});
      } catch (e) {
        logger.warn("unsent media delete failed", {path, e});
      }
    }
    const pair = (await db.doc(`pairs/${pairId}`).get()).data() as PairDoc | undefined;
    const partner = pair?.memberIds?.find((u) => u !== after.senderId);
    if (!partner) return;
    await sendMulticast(partner, {
      data: {type: "chat_unsend", pairId, messageId},
      android: {priority: "high", ttl: 24 * 3600 * 1000},
    });
  },
);

/** Disappearing messages: days each timed setting keeps a message. */
const TTL_DAYS: Record<string, number> = {day: 1, week: 7, month: 30, year: 365};

/**
 * Hourly: deletes chat messages past their disappearing time. Their photos
 * and voice files go with them (onMessageDeleted). "After viewing"
 * messages are deleted by the app when the reader leaves the chat. A
 * message that was unsaved counts its time from the unsave (unsavedAt).
 */
export const chatCleanup = onSchedule(
  {schedule: "every 60 minutes", region: REGION, timeoutSeconds: 540, memory: "256MiB"},
  async () => {
    let deleted = 0;
    for (const [ttl, days] of Object.entries(TTL_DAYS)) {
      const cutoff = Timestamp.fromMillis(Date.now() - days * 86_400_000);
      let last: QueryDocumentSnapshot | undefined;
      for (;;) {
        let query = db.collectionGroup("messages")
          .where("ttl", "==", ttl)
          .where("createdAt", "<", cutoff)
          .orderBy("createdAt")
          .limit(400);
        if (last) query = query.startAfter(last);
        const q = await query.get();
        if (q.empty) break;
        last = q.docs[q.docs.length - 1];
        // Unsaved recently: its clock restarted, so it isn't due yet.
        const due = q.docs.filter((d) => {
          const unsavedAt = d.get("unsavedAt");
          return !(unsavedAt instanceof Timestamp) || unsavedAt.toMillis() < cutoff.toMillis();
        });
        if (due.length > 0) {
          const batch = db.batch();
          due.forEach((d) => batch.delete(d.ref));
          await batch.commit();
          deleted += due.length;
        }
        if (q.size < 400) break;
      }
    }
    // A backstop (the app clears seen ones when the reader leaves the
    // chat), and it reads every "after viewing" message still waiting to be
    // seen: every 6 hours is enough.
    if (new Date().getUTCHours() % 6 === 0) deleted += await cleanupSeenMessages();
    deleted += await cleanupStuckUploads();
    if (deleted > 0) logger.info("chatCleanup", {deleted});
  },
);

/** An upload that hasn't finished in this long isn't coming. */
/** Voice notes from before then (apps didn't mark them played) go once read. */
const VOICE_PLAYED_SINCE = Date.UTC(2026, 11, 6, 11);

export const STUCK_UPLOAD_MS = 24 * 3600 * 1000;

/**
 * A photo / voice / snap shown as "Sending…" whose upload never finished
 * (the sender's app was closed for good, or the send failed and was never
 * retried): taken out of the partner's chat. A retry from the sender's
 * phone sends it afresh.
 */
async function cleanupStuckUploads(): Promise<number> {
  const cutoff = Timestamp.fromMillis(Date.now() - STUCK_UPLOAD_MS);
  const q = await db.collectionGroup("messages")
    .where("uploading", "==", true)
    .where("createdAt", "<", cutoff)
    .limit(400)
    .get();
  if (q.empty) return 0;
  const batch = db.batch();
  q.docs.forEach((d) => batch.delete(d.ref));
  await batch.commit();
  return q.size;
}

/**
 * Backup for "after viewing" chats. The app deletes seen messages when a
 * member leaves the chat; if it never gets the chance (a crash, no
 * connection, the app uninstalled), they would stay on the server. Here
 * the same rule applies: the recipient has read it, nobody has the chat
 * open, and it isn't saved (saved ones have ttl "never", so they never
 * match).
 */
async function cleanupSeenMessages(): Promise<number> {
  // A minute of slack so a message being read right now isn't raced.
  const cutoff = Timestamp.fromMillis(Date.now() - 60_000);
  const now = Date.now();
  const states = new Map<string, Map<string, {readAt: number; openUntil: number}>>();
  const millis = (v: unknown) => (v instanceof Timestamp ? v.toMillis() : 0);
  let deleted = 0;
  let last: QueryDocumentSnapshot | undefined;
  for (;;) {
    let query = db.collectionGroup("messages")
      .where("ttl", "==", "viewed")
      .where("createdAt", "<", cutoff)
      .orderBy("createdAt")
      .limit(400);
    if (last) query = query.startAfter(last);
    const q = await query.get();
    if (q.empty) break;
    last = q.docs[q.docs.length - 1];
    const due: QueryDocumentSnapshot[] = [];
    for (const d of q.docs) {
      const pairRef = d.ref.parent.parent;
      // Still uploading: its sender fills in the file next.
      if (!pairRef || d.get("saved") === true || d.get("uploading") === true) continue;
      // Not seen in full yet: a snap with views left, a voice note not played.
      if (d.get("type") === "snap" && d.get("mediaPath") && Number(d.get("views") ?? 0) < Number(d.get("viewLimit") ?? 1)) {
        continue;
      }
      // A deleted one (no file left) has nothing to play; notes from before
      // apps marked them played went once read.
      if (d.get("type") === "voice" && d.get("played") !== true && d.get("mediaPath") &&
        millis(d.get("createdAt")) >= VOICE_PLAYED_SINCE) continue;
      let byUid = states.get(pairRef.id);
      if (!byUid) {
        byUid = new Map();
        const snap = await pairRef.collection("chatState").get();
        for (const s of snap.docs) {
          // The phone's openUntil, or 90 s after openAt by the server's
          // clock, whichever is later (a phone's clock may be behind).
          const openUntil = Math.max(millis(s.get("openUntil")), millis(s.get("openAt")) + (s.get("openAt") ? 90_000 : 0));
          byUid.set(s.id, {readAt: millis(s.get("readAt")), openUntil});
        }
        states.set(pairRef.id, byUid);
      }
      // Someone is looking at the chat: their app clears it when they leave.
      if ([...byUid.values()].some((s) => s.openUntil > now)) continue;
      const sender = String(d.get("senderId") ?? "");
      const recipient = [...byUid.entries()].find(([uid]) => uid !== sender)?.[1];
      if (!recipient || recipient.readAt < millis(d.get("createdAt"))) continue;
      due.push(d);
    }
    if (due.length > 0) {
      const batch = db.batch();
      due.forEach((d) => batch.delete(d.ref));
      await batch.commit();
      deleted += due.length;
    }
    if (q.size < 400) break;
  }
  return deleted;
}

/** A deleted chat message takes its photo / voice file with it. */
export const onMessageDeleted = onDocumentDeleted(
  {document: "pairs/{pairId}/messages/{messageId}", region: REGION},
  async (event) => {
    const path = event.data?.data()?.mediaPath;
    if (typeof path !== "string" || path.length === 0) return;
    try {
      await getStorage().bucket().file(path).delete({ignoreNotFound: true});
    } catch (e) {
      logger.warn("chat media delete failed", {path, e});
    }
  },
);

export const onGoodnightWritten = onDocumentWritten(
  {document: "pairs/{pairId}/goodnights/{night}", region: REGION},
  async (event) => {
    const before = (event.data?.before.data()?.entries ?? {}) as Record<string, unknown>;
    const after = (event.data?.after.data()?.entries ?? {}) as Record<string, unknown>;
    const added = Object.keys(after).filter((uid) => !(uid in before));
    if (added.length === 0) return;
    const pairId = event.params.pairId;
    const pair = (await db.doc(`pairs/${pairId}`).get()).data() as PairDoc | undefined;
    if (!pair || pair.status !== "active") return;
    // The insights count of nights you both said goodnight: the app only
    // loads recent nights, so the server keeps the running total. The marker
    // doc makes a redelivered event count once.
    if (pair.memberIds.every((m) => m in after) && !pair.memberIds.every((m) => m in before)) {
      try {
        await db.runTransaction(async (tx) => {
          const marker = db.doc(`pairs/${pairId}/goodnightsCounted/${event.params.night}`);
          if ((await tx.get(marker)).exists) return;
          tx.create(marker, {at: FieldValue.serverTimestamp()});
          tx.update(db.doc(`pairs/${pairId}`), {"stats.goodnightsBoth": FieldValue.increment(1)});
        });
      } catch (e) {
        logger.warn("goodnight count failed", {pairId, e});
      }
    }
    for (const uid of added) {
      try {
        await markActivity(pairId, uid);
      } catch (e) {
        logger.warn("markActivity failed for goodnight", {pairId, e});
      }
      const to = pair.memberIds.find((m) => m !== uid);
      if (!to) continue;
      const both = to in after;
      const user = await getUser(uid);
      await notify(to, {
        channel: "chat",
        type: "goodnight",
        title: `${firstName(user)} said goodnight 🌙`,
        body: both ? "Sweet dreams, you two 💫" : "Say goodnight back",
        data: {route: "/goodnight", pairId},
        prefKey: "chat",
        // A goodnight is expected late; don't drop it for quiet hours.
        ignoreQuiet: !both,
      });
    }
  },
);

/** The goodnight night in [tz] at [now]: today, or yesterday before 05:00 (Goodnight.keyFor). */
function nightKey(now: Date, tz: string): string {
  return localDateKey(new Date(now.getTime() - 5 * 3600 * 1000), tz);
}

/**
 * Nudges each member of [pair] who hasn't said goodnight yet, at 21:00 in
 * their own timezone (partners can live apart). Returns how many were told.
 */
export async function remindGoodnight(
  pairRef: FirebaseFirestore.DocumentReference,
  pair: PairDoc,
  now: Date,
): Promise<number> {
  // Timezones come from the pair doc (memberTimezones, kept by
  // onUserTimezone), so profiles are read only for someone being told.
  const known = pair.memberTimezones ?? {};
  const users = new Map<string, Promise<UserDoc>>();
  const userOf = (u: string) => {
    if (!users.has(u)) users.set(u, getUser(u));
    return users.get(u)!;
  };
  const nights = new Map<string, Promise<Record<string, unknown>>>();
  const entriesOf = (night: string) => {
    if (!nights.has(night)) {
      nights.set(night, pairRef.collection("goodnights").doc(night).get()
        .then((d) => (d.get("entries") ?? {}) as Record<string, unknown>));
    }
    return nights.get(night)!;
  };
  let sent = 0;
  for (const uid of pair.memberIds) {
    let own = known[uid];
    if (own === undefined) {
      // A pair from before memberTimezones: read the profile once and keep it.
      own = (await userOf(uid)).timezone ?? null;
      await pairRef.update({[`memberTimezones.${uid}`]: own})
        .catch((e) => logger.warn("memberTimezones backfill failed", {pairId: pairRef.id, e}));
    }
    const tz = own ?? pair.timezone;
    if (localHour(now, tz) !== GOODNIGHT_HOUR) continue;
    // The app files tonight under the date on the person's own phone, or
    // under the partner's night when they live in another timezone and
    // either of them already wrote there (Goodnight.tonight in the app).
    const partner = pair.memberIds.find((m) => m !== uid);
    let entries = await entriesOf(localDateKey(now, tz));
    const theirTz = partner ? known[partner] : undefined;
    if (!(uid in entries) && !(partner && partner in entries) && theirTz) {
      const theirKey = nightKey(now, theirTz);
      if (theirKey !== localDateKey(now, tz)) {
        const theirs = await entriesOf(theirKey);
        if (uid in theirs || (partner && partner in theirs)) entries = theirs;
      }
    }
    if (uid in entries) continue;
    const partnerName = partner ? firstName(await userOf(partner), "your person") : "your person";
    await notify(uid, {
      channel: "chat",
      type: "goodnight_reminder",
      title: "Time to say goodnight 🌙",
      body: partner && partner in entries ?
        `${partnerName} already did. Say goodnight back` :
        `Share the best moment of your day with ${partnerName}`,
      data: {route: "/goodnight", pairId: pairRef.id},
      prefKey: "chat",
      user: await userOf(uid),
    });
    sent++;
  }
  return sent;
}
