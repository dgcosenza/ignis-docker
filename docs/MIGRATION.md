# Upgrading and migrating from Flame or Flame-Revamped

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/ignis-docker#readme).

`dgcosenza/ignis` is a drop-in, data-compatible upgrade from `pawelmalak/flame`, `AlexStapleton/Flame-Revamped`, and `dgcosenza/flame`.

### Compatibility Summary

- **SQLite schema:** On first boot, Ignis saves an automatic backup in `data/db_backups/` and runs any pending additive, reversible migrations (including `10_app-categories.js` for categorized applications). Existing apps, bookmark categories, and bookmarks are preserved verbatim.
- **`data/.secret` and `data/secret.key`:** Existing JWT secret files from both `pawelmalak/flame` and `Flame-Revamped` are reused in place.
- **`config.json`, `themes.json`, and `flame.css`:** Existing files are preserved untouched; custom CSS overrides in `data/flame.css` continue to load at `/flame.css`.
- **Healthcheck:** Ensure Compose `healthcheck.test` uses `["CMD", "node", "/app/healthcheck.js"]`.

### Step-by-Step Cutover

1. **Back up Compose and data:**
   ```bash
   STAMP=$(date +%Y%m%d-%H%M%S)
   cp -a docker-compose.yml "docker-compose.yml.bak-${STAMP}"
   cp -a ./data "/path/to/backups/ignis-data-pre-upgrade-${STAMP}"
   ```
2. **Confirm UID `1000` ownership on `./data`:** `ls -lan ./data` (run `chown -R 1000:1000 ./data` if root-owned).
3. **Pull and retrieve the digest:**
   ```bash
   docker pull dgcosenza/ignis:latest
   docker image inspect dgcosenza/ignis:latest -f '{{index .RepoDigests 0}}'
   ```
4. **Update `docker-compose.yml`:** set `image: dgcosenza/ignis:latest@sha256:<digest>` and `healthcheck.test: ["CMD", "node", "/app/healthcheck.js"]`.
5. **Validate and recreate the container:**
   ```bash
   docker compose config -q && docker compose up -d
   ```
6. **Verify:**
   ```bash
   curl -fsS http://192.0.2.10:5005/health
   curl -fsS http://192.0.2.10:5005/api/apps | jq '.data | length'
   curl -fsS http://192.0.2.10:5005/api/app-categories | jq '.data | length'
   ```
