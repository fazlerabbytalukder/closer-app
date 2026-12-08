// Cloud Storage security rules (../storage.rules), against the emulators.
// Run from the repo root: tool/test_rules.sh
import {readFileSync} from "node:fs";
import {after, before, test} from "node:test";
import {assertFails, assertSucceeds, initializeTestEnvironment} from "@firebase/rules-unit-testing";
import {doc, setDoc} from "firebase/firestore";
import {getBytes, listAll, ref, uploadBytes} from "firebase/storage";

const PAIR = "sp1";
let env;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: "demo-duosy-rules",
    firestore: {rules: readFileSync(new URL("../firestore.rules", import.meta.url), "utf8")},
    storage: {rules: readFileSync(new URL("../storage.rules", import.meta.url), "utf8")},
  });
  await env.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), `pairs/${PAIR}`), {memberIds: ["alice", "bob"], status: "active"});
  });
  // Alice's sealed letter photo.
  await uploadBytes(ref(env.authenticatedContext("alice").storage(), `pairs/${PAIR}/media/alice/letter12345.jpg`),
    new Uint8Array([1, 2, 3]), {contentType: "image/jpeg"});
});

after(() => env?.cleanup());

test("a member opens a pair file by its name", async () => {
  await assertSucceeds(getBytes(ref(env.authenticatedContext("bob").storage(), `pairs/${PAIR}/media/alice/letter12345.jpg`)));
});

test("nobody can list a folder (it would show sealed photos early)", async () => {
  await assertFails(listAll(ref(env.authenticatedContext("bob").storage(), `pairs/${PAIR}/media/alice`)));
  await assertFails(listAll(ref(env.authenticatedContext("alice").storage(), `pairs/${PAIR}/media/alice`)));
});

test("someone outside the pair can't open it", async () => {
  await assertFails(getBytes(ref(env.authenticatedContext("eve").storage(), `pairs/${PAIR}/media/alice/letter12345.jpg`)));
});

test("only a profile photo goes in a user's folder", async () => {
  const img = {contentType: "image/jpeg"};
  const bytes = new Uint8Array([1, 2, 3]);
  await assertSucceeds(uploadBytes(ref(env.authenticatedContext("eve").storage(), "users/eve/avatar.jpg"), bytes, img));
  await assertFails(uploadBytes(ref(env.authenticatedContext("eve").storage(), "users/eve/free-hosting.jpg"), bytes, img));
  await assertFails(uploadBytes(ref(env.authenticatedContext("eve").storage(), "users/alice/avatar.jpg"), bytes, img));
  await assertSucceeds(getBytes(ref(env.authenticatedContext("bob").storage(), "users/eve/avatar.jpg")));
});
