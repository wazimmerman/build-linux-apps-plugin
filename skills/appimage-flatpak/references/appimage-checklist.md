# AppImage Packaging Checklist

## Build Environment

- Build on an old-enough base distribution for glibc compatibility.
- Avoid bundling glibc, GPU drivers, host desktop services, or core system libraries.
- Bundle app-specific shared libraries and Qt plugins/QML imports when required.
- Prefer source-level relocatable resource lookup over binary patching.

## AppDir Contents

- `AppRun`
- app binary and libraries
- desktop file
- icon
- AppStream metadata
- optional update information

## Validation

- Run on clean Debian/Ubuntu, Fedora/RHEL-family, and Arch-based systems.
- Test launch from terminal and file manager.
- Test desktop integration with AppImageLauncher only as an optional integration path.
- For Qt, verify `xcb`/Wayland platform plugins, image plugins, QML imports, OpenSSL, and GPU rendering.
- For GTK, verify schema/resource lookup and theme/portal behavior.
- Test FUSE-less or extraction fallback when target systems may lack AppImage FUSE support.
- Test native Wayland and X11/XWayland when the app is graphical.
