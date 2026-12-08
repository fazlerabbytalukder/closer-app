/**
 * Notifications held back by quiet hours (see notify in common.ts), sent
 * once the quiet hours are over.
 */
import {onSchedule} from "firebase-functions/v2/scheduler";
import type {DocumentData} from "firebase-admin/firestore";
import {db, REGION, Timestamp, Channel, notify, notifyChat, logger, getUser} from "./common";

/** Held longer than this (quiet hours changed, an outage): dropped. */
const MAX_LATE_MS = 2 * 86_400_000;

export const sendDeferredNotices = onSchedule(
  {schedule: "every 15 minutes", region: REGION, timeoutSeconds: 300, memory: "256MiB"},
  async () => {
    const now = Date.now();
    const due = await db.collection("deferredNotices").where("sendAt", "<=", Timestamp.fromMillis(now)).limit(500).get();
    let sent = 0;
    for (const d of due.docs) {
      // Claimed by deleting it: a second run doesn't send it again.
      try {
        await d.ref.delete({exists: true});
      } catch {
        continue;
      }
      const n = d.data();
      if (now - (n.sendAt as Timestamp).toMillis() > MAX_LATE_MS) continue;
      // Held overnight from a pair that has ended since (unpaired, or the
      // partner deleted their account): it would point at nothing.
      const forPair = (n.data as Record<string, unknown> | undefined)?.pairId;
      // ("X disconnected" is about the ended pair: it still goes.)
      if (typeof forPair === "string" && forPair && n.type !== "unpaired") {
        const user = await getUser(String(n.uid));
        if (user.pairId !== forPair) continue;
      }
      try {
        // Still quiet (the hours changed meanwhile): it's held again.
        if (n.kind === "chat" && await missedCallSeen(n)) continue;
        if (n.kind === "chat") {
          await notifyChat(String(n.uid), {
            title: String(n.title ?? ""),
            body: String(n.body ?? ""),
            data: (n.data ?? {}) as Record<string, string>,
          }, {deferInQuiet: true});
          sent++;
          continue;
        }
        await notify(String(n.uid), {
          channel: n.channel as Channel,
          title: String(n.title ?? ""),
          body: String(n.body ?? ""),
          type: String(n.type ?? ""),
          data: (n.data ?? {}) as Record<string, string>,
          prefKey: n.prefKey ?? undefined,
        });
        sent++;
      } catch (e) {
        logger.error("deferred notice failed", {id: d.id, e});
      }
    }
    if (due.size > 0) logger.info("sendDeferredNotices", {due: due.size, sent});
  },
);

/**
 * A missed call held through quiet hours that they've dealt with since
 * (opened the chat past it, or called back): not worth telling at 07:00.
 */
async function missedCallSeen(n: DocumentData): Promise<boolean> {
  const data = (n.data ?? {}) as Record<string, string>;
  if (data.callBack !== "1" || !data.pairId || !data.messageId) return false;
  try {
    const pairRef = db.doc(`pairs/${data.pairId}`);
    const [msg, state] = await Promise.all([
      pairRef.collection("messages").doc(data.messageId).get(),
      pairRef.collection("chatState").doc(String(n.uid)).get(),
    ]);
    const at = msg.get("createdAt") as Timestamp | undefined;
    const readAt = state.get("readAt") as Timestamp | undefined;
    return !!at && !!readAt && readAt.toMillis() >= at.toMillis();
  } catch {
    return false;
  }
}
