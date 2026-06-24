#!/usr/bin/env bash
set -euo pipefail

desktop_file="${1:-}"
metainfo_file="${2:-}"
flatpak_manifest="${3:-}"

have_tool() {
  command -v "$1" >/dev/null 2>&1
}

report_tool() {
  local tool="$1"
  local purpose="$2"

  if have_tool "$tool"; then
    printf 'found:   %-22s %s\n' "$tool" "$purpose"
  else
    printf 'missing: %-22s %s\n' "$tool" "$purpose"
  fi
}

validate_desktop_file() {
  local file="$1"

  if [[ ! -f "$file" ]]; then
    echo "desktop file not found: $file" >&2
    return 1
  fi

  if have_tool desktop-file-validate; then
    desktop-file-validate "$file"
  else
    echo "desktop-file-validate is not installed; install desktop-file-utils." >&2
  fi
}

validate_metainfo_file() {
  local file="$1"

  if [[ ! -f "$file" ]]; then
    echo "metainfo file not found: $file" >&2
    return 1
  fi

  if have_tool appstreamcli; then
    appstreamcli validate "$file"
  else
    echo "appstreamcli is not installed; install appstream." >&2
  fi
}

validate_flatpak_manifest_shape() {
  local file="$1"

  if [[ ! -f "$file" ]]; then
    echo "Flatpak manifest not found: $file" >&2
    return 1
  fi

  if grep -Eq '^[[:space:]]*app-id:' "$file"; then
    echo "Flatpak manifest uses deprecated/nonstandard app-id key; use the official id key." >&2
    return 1
  fi

  if ! grep -Eq '^[[:space:]]*id:' "$file"; then
    echo "Flatpak manifest does not declare an id key." >&2
    return 1
  fi

  if grep -Eq -- '--socket=wayland' "$file" && ! grep -Eq -- '--socket=fallback-x11' "$file"; then
    echo "Flatpak manifest has Wayland access without fallback-x11; verify X11 fallback is intentionally unsupported." >&2
  fi
}

echo "Optional validator availability:"
report_tool desktop-file-validate "desktop entry validation"
report_tool appstreamcli "AppStream metainfo validation"
report_tool flatpak-builder "Flatpak build/install validation"
report_tool lintian "Debian package lint"
report_tool rpmlint "RPM package lint"
report_tool mock "clean RPM builds"
report_tool namcap "Arch package lint"
report_tool makepkg "Arch package builds"
report_tool appimagetool "AppImage creation"
report_tool linuxdeploy "AppDir/AppImage assembly"

if [[ -n "$desktop_file" ]]; then
  validate_desktop_file "$desktop_file"
fi

if [[ -n "$metainfo_file" ]]; then
  validate_metainfo_file "$metainfo_file"
fi

if [[ -n "$flatpak_manifest" ]]; then
  validate_flatpak_manifest_shape "$flatpak_manifest"
fi

cat <<'BACKENDS'

Backend smoke commands to adapt for the app under test:
- GTK Wayland: GDK_BACKEND=wayland ./APP
- GTK X11/XWayland: GDK_BACKEND=x11 ./APP
- GTK portals: GDK_DEBUG=portals GDK_BACKEND=wayland ./APP
- Qt Wayland: QT_QPA_PLATFORM=wayland ./APP
- Qt X11/XWayland: QT_QPA_PLATFORM=xcb ./APP
- Qt plugins: QT_DEBUG_PLUGINS=1 QT_QPA_PLATFORM=wayland ./APP

Use real sessions for portals, tray icons, global shortcuts, screen capture, drag/drop, input methods, and window placement.
BACKENDS
