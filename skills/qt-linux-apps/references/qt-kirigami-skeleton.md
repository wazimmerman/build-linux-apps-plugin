# Qt / Kirigami Skeleton

Use this shape for non-trivial Qt 6 desktop apps:

- `CMakeLists.txt`: project metadata, Qt/KF dependency lookup, install rules.
- `src/`: C++ sources, models, services, and resources.
- `src/qml/`: QML surfaces when using Qt Quick or Kirigami.
- `resources.qrc`: icons, QML, and static assets when appropriate.
- `data/com.example.App.desktop`: desktop launcher.
- `data/com.example.App.metainfo.xml`: AppStream metadata.
- `po/` or `i18n/`: translations when present.

## Defaults

- Use imported CMake targets such as `Qt6::Widgets`, `Qt6::Quick`, `Qt6::Qml`, `Qt6::DBus`, and `KF6::Kirigami`.
- Enable `AUTOMOC`, `AUTOUIC`, and `AUTORCC` when useful.
- Keep install paths compatible with distro packaging.
- Use `QSettings` or KDE config APIs for preferences.
- Test Qt platform plugins on Wayland, X11, and AppImage paths.

## Build Checks

- `cmake -S . -B build`
- `cmake --build build`
- `ctest --test-dir build`
- `qmllint` when the project has QML checks
- `desktop-file-validate`
- `appstreamcli validate`
