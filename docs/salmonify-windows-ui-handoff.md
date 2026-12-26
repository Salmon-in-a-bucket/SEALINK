# SALMONIFY Windows UI - implementation handoff

Start this queue only after the current GitHub Actions CI run has completed. Continue on `feature/salmonify-windows-theme`. Do not push to `main`, merge PRs, or create parallel implementations while CI is running. Keep the branch buildable after each stage.

## Product direction
- Retain the original Hiddify logo artwork; adapt product naming/wordmark to SALMONIFY. Do not invent a replacement fish logo.
- Use the supplied bio background with restrained blur and dark forest-green overlay.
- Use Chappy-inspired glass surfaces: translucent graphite/green panels, consistent radii, subtle borders, mint accents, restrained shadows.
- The personal website tile in About must point to https://salmon-in-a-bucket.github.io/. Keep the SALMONIFY repository URL separate for developer/project references; do not confuse it with the personal Bio site.
- Preserve upstream legal notices, privacy/terms attribution, protocol behavior, VPN functionality, and non-Windows platform appearance unless a change is explicitly Windows-only.

## Ordered stages

### 1. Brand and shell consistency
- Confirm Windows window/taskbar/tray surfaces use the original Hiddify icon artwork with SALMONIFY product naming.
- Keep tray states distinguishable: idle, connecting, connected VPN/proxy/system proxy/router, disconnected/error.
- Check window title, taskbar icon, About wordmark, installer metadata, Start Menu shortcut, and uninstall entry.
- Remove stale upstream product links from SALMONIFY-specific navigation while retaining upstream attribution and legal references.
- The Windows title bar must use the original Hiddify logo asset beside the SALMONIFY wordmark; do not substitute a text monogram.

### 2. Application shell
- Refine Windows navigation rail, title bar, page padding, responsive breakpoints, and resizing.
- Preserve navigation and keyboard accessibility.
- Ensure transparent scaffold surfaces reveal the background without reducing contrast.
- Test light and dark themes; do not force Windows styling on other platforms.

### 3. Home and connection experience
- Rework hierarchy around connection state, primary connect/disconnect action, active profile, and diagnostics.
- Preserve connection, kill-switch, service-mode, and profile-selection logic.
- Apply consistent glass surfaces and focus/hover/pressed/disabled states.
- Test long profile names, small windows, and high DPI.

### 4. Profiles, servers, and settings
- Apply reusable card/tile styles to profiles, proxy groups, server selection, and settings.
- Preserve search, sorting, editing, import/export, QR, and context-menu behavior.
- Keep destructive actions explicit and visually distinct.
- Verify localization and long Russian strings.

### 5. About, help, and polish
- Keep the personal Bio site at https://salmon-in-a-bucket.github.io/ as the personal link.
- Keep the SALMONIFY repository as a separate developer/project reference where appropriate.
- Retain Hiddify Next upstream attribution and required license notices.
- Align dialogs, snackbars, tooltips, menus, empty states, loading and error states.
- Do not alter unrelated upstream reporting mechanisms without auditing them.

### 6. Validation
- Run code generation, formatter, static analysis, and Flutter tests.
- Run Windows release validation and installer build.
- In a clean Windows VM, test light/dark themes, 100/125/150/200% scaling, narrow/wide windows, tray states, first install, same-directory upgrade, blocked coexistence with a foreign Hiddify service, uninstall, and profile associations.
- Report exactly which checks passed, failed, or were not run. Never claim a VM test unless performed.

## Completion rule
Complete as much of each stage as possible before handing control back. Do not stop after a trivial edit. If blocked, document the blocker and continue with independent work. Never weaken VPN/service safety checks to make the UI appear complete.
