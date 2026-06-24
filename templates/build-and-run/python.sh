#!/usr/bin/env bash
set -euo pipefail

entry="${PYTHON_ENTRY:-}"
process="${APP_PROCESS:-python}"
mode="${1:-run}"

[[ -n "$entry" ]] || { echo "Set PYTHON_ENTRY to a module name or script path." >&2; exit 2; }

pkill -x "$process" 2>/dev/null || true

if [[ -f "$entry" ]]; then
  cmd=(python3 "$entry")
else
  cmd=(python3 -m "$entry")
fi

case "$mode" in
  --debug) exec python3 -m pdb "${cmd[@]:1}" ;;
  --logs) G_MESSAGES_DEBUG="${G_MESSAGES_DEBUG:-all}" "${cmd[@]}" ;;
  --verify) "${cmd[@]}" & sleep 1; pgrep -f "$entry" >/dev/null ;;
  run|*) exec "${cmd[@]}" ;;
esac
