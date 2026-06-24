# Flatpak Manifest Patterns

## Required Shape

- `id`: stable reverse-DNS app ID used by the manifest, desktop file, metainfo, icon, and DBus namespace where applicable.
- `runtime` and `runtime-version`: narrowest practical target.
- `sdk`: matching SDK.
- `command`: installed executable.
- `finish-args`: minimal sandbox permissions.
- `modules`: reproducible sources with checksums.

## Permission Review

Explain every permission:

- `--socket=wayland`, `--socket=fallback-x11`, `--socket=pulseaudio`, `--share=network`, `--device=dri`
- `--filesystem=...`
- `--talk-name=...`
- `--own-name=...`
- `--env=...`

Prefer portals before direct host filesystem or session bus access.
For Wayland-capable graphical apps, pair `--socket=wayland` with `--socket=fallback-x11`. Use `--socket=x11` only for apps that cannot run as native Wayland clients.
Avoid `--socket=session-bus`, `--socket=system-bus`, `--filesystem=home`, and `--filesystem=host` unless the app is a development tool or has a documented requirement.

## Runtime Choices

- GTK/libadwaita: usually use the GNOME runtime when targeting GNOME/libadwaita APIs.
- Qt/KDE: usually use the KDE runtime and SDK for Qt modules and KDE Frameworks.
- Tauri/Electron: verify WebKitGTK/Chromium dependencies, native modules, sandbox behavior, and portal support separately from the web dev server.
- SDL/game apps: keep GPU, audio, controller/input, fullscreen, and Wayland/X11 behavior explicit.

## Example Patterns

### GTK And Libadwaita

```yaml
id: org.example.GtkApp
runtime: org.gnome.Platform
runtime-version: '48'
sdk: org.gnome.Sdk
command: gtk-app
finish-args:
  - --socket=wayland
  - --socket=fallback-x11
  - --share=ipc
  - --device=dri
modules:
  - name: gtk-app
    buildsystem: meson
```

Use the GNOME runtime when the app depends on libadwaita or GNOME platform libraries.

### Qt And KDE

```yaml
id: org.example.QtApp
runtime: org.kde.Platform
runtime-version: '6.8'
sdk: org.kde.Sdk
command: qt-app
finish-args:
  - --socket=wayland
  - --socket=fallback-x11
  - --share=ipc
  - --device=dri
modules:
  - name: qt-app
    buildsystem: cmake-ninja
```

Use the KDE runtime for most Qt/KDE apps unless the app deliberately bundles Qt on the freedesktop runtime.

### Tauri Or Electron

```yaml
id: org.example.WebShell
runtime: org.freedesktop.Platform
runtime-version: '24.08'
sdk: org.freedesktop.Sdk
command: web-shell
finish-args:
  - --socket=wayland
  - --socket=fallback-x11
  - --share=ipc
  - --device=dri
  - --share=network
```

Validate the native shell, WebKitGTK/Chromium dependencies, native modules, sandbox, and portal behavior. Do not validate only the web dev server.

## Validation

- `flatpak-builder --force-clean build-dir manifest.yml`
- `flatpak-builder --user --install --force-clean build-dir manifest.yml`
- `flatpak run com.example.App`
- `flatpak info --show-permissions com.example.App`
- `desktop-file-validate`
- `appstreamcli validate`
- Native Wayland and X11/XWayland launch checks when the app has windows or input.
