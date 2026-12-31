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

## Current preview pipeline status

The SALMONIFY Windows check workflow builds both an unsigned portable ZIP and an unsigned Inno Setup EXE preview. The CI run associated with commit `9df153e21cff6fe358093d0ff90d08c42904e7dd` completed code generation, Flutter analysis, Flutter tests, Windows release build, portable packaging and installer compilation successfully.

This confirms that the installer can be compiled and packaged in CI. It does not confirm that setup, upgrade, repair or uninstall works on a real Windows installation. Those lifecycle checks remain a separate release gate. The general upstream Windows release workflow and Microsoft Store/MSIX identity must not be treated as the SALMONIFY preview pipeline.



## Build-input provenance audit

The Windows preview now downloads the versioned Hiddify core `v6.2.1` asset and verifies its SHA-256 before extraction. This removes the moving `draft` dependency, but does not yet establish source-to-binary provenance. See [the Windows build-input and core provenance audit](salmonify-windows-build-provenance-audit.md) before treating the preview as a production candidate.

## Windows identity audit

The Windows shell and the installer identities are separate layers. The current portable preview deliberately keeps the Flutter runner executable named `Hiddify.exe` inside `app/`; the top-level `SALMONIFY.exe` launcher starts that exact path. This avoids breaking the existing Flutter/CMake output and launcher contract. Do not rename the inner executable unless the CMake target, launcher path, packaging scripts and validation checks are changed together.

The visible application window, app title, About page, system-tray tooltip, mutex/window lookup identity and Windows executable version-resource fields now use SALMONIFY branding. The version resource keeps `OriginalFilename=Hiddify.exe`, because that is still the actual inner executable filename. The launcher continues to use the shared Windows app icon asset at `windows/runner/resources/app_icon.ico`; a separate SALMONIFY icon asset has not yet been introduced.

The general installer pipeline is not yet a SALMONIFY release pipeline:

- `windows/packaging/exe/make_config.yaml` still defines Hiddify as the setup display name and publisher, and uses the upstream Hiddify publisher URL and install directory.
- `windows/packaging/msix/make_config.yaml` still carries the Hiddify Store display name, publisher display name, package identity, execution alias and protocol activation identity. These values are coupled to the Microsoft Partner Center product identity and signing publisher; changing them blindly can make an MSIX un-installable or un-publishable.
- `.github/workflows/build-windows.yml` still collects artifacts under Hiddify filenames. The preview workflow is separate and does not exercise this installer/signing path.

The EXE installer config also reuses the upstream `app_id` and the upstream Hiddify install directory. Treat this as a separate-installation blocker: until a SALMONIFY-specific installer identity is assigned and tested, an EXE setup could be mistaken for an upgrade or removal of an existing Hiddify installation. Do not run that installer against a machine with Hiddify installed as a test shortcut.

Before enabling installer releases, decide whether SALMONIFY will have its own Microsoft Store product identity and trusted signing publisher. Then update the installer metadata, package identity, file associations, execution alias, output names, release URLs and signing workflow as one reviewed change. Until that is done, use only the clearly labelled unsigned portable preview for controlled testing.


## Target distribution: one Windows installer EXE

The intended end-user download is a single file: `SALMONIFY-Setup-x64.exe`. The user should download it, run the setup wizard, and receive a normal installed SALMONIFY application with its required application files bundled, a Start Menu entry, an optional desktop shortcut, and a normal uninstall entry. The user must not need to download Flutter, install developer tools, unpack a ZIP manually, or copy runtime files by hand.

This means a self-contained installer, not a claim that the entire Flutter application can be reduced to one standalone executable. The installed application may consist of several files under its installation directory; the installer is the single download.

The current SALMONIFY Windows check CI does produce an unsigned installer preview artifact named `SALMONIFY-Setup-x64-unsigned-preview`, in addition to the portable ZIP. Its successful compilation is not proof of safe runtime lifecycle behavior. The Inno Setup template and service integration still require real Windows validation of first install, same-directory upgrade, blocked coexistence with an independently installed Hiddify client, and uninstall. Keep the artifact labelled unsigned preview until those checks pass.

The intended installer should use a unique SALMONIFY AppId and install directory so it can coexist with Hiddify. It should not claim a Microsoft Store identity or trusted publisher signature that the project does not own. Until signing is configured, any setup build must be clearly labelled unsigned preview and must not be presented as a production release.

## Release gate

A preview becomes a release candidate only after all of the following are true:

1. CI analysis, tests and Windows packaging pass on the exact candidate commit.
2. The portable package passes the manual checks above on a real Windows environment.
3. Installer install, upgrade, repair and uninstall paths are separately tested; a portable ZIP does not validate installer behavior.
4. App identity, icon, publisher metadata, version and release URLs are verified.
5. The release binaries are signed with the project's trusted signing identity and signature verification succeeds.
6. The release notes clearly identify this as an independent Hiddify-based fork and document its upstream components and licenses.

Until those checks pass, keep the artifact labelled **unsigned preview**.




A deeper audit of the pinned Windows service implementation is recorded in [SALMONIFY Windows service-isolation audit](salmonify-windows-service-isolation.md). It confirms that unique installer metadata alone is insufficient for side-by-side installation: the core currently shares a machine-wide service identity, control endpoint and ProgramData state with Hiddify.

## Installer script safety findings

A source review of `windows/packaging/exe/inno_setup.sas` found additional Hiddify-coupled behavior beyond the visible setup metadata:

- The installer removes legacy `{app}\\core` and `HiddifyCli.exe` paths during installation. These paths must be checked against the actual SALMONIFY package layout before any reuse.
- It registers the `.ovpn`, `.conf` and `.zip` open-with association under the Hiddify profile ProgID. SALMONIFY must use a distinct ProgID and must not overwrite Hiddify's association keys.
- Its uninstall section deletes `%AppData%\\Hiddify`, which is user data owned by the upstream application. A SALMONIFY uninstaller must never delete that directory.
- Its uninstall code inspects, stops and deletes the `HiddifyAdminBG` service, removes the Hiddify VPN Service directory and edits the shared Hiddify AdminBgService app-path marker. Its setup initialization also stops the legacy `HiddifyTunnelService`. These operations are not safe to copy into a side-by-side SALMONIFY installer.

The service lifecycle must be traced through the actual bundled core before deciding whether SALMONIFY needs its own service identity or whether a shared service is intentionally supported. Until that dependency is mapped, do not rename service identifiers speculatively and do not ship an installer that stops or deletes upstream Hiddify services. A safe installer requires explicit ownership checks for every service, registry key, file association and data directory it changes.

This review is static source inspection only. No installer was built or executed, and no Windows install/upgrade/uninstall test has been performed.


## SALMONIFY installer preview pipeline

The Windows check workflow now also attempts to compile an unsigned Inno Setup installer and publish it as the `SALMONIFY-Setup-x64-unsigned-preview` artifact. The setup uses a unique SALMONIFY AppId, publisher label, install directory and file-association ProgID.

The bundled upstream core still has a shared Hiddify Windows service identity. To avoid replacing an existing Hiddify installation, first-time setup is blocked when that service is owned by a different application directory. An update is permitted only when the existing service ownership marker points to the same SALMONIFY install directory. The installer does not delete the upstream `%AppData%\\Hiddify` directory and does not remove the legacy Hiddify tunnel service during setup.

This is an unsigned preview. CI compilation does not replace Windows VM testing of first install, same-directory upgrade, blocked second installation, uninstall, profile associations and service ownership. It is not yet a production installer.


## SALMONIFY visual identity

The SALMONIFY Windows adaptation retains the original Hiddify logo artwork and adapts the product naming to SALMONIFY. The logo mark itself is not replaced with a newly invented fish symbol. The application title and About-page wordmark identify the fork as SALMONIFY.

The Windows interface uses the supplied bio background, blurred and darkened with a forest-green overlay; panels use translucent graphite-green surfaces, rounded corners and soft mint accents. The desktop navigation rail and settings tiles use the same glass treatment.

The personal website link in the About page must point to the user's Bio site at https://salmon-in-a-bucket.github.io/. Keep the SALMONIFY GitHub repository as a separate developer/project reference where appropriate. Hiddify Next remains credited as the upstream project; inherited legal and licensing references remain attributed to their original owners.
