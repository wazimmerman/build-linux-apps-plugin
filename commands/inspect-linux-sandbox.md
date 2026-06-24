# /inspect-linux-sandbox

Inspect Linux sandbox and permission behavior for Flatpak, portals, AppImage assumptions, and desktop capabilities.

## Arguments

- `app_id`: Flatpak app ID or desktop app ID (optional)
- `manifest`: Flatpak manifest path (optional)
- `capability`: `files`, `network`, `notifications`, `secrets`, `camera`, `screen`, `gpu`, `audio`, `dbus`, or `all` (optional, default: `all`)
- `mode`: `inspect` or `repair-plan` (optional, default: `inspect`)

## Workflow

1. Inspect Flatpak manifest and installed permissions when available.
2. Map requested capabilities to portals first, then sockets, devices, filesystem grants, DBus names, and environment overrides only when portals are insufficient.
3. Check portal logs with `journalctl --user` when relevant and record the active session/backend.
4. Classify the issue as missing permission, overbroad permission, portal API mismatch, backend limitation, compositor limitation, or non-sandbox packaging assumption.
5. Warn on broad session/system bus access, host/home filesystem access, and direct device access unless the app has a documented need.
6. Recommend the narrowest permission or code-path fix.

## Guardrails

- Prefer portals before host filesystem, session bus, or device access.
- Explain every requested permission in user-facing language.
- For Wayland-capable Flatpaks, prefer `--socket=wayland` and `--socket=fallback-x11`.
