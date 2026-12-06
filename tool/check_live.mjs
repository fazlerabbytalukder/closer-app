// Checks that what runs in Firebase is what's in this repo:
//   * Firestore and Storage rules are the same as firestore.rules / storage.rules
//   * the deployed functions are exactly the ones functions/src/index.ts exports
//   * every function is ACTIVE
//   * functions/src is exactly the code last deployed (Firebase keeps it)
// Uses the Firebase CLI's login. Run from the repo root: tool/check_live.sh
import {execSync} from "node:child_process";
import {existsSync, mkdtempSync, readdirSync, readFileSync, rmSync, writeFileSync} from "node:fs";
import {homedir, tmpdir} from "node:os";
import {join, relative, sep} from "node:path";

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

// The code that runs: Firebase keeps each deploy's source. The newest upload
// is the codebase as last deployed; compare its src/ with functions/src
// (line endings ignored: deploys from Windows add CRs).
const newest = functions.reduce((a, f) => (Date.parse(f.updateTime) > Date.parse(a.updateTime) ? f : a));
const src = newest.buildConfig?.source?.storageSource;
if (!src) {
  bad("can't find the deployed source to compare");
} else {
  const url =
    `https://storage.googleapis.com/storage/v1/b/${src.bucket}/o/${encodeURIComponent(src.object)}?alt=media` +
    (src.generation ? `&generation=${src.generation}` : "");
  const res = await fetch(url, {headers: {Authorization: `Bearer ${token}`}});
  if (!res.ok) throw new Error(`${res.status} downloading the deployed source`);
  const dir = mkdtempSync(join(tmpdir(), "duosy-live-"));
  writeFileSync(join(dir, "source.zip"), Buffer.from(await res.arrayBuffer()));
  // The whole archive: a "src/*" pattern leaves out src's subfolders with
  // some unzip builds (Windows), which then look missing.
  execSync("unzip -q source.zip", {cwd: dir});
  const files = (root) => {
    const out = [];
    const walk = (d) => {
      for (const e of readdirSync(d, {withFileTypes: true})) {
        const p = join(d, e.name);
        if (e.isDirectory()) walk(p);
        else out.push(relative(root, p).split(sep).join("/")); // same names on every OS
      }
    };
    walk(root);
    return out;
  };
  const read = (p) => readFileSync(p, "utf8").replace(/\r\n/g, "\n");
  const liveSrc = join(dir, "src");
  const all = new Set([...files(liveSrc), ...files("functions/src")]);
  const differ = [...all].filter((f) => {
    const a = join(liveSrc, f);
    const b = join("functions/src", f);
    return !existsSync(a) || !existsSync(b) || read(a) !== read(b);
  });
  rmSync(dir, {recursive: true, force: true});
  const when = newest.updateTime.slice(0, 16);
  if (differ.length) {
    bad(`functions/src differs from what was deployed on ${when}: ${differ.join(", ")}\n    deploy with: firebase deploy --only functions`);
  } else {
    ok(`functions/src is exactly what was deployed on ${when}`);
  }
}

console.log(problems.length ? `\n${problems.length} problem(s).` : "\nEverything live matches the repo.");
process.exit(problems.length ? 1 : 0);
