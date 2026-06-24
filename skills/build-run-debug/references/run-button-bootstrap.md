# Linux Run Button Bootstrap

Create `script/build_and_run.sh` at the project root and make it executable. Keep app source, packaging, and Codex environment config separate.

## Environment File

Write `.codex/environments/environment.toml`:

```toml
[[actions]]
name = "Run"
command = "./script/build_and_run.sh"
```

If the project already has this file, update the existing `Run` action to point at `./script/build_and_run.sh`.

## Script Contract

The script should accept:

- no args: stop, build, run
- `--debug`: run under a debugger or print the exact debugger command if interactive attach is safer
- `--logs`: run and stream relevant logs
- `--verify`: run and confirm the process or desktop launch is alive
- optional `--wayland` and `--x11` when the toolkit supports explicit backend selection

The default path should be boring: stop stale app, build, launch. Put stack-specific logic in functions so future edits can swap Meson, CMake, Cargo, Python, Tauri, or Electron without rewriting the whole file.

## Detection Order

1. Explicit user-provided target.
2. Existing project script.
3. Desktop app build system: Meson, CMake, Cargo, Python, Tauri, Electron.
4. Packaging launcher: Flatpak manifest or installed desktop file.

Prefer the simplest reliable target that exercises the native desktop shell.
