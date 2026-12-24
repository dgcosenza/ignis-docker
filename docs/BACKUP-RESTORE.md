# Backup and restore

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/ignis-docker#readme).

Because SQLite uses WAL mode (`db.sqlite-wal`, `db.sqlite-shm`), stop the container briefly before archiving `/app/data`:

```bash
STAMP=$(date +%Y%m%d-%H%M%S)
docker compose stop ignis
tar --numeric-owner -czf "ignis-data-backup-${STAMP}.tar.gz" -C /path/to/ignis data
chmod 600 "ignis-data-backup-${STAMP}.tar.gz"
docker compose start ignis
```

> **Note:** Ignis's built-in GUI Backup/Restore excludes secrets (`WEATHER_API_KEY`, `PIHOLE_SECRETS`, `CALENDAR_SECRETS`, `data/.secret`, `PASSWORD`). Use filesystem backups of `/app/data` for complete recovery.

**Restore:**

```bash
docker compose stop ignis
mv ./data "./data.broken-$(date +%Y%m%d-%H%M%S)"
tar --numeric-owner -xzf "ignis-data-backup-<STAMP>.tar.gz" -C /path/to/ignis
chmod 600 ./data/.secret
docker compose up -d ignis
```
