#!/usr/bin/env bash
set -euo pipefail

builddir="${BUILD_DIR:-builddir}"
binary="${APP_BINARY:-}"
process="${APP_PROCESS:-${binary##*/}}"
mode="${1:-run}"

[[ -n "$binary" ]] || { echo "Set APP_BINARY to the built executable path." >&2; exit 2; }

pkill -x "$process" 2>/dev/null || true
meson setup "$builddir" --reconfigure
meson compile -C "$builddir"

case "$mode" in
  --debug) exec gdb --args "$binary" ;;
  --logs) "$binary" & pid=$!; journalctl --user -f _PID="$pid" ;;
  --verify) "$binary" & sleep 1; pgrep -x "$process" >/dev/null ;;
  run|*) exec "$binary" ;;
esac
