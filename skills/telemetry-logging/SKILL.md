---
name: telemetry-logging
description: Use when adding or inspecting Linux desktop runtime logging, GLib logs, Qt logging categories, journald, stderr diagnostics, coredumps, or feature-level telemetry.
---

# Telemetry And Logging

Use this skill to add lightweight Linux desktop observability without turning the app into a noisy log stream.

## Guidelines

- Log high-signal lifecycle and user action boundaries.
- Keep debug logs behind environment flags or toolkit logging categories.
- Never log secrets, auth tokens, private document contents, or raw personal data.
- Prefer structured categories where the toolkit supports them.

## GTK / GLib

- Use GLib logging domains or language binding equivalents.
- Use `G_MESSAGES_DEBUG=all` or targeted domains for local debugging.
- Surface recoverable errors in UI and logs separately.

## Qt

- Use `QLoggingCategory` for feature areas.
- Use `QT_LOGGING_RULES` to enable targeted categories.
- Use `QT_DEBUG_PLUGINS=1` for platform plugin and deployment issues.

## System Logs

- Use `journalctl --user` for systemd user services and portal issues.
- Use `coredumpctl` for crashes when systemd-coredump is available.
- Use Flatpak logs and portal service logs for sandbox behavior.

## Workflow

1. Identify the behavior that needs observability.
2. Add the smallest stable logging point.
3. Build and run with `build-run-debug`.
4. Exercise the relevant action.
5. Verify the log can be filtered by process, category, subsystem, or domain.
6. Remove temporary noisy logs before finishing.

## Output Expectations

State what was instrumented, how logs are filtered, whether the expected event fired, and what noisy diagnostics were removed or gated.
