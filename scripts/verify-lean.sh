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

# Independent LeanWiki verification (same script as lean-wiki CI).
bash "$wiki/scripts/verify-lean.sh"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
audit="$tmp/Audit.lean"
targets=()
printf 'import Lean\n' > "$audit"

# Build and audit GlmOracle modules. LeanWiki was already verified above; import the
# umbrella so the axiom audit still sees LeanWikiLib declarations without rebuilding
# every wiki target a second time (which OOM'd GitHub-hosted runners).
while IFS= read -r file; do
  mod="${file%.lean}"
  mod="${mod//\//.}"
  printf 'import %s\n' "$mod" >> "$audit"
  targets+=("+$mod")
done < <({ printf '%s\n' GlmOracle.lean; find GlmOracle -type f -name '*.lean'; } | LC_ALL=C sort -u)
printf 'import LeanWikiLib\n' >> "$audit"

sed '/^import Lean$/d' ci/AuditAxioms.lean >> "$audit"

echo "Building GlmOracle modules..."
# Keep Actions logs small: capture full log, stream only errors/sorry hits.
set +e
lake build "${targets[@]}" >"$tmp/build.log" 2>&1
build_status=$?
set -e
if grep -E "error:|✘|✖" "$tmp/build.log" >/dev/null 2>&1; then
  grep -E "error:|✘|✖|warning:.*sorry|declaration uses" "$tmp/build.log" || true
fi
if [[ "$build_status" -ne 0 ]]; then
  echo "lake build failed (exit $build_status). Last 80 log lines:" >&2
  tail -n 80 "$tmp/build.log" >&2
  exit "$build_status"
fi
if grep -E "declaration uses 'sorry'|declaration uses 'admit'" "$tmp/build.log"; then
  echo "Unfinished Lean proof detected." >&2
  exit 1
fi

lake env lean "$audit"
git diff --exit-code -- lake-manifest.json lean-toolchain
echo "Lean build and axiom audit passed."
