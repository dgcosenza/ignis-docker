# Changelog

Maintained by **Daniel G. Cosenza from FNX Labs**.

All notable changes to the `dgcosenza/ignis` hardened container image are documented in this file.

<!-- changelog:auto -->

---

## [1.0.0] — 2026-12-24

### Initial Release
- Initial hardened Debian 13 (`trixie-slim`) + Node.js 26 LTS multi-arch (`linux/amd64`, `linux/arm64`) build of [`dgcosenza/ignis`](https://github.com/dgcosenza/ignis) `v1.0.0`.
- Rootless runtime (`USER node`, UID/GID `1000:1000`), `tini` PID 1, dependency-free Node `/app/healthcheck.js`, flattened `scratch` rootfs (`100%` Dive efficiency).
- Zero-vulnerability gates (`npm audit`, Trivy, Grype on Syft SPDX SBOM), Cosign OIDC signing, SPDX + CycloneDX SBOM attestations, and SLSA Build L3 provenance across Docker Hub, GHCR, and GitLab Container Registry.
