#!/usr/bin/env bash
# Repository architecture check: glm-oracle is a research repository and contains no Lean.
# All formal results live in LeanWiki and are cited by module, name and immutable SHA in
# research/THEOREMS.md (see AGENTS.md).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

status=0
lean_files="$(git ls-files | grep -E '(\.lean$|(^|/)lakefile\.(toml|lean)$|(^|/)lean-toolchain$|(^|/)lake-manifest\.json$|(^|/)\.lake/)' || true)"
if [ -n "$lean_files" ]; then
  echo "Lean/Lake artifacts are not allowed in a research repository:" >&2
  echo "$lean_files" >&2
  status=1
fi

ci_refs="$(git ls-files '.github/workflows/*' | xargs -r grep -l -E 'lean-action|lake build|lake env' || true)"
if [ -n "$ci_refs" ]; then
  echo "Lean CI is not allowed in a research repository:" >&2
  echo "$ci_refs" >&2
  status=1
fi

if [ "$status" -eq 0 ]; then
  echo "Architecture check passed: no Lean sources, Lake files or Lean CI."
fi
exit "$status"
