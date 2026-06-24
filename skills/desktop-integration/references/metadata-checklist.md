# Desktop / AppStream / MIME Metadata Checklist

## Desktop File

- `Type=Application`
- `Name`, `Comment`, `Exec`, `Icon`, `Categories`
- `StartupWMClass` only when needed and accurate
- `MimeType` when the app handles files
- `DBusActivatable=true` only when DBus activation is implemented

Validate with `desktop-file-validate`.

## AppStream

- Reverse-DNS component ID.
- Summary and description.
- Launchable desktop ID.
- Metadata license and project license.
- Screenshots for store distribution.
- Releases when publishing to app stores.

Validate with `appstreamcli validate`.

## Icons

- Install scalable SVG or standard raster sizes under `hicolor`.
- Icon name should match the app ID when possible.
- Avoid absolute icon paths in desktop files.

## MIME And Protocols

- Install MIME XML for file types.
- Add desktop file `MimeType` entries.
- Run package-manager MIME cache updates when the target packaging format expects it.
- Test with `xdg-mime query default`.
