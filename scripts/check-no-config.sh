#!/usr/bin/env bash
# Rejects configuration that must never land in this public rules repo (RULES.md,
# "This repo states policy, never configuration"). A pattern match isn't proof of a
# leak, and a clean run isn't proof there's none: Skylar reviews every PR either way.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

# Files to check: everything tracked, except this script and the workflow that runs it,
# which have to name the patterns.
mapfile -t files < <(git ls-files | grep -v -e '^scripts/check-no-config.sh$' -e '^.github/workflows/')

fail=0
check() {
  local label="$1" pattern="$2"
  local hits
  hits=$(grep -n -I -E -e "$pattern" -- "${files[@]}" || true)
  if [[ -n "$hits" ]]; then
    echo "Found ${label}:"
    echo "$hits" | sed 's/^/  /'
    fail=1
  fi
}

check "a 1Password reference (op://...)" 'op://[A-Za-z0-9]'
check "an Okta-style object id" '\b(00u|00g|0oa|aus|0pr|rul|pol)[A-Za-z0-9]{15,20}\b'
check "a Cloudflare Access team domain" '[A-Za-z0-9-]+\.cloudflareaccess\.com'
check "a long hex string (an audience tag, key or hash)" '\b[0-9a-fA-F]{32,}\b'
check "a phone number" '(\+?1[ .-]?)?\(?[0-9]{3}\)?[ .-][0-9]{3}[ .-][0-9]{4}\b'

# Email addresses: only example.test, plus GitHub's noreply addresses in commit trailers.
emails=$(grep -n -I -o -E -e '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' -- "${files[@]}" \
  | grep -v -E '@example\.test$' | grep -v -E '@users\.noreply\.github\.com$' || true)
if [[ -n "$emails" ]]; then
  echo "Found an email address outside example.test:"
  echo "$emails" | sed 's/^/  /'
  fail=1
fi

if [[ $fail -ne 0 ]]; then
  echo
  echo "This repo states policy, never configuration. Move the specifics to the repo they're about."
  exit 1
fi
echo "No configuration patterns found in ${#files[@]} files."
