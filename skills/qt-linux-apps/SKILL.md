---
name: qt-linux-apps
description: Use when building or debugging Qt, Qt Widgets, Qt Quick/QML, Kirigami, PySide, PyQt, CMake Qt targets, KDE-oriented UI, or cross-desktop Linux app behavior.
---

# Qt Linux Apps

Use this skill for Qt-based Linux app work. Prefer Qt 6 for new projects unless the repository or distro support window requires Qt 5.

## Project Read

- Determine Qt major version, language binding, UI layer, build system, plugin dependencies, app ID, resources, and translations.
- Look for `CMakeLists.txt`, `*.ui`, `*.qml`, `*.qrc`, `KConfig`, `KXmlGuiWindow`, `Kirigami.ApplicationWindow`, and existing model/view patterns.
- Preserve the existing Widgets, QML, or Kirigami direction unless the user asks for a change.

## CMake Defaults

- Use imported Qt targets such as `Qt6::Widgets`, `Qt6::Quick`, `Qt6::Qml`, `Qt6::Svg`, `Qt6::DBus`, and `Qt6::Network`.
- Enable `AUTOMOC`, `AUTOUIC`, and `AUTORCC` when appropriate.
- Keep install rules explicit for binaries, desktop files, icons, metainfo, translations, Qt plugins, QML modules/imports, and resources.
- Do not bundle system Qt libraries in distro packages. Bundle only where AppImage strategy requires it.

## UI Guidance

- Qt Widgets: use model/view classes for tables, trees, lists, and complex editable data.
- Qt Quick/QML: keep state bindings clear, avoid global JavaScript state, and expose C++ models deliberately.
- Kirigami: follow KDE HIG patterns for navigation, actions, settings, and responsive layout.
- Use `QSettings` or KDE config facilities for preferences and XDG paths for files.

## Linux Runtime Rules

- Test Wayland and X11 when windowing, drag/drop, high DPI, rendering, screen capture, global shortcuts, tray icons, or input methods changed.
- Handle high-DPI scaling and fractional scaling without fixed pixel assumptions.
- Confirm Qt platform plugins, image plugins, SQL plugins, TLS/OpenSSL dependencies, QML imports, and Wayland/XCB dependencies are available in AppImage and CI test environments.
- Use DBus deliberately for desktop services and avoid privileged helpers unless required.
- For Flatpak, prefer the KDE runtime for Qt/KDE apps unless the app deliberately uses the freedesktop runtime and bundles only the needed Qt parts.
- For Wayland-capable Flatpaks, prefer `--socket=wayland` and `--socket=fallback-x11`.

## Backend Debugging

- Use `QT_QPA_PLATFORM=wayland` to force native Wayland and `QT_QPA_PLATFORM=xcb` to force X11/XWayland.
- Use `QT_DEBUG_PLUGINS=1` for platform plugin, image plugin, QML plugin, and TLS plugin loading failures.
- Use `QT_LOGGING_RULES` for targeted Qt category logs and `QT_SCALE_FACTOR_ROUNDING_POLICY` for scaling investigations.
- Classify `xcb` plugin failures separately from Wayland failures; they usually indicate missing X11 runtime libraries or plugin deployment.

## Licensing Notes

- PySide6 generally follows LGPL/commercial Qt licensing paths.
- PyQt6 uses GPL/commercial licensing. Flag this choice before introducing PyQt into proprietary or unclear-license projects.

## Validation

- Build with CMake or the existing project command.
- Run unit tests and at least one GUI smoke test where feasible.
- Validate desktop file, icons, AppStream metadata, and packaging manifests.
- For QML, run QML lint or project-specific QML checks when available.
- Test native Wayland, X11/XWayland, GNOME, KDE, and wlroots where the app depends on shell integration, global shortcuts, tray icons, or screen capture.

## Skeleton Reference

Use `references/qt-kirigami-skeleton.md` when scaffolding a Qt/Kirigami app or when install rules, resources, QML imports, and desktop metadata need a known-good shape.
Use `references/qt-debugging-packaging.md` when diagnosing Qt plugin, QML import, Flatpak, AppImage, Wayland, or X11 deployment failures.
