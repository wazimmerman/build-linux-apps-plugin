#!/usr/bin/env bash
set -euo pipefail

package="${CARGO_PACKAGE:-}"
binary="${CARGO_BIN:-}"
process="${APP_PROCESS:-${binary:-$package}}"
mode="${1:-run}"

pkill -x "$process" 2>/dev/null || true
cargo build

run_cmd=(cargo run)
[[ -z "$package" ]] || run_cmd+=(--package "$package")
[[ -z "$binary" ]] || run_cmd+=(--bin "$binary")

case "$mode" in
  --debug) exec rust-gdb target/debug/"${binary:-$package}" ;;
  --logs) "${run_cmd[@]}" 2>&1 ;;
  --verify) "${run_cmd[@]}" & sleep 1; pgrep -x "$process" >/dev/null ;;
  run|*) exec "${run_cmd[@]}" ;;
esac
