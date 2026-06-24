---
name: linux-packaging
description: Use when packaging Linux apps for Debian/Ubuntu DEB, Fedora/RHEL RPM, Arch PKGBUILD, system packages, dependencies, service files, desktop metadata, signing, or CI release workflows.
---

# Linux Packaging

Use this skill for distro-native packages targeting x86-64 Linux. Keep packaging files generated from the app's actual build system and avoid copying built artifacts into source packages unless the distro format expects it.

## Read First

- Identify project language, build system, license, runtime dependencies, native dependencies, desktop files, AppStream metadata, icons, tests, and release artifacts.
- Inspect existing `debian/`, `*.spec`, `PKGBUILD`, `packaging/`, `.github/workflows/`, `.gitlab-ci.yml`, and release scripts.
- Preserve the project's current packaging style unless the user asks for a new target.

## Dependency Mapping

Map dependencies by distro family instead of assuming names are identical:

- Debian/Ubuntu: `build-essential`, `debhelper-compat`, `meson`, `ninja-build`, `cmake`, `pkg-config`, `libgtk-4-dev`, `libadwaita-1-dev`, `qt6-base-dev`, `qt6-declarative-dev`.
- Fedora/RHEL: `gcc`, `gcc-c++`, `redhat-rpm-config`, `meson`, `ninja-build`, `cmake`, `pkgconf-pkg-config`, `gtk4-devel`, `libadwaita-devel`, `qt6-qtbase-devel`, `qt6-qtdeclarative-devel`.
- Arch: `base-devel`, `meson`, `ninja`, `cmake`, `pkgconf`, `gtk4`, `libadwaita`, `qt6-base`, `qt6-declarative`.

Verify exact package names when they matter; distro package names drift over time.

## Debian And Ubuntu

- Use debhelper unless the repo already uses another accepted flow.
- Keep `debian/control`, `debian/rules`, `debian/changelog`, `debian/copyright`, and install files minimal and explicit.
- Split runtime and development packages only when there are libraries or headers.
- Run `dpkg-buildpackage`, `lintian`, and install smoke tests when available.

## Fedora, RHEL, And RPM

- Use a spec file with clear `BuildRequires`, `%prep`, `%build`, `%install`, `%check`, and `%files`.
- Prefer `%meson`, `%cmake`, `%meson_build`, `%cmake_build`, `%meson_install`, or `%cmake_install` macros where available.
- Validate with `rpmbuild`, `mock`, and `rpmlint` when available.
- Account for RHEL/EPEL package availability separately from Fedora Rawhide or current Fedora.

## Arch

- Use a clean `PKGBUILD` with `pkgname`, `pkgver`, `pkgrel`, `arch=('x86_64')`, `license`, `depends`, `makedepends`, `source`, checksums, and `build/package` functions.
- Avoid installing into `/usr/local`.
- Validate with `makepkg`, `namcap`, and a clean chroot when available.

## Metadata And Integration

- Install desktop files to `share/applications`.
- Install AppStream metainfo to `share/metainfo`.
- Install icons under `share/icons/hicolor`.
- Run `desktop-file-validate` and `appstreamcli validate`.
- Ensure binaries, resources, schemas, MIME info, systemd user units, udev rules, and polkit rules land in distro-appropriate paths.

## CI And Release

- Use containers or distro-native builders for package checks.
- Keep signing keys outside the repository.
- Store generated packages as CI artifacts and test install/launch in a clean environment.
- Document minimum supported distro versions when dependency versions or toolkit APIs require them.
- Validate graphical packages with native Wayland and X11/XWayland smoke tests when the app uses windowing, input, portals, tray icons, or screen capture.
- Use the `linux-release-validation` skill for full release gates across Flatpak, AppImage, DEB, RPM, and Arch.

## References

- `references/distro-package-examples.md`: compact DEB, RPM, and PKGBUILD skeletons.
