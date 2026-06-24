#!/usr/bin/env bash
set -euo pipefail

script="${NPM_SCRIPT:-start}"
manager="${NODE_MANAGER:-npm}"
process="${APP_PROCESS:-electron}"
mode="${1:-run}"

pkill -x "$process" 2>/dev/null || true

case "$mode" in
  --debug) exec "$manager" run "$script" -- --inspect ;;
  --logs) ELECTRON_ENABLE_LOGGING=1 exec "$manager" run "$script" ;;
  --verify) "$manager" run "$script" & sleep 3; pgrep -x "$process" >/dev/null ;;
  run|*) exec "$manager" run "$script" ;;
esac
