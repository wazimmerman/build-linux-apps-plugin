# GTK Runtime Debugging

Use this when GTK behavior changes by backend, sandbox, compositor, or package format.

## Backend Selection

- `GDK_BACKEND=wayland` forces native Wayland when supported.
- `GDK_BACKEND=x11` forces X11 or XWayland when available.
- `GDK_BACKEND=wayland,x11,*` can test fallback ordering without hard-failing on the first unavailable backend.
- Check `XDG_SESSION_TYPE`, `WAYLAND_DISPLAY`, and `DISPLAY` before classifying a failure.

## Useful Debug Variables

- `GDK_DEBUG=portals`: portal behavior.
- `GDK_DEBUG=clipboard,dnd`: clipboard and drag/drop.
- `GDK_DEBUG=gl-opengl,gl-gles`: GL renderer selection when available.
- `GTK_DEBUG=interactive`: GTK Inspector.
- `GTK_DEBUG=actions,builder,css,layout,accessibility`: focused GTK diagnostics.
- `GSK_RENDERER=gl|vulkan|cairo`: renderer isolation.

## Packaging Checks

- Confirm schemas are compiled or installed correctly.
- Confirm GResource paths are used for bundled UI, CSS, icons, and assets.
- Confirm desktop file, AppStream ID, icon name, DBus name, and Flatpak ID are aligned.
- In Flatpak, prefer portals and narrow permissions over direct host filesystem access.

## Backend Smoke Tests

- Launch under native Wayland.
- Launch under X11 or XWayland.
- Check file chooser, URI opening, notifications, clipboard, drag/drop, scaling, keyboard navigation, and screen capture if the app uses them.
- Test wlroots separately when target users include Hyprland, Niri, Sway, river, or similar compositors.
