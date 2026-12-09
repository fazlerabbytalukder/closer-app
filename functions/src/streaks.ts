/**
 * Streak + shared plant (plan F8) and the scheduled reminder jobs.
 *
 * A day counts when BOTH members interacted (item, tap or daily answer) in
 * the pair's timezone. Missed days use a streak freeze (1/month free,
 * 3/month Plus); with no freeze left the streak resets and the plant wilts.
 * The plant never dies and never shrinks: interacting again revives it.
 */
import {onSchedule} from "firebase-functions/v2/scheduler";
import {
  db,
  SCHEDULE_OPTS,
  FieldValue,
  Timestamp,
  PairDoc,
  UserDoc,
  logger,
  isPremium,
  localDateKey,
  localHour,
  addDays,
  daysBetween,
  notify,
  notifyMany,
  getUser,
  nextLocalMidnight,
  safeTz,
  tzOffsetMs,
  zoned,
} from "./common";

export const MILESTONES = [1, 3, 7, 14, 30, 60, 100, 365];

export function stageForStreak(n: number): number {
  return MILESTONES.filter((m) => n >= m).length;
}

export interface StreakState {
  count: number;
  best: number;
  lastBothActiveDate: string | null;
  freezesLeft: number;
  freezesMonth: string | null;
  activeToday: string[];
  activeDate: string | null;
  checkedThrough: string | null;
  /** Most recent missed day a freeze covered. */
  lastFrozeDate: string | null;
  /** Recent days freezes covered (the newest few), so the week dots skip them all. */
  frozenDates: string[];
  /** Length of the streak that last broke, and the day it broke. */
  lostCount: number;
  brokeDate: string | null;
  /**
   * News about the night's settle ("streak ended", "a freeze saved it"),
   * sent to each member in their morning ([NOTICE_HOUR]), not at midnight.
   */
  notice: StreakNotice | null;
}

export interface StreakNotice {
  kind: "broken" | "frozen";
  /** Missed days covered (frozen). */
  days: number;
  /** Members it has been sent to. */
  sentTo: string[];
}

/** Streak news goes out from this hour, in each member's own timezone. */
export const NOTICE_HOUR = 9;

export interface PlantState {
  stage: number;
  health: "healthy" | "wilted";
  species: string;
}

export function readStreak(pair: PairDoc): StreakState {
  const s = (pair.streak ?? {}) as Partial<StreakState>;
  return {
    count: typeof s.count === "number" ? s.count : 0,
    best: typeof s.best === "number" ? s.best : 0,
    lastBothActiveDate: s.lastBothActiveDate ?? null,
    freezesLeft: typeof s.freezesLeft === "number" ? s.freezesLeft : 1,
    freezesMonth: s.freezesMonth ?? null,
    activeToday: Array.isArray(s.activeToday) ? s.activeToday : [],
    activeDate: s.activeDate ?? null,
    checkedThrough: s.checkedThrough ?? null,
    lastFrozeDate: s.lastFrozeDate ?? null,
    frozenDates: Array.isArray(s.frozenDates) ? s.frozenDates.filter((d) => typeof d === "string") : [],
    lostCount: typeof s.lostCount === "number" ? s.lostCount : 0,
    brokeDate: s.brokeDate ?? null,
    notice: s.notice && (s.notice.kind === "broken" || s.notice.kind === "frozen") ?
      {
        kind: s.notice.kind,
        days: typeof s.notice.days === "number" ? s.notice.days : 0,
        sentTo: Array.isArray(s.notice.sentTo) ? s.notice.sentTo : [],
      } :
      null,
  };
}

export function readPlant(pair: PairDoc): PlantState {
  const p = (pair.plant ?? {}) as Partial<PlantState>;
  return {
    stage: typeof p.stage === "number" ? p.stage : 0,
    health: p.health === "wilted" ? "wilted" : "healthy",
    species: typeof p.species === "string" ? p.species : "sprout",
  };
}

export function initialStreak(today: string, premium: boolean): StreakState {
  return {
    count: 0,
    best: 0,
    lastBothActiveDate: null,
    freezesLeft: premium ? 3 : 1,
    freezesMonth: today.slice(0, 7),
    activeToday: [],
    activeDate: today,
    checkedThrough: addDays(today, -1),
    lastFrozeDate: null,
    frozenDates: [],
    lostCount: 0,
    brokeDate: null,
    notice: null,
  };
}

export const INITIAL_PLANT: PlantState = {stage: 0, health: "healthy", species: "sprout"};

/**
 * Settles every finished day up to yesterday: refreshes monthly freezes,
 * spends freezes on missed days, or breaks the streak (plant wilts).
 * Pure function: mutates and returns copies.
 */
export function settle(
  streakIn: StreakState,
  plantIn: PlantState,
  today: string,
  premium: boolean,
): {streak: StreakState; plant: PlantState; changed: boolean; broke: boolean; frozeDays: number} {
  const streak = {...streakIn, activeToday: [...streakIn.activeToday]};
  const plant = {...plantIn};
  let changed = false;
  let broke = false;
  let frozeDays = 0;

  const allowance = premium ? 3 : 1;
  // Each month's freezes cover that month's missed days: a missed last day
  // of the month uses that month's, not the next month's fresh ones.
  const refill = (month: string) => {
    if (streak.freezesMonth && streak.freezesMonth >= month) return;
    streak.freezesMonth = month;
    streak.freezesLeft = allowance;
    changed = true;
  };

  if (streak.activeDate !== today) {
    streak.activeDate = today;
    streak.activeToday = [];
    changed = true;
  }

  const yesterday = addDays(today, -1);
  if (streak.checkedThrough && streak.checkedThrough >= yesterday) {
    refill(today.slice(0, 7));
    return {streak, plant, changed, broke, frozeDays};
  }

  if (streak.count > 0 && streak.lastBothActiveDate) {
    let from = streak.lastBothActiveDate;
    if (streak.checkedThrough && streak.checkedThrough > from) from = streak.checkedThrough;
    const missed = Math.max(0, daysBetween(from, yesterday));
    let brokeOn: string | null = null;
    if (missed > 400) {
      brokeOn = yesterday;
    } else {
      for (let i = 0; i < missed; i++) {
        refill(addDays(from, i + 1).slice(0, 7));
        if (streak.freezesLeft > 0) {
          streak.freezesLeft -= 1;
          frozeDays += 1;
          streak.lastFrozeDate = addDays(from, i + 1);
          streak.frozenDates = [...streak.frozenDates, streak.lastFrozeDate].slice(-10);
        } else {
          brokeOn = addDays(from, i + 1);
          break;
        }
      }
    }
    if (brokeOn) {
      // Streak resets; best, plant size and history are kept.
      streak.lostCount = streak.count;
      streak.brokeDate = brokeOn;
      streak.count = 0;
      broke = true;
      plant.health = "wilted";
    }
  }
  refill(today.slice(0, 7));
  if (broke) {
    streak.notice = {kind: "broken", days: 0, sentTo: []};
  } else if (frozeDays > 0) {
    // Adds to news not yet sent to everyone.
    const prev = streak.notice?.kind === "frozen" ? streak.notice.days : 0;
    streak.notice = {kind: "frozen", days: prev + frozeDays, sentTo: []};
  }
  streak.checkedThrough = yesterday;
  changed = true;
  return {streak, plant, changed, broke, frozeDays};
}

/**
 * Marks [uid] as active today in [pairId]. When both members are active
 * the streak grows (once per day) and the plant may reach a new stage.
 */
export async function markActivity(pairId: string, uid: string): Promise<void> {
  const pairRef = db.doc(`pairs/${pairId}`);
  let grewTo = null as number | null;
  let newYear = false;
  let members: string[] = [];
  let count = 0;
  /** The pair's streak and plant after [uid]'s activity, and whether that changes them. */
  const apply = (pair: PairDoc) => {
    const today = localDateKey(new Date(), pair.timezone);
    const before = JSON.stringify({streak: readStreak(pair), plant: readPlant(pair)});
    const s = settle(readStreak(pair), readPlant(pair), today, isPremium(pair));
    if (!s.streak.activeToday.includes(uid)) s.streak.activeToday.push(uid);
    const bothActive = pair.memberIds.every((m) => s.streak.activeToday.includes(m));
    const grows = bothActive && s.streak.lastBothActiveDate !== today;
    const same = !grows && JSON.stringify({streak: s.streak, plant: s.plant}) === before;
    return {today, s, same};
  };
  try {
    // Most activity (every chat message) is from someone already counted
    // today: then nothing changes, and the pair doc isn't written (each write
    // costs a read on both phones and holds up other pair transactions).
    const first = (await pairRef.get()).data() as PairDoc | undefined;
    if (!first || first.status === "unpaired" || apply(first).same) return;
    await db.runTransaction(async (tx) => {
      const snap = await tx.get(pairRef);
      const pair = snap.data() as PairDoc | undefined;
      if (!pair || pair.status === "unpaired") return;
      members = pair.memberIds;
      const {today, s, same} = apply(pair);
      if (same) return;
      const streak = s.streak;
      const plant = s.plant;
      const bothActive = pair.memberIds.every((m) => streak.activeToday.includes(m));
      if (bothActive && streak.lastBothActiveDate !== today) {
        streak.count = streak.count > 0 ? streak.count + 1 : 1;
        streak.best = Math.max(streak.best, streak.count);
        streak.lastBothActiveDate = today;
        const stage = Math.max(plant.stage, stageForStreak(streak.count));
        if (stage > plant.stage) grewTo = stage;
        newYear = streak.count >= 730 && streak.count % 365 === 0;
        plant.stage = stage;
        plant.health = "healthy";
        count = streak.count;
      }
      tx.update(pairRef, {streak, plant});
    });
  } catch (e) {
    // Activity tracking must never fail the user's action.
    logger.error("markActivity failed", {pairId, uid, e});
    return;
  }
  if (grewTo !== null) {
    const bloom = grewTo >= 8;
    await notifyMany(members, {
      nightQuiet: true,
      channel: "streak",
      type: "plant_grew",
      title: bloom ? "Full bloom! 🌸 One whole year" : "Your plant grew 🌱",
      body: bloom ?
        "365 days in a row together. Your plant is fully grown. Keep going for bloom year 2!" :
        `${count} day${count === 1 ? "" : "s"} together in a row. Keep it going!`,
      data: {route: "/plant", stage: String(grewTo), streak: String(count)},
      prefKey: "reminders",
    });
  } else if (newYear) {
    const years = Math.floor(count / 365);
    await notifyMany(members, {
      channel: "streak",
      type: "plant_year",
      title: `${years} years in bloom 🌸`,
      body: `${count} days in a row together. That's incredible.`,
      data: {route: "/plant", streak: String(count)},
      prefKey: "reminders",
    });
  }
}

/**
 * Hourly: settle finished days for every pair, send the streak news in each
 * member's morning, and at 20:00 in each member's own time nudge those who
 * have not interacted yet today while a streak is running.
 */
export async function streakHour(
  ref: FirebaseFirestore.DocumentReference,
  pair: PairDoc,
  now: Date,
  tzs: Record<string, string>,
): Promise<void> {
  const today = localDateKey(now, pair.timezone);
  let current = readStreak(pair);
  if (!(current.checkedThrough && current.checkedThrough >= addDays(today, -1) && current.activeDate === today)) {
    await db.runTransaction(async (tx) => {
      const fresh = (await tx.get(ref)).data() as PairDoc | undefined;
      if (!fresh || fresh.status !== "active") return;
      const t = localDateKey(new Date(), fresh.timezone);
      const s = settle(readStreak(fresh), readPlant(fresh), t, isPremium(fresh));
      if (s.changed) tx.update(ref, {streak: s.streak, plant: s.plant});
      current = s.streak;
    });
  }

  const notice = current.notice;
  const remind = current.count > 0 && current.lastBothActiveDate !== today;
  if (!notice && !remind) return;
  // Timezones from the pair doc; a profile only for someone being told.
  const tzOf = (uid: string) => tzs[uid] ?? pair.timezone;
  const hourOf = (uid: string) => localHour(now, tzOf(uid));
  const profiles = new Map<string, Promise<UserDoc>>();
  const userOf = (uid: string) => {
    if (!profiles.has(uid)) profiles.set(uid, getUser(uid));
    return profiles.get(uid)!;
  };

  if (notice) {
    // Back together already today: "your streak ended" is old news.
    const stale = notice.kind === "broken" && current.lastBothActiveDate === today;
    const due = stale ? [] :
      pair.memberIds.filter((m) => !notice.sentTo.includes(m) && hourOf(m) >= NOTICE_HOUR);
    for (const uid of due) {
      await notify(uid, notice.kind === "broken" ? {
        channel: "streak",
        type: "streak_broken",
        title: "Your plant is thirsty 💧",
        body: `Your ${current.lostCount}-day streak ended. Both show up today to revive it.`,
        data: {route: "/plant"},
        prefKey: "reminders",
        user: await userOf(uid),
      } : {
        channel: "streak",
        type: "streak_frozen",
        title: "A freeze saved your streak 🧊",
        body: `${notice.days === 1 ? "A missed day was" : `${notice.days} missed days were`} covered. ` +
          `Your ${current.count}-day streak is safe · ${current.freezesLeft} ` +
          `freeze${current.freezesLeft === 1 ? "" : "s"} left this month.`,
        data: {route: "/plant"},
        prefKey: "reminders",
        user: await userOf(uid),
      });
    }
    const sentTo = [...notice.sentTo, ...due];
    if (stale || due.length > 0) {
      const done = stale || pair.memberIds.every((m) => sentTo.includes(m));
      // Only if it's still this notice: a newer one may have landed since.
      await db.runTransaction(async (tx) => {
        const fresh = (await tx.get(ref)).data() as PairDoc | undefined;
        const latest = fresh ? readStreak(fresh).notice : null;
        if (!latest || latest.kind !== notice.kind || latest.days !== notice.days) return;
        const all = [...new Set([...latest.sentTo, ...sentTo])];
        tx.update(ref, {"streak.notice": done ? null : {...latest, sentTo: all}});
      });
    }
  }

  if (remind) {
    const active = current.activeDate === today ? current.activeToday : [];
    const sleepy = pair.memberIds.filter((m) => !active.includes(m) && hourOf(m) === 20);
    // The day that counts is the pair's: say how long is left of it.
    const hoursLeft = Math.ceil((nextLocalMidnight(now, pair.timezone).getTime() - now.getTime()) / 3_600_000);
    for (const uid of sleepy) {
      const ownDay = localDateKey(now, tzOf(uid)) === today && hoursLeft <= 4;
      const deadline = ownDay ? "before midnight" : `in the next ${hoursLeft} hour${hoursLeft === 1 ? "" : "s"}`;
      await notify(uid, {
        channel: "streak",
        type: "streak_reminder",
        title: "Your plant needs water 🌱",
        body: current.freezesLeft > 0 ?
          `Send something today to keep your ${current.count}-day streak.` :
          `No freezes left: send something ${deadline} or your ${current.count}-day streak ends.`,
        data: {route: "/plant"},
        prefKey: "reminders",
        user: await userOf(uid),
      });
    }
  }
}

/** Next occurrence of a countdown date key (yyyy-mm-dd) on/after [today]. */
export function nextOccurrence(dateKey: string, repeatsYearly: boolean, today: string): string {
  // Not yet come round once (a first date more than a year away): that one.
  if (!repeatsYearly || dateKey >= today) return dateKey;
  const [, m, d] = dateKey.split("-");
  let year = Number(today.slice(0, 4));
  let key = dayInYear(year, m, d);
  if (key < today) {
    year += 1;
    key = dayInYear(year, m, d);
  }
  return key;
}

/** [m]-[d] in [year]; 29 February is the 28th in years without one. */
function dayInYear(year: number, m: string, d: string): string {
  const leap = (year % 4 === 0 && year % 100 !== 0) || year % 400 === 0;
  return `${year}-${m}-${m === "02" && d === "29" && !leap ? "28" : d}`;
}

/** Day reminders for countdowns go out at this hour, in each member's own time. */
export const COUNTDOWN_HOUR = 8;

/**
 * Hourly: at 08:00 in each member's own timezone, remind them
 * [remindDaysBefore] days before a countdown and on the day itself, and of
 * to-dos due that day. Uses the
 * `dateKey` (yyyy-mm-dd) written by the app, falling back to the `date`
 * Timestamp in the pair's timezone. Days are counted in the member's time.
 */
export async function countdownHour(
  ref: FirebaseFirestore.DocumentReference,
  pair: PairDoc,
  now: Date,
  tzs: Record<string, string>,
): Promise<void> {
  // Only members for whom it's 08:00 now (no profile or countdown reads
  // otherwise). Timezones come from the pair doc.
  const morningIds = pair.memberIds.filter((uid) => localHour(now, tzs[uid] ?? pair.timezone) === COUNTDOWN_HOUR);
  if (morningIds.length === 0) return;
  const morning = await Promise.all(morningIds.map(async (uid) => ({uid, user: await getUser(uid)})));
  // Yearly ones, and one-offs from two days ago on: past events, which
  // only pile up, aren't read every morning.
  const col = ref.collection("countdowns");
  const [yearly, coming] = await Promise.all([
    col.where("repeatsYearly", "==", true).get(),
    col.where("date", ">=", Timestamp.fromMillis(now.getTime() - 2 * 24 * 3600 * 1000)).get(),
  ]);
  const seen = new Set<string>();
  const countdowns = [...yearly.docs, ...coming.docs].filter((d) => !seen.has(d.id) && seen.add(d.id));
  for (const c of countdowns) {
    const data = c.data();
    // Countdowns with a time of day are handled by countdownTimedReminders.
    if (data.hasTime === true) continue;
    const rawDate = data.date;
    const dateKey: string | null =
      typeof data.dateKey === "string" ?
        data.dateKey :
        rawDate instanceof Timestamp ?
          localDateKey(rawDate.toDate(), pair.timezone) :
          typeof rawDate === "number" ?
            localDateKey(new Date(rawDate), pair.timezone) :
            null;
    if (!dateKey) continue;
    const before = typeof data.remindDaysBefore === "number" ? data.remindDaysBefore : 1;
    const sent = (data.remindedFor ?? {}) as Record<string, string>;
    const update: Record<string, unknown> = {};
    for (const {uid, user} of morning) {
      const today = localDateKey(now, user.timezone ?? pair.timezone);
      const next = nextOccurrence(dateKey, data.repeatsYearly === true, today);
      const left = daysBetween(today, next);
      // A picked time instead of the morning: countdownTimedReminders sends it.
      const atClock = typeof data.remindMinutesBefore === "number" && data.remindMinutesBefore % 1440 !== 0;
      if (left !== 0 && (atClock || left !== before)) continue;
      if (sent[uid] === `${next}:${left}`) continue;
      // Already sent to both by the older once-a-day job.
      if (data.lastRemindedFor === `${next}:${left}`) continue;
      await notify(uid, {
        channel: "countdowns",
        type: "countdown",
        title: `${data.emoji ?? "📅"} ${data.title ?? "Countdown"}`,
        body: left === 0 ? "It's today! 🎉" : `${left} day${left === 1 ? "" : "s"} to go`,
        data: {route: "/calendar", countdownId: c.id, pairId: ref.id},
        prefKey: "reminders",
        user,
      });
      update[`remindedFor.${uid}`] = `${next}:${left}`;
    }
    if (Object.keys(update).length > 0) {
      await c.ref.update({...update, lastRemindedAt: FieldValue.serverTimestamp()});
    }
  }
  await remindTodosDue(ref, pair, morning, now);
}

/**
 * To-dos due today (in each member's own time) and not done yet: a
 * reminder to whoever it's assigned to, or to both when it's nobody's.
 */
async function remindTodosDue(
  pairRef: FirebaseFirestore.DocumentReference,
  pair: PairDoc,
  morning: {uid: string; user: Awaited<ReturnType<typeof getUser>>}[],
  now: Date,
): Promise<void> {
  const open = await pairRef.collection("todos").where("doneBy", "==", null).get();
  for (const t of open.docs) {
    const data = t.data();
    const due = data.due;
    const dueKey: string | null = typeof data.dueKey === "string" ?
      data.dueKey :
      due instanceof Timestamp ? localDateKey(due.toDate(), pair.timezone) : null;
    if (!dueKey) continue;
    const sent = (data.remindedFor ?? {}) as Record<string, string>;
    const update: Record<string, string> = {};
    for (const {uid, user} of morning) {
      if (typeof data.assignee === "string" && data.assignee !== uid) continue;
      if (localDateKey(now, user.timezone ?? pair.timezone) !== dueKey || sent[uid] === dueKey) continue;
      await notify(uid, {
        channel: "countdowns",
        type: "todo_due",
        title: "📝 Due today",
        body: String(data.text ?? "A to-do"),
        data: {route: "/todos", todoId: t.id, pairId: pairRef.id},
        prefKey: "reminders",
        user,
      });
      update[`remindedFor.${uid}`] = dueKey;
    }
    if (Object.keys(update).length > 0) await t.ref.update(update);
  }
}

/** "15 minutes", "2 hours", "3 days" (largest whole unit). */
export function describeLead(ms: number): string {
  const mins = Math.max(1, Math.round(ms / 60000));
  const unit = (n: number, w: string) => `${n} ${w}${n === 1 ? "" : "s"}`;
  if (mins % 1440 === 0) return unit(mins / 1440, "day");
  if (mins >= 1440) return unit(Math.round(mins / 1440), "day");
  if (mins % 60 === 0 || mins >= 120) return unit(Math.round(mins / 60), "hour");
  return unit(mins, "minute");
}

/** The instant the clocks in [tz] show y-m-d h:min (day may over/underflow). */
function instantAt(tz: string, y: number, m: number, d: number, h: number, min: number): Date {
  const wall = Date.UTC(y, m - 1, d, h, min);
  const guess = new Date(wall - tzOffsetMs(new Date(wall), tz));
  return new Date(wall - tzOffsetMs(guess, tz));
}

/**
 * [d] moved [years] on, on the calendar and clock in [tz] (where the event
 * was set); 29 February lands on the 28th in years without one.
 */
function yearsLater(d: Date, years: number, tz: string): Date {
  const z = zoned(d, tz);
  const y = z.year + years;
  const last = new Date(Date.UTC(y, z.month, 0)).getUTCDate();
  return instantAt(tz, y, z.month, Math.min(z.day, last), z.hour, z.minute);
}

/** [minutes] before [moment]: whole days by the calendar in [tz], like the app. */
function leadBefore(moment: Date, minutes: number, tz: string): Date {
  const z = zoned(moment, tz);
  const days = Math.floor(minutes / 1440);
  const day = instantAt(tz, z.year, z.month, z.day - days, z.hour, z.minute);
  return new Date(day.getTime() - (minutes % 1440) * 60000);
}

/** An all-day event's picked clock time, [minutes] before its midnight, by the calendar in [tz]. */
function clockBefore(midnight: Date, minutes: number, tz: string): Date {
  const z = zoned(midnight, tz);
  const days = Math.ceil(minutes / 1440);
  const clock = days * 1440 - minutes;
  return instantAt(tz, z.year, z.month, z.day - days, Math.floor(clock / 60), clock % 60);
}

/**
 * What a due countdown reminder is for, and when the next one is.
 * [eventAt] is the stored moment (first occurrence); [remindAt] the due
 * nextRemindAt. Returns null for next when a one-off countdown is done.
 */
export function planTimedReminder(
  eventAt: Date,
  remindAt: Date,
  remindMinutes: number,
  repeatsYearly: boolean,
  now: Date,
  allDay = false,
  tz = "UTC",
): {occurrence: Date; isMoment: boolean; next: Date | null} {
  // Each year counted from the first one, so a leap day is back on the 29th.
  let years = 0;
  let occurrence = eventAt;
  if (repeatsYearly) {
    while (occurrence.getTime() < remindAt.getTime() - 30000) occurrence = yearsLater(eventAt, ++years, tz);
  }
  if (allDay) {
    // An all-day event reminded at a picked time: just that, never "It's
    // time!" at midnight (the morning job says "It's today").
    const following = yearsLater(eventAt, years + 1, tz);
    return {occurrence, isMoment: false, next: repeatsYearly ? clockBefore(following, remindMinutes, tz) : null};
  }
  const isMoment = remindAt.getTime() >= occurrence.getTime() - 30000;
  let next: Date | null;
  if (!isMoment) {
    next = occurrence;
  } else if (repeatsYearly) {
    const following = yearsLater(eventAt, years + 1, tz);
    const before = leadBefore(following, remindMinutes, tz);
    next = remindMinutes > 0 && before > now ? before : following;
  } else {
    next = null;
  }
  return {occurrence, isMoment, next};
}

/**
 * Every 5 minutes: send countdown reminders that have a time of day, e.g.
 * "15 minutes to go" and "It's time!". The app writes nextRemindAt; this
 * job claims each due doc in a transaction, then advances it.
 */
export const countdownTimedReminders = onSchedule(
  {schedule: "every 5 minutes", ...SCHEDULE_OPTS, timeoutSeconds: 120},
  async () => {
    const now = new Date();
    const due = await db.collectionGroup("countdowns")
      .where("nextRemindAt", "<=", Timestamp.fromDate(now))
      .limit(200)
      .get();
    const pairs = new Map<string, PairDoc | null>();
    for (const c of due.docs) {
      const pairRef = c.ref.parent.parent;
      if (!pairRef) continue;
      if (!pairs.has(pairRef.id)) {
        const p = await pairRef.get();
        pairs.set(pairRef.id, p.exists ? (p.data() as PairDoc) : null);
      }
      const pair = pairs.get(pairRef.id);

      const claim = await db.runTransaction(async (tx) => {
        const snap = await tx.get(c.ref);
        const data = snap.data();
        const remindTs = data?.nextRemindAt;
        if (!data || !(remindTs instanceof Timestamp) || remindTs.toMillis() > now.getTime()) return null;
        if (!pair || pair.status !== "active" || !(data.date instanceof Timestamp)) {
          tx.update(c.ref, {nextRemindAt: FieldValue.delete()});
          return null;
        }
        const minutes = typeof data.remindMinutesBefore === "number" ? data.remindMinutesBefore : 0;
        const allDay = data.hasTime !== true;
        // Dates were set on the creator's phone: its calendar decides next year's.
        const tz = safeTz(pair.memberTimezones?.[data.createdBy as string] ?? pair.timezone);
        const plan = planTimedReminder(data.date.toDate(), remindTs.toDate(), minutes, data.repeatsYearly === true, now, allDay, tz);
        tx.update(c.ref, {
          nextRemindAt: plan.next ? Timestamp.fromDate(plan.next) : FieldValue.delete(),
          lastRemindedFor: `${plan.occurrence.toISOString()}:${plan.isMoment ? 0 : minutes}`,
          lastRemindedAt: FieldValue.serverTimestamp(),
        });
        // Don't send reminders that are hours late (e.g. after an outage).
        const stale = now.getTime() - remindTs.toMillis() > 6 * 3600 * 1000;
        return stale ? null : {data, plan};
      });
      if (!claim || !pair) continue;

      const {data, plan} = claim;
      const title = `${data.emoji ?? "📅"} ${data.title ?? "Countdown"}`;
      const lead = plan.isMoment ?
        "It's time! 🎉" :
        `${describeLead(plan.occurrence.getTime() - now.getTime())} to go`;
      const dateKey = typeof data.dateKey === "string" ? data.dateKey : localDateKey(plan.occurrence, pair.timezone);
      for (const uid of pair.memberIds) {
        const user = await getUser(uid);
        // All-day: in days, on each member's own calendar.
        const today = localDateKey(now, user.timezone ?? pair.timezone);
        const left = daysBetween(today, nextOccurrence(dateKey, data.repeatsYearly === true, today));
        const body = data.hasTime === true ? lead :
          left <= 0 ? "It's today! 🎉" : left === 1 ? "Tomorrow! 🎉" : `${left} days to go`;
        await notify(uid, {
          channel: "countdowns",
          type: "countdown",
          title,
          body,
          data: {route: "/calendar", countdownId: c.id, pairId: pairRef.id},
          prefKey: "reminders",
          skipInQuiet: true,
          user,
        });
      }
    }
    if (due.size > 0) logger.info("countdownTimedReminders", {due: due.size});
  },
);
