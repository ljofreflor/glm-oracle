# [INFRA] Repair Lean verification workflow and axiom audit

## Mathematical objective

Restore remote Lean verification for GLM Oracle: every PR and every push to `main` must compile all `GlmOracle` modules against a pinned LeanWiki revision and transitively audit axioms in both libraries, accepting only `propext`, `Classical.choice`, and `Quot.sound`.

## Assumptions

- Toolchain: Lean `v4.37.0-rc1`.
- LeanWiki path dependency `../lean-wiki/LeanWikiLib` with pin file `ci/lean-wiki-revision`.
- Existing workflow on `origin/ci/lean-verification` is the intended infrastructure.

## Scientific motivation

Remote CI is required by the Mandatory Research Delivery Protocol before research formalizations (oracle theorems, NPMLE path, authentic marginal learning) can be marked fully delivered.

## Dependencies

- Prior failing Actions run: https://github.com/ljofreflor/glm-oracle/actions/runs/48128533022
- LeanWiki repair commit pin: `8c757930562357eadc88327d559361d4ef72e317`
- Branch with repair: `infra/lean-ci-repair` @ `7967dc5bc5fed6bf95e2ba1e4e54cfc1644f1a7d`

## Acceptance criteria

- [ ] Workflow runs on `pull_request` and `push` to `main`
- [ ] Checks out LeanWiki at the SHA in `ci/lean-wiki-revision`
- [ ] `scripts/verify-lean.sh` builds GlmOracle + LeanWikiLib and audits axioms
- [ ] `ci/AuditAxioms.lean` elaborates with `Nat`-annotated counters
- [ ] Remote CI green on the repair PR
- [ ] `AGENTS.md` contains Mandatory Research Delivery Protocol

## Verification evidence

- Local commit on `infra/lean-ci-repair`: `7967dc5`
- Root cause identical to LeanWiki: unannotated mutable counters inferred as `MessageData` after successful `lake build`
- Timeout raised to 180 minutes for dual-library build
- Push/issue creation blocked for EMU account `leonardo-jofre_csld1` (pull-only)

## Remaining limitations

Green remote CI awaits write access as `ljofreflor` (or collaborator with push). After LeanWiki CI repair merges, re-pin `ci/lean-wiki-revision` to the merged SHA if it differs from `8c75793`.
