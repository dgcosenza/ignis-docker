# Building from source

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/ignis-docker#readme).

```bash
git clone https://github.com/dgcosenza/ignis-docker.git
cd ignis-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/ignis:local \
  .
```

| Build Arg | Default | Purpose |
| --- | --- | --- |
| `NODE_VERSION` | `26.15.1` | Official `node:<ver>-trixie-slim` base tag. |
| `IGNIS_REPO` | `https://github.com/dgcosenza/ignis.git` | Upstream Ignis repository URL. |
| `IGNIS_VERSION` | `1.0.4` | Upstream release version (OCI label). |
| `IGNIS_COMMIT` | `9707949794780b83b203763294f9b3538292f320` | Pinned upstream commit SHA (verified at build). |
| `IMAGE_CREATED` | `""` | RFC 3339 UTC build timestamp. |
| `IMAGE_REVISION` | `""` | Packaging repo Git SHA. |
| `IMAGE_SOURCE` | `https://github.com/dgcosenza/ignis-docker` | Source URL for OCI labels. |

**Multi-stage build:** (1) `source` clones and verifies `IGNIS_COMMIT`; (2) `client-builder` runs `npm update`, `npm audit --audit-level=low`, `npm run typecheck`, and `npm run build` (with `.br`/`.gz` assets, Midnight Collection themes, and built-in icons); (3) `server-builder` updates deps, compiles native `sqlite3` from source, runs `npm test` (308+ tests), prunes devDeps, strips native build artifacts and `.d.ts`/`.map` files, and enforces `npm audit --omit=dev --audit-level=low`; (4) `runtime-root` upgrades Debian 13 (`apt-get upgrade`), cleans apt caches and docs/man pages (preserving `/usr/share/doc/*/copyright`), strips `npm`/`npx`/`corepack`/`yarn`, copies production artifacts, and sets UID 1000 ownership on writable paths only; (5) `runtime` flattens the rootfs from `scratch` for 100% Dive efficiency and runs as `USER node`.
