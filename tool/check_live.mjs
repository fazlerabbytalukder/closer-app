// Checks that what runs in Firebase is what's in this repo:
//   * Firestore and Storage rules are the same as firestore.rules / storage.rules
//   * the deployed functions are exactly the ones functions/src/index.ts exports
//   * every function is ACTIVE
//   * each function runs the code in functions/src: its own file and all that
//     file imports (Firebase keeps the source of every function's deploy, so
//     one left out of a partial deploy shows up here)
// Uses the Firebase CLI's login. Run from the repo root: tool/check_live.sh
import {existsSync, readFileSync} from "node:fs";
import {homedir} from "node:os";
import {posix} from "node:path";
import {inflateRawSync} from "node:zlib";

const project = JSON.parse(readFileSync(".firebaserc", "utf8")).projects.default;
const token = JSON.parse(readFileSync(`${homedir()}/.config/configstore/firebase-tools.json`, "utf8")).tokens
  .access_token;

async function get(url) {
  const res = await fetch(url, {headers: {Authorization: `Bearer ${token}`}});
  if (!res.ok) throw new Error(`${res.status} ${url}\n${(await res.text()).slice(0, 300)}`);
  return res.json();
}

const problems = [];
const ok = (msg) => console.log(`  ✔ ${msg}`);
const bad = (msg) => {
  problems.push(msg);
  console.log(`  ✖ ${msg}`);
};

// Rules.
console.log("Rules");
const rulesApi = `https://firebaserules.googleapis.com/v1/projects/${project}`;
const {releases = []} = await get(`${rulesApi}/releases`);
for (const [prefix, file] of [["cloud.firestore", "firestore.rules"], ["firebase.storage", "storage.rules"]]) {
  const release = releases.find((r) => r.name.split("/releases/")[1].startsWith(prefix));
  if (!release) {
    bad(`${file}: nothing deployed`);
    continue;
  }
  const ruleset = await get(`https://firebaserules.googleapis.com/v1/${release.rulesetName}`);
  const live = ruleset.source.files[0].content.replace(/\r\n/g, "\n");
  const local = readFileSync(file, "utf8").replace(/\r\n/g, "\n");
  if (live === local) ok(`${file} is live (deployed ${release.updateTime.slice(0, 16)})`);
  else bad(`${file} differs from what's live: firebase deploy --only ${prefix === "cloud.firestore" ? "firestore:rules" : "storage"}`);
}

// Functions.
console.log("Functions");
const exported = new Set(
  [...readFileSync("functions/src/index.ts", "utf8").matchAll(/export\s*\{([^}]+)\}/g)]
    .flatMap((m) => m[1].split(","))
    .map((s) => s.trim())
    .filter(Boolean),
);
const {functions = []} = await get(
  `https://cloudfunctions.googleapis.com/v2/projects/${project}/locations/-/functions?pageSize=500`,
);
const live = new Map(functions.map((f) => [f.name.split("/").pop(), f]));
const missing = [...exported].filter((n) => !live.has(n));
const extra = [...live.keys()].filter((n) => !exported.has(n));
if (missing.length) bad(`exported but not deployed: ${missing.join(", ")}`);
if (extra.length) bad(`deployed but no longer in the code: ${extra.join(", ")}`);
if (!missing.length && !extra.length) ok(`all ${exported.size} functions deployed, none extra`);
const down = functions.filter((f) => f.state !== "ACTIVE").map((f) => `${f.name.split("/").pop()} (${f.state})`);
if (down.length) bad(`not active: ${down.join(", ")}`);
else ok("every function is ACTIVE");

/** The text files under src/ of a function's source zip, by path ("chat.ts"). */
function sourcesIn(zip) {
  // The list of files is at the end of a zip; its own end record comes last.
  let end = zip.length - 22;
  while (end >= 0 && zip.readUInt32LE(end) !== 0x06054b50) end--;
  if (end < 0) throw new Error("the deployed source isn't a zip");
  const out = new Map();
  let at = zip.readUInt32LE(end + 16);
  for (let i = zip.readUInt16LE(end + 10); i > 0; i--) {
    const method = zip.readUInt16LE(at + 10);
    const size = zip.readUInt32LE(at + 20);
    const nameLength = zip.readUInt16LE(at + 28);
    const name = zip.toString("utf8", at + 46, at + 46 + nameLength).replace(/\\/g, "/");
    const local = zip.readUInt32LE(at + 42);
    if (name.startsWith("src/") && !name.endsWith("/")) {
      const start = local + 30 + zip.readUInt16LE(local + 26) + zip.readUInt16LE(local + 28);
      const data = zip.subarray(start, start + size);
      out.set(name.slice(4), sameLines((method === 8 ? inflateRawSync(data) : data).toString("utf8")));
    }
    at += 46 + nameLength + zip.readUInt16LE(at + 30) + zip.readUInt16LE(at + 32);
  }
  return out;
}

/** Without the CRs that a checkout on Windows adds. */
function sameLines(text) {
  return text.replace(/\r\n/g, "\n");
}

const localSource = (file) => sameLines(readFileSync(`functions/src/${file}`, "utf8"));

/** [file] and every file it imports, directly or not. */
function withImports(file, seen = new Set()) {
  if (seen.has(file)) return seen;
  seen.add(file);
  if (!file.endsWith(".ts")) return seen; // Data (question packs).
  for (const [, path] of localSource(file).matchAll(/(?:from|import)\s*\(?\s*"(\.[^"]+)"/g)) {
    const target = posix.join(posix.dirname(file), path);
    const found = [target, `${target}.ts`, `${target}/index.ts`].find((p) => /\.\w+$/.test(p) && existsSync(`functions/src/${p}`));
    if (!found) throw new Error(`${file} imports ${path}, which isn't in functions/src`);
    withImports(found, seen);
  }
  return seen;
}

// The code that runs. A deploy can be of some functions only, so each one is
// compared with what was uploaded for it, not with the newest upload.
const fileOf = new Map(
  [...localSource("index.ts").matchAll(/export\s*\{([^}]+)\}\s*from\s*"\.\/([^"]+)"/g)].flatMap(([, names, file]) =>
    names.split(",").map((n) => [n.trim(), `${file}.ts`]).filter(([n]) => n)),
);
const uploads = new Map(); // One zip is stored once per function: its MD5 → its sources.
const outdated = new Map(); // "chat.ts" → the functions running another version of it.
await Promise.all([...live].filter(([name]) => exported.has(name)).map(async ([name, f]) => {
  const src = f.buildConfig?.source?.storageSource;
  if (!src) return bad(`${name}: can't find its deployed source to compare`);
  const url =
    `https://storage.googleapis.com/storage/v1/b/${src.bucket}/o/${encodeURIComponent(src.object)}` +
    (src.generation ? `?generation=${src.generation}` : "?");
  const {md5Hash} = await get(url);
  if (!uploads.has(md5Hash)) {
    uploads.set(md5Hash, (async () => {
      const res = await fetch(`${url}&alt=media`, {headers: {Authorization: `Bearer ${token}`}});
      if (!res.ok) throw new Error(`${res.status} downloading the source of ${name}`);
      return sourcesIn(Buffer.from(await res.arrayBuffer()));
    })());
  }
  const deployed = await uploads.get(md5Hash);
  const differ = [...withImports(fileOf.get(name))].filter((file) => deployed.get(file) !== localSource(file)).sort();
  if (differ.length) {
    const files = differ.join(", ");
    outdated.set(files, [...(outdated.get(files) ?? []), name].sort());
  }
}));
for (const [files, names] of outdated) {
  bad(`not the code in functions/src (${files}): ${names.join(", ")}\n` +
    `    deploy with: firebase deploy --only ${names.map((n) => `functions:${n}`).join(",")}`);
}
if (!outdated.size) ok(`every function runs the code in functions/src (${uploads.size} upload${uploads.size === 1 ? "" : "s"} compared)`);

console.log(problems.length ? `\n${problems.length} problem(s).` : "\nEverything live matches the repo.");
process.exit(problems.length ? 1 : 0);
