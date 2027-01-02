import assert from "node:assert/strict";
import {createRequire} from "node:module";
import {test} from "node:test";
const require = createRequire(import.meta.url);
const {notificationGroups, previewMode, withNotificationPreview} = require("../lib/notificationPreview.js");
const {LANGUAGES} = require("../lib/language.js");

test("preview modes retain the legacy default and fail closed for unknown values", () => {
  assert.equal(previewMode(undefined), "full");
  for (const mode of ["full", "name", "generic"]) assert.equal(previewMode(mode), mode);
  for (const invalid of ["", "broken", 1, true, {}]) assert.equal(previewMode(invalid), "generic");
});

test("different phones receive their own preview policy", () => {
  assert.deepEqual(notificationGroups(["old", "private", "named"], {private: "generic", named: "name"}), [
    {mode: "full", tokens: ["old"]}, {mode: "name", tokens: ["named"]}, {mode: "generic", tokens: ["private"]},
  ]);
});

const message = {
  notification: {title: "Alice", body: "private message", imageUrl: "https://private/photo"},
  data: {type: "chat", title: "Alice", body: "private message", senderPhoto: "https://private/avatar", messageId: "m", pairId: "p", route: "/chat"},
  android: {notification: {channelId: "chat", tag: "chat", imageUrl: "https://private/photo", ticker: "private message", titleLocKey: "secret", titleLocArgs: ["private message"]}},
  apns: {payload: {aps: {alert: {title: "Alice", subtitle: "secret", body: "private message"}, sound: "default"}}, fcmOptions: {imageUrl: "https://private/photo"}},
};

test("full preview keeps all content without modifying the input", () => {
  const copy = structuredClone(message);
  const result = withNotificationPreview(message, "full", "en");
  assert.equal(result.notification.body, "private message");
  assert.equal(result.data.notificationPreview, "full");
  assert.deepEqual(message, copy);
});

test("generic removes names, text, image attachments and localized visual overrides", () => {
  const result = withNotificationPreview(message, "generic", "en");
  const serialized = JSON.stringify(result);
  for (const privateValue of ["Alice", "private message", "https://private", "secret"]) assert.ok(!serialized.includes(privateValue));
  assert.equal(result.notification.title, "Duosy");
  assert.equal(result.data.messageId, "m");
  assert.equal(result.data.pairId, "p");
  assert.equal(result.data.route, "/chat");
  assert.equal(result.android.notification.tag, "chat");
  assert.equal(result.android.notification.visibility, "private");
  assert.deepEqual(result.apns.payload.aps.alert, result.notification);
});

test("name-only keeps the sender, not their text or avatar", () => {
  const result = withNotificationPreview(message, "name", "en");
  assert.equal(result.notification.title, "Alice");
  assert.equal(result.data.title, "Alice");
  assert.ok(!JSON.stringify(result).includes("private message"));
  assert.ok(!JSON.stringify(result).includes("https://private"));
});

test("event titles are not mistaken for names and secret senders stay hidden", () => {
  assert.equal(withNotificationPreview({notification: {title: "Private dinner", body: "a secret"}}, "name", "en").notification.title, "Duosy");
  assert.equal(withNotificationPreview({notification: {title: "Alice", body: "secret"}, data: {secret: "1", senderName: "Alice"}}, "name", "en").notification.title, "Duosy");
});

test("widget delivery and silent control data survive privacy filtering", () => {
  const data = {type: "item", itemId: "i", caption: "private caption", thumbUrl: "https://private/widget", senderName: "Alice", silent: "1"};
  const out = withNotificationPreview({data}, "generic", "en");
  assert.deepEqual(out.data, {...data, notificationPreview: "generic"});
  assert.equal(out.notification, undefined);
});

test("generic preview is translated into every supported language", () => {
  for (const lang of Object.keys(LANGUAGES)) {
    const result = withNotificationPreview(message, "generic", lang);
    assert.ok(result.notification.body.length > 0);
    if (lang !== "en") assert.notEqual(result.notification.body, "Open Duosy to see your notification.", lang);
  }
});
