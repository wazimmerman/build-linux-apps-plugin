---
name: wayland-x11-portals
description: Use when debugging or designing Linux desktop behavior that depends on Wayland, X11, XWayland, wlroots compositors, GNOME/KDE sessions, xdg-desktop-portal, global shortcuts, screen capture, clipboard, drag/drop, tray icons, input methods, window placement, decorations, GPU rendering, or fractional scaling.
---

# Wayland, X11, And Portals

Use this skill when a Linux desktop feature depends on the display backend, compositor, desktop environment, sandbox, or portal backend. Treat Wayland, X11, and XWayland as different runtime modes with different guarantees.

## Read First

- Identify toolkit or shell: GTK, Qt/KDE, Tauri, Electron, SDL, custom Wayland/X11, or another stack.
- Identify the current session: `XDG_SESSION_TYPE`, `WAYLAND_DISPLAY`, `DISPLAY`, desktop environment, compositor, and whether XWayland is involved.
- Identify package mode: system package, Flatpak, AppImage, local build, or bundled runtime.
- Locate Flatpak manifest, desktop file, AppStream metadata, DBus names, portal use, and any backend-forcing environment variables.

## Compatibility Target

- Prefer native Wayland for modern Linux desktop apps.
- Preserve X11 or XWayland fallback when the toolkit supports it or when target users still run X11 sessions.
- Test wlroots compositors such as Hyprland and Niri separately from GNOME and KDE when the feature touches global shortcuts, screen capture, layer/shell behavior, decorations, input, fractional scaling, or window placement.
- For Flatpak apps that support Wayland, use `--socket=wayland` plus `--socket=fallback-x11`; use `--socket=x11` only for apps that cannot run natively on Wayland.

## Backend-Sensitive Features

- Screen capture, screenshots, color picking, camera, microphone, printing, documents, file picking, notifications, and URI opening should use portals where practical.
- Global shortcuts are compositor- and portal-dependent; avoid assuming X11-style global grabs work under Wayland.
- Tray/status icons vary by desktop. Do not make tray presence the only access path for core app state.
- Window positioning and focus stealing are intentionally constrained under Wayland. Prefer user-driven placement and toolkit APIs.
- Client-side decorations are usually required for raw Wayland clients; toolkits normally handle this, and custom clients should consider libdecor.
- Clipboard, drag/drop, input methods, GPU rendering, fractional scaling, and high-DPI behavior must be tested on the target backend.

## Debug Commands

- GTK: use `GDK_BACKEND=wayland`, `GDK_BACKEND=x11`, `GDK_DEBUG=portals`, `GDK_DEBUG=clipboard,dnd`, `GTK_DEBUG=interactive`, and `GSK_RENDERER=gl|vulkan|cairo` when relevant.
- Qt: use `QT_QPA_PLATFORM=wayland`, `QT_QPA_PLATFORM=xcb`, `QT_DEBUG_PLUGINS=1`, `QT_LOGGING_RULES`, and `QT_SCALE_FACTOR_ROUNDING_POLICY` when relevant.
- Flatpak: use `flatpak info --show-permissions`, `flatpak run --log-session-bus`, `flatpak run --log-system-bus`, and portal logs.
- Portal logs: inspect `journalctl --user` for `xdg-desktop-portal` and backend services such as GNOME, KDE, or wlroots portal backends.

## References

- Use `references/backend-compatibility-matrix.md` for expected behavior by backend, DE, and compositor family.
- Use `references/portal-debug-playbook.md` for portal-first diagnosis and permission review.
