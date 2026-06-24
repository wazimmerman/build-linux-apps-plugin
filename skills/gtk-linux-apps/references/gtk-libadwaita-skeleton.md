# GTK / libadwaita Skeleton

Use this shape for non-trivial GTK 4 or libadwaita apps:

- `meson.build`: project metadata, dependency lookup, install paths.
- `src/`: language source files and app/window types.
- `data/com.example.App.desktop.in`: desktop launcher.
- `data/com.example.App.metainfo.xml.in`: AppStream metadata.
- `data/com.example.App.gschema.xml`: GSettings schema when preferences exist.
- `data/icons/hicolor/scalable/apps/com.example.App.svg`: app icon.
- `data/resources.gresource.xml`: UI, CSS, and bundled assets.

## Defaults

- Use reverse-DNS app IDs.
- Use `GtkApplication` or `AdwApplication`.
- Put actions and accelerators at the application/window boundary.
- Keep long-lived state in an explicit store or service, not inside widget construction.
- Prefer portal-compatible APIs for file pickers, notifications, URI opening, documents, secrets, and background behavior.

## Build Checks

- `meson setup builddir`
- `meson compile -C builddir`
- `glib-compile-schemas`
- `desktop-file-validate`
- `appstreamcli validate`
