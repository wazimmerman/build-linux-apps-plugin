# AppImage Deep Dive

AppImage compatibility depends on relocatability, a conservative build baseline, correct bundled libraries, and avoiding host-owned system components.

## Relocatability

- AppDir payloads must run from the mounted AppImage path, not from hard-coded `/usr` assumptions.
- Check binaries and helper tools for absolute resource paths with `strings` or project-specific tooling.
- Prefer source-level relative resource lookup over binary patching.
- Keep AppRun responsible for setting minimal runtime environment and launching the payload.

## glibc And Base System

- Build on an old-enough base distribution for the target audience.
- Do not bundle glibc, GPU drivers, Mesa stack, compositor libraries that must match the host, or core system libraries.
- Test on clean Debian/Ubuntu, Fedora/RHEL-family, and Arch-based systems.

## Qt AppImages

- Verify `platforms/libqwayland*`, `platforms/libqxcb*`, image plugins, TLS/OpenSSL, QML imports, styles, translations, and KDE/Qt theme behavior.
- Use `QT_DEBUG_PLUGINS=1` to diagnose missing plugin dependencies.
- Test native Wayland and XWayland/X11.

Example Qt checks:

```bash
QT_DEBUG_PLUGINS=1 ./Example.AppImage
QT_QPA_PLATFORM=wayland ./Example.AppImage
QT_QPA_PLATFORM=xcb ./Example.AppImage
```

If QML screens load lazily, navigate to every packaged QML surface during the smoke test.

## GTK AppImages

- Verify GSettings schemas, GResource lookup, gdk-pixbuf loaders, icon lookup, and theme fallback.
- Avoid relying on host GTK modules that may not exist or may mismatch the bundled toolkit.
- Test portals and file chooser behavior where supported.

## FUSE And Execution

- Test ordinary executable launch.
- Test file-manager launch.
- Test extraction or FUSE-less fallback when target systems may not have AppImage FUSE support.
- Document whether update metadata exists or whether updates are handled by external release channels.
