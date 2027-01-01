# Ignis - Hardened Debian 13 (trixie) / Node.js LTS Image

[![Daily CI](https://github.com/dgcosenza/ignis-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/ignis-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/ignis-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/ignis-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/ignis-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/ignis-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/ignis-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/ignis-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/ignis-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/ignis-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/ignis-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/ignis-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18663/badge)](https://www.bestpractices.dev/projects/18663)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fignis%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/ignis-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fignis%2Fsupply-chain.json)](https://github.com/dgcosenza/ignis-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fignis%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/ignis-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/ignis-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/ignis-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/ignis-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/ignis-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/ignis-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/ignis-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/ignis-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/ignis-docker?label=version&logo=github)](https://github.com/dgcosenza/ignis-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/ignis-docker?label=released&logo=github)](https://github.com/dgcosenza/ignis-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/ignis-docker?logo=github)](https://github.com/dgcosenza/ignis-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/ignis?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/ignis)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/ignis/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/ignis)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/ignis-docker/pkgs/container/ignis)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/ignis-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/ignis/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/ignis-docker?logo=github)](https://github.com/dgcosenza/ignis-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Cloud, Docs & Files):** FNX Labs self-hosted categorized application dashboard and startpage (Flame drop-in) with Argon2id authentication, SQLite storage, and Midnight themes.

A hardened, rootless, multi-arch container image for **[Ignis](https://github.com/dgcosenza/ignis)** - a self-hosted startpage and categorized application dashboard forked from Flame-Revamped - built on **Debian 13 (`trixie-slim`)** and **Node.js LTS**, maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/ignis`](https://hub.docker.com/r/dgcosenza/ignis)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/ignis`](https://github.com/dgcosenza/ignis-docker/pkgs/container/ignis) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/ignis`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Container Packaging Repository:** [`dgcosenza/ignis-docker`](https://github.com/dgcosenza/ignis-docker)
- **Application Source Repository:** [`dgcosenza/ignis`](https://github.com/dgcosenza/ignis) (forked from [`AlexStapleton/Flame-Revamped`](https://github.com/AlexStapleton/Flame-Revamped) / [`pawelmalak/flame`](https://github.com/pawelmalak/flame))
- **License:** MIT

---

## Overview

`dgcosenza/ignis`, maintained by **Daniel G. Cosenza from FNX Labs**, builds a commit-pinned release of [`dgcosenza/ignis`](https://github.com/dgcosenza/ignis) on **Debian 13 (`trixie-slim`)** + **Node.js 26 LTS**:

- **Categorized Applications & Uniform Tiles:** Native `AppCategory` groups with drag-and-drop management, visibility controls, full search matching, and `ResizeObserver`-synchronized uniform tile heights.
- **Built-In Midnight Collection & Dynamic Theme Engine:** Ships with the 10-theme Midnight Collection (`ignis-midnight`, `midnight-arctic`, `midnight-jade`, `midnight-emerald`, `midnight-amber`, `midnight-ember`, `midnight-crimson`, `midnight-amethyst`, `midnight-nord`, `midnight-obsidian`), `fnx-catalog`, and 16 classic themes, powered by a dynamic HSL + WCAG surface token engine, 0-RTT empty `flame.css` handling, and compiled fire-flame favicons and Apple Touch icons.
- **100% Drop-In Flame Compatibility:** Seamlessly upgrades existing `pawelmalak/flame`, `AlexStapleton/Flame-Revamped`, and `dgcosenza/flame` volumes (`data/db.sqlite`, `data/config.json`, `data/themes.json`, `data/flame.css`, `data/.secret` / `data/secret.key`, `PASSWORD`, `PASSWORD_FILE`).
- **Hardened Rootless Runtime:** Runs as non-root `node` (`1000:1000`) under `tini`, compiles native `sqlite3` from source against Debian 13 glibc, strips `npm`/`npx`/`corepack`/`yarn`, flattens the runtime rootfs (`100%` Dive efficiency), and enforces **0 npm audit findings** and **0 fixable CVEs of any severity** (Trivy + Grype on Syft SPDX SBOM).

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Ignis | `1.4.1 (8955eda0)` |
| Node.js LTS | `26.15.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 102.1 MB, arm64: 346.9 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/ignis@sha256:05a75085a955a724235264f2a383db0bbc7094fe697da217ee9a261cf0842d53` |
| GHCR mirror | `ghcr.io/dgcosenza/ignis@sha256:05a75085a955a724235264f2a383db0bbc7094fe697da217ee9a261cf0842d53` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/ignis@sha256:05a75085a955a724235264f2a383db0bbc7094fe697da217ee9a261cf0842d53` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |
<!-- versions:end -->

---

## Tags and Versioning Policy

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/ignis`), **GHCR** (`ghcr.io/dgcosenza/ignis`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/ignis`).

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<commit>-<YYYYMMDD>` (e.g. `1.0.0-8374d097-20261224`) | **Immutable** | Point-in-time build pinning the Ignis release, commit, and build date. |
| `<version>-<YYYYMMDD>` (e.g. `1.0.0-20261224`) | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Packaging repository commit tag. |
| `<version>-<commit>` (e.g. `1.0.0-8374d097`) | Moving (same commit) | Latest verified Debian 13 / Node LTS security rebuild of that commit. |
| `<version>` (e.g. `1.0.0`) | Moving (release line) | Latest verified build in the `1.0.0` release line. |
| `latest` | Moving | Latest verified Debian 13 / Node LTS build passing all audit, test, Trivy, and Grype gates. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by **registry digest** rather than pulling unpinned `:latest`:

```yaml
image: dgcosenza/ignis:latest@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke, Dive, Trivy/Grype, Cosign, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke, Dive, Trivy/Grype, Cosign, SLSA L3. |

---

## Quick Start

The container runs as non-root `node` (**UID/GID `1000:1000`**). Prepare host directories and a secret password file first:

```bash
mkdir -p ./data ./secrets
chown -R 1000:1000 ./data
printf '%s\n' 'replace-with-a-strong-unique-password' > ./secrets/password
chmod 600 ./secrets/password
```

```bash
docker run -d --name ignis --restart unless-stopped --security-opt no-new-privileges:true \
  -p 192.0.2.10:5005:5005 -e PASSWORD_FILE=/run/secrets/password \
  -v "$(pwd)/data:/app/data" -v "$(pwd)/secrets/password:/run/secrets/password:ro" \
  --cpus 1.00 --memory 256m dgcosenza/ignis:latest
```

Open `http://192.0.2.10:5005/`, click the gear icon -> **App**, and sign in with `./secrets/password`.

### Docker Compose (recommended)

See [`docker-compose.example.yml`](https://github.com/dgcosenza/ignis-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration with `cap_drop: [ALL]`, `no-new-privileges:true`, `tmpfs`, `PASSWORD_FILE`, and healthchecks.

---

## Environment Variables

At startup, `/run/secrets/*` files are loaded into uppercase environment variables first, followed by explicit `*_FILE` variables (`PASSWORD_HASH_FILE`, `PASSWORD_FILE`, `USERNAME_FILE`, `SESSION_SECRET_FILE`, `SECRET_FILE`).

| Variable | Required | Default | Description |
| --- | --- | --- | --- |
| `PASSWORD_HASH_FILE` | Recommended* | *(unset)* | Path to a file containing an RFC 9106 Argon2id PHC hash (`$argon2id$v=19$m=65536,t=4,p=1$...`). Takes precedence over `PASSWORD` / `PASSWORD_FILE` with zero plaintext password in container env. Generate with `docker run --rm -i dgcosenza/ignis:latest node /app/utils/hashPassword.js`. |
| `PASSWORD_HASH` | Optional* | *(unset)* | RFC 9106 Argon2id PHC hash string (takes precedence over legacy `PASSWORD` / `PASSWORD_FILE`). |
| `PASSWORD` | Legacy* | *(none)* | Legacy plaintext admin password. Hashed once into memory with Argon2id on startup and cleared from `process.env`. Ignis refuses to start if neither `PASSWORD_HASH` nor `PASSWORD` is supplied. |
| `PASSWORD_FILE` | Legacy* | *(unset)* | Path to a file containing the legacy plaintext admin password (trimmed). |
| `ARGON2_MAX_CONCURRENCY` | No | `2` | Maximum concurrent Argon2id verifications (clamped `1..8`, keeping peak Argon2id memory bounded to `128 MiB` in a `256 MiB` container). |
| `USERNAME` | No | *(unset)* | Optional admin username. When set, login requires matching username (or configured email alias) and password (constant-time comparison). |
| `USERNAME_FILE` | No | *(unset)* | Path to a file containing the optional admin username (e.g. `/run/secrets/username`). |
| `LOGIN_EMAIL` | No | *(unset)* | Optional login email alias (`IGNIS_EMAIL` also supported; also editable under Settings -> About -> Account Security). |
| `IGNIS_WEBAUTHN_RP_ID` | No | *(auto)* | Optional WebAuthn Passkey Relying Party domain override (derived automatically from sanitized request `X-Forwarded-Host` / `Host` when unset). |
| `IGNIS_WEBAUTHN_ORIGIN` | No | *(auto)* | Optional comma-separated WebAuthn allowed origin override (derived automatically from sanitized request host + `https://` when unset). |
| `AUTH_TITLE` | No | `Ignis` | Optional login page and browser tab title branding (`LOGIN_TITLE` alias also supported; falls back to `config.customTitle` or `Ignis`). |
| `AUTH_SUBTITLE` | No | `Self-Hosted Startpage` | Optional login page subtitle branding (`LOGIN_SUBTITLE` alias also supported). |
| `REQUIRE_LOGIN` | No | *(unset)* | Set to `true`/`1` to require login before viewing the dashboard, private APIs, `/uploads/*`, and `/socket` (locks Settings toggle); `false`/`0` to disable; unset defers to `config.json` (defaults to `false`). |
| `SESSION_SECRET` | No | *(unset)* | Optional dedicated HS256 JWT signing secret decoupled from legacy `SECRET` and password credentials. |
| `SESSION_SECRET_FILE` | No | *(unset)* | Path to a file containing the dedicated JWT signing secret. |
| `SECRET` | No | Auto-generated | HS256 JWT signing key fallback. When unset (or `CHANGE_ME`), Ignis loads `data/.secret` (or `data/secret.key`), or generates a 64-byte random hex key in `data/.secret` (`0600`). |
| `SECRET_FILE` | No | *(unset)* | Path to a file containing the JWT signing key fallback. |
| `PORT` | No | `5005` | Internal HTTP/WebSocket listening port (also read by `/app/healthcheck.js`). |
| `NODE_ENV` | No | `production` | Node runtime mode (`production` in image; `development` for local debugging only). |
| `TRUST_PROXY` | No | `false` | Trusted reverse-proxy hop count (e.g. `1` behind nginx/Traefik) so persistent SQLite rate limiting and `access.log` see real client IPs. |
| `CSP` | No | `on` | Set to `off` to disable the `Content-Security-Policy` header (logs a startup warning). |
| `NODE_USE_ENV_PROXY` | No | *(unset)* | Set to `1` to route outbound Weather/Pi-hole/Calendar requests via `HTTP_PROXY` / `HTTPS_PROXY`. |

*\*At least one of `PASSWORD_HASH_FILE`, `PASSWORD_HASH`, `PASSWORD_FILE`, `PASSWORD`, `/run/secrets/password_hash`, or `/run/secrets/password` is required.*

---

## Volumes and Data Layout

| Path | Back up? | Mode / Owner | Purpose |
| --- | --- | --- | --- |
| `/app/data/db.sqlite` (+ `-wal`, `-shm`) | **Yes** | `1000:1000` | SQLite database (WAL mode): apps, app categories, bookmark categories, bookmarks, weather cache, `SequelizeMeta`. |
| `/app/data/config.json` | **Yes** | `1000:1000` | UI and integration settings (title, theme, ordering, layout columns, widgets). |
| `/app/data/themes.json` | **Yes** | `1000:1000` | Built-in (10 Midnight Collection themes + `fnx-catalog` + 16 classic themes) and custom color themes. |
| `/app/data/customQueries.json` | **Yes** | `1000:1000` | Custom search bar providers and prefixes. |
| `/app/data/.secret` *(or `secret.key`)* | **Yes (sensitive)** | `0600` `1000:1000` | Persistent HS256 JWT signing key. Never commit or print. |
| `/app/data/flame.css` | **Yes** | `1000:1000` | Optional custom CSS overrides (copied to `/app/public/flame.css` at startup and on save). |
| `/app/data/uploads/` | **Yes** | `1000:1000` | Uploaded custom icons (served with `nosniff` + sandbox CSP). |
| `/app/log` | Optional | `1000:1000` | Apache-combined HTTP access logs (`/app/log/access.log`, excluding `/health`). |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["node", "/app/healthcheck.js"]
```

`/app/healthcheck.js` sends an HTTP `GET` to `http://127.0.0.1:${PORT}/health` (5 s timeout) and exits `0` only on HTTP `200` with `{"status":"healthy"}`.

---

## Upgrading and Migrating from Flame

`dgcosenza/ignis` is a drop-in upgrade from `pawelmalak/flame`, `AlexStapleton/Flame-Revamped`, and `dgcosenza/flame`. Existing `data/db.sqlite`, `data/config.json`, `data/themes.json`, `data/flame.css`, and `data/.secret` files work out of the box with automatic pre-migration backups in `data/db_backups/`. See [`docs/MIGRATION.md`](https://github.com/dgcosenza/ignis-docker/blob/main/docs/MIGRATION.md) for the full step-by-step cutover guide.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/ignis-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/ignis:latest

gh attestation verify oci://ghcr.io/dgcosenza/ignis:latest --owner dgcosenza
```

---

## Documentation

- [`docs/MIGRATION.md`](https://github.com/dgcosenza/ignis-docker/blob/main/docs/MIGRATION.md) - Drop-in migration from Flame / Flame-Revamped
- [`docs/BACKUP-RESTORE.md`](https://github.com/dgcosenza/ignis-docker/blob/main/docs/BACKUP-RESTORE.md) - SQLite WAL-safe backup and restore
- [`docs/BUILD.md`](https://github.com/dgcosenza/ignis-docker/blob/main/docs/BUILD.md) - Local multi-stage Buildx instructions
- [`docs/UPDATE-POLICY.md`](https://github.com/dgcosenza/ignis-docker/blob/main/docs/UPDATE-POLICY.md) - Daily automated security rebuild pipeline
- [`docs/TROUBLESHOOTING.md`](https://github.com/dgcosenza/ignis-docker/blob/main/docs/TROUBLESHOOTING.md) - Common deployment diagnostics
- [`SECURITY.md`](https://github.com/dgcosenza/ignis-docker/blob/main/SECURITY.md) - Vulnerability disclosure and scanning gates

---

## License

This repository follows a clear packaging-vs-upstream license split:

- **Container packaging, scripts, CI workflows, and documentation (`packaging: MIT`):** Licensed under the [MIT License](https://github.com/dgcosenza/ignis-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Bundled upstream software - Ignis (`dgcosenza/ignis`, forked from `AlexStapleton/Flame-Revamped` / `pawelmalak/flame`) (`upstream: MIT`):** Licensed under the [MIT License](https://github.com/dgcosenza/ignis/blob/main/LICENSE) with full attribution to Paweł Malak, Alex Stapleton, and Daniel G. Cosenza from FNX Labs.

Full third-party notices are maintained in [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/ignis-docker/blob/main/THIRD-PARTY-NOTICES.md). Release history is maintained in [`CHANGELOG.md`](https://github.com/dgcosenza/ignis-docker/blob/main/CHANGELOG.md).
