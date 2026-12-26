/**
 * The demo account for Google Play's reviewers.
 *
 * Duosy needs two people, and a reviewer is alone: signed in with any other
 * account they'd never get past "Invite your person". So one account, with
 * an email and password (Firebase console → Authentication), is always
 * connected to a made-up partner, with photos, chat and plans to look at.
 *
 * The app calls openDemo right after an email sign-in. It builds the pair,
 * or builds it again when a reviewer disconnected, deleted the account or
 * left it over a day ago. The password is never in this repository.
 */
import {randomUUID} from "node:crypto";
import sharp from "sharp";
import {CallableRequest, onCall} from "firebase-functions/v2/https";
import {
  db,
  bucket,
  CALLABLE_OPTS,
  FieldValue,
  Timestamp,
  PairDoc,
  requireAuth,
  safeTz,
  localDateKey,
  addDays,
  logger,
} from "./common";
import {UNPAIR_GRACE_MS} from "./pairing";
import {assignQuestionForPair, QUESTION_PLAN} from "./questions";
import {initialStreak, INITIAL_PLANT, stageForStreak} from "./streaks";
import {ensureThumbnail, rawPath, thumbPath} from "./thumbnails";

/**
 * The reviewers' account. No one can ever own a .test address (it's reserved
 * for tests), so a password reset can't hand the account to anyone.
 */
export const DEMO_EMAIL = "demo@duosy.test";

/** The made-up partner: a profile only, no one can sign in as them. */
export const DEMO_PARTNER_UID = "demo-partner";

/** Older than this, the demo is built afresh, so nothing in it looks stale. */
export const DEMO_FRESH_MS = 24 * 3600 * 1000;

const DAY_MS = 86_400_000;
const STREAK_DAYS = 6;

/** Signed in to the demo account, with its password. */
export function isDemoLogin(auth: CallableRequest<unknown>["auth"]): boolean {
  return auth?.token.email === DEMO_EMAIL && auth.token.firebase?.sign_in_provider === "password";
}

/**
 * Gets the demo account ready. Any other account: nothing happens and
 * `demo` is false.
 */
export const openDemo = onCall<{timezone?: string}>(
  {...CALLABLE_OPTS, memory: "1GiB", timeoutSeconds: 120},
  async (req) => {
    const uid = requireAuth(req);
    if (!isDemoLogin(req.auth)) return {demo: false};
    const tz = safeTz(req.data?.timezone);
    const current = await freshDemoPair(uid);
    const pairId = current ?? await buildDemo(uid, tz);
    await partnerAnswers(pairId);
    return {demo: true, pairId, built: current === null};
  },
);

/** The demo pair the account is in now, or null when it has to be built. */
async function freshDemoPair(uid: string): Promise<string | null> {
  const user = await db.doc(`users/${uid}`).get();
  const pairId = user.get("pairId") as string | null | undefined;
  if (!pairId || user.get("ageConfirmed18") !== true || !user.get("displayName")) return null;
  const pair = await db.doc(`pairs/${pairId}`).get();
  if (pair.get("status") !== "active" || !(pair.get("memberIds") as string[]).includes(DEMO_PARTNER_UID)) return null;
  const builtAt = pair.get("demoBuiltAt") as Timestamp | undefined;
  return builtAt && Date.now() - builtAt.toMillis() < DEMO_FRESH_MS ? pairId : null;
}

/** Makes the pair with everything in it and returns its id. */
async function buildDemo(uid: string, tz: string): Promise<string> {
  const pairRef = db.collection("pairs").doc();
  const pairId = pairRef.id;
  const now = Date.now();
  const at = (days: number, hours = 0) => Timestamp.fromMillis(now - days * DAY_MS - hours * 3600 * 1000);
  const today = localDateKey(new Date(now), tz);
  const day = (n: number) => addDays(today, n);
  /** Noon that day: the date itself is what the app shows (dateKey). */
  const noon = (key: string) => Timestamp.fromDate(new Date(`${key}T12:00:00Z`));

  const media = (owner: string, name: string) => `pairs/${pairId}/media/${owner}/${name}.jpg`;
  const [sunset, hills, night, balloons] = await Promise.all(SCENES.map(picture));
  const photos = [
    {id: "demo-sunset", from: DEMO_PARTNER_UID, caption: "Wish you were here", scene: sunset, sentAt: at(0, 3)},
    {id: "demo-hills", from: uid, caption: "From my walk", scene: hills, sentAt: at(1, 2)},
    {id: "demo-night", from: DEMO_PARTNER_UID, caption: "Look at that moon", scene: night, sentAt: at(3, 5)},
    {id: "demo-balloons", from: uid, caption: "Next summer?", scene: balloons, sentAt: at(6, 1)},
  ];
  const chatPhoto = media(DEMO_PARTNER_UID, "demo-chat");
  const tripPhoto = media(uid, "demo-trip");
  const firstPhoto = media(uid, "demo-first");
  await Promise.all([
    ...photos.map(async (p) => {
      await savePicture(rawPath(pairId, p.id), p.scene);
      await ensureThumbnail(pairId, p.id);
    }),
    savePicture(chatPhoto, sunset),
    savePicture(tripPhoto, balloons),
    savePicture(firstPhoto, hills),
  ]);

  const member = {
    ageConfirmed18: true,
    timezone: tz,
    pairId,
    pendingMode: FieldValue.delete(),
    pendingLabel: FieldValue.delete(),
  };
  const latest = (p: (typeof photos)[number]) => ({
    itemId: p.id, type: "photo", thumbPath: thumbPath(pairId, p.id), caption: p.caption, secret: false, sentAt: p.sentAt,
  });
  const pair: PairDoc & Record<string, unknown> = {
    memberIds: [uid, DEMO_PARTNER_UID],
    mode: "couple",
    status: "active",
    pairedAt: at(60),
    timezone: tz,
    relationLabels: {[uid]: "partner", [DEMO_PARTNER_UID]: "partner"},
    nicknames: {},
    latestItemByUser: {[uid]: latest(photos[1]), [DEMO_PARTNER_UID]: latest(photos[0])},
    streak: {...initialStreak(today, true), count: STREAK_DAYS, best: STREAK_DAYS, lastBothActiveDate: day(-1)},
    plant: {...INITIAL_PLANT, stage: stageForStreak(STREAK_DAYS)},
    premium: {active: false, source: "subscription", ownerUid: null, expiresAt: null},
    ownedPacks: [],
    widgetTheme: {},
    stats: {itemsSent: photos.length, questionsAnswered: 0, tapsSent: 0, goodnightsBoth: 0},
    questionPack: "everyday",
    questionCursor: {},
    questionPlan: QUESTION_PLAN,
    lastTapByUser: {},
    anniversaryKey: day(-400),
    anniversary: noon(day(-400)),
    // Chats disappear after a day by default: these stay for the next reviewer.
    chatTtl: "never",
    chatTtlBy: uid,
    demoBuiltAt: Timestamp.fromMillis(now),
  };

  const docs: [string, Record<string, unknown>][] = [];
  for (const p of photos) {
    docs.push([`items/${p.id}`, {
      type: "photo", senderId: p.from, storagePath: rawPath(pairId, p.id), thumbPath: thumbPath(pairId, p.id),
      caption: p.caption, text: null, noteStyle: null, geo: null, saveToMemories: true,
      reactions: p.from === uid ? {[DEMO_PARTNER_UID]: "😍"} : {}, secret: false, revealedAt: null, createdAt: p.sentAt,
    }]);
  }
  const chat: [string, string, string | null][] = [
    [DEMO_PARTNER_UID, "Hey you! How’s your day going?", null],
    [uid, "Good! Just back from my walk.", null],
    [DEMO_PARTNER_UID, "The view from here", chatPhoto],
    [DEMO_PARTNER_UID, "Can’t wait for our trip!", null],
  ];
  chat.forEach(([senderId, text, mediaPath], i) => {
    docs.push([`messages/demo-message-${i}`, {
      senderId, type: mediaPath ? "photo" : "text", text, mediaPath, durationMs: 0, replyTo: null, reactions: {},
      deletedAt: null, viewLimit: 0, views: 0, ttl: "never", createdAt: at(0, chat.length - i),
    }]);
  });
  docs.push(
    ["countdowns/demo-trip", {
      title: "Weekend trip", emoji: "🏝️", category: "trip", date: noon(day(12)), dateKey: day(12), hasTime: false,
      repeatsYearly: false, remindDaysBefore: 1, showAsCountdown: true, done: false, note: "Pack the camera", place: "",
      isVirtual: false, ratings: {}, alarm: false, createdBy: uid, createdAt: at(5),
    }],
    ["countdowns/demo-dinner", {
      title: "Dinner date", emoji: "🍝", category: "date", date: noon(day(4)), dateKey: day(4), hasTime: false,
      repeatsYearly: false, remindDaysBefore: 1, showAsCountdown: true, done: false, note: "", place: "",
      isVirtual: false, ratings: {}, alarm: false, createdBy: uid, createdAt: at(4),
    }],
    ["timeline/demo-first", {
      title: "The day we met", emoji: "💞", note: "A long walk and two coffees.", photoPath: firstPhoto,
      date: noon(day(-400)), dateKey: day(-400), createdBy: uid, createdAt: at(20),
    }],
    ["timeline/demo-summer", {
      title: "Our first trip", emoji: "🎈", note: "We saw forty balloons in one morning.", photoPath: tripPhoto,
      date: noon(day(-150)), dateKey: day(-150), createdBy: uid, createdAt: at(19),
    }],
    ["todoLists/demo-list", {title: "Trip", emoji: "🧳", createdBy: uid, createdAt: at(5)}],
    ["todos/demo-train", {
      listId: "demo-list", text: "Book the train", assignee: null, due: null, dueKey: null,
      doneBy: DEMO_PARTNER_UID, doneAt: at(2), createdBy: uid, createdAt: at(5),
    }],
    ["todos/demo-pack", {
      listId: "demo-list", text: "Make a packing list", assignee: uid, due: noon(day(10)), dueKey: day(10),
      doneBy: null, doneAt: null, createdBy: uid, createdAt: at(5),
    }],
    ["wishes/demo-stars", {
      title: "Sleep under the stars", category: "experience", note: "", url: "", price: "", photoPath: null,
      ownerUid: null, createdBy: uid, doneAt: null, createdAt: at(8),
    }],
    ["capsules/demo-letter", {
      kind: "letter", authorId: DEMO_PARTNER_UID, forUid: uid, title: "For a slow day", surpriseType: null,
      createdAt: at(9), unlockAt: at(1), openedAt: null, notified: true,
    }],
    ["capsules/demo-letter/content/main", {
      text: "Hi you,\n\nI wrote this a week ago so it would open today. " +
        "Thank you for every small thing you do.\n\nMaya",
      photoPath: null, giftId: null,
    }],
  );
  const moods = [["😊", "Happy"], ["😌", "Calm"], ["🥰", "Loved"], ["😴", "Tired"], ["😊", "Happy"]];
  moods.forEach(([emoji, label], i) => {
    for (const who of [uid, DEMO_PARTNER_UID]) {
      docs.push([`moods/${who}_${day(-i)}`, {uid: who, date: day(-i), emoji, label, updatedAt: at(i, 1)}]);
    }
  });

  const userRef = db.doc(`users/${uid}`);
  const builtBefore = await db.runTransaction(async (tx) => {
    const user = await tx.get(userRef);
    const oldId = user.get("pairId") as string | null | undefined;
    // Tried again after an earlier try went in and only its answer got lost:
    // this pair is the one, so its pictures have to stay.
    if (oldId === pairId) return null;
    const old = oldId ? await tx.get(db.doc(`pairs/${oldId}`)) : undefined;
    // Two phones opened the demo at once and the other one's is in: use it.
    const builtAt = old?.get("demoBuiltAt") as Timestamp | undefined;
    if (oldId && old?.get("status") === "active" && builtAt && builtAt.toMillis() > now - 120_000) return oldId;
    // Someone real the reviewer connected with instead: let them go too.
    const others = ((old?.get("memberIds") as string[] | undefined) ?? [])
      .filter((m) => m !== uid && m !== DEMO_PARTNER_UID);
    const otherUsers = await Promise.all(others.map((m) => tx.get(db.doc(`users/${m}`))));

    if (old?.exists && old.get("status") !== "unpaired") {
      tx.update(old.ref, {
        status: "unpaired",
        unpairedAt: FieldValue.serverTimestamp(),
        unpairedBy: uid,
        deleteAfter: Timestamp.fromMillis(now + UNPAIR_GRACE_MS),
      });
    }
    for (const u of otherUsers) if (u.get("pairId") === oldId) tx.update(u.ref, {pairId: null});
    tx.create(pairRef, pair);
    for (const [path, data] of docs) tx.create(pairRef.firestore.doc(`${pairRef.path}/${path}`), data);
    // Only what the app itself may write to a profile: the rules check the
    // whole document on the reviewer's next edit.
    tx.set(userRef, {
      displayName: "Alex",
      photoUrl: null,
      notificationPrefs: {},
      locale: "en",
      createdAt: at(61),
      mood: {emoji: "😊", label: "Happy", updatedAt: at(0, 2)},
      ...member,
    }, {merge: true});
    tx.set(db.doc(`users/${DEMO_PARTNER_UID}`), {
      displayName: "Maya",
      photoUrl: null,
      notificationPrefs: {},
      locale: "en",
      createdAt: at(61),
      mood: {emoji: "🥰", label: "Loved", updatedAt: at(0, 1)},
      status: {text: "Counting the days", updatedAt: at(0, 1)},
      ...member,
    }, {merge: true});
    return null;
  });
  if (builtBefore) {
    await bucket().deleteFiles({prefix: `pairs/${pairId}/`});
    return builtBefore;
  }
  logger.info("demo built", {pairId});
  return pairId;
}

/**
 * Today's question with the partner's answer in: the reviewer's own answer
 * then reveals both.
 */
async function partnerAnswers(pairId: string): Promise<void> {
  const pairRef = db.doc(`pairs/${pairId}`);
  await assignQuestionForPair(pairRef, {force: true, silent: true});
  await db.runTransaction(async (tx) => {
    const pair = (await tx.get(pairRef)).data() as PairDoc | undefined;
    if (!pair) return;
    const qRef = pairRef.collection("dailyQuestions").doc(localDateKey(new Date(), pair.timezone));
    const q = await tx.get(qRef);
    const answeredBy = (q.get("answeredBy") as string[] | undefined) ?? [];
    // Answered by the reviewer first (a new day): revealed by them, not here.
    if (!q.exists || answeredBy.length > 0) return;
    tx.set(qRef.collection("private").doc(DEMO_PARTNER_UID), {
      answer: "A quiet morning together, with nowhere to be.",
      answeredAt: FieldValue.serverTimestamp(),
    });
    tx.update(qRef, {answeredBy: [DEMO_PARTNER_UID], lastAnswerAt: FieldValue.serverTimestamp()});
  });
}

async function savePicture(path: string, jpeg: Buffer): Promise<void> {
  await bucket().file(path).save(jpeg, {
    resumable: false,
    contentType: "image/jpeg",
    // Already clean (see makeThumbnail), and with a link the app can open.
    metadata: {metadata: {closerSanitized: "true", firebaseStorageDownloadTokens: randomUUID()}},
  });
}

const picture = (svg: string): Promise<Buffer> => sharp(Buffer.from(svg)).jpeg({quality: 88, mozjpeg: true}).toBuffer();

const scene = (defs: string, body: string) =>
  `<svg xmlns="http://www.w3.org/2000/svg" width="1080" height="1080" viewBox="0 0 1080 1080">` +
  `<defs>${defs}</defs>${body}</svg>`;

const sky = (...stops: string[]) => `<linearGradient id="sky" x1="0" y1="0" x2="0" y2="1">${
  stops.map((c, i) => `<stop offset="${i / (stops.length - 1)}" stop-color="${c}"/>`).join("")}</linearGradient>`;

const balloon = (x: number, y: number, r: number, a: string, b: string) =>
  `<g transform="translate(${x} ${y}) scale(${r / 100})">` +
  `<path d="M0-100C62-100 100-58 100-6 100 48 44 92 24 128H-24C-44 92-100 48-100-6-100-58-62-100 0-100Z" fill="${a}"/>` +
  `<path d="M0-100C30-100 46-58 46-6 46 48 22 92 12 128H-12C-22 92-46 48-46-6-46-58-30-100 0-100Z" fill="${b}"/>` +
  `<path d="M-20 128L-16 160M20 128L16 160" stroke="#5B4636" stroke-width="4"/>` +
  `<rect x="-20" y="158" width="40" height="30" rx="6" fill="#8A5A3C"/></g>`;

/** Four drawn pictures: sunset at sea, morning hills, a moonlit night, balloons. */
const SCENES = [
  scene(
    sky("#5B3A8E", "#E0607E", "#FFB36B", "#FFE0A3"),
    "<rect width=\"1080\" height=\"1080\" fill=\"url(#sky)\"/><circle cx=\"540\" cy=\"610\" r=\"120\" fill=\"#FFF1C9\"/>" +
    "<rect y=\"640\" width=\"1080\" height=\"440\" fill=\"#3C4B8A\"/>" +
    "<g fill=\"#FFD79A\" opacity=\"0.75\"><rect x=\"430\" y=\"668\" width=\"220\" height=\"12\" rx=\"6\"/>" +
    "<rect x=\"460\" y=\"712\" width=\"160\" height=\"12\" rx=\"6\"/><rect x=\"410\" y=\"764\" width=\"260\" height=\"12\" rx=\"6\"/>" +
    "<rect x=\"480\" y=\"824\" width=\"120\" height=\"12\" rx=\"6\"/></g>" +
    "<path d=\"M0 1080V950C180 900 330 930 520 980S900 1010 1080 930V1080Z\" fill=\"#232B57\"/>",
  ),
  scene(
    sky("#9ED8F2", "#D8F1F5", "#FFF4DC"),
    "<rect width=\"1080\" height=\"1080\" fill=\"url(#sky)\"/><circle cx=\"800\" cy=\"260\" r=\"90\" fill=\"#FFE58A\"/>" +
    "<path d=\"M0 620C160 480 300 470 460 600S820 720 1080 520V1080H0Z\" fill=\"#A9D6A0\"/>" +
    "<path d=\"M0 760C220 640 420 680 600 780S920 860 1080 740V1080H0Z\" fill=\"#6FB67A\"/>" +
    "<path d=\"M0 920C260 820 520 860 720 930S980 980 1080 940V1080H0Z\" fill=\"#3F8A5C\"/>" +
    "<g fill=\"#FFFFFF\" opacity=\"0.9\"><ellipse cx=\"260\" cy=\"240\" rx=\"120\" ry=\"36\"/>" +
    "<ellipse cx=\"330\" cy=\"212\" rx=\"80\" ry=\"40\"/><ellipse cx=\"560\" cy=\"350\" rx=\"90\" ry=\"26\"/></g>",
  ),
  scene(
    sky("#0F1440", "#2A2C74", "#5C4FA3"),
    "<rect width=\"1080\" height=\"1080\" fill=\"url(#sky)\"/><circle cx=\"700\" cy=\"330\" r=\"130\" fill=\"#FDF3CF\"/>" +
    "<circle cx=\"752\" cy=\"296\" r=\"112\" fill=\"#2A2C74\" opacity=\"0.35\"/><g fill=\"#FFFFFF\">" +
    [[120, 160], [260, 320], [380, 120], [480, 260], [910, 140], [980, 420], [180, 480], [560, 480], [860, 560], [340, 560]]
      .map(([x, y], i) => `<circle cx="${x}" cy="${y}" r="${4 + (i % 3) * 2}"/>`).join("") +
    "</g><path d=\"M0 1080V800L220 600 400 780 560 660 760 840 900 720 1080 860V1080Z\" fill=\"#171A47\"/>",
  ),
  scene(
    sky("#7EC4F0", "#CFEBFA", "#FFE9D2"),
    "<rect width=\"1080\" height=\"1080\" fill=\"url(#sky)\"/>" +
    "<path d=\"M0 1080V900C240 820 420 860 640 910S960 930 1080 880V1080Z\" fill=\"#C79A6B\"/>" +
    balloon(360, 380, 190, "#E8506E", "#FFC2CD") + balloon(760, 260, 120, "#6C5CE0", "#C9C2FF") +
    balloon(800, 640, 90, "#F29B38", "#FFE0AE"),
  ),
];
