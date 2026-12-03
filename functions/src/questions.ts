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
 * Creates today's question for a pair if it doesn't exist yet. Returns true
 * when a new question was written.
 *
 * If nobody answered the last question and the pack is unchanged, today gets
 * that same question again and the pack's cursor stays put: a year of
 * questions is never used up by days the pair didn't open the app.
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

    const carry =
      onPlan &&
      last !== undefined &&
      last.get("packId") === packId &&
      typeof last.get("questionId") === "string" &&
      ((last.get("answeredBy") as string[] | undefined) ?? []).length === 0;
    const question = carry ?
      {id: last.get("questionId") as string, text: last.get("text") as string} :
      chosen.questions[questionIndex(pairRef.id, packId, cursor, len)];

    tx.create(qRef, {
      date: today,
      questionId: question.id,
      text: question.text,
      packId,
      answeredBy: [],
      revealed: false,
      answers: {},
      carried: carry,
      notifiedUids: opts.silent ? pair.memberIds : [],
      assignedAt: FieldValue.serverTimestamp(),
    });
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
 * Tells each member who hasn't heard about (or answered) today's question,
 * once it's daytime for them ([QUESTION_HOUR]–[QUESTION_NOTIFY_UNTIL] in
 * their own timezone) and outside their quiet hours, which would otherwise
 * drop the notice for good. Returns how many were told.
 */
export async function notifyQuestionMembers(
  pairRef: DocumentReference,
  pair: PairDoc,
  now = new Date(),
): Promise<number> {
  const qRef = pairRef.collection("dailyQuestions").doc(localDateKey(now, pair.timezone));
  let carried = false;
  const due = await db.runTransaction(async (tx) => {
    const q = await tx.get(qRef);
    // No notifiedUids: written before per-member notices, when both were
    // told as it was assigned. Nothing more to send for it.
    if (!q.exists || q.get("notifiedUids") === undefined) return [] as Array<{uid: string; user: UserDoc}>;
    carried = q.get("carried") === true;
    const told: string[] = q.get("notifiedUids");
    const answered: string[] = q.get("answeredBy") ?? [];
    const waiting = pair.memberIds.filter((m) => !told.includes(m) && !answered.includes(m));
    if (waiting.length === 0) return [];
    const users = await Promise.all(waiting.map((m) => tx.get(db.doc(`users/${m}`))));
    const ready = waiting
      .map((uid, i) => ({uid, user: (users[i].data() ?? {}) as UserDoc}))
      .filter(({user}) => {
        const tz = user.timezone ?? pair.timezone;
        return isDaytime(tz, now) && !inQuietHours(user.notificationPrefs, tz, now);
      });
    if (ready.length > 0) tx.update(qRef, {notifiedUids: FieldValue.arrayUnion(...ready.map((r) => r.uid))});
    return ready;
  });
  if (due.length === 0) return 0;
  await Promise.all(
    due.map(({uid, user}) =>
      notify(uid, {
        user,
        channel: "daily_question",
        type: "question",
        title: carried ? "Your question is still waiting 💬" : "Today's question is here 💬",
        body: carried ?
          "Nobody answered it yesterday, so it's still here for you both." :
          "Answer it to see what your person said.",
        data: {route: "/question", pairId: pairRef.id},
        prefKey: "questions",
      }),
    ),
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
      const update: Record<string, unknown> = {answeredBy: all};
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
