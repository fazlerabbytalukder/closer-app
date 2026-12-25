/**
 * Notifications for the shared planning features. The app writes calendar
 * events, to-dos and wishes directly (rules-checked); these triggers tell
 * the other person when something lands for them.
 */
import {onDocumentCreated, onDocumentUpdated, onDocumentWritten} from "firebase-functions/v2/firestore";
import {getStorage} from "firebase-admin/storage";
import {DocumentData} from "firebase-admin/firestore";
import {db, REGION, PairDoc, getUser, firstName, notify, safeTz, logger, sendMulticast} from "./common";

/** The other member of [pairId] ("" if the pair isn't active) and whether they're best friends. */
async function pairOf(pairId: string, uid: string): Promise<{to: string; friends: boolean}> {
  const pair = (await db.doc(`pairs/${pairId}`).get()).data() as PairDoc | undefined;
  if (!pair || pair.status !== "active") return {to: "", friends: false};
  return {to: pair.memberIds.find((m) => m !== uid) ?? "", friends: pair.mode === "friends"};
}

/** The other member of [pairId], or "" if the pair isn't active. */
async function partnerOf(pairId: string, uid: string): Promise<string> {
  return (await pairOf(pairId, uid)).to;
}

function clip(s: unknown, max: number): string {
  const t = String(s ?? "");
  return t.length > max ? `${t.slice(0, max - 1)}…` : t;
}

/** "Sam added “Dinner at Luigi's” to your calendar 📅". */
export const onEventCreated = onDocumentCreated(
  {document: "pairs/{pairId}/countdowns/{eventId}", region: REGION},
  async (event) => {
    const d = event.data?.data() as DocumentData | undefined;
    if (!d) return;
    const pairId = event.params.pairId;
    const author = String(d.createdBy ?? "");
    const {to, friends} = await pairOf(pairId, author);
    if (!to) return;
    try {
      const [user, receiver] = await Promise.all([getUser(author), getUser(to)]);
      const date = d.date?.toDate?.() as Date | undefined;
      const when = date ?
        new Intl.DateTimeFormat("en-GB", {
          weekday: "short",
          day: "numeric",
          month: "short",
          timeZone: safeTz(receiver.timezone),
        }).format(date) :
        "";
      const isDate = d.category === "date";
      await notify(to, {
        channel: "countdowns",
        type: isDate ? "date_planned" : "event_added",
        title: isDate ?
          `${firstName(user)} planned a ${friends ? "hangout 👯" : "date 💑"}` :
          `${firstName(user)} added something to your calendar 📅`,
        body: `${d.emoji ?? "📅"} ${clip(d.title, 60)}${when ? ` · ${when}` : ""}`,
        data: {route: isDate ? "/dates" : "/calendar", pairId, eventId: event.params.eventId},
        prefKey: "reminders",
        user: receiver,
      });
    } catch (e) {
      logger.warn("onEventCreated notify failed", {pairId, e});
    }
  },
);

/** What decides when an event's alarm and pop-up come, and what they say. */
const ALARM_FIELDS = [
  "alarm", "date", "dateKey", "hasTime", "remindMinutesBefore", "repeatsYearly", "done", "title", "emoji",
  "category", "place", "isVirtual",
];

/** Whether an event write changes either phone's alarms or pop-ups. */
export function alarmChanged(before: DocumentData | undefined, after: DocumentData | undefined): boolean {
  if (!before || !after) return true;
  return ALARM_FIELDS.some((k) => JSON.stringify(before[k] ?? null) !== JSON.stringify(after[k] ?? null));
}

/**
 * An event was added, moved or removed: both phones set their alarms and
 * pop-ups again (a silent push, so it works with the app closed;
 * fcm_background.dart reads the pair's events).
 */
export const onEventAlarmWritten = onDocumentWritten(
  {document: "pairs/{pairId}/countdowns/{eventId}", region: REGION},
  async (event) => {
    if (!alarmChanged(event.data?.before.data(), event.data?.after.data())) return;
    const pairId = event.params.pairId;
    const pair = (await db.doc(`pairs/${pairId}`).get()).data() as PairDoc | undefined;
    if (!pair || pair.status !== "active") return;
    await Promise.all(pair.memberIds.map((uid) => sendMulticast(uid, {
      data: {type: "event_alarm", pairId},
      android: {priority: "high", ttl: 7 * 86_400_000, collapseKey: "event_alarm"},
    })));
  },
);

/** A task assigned to the partner (or to both) tells them. */
export const onTodoCreated = onDocumentCreated(
  {document: "pairs/{pairId}/todos/{todoId}", region: REGION},
  async (event) => {
    const d = event.data?.data() as DocumentData | undefined;
    if (!d) return;
    const pairId = event.params.pairId;
    const author = String(d.createdBy ?? "");
    const to = await partnerOf(pairId, author);
    if (!to || (d.assignee !== null && d.assignee !== to)) return;
    const user = await getUser(author);
    await notify(to, {
      channel: "countdowns",
      type: "todo_assigned",
      title: d.assignee === to ? `${firstName(user)} gave you a task ✅` : `${firstName(user)} added a task for you both`,
      body: clip(d.text, 100),
      data: {route: "/todos", pairId, todoId: event.params.todoId},
      prefKey: "reminders",
    });
  },
);

/** "Sam finished “Book the restaurant” ✓" — to whoever created the task. */
export const onTodoUpdated = onDocumentUpdated(
  {document: "pairs/{pairId}/todos/{todoId}", region: REGION},
  async (event) => {
    const before = event.data?.before.data();
    const after = event.data?.after.data();
    if (!before || !after || before.doneAt || !after.doneAt) return;
    const doneBy = String(after.doneBy ?? "");
    const creator = String(after.createdBy ?? "");
    if (!doneBy || !creator || doneBy === creator) return;
    const user = await getUser(doneBy);
    await notify(creator, {
      channel: "countdowns",
      type: "todo_done",
      title: `${firstName(user)} finished a task ✓`,
      body: clip(after.text, 100),
      data: {route: "/todos", pairId: event.params.pairId, todoId: event.params.todoId},
      prefKey: "reminders",
    });
  },
);

/** A wish deleted, or given another photo: its old photo file goes. */
export const onWishWritten = onDocumentWritten(
  {document: "pairs/{pairId}/wishes/{wishId}", region: REGION},
  async (event) => {
    const before = event.data?.before.data()?.photoPath;
    const after = event.data?.after.data()?.photoPath;
    if (typeof before !== "string" || !before.startsWith(`pairs/${event.params.pairId}/`) || before === after) return;
    try {
      await getStorage().bucket().file(before).delete({ignoreNotFound: true});
    } catch (e) {
      logger.warn("wish photo delete failed", {path: before, e});
    }
  },
);

/** New shared wish (date idea, trip…). Gift wishes stay quiet on purpose. */
export const onWishCreated = onDocumentCreated(
  {document: "pairs/{pairId}/wishes/{wishId}", region: REGION},
  async (event) => {
    const d = event.data?.data() as DocumentData | undefined;
    if (!d || d.category === "gift") return;
    const pairId = event.params.pairId;
    const author = String(d.createdBy ?? "");
    const to = await partnerOf(pairId, author);
    if (!to) return;
    const user = await getUser(author);
    await notify(to, {
      channel: "countdowns",
      type: "wish_added",
      title: `${firstName(user)} added to your wishlist 🌠`,
      body: clip(d.title, 100),
      data: {route: "/wishlist", pairId, wishId: event.params.wishId},
      prefKey: "reminders",
    });
  },
);
