---
name: appimage-flatpak
description: Use when creating or debugging AppImage, Flatpak, Flathub manifests, appstream metadata, sandbox permissions, portals, bundle size, update metadata, or portable Linux app release workflows.
---

# AppImage And Flatpak

Use this skill for portable Linux desktop app packaging. Treat AppImage and Flatpak as different products with different tradeoffs, not interchangeable wrappers.

## Choose The Format

Flatpak is preferred when the app benefits from sandboxing, portals, Flathub distribution, runtime consistency, permission review, and desktop-store metadata.

AppImage is preferred when the user needs a single executable file, minimal installation ceremony, non-sandboxed host access, or distribution outside an app store.

Supporting both is reasonable for broad Linux reach, but validate both release paths independently.

## Flatpak Workflow

- Use a stable reverse-DNS app ID shared across desktop file, metainfo, DBus name, and manifest.
- Use the official manifest `id` field for the app ID.
- Pick the narrowest runtime and SDK that supports the toolkit and target distro window.
- Keep modules reproducible with pinned sources, checksums, and build options.
- Use portals for files, notifications, secrets, URI opening, screenshots, and documents.
- Keep `finish-args` minimal. Explain each filesystem, device, socket, talk-name, own-name, and environment permission.
- For Wayland-capable graphical apps, prefer `--socket=wayland` plus `--socket=fallback-x11`; use `--socket=x11` only when native Wayland is unsupported.
- Avoid broad `--socket=session-bus`, `--socket=system-bus`, `--filesystem=home`, and `--filesystem=host` permissions unless the app is a development tool or has a documented need.
- Validate with `flatpak-builder`, `flatpak run`, `desktop-file-validate`, and `appstreamcli`.
- For Flathub readiness, follow current Flathub manifest, app ID, metainfo, icon, screenshot, and permission review expectations.

## AppImage Workflow

- Build on an old-enough base distribution for glibc compatibility, or use a known AppImage build environment.
- Use linuxdeploy, appimagetool, or an existing project-approved tool.
- Bundle non-system libraries deliberately, but avoid bundling glibc, core system libraries, GPU drivers, or host integration pieces that should remain system-owned.
- Include AppRun, desktop file, icon, AppStream metadata, and update information when used.
- Check relocatability: app binaries and helper libraries must not rely on hard-coded `/usr` paths for bundled resources.
- For Qt, verify platform plugins, image plugins, QML imports, TLS/OpenSSL, Wayland/XCB plugins, and GPU rendering.
- For GTK, verify schema/resource lookup, icon lookup, theme fallback, portals, and GDK backends.
- Test FUSE and FUSE-less execution paths when target systems may lack AppImage FUSE support.
- Test on clean Arch-based, Debian-based, and Fedora/RHEL-family environments.

## Toolkit Notes

- GTK apps often work best as Flatpaks when relying on portals, libadwaita, themes, and GNOME integration.
- Qt AppImages need careful platform plugin, image plugin, QML import, SSL, and Wayland/X11 plugin checks.
- Qt Flatpaks should use the appropriate KDE or freedesktop runtime depending on dependencies.

## Validation Matrix

At minimum, smoke-test:

- Launch from terminal and desktop shell.
- Open/save file flow.
- Icons, desktop launcher, MIME/protocol handlers if present.
- Network, secrets, notifications, printing, GPU, audio, camera, or filesystem permissions the app uses.
- Native Wayland, X11, and XWayland when windowing or input behavior matters.
- GNOME, KDE, and wlroots when portals, shell integration, screen capture, tray icons, or global shortcuts matter.
- Clean user profile, not only the developer machine.

## Release Notes

Document which format is recommended for which users, what sandbox permissions exist, and whether auto-update metadata or external package managers are expected to handle updates.

## References

- `references/flatpak-manifest-patterns.md`: Flatpak manifest and permission review.
- `references/appimage-checklist.md`: AppImage bundling and clean-system checks.
- `references/appimage-deep-dive.md`: relocation, glibc baseline, plugin, FUSE-less, and backend compatibility checks.
