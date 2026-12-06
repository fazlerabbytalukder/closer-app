#!/usr/bin/env bash
# Runs the Firestore and Storage security rules tests (rules-tests/) against the
# Firestore emulator. Needs Java 21+; Android Studio's own Java is used if
# there's none on the PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

java_major() { java -version 2>&1 | sed -n 's/.*version "\([0-9]*\).*/\1/p' | head -1; }
if [ "$(java_major 2>/dev/null || echo 0)" -lt 21 ] 2>/dev/null || ! command -v java >/dev/null; then
  studio_java="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
  if [ -d "$studio_java" ]; then export JAVA_HOME="$studio_java" PATH="$studio_java/bin:$PATH"; fi
fi

[ -d rules-tests/node_modules ] || npm --prefix rules-tests install
npx -y firebase-tools@latest emulators:exec --only firestore,storage --project demo-duosy-rules \
  "npm --prefix rules-tests test"
