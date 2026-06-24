---
name: linux-release-validation
description: Use when validating Linux desktop app releases, clean-environment builds, Flatpak Builder outputs, AppImage compatibility, DEB/RPM/Arch package checks, install-and-launch smoke tests, metadata gates, CI release workflows, or release artifacts.
---

# Linux Release Validation

Use this skill when the question is whether a Linux desktop app is ready to ship. Validate source, packages, metadata, sandbox behavior, install paths, launch behavior, and backend compatibility in clean environments.

## Read First

- Identify release formats: Flatpak, AppImage, DEB, RPM, Arch package, tarball, or project-specific installer.
- Identify build system, app ID, desktop file, AppStream metainfo, icon name, runtime dependencies, native dependencies, and supported distro window.
- Inspect existing CI workflows, release scripts, packaging files, Flatpak manifests, AppImage tooling, and container/chroot builders.
- Keep signing keys, upload tokens, Flathub credentials, and distro credentials outside the repository.

## Validation Gates

- Metadata: `desktop-file-validate`, `appstreamcli validate`, icon lookup, stable app ID, metainfo screenshots/releases/content rating when relevant.
- Package build: `flatpak-builder`, `dpkg-buildpackage`, `lintian`, `rpmbuild`, `mock`, `rpmlint`, `makepkg`, `namcap`, `linuxdeploy`, or `appimagetool` depending on format.
- Install smoke: install into a clean profile/container/VM where practical, launch from terminal and desktop file, and verify logs.
- Runtime smoke: open/save, notifications, URI opening, secrets, audio, GPU, network, printing, camera, screen capture, MIME/protocol handlers, and any declared permissions.
- Display smoke: native Wayland, X11 or XWayland fallback, GNOME, KDE, and wlroots when backend-sensitive features changed.

## CI Guidance

- Use distro-native builders for distro packages: `sbuild`/`pbuilder` for Debian family, `mock` for Fedora/RHEL, clean chroot for Arch.
- Use containers for build/lint stages, but use real sessions or VMs for portal, compositor, tray, drag/drop, global shortcut, screen capture, and window placement tests.
- Store generated packages and logs as CI artifacts.
- Fail release CI on metadata validation errors, missing installed files, broken launch commands, and overbroad permissions that are not justified.

## Output Expectations

Report the release formats checked, clean environment used, validators run, backend/session coverage, permission findings, artifact paths, and the remaining risk if a validator is unavailable locally.

## Reference

Use `references/ci-release-matrix.md` for concrete CI and clean-environment coverage.
