---
name: build-run-debug
description: Build, run, and debug Linux desktop apps with project-local shell workflows. Use when launching apps, wiring Codex Run, or diagnosing build/startup/runtime failures.
---

# Build / Run / Debug

Use this skill to create one project-local `script/build_and_run.sh` entrypoint, wire `.codex/environments/environment.toml`, and use that script as the default build/run path.

## Quick Start

Prefer a shell-first workflow:

- `./script/build_and_run.sh` as the single stop + build + run entrypoint once it exists.
- Meson/Ninja for GTK and many C/C++ desktop projects.
- CMake for Qt, KDE/Kirigami, and many C/C++ projects.
- Cargo for Rust GTK, Slint, Tauri backends, and native Rust apps.
- Python module or script launch for PyGObject, PySide, PyQt, and simple desktop utilities.
- npm/pnpm/yarn only for Tauri, Electron, or other Node-based desktop stacks.

Do not make ad hoc build commands the long-term interface once the project shape is known.

## Workflow

1. Discover the project shape.
   - Check `git rev-parse --is-inside-work-tree`; if no repo exists, initialize git only at the project root.
   - Look for `meson.build`, `CMakeLists.txt`, `Cargo.toml`, `pyproject.toml`, `package.json`, `src-tauri/`, Electron config, `.desktop`, AppStream, Flatpak, AppImage, DEB, RPM, and PKGBUILD files.
   - If multiple build systems exist, prefer the one that produces the desktop app artifact unless the user named a target.

2. Identify the runnable app and process.
   - Determine the app ID, process name, desktop file, target binary, and launch mode.
   - Prefer launching through `gtk-launch`, `flatpak run`, package-installed desktop files, or the built binary as appropriate to the task.
   - For Tauri/Electron, use the project script that launches the desktop shell, not just the web dev server.
   - Record the display backend for GUI runs: native Wayland, X11 session, or XWayland fallback.

3. Create or update `script/build_and_run.sh`.
   - Keep it project-specific and executable.
   - Default behavior: stop the current app/process if present, build, launch the fresh result.
   - Support `--debug`, `--logs`, and `--verify`.
   - Add `--wayland` and `--x11` only when the app or toolkit supports explicit session selection.
   - Use `references/run-button-bootstrap.md` for the canonical script and environment shape.

4. Wire Codex Run.
   - Write `.codex/environments/environment.toml` at the project root.
   - Update an existing `Run` action instead of duplicating it.
   - Keep Codex environment config outside app source.

5. Run and classify failures.
   - Build system or dependency failure.
   - Compiler, linker, resource, schema, or QML import failure.
   - Packaging or install path failure.
   - Runtime launch failure.
   - Wayland, X11, XWayland, compositor, portal, permission, or desktop metadata failure.

## Debug And Logs

- GTK: use `G_MESSAGES_DEBUG=all`, `GTK_DEBUG`, `GDK_BACKEND`, and `journalctl --user` when relevant.
- Qt: use `QT_LOGGING_RULES`, `QT_QPA_PLATFORM`, `QT_DEBUG_PLUGINS`, and stderr logs.
- Flatpak: use `flatpak run`, `flatpak-spawn`, `flatpak info --show-permissions`, and portal logs.
- Electron/Tauri: keep browser dev server logs separate from native shell logs.
- Native debuggers: use `gdb`, `lldb`, or `coredumpctl` based on availability and project language.
- Wayland/X11: use `XDG_SESSION_TYPE`, `WAYLAND_DISPLAY`, `DISPLAY`, `GDK_BACKEND`, `QT_QPA_PLATFORM`, and real-session logs to classify backend failures.
- Portals: use `journalctl --user` and Flatpak DBus logging for file chooser, notification, screenshot, screencast, secret, document, and URI issues.

## Guardrails

- Do not initialize nested git repositories inside an existing parent checkout.
- Do not hard-code `/usr/local` or developer-only absolute paths into scripts.
- Do not treat Wayland-only failures as generic Linux failures; classify the display backend.
- Do not use XWayland success as evidence that native Wayland behavior is correct.
- Do not force Flatpak/AppImage launch paths when the user only needs a local debug run.

## Output Expectations

Provide the discovered stack, chosen build command, launch command, run script path, whether Codex Run was wired, and the narrowest failure class if anything fails.
