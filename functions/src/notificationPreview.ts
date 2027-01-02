import type {MulticastMessage} from "firebase-admin/messaging";
import {inLanguage} from "./language";

export type PreviewMode = "full" | "name" | "generic";
export const previewMode = (value: unknown): PreviewMode => value == null || value === "full" ? "full" : value === "name" ? "name" : "generic";
type Push = Omit<MulticastMessage, "tokens">;

export function notificationGroups(tokens: string[], previews: Record<string, PreviewMode>): {mode: PreviewMode; tokens: string[]}[] {
  return (["full", "name", "generic"] as const).map((mode) => ({
    mode,
    tokens: tokens.filter((token) => previewMode(Object.hasOwn(previews, token) ? previews[token] : undefined) === mode),
  })).filter((group) => group.tokens.length > 0);
}

/** Redact every visible payload, including iOS overrides and chat's data-only
 * preview. Widget business data stays intact so delivery still works. */
export function withNotificationPreview(message: Push, mode: PreviewMode, language: string): Push {
  const out: Push = {...message, ...(message.data ? {data: {...message.data, notificationPreview: mode}} : {})};
  if (mode === "full") return out;
  const sender = message.data?.secret === "1" ? "" : message.data?.senderName || (message.data?.type === "chat" ? message.data.title : "");
  const title = mode === "name" && sender ? sender : "Duosy";
  const body = inLanguage("Open Duosy to see your notification.", language);
  if (message.notification) out.notification = {title, body};
  if (message.android?.notification) {
    const visual = {...message.android.notification};
    for (const key of ["imageUrl", "ticker", "titleLocKey", "titleLocArgs", "bodyLocKey", "bodyLocArgs"] as const) delete visual[key];
    if (message.notification || visual.title || visual.body) Object.assign(visual, {title, body});
    visual.visibility = "private";
    out.android = {...message.android, notification: visual};
  }
  if (message.data?.type === "chat") {
    out.data = {...out.data, title, body};
    delete out.data.senderPhoto;
    if (mode === "generic") delete out.data.senderName;
  }
  if (message.apns) {
    const aps = message.apns.payload?.aps;
    const options = {...message.apns.fcmOptions};
    delete options.imageUrl;
    out.apns = {
      ...message.apns,
      fcmOptions: options,
      ...(aps?.alert ? {payload: {...message.apns.payload, aps: {...aps, alert: {title, body}}}} : {}),
    };
  }
  return out;
}
