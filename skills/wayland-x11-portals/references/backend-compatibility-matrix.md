# Backend Compatibility Matrix

Use this matrix to plan and classify Linux desktop behavior. It is a testing guide, not a promise that every compositor implements every extension.

## Baseline Environments

- GNOME Wayland: primary modern GTK/libadwaita target and common Flatpak environment.
- KDE Plasma Wayland: primary Qt/KDE target and important cross-toolkit validation environment.
- wlroots Wayland: Hyprland, Niri, Sway, river, and similar compositors; test separately for compositor protocol differences.
- X11 session: legacy and enterprise-compatible target.
- XWayland on Wayland: fallback path for X11-only apps under Wayland compositors.

## Feature Expectations

| Feature | Native Wayland | XWayland | X11 |
| --- | --- | --- | --- |
| Ordinary windows | Toolkit-supported | Usually supported | Supported |
| Window positioning | Restricted by compositor | Similar restrictions under Wayland host | More app-controlled |
| Global shortcuts | Portal/compositor-specific | Often limited | X grabs may work |
| Screen capture | Portal or compositor protocol | Portal usually preferred | Direct X APIs may work |
| Clipboard | Toolkit/compositor mediated | Usually works with bridge | Toolkit/X selections |
| Drag/drop | Toolkit/compositor mediated | Bridge-sensitive | Toolkit/X DND |
| Tray/status icons | DE/protocol dependent | DE/protocol dependent | More common legacy support |
| Decorations | Toolkit CSD or libdecor | X decorations through host behavior | Server or client-side |
| Fractional scaling | Compositor/toolkit-specific | Can be blurry or scaled | Toolkit-specific |
| Input methods | Toolkit/compositor-specific | Bridge-sensitive | XIM/IBus/Fcitx paths |

## Required Smoke Matrix

- Local build: run once with native Wayland and once with X11/XWayland when the toolkit supports it.
- Flatpak: validate `--socket=wayland` and `--socket=fallback-x11` for Wayland-capable apps.
- AppImage: verify platform plugins and display libraries are present without bundling compositor/system-owned components.
- GUI tests: use real sessions for portals, tray icons, screen capture, drag/drop, global shortcuts, window placement, and input methods.

## Classification Rules

- If it fails only under native Wayland, classify as Wayland/compositor/portal behavior before treating it as a generic app bug.
- If it fails only under XWayland, check toolkit backend selection, XWayland availability, scaling, clipboard, and X11 plugin dependencies.
- If it fails only in Flatpak, check portals and permissions before changing app code.
- If it fails only under wlroots, identify whether the feature depends on a GNOME/KDE-specific portal backend or compositor protocol.
