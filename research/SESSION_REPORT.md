# Session report — Hierarchical iid rate learning / KL activation / calibrated oracle

Date: 2026-12-09 (session continuation)

Reference HEADs at session start:
- LeanWiki: `fa5cef844c021f83b3c0e76faf1f8a1a09f1f22a` (unchanged relative to audit)
- GLM Oracle: `99cf618c1f871d1a6c6689ca45bd96ac355cd5fe` (includes prior `0ab7166` LearnOracleSupport merge)

## Theorems proved / verified this session

### LeanWiki — monotone soft-threshold magnitude iteration (Block A §4)

Module: `LeanWikiLib/Optimization/MonotoneMagnitudeIterate.lean`

| Declaration | Status |
| --- | --- |
| `magnitudeStep` / `magnitudeIter` | verified |
| `magnitudeStep_mono` | verified |
| `magnitudeStep_mapsTo_Icc` | verified |
| `magnitudeIter_from_z_antitone` | verified |
| `tendsto_magnitudeIter_from_z` | verified |
| `isFixedPt_greatestMagnitudeLimit` | verified |
| `fixedPoint_le_greatestMagnitudeLimit` | verified |
| `magnitudeIter_from_zero_monotone` | verified |
| `tendsto_magnitudeIter_from_zero` | verified |
| `isFixedPt_leastMagnitudeLimit` | verified |
| `leastMagnitudeLimit_le_fixedPoint` | verified |
| `leastMagnitudeLimit_le_greatest` | verified |

Compile: `lake build LeanWikiLib.Optimization.MonotoneMagnitudeIterate:olean` EXIT=0  
Axiom audit: all listed decls ⊆ `{propext, Classical.choice, Quot.sound}` (`AxiomAuditMonotoneMagnitudeIterate.lean` EXIT=0).

Hypotheses used: `a > 0`, `z ≥ 0`, `w` continuous + antitone, `w ≥ 0` on `[0,∞)`. No contractivity, no βmin, no two-point restriction.

### LeanWiki — two-point activation cost (Block B §6, partial)

Module: `LeanWikiLib/Analysis/LaplaceTransform/ActivationCostTwoPoint.lean`

| Declaration | Status |
| --- | --- |
| `twoPointPenalty` / `twoPointActivationCost` | verified |
| `twoPointPenalty_zero` / `twoPointActivationCost_zero` | verified |
| `twoPointPenalty_eq_majorant` / continuous majorant contact | verified |
| `twoPointWeight_deriv_eq_neg_var` (re-export) | verified |
| `HasDerivAt ρ'=w`, `g'=t Var`, `g≥0`, `g=KL` | **open** (eta/`convert` obstruction recorded) |

Compile + axiom audit EXIT=0; axioms ⊆ `{propext, Classical.choice, Quot.sound}`.

### GLM Oracle — semantic reclassification (Block A / P0 audit)

Docstring reclassification only (theorems preserved):
- `npmleNearGapPipeline` — feasibility / Lindsay packaging, **not** NPMLE maximizer
- `emECMEPipeline` — pilot-calibrated feasibility; notes `measurableSet_top` and pilot-as-estimator
- `ebMarginalPipeline` — same map as ECME tag; **not** EB marginal maximization

### GLM Oracle — calibrated oracle packaging (Block A §5, prior uncommitted work)

`LearnOracleSupport.lean` already contains (from prior path + local dirty tree, +732 lines beyond `0ab7166` content in some states):
- Borel measurability of `estimatedActivePilotMin`, certificate `(L,H,q)`, iterates, `scaledActiveCoefError`
- `tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor` (univariate Slutsky)
- Support recovery in-prob for all frozen iterates under βmin floor

**Not yet closed as the full §5 deliverable:**
- Joint `Fin s` CLT (only marginal / single-coordinate packaged)
- Constructive limit estimator `sign(Z) · ⨅_k |β^{(k)}|` with Borel measurability of the countable inf
- Explicit theorem labeled “calibrated-prior oracle” packaging `P(Ŝ=S)→1` + joint normality together

## Promoted to LeanWiki

1. `MonotoneMagnitudeIterate` (general monotone soft-threshold fixed-point theory)
2. `ActivationCostTwoPoint` (in progress)

## Oracle theorem status

| Target | Status |
| --- | --- |
| Calibrated active-`B̂` frozen EM: support recovery | **verified** (in-prob, all iterates) |
| Calibrated active-`B̂`: `φ/√n →ₚ 0` | **verified** under βmin floor + `log p = o(√n)` |
| Calibrated active-`B̂`: univariate `√n(β̂−β⁰) →d N(0,1)` | **written** (measurability + Slutsky); confirm olean/audit on current dirty tree |
| Calibrated active-`B̂`: joint `N_s(0,I)` | **open** |
| Authentic marginal `(η,H)` learning oracle | **open** (Block C) |
| Full NPMLE | **open** |

## Obstacles

1. Host disk pressure (~6–8 GB free); lake IR cleanup required; prior LearnOracleSupport rebuild failed with “Espacio en disco insuficiente”.
2. `g = KL` algebraic proof blocked on `field_simp`/`log_mul` association; deferred.
3. Pipeline labels historically overclaim NPMLE/EB/ECME; docs corrected, Lean names kept for compatibility.
4. `measurableSet_top` still used in DataDrivenLearning pipelines; Borel path exists only for active-`B̂` certificate in LearnOracleSupport.
5. Global Lip `(H−L)²/(4n)<1` still fails at oracle-scale `H`; monotone theory bypasses it for frozen magnitude iteration.

## Papers / dependencies still needed

- Winkler 1988 PDF (pending)
- Hellinger affinity / uniform LR bounds for Block C
- Measurable approximate argmax selectors for `J_n(η,H)`

## Commits

- LeanWiki: **uncommitted** (`MonotoneMagnitudeIterate`, `ActivationCostTwoPoint`, root import, axiom audits)
- GLM Oracle: **uncommitted** docstring reclassification; dirty `LearnOracleSupport.lean` (+CLT/measurability) may already include prior session work beyond `99cf618`

## Next obligations (dependency order)

1. Finish compile + axiom audit of `ActivationCostTwoPoint`; prove `g = KL` for two-point.
2. Confirm/olean-audit current `LearnOracleSupport` measurability + univariate TID; package joint `Fin s` CLT.
3. Define constructive limit estimator and prove Borel measurability of countable inf.
4. Exact-at-zero discontinuous majorant + two-update support stabilization (Block B §7–8).
5. Begin authentic marginal witness `π_(η,H)` (Block C).
