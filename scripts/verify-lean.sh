#!/usr/bin/env bash
# Run from anywhere with Bash, git and elan/Lake available.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
wiki="$root/../lean-wiki"
pin="$(tr -d '[:space:]' < ci/lean-wiki-revision)"
if [[ ! "$pin" =~ ^[0-9a-f]{40}$ ]]; then
  echo "ci/lean-wiki-revision must be a full commit SHA." >&2
  exit 1
fi
if [[ "$(git -C "$wiki" rev-parse HEAD)" != "$pin" ]]; then
  echo "LeanWiki must be at pinned revision $pin." >&2
  exit 1
fi
if [[ -n "$(git -C "$wiki" status --porcelain --untracked-files=all -- LeanWikiLib)" ]]; then
  echo "LeanWikiLib has uncommitted changes; verify the dependency revision first." >&2
  exit 1
fi
cmp lean-toolchain "$wiki/LeanWikiLib/lean-toolchain"
command -v lake >/dev/null
lake --version

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
audit="$tmp/Audit.lean"
targets=()
printf 'import Lean\n' > "$audit"

# Explicit module targets include new and orphaned files, not just umbrella imports.
while IFS= read -r file; do
  mod="${file%.lean}"
  mod="${mod//\//.}"
  printf 'import %s\n' "$mod" >> "$audit"
  targets+=("+$mod")
done < <({ printf '%s\n' GlmOracle.lean; find GlmOracle -type f -name '*.lean'; } | LC_ALL=C sort -u)

while IFS= read -r file; do
  mod="${file%.lean}"
  mod="${mod//\//.}"
  printf 'import %s\n' "$mod" >> "$audit"
  targets+=("@LeanWikiLib/+$mod")
done < <(cd "$wiki/LeanWikiLib" && { printf '%s\n' LeanWikiLib.lean; find LeanWikiLib -type f -name '*.lean'; } | LC_ALL=C sort -u)

# Imports must precede commands. The audit template's import is already provided.
sed '/^import Lean$/d' ci/AuditAxioms.lean >> "$audit"
lake build "${targets[@]}" 2>&1 | tee "$tmp/build.log"
if grep -E "declaration uses 'sorry'|declaration uses 'admit'" "$tmp/build.log"; then
  echo "Unfinished Lean proof detected." >&2
  exit 1
fi

# Errors from the transitive axiom audit propagate to the exit status.
lake env lean "$audit"
git diff --exit-code -- lake-manifest.json lean-toolchain
echo "Lean build and axiom audit passed."
