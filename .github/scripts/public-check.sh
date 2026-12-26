#!/usr/bin/env bash
# Public-content check: fails if deployment-specific or personal details appear
# in tracked files, and verifies maintainer attribution and dual license badges.
set -euo pipefail
ATTRIBUTION='Daniel G. Cosenza from FNX Labs'
FORBIDDEN='192\.168\.[0-9]+\.[0-9]+|(^|[^0-9.])100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\.[0-9]+\.[0-9]+|10\.[0-9]+\.[0-9]+\.[0-9]+|fnxlabs-|\.net\.ar|fnxusa|benjacszotk|tailscale|tailnet|\.ts\.net|homelab|home server|\bfleet\b|/opt/fnx|/home/fnx|Downloads/AI|fnxrollback|docker-tag-(check|promote)|update-all|\bpc0[0-9]\b|\b(codex|claude|antigravity|opencode|grok|gemini)\b|@gmail\.com|@duck\.com|\bART\b|\baccen[t]ure\b'
PUBLIC_URLS='https://www\.fnxlabs\.net\.ar(/[A-Za-z0-9_./#-]*)?'
fail=0
matches="$(
  (git grep -nIiE "$FORBIDDEN" -- . ':!.github/scripts/public-check.sh' ':!.gitignore' ':!.dockerignore' || true) \
    | while IFS= read -r line; do
        body="${line#*:*:}"
        sanitized="$(printf '%s' "$body" | sed -E "s|$PUBLIC_URLS||g")"
        if printf '%s' "$sanitized" | grep -qIiE "$FORBIDDEN"; then
          printf '%s\n' "$line"
        fi
      done
)"
if [ -n "$matches" ]; then
  printf '%s\n' "$matches"
  echo "::error::Forbidden deployment-specific or personal content found (see lines above)."; fail=1
fi
grep -qF "$ATTRIBUTION" README.md || { echo "::error::README.md must name the maintainer as \"$ATTRIBUTION\"."; fail=1; }
grep -qF "$ATTRIBUTION" Dockerfile || { echo "::error::Dockerfile OCI authors/vendor labels must be \"$ATTRIBUTION\"."; fail=1; }
grep -qE 'img\.shields\.io/badge/packaging-MIT' README.md || { echo "::error::README.md must include the packaging: MIT license badge."; fail=1; }
grep -qE 'img\.shields\.io/badge/upstream-[A-Za-z0-9_.+-]+' README.md || { echo "::error::README.md must include the upstream SPDX license badge."; fail=1; }
grep -qE '^## License' README.md || { echo "::error::README.md must include a License section explaining the packaging/upstream split."; fail=1; }
PR_ACTOR="${PR_AUTHOR:-${GITHUB_ACTOR:-}}"
IS_DEP_BOT=false
case "$PR_ACTOR" in
  'dependabot[bot]'|'renovate[bot]') IS_DEP_BOT=true ;;
esac
CHECK_PR_TEXT=""
if [ "$IS_DEP_BOT" = "true" ]; then
  if [ -n "${PR_TITLE:-}" ]; then
    CHECK_PR_TEXT="${PR_TITLE}"
  elif [ -n "${PR_TEXT:-}" ]; then
    CHECK_PR_TEXT="$(PR_TEXT_RAW="$PR_TEXT" python3 -c 'import os, re; s = os.environ.get("PR_TEXT_RAW", ""); print(re.sub(r"<details>.*?</details>", "", s, flags=re.S | re.I))')"
  fi
else
  CHECK_PR_TEXT="${PR_TEXT:-}"
fi
if [ -n "${CHECK_PR_TEXT}" ]; then
  pr_sanitized="$(printf '%s' "$CHECK_PR_TEXT" | sed -E "s|$PUBLIC_URLS||g")"
  if printf '%s' "$pr_sanitized" | grep -nIiE "$FORBIDDEN"; then
    echo "::error::Pull request title/body contains forbidden content."; fail=1
  fi
fi
if git rev-parse --verify HEAD >/dev/null 2>&1; then
  commit_sanitized="$(git log -1 --format=%B | sed -E "s|$PUBLIC_URLS||g")"
  if printf '%s' "$commit_sanitized" | grep -nIiE "$FORBIDDEN"; then
    echo "::error::Commit message contains forbidden content."; fail=1
  fi
fi
exit "$fail"
