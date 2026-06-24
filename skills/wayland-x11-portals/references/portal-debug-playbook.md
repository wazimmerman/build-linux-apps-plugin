# Portal Debug Playbook

Portals are the preferred route for sandbox-compatible desktop capabilities. They also reduce backend-specific code for files, URIs, notifications, screenshots, screencasts, documents, printing, secrets, and background behavior.

## First Checks

- Confirm the app is sandboxed: inspect Flatpak manifest and `flatpak info --show-permissions`.
- Confirm the session: `XDG_SESSION_TYPE`, `XDG_CURRENT_DESKTOP`, `WAYLAND_DISPLAY`, and `DISPLAY`.
- Confirm portal services: inspect user logs for `xdg-desktop-portal` and the active backend.
- Confirm the toolkit path: GTK and Qt can use portals transparently for several features, but custom shells may need direct portal API calls.

## Permission Review

- Prefer a portal before `--filesystem=home`, `--filesystem=host`, broad DBus access, or direct device access.
- For Wayland-capable Flatpaks, prefer `--socket=wayland` and `--socket=fallback-x11`.
- Avoid `--socket=session-bus` and `--socket=system-bus` except for development tools with an explicit reason.
- Explain every `--talk-name`, `--own-name`, `--filesystem`, `--device`, `--socket`, `--share`, and `--env` entry in user-facing terms.

## Capability Mapping

- Files: file chooser, document portal, or narrow XDG directory access.
- URI opening: portal or toolkit URI launcher.
- Notifications: portal/toolkit notification support.
- Screenshots and screencasts: portal; do not assume direct framebuffer access under Wayland.
- Secrets: Secret Service/libsecret or portal-aware toolkit support.
- Printing: toolkit print portal where available.
- Network: `--share=network` only when the app actually uses network access.
- GPU: `--device=dri` for hardware rendering when needed.
- Audio: `--socket=pulseaudio` only for playback/capture use cases.

## Useful Commands

```bash
flatpak info --show-permissions APP_ID
flatpak run --log-session-bus APP_ID
flatpak run --log-system-bus APP_ID
journalctl --user -b | rg 'xdg-desktop-portal|portal'
GDK_DEBUG=portals GDK_BACKEND=wayland APP_COMMAND
QT_DEBUG_PLUGINS=1 QT_QPA_PLATFORM=wayland APP_COMMAND
```
