/**
 * The hourly per-pair work, in one job: active pairs are read once an hour
 * instead of once per job (each read of a pair is a billed Firestore read).
 * Each step fails on its own, so one pair's or one step's error doesn't
 * stop the rest.
 */
import {onSchedule} from "firebase-functions/v2/scheduler";
import {QueryDocumentSnapshot} from "firebase-admin/firestore";
import {db, SCHEDULE_OPTS, PairDoc, logger, memberTimezonesOf, runJobs} from "./common";
import {remindGoodnight, runChatCleanup} from "./chat";
import {runGameReminders} from "./games";
import {streakHour, countdownHour} from "./streaks";
import {questionHour} from "./questions";

/** Pairs worked on at the same time (one by one would not scale). */
const PARALLEL = 10;

type Step = [name: string, run: (ref: FirebaseFirestore.DocumentReference, pair: PairDoc, now: Date,
  tzs: Record<string, string>) => Promise<unknown>];

const STEPS: Step[] = [
  // Settle yesterday first: today's question and reminders read the streak.
  ["streak", streakHour],
  ["question", questionHour],
  ["goodnight", (ref, pair, now, tzs) => remindGoodnight(ref, {...pair, memberTimezones: tzs}, now)],
  ["countdown", countdownHour],
];

async function hourForPair(doc: QueryDocumentSnapshot, now: Date): Promise<number> {
  const pair = doc.data() as PairDoc;
  let failed = 0;
  let tzs: Record<string, string>;
  try {
    tzs = await memberTimezonesOf(doc.ref, pair);
  } catch (e) {
    logger.error("hourly: timezones failed", {pairId: doc.id, e});
    return STEPS.length;
  }
  for (const [name, run] of STEPS) {
    try {
      await run(doc.ref, pair, now, tzs);
    } catch (e) {
      failed++;
      logger.error(`hourly: ${name} failed`, {pairId: doc.id, e});
    }
  }
  return failed;
}

/**
 * Every hour on the hour: streaks (settle, news, the 20:00 nudge), the
 * daily question and its notices, the 21:00 goodnight reminder and the
 * 08:00 countdown / to-do reminders, each in the member's own timezone.
 * Alongside: disappearing-message cleanup and game nudges, so the hour
 * costs one run instead of three.
 */
export const hourlyPairJobs = onSchedule(
  {schedule: "0 * * * *", ...SCHEDULE_OPTS, timeoutSeconds: 540, memory: "512MiB"},
  () => runJobs("hourlyPairJobs", {pairs: runPairHour, chat: runChatCleanup, games: runGameReminders}),
);

async function runPairHour(): Promise<void> {
  const now = new Date();
  const pairs = await db.collection("pairs").where("status", "==", "active").get();
  let next = 0;
  let failed = 0;
  const worker = async () => {
    while (next < pairs.docs.length) {
      const doc = pairs.docs[next++];
      failed += await hourForPair(doc, now);
    }
  };
  await Promise.all(Array.from({length: Math.min(PARALLEL, pairs.size)}, worker));
  logger.info("hourlyPairJobs", {pairs: pairs.size, failed});
}
