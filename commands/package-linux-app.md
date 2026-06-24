# /package-linux-app

Prepare or validate Linux package outputs for distro-native packages, Flatpak, and AppImage.

## Arguments

- `format`: `deb`, `rpm`, `arch`, `flatpak`, `appimage`, or `all` (optional, default: `all`)
- `app_id`: reverse-DNS app ID (optional)
- `version`: release version hint (optional)
- `mode`: `scaffold`, `validate`, or `build` (optional, default: `validate`)

## Workflow

1. Inspect the build system, install rules, desktop file, AppStream metadata, icons, dependencies, and existing packaging files.
2. For DEB/RPM/Arch, map dependencies by distro family and keep install paths distro-compliant.
3. For DEB/RPM/Arch, use clean build/install validation where practical: `dpkg-buildpackage`/`lintian`, `rpmbuild` or `mock`/`rpmlint`, and `makepkg`/`namcap`.
4. For Flatpak, validate runtime, SDK, modules, `id`, exported file names, portals, and finish-args.
5. For AppImage, validate AppDir contents, relocatability, bundled libraries, Qt/GTK plugins, FUSE-less behavior, and clean-system compatibility.
6. Run or recommend the smallest concrete validators available locally.

## Guardrails

- Do not bundle system libraries in distro packages.
- Do not over-broaden Flatpak permissions.
- Do not claim Flathub readiness without AppStream, icon, screenshot, and permission checks.
- Do not claim release readiness without install-and-launch smoke coverage for the target package formats.
