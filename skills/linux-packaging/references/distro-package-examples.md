# DEB / RPM / PKGBUILD Examples

Use these as patterns, not universal files. Package names and dependency names differ by distro and release.

## Debian

- `debian/control`: source package, build deps, binary package deps.
- `debian/rules`: usually a short debhelper file.
- `debian/install`: install built artifacts when upstream install rules are incomplete.
- `debian/copyright`: machine-readable license metadata.
- Validate with `dpkg-buildpackage` and `lintian`.

## RPM

- `.spec`: `Name`, `Version`, `Release`, `Summary`, `License`, `Source`, `BuildRequires`, `Requires`, `%prep`, `%build`, `%install`, `%check`, `%files`.
- Prefer distro macros such as `%meson`, `%cmake`, `%meson_build`, `%cmake_build`, `%meson_install`, and `%cmake_install`.
- Validate with `rpmbuild`, `mock`, and `rpmlint`.

## Arch

- `PKGBUILD`: `pkgname`, `pkgver`, `pkgrel`, `arch=('x86_64')`, `license`, `depends`, `makedepends`, `source`, checksums, `build()`, `check()`, `package()`.
- Avoid `/usr/local`.
- Validate with `makepkg`, `namcap`, and a clean chroot when practical.
