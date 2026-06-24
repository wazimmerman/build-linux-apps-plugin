# /test-linux-app

Run the smallest meaningful Linux desktop test scope first and explain failures by category.

## Arguments

- `target`: test target, product, package, or suite name (optional)
- `filter`: test filter expression (optional)
- `mode`: `unit`, `gui`, `package`, `flatpak`, `appimage`, or `auto` (optional, default: `auto`)
- `backend`: `headless`, `xvfb`, `wayland`, `x11`, `xwayland`, `wlroots`, `real-session`, or `auto` (optional, default: `auto`)

## Workflow

1. Detect Meson, CMake, Cargo, Python, Node/Tauri/Electron, or package test harness.
2. Prefer focused tests when a target or filter is provided.
3. Choose an appropriate display strategy for GUI tests.
4. Use native Wayland for compositor-native behavior, X11 for legacy sessions, XWayland for fallback behavior on Wayland compositors, wlroots for Hyprland/Niri/Sway-style compositor checks, and real-session for portals/tray/global-shortcut/screen-capture behavior.
5. Classify failures as build, assertion, crash, display/headless, sandbox/portal, packaging, compositor/backend, or flake.
6. Summarize the narrowest next rerun or fix path.

## Guardrails

- Do not use headless checks for portal, tray, drag/drop, global shortcut, or screen capture behavior that needs a real desktop session.
- Distinguish install/package failures from app regressions.
- Do not treat XWayland success as proof that native Wayland works.
