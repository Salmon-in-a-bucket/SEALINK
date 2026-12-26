# SALMONIFY Windows build-input and core provenance audit

Status: static workflow and build-script audit. No Windows installer or core binary was executed or inspected in this audit.

## Finding: the Windows preview does not build its core from the pinned submodule

The repository pins `hiddify-core` as a Git submodule at commit `ee3bb22b663f6c665ed961e4c03bd2ed3a6019b2`. However, the Windows CI path does not compile the Windows core from that checkout.

The current path is:

1. `.github/workflows/salmonify-windows-check.yml` sets `CHANNEL=dev` for the `windows-build` job.
2. `.github/actions/setup-flutter/action.yml` runs `make windows-prepare`.
3. `windows-prepare` depends on `windows-libs`.
4. `Makefile` sets `CORE_URL` to `https://github.com/hiddify/hiddify-core/releases/download/draft` whenever `CHANNEL` is not `prod`.
5. `windows-libs` downloads `hiddify-lib-windows-amd64.tar.gz` from that moving `draft` release and extracts it into `hiddify-core/bin`.

The configured `core.version=6.2.1` in `dependencies.properties` is used in the production branch of the Makefile URL, but it does not pin the core archive used by the current dev preview workflow.

## Why this matters

- The source-level service audit describes the pinned submodule source, not necessarily the exact core binary embedded in the current Windows preview.
- A moving `draft` asset can change without a commit in SEALINK. Re-running the same app commit may therefore package a different core binary.
- The current preview is not fully reproducible from its Git commit alone.
- The core service identities, data paths and control endpoint must be audited against the exact source revision used to build the downloaded archive before making any installation or coexistence claim.

This is an additional release blocker. It does not invalidate the static findings about the pinned source; it limits what those findings prove about the packaged binary.

## Required changes before a production installer

1. Choose and pin an exact core source commit and build the Windows core artifact from that source, or consume an immutable, verified release asset with a recorded checksum and provenance.
2. Make the Windows build record the core source commit, artifact URL, version and SHA-256 in its build summary and release metadata.
3. Ensure the source used for the service-isolation review is exactly the source used to produce the packaged core binaries.
4. Keep the app and core changes coordinated. Do not patch only the service name or installer metadata: service identity, service executable directory, protected ProgramData state, local control endpoint and lifecycle ownership must agree.
5. Add CI checks that fail if a production build resolves a mutable `draft` asset or if the packaged core provenance is missing.
6. Only after provenance is deterministic should the dedicated SALMONIFY service-isolation implementation and its Windows lifecycle integration tests proceed.

## Current decision

- Do not use the current moving `draft` core asset as the basis for a production installer.
- Do not claim that the pinned-source service audit proves the runtime binary is isolated.
- Do not enable the upstream Inno Setup template for SALMONIFY.
- Continue to label the existing artifact as an unsigned portable preview, not a production installer.
