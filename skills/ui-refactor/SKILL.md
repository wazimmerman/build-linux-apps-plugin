---
name: ui-refactor
description: Use when splitting or restructuring large GTK, Qt, Tauri, Electron, SDL, or mixed Linux desktop UI code into maintainable views, models, stores, services, and platform integration.
---

# UI Refactor

Use this skill to turn Linux desktop UI code into stable, explicit structure while preserving the existing toolkit and product behavior.

## General Rules

- Keep the current toolkit unless the user asked to migrate.
- Split by responsibility: app bootstrap, windows, views, models, stores, services, platform integration, and packaging metadata.
- Keep desktop integration artifacts outside feature UI code.
- Keep app state ownership clear and near the surface that owns it.
- Prefer native toolkit models and actions over unstructured globals.

## GTK

- Keep `Application` and `ApplicationWindow` responsibilities separate.
- Extract composite widgets, actions, settings, and services into named modules.
- Keep GResource, UI files, and CSS organized by feature.
- Avoid storing long-lived widget references globally.

## Qt

- Separate main app, windows, models, services, and QML.
- For Widgets, use model/view classes for tabular or hierarchical data.
- For QML, expose clear C++/Rust/Python models and avoid global JavaScript state.
- Keep platform plugin and packaging concerns outside UI components.

## Tauri / Electron

- Separate renderer UI, native shell/main process, preload/IPC bridge, backend services, and packaging config.
- Keep IPC narrow and typed where the stack allows it.
- Do not let web-only routing hide native window, menu, tray, file, and permission behavior.

## SDL / Custom Rendered Apps

- Separate app loop, renderer, asset loading, input, audio, game/application state, and platform launch metadata.
- Keep desktop files, AppStream, icons, and packaging artifacts even when the UI is custom-rendered.

## Workflow

1. Identify the current ownership problem.
2. Choose target module boundaries before editing.
3. Move behavior in small steps with tests or smoke checks after each meaningful split.
4. Preserve launch, packaging, desktop metadata, and runtime behavior.
5. Use `build-run-debug` and `test-triage` for verification.
