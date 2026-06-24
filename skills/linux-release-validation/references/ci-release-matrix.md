# CI And Release Matrix

Use this matrix to select the smallest release validation that proves the artifact is installable, launchable, and integrated with the desktop.

## Format Matrix

| Format | Build Check | Lint Check | Install Check | Launch Check |
| --- | --- | --- | --- | --- |
| Flatpak | `flatpak-builder --force-clean` | manifest review, AppStream, desktop file | `flatpak-builder --user --install` | `flatpak run APP_ID` |
| AppImage | linuxdeploy/appimagetool | AppDir contents, relocatability, bundled libs | clean distro download/chmod | terminal and file manager launch |
| DEB | `dpkg-buildpackage` | `lintian` | clean apt/dpkg install | desktop file or binary launch |
| RPM | `rpmbuild` or `mock` | `rpmlint` | clean dnf/rpm install | desktop file or binary launch |
| Arch | `makepkg` | `namcap` | clean chroot/pacman install | desktop file or binary launch |

## Desktop Matrix

- GNOME Wayland for GTK/libadwaita and portal-heavy apps.
- KDE Plasma Wayland for Qt/KDE and cross-toolkit apps.
- wlroots compositor for backend-sensitive behavior when target users include Hyprland, Niri, Sway, river, or similar environments.
- X11 session or XWayland fallback for compatibility and older enterprise desktops.

## CI Defaults

- Run unit tests before package builds unless the failure is packaging-specific.
- Run metadata validation for every graphical artifact.
- Keep package install tests separate from source-tree launch tests.
- Use real sessions or VMs for compositor-dependent behavior; do not claim portal/tray/global-shortcut coverage from headless-only CI.

## Release Notes Checklist

- State supported release formats and distro/version window.
- Document Flatpak permissions and why each one exists.
- Document AppImage compatibility baseline and whether FUSE-less extraction is supported.
- Document whether auto-update metadata exists or updates are handled externally.
