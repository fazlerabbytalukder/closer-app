/**
 * Shared helpers for all Duosy functions: Firebase Admin handles, auth and
 * membership checks, timezone maths and FCM sending (with quiet hours).
 */
import {initializeApp, getApps} from "firebase-admin/app";
import {cleanMissing, drawable} from "./emoji";
import {cleanLanguage, inLanguage} from "./language";
import {notificationGroups, previewMode, PreviewMode, withNotificationPreview} from "./notificationPreview";
import {getFirestore, FieldValue, Timestamp, DocumentReference, DocumentData} from "firebase-admin/firestore";
import {getStorage} from "firebase-admin/storage";
import {getMessaging, MulticastMessage} from "firebase-admin/messaging";
import {setGlobalOptions} from "firebase-functions/v2";
import {HttpsError, CallableRequest} from "firebase-functions/v2/https";
import * as logger from "firebase-functions/logger";

if (getApps().length === 0) initializeApp();

export const db = getFirestore();
db.settings({ignoreUndefinedProperties: true});
export const bucket = () => getStorage().bucket();
export {FieldValue, Timestamp, logger};

/** All functions live next to the eur3 Firestore database. */
export const REGION = "europe-west1";

/** Storage triggers must run in the default bucket's region (us-east1). */
export const STORAGE_REGION = "us-east1";

setGlobalOptions({region: REGION, maxInstances: 20});

/**
 * Callable functions reject requests without a valid App Check token, like
 * Firestore, Storage and Auth (enforced in the console). Off in the local
 * emulators: the app and the tests send no token there.
 */
export const ENFORCE_APP_CHECK = process.env.FUNCTIONS_EMULATOR !== "true";

/**
 * Scheduled jobs: a fraction of a vCPU (by memory, as on 1st gen) instead of
 * a whole one. They mostly wait on Firestore, and request-based billing
 * charges the CPU for that waiting too. One request at a time, which a
 * fractional CPU needs and a schedule never exceeds.
 */
export const SCHEDULE_OPTS = {region: REGION, cpu: "gcf_gen1", concurrency: 1} as const;

export const CALLABLE_OPTS = {
  region: REGION,
  enforceAppCheck: ENFORCE_APP_CHECK,
} as const;

/** Free-tier limits (mirrors lib/core/data/closer_backend.dart FreeLimits). */
export const FREE = {
  sendsPerDay: 10,
  rewardedExtraSends: 3,
  rewardedGrantsPerDay: 1,
  countdowns: 3,
  tapCooldownMs: 10_000,
  /** Cap even for Plus: each send is stored for good and paid for. */
  plusSendsPerDay: 100,
  /** Minutes of calls a free pair has a day: none, calls are Plus. */
  callMinutesPerDay: 0,
  /**
   * Minutes of calls a Plus pair has a day (both partners together). Calls
   * are paid by the minute: an hour a day every day still costs less than
   * the subscription brings in.
   */
  plusCallMinutesPerDay: 60,
} as const;

export type PairMode = "couple" | "friends";

/**
 * The emoji that ends a warm notification, and the one for a letter. Best
 * friends get no hearts. Same as PairMode.warm and .post in the app.
 */
export const warmEmoji = (mode?: PairMode): string => (mode === "friends" ? "✨" : "💗");
export const postEmoji = (mode?: PairMode): string => (mode === "friends" ? "📬" : "💌");

export interface NotificationPrefs {
  taps?: boolean;
  questions?: boolean;
  reminders?: boolean;
  chat?: boolean;
  quietHours?: {start?: number | null; end?: number | null};
}

export interface UserDoc {
  displayName?: string;
  photoUrl?: string | null;
  pairId?: string | null;
  timezone?: string;
  ageConfirmed18?: boolean;
  notificationPrefs?: NotificationPrefs;
  pendingMode?: PairMode | null;
}

export interface PremiumState {
  active: boolean;
  source: "subscription";
  ownerUid: string | null;
  expiresAt: Timestamp | null;
}

export interface PairDoc {
  memberIds: string[];
  mode: PairMode;
  status: "active" | "unpaired";
  pairedAt: Timestamp;
  timezone?: string;
  /** The pair's day (yyyy-mm-dd) that has its daily question already. */
  lastQuestionDate?: string;
  /** Each member's own timezone (null: none on their profile); kept by onUserTimezone. */
  memberTimezones?: Record<string, string | null>;
  premium?: PremiumState;
  questionPack?: string;
  questionCursor?: Record<string, number>;
  /** Plan the cursors belong to (see QUESTION_PLAN in questions.ts). */
  questionPlan?: number;
  streak?: Record<string, unknown>;
  plant?: Record<string, unknown>;
  lastTapByUser?: Record<string, Timestamp>;
  ownedPacks?: string[];
}

// ------------------------------------------------------------------ errors

/** Error codes the Flutter app maps to LimitReachedException(limit). */
export function limitError(limit: string, message: string, extra: Record<string, unknown> = {}): HttpsError {
  return new HttpsError("resource-exhausted", message, {limit, ...extra});
}

/** User-facing error with a stable `reason` the app can switch on. */
export function userError(
  code:
    | "invalid-argument"
    | "failed-precondition"
    | "not-found"
    | "already-exists"
    | "permission-denied"
    | "resource-exhausted",
  reason: string,
  message: string,
): HttpsError {
  return new HttpsError(code, message, {reason});
}

export function requireAuth(req: CallableRequest<unknown>): string {
  const uid = req.auth?.uid;
  if (!uid) throw new HttpsError("unauthenticated", "Please sign in again.");
  return uid;
}

export function str(v: unknown, max: number, fallback = ""): string {
  if (typeof v !== "string") return fallback;
  return v.trim().slice(0, max);
}

// ------------------------------------------------------------------- pairs

export interface PairContext {
  uid: string;
  user: UserDoc;
  pairId: string;
  pairRef: DocumentReference<DocumentData>;
  pair: PairDoc;
  partnerUid: string;
}

/**
 * Loads the caller's active pair. If [pairId] is given it must match the
 * caller's current pair.
 */
export async function requirePair(uid: string, pairId?: unknown): Promise<PairContext> {
  const userSnap = await db.doc(`users/${uid}`).get();
  const user = (userSnap.data() ?? {}) as UserDoc;
  const current = user.pairId;
  if (!current) throw userError("failed-precondition", "not-paired", "You're not connected to anyone yet.");
  if (typeof pairId === "string" && pairId && pairId !== current) {
    throw userError("permission-denied", "wrong-pair", "That pair is no longer yours.");
  }
  const pairRef = db.doc(`pairs/${current}`);
  const pairSnap = await pairRef.get();
  const pair = pairSnap.data() as PairDoc | undefined;
  if (!pair || pair.status === "unpaired" || !pair.memberIds?.includes(uid)) {
    throw userError("failed-precondition", "not-paired", "You're not connected to anyone yet.");
  }
  const partnerUid = pair.memberIds.find((m) => m !== uid) ?? "";
  return {uid, user, pairId: current, pairRef, pair, partnerUid};
}

/**
 * Duosy Plus, free-tier limits and ads. While false every pair is treated
 * as premium (no limits, all packs/themes). Keep in sync with
 * `AppConfig.monetizationEnabled` in lib/core/config.dart.
 */
export const MONETIZATION_ENABLED = false;

/**
 * Audio calls. Off for the launch (they come back later, with video); keep
 * in sync with `AppConfig.callsEnabled` in lib/core/config.dart. The
 * emulator keeps them on, so the tests still cover the call code.
 */
export const CALLS_ENABLED = process.env.FUNCTIONS_EMULATOR === "true";

export function isPremium(pair: PairDoc | undefined, now = Date.now()): boolean {
  if (!MONETIZATION_ENABLED) return true;
  const p = pair?.premium;
  if (!p?.active) return false;
  return !p.expiresAt || p.expiresAt.toMillis() > now;
}

export async function getUser(uid: string): Promise<UserDoc> {
  const snap = await db.doc(`users/${uid}`).get();
  return (snap.data() ?? {}) as UserDoc;
}

/**
 * Each member's own timezone, from the pair doc (memberTimezones, kept by
 * onUserTimezone), so hourly jobs needn't read profiles. A pair from before
 * memberTimezones reads the missing profiles once and keeps them. Falls
 * back to the pair's timezone.
 */
export async function memberTimezonesOf(
  pairRef: FirebaseFirestore.DocumentReference,
  pair: PairDoc,
): Promise<Record<string, string>> {
  const known = pair.memberTimezones ?? {};
  const out: Record<string, string> = {};
  for (const uid of pair.memberIds) {
    let own = known[uid];
    if (own === undefined) {
      own = (await getUser(uid)).timezone ?? null;
      await pairRef.update({[`memberTimezones.${uid}`]: own})
        .catch((e) => logger.warn("memberTimezones backfill failed", {pairId: pairRef.id, e}));
    }
    out[uid] = own ?? pair.timezone ?? "UTC";
  }
  return out;
}

export function firstName(user: UserDoc | undefined, fallback = "Your person"): string {
  const n = (user?.displayName ?? "").trim();
  return n ? n.split(/\s+/)[0] : fallback;
}

// -------------------------------------------------------------------- time

export function safeTz(tz: unknown): string {
  if (typeof tz !== "string" || !tz) return "UTC";
  try {
    new Intl.DateTimeFormat("en-US", {timeZone: tz});
    return tz;
  } catch {
    return "UTC";
  }
}

export interface ZonedParts {
  year: number;
  month: number;
  day: number;
  hour: number;
  minute: number;
}

export function zoned(date: Date, tz: unknown): ZonedParts {
  const f = new Intl.DateTimeFormat("en-US", {
    timeZone: safeTz(tz),
    hourCycle: "h23",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
  });
  const p: Record<string, string> = {};
  for (const part of f.formatToParts(date)) p[part.type] = part.value;
  return {
    year: Number(p.year),
    month: Number(p.month),
    day: Number(p.day),
    hour: Number(p.hour) % 24,
    minute: Number(p.minute),
  };
}

const pad = (n: number) => String(n).padStart(2, "0");

/** yyyy-mm-dd of [date] in [tz]. */
export function localDateKey(date: Date, tz: unknown): string {
  const z = zoned(date, tz);
  return `${z.year}-${pad(z.month)}-${pad(z.day)}`;
}

export function localHour(date: Date, tz: unknown): number {
  return zoned(date, tz).hour;
}

/** Adds [n] days to a yyyy-mm-dd key. */
export function addDays(key: string, n: number): string {
  const [y, m, d] = key.split("-").map(Number);
  return new Date(Date.UTC(y, m - 1, d + n)).toISOString().slice(0, 10);
}

/** Whole days from key [a] to key [b] (b - a). */
export function daysBetween(a: string, b: string): number {
  const [ay, am, ad] = a.split("-").map(Number);
  const [by, bm, bd] = b.split("-").map(Number);
  return Math.round((Date.UTC(by, bm - 1, bd) - Date.UTC(ay, am - 1, ad)) / 86_400_000);
}

/** Offset of [tz] from UTC at [date], in ms (positive east of Greenwich). */
export function tzOffsetMs(date: Date, tz: unknown): number {
  const z = zoned(date, tz);
  const asUtc = Date.UTC(z.year, z.month - 1, z.day, z.hour, z.minute);
  const truncated = Math.floor(date.getTime() / 60_000) * 60_000;
  return asUtc - truncated;
}

/** The next local midnight in [tz] after [date]. */
export function nextLocalMidnight(date: Date, tz: unknown): Date {
  const z = zoned(date, tz);
  const wall = Date.UTC(z.year, z.month - 1, z.day + 1);
  // The offset at midnight itself: on a daylight-saving change day it isn't
  // the one in force now.
  const guess = new Date(wall - tzOffsetMs(date, tz));
  return new Date(wall - tzOffsetMs(guess, tz));
}

export function inQuietHours(prefs: NotificationPrefs | undefined, tz: unknown, now = new Date()): boolean {
  const start = prefs?.quietHours?.start;
  const end = prefs?.quietHours?.end;
  if (typeof start !== "number" || typeof end !== "number" || start === end) return false;
  const h = localHour(now, tz);
  return start < end ? h >= start && h < end : h >= start || h < end;
}

// --------------------------------------------------------------------- FCM

export type Channel =
  | "partner_items"
  | "taps"
  | "daily_question"
  | "streak"
  | "countdowns"
  | "game_turns"
  | "chat"
  | "account";

type PrefKey = "taps" | "questions" | "reminders" | "chat";

export async function getTokens(uid: string): Promise<string[]> {
  return (await getDevice(uid)).tokens;
}

/** A user's push tokens, the newer emoji their phone can't draw, and the app's language there. */
export async function getDevice(uid: string): Promise<{tokens: string[]; missingEmoji: string; language: string; previews: Record<string, PreviewMode>}> {
  const snap = await db.doc(`devices/${uid}`).get();
  const tokens = snap.get("tokens");
  return {
    tokens: Array.isArray(tokens) ? tokens.filter((t): t is string => typeof t === "string") : [],
    missingEmoji: cleanMissing(snap.get("missingEmoji")),
    language: cleanLanguage(snap.get("language")),
    previews: Object.fromEntries((Array.isArray(snap.get("notificationPreviews")) ? snap.get("notificationPreviews") : [])
      .filter((p: {token?: unknown}) => typeof p?.token === "string")
      .map((p: {token: string; mode?: unknown}) => [p.token, previewMode(p.mode)])),
  };
}

/**
 * [message] as the phone can draw it: its text (title, body and data
 * values) with the emoji it lacks swapped for look-alikes.
 */
export function forPhone<T extends Omit<MulticastMessage, "tokens">>(message: T, missingEmoji: string): T {
  if (!missingEmoji) return message;
  const fix = (s: string | undefined) => (s === undefined ? s : drawable(s, missingEmoji));
  const out: T = {...message};
  if (message.notification) {
    out.notification = {...message.notification, title: fix(message.notification.title), body: fix(message.notification.body)};
  }
  if (message.data) {
    out.data = Object.fromEntries(Object.entries(message.data).map(([k, v]) => [k, drawable(v, missingEmoji)]));
  }
  return out;
}

/**
 * [message] with its title and body in [language]. [ownWords]: the body is
 * something a person wrote, which stays as it is.
 */
export function translated<T extends Omit<MulticastMessage, "tokens">>(message: T, language: string, ownWords = false): T {
  if (language === "en") return message;
  const say = (s: string) => inLanguage(s, language);
  const body = (s: string) => (ownWords ? s : say(s));
  const out: T = {...message};
  const n = message.notification;
  if (n) {
    out.notification = {...n, ...(n.title ? {title: say(n.title)} : {}), ...(n.body ? {body: body(n.body)} : {})};
  }
  // Chat is data only: the app shows its title and body.
  const d = message.data;
  if (d?.type === "chat" && typeof d.body === "string") out.data = {...d, body: body(d.body)};
  return out;
}

export async function sendMulticast(
  uid: string,
  english: Omit<MulticastMessage, "tokens">,
  opts: {ownWords?: boolean} = {},
): Promise<void> {
  const {tokens, missingEmoji, language, previews} = await getDevice(uid);
  const message = translated(english, language, opts.ownWords);
  if (tokens.length === 0) return;
  try {
    const dead: string[] = [];
    await Promise.all(notificationGroups(tokens, previews).map(async ({mode, tokens: group}) => {
      try {
        const res = await getMessaging().sendEachForMulticast({...forPhone(withNotificationPreview(message, mode, language), missingEmoji), tokens: group});
        res.responses.forEach((r, i) => {
          const code = r.error?.code;
          if (
            code === "messaging/registration-token-not-registered" ||
            code === "messaging/invalid-registration-token"
          ) {
            dead.push(group[i]);
          } else if (r.error) {
            logger.warn("FCM send failed", {uid, code, msg: r.error.message});
          }
        });
      } catch (e) {
        logger.error("FCM preview group failed", {uid, mode, errorType: e instanceof Error ? e.name : "unknown"});
      }
    }));
    if (dead.length > 0) {
      await db.doc(`devices/${uid}`).set({tokens: FieldValue.arrayRemove(...dead)}, {merge: true});
    }
  } catch (e) {
    logger.error("FCM multicast error", {uid, e});
  }
}

/**
 * Data-only, high-priority message (no `notification` block) so the Dart
 * background handler always runs and can update the home-screen widget.
 * `silent: "1"` tells the app to skip the visible notification (quiet hours
 * or the user's per-type preference).
 */
export async function sendWidgetData(
  uid: string,
  data: Record<string, string>,
  opts: {prefKey?: PrefKey; user?: UserDoc; ttlMs?: number; silent?: boolean} = {},
): Promise<void> {
  const user = opts.user ?? (await getUser(uid));
  const prefs = user.notificationPrefs;
  const prefOff = opts.prefKey ? prefs?.[opts.prefKey] === false : false;
  const silent = opts.silent === true || prefOff || inQuietHours(prefs, user.timezone);
  await sendMulticast(uid, {
    data: {...data, silent: silent ? "1" : "0"},
    android: {priority: "high", ttl: opts.ttlMs ?? 24 * 3600 * 1000},
  });
}

/**
 * When the user's quiet hours end after [now] (to the next quarter hour),
 * or [now] when they're not in them.
 */
export function quietHoursEnd(prefs: NotificationPrefs | undefined, tz: unknown, now = new Date()): Date {
  let t = now.getTime();
  for (let i = 0; i < 96 && inQuietHours(prefs, tz, new Date(t)); i++) {
    t = (Math.floor(t / 900_000) + 1) * 900_000;
  }
  return new Date(t);
}

/**
 * Reminders only make sense at the time: in quiet hours they're skipped,
 * not sent later.
 */
const SKIP_IN_QUIET = new Set(["streak_reminder", "goodnight", "goodnight_reminder", "question", "question_reminder"]);

/** Data keys naming what a notification is about, for its own tag. */
const ITEM_KEYS = ["countdownId", "todoId", "wishId", "itemId", "capsuleId"];

/** Kinds where several can be up at once (none of them shown by LiveSync). */
const PER_ITEM_TAG = new Set(["countdown", "todo_due", "todo_assigned", "todo_done", "wish_added", "reaction", "letter_sealed"]);

/**
 * Android's tag: one notification per tag. Kinds the app also shows itself
 * (LiveSync) keep the bare type so the two replace each other; the rest are
 * tagged per thing, so two countdowns the same morning or two to-dos due
 * today both show instead of the last one only.
 */
export function notificationTag(type: string, data?: Record<string, string>): string {
  if (!PER_ITEM_TAG.has(type)) return type;
  const id = ITEM_KEYS.map((k) => data?.[k]).find((v) => typeof v === "string" && v.length > 0);
  return id ? `${type}:${id}` : type;
}

/**
 * Visible notification on a channel. Not sent when the matching preference
 * is off. In the user's quiet hours it waits for them to end
 * (runDeferredNotices, in quarterHourJobs), except time-bound reminders, which are skipped.
 */
export async function notify(
  uid: string,
  n: {
    channel: Channel;
    title: string;
    body: string;
    type: string;
    data?: Record<string, string>;
    prefKey?: PrefKey;
    ignoreQuiet?: boolean;
    /** Only true at the time ("15 minutes to go"): dropped in quiet hours, not sent later. */
    skipInQuiet?: boolean;
    /**
     * Not urgent (a game turn, the miss-o-meter): someone who set no quiet
     * hours isn't woken for it either; it waits for 08:00 their time.
     */
    nightQuiet?: boolean;
    user?: UserDoc;
  },
): Promise<void> {
  const user = n.user ?? (await getUser(uid));
  const own = user.notificationPrefs;
  if (n.prefKey && own?.[n.prefKey] === false) return;
  const set = typeof own?.quietHours?.start === "number" && own.quietHours.start !== own.quietHours.end;
  const prefs = n.nightQuiet && !set ? {...own, quietHours: {start: 22, end: 8}} as NotificationPrefs : own;
  if (!n.ignoreQuiet && inQuietHours(prefs, user.timezone)) {
    if (n.skipInQuiet || SKIP_IN_QUIET.has(n.type)) return;
    const sendAt = quietHoursEnd(prefs, user.timezone);
    await db.collection("deferredNotices").add({
      uid,
      channel: n.channel,
      title: n.title,
      body: n.body,
      type: n.type,
      data: n.data ?? {},
      prefKey: n.prefKey ?? null,
      sendAt: Timestamp.fromDate(sendAt),
    });
    return;
  }
  await sendMulticast(uid, {
    notification: {title: n.title, body: n.body},
    data: {type: n.type, channel: n.channel, ...(n.data ?? {})},
    android: {
      priority: "normal",
      notification: {channelId: n.channel, tag: notificationTag(n.type, n.data)},
    },
  });
}

/**
 * Chat message push. Android gets a data-only, high-priority message so the
 * app can show it as a chat head (bubble); iOS gets a normal alert.
 * Suppressed in quiet hours (or, with [opts.deferInQuiet], sent when they
 * end) or when chat notifications are off. [opts.ownWords]: the body is what
 * they typed, so it isn't translated.
 */
export async function notifyChat(
  uid: string,
  n: {title: string; body: string; data: Record<string, string>},
  opts: {deferInQuiet?: boolean; ownWords?: boolean} = {},
): Promise<void> {
  const user = await getUser(uid);
  const prefs = user.notificationPrefs;
  // A missed call still comes with chat notifications off: nothing else
  // tells them (the ringing screen's own missed-call notice is off).
  if (prefs?.chat === false && n.data.callBack !== "1") return;
  if (inQuietHours(prefs, user.timezone)) {
    if (opts.deferInQuiet) {
      // Sent by runDeferredNotices through notifyChat again (kind "chat").
      await db.collection("deferredNotices").add({
        uid,
        kind: "chat",
        channel: "chat",
        type: "chat",
        title: n.title,
        body: n.body,
        data: n.data,
        prefKey: null,
        sendAt: Timestamp.fromDate(quietHoursEnd(prefs, user.timezone)),
      });
    }
    return;
  }
  await sendMulticast(uid, {
    data: {...n.data, type: "chat", channel: "chat", title: n.title, body: n.body, silent: "0"},
    android: {priority: "high", ttl: 24 * 3600 * 1000},
    apns: {payload: {aps: {alert: {title: n.title, body: n.body}, sound: "default", "thread-id": "chat"}}},
  }, {ownWords: opts.ownWords});
}

export async function notifyMany(uids: string[], n: Parameters<typeof notify>[1]): Promise<void> {
  await Promise.all(uids.filter(Boolean).map((u) => notify(u, {...n, user: undefined})));
}

/** Runs [jobs] side by side; one failing doesn't stop the others. */
export async function runJobs(label: string, jobs: Record<string, () => Promise<unknown>>): Promise<void> {
  const names = Object.keys(jobs);
  const results = await Promise.allSettled(names.map((n) => jobs[n]()));
  results.forEach((r, i) => {
    if (r.status === "rejected") logger.error(`${label}: ${names[i]} failed`, {e: r.reason});
  });
}
