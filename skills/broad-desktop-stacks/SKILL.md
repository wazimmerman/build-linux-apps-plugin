---
name: broad-desktop-stacks
description: Use when a Linux desktop app uses Tauri, Electron, SDL, game-style frameworks, webview shells, or another non-GTK/non-Qt stack that still needs native packaging and desktop integration.
---

# Broad Desktop Stacks

Use this skill for Linux desktop apps that are not primarily GTK or Qt. GTK and Qt remain the native defaults for new Linux desktop tools, but Tauri, Electron, SDL, and similar stacks are legitimate when the product needs them.

## Stack Positioning

- Tauri: good when the app needs a small webview-based desktop shell with a Rust backend and web UI.
- Electron: good when the app needs mature Chromium/Node integration, existing Electron ecosystem dependencies, or web parity.
- SDL/game frameworks: good for games, media, canvas-heavy, or custom-rendered tools.
- Other webviews: acceptable when the project already uses them, but verify packaging and WebKit/Chromium dependencies carefully.

## Workflow

1. Identify the native shell, frontend, backend, package scripts, app ID, desktop metadata, and release tooling.
2. Keep the dev server distinct from the desktop process.
3. Build and run through the real desktop shell.
4. Confirm native dependencies, display backend behavior, and runtime libraries on clean distro environments.
5. Wire desktop files, icons, AppStream, MIME handlers, Flatpak/AppImage, and distro packages like any other Linux desktop app.
6. Test native Wayland, X11/XWayland, GNOME, KDE, and wlroots when windowing, input, tray, screen capture, or global shortcuts matter.

## Tauri

- Inspect `src-tauri/tauri.conf.*`, Rust features, permissions, bundle config, and frontend script.
- Prefer `cargo tauri dev` for local shell runs and `cargo tauri build` for bundle checks.
- Treat WebKitGTK dependencies as distro-specific package requirements.
- Verify WebKitGTK portal, file chooser, URI, GPU, and Wayland/X11 behavior through the Tauri shell, not only the web UI.

## Electron

- Inspect main process, preload, renderer build, native modules, and packager/builder config.
- Use Electron Forge/Builder scripts when present.
- Verify sandbox, permissions, auto-update, native modules, and distribution-specific package metadata.
- Verify Ozone/Wayland behavior, XWayland fallback, tray icons, global shortcuts, screen capture, and native module packaging where used.

## SDL And Game-Style Apps

- Verify graphics/audio/input dependencies.
- Test Wayland/X11, game controllers, fullscreen/windowed modes, and high-DPI scaling.
- Keep desktop launcher and AppStream metadata even when the app is visually custom-rendered.

## Guardrails

- Do not describe a web dev server as the Linux app.
- Do not skip desktop metadata because the stack has its own packager.
- Do not bundle system libraries unnecessarily in distro packages.
- Do not assume wlroots, GNOME, KDE, X11, and XWayland expose the same shell capabilities.
