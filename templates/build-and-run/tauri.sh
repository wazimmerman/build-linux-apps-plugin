#!/usr/bin/env bash
set -euo pipefail

runner="${TAURI_RUNNER:-cargo tauri dev}"
process="${APP_PROCESS:-}"
mode="${1:-run}"

[[ -z "$process" ]] || pkill -x "$process" 2>/dev/null || true

case "$mode" in
  --debug) echo "Start backend debugging separately, then run: $runner" >&2; exec $runner ;;
  --logs) RUST_LOG="${RUST_LOG:-debug}" exec $runner ;;
  --verify) $runner & sleep 3; [[ -z "$process" ]] || pgrep -x "$process" >/dev/null ;;
  run|*) exec $runner ;;
esac
