/**
 * Account management (F13): FCM token registration, memories export,
 * account deletion (Play requirement) and the daily cleanup job.
 */
import {randomUUID} from "node:crypto";
import {ZipArchive} from "archiver";
import type {Readable} from "node:stream";
import {onCall} from "firebase-functions/v2/https";
import {onSchedule} from "firebase-functions/v2/scheduler";
import {onDocumentWritten} from "firebase-functions/v2/firestore";
import {previewMode} from "./notificationPreview";
import {getAuth} from "firebase-admin/auth";
import {DocumentData, Query, QueryDocumentSnapshot} from "firebase-admin/firestore";
import {
  db,
  bucket,
  REGION,
  SCHEDULE_OPTS,
  CALLABLE_OPTS,
  FieldValue,
  Timestamp,
  UserDoc,
  requireAuth,
  userError,
  safeTz,
  str,
  logger,
  getUser,
  firstName,
  notify,
} from "./common";
import {downloadUrl} from "./thumbnails";
import {unpairInternal} from "./pairing";
import {UNSENT_PREVIEW} from "./chat";
import {cleanMissing} from "./emoji";
import {cleanLanguage} from "./language";
import {isDemoLogin} from "./demo";

const MAX_TOKENS = 10;
const EXPORT_TTL_MS = 7 * 86_400_000;

/** Adds (or with `remove: true` removes) a device token for the caller. */
export const registerFcmToken = onCall<{token?: string; remove?: boolean; timezone?: string; missingEmoji?: string; language?: string; notificationPreview?: string}>(
  CALLABLE_OPTS,
  async (req) => {
    const uid = requireAuth(req);
    const token = str(req.data?.token, 4096);
    if (!token) throw userError("invalid-argument", "bad-token", "Missing token.");
    const requested = req.data?.notificationPreview;
    if (requested !== undefined && !["full", "name", "generic"].includes(requested)) {
      throw userError("invalid-argument", "bad-notification-preview", "Unknown notification preview mode.");
    }
    const ref = db.doc(`devices/${uid}`);
    const appliedPreview = await db.runTransaction(async (tx) => {
      const snap = await tx.get(ref);
      const current: string[] = (snap.get("tokens") as string[] | undefined) ?? [];
      let tokens = current.filter((t) => t !== token);
      if (!req.data?.remove) tokens = [...tokens, token].slice(-MAX_TOKENS);
      const previous = snap.get("notificationPreviews");
      const known = Array.isArray(previous) ? previous : [];
      const notificationPreviews = tokens.map((t) => ({
        token: t,
        mode: t === token && requested !== undefined ? requested : previewMode(known.find((p) => p?.token === t)?.mode),
      }));
      tx.set(ref, {
        tokens,
        notificationPreviews,
        updatedAt: FieldValue.serverTimestamp(),
        // The emoji this phone draws as a box: notifications to it swap them.
        ...(!req.data?.remove && typeof req.data?.missingEmoji === "string" ?
          {missingEmoji: cleanMissing(req.data.missingEmoji)} :
          {}),
        // Notifications to it are in the app's language.
        ...(!req.data?.remove && typeof req.data?.language === "string" ?
          {language: cleanLanguage(req.data.language)} :
          {}),
      }, {merge: true});
      return notificationPreviews.find((p) => p.token === token)?.mode;
    });
    // Remove the token from any other account that used this device before.
    if (!req.data?.remove) {
      const others = await db.collection("devices").where("tokens", "array-contains", token).get();
      await Promise.all(
        others.docs.filter((d) => d.id !== uid).map((d) => db.runTransaction(async (tx) => {
          const latest = await tx.get(d.ref);
          const previews = latest.get("notificationPreviews");
          tx.update(d.ref, {
            tokens: FieldValue.arrayRemove(token),
            notificationPreviews: Array.isArray(previews) ? previews.filter((p) => p?.token !== token) : [],
          });
        })),
      );
    }
    const tz = req.data?.timezone;
    if (typeof tz === "string" && tz && safeTz(tz) === tz) {
      await db.doc(`users/${uid}`).set({timezone: tz}, {merge: true});
    }
    return {ok: true, ...(appliedPreview ? {notificationPreview: appliedPreview} : {})};
  },
);

/**
 * Copies a member's timezone onto their pair (memberTimezones), so hourly
 * jobs can tell whose evening it is from the pair doc alone, without
 * reading every profile. Runs when the timezone or the pair changes.
 */
export const onUserTimezone = onDocumentWritten({document: "users/{uid}", region: REGION}, async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  const tzOf = (d: DocumentData | undefined) => (typeof d?.timezone === "string" && d.timezone ? d.timezone : null);
  if (typeof after?.pairId !== "string" || !after.pairId) return;
  if (before?.pairId === after.pairId && tzOf(before) === tzOf(after)) return;
  try {
    // Triggers can arrive out of order: write what the profile says now,
    // so an older change can't land last.
    const now = (await db.doc(`users/${event.params.uid}`).get()).data();
    const pairId = now?.pairId;
    if (typeof pairId !== "string" || !pairId) return;
    await db.doc(`pairs/${pairId}`).update({[`memberTimezones.${event.params.uid}`]: tzOf(now)});
  } catch (e) {
    logger.warn("memberTimezones update failed", {pairId: after.pairId, e});
  }
});

function tsToIso(v: unknown): unknown {
  if (v instanceof Timestamp) return v.toDate().toISOString();
  if (Array.isArray(v)) return v.map(tsToIso);
  if (v && typeof v === "object") {
    return Object.fromEntries(Object.entries(v as Record<string, unknown>).map(([k, x]) => [k, tsToIso(x)]));
  }
  return v;
}

const plain = (d: QueryDocumentSnapshot<DocumentData>) => ({id: d.id, ...(tsToIso(d.data()) as object)});

/**
 * The pair the caller left (or was left by) within the last 7 days, whose
 * memories can still be exported before they're deleted — or null. The app
 * shows "Save your memories with …" on the pairing screen while it lasts.
 */
export const recentPair = onCall(CALLABLE_OPTS, async (req) => {
  const uid = requireAuth(req);
  const me = await getUser(uid);
  if (me.pairId) return {pair: null};
  // array-contains only (no composite index needed); a user has few pairs.
  const pairs = await db.collection("pairs").where("memberIds", "array-contains", uid).get();
  const now = Date.now();
  const open = pairs.docs
    .filter((p) => p.get("status") === "unpaired")
    .filter((p) => ((p.get("deleteAfter") as Timestamp | undefined)?.toMillis() ?? 0) > now)
    .sort((a, b) => ((b.get("unpairedAt") as Timestamp | undefined)?.toMillis() ?? 0) -
      ((a.get("unpairedAt") as Timestamp | undefined)?.toMillis() ?? 0));
  const last = open[0];
  if (!last) return {pair: null};
  const partnerUid = ((last.get("memberIds") as string[] | undefined) ?? []).find((m) => m !== uid);
  // The partner may have deleted their account: then just "your person".
  const partner = partnerUid ? await getUser(partnerUid).catch(() => undefined) : undefined;
  return {
    pair: {
      pairId: last.id,
      partnerName: firstName(partner),
      // Gone for good: pairing again can't bring anything back.
      partnerDeleted: !partner || Object.keys(partner).length === 0,
      until: (last.get("deleteAfter") as Timestamp).toMillis(),
    },
  };
});

/**
 * Builds a zip with every memory photo + a memories.json and returns a link
 * valid for 7 days. Works for the current pair and, during the 7-day window
 * after unpairing, for the previous one (pass `pairId`).
 */
export const exportMemories = onCall<{pairId?: string}>(
  {...CALLABLE_OPTS, memory: "1GiB", timeoutSeconds: 540},
  async (req) => {
    const uid = requireAuth(req);
    const user = (await db.doc(`users/${uid}`).get()).data() as UserDoc | undefined;
    const pairId = str(req.data?.pairId, 128) || user?.pairId;
    if (!pairId) throw userError("failed-precondition", "not-paired", "There are no memories to export yet.");
    const pairRef = db.doc(`pairs/${pairId}`);
    const pair = await pairRef.get();
    if (!pair.exists || !((pair.get("memberIds") as string[] | undefined) ?? []).includes(uid)) {
      throw userError("permission-denied", "wrong-pair", "You can't export these memories.");
    }
    await startExport(uid);
    try {
      return await buildExport(uid, pairId, pairRef, pair);
    } finally {
      await db.doc(`exportTries/${uid}`).set({runningUntil: 0}, {merge: true}).catch(() => undefined);
    }
  },
);

/** Exports one person may make a day: each builds a whole zip. */
export const EXPORTS_PER_DAY = 5;

/** One export at a time per person, and a few a day. */
async function startExport(uid: string): Promise<void> {
  const ref = db.doc(`exportTries/${uid}`);
  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    const now = Date.now();
    const day = new Date(now).toISOString().slice(0, 10);
    if (Number(snap.get("runningUntil") ?? 0) > now) {
      throw userError("resource-exhausted", "export-running", "Your export is still being made. It'll be ready soon.");
    }
    const count = snap.get("day") === day ? Number(snap.get("count") ?? 0) : 0;
    if (count >= EXPORTS_PER_DAY) {
      throw userError("resource-exhausted", "too-many-exports", "That's enough exports for today. Try again tomorrow.");
    }
    // Ends with the call (or by itself after the function's longest run).
    tx.set(ref, {day, count: count + 1, runningUntil: now + 600_000});
  });
}

async function buildExport(
  uid: string,
  pairId: string,
  pairRef: FirebaseFirestore.DocumentReference,
  pair: FirebaseFirestore.DocumentSnapshot,
) {

  const [items, questions, countdowns, missMeters, timeline, shrines, todoLists, todos, wishes, messages, goodnights,
    capsuleDocs] =
    await Promise.all([
    pairRef.collection("items").orderBy("createdAt", "asc").get(),
    pairRef.collection("dailyQuestions").where("revealed", "==", true).get(),
    pairRef.collection("countdowns").get(),
    pairRef.collection("missMeters").where("revealed", "==", true).get(),
    pairRef.collection("timeline").orderBy("date", "asc").get(),
    pairRef.collection("shrines").get(),
    pairRef.collection("todoLists").get(),
    pairRef.collection("todos").get(),
    pairRef.collection("wishes").get(),
    pairRef.collection("messages").orderBy("createdAt", "asc").get(),
    pairRef.collection("goodnights").get(),
    pairRef.collection("capsules").orderBy("createdAt", "asc").get(),
  ]);

  // Reasons, letters and surprises: yours, and those to you that have
  // unlocked. A sealed one to you stays sealed.
  const nowMs = Date.now();
  const capsules = await Promise.all(
    capsuleDocs.docs
      .filter((c) => c.get("authorId") === uid ||
        ((c.get("unlockAt") as Timestamp | undefined)?.toMillis() ?? Infinity) <= nowMs)
      .map(async (c) => {
        const content = await c.ref.collection("content").doc("main").get();
        return {...plain(c), content: content.exists ? tsToIso(content.data()) : null} as
          Record<string, unknown> & {id: string; content: {photoPath?: unknown} | null};
      }),
  );

  const b = bucket();
  const date = new Date().toISOString().slice(0, 10);
  const path = `exports/${uid}/duosy-memories-${date}-${Date.now()}.zip`;
  const out = b.file(path);
  const token = randomUUID();
  const writeStream = out.createWriteStream({
    resumable: false,
    contentType: "application/zip",
    metadata: {
      // The name the download is saved under (not the storage path).
      contentDisposition: `attachment; filename="Duosy memories ${date}.zip"`,
      metadata: {firebaseStorageDownloadTokens: token},
    },
  });
  const archive = new ZipArchive({zlib: {level: 1}}); // photos are already compressed
  const done = new Promise<void>((resolve, reject) => {
    writeStream.on("finish", () => resolve());
    writeStream.on("error", reject);
    archive.on("error", reject);
  });
  archive.pipe(writeStream);

  const json = {
    exportedAt: new Date().toISOString(),
    pair: {id: pairId, mode: pair.get("mode"), pairedAt: tsToIso(pair.get("pairedAt"))},
    items: items.docs.map(plain),
    dailyQuestions: questions.docs.map(plain),
    countdowns: countdowns.docs.map(plain),
    missMeters: missMeters.docs.map(plain),
    timeline: timeline.docs.map(plain),
    shrines: shrines.docs.map(plain),
    todoLists: todoLists.docs.map(plain),
    todos: todos.docs.map(plain),
    wishes: wishes.docs.map(plain),
    chat: messages.docs.map(plain),
    goodnights: goodnights.docs.map(plain),
    capsules,
  };
  // One entry at a time: queued all at once, a big chat would open
  // thousands of photo downloads together.
  // The upload failing is seen here, not only at the end.
  done.catch(() => undefined);
  const put = (source: string | Readable, name: string) => Promise.race([done, new Promise<void>((resolve, reject) => {
    const ok = () => {
      archive.off("error", fail);
      if (typeof source !== "string") source.off("error", fail);
      resolve();
    };
    const fail = (e: unknown) => {
      archive.off("entry", ok);
      archive.abort();
      reject(e);
    };
    archive.once("entry", ok);
    archive.once("error", fail);
    // A photo that can't be read (deleted meanwhile): archiver never hears.
    if (typeof source !== "string") source.once("error", fail);
    archive.append(source, {name});
  })]);
  await put(JSON.stringify(json, null, 2), "memories.json");

  // Every photo, once each: memories, chat photos, letters, the timeline,
  // wishes and the shrines.
  const added = new Set<string>();
  const dayOf = (v: unknown) => v instanceof Timestamp ? v.toDate().toISOString().slice(0, 10) : "undated";
  const addPhoto = async (path: unknown, folder: string, name: string) => {
    if (typeof path !== "string" || !path || added.has(path)) return;
    // Paths come from pair docs members wrote: never read outside this pair.
    if (!path.startsWith(`pairs/${pairId}/`) || path.includes("..")) return;
    const f = b.file(path);
    const [exists] = await f.exists();
    if (!exists) return;
    added.add(path);
    const ext = path.match(/[.](jpe?g|png|webp|heic)$/i)?.[0] ?? ".jpg";
    await put(f.createReadStream(), `${folder}/${name}${ext}`);
  };
  for (const item of items.docs) {
    await addPhoto(item.get("storagePath"), "photos", `${dayOf(item.get("createdAt"))}_${item.id}`);
  }
  for (const m of messages.docs) {
    // Photos only: never a view-once snap, and no voice notes.
    if (m.get("type") !== "photo" || m.get("deletedAt")) continue;
    await addPhoto(m.get("mediaPath"), "chat", `${dayOf(m.get("createdAt"))}_${m.id}`);
  }
  for (const c of capsules) {
    await addPhoto(c.content?.photoPath, "letters", `${dayOf(capsuleDocs.docs.find((d) => d.id === c.id)?.get("createdAt"))}_${c.id}`);
  }
  for (const t of timeline.docs) {
    await addPhoto(t.get("photoPath"), "timeline", `${dayOf(t.get("date"))}_${t.id}`);
  }
  for (const n of goodnights.docs) {
    const entries = (n.get("entries") ?? {}) as Record<string, {momentPhotoPath?: unknown}>;
    for (const [uid, e] of Object.entries(entries)) {
      await addPhoto(e?.momentPhotoPath, "goodnights", `${n.id}_${uid}`);
    }
  }
  for (const w of wishes.docs) await addPhoto(w.get("photoPath"), "wishes", w.id);
  for (const sh of shrines.docs) {
    await addPhoto(sh.get("coverPath"), "shrines", `${sh.id}_cover`);
    const photos = sh.get("photos");
    if (Array.isArray(photos)) {
      for (let i = 0; i < photos.length; i++) await addPhoto(photos[i], "shrines", `${sh.id}_${i + 1}`);
    }
  }
  await archive.finalize();
  await done;

  let url: string;
  try {
    // Needs the "Service Account Token Creator" role for signBlob.
    [url] = await out.getSignedUrl({action: "read", expires: Date.now() + EXPORT_TTL_MS});
  } catch (e) {
    logger.warn("getSignedUrl failed, using token URL (deleted after 7 days by dailyCleanup)", {e});
    url = downloadUrl(b.name, path, token);
  }
  return {url, expiresAt: Date.now() + EXPORT_TTL_MS, items: items.size};
}

/** BulkWriter ops return promises; log failures instead of leaving them unhandled. */
function quiet(p: Promise<unknown>): void {
  p.catch((e) => logger.warn("bulk write failed", {e}));
}

async function deleteQuery(q: Query): Promise<number> {
  const snap = await q.get();
  const writer = db.bulkWriter();
  snap.docs.forEach((d) => quiet(writer.delete(d.ref)));
  await writer.close();
  return snap.size;
}

/**
 * Deletes the caller's account: unpairs, removes their items, answers,
 * files, tokens and profile, then deletes the Auth user. Google's reviewers
 * try this too: the demo account loses everything but its sign-in, so the
 * next review can still get in.
 */
export const deleteAccount = onCall(
  {...CALLABLE_OPTS, timeoutSeconds: 540, memory: "512MiB"},
  async (req) => {
    const uid = requireAuth(req);
    // Other phones signed in to this account are shut out first: they'd
    // otherwise write the profile and device token back while it's deleted.
    // (Undone below if the delete fails, so the account still works.)
    try {
      await getAuth().updateUser(uid, {disabled: true});
      await getAuth().revokeRefreshTokens(uid);
    } catch (e) {
      logger.warn("couldn't disable the account before deleting", {uid, e});
    }
    try {
      const keepLogin = isDemoLogin(req.auth);
      const done = await deleteEverything(uid, keepLogin);
      if (keepLogin) await getAuth().updateUser(uid, {disabled: false});
      return done;
    } catch (e) {
      await getAuth().updateUser(uid, {disabled: false}).catch(() => undefined);
      throw e;
    }
  },
);

async function deleteEverything(uid: string, keepLogin: boolean): Promise<{ok: true}> {
  const user = (await db.doc(`users/${uid}`).get()).data() as UserDoc | undefined;
  if (user?.pairId) {
    try {
      const members = await unpairInternal(user.pairId, uid);
      const partner = members.find((m) => m !== uid);
      if (partner) {
        await notify(partner, {
          channel: "account",
          type: "unpaired",
          title: "Duosy",
          body: `${firstName(user)} deleted their account. Your memories are kept for 7 days: export them from Duosy.`,
          data: {route: "/home", pairId: user.pairId},
        }).catch((e) => logger.warn("partner notice on delete", {uid, e}));
      }
    } catch (e) {
      logger.error("unpair during delete failed", {uid, e});
    }
  }
  const b = bucket();

  // Everything this user contributed to any pair they were part of.
  const pairs = await db.collection("pairs").where("memberIds", "array-contains", uid).get();
  for (const pair of pairs.docs) {
    const items = await pair.ref.collection("items").where("senderId", "==", uid).get();
    // Twenty at a time: one by one, a long history ran past the time limit.
    const files = items.docs.flatMap((item) => [item.get("storagePath"), item.get("thumbPath")])
      .filter((p): p is string => typeof p === "string");
    for (let i = 0; i < files.length; i += 20) {
      await Promise.all(files.slice(i, i + 20).map((p) => b.file(p).delete({ignoreNotFound: true})));
    }
    const writer = db.bulkWriter();
    items.docs.forEach((d) => quiet(writer.delete(d.ref)));
    const taps = await pair.ref.collection("taps").where("senderId", "==", uid).get();
    taps.docs.forEach((d) => quiet(writer.delete(d.ref)));
    const qs = await pair.ref.collection("dailyQuestions").get();
    qs.docs.forEach((q) => {
      quiet(writer.delete(q.ref.collection("private").doc(uid)));
      quiet(writer.update(q.ref, {[`answers.${uid}`]: FieldValue.delete()}));
    });
    const meters = await pair.ref.collection("missMeters").get();
    meters.docs.forEach((m) => {
      quiet(writer.delete(m.ref.collection("private").doc(uid)));
      quiet(writer.update(m.ref, {[`values.${uid}`]: FieldValue.delete()}));
    });
    // Capsules this user wrote (with their locked content), their shrine
    // and timeline moments, and the photos they uploaded for them.
    const capsules = await pair.ref.collection("capsules").where("authorId", "==", uid).get();
    capsules.docs.forEach((c) => {
      quiet(writer.delete(c.ref.collection("content").doc("main")));
      quiet(writer.delete(c.ref));
    });
    quiet(writer.delete(pair.ref.collection("shrines").doc(uid)));
    const moments = await pair.ref.collection("timeline").where("createdBy", "==", uid).get();
    moments.docs.forEach((m) => quiet(writer.delete(m.ref)));
    await b.deleteFiles({prefix: `pairs/${pair.id}/media/${uid}/`});
    // Gift wishes they made (and the photos above), and their secret claims.
    const gifts = await pair.ref.collection("wishes").where("ownerUid", "==", uid).get();
    gifts.docs.forEach((g) => quiet(writer.delete(g.ref)));
    const claims = await pair.ref.collection("wishClaims").where("claimedBy", "==", uid).get();
    claims.docs.forEach((c) => quiet(writer.delete(c.ref)));
    // Chat: their messages, chat state, goodnight entries and voice files.
    const messages = await pair.ref.collection("messages").where("senderId", "==", uid).get();
    messages.docs.forEach((m) => quiet(writer.delete(m.ref)));
    // The partner's replies keep a short copy of the message they answer:
    // their words mustn't outlive the account (as when unsending one).
    // Events only use it to tell a snap from a photo, so they keep theirs.
    const replies = await pair.ref.collection("messages").where("replyTo.senderId", "==", uid).get();
    replies.docs
      .filter((r) => r.get("senderId") !== uid && r.get("type") !== "event")
      .forEach((r) => quiet(writer.update(r.ref, {"replyTo.preview": UNSENT_PREVIEW})));
    // Reactions they left on the partner's messages.
    const reactedMessages = await pair.ref.collection("messages").where(`reactions.${uid}`, "!=", null).get();
    reactedMessages.docs
      .filter((m) => m.get("senderId") !== uid)
      .forEach((m) => quiet(writer.update(m.ref, {[`reactions.${uid}`]: FieldValue.delete()})));
    quiet(writer.delete(pair.ref.collection("chatState").doc(uid)));
    const nights = await pair.ref.collection("goodnights").get();
    nights.docs.forEach((n) => quiet(writer.update(n.ref, {[`entries.${uid}`]: FieldValue.delete()})));
    await b.deleteFiles({prefix: `pairs/${pair.id}/audio/${uid}/`});
    // Their mood history.
    const moods = await pair.ref.collection("moods").where("uid", "==", uid).get();
    moods.docs.forEach((m) => quiet(writer.delete(m.ref)));
    // Reactions this user left on the partner's items.
    const reacted = await pair.ref.collection("items").where(`reactions.${uid}`, "!=", null).get();
    reacted.docs.forEach((d) => quiet(writer.update(d.ref, {[`reactions.${uid}`]: FieldValue.delete()})));
    quiet(writer.update(pair.ref, {[`latestItemByUser.${uid}`]: FieldValue.delete()}));
    await writer.close();
  }

  await deleteQuery(db.collection("usage").where("uid", "==", uid));
  // Notices held for their quiet hours.
  await deleteQuery(db.collection("deferredNotices").where("uid", "==", uid));
  await deleteQuery(db.collection("invites").where("inviterUid", "==", uid));
  await Promise.all([
    db.doc(`devices/${uid}`).delete(),
    db.doc(`entitlements/${uid}`).delete(),
    db.doc(`inviteTries/${uid}`).delete(),
    db.doc(`exportTries/${uid}`).delete(),
    db.recursiveDelete(db.doc(`users/${uid}`)),
    b.deleteFiles({prefix: `users/${uid}/`}),
    b.deleteFiles({prefix: `exports/${uid}/`}),
  ]);
  try {
    if (!keepLogin) await getAuth().deleteUser(uid);
  } catch (e) {
    logger.error("Auth deleteUser failed", {uid, e});
  }
  logger.info("Account deleted", {uid});
  return {ok: true};
}

/**
 * Daily: delete pairs whose post-unpair export window has passed, old
 * exports and expired invites.
 */
export const dailyCleanup = onSchedule(
  {schedule: "30 3 * * *", timeZone: "Europe/London", ...SCHEDULE_OPTS, timeoutSeconds: 540, memory: "512MiB"},
  async () => {
    const now = Timestamp.now();
    const b = bucket();

    const due = await db.collection("pairs").where("status", "==", "unpaired").where("deleteAfter", "<=", now).get();
    for (const pair of due.docs) {
      try {
        await b.deleteFiles({prefix: `pairs/${pair.id}/`});
        await db.recursiveDelete(pair.ref);
        await db.doc(`callLocks/${pair.id}`).delete();
      } catch (e) {
        logger.error("pair cleanup failed", {pairId: pair.id, e});
      }
    }

    const [files] = await b.getFiles({prefix: "exports/"});
    const cutoff = Date.now() - EXPORT_TTL_MS;
    for (const f of files) {
      const created = Date.parse(String((f.metadata as {timeCreated?: string}).timeCreated ?? ""));
      if (!Number.isNaN(created) && created < cutoff) await f.delete({ignoreNotFound: true});
    }

    const invites = await deleteQuery(db.collection("invites").where("expiresAt", "<=", Timestamp.fromMillis(Date.now() - 86_400_000)));
    logger.info("dailyCleanup", {pairs: due.size, invites});
  },
);
