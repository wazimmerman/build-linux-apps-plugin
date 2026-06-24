# Wayland, X11, And Portals

## Backend-Sensitive Areas

- Screen capture and screenshots.
- Global shortcuts.
- Tray/status icons.
- Window positioning.
- Drag/drop and clipboard.
- Input methods.
- GPU rendering and fractional scaling.

## Recommended Checks

- GTK: try `GDK_BACKEND=wayland` and `GDK_BACKEND=x11`.
- Qt: try `QT_QPA_PLATFORM=wayland` and `QT_QPA_PLATFORM=xcb`.
- Flatpak: inspect `flatpak info --show-permissions`.
- Portals: inspect `journalctl --user` for `xdg-desktop-portal` services.
- Session: record `XDG_SESSION_TYPE`, `XDG_CURRENT_DESKTOP`, `WAYLAND_DISPLAY`, and `DISPLAY`.
- Compositor: test GNOME, KDE, and wlroots separately when shell integration or compositor protocols matter.
- XWayland: treat it as a fallback compatibility path, not as proof of native Wayland support.

## Guidance

Prefer portal-backed APIs for sandbox-compatible desktop capabilities. If a feature cannot work under Wayland without a portal or compositor protocol, call that out directly and keep the fallback explicit.
For Flatpak apps that support Wayland, use `--socket=wayland` and `--socket=fallback-x11`; reserve `--socket=x11` for apps that cannot run on native Wayland.
