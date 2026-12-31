#!/usr/bin/env bash
# Smoke test for dgcosenza/ignis: verifies non-root UID 1000 execution,
# healthcheck.js pass/fail behavior, HTTP /, /health, /favicon.ico,
# /icons/favicon.ico, /api/app-categories, /api/themes (Midnight Collection),
# /api/auth/session, REQUIRE_LOGIN=true enforcement (401 + login/cookie/logout/replay),
# and strict 0600 permissions on generated data/.secret.
set -euo pipefail

IMAGE="${1:-dgcosenza/ignis:ci-candidate}"
NAME="ignis-ci-smoke-$$"
NAME_LOGIN="ignis-ci-smoke-login-$$"
TMPDATA="$(mktemp -d)"
TMPDATA_LOGIN="$(mktemp -d)"
COOKIE_JAR="$(mktemp)"
PW_HASH_FILE=""
REPLAY_JAR=""
chmod 777 "$TMPDATA" "$TMPDATA_LOGIN"

cleanup() {
  docker rm -f "$NAME" "$NAME_LOGIN" >/dev/null 2>&1 || true
  rm -rf "$TMPDATA" "$TMPDATA_LOGIN" "$COOKIE_JAR" ${PW_HASH_FILE:+"$PW_HASH_FILE"} ${REPLAY_JAR:+"$REPLAY_JAR"} 2>/dev/null || true
}
trap cleanup EXIT

wait_healthy() {
  local cname="$1"
  local status=""
  for _ in $(seq 1 45); do
    if [ -z "$(docker ps -q --filter "name=^/${cname}$")" ]; then
      echo "ERROR: ${cname} container exited prematurely:" >&2
      docker logs "$cname" >&2 || true
      exit 1
    fi
    status="$(docker inspect --format '{{.State.Health.Status}}' "$cname" 2>/dev/null || echo starting)"
    if [ "$status" = "healthy" ]; then
      return 0
    fi
    if [ "$status" = "unhealthy" ]; then
      echo "ERROR: ${cname} container became unhealthy" >&2
      docker inspect --format '{{json .State.Health}}' "$cname" >&2 || true
      docker logs "$cname" >&2 || true
      exit 1
    fi
    sleep 2
  done
  echo "ERROR: ${cname} container did not reach Docker healthy status (last=${status})" >&2
  docker inspect --format '{{json .State.Health}}' "$cname" >&2 || true
  exit 1
}

docker run -d --name "$NAME" \
  --security-opt no-new-privileges:true \
  -p 127.0.0.1:15005:5005 \
  -e PASSWORD="ci-smoke-test-password-only" \
  -v "${TMPDATA}:/app/data" \
  "$IMAGE"

# Verify non-root UID 1000
UID_ACTUAL="$(docker exec "$NAME" id -u)"
test "$UID_ACTUAL" = "1000"

wait_healthy "$NAME"
docker exec "$NAME" node /app/healthcheck.js

# Prove healthcheck fails on a dead port (negative test)
if docker exec -e PORT=5999 "$NAME" node /app/healthcheck.js; then
  echo "ERROR: healthcheck unexpectedly passed on dead port 5999" >&2
  exit 1
fi

# Verify HTTP 200 on /, /health, /api/auth/session, icons, apps API, and Midnight Collection themes
curl -fsS http://127.0.0.1:15005/ | grep "<title>Ignis</title>" >/dev/null
curl -fsS http://127.0.0.1:15005/health | grep '"status":"healthy"' >/dev/null
curl -fsS http://127.0.0.1:15005/api/auth/session | grep '"requireLogin":false' >/dev/null
curl -fsS -o /dev/null http://127.0.0.1:15005/favicon.ico
curl -fsS -o /dev/null http://127.0.0.1:15005/icons/favicon.ico
curl -fsS http://127.0.0.1:15005/api/app-categories | grep '"success":true' >/dev/null
THEMES_JSON="$(curl -fsS http://127.0.0.1:15005/api/themes)"
printf '%s' "$THEMES_JSON" | grep '"success":true' >/dev/null
for theme in ignis-midnight midnight-emerald midnight-ember midnight-amethyst; do
  printf '%s' "$THEMES_JSON" | grep "\"name\":\"${theme}\"" >/dev/null || {
    echo "ERROR: missing expected built-in theme: ${theme}" >&2
    exit 1
  }
done

# Verify data/.secret created with strict mode 0600
SECRET_MODE="$(stat -c '%a' "${TMPDATA}/.secret")"
test "$SECRET_MODE" = "600"

docker rm -f "$NAME" >/dev/null 2>&1 || true

# Verify REQUIRE_LOGIN=true enforcement with native OpenSSL Argon2id PASSWORD_HASH_FILE
# (zero plaintext password in env), Sec-Fetch-Site CSRF rejection, cookie login,
# logout, and restart-persistent SQLite jti revocation replay protection.
PW_HASH_FILE="$(mktemp)"
printf '%s\n' 'ci-smoke-login-password-only' | docker run --rm -i "$IMAGE" node /app/utils/hashPassword.js > "$PW_HASH_FILE"
chmod 644 "$PW_HASH_FILE"
# shellcheck disable=SC2016
grep -q '^\$argon2id\$v=19\$m=65536,t=4,p=1\$' "$PW_HASH_FILE"

docker run -d --name "$NAME_LOGIN" \
  --security-opt no-new-privileges:true \
  -p 127.0.0.1:15006:5005 \
  -e PASSWORD_HASH_FILE="/run/secrets/password_hash" \
  -e REQUIRE_LOGIN="true" \
  -e AUTH_TITLE="Ignis Smoke Brand" \
  -e AUTH_SUBTITLE="Custom Smoke Subtitle" \
  -v "${PW_HASH_FILE}:/run/secrets/password_hash:ro" \
  -v "${TMPDATA_LOGIN}:/app/data" \
  "$IMAGE"

wait_healthy "$NAME_LOGIN"

# Confirm zero plaintext PASSWORD env var in container config
ENV_JSON="$(docker inspect "$NAME_LOGIN" --format '{{json .Config.Env}}')"
if grep -Fq '"PASSWORD=' <<< "$ENV_JSON"; then
  echo "ERROR: plaintext PASSWORD env var found in PASSWORD_HASH_FILE container" >&2
  rm -f "$PW_HASH_FILE"
  exit 1
fi

curl -fsS http://127.0.0.1:15006/health | grep '"status":"healthy"' >/dev/null
curl -fsS http://127.0.0.1:15006/api/auth/session | grep '"requireLogin":true' >/dev/null
curl -fsS http://127.0.0.1:15006/api/auth/session | grep '"authTitle":"Ignis Smoke Brand"' >/dev/null
curl -fsS http://127.0.0.1:15006/api/auth/session | grep '"authSubtitle":"Custom Smoke Subtitle"' >/dev/null
curl -fsS -X POST -H 'Host: localhost:15006' -H 'Content-Type: application/json' -H 'X-Requested-With: ignis' -d '{}' http://127.0.0.1:15006/api/auth/passkey/login/options | grep '"rpId":"localhost"' >/dev/null

UNAUTH_CODE="$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:15006/api/apps)"
test "$UNAUTH_CODE" = "401"

UNAUTH_STATUS_CODE="$(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:15006/api/apps/status)"
test "$UNAUTH_STATUS_CODE" = "401"

CSRF_CODE="$(curl -s -o /dev/null -w '%{http_code}' \
  -H 'Content-Type: application/json' \
  -H 'Sec-Fetch-Site: cross-site' \
  -d '{"password":"ci-smoke-login-password-only","duration":"1d"}' \
  http://127.0.0.1:15006/api/auth/login)"
test "$CSRF_CODE" = "403"

curl -fsS -c "$COOKIE_JAR" \
  -H 'Content-Type: application/json' \
  -H 'X-Requested-With: ignis' \
  -d '{"password":"ci-smoke-login-password-only","duration":"1d"}' \
  http://127.0.0.1:15006/api/auth/login | grep '"authenticated":true' >/dev/null

AUTH_CODE="$(curl -s -b "$COOKIE_JAR" -o /dev/null -w '%{http_code}' http://127.0.0.1:15006/api/apps)"
test "$AUTH_CODE" = "200"

curl -fsS -b "$COOKIE_JAR" http://127.0.0.1:15006/api/apps/status | grep '"enabled":true' >/dev/null

# Save cookie before logout to verify restart-persistent SQLite jti revocation blocks replay
REPLAY_JAR="$(mktemp)"
cp "$COOKIE_JAR" "$REPLAY_JAR"

curl -fsS -b "$COOKIE_JAR" -c "$COOKIE_JAR" \
  -X POST \
  -H 'X-Requested-With: ignis' \
  http://127.0.0.1:15006/api/auth/logout | grep '"authenticated":false' >/dev/null

REPLAY_CODE="$(curl -s -b "$REPLAY_JAR" -o /dev/null -w '%{http_code}' http://127.0.0.1:15006/api/apps)"
test "$REPLAY_CODE" = "401"

# Restart container and confirm revoked jti STILL fails with 401 from SQLite WAL
docker restart "$NAME_LOGIN" >/dev/null
wait_healthy "$NAME_LOGIN"

REPLAY_AFTER_RESTART="$(curl -s -b "$REPLAY_JAR" -o /dev/null -w '%{http_code}' http://127.0.0.1:15006/api/apps)"
rm -f "$REPLAY_JAR" "$PW_HASH_FILE"
test "$REPLAY_AFTER_RESTART" = "401"

echo "Smoke test passed (uid=${UID_ACTUAL}, secret_mode=${SECRET_MODE}, argon2id_hash_file=ok, restart_revocation=ok)."
