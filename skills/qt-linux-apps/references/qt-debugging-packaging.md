# Qt Debugging And Packaging

Use this when Qt or KDE apps fail at runtime, in AppImage/Flatpak, or under a specific display backend.

## Backend Selection

- `QT_QPA_PLATFORM=wayland` forces native Wayland.
- `QT_QPA_PLATFORM=xcb` forces X11 or XWayland.
- Classify `xcb` plugin failures separately from compositor failures; they usually mean missing X11 libraries or an incomplete bundle.

## Plugin And QML Diagnostics

- `QT_DEBUG_PLUGINS=1` shows platform, image, TLS, SQL, style, and QML plugin loading.
- Check `QML2_IMPORT_PATH`, installed QML modules, resource imports, and plugin install paths.
- Verify image plugins, Wayland/XCB platform plugins, KDE platform theme plugins, OpenSSL/TLS libraries, and translations.
- In AppImage, bundle only what is needed for portability; do not bundle glibc, GPU drivers, or host compositor components.

## Flatpak Guidance

- Use `org.kde.Platform` and `org.kde.Sdk` for most Qt/KDE apps.
- Use `org.freedesktop.Platform` only when the app deliberately bundles the Qt modules it needs.
- For graphical apps that support Wayland, use `--socket=wayland`, `--socket=fallback-x11`, `--share=ipc`, and `--device=dri` only when each permission is needed.
- Prefer toolkit portal support for file chooser, URI opening, notifications, printing, screenshots, and settings.

## Runtime Smoke Tests

- Native Wayland and X11/XWayland.
- GNOME, KDE, and wlroots when using tray icons, global shortcuts, screen capture, window placement, or compositor-sensitive input.
- High-DPI and fractional scaling.
- QML screens and lazy-loaded plugins that may not load during startup.
