#!/usr/bin/env bash
# Deletes ALL Firebase data (macOS / Linux). Run: bash tool/wipe_firebase.sh
node "$(dirname "$0")/wipe_firebase.js" "$@"
