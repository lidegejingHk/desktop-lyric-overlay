#!/bin/zsh
set -euo pipefail

# Fails when credentials or signing material appear in the working tree or any
# commit. Patterns are written with bracket splits so this file never matches
# itself. Usage:
#   ./scripts/check-secrets.sh [repo-path]
#   SECRET_SCAN_EXTRA="regex1|regex2" ./scripts/check-secrets.sh
#
# Exit 0: clean. Exit 1: hits printed above.

repo="${1:-.}"
cd "$repo"

patterns='BEGIN .*PRIV[A]TE KEY|gh[p]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|xox[baprs]-[A-Za-z0-9-]{10,}|AKI[A][0-9A-Z]{16}|AIz[A][0-9A-Za-z_-]{35}|sk-[A-Za-z0-9]{32,}|CLOUDFLARE_API_T[O]KEN|CF_API_T[O]KEN|pass[w]ord\s*[:=]\s*["'"'"'][^"'"'"'$(][^"'"'"']+["'"'"']|secr[e]t\s*[:=]\s*["'"'"'][^"'"'"'$(][^"'"'"']+["'"'"']'
if [[ -n "${SECRET_SCAN_EXTRA:-}" ]]; then
  patterns="$patterns|$SECRET_SCAN_EXTRA"
fi

tracked_hits="$(git grep -nI -E "$patterns" -- . 2>/dev/null || true)"
history_hits="$(git log --all -p --text 2>/dev/null | grep -naiE "$patterns" || true)"
filenames="$(git log --all --name-only --pretty=format: | sort -u | grep -iE 'sparkle-private|\.(pem|p12|key|keystore|env)$' || true)"

code=0
if [[ -n "$tracked_hits" ]]; then
  print -u2 "== tracked files =="
  print -u2 -- "$tracked_hits"
  code=1
fi
if [[ -n "$history_hits" ]]; then
  print -u2 "== history =="
  print -u2 -- "$history_hits"
  code=1
fi
if [[ -n "$filenames" ]]; then
  print -u2 "== credential-like filenames in history =="
  print -u2 -- "$filenames"
  code=1
fi

if [[ "$code" == "0" ]]; then
  print "secret scan clean: $(git rev-parse --show-toplevel 2>/dev/null || pwd)"
else
  print -u2 "secret scan found potential credentials; remove them before pushing."
fi
exit "$code"
