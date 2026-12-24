# Security Policy

Maintained by **Daniel G. Cosenza from FNX Labs**.

## Supported Versions

Only the latest daily build of `dgcosenza/ignis` on Debian 13 (`trixie-slim`) + active Node.js LTS is actively maintained and receives automated security rebuilds.

## Automated Vulnerability Scanning

Every build in GitHub Actions enforces:
- `npm audit --audit-level=low` = **0 vulnerabilities** on both client and production server dependencies.
- **Trivy** (`--ignore-unfixed`, all severities `UNKNOWN,LOW,MEDIUM,HIGH,CRITICAL`) hard gate + full report artifact + SARIF upload to GitHub Code Scanning.
- **Grype** (`--only-fixed --fail-on negligible`, all severities) hard gate on Syft SPDX SBOM + report artifact.
- **Syft** SPDX and CycloneDX SBOM generation and Cosign attestation.
- **SLSA Build L3** provenance attestation via `actions/attest-build-provenance`.

Daily scheduled builds run with `--no-cache` and upgrade all Debian 13 packages at build time.

## Reporting a Vulnerability

- **Container packaging or CI issues:** Open a private security advisory via GitHub Security Advisories on [`dgcosenza/ignis-docker`](https://github.com/dgcosenza/ignis-docker/security/advisories/new).
- **Ignis application issues:** Open a private security advisory on [`dgcosenza/ignis`](https://github.com/dgcosenza/ignis/security/advisories/new).
