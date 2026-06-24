---
name: gtk-linux-apps
description: Use when building or debugging GTK, libadwaita, PyGObject, gtkmm, Rust gtk-rs, GObject, GSettings, GResource, Blueprint, or GNOME-oriented Linux desktop app UI.
---

# GTK Linux Apps

Use this skill for GTK-based Linux app work. Prefer GTK 4 for new projects unless the existing app, distro support window, or widget availability requires GTK 3.

## Project Read

- Determine GTK version, language binding, build system, app ID, resource setup, and style approach.
- Look for `meson.build`, `*.gresource.xml`, `*.ui`, `*.blp`, `schema.gschema.xml`, `AdwApplication`, and existing widgets.
- Preserve local UI conventions and widget composition before introducing new patterns.

## GTK 4 And Libadwaita Defaults

- Use `GtkApplication` or `AdwApplication` for app lifecycle, actions, accelerators, and windows.
- Use libadwaita for GNOME-targeted apps: `AdwApplicationWindow`, `AdwHeaderBar`, `AdwPreferencesDialog`, `AdwToastOverlay`, adaptive navigation, and style classes.
- For cross-desktop GTK apps, keep libadwaita/GNOME assumptions explicit and avoid depending on GNOME Shell-only behavior unless GNOME is the target.
- Keep state outside widget construction where possible, but avoid overbuilt model layers for simple UI.
- Use `GAction` and accelerators for menu and command behavior.
- Use `GSettings` for durable preferences and XDG paths for app data.

## UI Files And Resources

- Prefer existing project style: Builder XML, Blueprint, code-built widgets, or composite templates.
- Compile UI, icons, CSS, and assets into GResource when the project already does so or when packaging needs reliable resource lookup.
- Keep CSS small and semantic. Use GTK style classes and libadwaita tokens before custom styling.

## Portals And Sandboxing

- Use file chooser, notification, secret, document, and open URI APIs that work through portals when targeting Flatpak.
- Use portal-backed screenshots, screencasts, printing, documents, and background behavior when the feature crosses sandbox or compositor boundaries.
- Avoid direct filesystem assumptions inside sandboxed workflows.
- Add explicit Flatpak finish-args only for real runtime needs, and keep them narrow.
- For Wayland-capable Flatpaks, prefer `--socket=wayland` and `--socket=fallback-x11` rather than broad X11-only access.

## Backend Debugging

- Use `GDK_BACKEND=wayland` to force native Wayland and `GDK_BACKEND=x11` to force X11/XWayland when GTK was built with those backends.
- Use `GDK_DEBUG=portals` for portal behavior, `GDK_DEBUG=clipboard,dnd` for clipboard and drag/drop, and `GTK_DEBUG=interactive` for GTK Inspector.
- Use `GSK_RENDERER=gl`, `GSK_RENDERER=vulkan`, or `GSK_RENDERER=cairo` to narrow rendering and GPU issues.
- Do not set GTK debug environment variables as permanent user configuration; treat them as diagnostic tools.

## Accessibility And Desktop Fit

- Set accessible names/descriptions for custom controls and icon-only buttons.
- Test keyboard navigation and focus order.
- Respect system color scheme, text scaling, and reduced motion.
- Avoid forcing client-side decorations or theming overrides beyond toolkit conventions.

## Validation

- Build with Meson/Ninja or the existing command.
- Run GTK inspector only when useful for debugging layout or CSS.
- Validate compiled schemas, resources, desktop file, AppStream metadata, and Flatpak manifest if present.
- Run the app under native Wayland and X11/XWayland when rendering, input, drag/drop, clipboard, portals, scaling, or window behavior changed.
- Test GNOME, KDE, and wlroots compositors when features depend on shell integration or compositor protocols.

## Skeleton Reference

Use `references/gtk-libadwaita-skeleton.md` when scaffolding a new GTK/libadwaita app or when a project needs a clean Meson + GResource + desktop metadata shape.
Use `references/gtk-debugging.md` when diagnosing GTK runtime, portal, backend, rendering, or packaging failures.
