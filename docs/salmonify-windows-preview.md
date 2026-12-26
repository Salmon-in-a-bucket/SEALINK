# SALMONIFY Windows preview: validation checklist

This document describes how to validate the Windows desktop shell and the unsigned portable preview. It is a test build, not a production release.

## Build source

- Branch: `feature/salmonify-windows-theme`
- CI workflow: `SALMONIFY Windows check`
- Expected workflow stages: generated-code preparation, Flutter analysis/tests, Windows release-tree build and portable ZIP packaging.
- Preview artifact: `SALMONIFY-Windows-Portable-Preview-unsigned`

The preview is unsigned. Windows SmartScreen or endpoint protection may display warnings for unsigned executables. Do not treat the preview as a trusted installer, and do not distribute it as a stable release.

## Portable package layout

After extracting the downloaded artifact, the expected layout is:

```text
SALMONIFY/
  SALMONIFY.exe
  app/
    Hiddify.exe
    ...
  data/
    (created on first run)
```

Keep the launcher beside the `app` directory. Moving only `SALMONIFY.exe` will break startup. The `data` directory is intended to keep portable user data separate from application files.

## Manual Windows test checklist

Run these checks in a disposable Windows account or virtual machine. Use non-sensitive test data.

### Startup and window shell

- [ ] The launcher starts the bundled application from the extracted folder.
- [ ] The application opens without a missing-file or runtime error.
- [ ] The title bar displays SALMONIFY branding.
- [ ] Minimize, maximize/restore and close controls work.
- [ ] The window can be resized from each edge and corner.
- [ ] The window can be moved by dragging the title-bar area.
- [ ] The layout remains usable at a narrow window width and after maximizing.

### Appearance and accessibility

- [ ] Light and dark themes render with readable text and controls.
- [ ] Cards, navigation and toolbars do not overlap.
- [ ] Keyboard focus is visible when navigating controls.
- [ ] Tooltips and accessible labels identify icon-only window controls.
- [ ] Text scaling does not clip the title bar or navigation labels.

### Portable data and lifecycle

- [ ] First launch creates the portable data directory.
- [ ] A harmless preference survives closing and reopening the application.
- [ ] Replacing the `app` directory with a newer preview does not overwrite the separate `data` directory.
- [ ] The application exits cleanly and can be started again.
- [ ] Removing the extracted test folder does not affect a separate Hiddify installation or its user data.

### Regression checks

- [ ] Existing profile and settings screens open without layout exceptions.
- [ ] About/version information identifies the SALMONIFY build accurately.
- [ ] The app does not show stale Hiddify release links where a SALMONIFY project link is expected.
- [ ] No uncaught Flutter exception appears during ordinary navigation.

Record the Windows version, display scaling, commit SHA, workflow run URL and exact reproduction steps for every failure. Redact profile links, credentials, IP addresses and personal data from logs and screenshots before sharing them.

## Known release-pipeline gap

The preview workflow validates the portable ZIP only. The separate general Windows release workflow on this branch still contains upstream Hiddify/MSIX packaging steps and Hiddify-named release outputs. Do not use that workflow to publish a SALMONIFY release until its installer, artifact names, signing configuration and release metadata have been reconciled and tested. The preview workflow passing does not validate the installer workflow.

## Release gate

A preview becomes a release candidate only after all of the following are true:

1. CI analysis, tests and Windows packaging pass on the exact candidate commit.
2. The portable package passes the manual checks above on a real Windows environment.
3. Installer install, upgrade, repair and uninstall paths are separately tested; a portable ZIP does not validate installer behavior.
4. App identity, icon, publisher metadata, version and release URLs are verified.
5. The release binaries are signed with the project's trusted signing identity and signature verification succeeds.
6. The release notes clearly identify this as an independent Hiddify-based fork and document its upstream components and licenses.

Until those checks pass, keep the artifact labelled **unsigned preview**.
