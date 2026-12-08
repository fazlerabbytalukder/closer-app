/**
 * "How well do you know me?" (F10).
 *
 * A game is 5 questions about one person (the subject); the partner guesses
 * the subject's answers. Questions come from:
 *   - "duosy": the 100 built-in questions (content/games.ts), never repeated
 *     for a pair until all have been used (pair.gameQuestionsUsed);
 *   - "mine":  the subject's own questions (pairs/{pairId}/myQuestions),
 *     written in the app with their true answer already marked;
 *   - "mix":   up to 2 of their own, the rest built-in.
 *
 * Own questions come with their answer, so a game of only those goes
 * straight to the partner's guessing turn. Built-in ones the subject answers
 * first. Hidden answers wait in games/{id}/private/subject until the end.
 *
 * pair.gameSchedule sends a game on chosen weekdays at a local time
 * (scheduledGames), taking turns on who it's about.
 */
import {onCall} from "firebase-functions/v2/https";
import {onSchedule} from "firebase-functions/v2/scheduler";
import {DocumentReference, DocumentData} from "firebase-admin/firestore";
import {
  CALLABLE_OPTS,
  REGION,
  FieldValue,
  Timestamp,
  db,
  firstName,
  getUser,
  localDateKey,
  logger,
  notify,
  requireAuth,
  requirePair,
  safeTz,
  str,
  userError,
  zoned,
  PairDoc,
} from "./common";
import {CUSTOM_MAX_OPTIONS, CUSTOM_MIN_OPTIONS, QUESTIONS_PER_GAME, questionsFor} from "./content/games";

export type GameSource = "duosy" | "mine" | "mix";

/** Own questions in a mixed game. */
const MIX_MINE = 2;

interface GameQuestionDoc {
  text: string;
  options: string[];
  /** Asked by the subject, with their answer already known. */
  preset: boolean;
}

interface MyQuestionDoc {
  authorUid: string;
  text: string;
  options: string[];
  answer: number;
  lastUsedAt?: Timestamp | null;
}

export interface GameSchedule {
  enabled: boolean;
  /** 0 = Sunday … 6 = Saturday, in [timezone]. */
  days: number[];
  hour: number;
  minute: number;
  source: GameSource;
  timezone: string;
  nextSubjectUid?: string;
  lastRunKey?: string | null;
  updatedBy?: string;
}

function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

function parseSource(v: unknown): GameSource {
  return v === "mine" || v === "mix" ? v : "duosy";
}

/** Valid own question, or null. */
function cleanMyQuestion(d: DocumentData | undefined): MyQuestionDoc | null {
  if (!d || typeof d.text !== "string" || !Array.isArray(d.options)) return null;
  const options = d.options.filter((o: unknown) => typeof o === "string" && o.trim()).map((o: string) => o.trim());
  if (options.length < CUSTOM_MIN_OPTIONS || options.length > CUSTOM_MAX_OPTIONS) return null;
  const answer = Number(d.answer);
  if (!Number.isInteger(answer) || answer < 0 || answer >= options.length) return null;
  return {authorUid: String(d.authorUid ?? ""), text: d.text.trim(), options, answer};
}

/**
 * Creates a game about [subjectUid]. Returns its id and status, or throws
 * when "mine" was asked for and the subject has no questions of their own.
 */
export async function createGame(
  pairRef: DocumentReference<DocumentData>,
  subjectUid: string,
  guesserUid: string,
  requested: GameSource,
  scheduled = false,
  pickedIds: string[] = [],
): Promise<{id: string; status: "subjectTurn" | "guesserTurn"; source: GameSource; count: number}> {
  const pairId = pairRef.id;
  const mineSnap = await pairRef.collection("myQuestions").where("authorUid", "==", subjectUid).get();
  const mine = mineSnap.docs
    .map((d) => ({id: d.id, ref: d.ref, q: cleanMyQuestion(d.data()), used: (d.get("lastUsedAt") as Timestamp | null)?.toMillis() ?? 0}))
    .filter((x): x is {id: string; ref: typeof x.ref; q: MyQuestionDoc; used: number} => x.q !== null);

  let source = requested;
  if (source === "mine" && mine.length === 0) {
    if (!scheduled) {
      throw userError("failed-precondition", "no-own-questions", "Write a question of your own first.");
    }
    source = "duosy";
  }
  if (source === "mix" && mine.length === 0) source = "duosy";

  // Own questions: the ones the subject picked, else least recently used
  // first (ties at random).
  const picked = source === "mine" ? mine.filter((m) => pickedIds.includes(m.id)) : [];
  const ownCount = source === "mine" ? Math.min(QUESTIONS_PER_GAME, mine.length) : source === "mix" ? Math.min(MIX_MINE, mine.length) : 0;
  const own = (picked.length > 0 ? picked : shuffle(mine).sort((a, b) => a.used - b.used)).slice(0, ownCount);
  // A game is always 5 questions: fewer of your own are topped up with ours.
  const duosyCount = QUESTIONS_PER_GAME - own.length;

  const ref = pairRef.collection("games").doc();
  const createdAt = Timestamp.now();
  const status = await db.runTransaction(async (tx) => {
    const pair = (await tx.get(pairRef)).data() as (PairDoc & {gameQuestionsUsed?: string[]}) | undefined;
    if (!pair || pair.status !== "active") throw userError("failed-precondition", "not-paired", "You're not connected.");

    // Built-in: ones this pair hasn't had yet; start over once all are used.
    let used = new Set(pair.gameQuestionsUsed ?? []);
    const pool = questionsFor(pair.mode);
    let fresh = pool.filter((q) => !used.has(q.id));
    if (fresh.length < duosyCount) {
      used = new Set();
      fresh = pool;
    }
    const duosy = shuffle(fresh).slice(0, duosyCount);
    for (const q of duosy) used.add(q.id);

    const picked: {q: GameQuestionDoc; answer: number}[] = shuffle([
      ...own.map((o) => ({q: {text: o.q.text, options: o.q.options, preset: true}, answer: o.q.answer})),
      ...duosy.map((d) => ({q: {text: d.text, options: [...d.options], preset: false}, answer: -1})),
    ]);
    const allPreset = picked.every((p) => p.q.preset);
    const status = allPreset ? "guesserTurn" : "subjectTurn";

    tx.set(ref, {
      type: "know-me",
      packId: "duosy",
      source,
      scheduled,
      subjectUid,
      guesserUid,
      questions: picked.map((p) => p.q),
      answers: {subject: [], guesser: []},
      score: 0,
      status,
      createdAt,
      updatedAt: createdAt,
    });
    if (own.length > 0) tx.set(ref.collection("private").doc("subject"), {answers: picked.map((p) => p.answer)});
    if (duosy.length > 0) tx.update(pairRef, {gameQuestionsUsed: [...used]});
    for (const o of own) tx.update(o.ref, {lastUsedAt: createdAt});
    return status;
  });

  logger.info("game created", {pairId, gameId: ref.id, source, scheduled, status});
  return {id: ref.id, status, source, count: own.length + duosyCount};
}

/** Tells whoever has to play next. */
async function notifyTurn(gameId: string, pairId: string, status: string, subjectUid: string, guesserUid: string, scheduled: boolean) {
  const [subject, guesser] = await Promise.all([getUser(subjectUid), getUser(guesserUid)]);
  if (status === "subjectTurn") {
    if (!scheduled) return; // they just started it themselves
    await notify(subjectUid, {
      nightQuiet: true,
      channel: "game_turns",
      type: "game_turn",
      title: "Game time 🎲",
      body: `Answer 5 questions about yourself, then ${firstName(guesser)} guesses.`,
      data: {route: `/games/${gameId}`, pairId, gameId},
      user: subject,
    });
  } else {
    await notify(guesserUid, {
      nightQuiet: true,
      channel: "game_turns",
      type: "game_turn",
      title: `How well do you know ${firstName(subject)}? 🎯`,
      body: `${firstName(subject)} sent you questions. Make your guesses!`,
      data: {route: `/games/${gameId}`, pairId, gameId},
      user: guesser,
    });
  }
}

/** Starts a game about the caller. Older apps send only packId. */
export const startGame = onCall<{pairId?: string; packId?: string; source?: string; questionIds?: unknown}>(
  CALLABLE_OPTS,
  async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid, req.data?.pairId);
  const ids = Array.isArray(req.data?.questionIds) ?
    (req.data!.questionIds as unknown[]).filter((x): x is string => typeof x === "string").slice(0, QUESTIONS_PER_GAME) :
    [];
  const game = await createGame(ctx.pairRef, uid, ctx.partnerUid, parseSource(req.data?.source), false, ids);
  await notifyTurn(game.id, ctx.pairId, game.status, uid, ctx.partnerUid, false);
  const snap = await ctx.pairRef.collection("games").doc(game.id).get();
  const data = snap.data() ?? {};
  return {
    id: game.id,
    ...data,
    createdAt: (data.createdAt as Timestamp | undefined)?.toMillis() ?? Date.now(),
    updatedAt: (data.updatedAt as Timestamp | undefined)?.toMillis() ?? Date.now(),
  };
  },
);

/**
 * The subject answers the built-in questions (own ones send -1: their
 * answer is already known), then the guesser guesses all of them and the
 * score is counted.
 */
export const submitGameAnswers = onCall<{pairId?: string; gameId?: string; answers?: unknown}>(
  CALLABLE_OPTS,
  async (req) => {
    const uid = requireAuth(req);
    const ctx = await requirePair(uid, req.data?.pairId);
    const gameId = str(req.data?.gameId, 40);
    if (!gameId) throw userError("invalid-argument", "bad-game", "Missing game.");
    const ref = ctx.pairRef.collection("games").doc(gameId);
    const secretRef = ref.collection("private").doc("subject");

    let notifyUid = null as string | null;
    let notifyKind = "guesser_turn" as "guesser_turn" | "done";
    let finalScore = 0;
    let total = 0;

    await db.runTransaction(async (tx) => {
      const [snap, secret] = await Promise.all([tx.get(ref), tx.get(secretRef)]);
      if (!snap.exists) throw userError("not-found", "bad-game", "That game doesn't exist.");
      const g = snap.data() as {subjectUid: string; guesserUid: string; questions: Partial<GameQuestionDoc>[]; status: string};
      total = g.questions.length;
      const raw = req.data?.answers;
      if (!Array.isArray(raw) || raw.length !== total) throw userError("invalid-argument", "bad-answers", "Answer every question.");
      const optionCount = (i: number) => (Array.isArray(g.questions[i].options) ? g.questions[i].options!.length : 4);
      const inRange = (n: unknown, i: number) => Number.isInteger(n) && (n as number) >= 0 && (n as number) < optionCount(i);
      const stored: number[] = secret.get("answers") ?? [];

      if (uid === g.subjectUid && g.status === "subjectTurn") {
        // Own (preset) questions keep their stored answer.
        const answers = raw.map((n, i) => (g.questions[i].preset ? stored[i] : n));
        if (!answers.every((n, i) => inRange(n, i))) throw userError("invalid-argument", "bad-answers", "Answer every question.");
        tx.set(secretRef, {answers});
        tx.update(ref, {status: "guesserTurn", updatedAt: FieldValue.serverTimestamp()});
        notifyUid = g.guesserUid;
        notifyKind = "guesser_turn";
      } else if (uid === g.guesserUid && g.status === "guesserTurn") {
        if (!raw.every((n, i) => inRange(n, i))) throw userError("invalid-argument", "bad-answers", "Answer every question.");
        const guesses = raw as number[];
        finalScore = guesses.reduce((s, a, i) => s + (a === stored[i] ? 1 : 0), 0);
        tx.update(ref, {
          "answers.subject": stored,
          "answers.guesser": guesses,
          "score": finalScore,
          "status": "done",
          "updatedAt": FieldValue.serverTimestamp(),
        });
        tx.delete(secretRef);
        notifyUid = g.subjectUid;
        notifyKind = "done";
      } else {
        throw userError("failed-precondition", "not-your-turn", "It's not your turn.");
      }
    });

    const name = firstName(ctx.user);
    if (notifyUid) {
      await notify(notifyUid, {
        nightQuiet: true,
        channel: "game_turns",
        type: notifyKind === "done" ? "game_done" : "game_turn",
        title: notifyKind === "done" ? `${name} finished guessing 🎯` : `${name} finished — your turn 🎲`,
        body:
          notifyKind === "done" ?
            `They got ${finalScore} of ${total} right. See the results!` :
            "How well do you know them? Make your guesses.",
        data: {route: `/games/${gameId}`, pairId: ctx.pairId, gameId},
      });
    }
    return {status: notifyKind === "done" ? "done" : "guesserTurn", score: finalScore};
  },
);

// ------------------------------------------------------- cancel / expiry

/** An unfinished game nobody touched for this long is closed. */
export const GAME_EXPIRY_MS = 48 * 3600 * 1000;

const OPEN = ["subjectTurn", "guesserTurn"];

/** Closes an open game ("cancelled"; [by] is who, or "expired"). */
async function closeGame(ref: DocumentReference<DocumentData>, by: string): Promise<boolean> {
  return db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    if (!snap.exists || !OPEN.includes(String(snap.get("status")))) return false;
    tx.update(ref, {status: "cancelled", cancelledBy: by, updatedAt: FieldValue.serverTimestamp()});
    tx.delete(ref.collection("private").doc("subject"));
    return true;
  });
}

/** Closes the pair's games left unplayed for [GAME_EXPIRY_MS]. */
async function expireStaleGames(pairRef: DocumentReference<DocumentData>, now = Date.now()): Promise<number> {
  const open = await pairRef.collection("games").where("status", "in", OPEN).get();
  let closed = 0;
  for (const d of open.docs) {
    const at = (d.get("updatedAt") as Timestamp | undefined)?.toMillis() ?? 0;
    if (now - at > GAME_EXPIRY_MS && (await closeGame(d.ref, "expired"))) closed++;
  }
  return closed;
}

/** Either player can call off an unfinished game. */
export const cancelGame = onCall<{gameId?: string}>(CALLABLE_OPTS, async (req) => {
  const uid = requireAuth(req);
  const ctx = await requirePair(uid);
  const gameId = str(req.data?.gameId, 40);
  if (!gameId) throw userError("invalid-argument", "bad-game", "Missing game.");
  const ref = ctx.pairRef.collection("games").doc(gameId);
  const game = (await ref.get()).data();
  if (!game || (game.subjectUid !== uid && game.guesserUid !== uid)) {
    throw userError("not-found", "bad-game", "That game doesn't exist.");
  }
  if (!(await closeGame(ref, uid))) throw userError("failed-precondition", "game-over", "This game is already over.");
  return {status: "cancelled"};
});

// ---------------------------------------------------------------- schedule

/** "every day at 9:30 AM", "on Mon, Fri at 8:00 PM". */
function scheduleSentence(s: GameSchedule): string {
  const names = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
  const h12 = s.hour % 12 === 0 ? 12 : s.hour % 12;
  const time = `${h12}:${String(s.minute).padStart(2, "0")} ${s.hour < 12 ? "AM" : "PM"}`;
  const days = s.days.length === 7 ? "every day" : `on ${[1, 2, 3, 4, 5, 6, 0].filter((d) => s.days.includes(d)).map((d) => names[d]).join(", ")}`;
  return `${days} at ${time}`;
}

/** Saves (or turns off) the pair's game schedule. Either partner may. */
export const setGameSchedule = onCall<{enabled?: boolean; days?: unknown; hour?: unknown; minute?: unknown; source?: string}>(
  CALLABLE_OPTS,
  async (req) => {
    const uid = requireAuth(req);
    const ctx = await requirePair(uid);
    const enabled = req.data?.enabled === true;
    const days = Array.isArray(req.data?.days) ?
      [...new Set((req.data!.days as unknown[]).filter((d) => Number.isInteger(d) && (d as number) >= 0 && (d as number) <= 6) as number[])].sort() :
      [];
    const hour = Number(req.data?.hour);
    const minute = Number(req.data?.minute);
    if (enabled && days.length === 0) throw userError("invalid-argument", "bad-schedule", "Pick at least one day.");
    if (!Number.isInteger(hour) || hour < 0 || hour > 23 || !Number.isInteger(minute) || minute < 0 || minute > 59) {
      throw userError("invalid-argument", "bad-schedule", "Pick a time.");
    }
    const old = (ctx.pair as PairDoc & {gameSchedule?: GameSchedule}).gameSchedule;
    const schedule: GameSchedule = {
      enabled,
      days,
      hour,
      minute,
      source: parseSource(req.data?.source),
      timezone: safeTz(ctx.user.timezone ?? ctx.pair.timezone),
      nextSubjectUid: old?.nextSubjectUid && ctx.pair.memberIds.includes(old.nextSubjectUid) ? old.nextSubjectUid : uid,
      // A change today can still send today's game.
      lastRunKey: old?.lastRunKey ?? null,
      updatedBy: uid,
    };
    await ctx.pairRef.update({gameSchedule: schedule});
    // Tell the partner, unless nothing they'd notice changed.
    const changed =
      !old || old.enabled !== schedule.enabled ||
      (schedule.enabled && (old.hour !== hour || old.minute !== minute || old.source !== schedule.source ||
        old.days.join() !== days.join()));
    if (changed && ctx.partnerUid) {
      const name = firstName(ctx.user);
      await notify(ctx.partnerUid, {
        nightQuiet: true,
        channel: "game_turns",
        type: "game_schedule",
        title: schedule.enabled ? `${name} scheduled your games 🎲` : `${name} turned off scheduled games`,
        body: schedule.enabled ?
          `How well do you know me? arrives ${scheduleSentence(schedule)}.` :
          "Games won't arrive on their own any more.",
        data: {route: "/games", pairId: ctx.pairId},
      });
    }
    return schedule;
  },
);

/** Weekday (0 = Sunday) of [date] in [tz]. */
function localWeekday(date: Date, tz: string): number {
  const z = zoned(date, tz);
  return new Date(Date.UTC(z.year, z.month - 1, z.day)).getUTCDay();
}

/**
 * Every 15 minutes: sends the scheduled game to pairs whose day and time
 * have come. Skips a day while the last game is still being played, so
 * games don't pile up.
 */
export const scheduledGames = onSchedule(
  {schedule: "every 15 minutes", region: REGION, timeoutSeconds: 300, memory: "256MiB"},
  async () => {
    const now = new Date();
    const pairs = await db.collection("pairs").where("gameSchedule.enabled", "==", true).get();
    let sent = 0;
    for (const doc of pairs.docs) {
      const pair = doc.data() as PairDoc & {gameSchedule?: GameSchedule};
      const s = pair.gameSchedule;
      if (!s || pair.status !== "active" || pair.memberIds.length !== 2) continue;
      const tz = safeTz(s.timezone);
      const today = localDateKey(now, tz);
      if (s.lastRunKey === today || !s.days.includes(localWeekday(now, tz))) continue;
      const z = zoned(now, tz);
      if (z.hour * 60 + z.minute < s.hour * 60 + s.minute) continue;
      try {
        // A game left unplayed for 2 days doesn't hold the schedule up.
        await expireStaleGames(doc.ref, now.getTime());
        const open = await doc.ref.collection("games").where("status", "in", OPEN).limit(1).get();
        // A game still going: try again on the next run today (once it's
        // finished), instead of skipping today without a word.
        if (!open.empty) continue;
        const subject = s.nextSubjectUid && pair.memberIds.includes(s.nextSubjectUid) ? s.nextSubjectUid : pair.memberIds[0];
        const guesser = pair.memberIds.find((m) => m !== subject)!;
        const game = await createGame(doc.ref, subject, guesser, s.source, true);
        await doc.ref.update({"gameSchedule.lastRunKey": today, "gameSchedule.nextSubjectUid": guesser});
        await notifyTurn(game.id, doc.id, game.status, subject, guesser, true);
        sent++;
      } catch (e) {
        logger.error("scheduled game failed", {pairId: doc.id, e});
      }
    }
    if (sent > 0) logger.info("scheduledGames sent", {sent});
  },
);

// --------------------------------------------------------------- reminders

/** A game waiting this long on someone gets one nudge. */
export const GAME_REMINDER_MS = 12 * 3600 * 1000;

/**
 * Hourly, for every pair: nudges whoever a game has been waiting on for
 * 12 hours (once per turn), and closes games left for 2 days.
 */
export const gameReminders = onSchedule(
  {schedule: "every 60 minutes", region: REGION, timeoutSeconds: 300, memory: "256MiB"},
  async () => {
    const now = Date.now();
    const open = await db.collectionGroup("games").where("status", "in", OPEN).get();
    let reminded = 0;
    let expired = 0;
    // A game left open by a pair that has since split: closed, never nudged
    // (it would reach an ex, maybe paired with someone else by now).
    const active = new Map<string, Promise<boolean>>();
    const isActive = (pairId: string) => {
      if (!active.has(pairId)) {
        active.set(pairId, db.doc(`pairs/${pairId}`).get().then((p) => p.get("status") === "active"));
      }
      return active.get(pairId)!;
    };
    for (const d of open.docs) {
      const g = d.data() as {status: string; subjectUid: string; guesserUid: string; remindedFor?: string; updatedAt?: Timestamp};
      const since = now - (g.updatedAt?.toMillis() ?? now);
      const pairId = d.ref.parent.parent?.id;
      if (!pairId) continue;
      try {
        if (since > GAME_EXPIRY_MS || !(await isActive(pairId))) {
          if (await closeGame(d.ref, "expired")) expired++;
          continue;
        }
        // One nudge per turn: remindedFor holds the status it was sent for.
        if (since < GAME_REMINDER_MS || g.remindedFor === g.status) continue;
        const waitingOn = g.status === "subjectTurn" ? g.subjectUid : g.guesserUid;
        const otherUid = waitingOn === g.subjectUid ? g.guesserUid : g.subjectUid;
        const [waiting, other] = await Promise.all([getUser(waitingOn), getUser(otherUid)]);
        const name = firstName(other);
        await d.ref.update({remindedFor: g.status});
        await notify(waitingOn, {
          nightQuiet: true,
          channel: "game_turns",
          type: "game_turn",
          title: g.status === "subjectTurn" ? "Your game is waiting 🎲" : `${name} is waiting for your guesses 🎯`,
          body: g.status === "subjectTurn" ?
            `Answer about yourself so ${name} can guess.` :
            `How well do you know ${name}? Finish the game.`,
          data: {route: `/games/${d.id}`, pairId, gameId: d.id},
          prefKey: "reminders",
          user: waiting,
        });
        reminded++;
      } catch (e) {
        logger.error("game reminder failed", {pairId, gameId: d.id, e});
      }
    }
    if (reminded || expired) logger.info("gameReminders", {reminded, expired});
  },
);
