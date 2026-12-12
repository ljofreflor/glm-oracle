# Theorem registry (glm-oracle)

This repository contains no Lean. Formal results live in [LeanWiki](https://github.com/ljofreflor/lean-wiki) and are cited here by module, declaration name and an **immutable commit SHA on LeanWiki `main`**. This repository never compiles or imports LeanWiki.

## Status categories

| Status | Meaning |
|---|---|
| `CONJECTURED` | Precisely stated, with no proof |
| `HEURISTIC` | A plausible argument, not a proof |
| `ANALYTICALLY_PROVED` | A complete pen-and-paper proof in this repository |
| `FORMALLY_VERIFIED` | A Lean proof merged on LeanWiki `main`; CI passed; axiom audit uses only `propext`, `Classical.choice`, `Quot.sound` |
| `NUMERICALLY_SUPPORTED` | Reproducible experiments in `experiments/`; not a proof |
| `REFUTED` | A counterexample or impossibility result |
| `SUPERSEDED` | Replaced by a stronger or corrected result (link the replacement) |

A result is `FORMALLY_VERIFIED` only after its LeanWiki PR is merged and the registry cites the merge SHA. While a LeanWiki PR is open, the result keeps its analytic status, and the open PR is noted in the table.

## Gamma–Exponential joint EM (Gaussian linear model)

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| T1 | EM monotonicity of `J` (orthogonal design) | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpEM.jointObj_le_emStep` @ `d28e597ac27dd8d5f84ec35e065d3b6ccb89f94c` | `joint-em-gamma-exp-proof.md` |
| T2 | Null-start oracle region, orthogonal design (Theorem A) | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpEM.nullStart_oracle`, `nullStart_oracle_bias` @ `d28e597` | `joint-em-gamma-exp-proof.md` |
| T3 | Monotonicity for any log-likelihood (surrogate condition) | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpEMDesign.jointObjGen_le_of_surrogate` @ `d28e597` | `joint-em-nonorthogonal-proof.md` |
| T4 | General design: region invariance without irrepresentability; null-start entry; oracle trajectories | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpEMDesign.designEMStep_region`, `designEMStep_nullStart`, `designEM_trajectory_oracle` @ `d28e597` | `joint-em-nonorthogonal-proof.md` |
| T5 | Selection consistency for a general design, regime `√(n log p) ≪ p ≪ n` | FORMALLY_VERIFIED | `LeanWikiLib.Statistics.GammaExpEMDesignOracle.tendsto_prob_designEMOracleEvent` @ `d28e597` | `joint-em-nonorthogonal-proof.md` |
| T6 | Oracle law transfer, given the classical oracle law (`hlaw`) | FORMALLY_VERIFIED (conditional on `hlaw`) | `LeanWikiLib.Statistics.GammaExpEMDesignOracle.tendsto_law_designEM_of_oracle` @ `d28e597` | `joint-em-nonorthogonal-proof.md` |
| T7 | Joint MAP in `(a, c)` is unbounded for free `c` (`p ≥ 2`) and for free `a` | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpHyper.freeC_unbounded`, `freeA_unbounded`, `hyperC_unbounded`, `hyperA_bounded` @ `d28e597` | `joint-em-nonorthogonal-proof.md` |

## High dimension (p ≫ n), issue #14

H1–H5 and H7 are merged on LeanWiki `main` as `36d7cf6e9157253830b0d9715bcf67bf1bd09adb` (PR #16, squash merge; PR CI passed on the rebased branch, runs 48943969605 and 48943975001; local axiom audit 57/57 standard).

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| H1 | Monotonicity of `J` for `a ≥ 0`, including the improper `a = 0` | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpEMHighDim.jointObjGen_le_designEMStep_nonneg` @ `36d7cf6` | `highdim-em-improper-proof.md` §0 |
| H2 | The null start `(0, p/c)` is absorbing when `‖Xᵀy‖∞ < (a+1)p/c`; with probability → 1 when `n/p → 0` | FORMALLY_VERIFIED | `...GammaExpEMHighDim.designEMStep_nullStart_absorbing`; `LeanWikiLib.Statistics.GammaExpEMHighDimOracle.tendsto_prob_nullAbsorbed` @ `36d7cf6` | §1 |
| H3 | Generalized region `L ≤ H ≤ p/c`, under `cL ≤ p − (a+1)s`: invariance (no irrepresentability) and entry from `(0, L)` | FORMALLY_VERIFIED | `...GammaExpEMHighDim.genEMStep_region`, `genEMStep_entry`, `genEM_trajectory_oracle` @ `36d7cf6` | §2 |
| H4 | Oracle property from `(0, L)` with `√(n log p) ≪ L ≪ min(n b₀, p)`, no condition on `p/n`, vanishing `b₀ ≫ √(log p/n)` allowed; `‖β^m − β^{or}‖∞ = O(1/(n b₀))` | FORMALLY_VERIFIED | `...GammaExpEMHighDimOracle.tendsto_prob_lowStartOracleEvent` @ `36d7cf6` | §2, §3 |
| H5 | Intrinsic start `H₀ = min(√(T‖Xᵀy‖∞)/(a+1), p/(2c))`: oracle property for fixed `b₀` when `log p/n → 0` and `n log p/p² → 0` | FORMALLY_VERIFIED | `...GammaExpEMHighDimOracle.tendsto_prob_intrinsicOracleEvent` @ `36d7cf6` | §4 |
| H6 | Intrinsic start with vanishing beta-min, `b₀ ≫ (log p/n)^{1/4}√‖β*‖₁` | ANALYTICALLY_PROVED | — | §4 |
| H7 | The intrinsic start detects the global null: if `0 < ‖Xᵀy‖∞ < T`, the first step is `β = 0` | FORMALLY_VERIFIED | `...GammaExpEMHighDim.intrinsic_first_step_zero` @ `36d7cf6` | §4 |
| H8 | Entry without irrepresentability | CONJECTURED (open) | — | FRONTIER |

## Improper a = 0 prior, issue #15

P1–P3 are merged on LeanWiki `main` as `257949a7d2411c3a56701dae0b1b94660e741cea` (PR #18, squash merge; PR CI passed on the rebased branch, runs 48945290760 and 48945294198; local axiom audit 22/22 standard).

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| P1 | λ-marginal: `∫(λ/2)e^{−λ|t|}λ⁻¹e^{−λ/H}dλ = H/(2(1+H|t|))` | FORMALLY_VERIFIED | `LeanWikiLib.Statistics.ImproperGammaExpPropriety.integral_laplace_improper` @ `257949a` | `highdim-em-improper-proof.md` §5 |
| P2 | Posterior with `H ~ Exp(c)` is proper iff every column of `X` is nonzero (any `n`, `p`, rank) | FORMALLY_VERIFIED | `...ImproperGammaExpPropriety.evidence_lt_top_iff`, `evidence_pos` @ `257949a` | §5 |
| P3 | Hyperpriors on `H` with infinite mass on `(1, ∞)` (flat, `dH/H`) give infinite evidence for every `X`, `y` | FORMALLY_VERIFIED | `...ImproperGammaExpPropriety.lintegral_margLik_mul_eq_top`, `flat_hyperprior_evidence_eq_top`, `scaleInvariant_hyperprior_evidence_eq_top` @ `257949a` | §5 |
| P4 | Sharp tail: `C'(log(1+H))^p ≤ m(y|H) ≤ C·H` | ANALYTICALLY_PROVED | — | §5, remark 3 |
| P5 | Propriety for GLMs (logistic, Poisson) | CONJECTURED (open) | — | — |

## Duality and certified β-steps (P1 §6), issue #14

D1–D4 are merged on LeanWiki `main` as `1f37d9aefa67321ed59e76195fa5b2ff8d5d92c5` (PR #20, squash merge; PR CI passed before the merge; local axiom audit 11/11 standard).

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| D1 | Weighted-LASSO gap identity, weak duality, and strong duality at KKT points | FORMALLY_VERIFIED | `LeanWikiLib.Optimization.WeightedLassoDuality.dualGap_eq`, `dualGap_nonneg`, `dualGap_resid_eq_zero` @ `1f37d9a` | LeanWiki `wiki/theorems/weighted-lasso-duality-gap-safe.md` |
| D2 | `‖u − u*‖² ≤ 2·gap` | FORMALLY_VERIFIED | `...WeightedLassoDuality.dual_dist_sq_le` @ `1f37d9a` | same |
| D3 | Gap Safe screening for every KKT point (weighted version) | FORMALLY_VERIFIED | `...WeightedLassoDuality.gapSafe_screen` @ `1f37d9a` | same |
| D4 | Certified inexact β-step: certified active set, plus `κ(β_j − β̂_j)² ≤ 2·gap` under a restricted eigenvalue on the unscreened set | FORMALLY_VERIFIED | `...WeightedLassoDuality.certified_step` @ `1f37d9a` | same |
| D5 | Inexact EM steps with `P(β') ≤ P(β)` are monotone (generalized EM) | FORMALLY_VERIFIED | `LeanWikiLib.Shrinkage.GammaExpEMDesign.jointObjGen_le_of_surrogate` @ `d28e597` | `joint-em-nonorthogonal-proof.md` |
| D6 | The oracle region is invariant under certified inexact steps with gap `≤ κδ²/2`, with margins shrunk by `δ` | HEURISTIC (direct from D4 + H3; not written) | — | — |

## Legacy formalization in this repository

The former `GlmOracle/` library (984 declarations) is now `LeanWikiLib.OracleLasso` on LeanWiki `main` @ `fa890bf` (PR #14). Modules `GlmOracle.X` became `LeanWikiLib.OracleLasso.X`, and the declaration namespace `GlmOracle` became `OracleLasso`; declaration names are otherwise unchanged. Its sources were removed from this repository in glm-oracle PR #16, after all 91 files were compared with the migrated copies modulo this renaming (issue #12). Earlier documents that cite `GlmOracle.*` declarations refer to the corresponding `OracleLasso.*` declarations @ `fa890bf`.
