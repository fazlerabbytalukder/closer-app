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
  requireAuth,
  requirePair,
  isPremium,
  userError,
  str,
  firstName,
  localDateKey,
  localHour,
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
 * Creates today's question for a pair if it doesn't exist yet. Returns true
 * when a new question was written.
 */
export async function assignQuestionForPair(
  pairRef: DocumentReference,
  opts: {force?: boolean; notifyMembers?: boolean} = {},
): Promise<boolean> {
  const now = new Date();
  let assigned = false as boolean;
  let members: string[] = [];
  await db.runTransaction(async (tx) => {
    const pair = (await tx.get(pairRef)).data() as PairDoc | undefined;
    if (!pair || pair.status !== "active") return;
    if (!opts.force && localHour(now, pair.timezone) < QUESTION_HOUR) return;
    const today = localDateKey(now, pair.timezone);
    const qRef = pairRef.collection("dailyQuestions").doc(today);
    if ((await tx.get(qRef)).exists) return;

    let packId = pair.questionPack && QUESTION_PACKS[pair.questionPack] ? pair.questionPack : DEFAULT_PACK;
    const pack = QUESTION_PACKS[packId];
    if (pack.premium && !isPremium(pair)) packId = DEFAULT_PACK;
    if (QUESTION_PACKS[packId].adult) {
      const users = await Promise.all(pair.memberIds.map((m) => tx.get(db.doc(`users/${m}`))));
      if (!users.every((u) => u.get("ageConfirmed18") === true)) packId = DEFAULT_PACK;
    }
    const chosen = QUESTION_PACKS[packId];
    const len = chosen.questions.length;
    // Days this pair has had this pack: the first year runs in the pack's
    // written order, later years in a per-pair shuffle (see questionOrder).
    const cursor = pair.questionCursor?.[packId] ?? 0;
    const question = chosen.questions[questionIndex(pairRef.id, packId, cursor, len)];

    tx.create(qRef, {
      date: today,
      questionId: question.id,
      text: question.text,
      packId,
      answeredBy: [],
      revealed: false,
      answers: {},
      assignedAt: FieldValue.serverTimestamp(),
    });
    tx.update(pairRef, {[`questionCursor.${packId}`]: cursor + 1});
    members = pair.memberIds;
    assigned = true;
  });
  if (assigned && opts.notifyMembers) {
    await notifyMany(members, {
      channel: "daily_question",
      type: "question",
      title: "Today's question is here 💬",
      body: "Answer it to see what your person said.",
      data: {route: "/question", pairId: pairRef.id},
      prefKey: "questions",
    });
  }
  return assigned;
}

/** Hourly: new question at the pair's local morning (catches up if missed). */
export const assignDailyQuestions = onSchedule(
  {schedule: "every 60 minutes", region: REGION, timeoutSeconds: 540, memory: "512MiB"},
  async () => {
    const now = new Date();
    const pairs = await db.collection("pairs").where("status", "==", "active").get();
    let count = 0;
    for (const doc of pairs.docs) {
      const tz = (doc.get("timezone") as string | undefined) ?? "UTC";
      if (localHour(now, tz) < QUESTION_HOUR) continue;
      try {
        if (await assignQuestionForPair(doc.ref, {notifyMembers: true})) count++;
      } catch (e) {
        logger.error("assignQuestionForPair failed", {pairId: doc.id, e});
      }
    }
    logger.info("assignDailyQuestions", {pairs: pairs.size, assigned: count});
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
    if (revealed) {
      await notifyMany(ctx.pair.memberIds, {
        channel: "daily_question",
        type: "question_revealed",
        title: "Answers revealed 💬",
        body: "You both answered today's question. Take a look!",
        data: {route: "/question", pairId: ctx.pairId, date: qRef.id},
        prefKey: "questions",
      });
    } else if (firstTime && ctx.partnerUid) {
      await notify(ctx.partnerUid, {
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
