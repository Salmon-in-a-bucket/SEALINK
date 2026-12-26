# SALMONIFY Windows service-isolation audit

Status: static source audit; no service, installer or Windows runtime was executed.

## Scope and pinned upstream source

The SEALINK repository pins `hiddify-core` as a Git submodule at:

- Repository: `hiddify/hiddify-core`
- Commit: `ee3bb22b663f6c665ed961e4c03bd2ed3a6019b2`
- Relevant implementation: `v2/hcore/adminbgservice/platform_service.go`, `secret.go`, `app_removed.go`, `service_files_windows.go` and `service_directory_windows.go`.

This audit concerns Windows installation ownership and coexistence. It does not change VPN, routing, proxy or firewall behavior.

## Confirmed shared machine-wide identities

The pinned core currently uses fixed Hiddify identities:

| Resource | Current upstream identity |
|---|---|
| Windows service key | `HiddifyAdminBG` |
| Service display name | `Hiddify VPN` |
| Local control API port | `18020` |
| Service binary directory | `%ProgramFiles%\\Hiddify VPN Service` |
| Control data directory | `%ProgramData%\\Hiddify\\AdminBgService` |
| Legacy control data directory | `%ProgramData%\\Hiddify\\TunnelService` |
| App ownership marker | `app.path` inside the control data directory |
| Build stamp / control secret / certificate | Stored in that same control data directory |

The core's `controlDataDir()` supports environment overrides, but its Windows service is installed as a machine service and later starts independently of the interactive app process. Setting a process-only environment variable in the installer is therefore not, by itself, proof that the service will use an isolated directory. The service's actual environment and lifetime must be designed and tested explicitly.

## Why changing only the Inno Setup script is unsafe

The service implementation is not merely an optional installer cleanup step:

1. `osServiceName()` returns the fixed service key `HiddifyAdminBG`.
2. `StartAdminBgService("install")` checks the existing service. If it is running, the core stops it, uninstalls it and installs its own service. Two app installations therefore compete for one machine-wide service identity.
3. The service executable copy uses the fixed `Hiddify VPN Service` directory under Program Files.
4. The control API listens on the fixed local port `18020`.
5. The control secret, certificate, build stamp and `app.path` ownership marker share the Hiddify ProgramData directory.
6. The service watches the single recorded app path. Its self-removal logic can uninstall the shared service when that recorded app disappears.

Consequently, a SALMONIFY installer with a unique AppId and install directory would still not provide genuine side-by-side isolation. It could share, replace or remove Hiddify's service and shared control state. Conversely, blindly changing only the service name could leave collisions in the port, ProgramData state, service-copy directory and machine-wide firewall ownership.

## Required architecture before a side-by-side installer

A proper side-by-side implementation requires a separately maintained and pinned core build with a complete identity/ownership design. At minimum, the design must cover:

- a unique Windows service key and display name;
- a unique protected ProgramData directory for service state, secret, certificate, build stamp and app ownership marker;
- a unique service binary directory under Program Files;
- a distinct local control endpoint, with the app and service configured to use the same endpoint;
- explicit install, update, repair and uninstall ownership rules;
- a documented policy for machine-wide firewall and tunnel state when both clients are installed or run;
- tests proving that installing, updating, starting, stopping and uninstalling SALMONIFY never stops, replaces or deletes Hiddify-owned resources, and vice versa.

The last item is a host-level integration concern: separate service names do not automatically make two VPN clients' machine-wide network state independent. Do not claim coexistence until those tests pass.

## Current release decision

- Do not enable the existing upstream Inno Setup template for SALMONIFY.
- Do not create an installer that silently replaces Hiddify or shares its service state.
- Keep the existing portable preview labelled unsigned and experimental; do not describe it as an isolated installed product.
- Do not change the pinned upstream submodule or invent new service identities as a one-file patch. A dedicated core fork and coordinated application changes are required.
- Do not publish a production installer until service isolation, installer lifecycle, signing and real Windows testing are complete.

This is a static audit of the pinned source. It is not evidence that coexistence has been tested on Windows.
