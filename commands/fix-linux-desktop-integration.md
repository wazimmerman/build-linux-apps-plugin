# /fix-linux-desktop-integration

Inspect and repair Linux desktop integration problems involving metadata, launchers, icons, MIME handlers, protocol handlers, DBus, XDG paths, Wayland, X11, XWayland, compositors, or portals.

## Arguments

- `app_id`: reverse-DNS app ID or desktop file ID (optional)
- `desktop_file`: path to `.desktop` file (optional)
- `metainfo`: path to AppStream metainfo file (optional)
- `mode`: `inspect` or `repair-plan` (optional, default: `inspect`)

## Workflow

1. Locate desktop file, AppStream metainfo, icons, MIME XML, protocol handlers, DBus service files, and install rules.
2. Validate IDs and installed paths.
3. Run `desktop-file-validate` and `appstreamcli validate` when available.
4. Check GNOME, KDE, wlroots compositor, native Wayland, X11, and XWayland assumptions when shell integration or backend-sensitive behavior is involved.
5. Classify failures as metadata, icon lookup, launch command, MIME/protocol registration, DBus activation, desktop environment, compositor/backend, Wayland/X11/XWayland, or portal behavior.
6. Provide the minimum repair sequence.

## Guardrails

- Do not invent an app ID if the project already has one.
- Keep Flatpak IDs, desktop IDs, DBus names, and icon names aligned unless the project has a documented reason not to.
- Do not rely on tray icons, window placement, global shortcuts, or screen capture working identically across GNOME, KDE, wlroots, X11, and XWayland.
