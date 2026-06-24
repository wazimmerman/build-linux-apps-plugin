# /build-and-run-linux-app

Create or update the project-local Linux `build_and_run.sh` script, wire the Codex app Run button, then use that script as the default build/run entrypoint.

## Arguments

- `build_system`: `meson`, `cmake`, `cargo`, `python`, `tauri`, `electron`, or `auto` (optional, default: `auto`)
- `target`: build target, binary, package script, or desktop app name (optional)
- `mode`: `run`, `debug`, `logs`, or `verify` (optional, default: `run`)
- `backend`: `wayland`, `x11`, `xwayland`, `wlroots`, or `auto` (optional, default: `auto`)
- `app_id`: reverse-DNS app ID or desktop file ID (optional)
- `process`: process name to stop before relaunching (optional)

## Workflow

1. Detect Meson, CMake, Cargo, Python, Tauri, Electron, Flatpak, AppImage, and desktop metadata.
2. Create or update `script/build_and_run.sh` to stop, build, and launch the app.
3. Wire `.codex/environments/environment.toml` to the script.
4. Support `--debug`, `--logs`, `--verify`, and explicit backend selection when the stack can honor it.
5. Run the requested mode and classify any build, script, launch, portal, compositor, Wayland/X11/XWayland, or metadata failure.

## Guardrails

- Do not initialize a nested git repository inside an existing parent checkout.
- Do not treat a web dev server as the desktop app.
- Keep Flatpak/AppImage paths separate from ordinary local debug runs unless requested.
- Do not use XWayland success as proof that native Wayland works.
