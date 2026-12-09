/**
 * The every-15-minutes work, in one scheduled function: one run (and one
 * cold start) instead of four. Each job fails on its own.
 */
import {onSchedule} from "firebase-functions/v2/scheduler";
import {SCHEDULE_OPTS, runJobs} from "./common";
import {runCapsuleUnlocks} from "./capsules";
import {runScheduledGames} from "./games";
import {runDeferredNotices} from "./notices";
import {runCallCleanup} from "./calls";

/**
 * Every 15 minutes: capsule unlock notices, scheduled games, notices held
 * back by quiet hours, and calls left open by phones that died mid-call.
 */
export const quarterHourJobs = onSchedule(
  {schedule: "every 15 minutes", ...SCHEDULE_OPTS, timeoutSeconds: 540, memory: "256MiB"},
  () => runJobs("quarterHourJobs", {
    capsules: runCapsuleUnlocks,
    games: runScheduledGames,
    notices: runDeferredNotices,
    calls: runCallCleanup,
  }),
);
