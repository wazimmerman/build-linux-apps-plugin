---
name: test-triage
description: Use when running or triaging Linux desktop tests, GUI smoke tests, package install tests, Flatpak/AppImage checks, xvfb/Wayland headless runs, or CI failures.
---

# Test Triage

Use this skill to run the smallest meaningful Linux desktop test scope first and classify failures precisely.

## Workflow

1. Detect the test harness.
   - Meson: `meson test -C builddir`.
   - CMake: `ctest --test-dir build`.
   - Cargo: `cargo test`.
   - Python: project test command or `pytest`.
   - Node/Tauri/Electron: package scripts, Playwright, Vitest, or app-specific smoke tests.

2. Pick the smallest useful scope.
   - Use user-provided target/filter when present.
   - Prefer unit tests before full package builds unless the failure is packaging-specific.
   - Use GUI smoke tests for launch, window creation, metadata, and sandbox permissions.

3. Choose display strategy.
   - Use a real session when testing portals, tray icons, drag/drop, global shortcuts, window placement, or screen capture.
   - Use `xvfb-run` only for X11-compatible GUI smoke tests.
   - Use a Wayland compositor test environment only when the project already supports one or CI has it available.
   - Treat XWayland as a separate compatibility mode from native Wayland.
   - Include wlroots coverage when target users include Hyprland, Niri, Sway, river, or similar compositors.

4. Classify failures.
   - Build/dependency.
   - Assertion/regression.
   - Crash/signal/coredump.
   - Headless/display environment.
   - Portal/sandbox permission.
   - Packaging install path.
   - Flake/timing.

## Package Test Scenarios

- Install DEB/RPM/Arch package into a clean container or VM where practical.
- Validate desktop/AppStream metadata.
- Launch installed app from desktop file or command.
- Run Flatpak and AppImage smoke tests separately.
- Run native Wayland and X11/XWayland smoke tests when the artifact includes GUI, input, portal, tray, or windowing behavior.

## Output Expectations

Report the command, narrowed scope, failure class, smallest useful error excerpt, and the next proof step.
