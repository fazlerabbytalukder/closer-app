// Deletes ALL Firebase data: Firestore, Storage files and Auth users.
//
//   node tool/wipe_firebase.js
//
// (On Windows not as .\tool\wipe_firebase.js or .sh: those open in another
// program, not in the terminal.)
//
// Needs the Firebase CLI logged in (`firebase login`).
'use strict';

const {execSync} = require('child_process');
const fs = require('fs');
const path = require('path');

const PROJECT = 'duosy-f5bc2';
const BUCKET = 'duosy-f5bc2.firebasestorage.app';

// The Firebase CLI's own modules, so its login is reused: a global npm
// install, else the copy `npx firebase-tools` keeps (fetched if needed; the
// standalone `firebase` binary has no modules to reuse).
const npmSays = (args) => execSync(`npm ${args}`, {encoding: 'utf8'}).trim().split(/\r?\n/).pop();
function npxCopies() {
  // Asked, not assumed: it is ~/.npm on macOS and Linux, but not on Windows.
  const root = path.join(npmSays('config get cache'), '_npx');
  if (!fs.existsSync(root)) return [];
  return fs.readdirSync(root).map((d) => path.join(root, d, 'node_modules', 'firebase-tools'));
}
const hasLib = (d) => fs.existsSync(path.join(d, 'lib', 'requireAuth.js'));
const globalCopies = () => [
  process.env.APPDATA && path.join(process.env.APPDATA, 'npm', 'node_modules', 'firebase-tools'),
  path.join(npmSays('root -g'), 'firebase-tools'),
].filter(Boolean);
let ft = [...globalCopies(), ...npxCopies()].find(hasLib);
if (!ft) {
  console.log('Fetching the Firebase CLI with npx…');
  execSync('npx -y firebase-tools@latest --version', {stdio: 'inherit'});
  ft = npxCopies().find(hasLib);
}
if (!ft) {
  console.error('Firebase CLI not found. Install it with: npm install -g firebase-tools');
  process.exit(1);
}
// Run the CLI from that same copy (the global `firebase` may be broken).
const firebaseCli = `node "${path.join(ft, 'lib', 'bin', 'firebase.js')}"`;
const {requireAuth} = require(path.join(ft, 'lib/requireAuth'));
const {Client} = require(path.join(ft, 'lib/apiv2'));
const {configstore} = require(path.join(ft, 'lib/configstore'));

async function main() {
  await requireAuth({user: configstore.get('user'), tokens: configstore.get('tokens')});
  const gcs = new Client({urlPrefix: 'https://storage.googleapis.com', auth: true});
  const auth = new Client({urlPrefix: 'https://identitytoolkit.googleapis.com', auth: true});

  // Auth users
  let users = 0;
  for (;;) {
    const q = await auth.post(`/v1/projects/${PROJECT}/accounts:query`, {returnUserInfo: true, limit: '500'});
    const ids = (q.body.userInfo || []).map((u) => u.localId);
    if (!ids.length) break;
    await auth.post(`/v1/projects/${PROJECT}/accounts:batchDelete`, {localIds: ids, force: true});
    users += ids.length;
  }
  console.log(`Auth users deleted: ${users}`);

  // Storage files
  let files = 0;
  for (;;) {
    const res = await gcs.get(`/storage/v1/b/${BUCKET}/o`, {queryParams: {fields: 'items(name)'}});
    const names = (res.body.items || []).map((o) => o.name);
    if (!names.length) break;
    await Promise.all(names.map((n) => gcs.delete(`/storage/v1/b/${BUCKET}/o/${encodeURIComponent(n)}`).catch(() => {})));
    files += names.length;
  }
  console.log(`Storage files deleted: ${files}`);

  // Firestore
  execSync(`${firebaseCli} firestore:delete --all-collections --force --project ${PROJECT}`, {stdio: 'inherit'});
  console.log('Firestore cleared.\nDone: all Firebase data deleted.');
}

main().catch((e) => {
  console.error('Failed:', e.message);
  process.exit(1);
});
