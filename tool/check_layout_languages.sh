#!/usr/bin/env bash
set -euo pipefail

# Runs the complete 15-language audit without a device or Android SDK.
# Optional argument: directory in which to cache the pinned font fixtures.
repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_dir"
font_dir="${1:-build/layout-fonts}"
python3 tool/fetch_layout_fonts.py "$font_dir"
font_dir="$(cd "$font_dir" && pwd)"
mkdir -p build/layout-audit

flutter test --no-pub test/filled_pages_test.dart \
  "--dart-define=CLOSER_LAYOUT_FONT_DIR=$font_dir" \
  --dart-define=CLOSER_LAYOUT_SCREENSHOTS=build/layout-audit \
  --file-reporter json:build/layout-audit/results.jsonl \
  --name 'nothing runs over|localized controls fit|localized streak summaries'
