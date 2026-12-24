# Changelog

Maintained by **Daniel G. Cosenza from FNX Labs**.

All notable changes to the `dgcosenza/ignis` hardened container image are documented in this file.

<!-- changelog:auto -->

## [1.0.0-8374d097] — 2026-12-24

### Automated Daily Build
- Verified components: Ignis `1.0.0 (8374d097)`, Node.js LTS `26.15.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/ignis@sha256:3ef65fdd92fc82c00a559f3f54508322fc35c47ddd7d60d9d67e3a83013aec16` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

---

## [1.0.0] — 2026-12-24

### Initial Release
- Initial hardened Debian 13 (`trixie-slim`) + Node.js 26 LTS multi-arch (`linux/amd64`, `linux/arm64`) build of [`dgcosenza/ignis`](https://github.com/dgcosenza/ignis) `v1.0.0`.
- Rootless runtime (`USER node`, UID/GID `1000:1000`), `tini` PID 1, dependency-free Node `/app/healthcheck.js`, flattened `scratch` rootfs (`100%` Dive efficiency).
- Zero-vulnerability gates (`npm audit`, Trivy, Grype on Syft SPDX SBOM), Cosign OIDC signing, SPDX + CycloneDX SBOM attestations, and SLSA Build L3 provenance across Docker Hub, GHCR, and GitLab Container Registry.
