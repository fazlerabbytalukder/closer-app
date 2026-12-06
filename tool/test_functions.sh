#!/usr/bin/env bash
# Runs the Cloud Functions tests (functions/test/) against the emulators
# (auth, firestore, functions, storage). Needs Java 21+; Android Studio's own Java is
# used if the one on the PATH is older.
set -euo pipefail
cd "$(dirname "$0")/.."

java_major() { java -version 2>&1 | sed -n 's/.*version "\([0-9]*\).*/\1/p' | head -1; }
if ! command -v java >/dev/null || [ "$(java_major || echo 0)" -lt 21 ]; then
  studio_java="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
  if [ -d "$studio_java" ]; then export JAVA_HOME="$studio_java" PATH="$studio_java/bin:$PATH"; fi
fi

# The call functions need the Agora secrets; the emulator reads them from
# functions/.secret.local. Use stand-ins if there isn't one (tokens are
# never checked by Agora here).
secret=functions/.secret.local
made_secret=0
if [ ! -f "$secret" ]; then
  printf 'AGORA_APP_ID=00000000000000000000000000000000\nAGORA_APP_CERTIFICATE=00000000000000000000000000000000\n' > "$secret"
  made_secret=1
fi
trap '[ "$made_secret" = 1 ] && rm -f "$secret"' EXIT

npm --prefix functions run build
npx -y firebase-tools@latest emulators:exec --only auth,firestore,functions,storage --project demo-duosy-fns \
  "node --test functions/test/*.test.mjs"
