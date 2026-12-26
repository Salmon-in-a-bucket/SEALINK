# SALMONIFY Windows build-input and core provenance audit

Status: the Windows preview now downloads a versioned core release asset and verifies its SHA-256 before extraction. Source-to-binary attestation and Windows runtime validation remain outstanding.

## Windows preview input pin

The Windows build uses:

- Core release: `hiddify-core v6.2.1`
- Asset: `hiddify-lib-windows-amd64.tar.gz`
- Release URL: `https://github.com/hiddify/hiddify-core/releases/download/v6.2.1/hiddify-lib-windows-amd64.tar.gz`
- Published SHA-256: `ac8a029bc76f9b753e758e910ea4e7e485b98aa1cd6b63e253b359449d32636f`

The `windows-libs` Make target downloads the asset to a temporary file, verifies it with `sha256sum -c`, and only then extracts it. A changed or corrupted asset fails the build rather than silently changing the packaged core. The digest is stored next to the versioned URL in the Makefile and must be updated deliberately when `core.version` changes.

## Remaining provenance limitation

The repository also pins `hiddify-core` as a Git submodule at commit `ee3bb22b663f6c665ed961e4c03bd2ed3a6019b2`. The Windows preview consumes the published v6.2.1 binary asset, not a binary built from that submodule checkout.

The checksum makes the downloaded Windows asset reproducible and verifiable, but it does not by itself prove which source commit produced that binary. Therefore:

- the static service-isolation review of the pinned submodule is not yet a source-to-binary audit of the packaged v6.2.1 library;
- a release asset could be replaced only by changing its digest in a reviewed repository commit, which makes the change visible in code review;
- the source commit/build provenance for the published v6.2.1 binary still needs to be established before making a claim that the exact packaged binary matches the reviewed source.

## Required follow-up before a production installer

1. Establish the exact source commit and build process used for the v6.2.1 Windows library, or build the library from a reviewed, pinned source commit.
2. Keep the asset URL and SHA-256 pinned together; update both only as a reviewed dependency change.
3. Record the core version, URL and verified digest in the Windows workflow summary and release metadata.
4. Review the exact core source corresponding to the packaged binary for Windows service identity, data ownership, endpoint and lifecycle behavior.
5. Complete install, upgrade, repair and uninstall tests on Windows before enabling the installer.

## Current decision

The Windows preview no longer depends on the moving `draft` release asset. It still produces an unsigned portable ZIP, not the requested installer. The core binary's source provenance, Windows lifecycle integration and actual Windows runtime behavior remain unverified.