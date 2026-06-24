# Build Linux Apps

Build Linux Apps is a Codex plugin for creating, debugging, testing, packaging, and releasing Linux desktop applications.

It focuses on practical Linux desktop engineering across GTK, Qt, Flatpak, AppImage, distro packaging, desktop integration, release validation, and Wayland/X11/XWayland compatibility.

## Capabilities

- Build and run GTK, libadwaita, Qt, Kirigami, Tauri, Electron, SDL, and other Linux desktop apps.
- Debug native Linux desktop behavior across Wayland, X11, XWayland, GNOME, KDE, and wlroots compositors.
- Package apps as Flatpak, AppImage, DEB, RPM, and Arch packages.
- Validate desktop files, AppStream metadata, icons, MIME/protocol handlers, DBus names, portals, and sandbox permissions.
- Triage GUI tests, package install tests, clean-environment release checks, and desktop launch failures.
- Provide project-local build/run script guidance for Codex workflows.

## Included Plugin Content

```text
.codex-plugin/plugin.json
skills/
commands/
scripts/
assets/
```

The plugin currently does not include an MCP server. Its guidance is provided through Codex skills, command prompts, scripts, templates, and references.

## Skills

- `gtk-linux-apps`
- `qt-linux-apps`
- `linux-packaging`
- `appimage-flatpak`
- `build-run-debug`
- `desktop-integration`
- `broad-desktop-stacks`
- `test-triage`
- `telemetry-logging`
- `ui-refactor`
- `wayland-x11-portals`
- `linux-release-validation`

## Commands

- `/build-and-run-linux-app`
- `/test-linux-app`
- `/package-linux-app`
- `/fix-linux-desktop-integration`
- `/inspect-linux-sandbox`

## Validation Helper

The metadata helper reports available Linux packaging validators, checks desktop/AppStream files when provided, checks Flatpak manifest shape, and prints backend smoke-test commands.

```bash
./scripts/validate-linux-metadata.sh [desktop-file] [metainfo-file] [flatpak-manifest]
```

Example:

```bash
./scripts/validate-linux-metadata.sh "" "" templates/packaging/flatpak/com.example.App.yml
```

## Local Codex Installation

This source tree is intended to be referenced by a Codex marketplace entry. In the current local setup, the marketplace entry lives at:

```text
~/.agents/plugins/marketplace.json
```

The entry points to:

```text
./plugins/build-linux-apps
```

Install or refresh the plugin with:

```bash
codex plugin add build-linux-apps@personal
```

## Shareable Repository Layout

For sharing or publishing, use a repository root that contains both the marketplace file and the plugin folder:

```text
repo-root/
  .agents/
    plugins/
      marketplace.json
  plugins/
    build-linux-apps/
      .codex-plugin/plugin.json
      skills/
      commands/
      scripts/
      assets/
```

After cloning that kind of repository, a user can add the marketplace and install the plugin:

```bash
codex plugin marketplace add /path/to/repo-root
codex plugin add build-linux-apps@build-linux-apps
```

From GitHub:

```bash
codex plugin marketplace add owner/repo --ref main
codex plugin add build-linux-apps@build-linux-apps
```

## Updating The Plugin

After changing plugin content, update the version in `.codex-plugin/plugin.json` with a new Codex cachebuster suffix:

```text
0.2.0+codex.YYYYMMDDHHMMSS
```

Then reinstall from the marketplace:

```bash
codex plugin add build-linux-apps@personal
```

For a published marketplace repo, use its marketplace name instead of `personal`.

## Notes

- Wayland support is treated as the modern default.
- X11 and XWayland remain important compatibility paths.
- Portal-first behavior is preferred for sandboxed and cross-compositor desktop features.
- The plugin remains focused on Linux x86-64 desktop app workflows.
