# syntax=docker/dockerfile:1.7

ARG NODE_BASE=node:26.15.1-trixie-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e
ARG NODE_VERSION=26.15.1
ARG IGNIS_REPO=https://github.com/dgcosenza/ignis.git
ARG IGNIS_VERSION=1.3.0
ARG IGNIS_COMMIT=3ecb3feabfd794039bcd43acf55bc872e36f01f9

# ---- Stage 1: fetch pinned upstream Ignis source ----
FROM ${NODE_BASE} AS source

ARG IGNIS_REPO
ARG IGNIS_COMMIT
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates git \
    && rm -rf /var/lib/apt/lists/* \
    && git init \
    && git remote add origin "${IGNIS_REPO}" \
    && git fetch --depth 1 origin "${IGNIS_COMMIT}" \
    && git checkout --detach FETCH_HEAD \
    && test "$(git rev-parse HEAD)" = "${IGNIS_COMMIT}" \
    && rm -rf /src/.git

# ---- Stage 2: update client dependencies, audit, typecheck & build frontend ----
FROM ${NODE_BASE} AS client-builder

WORKDIR /app/client
COPY --from=source /src/client/ ./

RUN npm update \
    && npm audit --audit-level=low \
    && npm run typecheck \
    && npm run build

# ---- Stage 3: update server deps, compile sqlite3 from source, test & audit ----
FROM ${NODE_BASE} AS server-builder

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ make python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY --from=source /src/ ./

# Compile native sqlite3 against Debian 13 (trixie) glibc + current Node LTS ABI
# before enforcing the patched tar@8 override (node-gyp uses tar@7 streaming
# extract for Node headers), then run the full test suite, prune devDependencies,
# and fail the build on any npm audit finding.
RUN node -e 'const fs=require("fs"); const p=JSON.parse(fs.readFileSync("package.json","utf8")); if (p.overrides) delete p.overrides.tar; fs.writeFileSync("package.json", JSON.stringify(p,null,2)+"\n");' \
    && npm update \
    && npm rebuild sqlite3 --build-from-source \
    && node -e 'const fs=require("fs"); const p=JSON.parse(fs.readFileSync("package.json","utf8")); p.overrides=Object.assign({}, p.overrides, {tar:"^8.1.0"}); fs.writeFileSync("package.json", JSON.stringify(p,null,2)+"\n");' \
    && npm install --no-audit --no-fund --ignore-scripts \
    && npm test \
    && rm -rf /app/client \
    && npm prune --omit=dev \
    && npm audit --omit=dev --audit-level=low \
    && rm -rf node_modules/sqlite3/build/Release/obj.target node_modules/sqlite3/build/Release/sqlite3.a node_modules/sqlite3/deps node_modules/sqlite3/src \
    && strip --strip-unneeded node_modules/sqlite3/build/Release/node_sqlite3.node \
    && find node_modules -type f \( -name '*.d.ts' -o -name '*.d.mts' -o -name '*.d.cts' -o -name '*.map' \) -delete \
    && node -e "const s=require('sqlite3'); new s.Database(':memory:').close(); require('@mdi/js')"

# ---- Stage 4: hardened Debian 13 (trixie) + Node LTS runtime ----
FROM ${NODE_BASE} AS runtime-root

ARG NODE_VERSION
ARG IGNIS_REPO
ARG IGNIS_VERSION
ARG IGNIS_COMMIT
ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/ignis-docker"
ARG DEBIAN_FRONTEND=noninteractive

# Fully upgrade Debian 13 (trixie) base packages, install tini for PID 1,
# remove build-only package managers not used at runtime, and create writable dirs.
RUN apt-get update \
    && apt-get -y --no-install-recommends upgrade \
    && apt-get install -y --no-install-recommends tini \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
       /var/cache/apt/* \
       /var/log/apt/* \
       /var/log/dpkg.log \
       /usr/share/man/* \
       /usr/share/info/* \
       /usr/local/lib/node_modules/npm \
       /usr/local/lib/node_modules/corepack \
       /usr/local/bin/npm \
       /usr/local/bin/npx \
       /usr/local/bin/corepack \
       /usr/local/bin/yarn \
       /usr/local/bin/yarnpkg \
       /opt/yarn-* \
       /tmp/* /var/tmp/* \
    && mkdir -p /app/data /app/log /app/public \
    && touch /app/public/flame.css \
    && chown -R node:node /app/data /app/log /app/public/flame.css

WORKDIR /app

# Server code, lockfile (kept intact for transparent vulnerability scanning),
# and production node_modules (root-owned, read-only to the non-root user).
COPY --from=server-builder --chown=0:0 /app/node_modules ./node_modules
COPY --from=server-builder --chown=0:0 /app/package.json /app/package-lock.json ./
COPY --from=server-builder --chown=0:0 /app/CHANGELOG.md ./
COPY --from=server-builder --chown=0:0 /app/server.js /app/api.js /app/Socket.js /app/Sockets.js ./
COPY --from=server-builder --chown=0:0 /app/controllers ./controllers
COPY --from=server-builder --chown=0:0 /app/db ./db
COPY --from=server-builder --chown=0:0 /app/middleware ./middleware
COPY --from=server-builder --chown=0:0 /app/models ./models
COPY --from=server-builder --chown=0:0 /app/routes ./routes
COPY --from=server-builder --chown=0:0 /app/utils ./utils
COPY --chown=0:0 healthcheck.js ./healthcheck.js

# Rebuilt Vite frontend assets (including built-in icons and Midnight theme)
COPY --from=client-builder --chown=0:0 /app/client/dist ./public

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG NODE_VERSION
ARG IGNIS_REPO
ARG IGNIS_VERSION
ARG IGNIS_COMMIT
ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/ignis-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
WORKDIR /app

ENV NODE_ENV=production \
    PORT=5005

USER node

EXPOSE 5005

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["node", "/app/healthcheck.js"]

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["node", "server.js"]

LABEL org.opencontainers.image.title="Ignis (Debian 13 / Node LTS)" \
      org.opencontainers.image.description="Hardened, multi-arch Debian 13 (trixie) and Node LTS container image for Ignis self-hosted categorized dashboard, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/ignis" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${IGNIS_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="node:${NODE_VERSION}-trixie-slim" \
      io.github.dgcosenza.ignis.upstream_repo="${IGNIS_REPO}" \
      io.github.dgcosenza.ignis.upstream_version="${IGNIS_VERSION}" \
      io.github.dgcosenza.ignis.upstream_commit="${IGNIS_COMMIT}" \
      io.github.dgcosenza.ignis.node_version="${NODE_VERSION}"
