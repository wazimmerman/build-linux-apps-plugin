---
name: desktop-integration
description: Use when wiring or debugging freedesktop metadata, desktop files, AppStream, icons, MIME handlers, protocol handlers, DBus, XDG paths, portals, or Linux desktop shell integration.
---

# Desktop Integration

Use this skill when Linux desktop behavior depends on freedesktop metadata or shell integration rather than app code alone.

## Read First

- Locate `.desktop`, AppStream metainfo, icons, MIME XML, protocol handlers, DBus service files, systemd user units, Flatpak manifests, and packaging install rules.
- Identify the app ID and confirm it is stable across desktop file, metainfo, DBus name, Flatpak ID, and icon name.
- Check whether the target surface is GNOME, KDE, cross-desktop, sandboxed Flatpak, or non-sandboxed AppImage/system package.

## Core Artifacts

- Desktop file in `share/applications`.
- AppStream metainfo in `share/metainfo`.
- Icons under `share/icons/hicolor`.
- MIME packages under `share/mime` when opening file types.
- DBus service files under `share/dbus-1/services` when the app owns a bus service.
- systemd user units only when a persistent or background service is genuinely needed.

## XDG And Portals

- Use XDG base directories for config, data, state, cache, documents, downloads, and runtime files.
- Prefer portals for file picking, opening URIs, notifications, secrets, documents, screenshots, camera, screen capture, and background permissions.
- Keep Flatpak permissions narrow and explain every socket, filesystem, device, talk-name, own-name, and env override.
- Avoid broad session/system bus and home/host filesystem access unless the app class clearly needs it.

## Wayland And X11

- Classify display bugs by backend.
- Test drag/drop, clipboard, global shortcuts, screen capture, tray icons, window positioning, and input methods under both backends when touched.
- Avoid X11-only APIs unless the feature is explicitly X11-only or has a portal/backend fallback.
- Treat XWayland as a compatibility path, not proof of native Wayland support.
- Test GNOME, KDE, and wlroots compositors such as Hyprland or Niri when shell integration, decorations, scaling, portals, or global shortcuts are involved.
- For Flatpak apps that can run on Wayland, prefer `--socket=wayland` and `--socket=fallback-x11`.

## Validation

- Run `desktop-file-validate` and `appstreamcli validate`.
- Confirm icon lookup by app ID.
- Test `gtk-launch` or desktop-shell launch where possible.
- Test MIME/protocol registration after package install or `xdg-mime` update.
- Use `references/metadata-checklist.md` and `references/wayland-x11-portals.md` for detailed checks.
- Use the `wayland-x11-portals` skill for backend-sensitive behavior and portal permission diagnosis.
