/**
 * Notification texts in the receiver's language. Everything is written in
 * English where it's sent; here the finished text is matched against its
 * English pattern and said in the other language, so a notice held overnight
 * comes out in whatever language the phone has by then.
 *
 * In a pattern {name} stands for anything; {n}, {n2}… for a number (shown in
 * the language's digits); the other kinds are in PARTS. What people wrote
 * themselves matches nothing and stays as it is.
 */

import {ES} from "./languages/es";
import {PT} from "./languages/pt";
import {ID} from "./languages/id";
import {FR} from "./languages/fr";
import {DE} from "./languages/de";
import {HI} from "./languages/hi";
import {JA} from "./languages/ja";
import {KO} from "./languages/ko";
import {TR} from "./languages/tr";
import {VI} from "./languages/vi";
import {TH} from "./languages/th";
import {IT} from "./languages/it";
import {AR} from "./languages/ar";

type Rows = readonly (readonly [string, string])[];
export interface Language {
  locale: string;
  rows: Rows;
  /** Pieces inside other texts ({what}, {lead}, {deadline}, {days}). */
  parts: Rows;
}

const MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
const DAYS = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
const DAY = `(?:${DAYS.join("|")})`;

/** What a placeholder may be; any other name is any text. */
const PARTS: Record<string, string> = {
  n: "\\d+",
  what: "photo|note|doodle|location photo",
  lead: "\\d+ (?:minute|hour|day)s?",
  deadline: "before midnight|in the next \\d+ hours?",
  days: `every day|on ${DAY}(?:, ${DAY})*`,
  time: "\\d{1,2}:\\d{2} [AP]M",
  date: "\\d{1,2} [A-Z][a-z]+ \\d{4}",
  day: `${DAY},? \\d{1,2} [A-Z][a-z]+`,
  emoji: "[^\\w\\s]+",
};

const kindOf = (name: string) => name.replace(/\d+$/, "");

const BN: Language = {
  locale: "bn",
  rows: [
    ["Open Duosy to see your notification.", "নোটিফিকেশন দেখতে Duosy খুলুন।"],
    ["{name} deleted their account. Your memories are kept for 7 days: export them from Duosy.",
      "{name} অ্যাকাউন্ট মুছে ফেলেছে। আপনাদের স্মৃতি ৭ দিন থাকবে: Duosy থেকে এক্সপোর্ট করে নিন।"],
    ["{name} disconnected. Your memories are kept for 7 days: export them, or pair again with each other to keep everything.",
      "{name} আলাদা হয়ে গেছে। আপনাদের স্মৃতি ৭ দিন থাকবে: এক্সপোর্ট করে নিন, অথবা সব রাখতে আবার যুক্ত হোন।"],
    ["{name} is calling you", "{name} আপনাকে কল করছে"],
    ["Tap to answer", "ধরতে ট্যাপ করুন"],
    ["A new reason from {name} {emoji}", "{name}-এর কাছ থেকে নতুন একটা কারণ {emoji}"],
    ["Today's reason is ready. Tap to read it.", "আজকের কারণটা তৈরি। পড়তে ট্যাপ করুন।"],
    ["A letter from {name} just opened {emoji}", "{name}-এর একটা চিঠি এইমাত্র খুলেছে {emoji}"],
    ["“{title}” — tap to read it", "“{title}” — পড়তে ট্যাপ করুন"],
    ["Tap to read it", "পড়তে ট্যাপ করুন"],
    ["{name} sent you a surprise 🎁", "{name} আপনাকে একটা সারপ্রাইজ পাঠিয়েছে 🎁"],
    ["Tap to unwrap it", "খুলতে ট্যাপ করুন"],
    ["{name} wrote you a letter {emoji}", "{name} আপনাকে একটা চিঠি লিখেছে {emoji}"],
    ["It opens on {date}. No peeking!", "খুলবে {date}। আগে উঁকি দেওয়া চলবে না!"],
    ["{name} said goodnight 🌙", "{name} শুভ রাত্রি বলেছে 🌙"],
    ["Sweet dreams, you two 💫", "দুজনেরই মিষ্টি স্বপ্ন হোক 💫"],
    ["Say goodnight back", "আপনিও শুভ রাত্রি বলুন"],
    ["Time to say goodnight 🌙", "শুভ রাত্রি বলার সময় 🌙"],
    ["{name} already did. Say goodnight back", "{name} বলে দিয়েছে। আপনিও শুভ রাত্রি বলুন"],
    ["Share the best moment of your day with {name}", "দিনের সেরা মুহূর্তটা {name}-কে বলুন"],
    ["Game time 🎲", "খেলার সময় 🎲"],
    ["Answer {n} questions about yourself, then {name} guesses.", "নিজের সম্পর্কে {n}টা প্রশ্নের উত্তর দিন, তারপর {name} আন্দাজ করবে।"],
    ["How well do you know {name}? 🎯", "{name}-কে কতটা চেনেন? 🎯"],
    ["{name} sent you questions. Make your guesses!", "{name} আপনাকে প্রশ্ন পাঠিয়েছে। আন্দাজ করুন!"],
    ["{name} finished guessing 🎯", "{name}-এর আন্দাজ শেষ 🎯"],
    ["{name} finished — your turn 🎲", "{name}-এর শেষ — এবার আপনি 🎲"],
    ["They got {n} of {n2} right. See the results!", "{n2}টার মধ্যে {n}টা ঠিক হয়েছে। ফল দেখুন!"],
    ["How well do you know them? Make your guesses.", "ওকে কতটা চেনেন? আন্দাজ করুন।"],
    ["{name} scheduled your games 🎲", "{name} খেলার সময় ঠিক করেছে 🎲"],
    ["{name} turned off scheduled games", "{name} নিয়মিত খেলা বন্ধ করেছে"],
    ["How well do you know me? arrives {days} at {time}.", "“আমাকে কতটা চেনো?” আসবে {days} {time}-এ।"],
    ["Games won't arrive on their own any more.", "খেলা আর নিজে থেকে আসবে না।"],
    ["Your game is waiting 🎲", "আপনার খেলা অপেক্ষায় 🎲"],
    ["{name} is waiting for your guesses 🎯", "{name} আপনার আন্দাজের অপেক্ষায় 🎯"],
    ["Answer about yourself so {name} can guess.", "নিজের সম্পর্কে উত্তর দিন, যাতে {name} আন্দাজ করতে পারে।"],
    ["How well do you know {name}? Finish the game.", "{name}-কে কতটা চেনেন? খেলাটা শেষ করুন।"],
    ["{name} reacted {emoji}", "{name} রিঅ্যাক্ট করেছে {emoji}"],
    ["to your {what}", "আপনার {what}"],
    ["Your secret admirer was {name} 💘", "আপনার গোপন ভক্ত ছিল {name} 💘"],
    ["Of course it was. Tap to see the note again.", "আর কে-ই বা হবে! নোটটা আবার দেখতে ট্যাপ করুন।"],
    ["Miss-o-meter revealed 🥺", "মনে পড়ার মিটার খুলে গেছে 🥺"],
    ["You both answered. Who misses who more?", "দুজনেই উত্তর দিয়েছেন। কে কাকে বেশি মিস করছে?"],
    ["How much do you miss {name}?", "{name}-কে কতটা মনে পড়ছে?"],
    ["{name} already answered. Answer to see theirs 👀", "{name} উত্তর দিয়ে দিয়েছে। ওরটা দেখতে আপনিও দিন 👀"],
    ["You're connected again 👯", "আপনারা আবার যুক্ত 👯"],
    ["You're back together 💞", "আপনারা আবার একসাথে 💞"],
    ["{name} reconnected. All your memories are still here.", "{name} আবার যুক্ত হয়েছে। সব স্মৃতি আগের মতোই আছে।"],
    ["You're connected {emoji}", "আপনারা যুক্ত হয়েছেন {emoji}"],
    ["{name} joined you on Duosy.", "{name} Duosy-তে আপনার সাথে যুক্ত হয়েছে।"],
    ["{name} is waiting for your answer 💬", "{name} আপনার উত্তরের অপেক্ষায় 💬"],
    ["Answer before the day ends to see both answers.", "দুজনের উত্তর দেখতে দিন শেষ হওয়ার আগেই উত্তর দিন।"],
    ["They answered yesterday's question. Answer to see both.", "ও গতকালের প্রশ্নের উত্তর দিয়েছে। দুটোই দেখতে আপনিও দিন।"],
    ["Your question is still waiting 💬", "আপনাদের প্রশ্ন এখনো অপেক্ষায় 💬"],
    ["Nobody answered it yesterday, so it's still here for you both.", "গতকাল কেউ উত্তর দেননি, তাই দুজনের জন্যই এটা রয়ে গেছে।"],
    ["Today's question is here 💬", "আজকের প্রশ্ন এসেছে 💬"],
    ["Answer it to see what your person said.", "আপনার মানুষটি কী বলেছে দেখতে উত্তর দিন।"],
    ["{name} wants to try Spicy 🌶️", "{name} “ঝাল” প্যাকটা খেলতে চায় 🌶️"],
    ["Open Question packs and pick Spicy to confirm you're 18+.", "আপনার বয়স ১৮+ জানাতে প্রশ্নের প্যাক খুলে “ঝাল” বাছুন।"],
    ["Answers revealed 💬", "উত্তর খুলে গেছে 💬"],
    ["You both answered today's question. Take a look!", "দুজনেই আজকের প্রশ্নের উত্তর দিয়েছেন। দেখে নিন!"],
    ["{name} answered today's question", "{name} আজকের প্রশ্নের উত্তর দিয়েছে"],
    ["Answer too to unlock both answers.", "দুজনের উত্তর খুলতে আপনিও উত্তর দিন।"],
    ["{name} planned a hangout 👯", "{name} একটা আড্ডা ঠিক করেছে 👯"],
    ["{name} planned a date 💑", "{name} একটা ডেট ঠিক করেছে 💑"],
    ["{name} added something to your calendar 📅", "{name} আপনাদের ক্যালেন্ডারে কিছু যোগ করেছে 📅"],
    ["{title} · {day}", "{title} · {day}"],
    ["{name} gave you a task ✅", "{name} আপনাকে একটা কাজ দিয়েছে ✅"],
    ["{name} added a task for you both", "{name} দুজনের জন্য একটা কাজ যোগ করেছে"],
    ["{name} finished a task ✓", "{name} একটা কাজ শেষ করেছে ✓"],
    ["{name} added to your wishlist 🌠", "{name} আপনাদের ইচ্ছের তালিকায় যোগ করেছে 🌠"],
    ["Full bloom! 🌸 One whole year", "পুরো ফুটেছে! 🌸 গোটা এক বছর"],
    ["Your plant grew 🌱", "আপনাদের গাছ বড় হয়েছে 🌱"],
    ["{n} days in a row together. Your plant is fully grown. Keep going for bloom year 2!",
      "টানা {n} দিন একসাথে। আপনাদের গাছ এখন পূর্ণ। দ্বিতীয় বছরের ফুলের জন্য চালিয়ে যান!"],
    ["{n} day together in a row. Keep it going!", "টানা {n} দিন একসাথে। চালিয়ে যান!"],
    ["{n} days together in a row. Keep it going!", "টানা {n} দিন একসাথে। চালিয়ে যান!"],
    ["{n} years in bloom 🌸", "{n} বছর ধরে ফুটে আছে 🌸"],
    ["{n} days in a row together. That's incredible.", "টানা {n} দিন একসাথে। অবিশ্বাস্য!"],
    ["Your plant is thirsty 💧", "আপনাদের গাছের পানি চাই 💧"],
    ["Your {n}-day streak ended. Both show up today to revive it.", "আপনাদের টানা {n} দিন থেমে গেছে। ফিরিয়ে আনতে আজ দুজনেই আসুন।"],
    ["A freeze saved your streak 🧊", "ফ্রিজ আপনাদের টানা দিন বাঁচিয়েছে 🧊"],
    ["A missed day was covered. Your {n}-day streak is safe · {n2} freeze left this month.",
      "একটা বাদ যাওয়া দিন সামলে গেছে। টানা {n} দিন ঠিক আছে · এ মাসে আর {n2}টা ফ্রিজ বাকি।"],
    ["A missed day was covered. Your {n}-day streak is safe · {n2} freezes left this month.",
      "একটা বাদ যাওয়া দিন সামলে গেছে। টানা {n} দিন ঠিক আছে · এ মাসে আর {n2}টা ফ্রিজ বাকি।"],
    ["{n} missed days were covered. Your {n2}-day streak is safe · {n3} freeze left this month.",
      "বাদ যাওয়া {n} দিন সামলে গেছে। টানা {n2} দিন ঠিক আছে · এ মাসে আর {n3}টা ফ্রিজ বাকি।"],
    ["{n} missed days were covered. Your {n2}-day streak is safe · {n3} freezes left this month.",
      "বাদ যাওয়া {n} দিন সামলে গেছে। টানা {n2} দিন ঠিক আছে · এ মাসে আর {n3}টা ফ্রিজ বাকি।"],
    ["Your plant needs water 🌱", "আপনাদের গাছে পানি দরকার 🌱"],
    ["Send something today to keep your {n}-day streak.", "টানা {n} দিন ধরে রাখতে আজ কিছু পাঠান।"],
    ["No freezes left: send something {deadline} or your {n}-day streak ends.",
      "আর ফ্রিজ নেই: {deadline} কিছু না পাঠালে টানা {n} দিন থেমে যাবে।"],
    ["It's today! 🎉", "আজই! 🎉"],
    ["It's time! 🎉", "সময় হয়েছে! 🎉"],
    ["Tomorrow! 🎉", "আগামীকাল! 🎉"],
    ["{lead} to go", "আর {lead} বাকি"],
    ["📝 Due today", "📝 আজ শেষ করার কথা"],
    ["📷 Photo", "📷 ছবি"],
    ["🎤 Voice message", "🎤 ভয়েস মেসেজ"],
    ["🎥 Sent you a snap", "🎥 আপনাকে স্ন্যাপ পাঠিয়েছে"],
    ["📷 Sent you a photo", "📷 আপনাকে ছবি পাঠিয়েছে"],
    ["⬇️ Saved your photo", "⬇️ আপনার ছবি সেভ করেছে"],
    ["🔴 Recorded the screen on your snap", "🔴 আপনার স্ন্যাপে স্ক্রিন রেকর্ড করেছে"],
    ["🔴 Recorded the screen on your photo", "🔴 আপনার ছবিতে স্ক্রিন রেকর্ড করেছে"],
    ["🔴 Recorded the chat screen", "🔴 চ্যাটের স্ক্রিন রেকর্ড করেছে"],
    ["Missed call", "মিসড কল"],
    ["⏱️ Changed disappearing messages", "⏱️ মেসেজ মুছে যাওয়ার সময় বদলেছে"],
    ["⏱️ Asked you to change disappearing messages", "⏱️ মেসেজ মুছে যাওয়ার সময় বদলাতে বলেছে"],
    ["⏱️ Kept disappearing messages as they are", "⏱️ মেসেজ মুছে যাওয়ার সময় আগের মতোই রেখেছে"],
    ["📸 Took a screenshot of your snap", "📸 আপনার স্ন্যাপের স্ক্রিনশট নিয়েছে"],
    ["📸 Took a screenshot of your photo", "📸 আপনার ছবির স্ক্রিনশট নিয়েছে"],
    ["📸 Took a screenshot of the chat", "📸 চ্যাটের স্ক্রিনশট নিয়েছে"],
  ],
  parts: [
    ["photo", "ছবিতে"],
    ["note", "নোটে"],
    ["doodle", "আঁকায়"],
    ["location photo", "জায়গার ছবিতে"],
    ["{n} minute", "{n} মিনিট"],
    ["{n} minutes", "{n} মিনিট"],
    ["{n} hour", "{n} ঘণ্টা"],
    ["{n} hours", "{n} ঘণ্টা"],
    ["{n} day", "{n} দিন"],
    ["{n} days", "{n} দিন"],
    ["before midnight", "মাঝরাতের আগে"],
    ["in the next {n} hour", "আগামী {n} ঘণ্টায়"],
    ["in the next {n} hours", "আগামী {n} ঘণ্টায়"],
    ["every day", "প্রতিদিন"],
  ],
};

export const LANGUAGES: Record<string, Language> = {bn: BN, es: ES, pt: PT, id: ID, fr: FR, de: DE, hi: HI, ja: JA, ko: KO, tr: TR, vi: VI, th: TH, it: IT, ar: AR};

/** The language codes the app sends ("en" needs no work here). */
export function cleanLanguage(v: unknown): string {
  return typeof v === "string" && /^[a-z]{2}$/.test(v) ? v : "en";
}

interface Pattern {
  re: RegExp;
  names: string[];
  said: string;
}

const compiled = new Map<string, {rows: Pattern[]; parts: Pattern[]}>();

function compile(rows: Rows): Pattern[] {
  return rows.map(([english, said]) => {
    const names: string[] = [];
    const re = english.split(/(\{\w+\})/).map((bit) => {
      const name = /^\{(\w+)\}$/.exec(bit)?.[1];
      if (!name) return bit.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
      names.push(name);
      return `(${PARTS[kindOf(name)] ?? "[\\s\\S]+"})`;
    }).join("");
    return {re: new RegExp(`^${re}$`, "u"), names, said};
  });
}

function say(text: string, patterns: Pattern[], part: (kind: string, value: string) => string): string | null {
  for (const p of patterns) {
    const m = p.re.exec(text);
    if (!m) continue;
    const values = Object.fromEntries(p.names.map((n, i) => [n, part(kindOf(n), m[i + 1])]));
    return p.said.replace(/\{(\w+)\}/g, (_, n: string) => values[n] ?? "");
  }
  return null;
}

/** [text] in [language]; as it is when that's English or it's not one of ours. */
export function inLanguage(text: string, language: string): string {
  const l = LANGUAGES[language];
  if (!l || !text) return text;
  let c = compiled.get(language);
  if (!c) {
    c = {rows: compile(l.rows), parts: compile(l.parts)};
    compiled.set(language, c);
  }
  const {rows, parts} = c;
  const number = (v: string) => new Intl.NumberFormat(l.locale, {useGrouping: false}).format(Number(v));
  const format = (o: Intl.DateTimeFormatOptions, d: Date) =>
    new Intl.DateTimeFormat(l.locale, {...o, timeZone: "UTC"}).format(d);
  const weekday = (name: string) => format({weekday: "short"}, new Date(Date.UTC(2026, 1, 1 + DAYS.indexOf(name))));
  const part = (kind: string, value: string): string => {
    switch (kind) {
      case "n":
        return number(value);
      case "time": {
        const [, h, m, half] = /^(\d+):(\d+) ([AP])M$/.exec(value) ?? [];
        return format({hour: "numeric", minute: "2-digit"}, new Date(Date.UTC(2026, 0, 1, Number(h) % 12 + (half === "P" ? 12 : 0), Number(m))));
      }
      case "date": {
        const [d, month, y] = value.split(" ");
        return format({day: "numeric", month: "long", year: "numeric"}, new Date(Date.UTC(Number(y), MONTHS.indexOf(month.slice(0, 3)), Number(d))));
      }
      case "day": {
        const [w, d, month] = value.replace(",", "").split(" ");
        const date = new Date(Date.UTC(2026, MONTHS.indexOf(month.slice(0, 3)), Number(d)));
        return `${weekday(w)} ${format({day: "numeric", month: "short"}, date)}`;
      }
      case "days":
        return value.startsWith("on ") ?
          value.slice(3).split(", ").map(weekday).join(", ") :
          say(value, parts, part) ?? value;
      case "what":
      case "lead":
      case "deadline":
        return say(value, parts, part) ?? value;
      default:
        return value;
    }
  };
  return say(text, rows, part) ?? text;
}
