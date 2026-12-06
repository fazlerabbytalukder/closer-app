#!/usr/bin/env bash
# Checks that the live Firebase project matches this repo (rules, which
# functions are deployed, and whether function code changed since the last
# deploy). Needs a Firebase CLI login (firebase login).
set -euo pipefail
cd "$(dirname "$0")/.."
# Any CLI call refreshes the saved login token first.
npx -y firebase-tools@latest projects:list >/dev/null
node tool/check_live.mjs
