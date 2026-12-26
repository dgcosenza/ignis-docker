# Changelog

Maintained by **Daniel G. Cosenza from FNX Labs**.

All notable changes to the `dgcosenza/ignis` hardened container image are documented in this file.

<!-- changelog:auto -->

## [1.0.2-f33a6dae] — 2026-12-26

### Automated Daily Build
- Verified components: Ignis `1.0.2 (f33a6dae)`, Node.js LTS `26.15.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - Upstream dgcosenza/ignis published v1.0.3 (pinned build remains on v1.0.2 until updated).
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/ignis@sha256:83aa8be638d4dc839f82332cbd7b8e4601b999555680c53334067cfad5654c61` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [1.0.2-f33a6dae] — 2026-12-25

### Automated Daily Build
- Verified components: Ignis `1.0.2 (f33a6dae)`, Node.js LTS `26.15.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/ignis@sha256:48a32e60643e356b04992f848f2a0d32f53c20c989550ad84e5e25f47facf4a1` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [1.0.2-f33a6dae] — 2026-12-24

### Automated Daily Build
- Verified components: Ignis `1.0.2 (f33a6dae)`, Node.js LTS `26.15.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - Ignis commit updated from dfb4ffac to f33a6dae.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/ignis@sha256:f4c207ccb439cbb8faf4691733bbbce6d9b1f5b7e7049c8b230d024cc6751b60` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
---

---

## [1.0.0] — 2026-12-24

### Initial Release
- Initial hardened Debian 13 (`trixie-slim`) + Node.js 26 LTS multi-arch (`linux/amd64`, `linux/arm64`) build of [`dgcosenza/ignis`](https://github.com/dgcosenza/ignis) `v1.0.0`.
- Rootless runtime (`USER node`, UID/GID `1000:1000`), `tini` PID 1, dependency-free Node `/app/healthcheck.js`, flattened `scratch` rootfs (`100%` Dive efficiency).
- Zero-vulnerability gates (`npm audit`, Trivy, Grype on Syft SPDX SBOM), Cosign OIDC signing, SPDX + CycloneDX SBOM attestations, and SLSA Build L3 provenance across Docker Hub, GHCR, and GitLab Container Registry.
