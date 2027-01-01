// Notification texts in the receiver's language. Pure.
// Run after `npm --prefix functions run build`:
//   node --test functions/test/language.test.mjs
import assert from "node:assert/strict";
import {readFileSync, readdirSync} from "node:fs";
import {createRequire} from "node:module";
import {test} from "node:test";

const require = createRequire(import.meta.url);
const {inLanguage, cleanLanguage, LANGUAGES} = require("../lib/language.js");
const {translated} = require("../lib/common.js");
const bn = (s) => inLanguage(s, "bn");

test("names stay, numbers and dates are in Bangla", () => {
  assert.equal(bn("Sam said goodnight 🌙"), "Sam শুভ রাত্রি বলেছে 🌙");
  assert.equal(bn("They got 3 of 5 right. See the results!"), "৫টার মধ্যে ৩টা ঠিক হয়েছে। ফল দেখুন!");
  assert.equal(bn("It opens on 14 February 2027. No peeking!"), "খুলবে ১৪ ফেব্রুয়ারি, ২০২৭। আগে উঁকি দেওয়া চলবে না!");
  assert.match(bn("🍝 Dinner date · Fri, 8 Jan"), /^🍝 Dinner date · শুক্র ৮/u);
  assert.equal(bn("15 minutes to go"), "আর ১৫ মিনিট বাকি");
  assert.equal(bn("to your location photo"), "আপনার জায়গার ছবিতে");
  const games = bn("How well do you know me? arrives on Mon, Fri at 8:05 PM.");
  assert.match(games, /সোম, শুক্র ৮:০৫/u);
  assert.doesNotMatch(games, /Mon|Fri|arrives/);
});

test("what people wrote, and English, stay as they are", () => {
  assert.equal(bn("Book the restaurant"), "Book the restaurant");
  assert.equal(inLanguage("Missed call", "en"), "Missed call");
  assert.equal(inLanguage("Missed call", "xx"), "Missed call");
  const chat = {data: {type: "chat", title: "Sam", body: "Missed call"}};
  assert.equal(translated(chat, "bn", true).data.body, "Missed call");
  assert.equal(translated(chat, "bn").data.body, "মিসড কল");
  assert.equal(chat.data.body, "Missed call");
  assert.equal(cleanLanguage("bn"), "bn");
  assert.equal(cleanLanguage({}), "en");
});

test("every language has the same texts, with the same values in them", () => {
  const values = (s) => (s.match(/\{\w+\}/g) ?? []).sort().join();
  const keys = (rows) => rows.map(([english]) => english);
  for (const [code, l] of Object.entries(LANGUAGES)) {
    assert.deepEqual(keys(l.rows), keys(LANGUAGES.bn.rows), code);
    assert.deepEqual(keys(l.parts), keys(LANGUAGES.bn.parts), code);
    for (const [english, said] of [...l.rows, ...l.parts]) assert.equal(values(said), values(english), `${code}: ${said}`);
  }
});

test("Spanish", () => {
  const es = (s) => inLanguage(s, "es");
  assert.equal(es("15 minutes to go"), "En 15 minutos");
  assert.equal(es("to your photo"), "a tu foto");
  assert.equal(es("It opens on 14 February 2027. No peeking!"), "Se abre el 14 de febrero de 2027. ¡Sin espiar!");
  assert.match(es("How well do you know me? arrives on Mon, Fri at 8:05 PM."), /lun, vie a las 8:05|lun, vie a las 20:05/);
});

test("dates and digits in the newer languages", () => {
  const opens = (l) => inLanguage("It opens on 14 February 2027. No peeking!", l);
  assert.match(opens("ja"), /2027年2月14日/);
  assert.match(opens("ko"), /2027년 2월 14일/);
  assert.match(opens("tr"), /14 Şubat 2027/);
  assert.match(opens("ar"), /14 فبراير 2027/);
  assert.equal(inLanguage("15 minutes to go", "ar"), "بقي 15 دقيقة");
});

test("every text in the sources is in every language", () => {
  const dir = new URL("../src/", import.meta.url);
  const left = [];
  for (const f of readdirSync(dir).filter((f) => f.endsWith(".ts") && !["language.ts", "demo.ts"].includes(f))) {
    const src = readFileSync(new URL(f, dir), "utf8");
    // title: "…" and body: "…" written out in full, without a value in them.
    for (const [, s] of src.matchAll(/\b(?:title|body): "([^"]*[a-z]{3}[^"]*)"/g)) {
      for (const l of Object.keys(LANGUAGES)) {
        if (!["Duosy"].includes(s) && inLanguage(s, l) === s) left.push(`${l} ${f}: ${s}`);
      }
    }
  }
  assert.deepEqual(left, []);
});
