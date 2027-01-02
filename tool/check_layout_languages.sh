#!/usr/bin/env bash
set -euo pipefail

# Use the emulator's own fallback fonts for scripts absent from bundled fonts.
# Example: bash tool/check_layout_languages.sh emulator-5554
device="${1:?Usage: bash tool/check_layout_languages.sh <adb-device-id>}"
if command -v adb >/dev/null 2>&1; then
  adb_bin=adb
else
  task_sdk="$(sed -n 's/^sdk.dir=//p' android/local.properties)"
  adb_bin="$task_sdk/platform-tools/adb"
fi
font_dir="$(mktemp -d "${TMPDIR:-/tmp}/duosy-layout-fonts.XXXXXX")"
trap 'rm -rf "$font_dir"' EXIT

for name in \
  NotoSansBengali-VF.ttf NotoSansDevanagari-VF.ttf \
  NotoSansThai-Regular.ttf NotoSansThai-Bold.ttf \
  NotoNaskhArabic-Regular.ttf NotoNaskhArabic-Bold.ttf \
  NotoSansCJK-Regular.ttc; do
  "$adb_bin" -s "$device" pull "/system/fonts/$name" "$font_dir/"
done

flutter test test/filled_pages_test.dart \
  "--dart-define=CLOSER_LAYOUT_FONT_DIR=$font_dir" \
  --dart-define=CLOSER_LAYOUT_SCREENSHOTS=build/layout-audit \
  --name 'nothing runs over|localized controls fit|localized streak summaries'
