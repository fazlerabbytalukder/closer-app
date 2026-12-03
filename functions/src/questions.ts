/**
 * Daily question (F4) and "How well do you know me?" games (F10).
 */
import {onCall} from "firebase-functions/v2/https";
import {onSchedule} from "firebase-functions/v2/scheduler";
import {DocumentReference} from "firebase-admin/firestore";
import {
  db,
  REGION,
  CALLABLE_OPTS,
  FieldValue,
  Timestamp,
  PairDoc,
  UserDoc,
  requireAuth,
  requirePair,
  isPremium,
  userError,
  str,
  firstName,
  localDateKey,
  localHour,
  inQuietHours,
  getUser,
  notify,
  notifyMany,
  logger,
} from "./common";
import {markActivity} from "./streaks";
import {QUESTION_PACKS, DEFAULT_PACK} from "./content/questions";
import {questionIndex} from "./questionOrder";

/** Local hour at which the new question appears. */
export const QUESTION_HOUR = 7;

/**
 * Each member hears about the question between [QUESTION_HOUR] and this hour
 * in their own timezone, so partners in other timezones aren't woken at
 * night: theirs waits for their morning.
 */
export const QUESTION_NOTIFY_UNTIL = 22;

/** Whether it's daytime ([QUESTION_HOUR]–[QUESTION_NOTIFY_UNTIL]) in [tz]. */
export function isDaytime(tz: unknown, now = new Date()): boolean {
  const h = localHour(now, tz);
  return h >= QUESTION_HOUR && h < QUESTION_NOTIFY_UNTIL;
}

/**
 * Version of the daily-question plan a pair's `questionCursor` belongs to.
 * Plan 2 is the 365-day packs. A pair on an older plan (or none) has its
 * cursors reset on its next question, so everyone starts each pack at day 1.
 */
export const QUESTION_PLAN = 2;

/**
 * A question one of the two answered stays open this many extra days (with
 * that answer kept) for the other to answer, then the pair moves on.
 */
export const HALF_ANSWERED_EXTRA_DAYS = 2;

/** From this local hour (until [QUESTION_NOTIFY_UNTIL]) the evening reminder goes out. */
export const REMINDER_HOUR = 19;

/** No evening reminder within this long of the partner's answer (its own push just went). */
const REMINDER_GAP_MS = 2 * 60 * 60 * 1000;

/**
 * Creates today's question for a pair if it doesn't exist yet. Returns true
 * when a new question was written.
 *
 * If the last question wasn't answered by both and the pack is unchanged,
 * today gets that same question again and the pack's cursor stays put: a
 * year of questions is never used up by days the pair didn't open the app.
 * When one of them did answer, their answer comes along (so the other sees
 * "answered — answer to unlock"), for at most [HALF_ANSWERED_EXTRA_DAYS].
 *
 * `silent` marks both members as already told (the first question, written
 * while both are in the app).
 */
export async function assignQuestionForPair(
  pairRef: DocumentReference,
  opts: {force?: boolean; silent?: boolean} = {},
): Promise<boolean> {
  const now = new Date();
  let assigned = false as boolean;
  await db.runTransaction(async (tx) => {
    const pair = (await tx.get(pairRef)).data() as PairDoc | undefined;
    if (!pair || pair.status !== "active") return;
    if (!opts.force && localHour(now, pair.timezone) < QUESTION_HOUR) return;
    const today = localDateKey(now, pair.timezone);
    const qCol = pairRef.collection("dailyQuestions");
    const qRef = qCol.doc(today);
    if ((await tx.get(qRef)).exists) return;
    const last = (await tx.get(qCol.orderBy("assignedAt", "desc").limit(1))).docs[0];

    let packId = pair.questionPack && QUESTION_PACKS[pair.questionPack] ? pair.questionPack : DEFAULT_PACK;
    const pack = QUESTION_PACKS[packId];
    // A pack picked in one mode (e.g. After dark as a couple) doesn't follow
    // the pair into a mode it isn't made for.
    const mode = pair.mode === "friends" ? "friends" : "couple";
    if (!pack.modes.includes(mode)) packId = DEFAULT_PACK;
    if (QUESTION_PACKS[packId].premium && !isPremium(pair)) packId = DEFAULT_PACK;
    if (QUESTION_PACKS[packId].adult) {
      const users = await Promise.all(pair.memberIds.map((m) => tx.get(db.doc(`users/${m}`))));
      if (!users.every((u) => u.get("ageConfirmed18") === true)) packId = DEFAULT_PACK;
    }
    const chosen = QUESTION_PACKS[packId];
    const len = chosen.questions.length;
    // Days this pair has had this pack: the first year runs in the pack's
    // written order, later years in a per-pair shuffle (see questionOrder).
    const onPlan = pair.questionPlan === QUESTION_PLAN;
    const cursor = onPlan ? pair.questionCursor?.[packId] ?? 0 : 0;

    const lastAnswered: string[] = last?.get("answeredBy") ?? [];
    const lastCarryDays: number = last?.get("carryDays") ?? 0;
    const carry =
      onPlan &&
      last !== undefined &&
      last.get("packId") === packId &&
      typeof last.get("questionId") === "string" &&
      last.get("revealed") !== true &&
      (lastAnswered.length === 0 || lastCarryDays < HALF_ANSWERED_EXTRA_DAYS);
    // Answers given to it so far come along to today's copy.
    const keptAnswers = carry ?
      await Promise.all(lastAnswered.map((m) => tx.get(last.ref.collection("private").doc(m)))) :
      [];
    const question = carry ?
      {id: last.get("questionId") as string, text: last.get("text") as string} :
      chosen.questions[questionIndex(pairRef.id, packId, cursor, len)];

    tx.create(qRef, {
      date: today,
      questionId: question.id,
      text: question.text,
      packId,
      answeredBy: carry ? lastAnswered : [],
      revealed: false,
      answers: {},
      carried: carry,
      carryDays: carry ? lastCarryDays + 1 : 0,
      ...(carry && last.get("lastAnswerAt") ? {lastAnswerAt: last.get("lastAnswerAt")} : {}),
      notifiedUids: opts.silent ? pair.memberIds : [],
      assignedAt: FieldValue.serverTimestamp(),
    });
    for (const p of keptAnswers) {
      if (p.exists) tx.set(qRef.collection("private").doc(p.id), p.data() ?? {});
    }
    if (!carry) {
      tx.update(
        pairRef,
        onPlan ?
          {[`questionCursor.${packId}`]: cursor + 1} :
          // Older plan: drop every old cursor and start this pack at day 1.
          {questionCursor: {[packId]: cursor + 1}, questionPlan: QUESTION_PLAN},
      );
    }
    assigned = true;
  });
  return assigned;
}

/**
 * Daytime notices for today's question, each member in their own timezone
 * and outside their quiet hours (which would otherwise drop them for good):
 *  - the morning notice, once it's [QUESTION_HOUR]–[QUESTION_NOTIFY_UNTIL]
 *    for them, to members who haven't heard about it or answered it;
 *  - one evening reminder ([REMINDER_HOUR]–[QUESTION_NOTIFY_UNTIL]) to a
 *    member whose partner answered and who hasn't yet.
 * Returns how many notices went out.
 */
export async function notifyQuestionMembers(
  pairRef: DocumentReference,
  pair: PairDoc,
  now = new Date(),
): Promise<number> {
  type Notice = {uid: string; user: UserDoc; kind: "morning" | "reminder"};
  const qRef = pairRef.collection("dailyQuestions").doc(localDateKey(now, pair.timezone));
  let carried = false;
  let answererName = "";
  const due = await db.runTransaction(async (tx) => {
    const q = await tx.get(qRef);
    // No notifiedUids: written before per-member notices, when both were
    // told as it was assigned. Nothing more to send for it.
    if (!q.exists || q.get("notifiedUids") === undefined || q.get("revealed") === true) return [] as Notice[];
    carried = q.get("carried") === true;
    const told: string[] = q.get("notifiedUids");
    const reminded: string[] = q.get("remindedUids") ?? [];
    const answered: string[] = q.get("answeredBy") ?? [];
    const lastAnswerAt = q.get("lastAnswerAt") as Timestamp | undefined;
    const answeredLongAgo = !lastAnswerAt || now.getTime() - lastAnswerAt.toMillis() >= REMINDER_GAP_MS;
    const mayRemind = answered.length > 0 && answeredLongAgo;
    // Only members something could still go out to; most hours there are
    // none, and then no user docs are read.
    const waiting = pair.memberIds.filter(
      (m) => !answered.includes(m) && (!told.includes(m) || (mayRemind && !reminded.includes(m))),
    );
    if (waiting.length === 0) return [];
    const reads = [...waiting, ...answered.slice(0, 1)];
    const snaps = await Promise.all(reads.map((m) => tx.get(db.doc(`users/${m}`))));
    if (answered.length > 0) answererName = firstName((snaps[snaps.length - 1].data() ?? {}) as UserDoc);
    const notices: Notice[] = [];
    waiting.forEach((uid, i) => {
      const user = (snaps[i].data() ?? {}) as UserDoc;
      const tz = user.timezone ?? pair.timezone;
      if (!isDaytime(tz, now) || inQuietHours(user.notificationPrefs, tz, now)) return;
      if (!told.includes(uid)) {
        notices.push({uid, user, kind: "morning"});
      } else if (mayRemind && !reminded.includes(uid) && localHour(now, tz) >= REMINDER_HOUR) {
        notices.push({uid, user, kind: "reminder"});
      }
    });
    const morning = notices.filter((n) => n.kind === "morning").map((n) => n.uid);
    const evening = notices.filter((n) => n.kind === "reminder").map((n) => n.uid);
    if (morning.length > 0 || evening.length > 0) {
      tx.update(qRef, {
        ...(morning.length > 0 ? {notifiedUids: FieldValue.arrayUnion(...morning)} : {}),
        ...(evening.length > 0 ? {remindedUids: FieldValue.arrayUnion(...evening)} : {}),
      });
    }
    return notices;
  });
  await Promise.all(
    due.map(({uid, user, kind}) => {
      const [title, body] =
        kind === "reminder" ?
          [`${answererName} is waiting for your answer 💬`, "Answer before the day ends to see both answers."] :
          carried && answererName ?
            [`${answererName} is waiting for your answer 💬`, "They answered yesterday's question. Answer to see both."] :
            carried ?
              ["Your question is still waiting 💬", "Nobody answered it yesterday, so it's still here for you both."] :
              ["Today's question is here 💬", "Answer it to see what your person said."];
      return notify(uid, {
        user,
        channel: "daily_question",
        type: kind === "reminder" ? "question_reminder" : "question",
        title,
        body,
        data: {route: "/question", pairId: pairRef.id},
        prefKey: "questions",
      });
    }),
  );
  return due.length;
}

/**
 * Hourly: new question at the pair's local morning (catches up if missed),
 * then each member is told in their own daytime.
 */
export const assignDailyQuestions = onSchedule(
  {schedule: "every 60 minutes", region: REGION, timeoutSeconds: 540, memory: "512MiB"},
  async () => {
    const now = new Date();
    const pairs = await db.collection("pairs").where("status", "==", "active").get();
    let assigned = 0;
    let told = 0;
    for (const doc of pairs.docs) {
      try {
        const tz = (doc.get("timezone") as string | undefined) ?? "UTC";
        if (localHour(now, tz) >= QUESTION_HOUR && (await assignQuestionForPair(doc.ref))) assigned++;
        told += await notifyQuestionMembers(doc.ref, doc.data() as PairDoc, now);
      } catch (e) {
        logger.error("daily question failed", {pairId: doc.id, e});
      }
    }
    logger.info("assignDailyQuestions", {pairs: pairs.size, assigned, told});
  },
);

/**
 * Saves the caller's private answer; when both have answered, copies both
 * answers onto the question doc and reveals it.
 */
export const submitAnswer = onCall<{pairId?: string; date?: string; answer?: string}>(
  CALLABLE_OPTS,
  async (req) => {
    const uid = requireAuth(req);
    const ctx = await requirePair(uid, req.data?.pairId);
    const answer = str(req.data?.answer, 500);
    if (!answer) throw userError("invalid-argument", "empty-answer", "Write an answer first.");

    const qCol = ctx.pairRef.collection("dailyQuestions");
    let qRef: DocumentReference;
    const date = str(req.data?.date, 10);
    if (/^\d{4}-\d{2}-\d{2}$/.test(date)) {
      qRef = qCol.doc(date);
    } else {
      const latest = await qCol.orderBy("assignedAt", "desc").limit(1).get();
      if (latest.empty) throw userError("not-found", "no-question", "There's no question yet today.");
      qRef = latest.docs[0].ref;
    }

    let revealed = false as boolean;
    let firstTime = false as boolean;
    await db.runTransaction(async (tx) => {
      const qSnap = await tx.get(qRef);
      if (!qSnap.exists) throw userError("not-found", "no-question", "That question doesn't exist.");
      const pairSnap = await tx.get(ctx.pairRef);
      const pair = pairSnap.data() as PairDoc;
      const answeredBy: string[] = qSnap.get("answeredBy") ?? [];
      const others = pair.memberIds.filter((m) => m !== uid);
      const otherPrivate = await Promise.all(others.map((m) => tx.get(qRef.collection("private").doc(m))));
      const alreadyRevealed = qSnap.get("revealed") === true;
      firstTime = !answeredBy.includes(uid);

      tx.set(qRef.collection("private").doc(uid), {
        answer,
        answeredAt: FieldValue.serverTimestamp(),
      });
      const all = Array.from(new Set([...answeredBy, uid]));
      const update: Record<string, unknown> = {answeredBy: all, lastAnswerAt: FieldValue.serverTimestamp()};
      const everyone = pair.memberIds.every((m) => all.includes(m));
      if (everyone) {
        const answers: Record<string, string> = {[uid]: answer};
        others.forEach((m, i) => {
          answers[m] = String(otherPrivate[i].get("answer") ?? "");
        });
        update.answers = answers;
        update.revealed = true;
        update.revealedAt = alreadyRevealed ? qSnap.get("revealedAt") ?? FieldValue.serverTimestamp() : FieldValue.serverTimestamp();
        if (!alreadyRevealed) {
          revealed = true;
          tx.update(ctx.pairRef, {"stats.questionsAnswered": FieldValue.increment(1)});
        }
      }
      tx.update(qRef, update);
    });

    if (firstTime) await markActivity(ctx.pairId, uid);

    const name = firstName(ctx.user);
    // The partner may be asleep in another timezone: no push at their night.
    // They see it when they open the app (and get the morning question notice).
    const partner = ctx.partnerUid ? await getUser(ctx.partnerUid) : undefined;
    const partnerAwake = partner !== undefined && isDaytime(partner.timezone ?? ctx.pair.timezone);
    if (revealed) {
      await notifyMany(partnerAwake ? ctx.pair.memberIds : [uid], {
        channel: "daily_question",
        type: "question_revealed",
        title: "Answers revealed 💬",
        body: "You both answered today's question. Take a look!",
        data: {route: "/question", pairId: ctx.pairId, date: qRef.id},
        prefKey: "questions",
      });
    } else if (firstTime && ctx.partnerUid && partnerAwake) {
      await notify(ctx.partnerUid, {
        user: partner,
        channel: "daily_question",
        type: "question_answered",
        title: `${name} answered today's question`,
        body: "Answer too to unlock both answers.",
        data: {route: "/question", pairId: ctx.pairId, date: qRef.id},
        prefKey: "questions",
      });
    }
    return {date: qRef.id, revealed};
  },
);
