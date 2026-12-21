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

## Inverse prior design: inverse Laplace characterization and singular limits, issue #22

Analytic source: `inverse-laplace-singular-proof.md`. Merged on LeanWiki `main`:
- `LeanWikiLib.Analysis.LaplaceTransform.InverseWeight` as `2239c30752f948725f4c0f141d14183357eabb4d` (PR #25, issue #23, squash merge; PR CI passed, runs 49012659296 and 49012665516; main CI run 49018974937 passed; local axiom audit 21/21 standard);
- `LeanWikiLib.Analysis.LaplaceTransform.SingularPenalty` as `427c2cf127a252b44a82d0ca4c8443fb8728f2f1` (PR #26, issue #24, squash merge; PR CI passed on the branch rebased onto `2239c30`, runs 49019027973 and 49019031653; main CI run 49020391968 passed; local axiom audit 16/16 standard);
- `LeanWikiLib.Probability.LaplaceLocationLimit` and `LeanWikiLib.Analysis.LaplaceTransform.EscapeSelection` as `7844d8099b75087c3764e5f3e3850b2b2f2acfab` (PR #28, issue #27, squash merge; PR CI passed, runs 49054400311 and 49054406358; main CI run 49059083182 passed; local axiom audit 20/20 standard). Research issue: glm-oracle #24.

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| I1 | Equal EM weights `w = m₂/m₁` on `(0,∞)` force `π|_{(0,∞)} = Cπ'|_{(0,∞)}` | FORMALLY_VERIFIED | `LeanWikiLib.Analysis.LaplaceTransform.InverseWeight.restrict_Ioi_eq_smul_of_emWeight_eq` @ `2239c30` | §1.1 |
| I2 | The only freedom is the boundary atom at `λ = ∞` (spike at `β = 0`): `π_C = Cπ₁ + (1 − CI)δ_∞`, `0 < C ≤ 1/I` | FORMALLY_VERIFIED | `...InverseWeight.extLaw_classification`, `extWeight_eq_emWeight`, `tendsto_extLaplace_nhdsGT_zero`, `integral_Ioi_zero_lapMom_one` @ `2239c30` | §1.2 |
| I3 | Admissibility iff: `w` is an EM weight iff a positive, completely monotone, integrable `E` on `(0,∞)` solves `E′ = −wE` | FORMALLY_VERIFIED | `...InverseWeight.emWeight_admissible_iff`, `exists_lapMom_one_eq_of_completelyMonotone` @ `2239c30` | §1.3 |
| I4 | `w = E_{ν_t}λ`, `w′ = −Var_{ν_t}`, `w^{(k)} = (−1)^k κ_{k+1}(t)`; `w` completely monotone on `(t₀,∞)` iff `ν_{t₀}` is infinitely divisible | `w′ ≤ 0`: FORMALLY_VERIFIED (`...InverseWeight.emWeight_deriv_nonpos` @ `2239c30`); cumulant identities: ANALYTICALLY_PROVED; ID equivalence: classical (Feller II §XIII.7) | — | §1.4 |
| I5 | Two-point laws are admissible but their `w` is not completely monotone: Bernstein is sufficient, not necessary | ANALYTICALLY_PROVED | — | §1.4 |
| S1 | Spike invisibility: `w`, Lebesgue-MAP, one-step and Lebesgue-EM estimators do not depend on the spike weight `ω` | ANALYTICALLY_PROVED | — | §2 |
| S2 | In the latent-rate EM on `(0,∞]`, exact zeros are absorbing (`E[λ | β = 0] = ∞`) | ANALYTICALLY_PROVED | — | §2 |
| J1 | L0 + L1 limit of two-point size-biased penalties; convergence of minimizers (monotone Γ-limit) | FORMALLY_VERIFIED | `LeanWikiLib.Analysis.LaplaceTransform.SingularPenalty.tendsto_tpPenalty`, `tpPenalty_mono`, `isMin_L0L1_of_tendsto` @ `427c2cf` | §3.1 |
| J2 | General representation `κ1{t>0} + ρ_c` and converse (jump ⇔ escaping size-biased mass) | ANALYTICALLY_PROVED | — | §3.2 |
| J3 | Inverse-size-weighting obstruction: the rate law loses the escaping atom (`π_M({M}) → 0`); tightness bound | FORMALLY_VERIFIED | `...SingularPenalty.tendsto_tpRateAtom`, `invSize_tail_le` @ `427c2cf` | §3.3 |
| J4 | Dichotomy: escaping rate mass forces `ρ_n(t) → ∞` for every `t > 0` | FORMALLY_VERIFIED | `...SingularPenalty.tendsto_penalty_atTop_of_escape`, `sizeBiased_laplace_le` @ `427c2cf` | §3.4 |
| J5 | Mixed reference measure `δ₀ + h⁻¹Leb`: jump `κ_h = log(2ω/(h(1−ω)E_Gλ))` | ANALYTICALLY_PROVED | — | §3.5 |
| G1–G5 | Gamma benchmark: ratio bound, `w(0)/w(d) = 1 + Hd`, no jump in any limit (`a ≥ 0`), rescaled L0 limit, one-step gap `w(d) > nτ²/d` | FORMALLY_VERIFIED | `...SingularPenalty.gammaWeight_ratio_lt`, `gammaWeight_zero_div`, `gammaPenalty_le`, `gamma_limit_no_jump`, `tendsto_gammaPenalty_rescaled`, `gamma_oneStep_gap` @ `427c2cf` | §4 |
| V1–V3 | Oracle constraints: two linear moment constraints, by monotonicity of `w`; convex feasible set; extreme points with `≤ 3` atoms (Winkler 1988) | ANALYTICALLY_PROVED (V3 cites Winkler) | `OracleLasso.PriorFeasibility.admissible_nonempty` @ `fa890bf` (nonemptiness) | §5.1–5.2 |
| V4 | For `w`-based and Lebesgue-penalized estimators a singular component is never necessary | ANALYTICALLY_PROVED | — | §5.3 |
| V5 | For posterior-probability rules (Hamming Bayes rule, posterior median), exact zeros require a positive spike | ANALYTICALLY_PROVED | — | §5.3 |
| N1–N3 | NPMLE on `[0,∞]`: existence, `≤ p` atoms, no mass at `0`; identifiability of `π` on `(0,∞]` (Stieltjes); Lindsay boundary test `D(∞) > 1` | ANALYTICALLY_PROVED | — | §6 |
| N4 | The NPMLE boundary atom is weakly identified in finite samples: the likelihood barely separates the atom at `∞` from large finite rates. Correction (issue #24): the split reported in §8 came from early-stopped EM; at the converged NPMLE it is decided by `sign Q` (N6, N8) | NUMERICALLY_SUPPORTED | — | §8, §8.1; `experiments/sim_npmle_boundary.py`, `experiments/sim_npmle_gridtop.py` |
| N5 | Escape is flat for the likelihood and decisive for LMAP: moving the spike mass `ε` to a finite rate `M` changes `ℓ` by `o(1)`, and for `M` large LMAP sets every `|z| ≤ a` to zero (unique minimizer); LMAP with the spike kept selects every `n|z| > w(0+)` | N5.1–N5.2: FORMALLY_VERIFIED; N5.3–N5.4: ANALYTICALLY_PROVED | `LeanWikiLib.Probability.LaplaceLocationLimit.tendsto_sum_log_escape`, `LeanWikiLib.Analysis.LaplaceTransform.EscapeSelection.eventually_lmap_kills` @ `7844d80` | §6.1 |
| N6 | Boundary curvature: `λ²(K(z,λ) − φ_σ(z)) → φ_σ″(z)`; `D(λ) = D(∞) + σ⁻⁴Qλ⁻² + o(λ⁻²)`; a maximizer charging `∞` has `Q ≤ 0` | FORMALLY_VERIFIED for every bounded `C²` noise kernel `g_j`; the Gaussian instance `g_j″(0) = φ_σ″(z_j)` is ANALYTICALLY_PROVED | `...LaplaceLocationLimit.tendsto_sq_mul_integral_lapKernel_sub`, `tendsto_sq_mul_lindsay_sub`, `lindsay_curvature_nonpos` @ `7844d80` | §6.1 |
| N7 | `w_π(t) ≤ sup supp π_f` for `t ≥ 0`; `w(0+) ≥ nτ` forces mass at `λσ ≥ √(2 log p)` | FORMALLY_VERIFIED | `...EscapeSelection.emWeight_le_of_support` @ `7844d80` | §6.1 |
| N8 | `sign Q(π̂)` is a fluctuation; `Q ≤ 0` in 50–60% of data sets; on that event the converged NPMLE puts the null mass on the atom and spike-blind LMAP is dense (32/33), never when `Q > 0` (0/27) | HEURISTIC (CLT) + NUMERICALLY_SUPPORTED | — | §6.1, §8.1; `experiments/sim_npmle_gridtop.py` |
| N9 | Posterior probabilities of closed neighborhoods `[Λ, ∞]` are weakly continuous on `[0,∞]`; a stable selection rule must treat a neighborhood of `∞` as null (compactified PIP, `Λ = nτ`) | continuity: ANALYTICALLY_PROVED; calibration `Λ = nτ`: HEURISTIC; selection: NUMERICALLY_SUPPORTED | — | §6.1, §8.1 |
| L1 | Learning to feasibility: the NPMLE satisfies the oracle constraints with probability → 1 | **REFUTED (numerically) for the spike-blind plug-in form** (C12a/C12b): N5–N7 give the mechanism, N8 its non-vanishing probability. Open for the compactified PIP (C12d) | — | §6.1, §9 item 17 |

## Dynamics of the endogenous Park–Casella EM, issue #26

Analytic source: `em-dynamics-proof.md`.

These rows were numbered D0–D10 until 2026-12-13, which collided with the duality rows D1–D6 above; they are now E0–E10. Documents written before that date cite them as D0–D10 in the context of `em-dynamics-proof.md`.

LeanWiki formalization: issue #29, PR #30 (https://github.com/ljofreflor/lean-wiki/pull/30), squash-merged on `main` as `41652556e4e1b8c642ea4573372763b06a34d721`. PR CI passed (runs 49071350483 and 49071381871); main CI run 49133760401 (https://github.com/ljofreflor/lean-wiki/actions/runs/49133760401) passed on the merge commit. Local axiom audit: 22 + 7 declarations, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).

Only the components named in the LeanWiki column are formally verified; the remaining parts of each row keep their analytic status.

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| E0 | Audit of the historical derivations. The E-step and the β and λ M-steps are correct. The historical σ-step (L1 substitute) is not an M-step away from fixed points. Exact zeros are absorbing. The scalar toy was run at the fold `z = 2` | ANALYTICALLY_PROVED | — | §1 |
| E1 | Reduction to `F_z(b,h) = (zb/(b+h), h√(2/(1+hb)))` (orthogonal design, known σ); profile over the rate gives `log|β|` | profile inequality: FORMALLY_VERIFIED; reduction: ANALYTICALLY_PROVED | `LeanWikiLib.Optimization.NormalExpEMDynamics.profile_rate` @ `4165255` | §2 |
| E2 | Fixed points: `b+h = z`, `hb = 1`; none for `z < 2`; `(b_±, 1/b_±)` for `z ≥ 2` | FORMALLY_VERIFIED | `LeanWikiLib.Optimization.NormalExpEMDynamics.isFixed_iff`, `no_fixed_of_lt_two`, `fixed_eq_bPlus_or_bMinus`, `bPlus_fixed` @ `4165255` | §3 |
| E3 | Local type: trace `u+3/4`, determinant `u/2`; `b₊` stable node, `b₋` saddle, fold at `z = 2` with eigenvalues `{1, 1/4}` | FORMALLY_VERIFIED | `LeanWikiLib.Optimization.NormalExpEMDynamics.jacobian_at_fixed`, `jacobian_trace_det`, `upper_branch_node`, `lower_branch_saddle`, `fold_eigen` @ `4165255` | §3 |
| E4 | Competitive-order monotonicity in the state and in `z`; global dichotomy from `b₀ = z`, `0 < h₀ ≤ 1/z`; collapse from every start when `z < 2`; the cone above `b₊` lies in the basin | FORMALLY_VERIFIED | `LeanWikiLib.Optimization.NormalExpEMDynamics.emMap_mono`, `emMap_mono_z`, `orbit_below`, `orbit_mono_z`, `limit_fixed`, `collapse_of_super`, `converge_of_super`, `dichotomy_ls_start`, `collapse_all`, `basin_cone` @ `4165255` | §5 |
| E5 | Fold delay: collapse time `≈ 6π/√(2−z)`, `b_k − 1 ≈ 6/k` at `z = 2`, upper-branch rate `1 − √(z−2)/3` | normal form: ANALYTICALLY_PROVED; passage-time asymptotics: HEURISTIC (standard bottleneck estimate) + NUMERICALLY_SUPPORTED | — | §4; `experiments/sim_em_dynamics_scalar.py` |
| E6 | Shared rate: monotone orbits; limits satisfy `H B̄ = 1`, `B_j ∈ {0, z_j − H}`; collapse when `H·mean(z−H)₊ < 1` for all `H > 0`, in particular when `mean z² < 4` | FORMALLY_VERIFIED | `LeanWikiLib.Optimization.NormalExpEMSharedRate.sharedMap_mono`, `shared_monotone_orbit`, `shared_limit`, `shared_collapse`, `shared_collapse_of_meanSq` @ `4165255` | §7 |
| E7 | Shared-rate limit is soft thresholding at the smallest root `H* ≥ h₀` of `G(H) = 1`; the trajectory sweeps the soft-thresholding path, so a good intermediate threshold is abandoned when `H*` is larger (always under collapse) | ANALYTICALLY_PROVED | — | §7 |
| E8 | Individual rates: tolerance supports are upper sets `{z_j > c_k}`, nested, with `c_k ↑ 2`; oracle-window criterion (transient iff `max_null z < min_signal z < 2`) | ANALYTICALLY_PROVED + NUMERICALLY_SUPPORTED | uses `orbit_mono_z`, `dichotomy_ls_start` @ `4165255` | §5, §8 |
| E9 | Limit selector `|Z_j| > 2σ/√n`; null inclusion 4.55% for every `n` and `p`; no selection consistency for `p > s` (refutes O-TM-lambda-i item 1 for the unrestricted EM); oracle normality of the active block for fixed `β_j ≠ 0` | ANALYTICALLY_PROVED | — | §9 |
| E10 | Estimated σ: at a limit, `σ̂/σ = r(p/n)` solves the self-consistency equation; `r = 0.94, 0.72, 0.35` at `p/n = 0.1, 0.5, 0.9`; no positive solution at `p = n` | HEURISTIC (assumes convergence) + NUMERICALLY_SUPPORTED | — | §9 |

## Scale-family rate hierarchies and the oracle EM-LASSO, issue #28

Analytic source: `scale-family-oracle-proof.md`.

LeanWiki formalization: issue #31, PR #32 (https://github.com/ljofreflor/lean-wiki/pull/32), squash-merged into LeanWiki `main` as `c7ca66a44a7ccaee2a08b7a12909bca2d6339d40`.
- Modules: `LeanWikiLib.Shrinkage.ScaleFamilyEM`, `LeanWikiLib.Shrinkage.ScaleFamilyEMInvariant`, `LeanWikiLib.Statistics.ScaleFamilyOracle`.
- Axiom audit (`AxiomAuditScaleFamilyEM.lean`): 28 declarations, only `propext`, `Classical.choice`, `Quot.sound`.
- CI: PR runs 49138937243 and 49138979172 passed; main run 49168706067 on `c7ca66a` passed.
- A row is `FORMALLY_VERIFIED` only for the parts its Lean declarations state. Other parts keep their analytic status: the `(1+ε)` constant, general M-step existence, and the Gaussian-maximum half of SF12.

| ID | Statement | Status | LeanWiki reference (@ `c7ca66a`) | Analytic source |
|---|---|---|---|---|
| SF1 | Identity `x·mom1 + ∫ψ q_x = (a+1)·mom0` for `g = Cu^{a−1}e^{−V}`, `V′ ≥ 0`, `a > 0`, `E U² < ∞` | FORMALLY_VERIFIED | `ScaleFamilyEM.tilt_identity`, `BaseLaw.identity` | §1 |
| SF2 | `t·w_H(t) ≤ a+1` for every `H`, `t`; `E[ψ \| t] = a+1 − t w`; `w_H(0) = RH`, `R = E U²/E U` | FORMALLY_VERIFIED | `BaseLaw.mul_scaleWeight_le`, `BaseLaw.psiMom_div`, `BaseLaw.nullRatio_pos`, `scaleWeight_eq_posteriorMean` | §1 |
| SF3 | Gamma recovered: `w = H(a+1)/(1+Ht)` (GDP weight), `R = a+1`, `ψ = u` | FORMALLY_VERIFIED | `scaleWeight_gamma`, `nullRatio_gamma`, `baseLaw_gamma`, `psi_gamma` | §1, §5 |
| SF4 | `L_G(x) → κ` iff `mom0 ∈ RV_{−κ}` iff `F₁ ∈ RV_κ` at `0` | ANALYTICALLY_PROVED modulo cited BGT Thm 1.7.1–1.7.2 | — | §2 |
| SF5 | M-step: strict concavity in `log H′`, uniqueness; existence by IVT (properness forces `ψ(∞) > a`); Gamma quadratic; `V = u^r`: `cH^{r+1} + apH^r = rΣE[λ^r]` | uniqueness and Gamma case: FORMALLY_VERIFIED; general existence: ANALYTICALLY_PROVED, not formalized | `mTerm_anti`, `mStep_unique`, `isMStep_gamma_iff`, `isMStep_gamma_hStep`, `mTerm_gamma` | §3 |
| SF6 | Bracket: `cL ≤ p − (a+1)\|supp β\|` ⇒ `min(H,L) ≤ H′ ≤ max(H, p/c)` | FORMALLY_VERIFIED | `mStep_lower`, `mStep_upper`, `sum_lower` | §3 |
| SF7 | Fixed point: `cĤ = p − Σ|β̂_j|w(|β̂_j|)`, so `(p − (a+1)ŝ)/c ≤ Ĥ ≤ p/c` (`H` pinned by the hyperprior) | FORMALLY_VERIFIED | `fixedPoint_identity`, `fixedPoint_bracket` | §3 |
| SF8 | Deterministic trajectory theorem: under (cap), (null), (first), (inv), support `= S`, floors `f_k` and `H ≥ H⁰` for all `m ≥ 1`; bias `≤ A/(n f_k)` for `m ≥ 2`; no convergence assumed | FORMALLY_VERIFIED | `ScaleFamilyEMInvariant.trajectory_inv`, `trajectory_oracle`, `trajectory_bias`, `scaleEM_trajectory_oracle`, `exists_gammaTrajectory` | §4 |
| SF9 | Oracle property from the universal start `H⁰ = nτ_n/R`: `p → ∞`, `log p = o(n)`, `√(n log p) = o(p)`, `s` fixed, `β_min ≥ (2+ε)τ_n`; `sup_{m≥2} √n‖β_S − β̂^{or}_S‖∞ ≤ (a+1)/(ε√(2(1+δ)log p)) → 0` | FORMALLY_VERIFIED (with `(2+ε)τ_n`; the sharp `(1+ε)` is SF10, analytic) | `ScaleFamilyOracle.oracleEvent_superset`, `tendsto_prob_oracleEvent`, `tendsto_sqrt_n_bias` | §4 |
| SF10 | Sharp constant: `(1+ε)τ_n` suffices (separate active-noise event); below `(1−ε)τ_n` the active is killed at step 1 and absorbed | ANALYTICALLY_PROVED | — (frontier) | §4.3 |
| SF11 | Necessary conditions for the universal start: `E U² < ∞` (N1); `inf supp G = 0`, else `√n·bias ≥ u₀√(2 log p)/R` (N2); degenerate `G` fails (N3) | ANALYTICALLY_PROVED | — | §6.1 |
| SF12 | Equilibrium necessity: a zero coordinate of a fixed point has `\|Z_j\| ≤ Rp/(cn)`; with `Rp/c ≤ (1−η)√(2n log p)` every fixed point has a false positive w.p. → 1 | deterministic part: FORMALLY_VERIFIED; probability: ANALYTICALLY_PROVED (classical Gaussian maximum), not formalized | `ScaleFamilyEMInvariant.fixedPoint_zero_le`, `fixedPoint_falsePositive` | §6.1 |
| SF13 | LS start fails: nulls with `\|ε_j\| ≥ 2√A` survive forever | ANALYTICALLY_PROVED + NUMERICALLY_SUPPORTED | — (floor invariance is `trajectory_inv`) | §6.3 |
| SF14 | Family classification (Gamma, gen. Gamma, Weibull, half-normal, beta prime `b > 2`: oracle; beta prime `b ≤ 2`, Pareto, degenerate: not oracle) | ANALYTICALLY_PROVED (through SF2, SF9, SF11) + NUMERICALLY_SUPPORTED | — | §5 |
| SF15 | Lognormal: `L_G(x) ~ log x/σ²`; oracle only for `β_min ≫ log p/√n` | HEURISTIC (Laplace method) + NUMERICALLY_SUPPORTED | — | §6.2 |
| SF16 | `Cov(λ_i, λ_j) = Var(H)E[U]²`; Gamma–Exp `Corr = a/(a+2)`; positive dependence neither necessary (frozen `H`) nor sufficient (degenerate, Pareto) | ANALYTICALLY_PROVED | — | §6.4, §7 |
| SF17 | Learned `H` removes transient first-step false positives (exact at the final iterate more often than at every iterate) | NUMERICALLY_SUPPORTED | — | §6.4, §9 |

## Affine-equivariant hierarchical EM-LASSO, issue #30 (RQ10)

Analytic source: `affine-equivariance-proof.md`.

LeanWiki formalization: issue #33, PR #34 (https://github.com/ljofreflor/lean-wiki/pull/34), squash-merged into LeanWiki `main` as `9db2f150fc70c90d8a67e4a3f3de37d480109782` (`9db2f15`). PR CI runs 49175054828 and 49175058691 passed; main CI run 49176410034 passed.
- Modules: `LeanWikiLib.Statistics.AffinePredictorTransform`, `LeanWikiLib.Optimization.WeightedLassoEquivariance`, `LeanWikiLib.Shrinkage.ScaleFamilyEMEquivariance`, `LeanWikiLib.Probability.GaussianOrthogonalImage`, `LeanWikiLib.Statistics.AffineOracleTransfer`.
- Axiom audit (`AxiomAuditAffineEquivariance.lean`): 55 declarations, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).
- All declarations below are at `9db2f15`. FORMALLY_VERIFIED covers exactly the listed declarations. Parts marked as not formalized keep analytic status.

| ID | Statement | Status | LeanWiki reference (@ `9db2f15`) | Analytic source |
|---|---|---|---|---|
| AF1 | Group action `X' = XD + 1bᵀ`, `T(β₀,β) = (β₀ − bᵀD⁻¹β, D⁻¹β)`: linear predictor and support preserved; bijection; composition; elementary one-column map; negative scales allowed | FORMALLY_VERIFIED | `AffinePredictorTransform.linPred_affParam`, `affParam_ne_zero_iff`, `affParamEquiv`, `affParam_comp`, `affDesign_elementary`, `affParam_elementary` | §1 |
| AF2 | sd and centered norm scale by `\|d_j\|`; centered intercept invariant; `θ'_j = sign(d_j)θ_j`; constant columns (`sd = 0`) preserved, exclusion convention equivariant | FORMALLY_VERIFIED | `colSd_affDesign`, `colCNorm_affDesign`, `cInt_affParam`, `mul_affParam`, `abs_mul_affParam`, `colSd_eq_zero_iff`, `colSd_affDesign_pos_iff` | §2 |
| AF3 | Characterization: a design-indexed rate prior is equivariant iff the law of `λ/s(X)` is constant on orbits (both directions); design-free intrinsic laws are sufficient | FORMALLY_VERIFIED | `ScaleFamilyEMEquivariance.prior_equivariant_iff`, `prior_equivariant_of_intrinsic` | §3 |
| AF4 | Laplace Jacobian `\|d_j\|` for densities and every (proper or improper) scale mixture; `J_{X'}(Tx) = J_X(x) + Σ log\|d_j\|` | FORMALLY_VERIFIED | `laplaceDens_affine`, `laplaceMix_affine`, `laplaceMix_intrinsic`, `logPost_stateMap` | §4 |
| AF5 | E-step on intrinsic rates: `w'_j = \|d_j\|w_j`; Gamma weight `s_j(a+1)/(1/H + s_j\|β_j\|)` | FORMALLY_VERIFIED | `emW_stateMap`, `emW_gamma` | §5 |
| AF6 | Minimizer sets of the weighted LASSO with intercept correspond, `𝓑_{X'}(\|d\|w) = T𝓑_X(w)`, for every loss of the linear predictor (no convexity or uniqueness) | FORMALLY_VERIFIED | `WeightedLassoEquivariance.isWLIntMin_affParam_iff`, `wlIntMinSet_affDesign` | §6 |
| AF7 | Intrinsic tie-break (centered intercept + intrinsic coefficients): equivariant; unique for convex loss; exists for continuous loss | FORMALLY_VERIFIED | `qForm_affParam`, `isTieBreak_affParam_iff`, `isTieBreak_unique`, `exists_isTieBreak` | §6 |
| AF8 | H-step invariant; Gamma H-step `hStep(Σ ω_H(t_j))` with intrinsic moments; the original-unit `hStep(Σ w_j)` is not invariant | FORMALLY_VERIFIED | `isMStep_intrinsic_affParam`, `isMStep_intrinsic_gamma_iff`, `originalUnits_hStep_not_invariant(_example)` | §7 |
| AF9 | **Main theorem.** `F_{X'}∘T = T∘F_X`; selected trajectories with `x'⁽⁰⁾ = Tx⁽⁰⁾` satisfy `x'⁽ᵏ⁾ = Tx⁽ᵏ⁾` for all `k`; support, `β' = D⁻¹β` and `H' = H` at every iteration, finite samples, no convergence assumed | FORMALLY_VERIFIED | `isAffEMStep_conj`, `isAffTraj_stateMap_iff`, `affTraj_eq_stateMap`, `selTraj_equivariant`, `selTraj_support`, `stateMap_nullStart` | §8 |
| AF10 | Non-vacuity: for Gamma and orthogonally standardizable designs, exact trajectories exist and are selected trajectories | FORMALLY_VERIFIED | `AffineOracleTransfer.exists_affTraj_gamma`, `isSelTraj_of_isAffTraj_stdOrth` | §8 |
| AF11 | Orthogonal standardized design: unique β-step `(ȳ, soft(w/n, ζ))`; EM trajectories are sequence-model trajectories with `ζ = Zᵀy/n` | FORMALLY_VERIFIED | `wlIntObj_stdOrth`, `isWLIntMin_stdOrth_iff`, `isAffTraj_stdOrth` | §9 |
| AF12 | Deterministic oracle transfer of SF8 in intrinsic units; `ζ = D⁻¹β* + Zᵀε/n` | FORMALLY_VERIFIED | `affEM_oracle_transfer`, `zeta_model` | §9 |
| AF13 | Probabilistic oracle transfer (beta-min `(2+ε)τ` in intrinsic units, `σ = 1`) for iid `N(0,1)` errors; the law `Zᵀε/n ~ iid N(0,1/n)` is derived from `ZᵀZ = nI` (rotation invariance) | FORMALLY_VERIFIED | `preimage_oracleEvent_subset`, `tendsto_prob_affOracleEvent`, `GaussianOrthogonalImage.map_pi_gaussianReal_of_orthogonal_rows`, `map_noiseMap_gaussian`, `tendsto_prob_affOracleEvent_gaussian` | §9 |
| AF14 | Dual feasibility on `1ᵀu = 0`, duality gap and Gap Safe test outcome invariant; translations matter off `1ᵀu = 0` | feasibility, test outcome, translation counterexample: FORMALLY_VERIFIED; gap invariance and validity of the intercept Gap Safe rule: ANALYTICALLY_PROVED, not formalized | `dualFeasible_affDesign_iff`, `screenTest_affDesign_iff`, `corr_affDesign_of_sum_zero`, `corr_translation_ne` | §11 |
| AF15 | Counterexamples: column mixing changes support; plain LASSO changes support under rescaling | FORMALLY_VERIFIED + NUMERICALLY_SUPPORTED | `mixing_changes_support`, `unstandardized_lasso_not_invariant` | §1, §12 |
| AF16 | GLM algorithmic equivariance (score, Fisher information, KKT, penalized IRLS subproblem, GEM relation, dispersion); invariant weighted irrepresentability | penalized IRLS subproblem (through AF6, any `L(η)`) and score scaling on `1ᵀu = 0`: FORMALLY_VERIFIED; Fisher information, GEM relation, dispersion and weighted irrepresentability: ANALYTICALLY_PROVED, not formalized | `isWLIntMin_affParam_iff` (AF6), `AffinePredictorTransform.corr_affDesign_of_sum_zero` | §10 |

## Design-independent priors and scale-invariant selection, issue #32 (RQ10b)

Analytic source: `design-independent-invariance-proof.md`.

LeanWiki formalization: issue #35, PR #36 (https://github.com/ljofreflor/lean-wiki/pull/36), squash-merged into LeanWiki `main` as `6b5c3f7221c55f1aadf64865b3833ab312464e80` (`6b5c3f7`). PR CI runs 49211459386 and 49211492376 passed; main CI run 49220750976 passed.
- Modules: `LeanWikiLib.Analysis.LaplaceTransform.ScaleInvariantWeight`, `LeanWikiLib.Shrinkage.PowerLawRatePrior`, `LeanWikiLib.Optimization.ScaleInvariantSelection`, `LeanWikiLib.Analysis.LaplaceTransform.MixtureSelection`, `LeanWikiLib.Analysis.LaplaceTransform.ProperL0Limit`, `LeanWikiLib.Statistics.DesignFreeRescaling`.
- Axiom audit (`AxiomAuditScaleInvariance.lean`): 46 declarations, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).
- All declarations below are at `6b5c3f7`. FORMALLY_VERIFIED covers exactly the listed declarations. Parts marked as not formalized keep analytic status.

| ID | Statement | Status | LeanWiki reference (@ `6b5c3f7`) | Analytic source |
|---|---|---|---|---|
| DI1 | `w(t/d) = d w(t)` for all `t, d > 0` iff `w(t) = w(1)/t` (no regularity) | FORMALLY_VERIFIED | `eq_div_of_equivariant`, `equivariant_div` | §1 |
| DI2 | A finite law with weight `κ/t` has `m₁(t) = m₁(1)t^{-κ}` | FORMALLY_VERIFIED | `lapMom_one_eq_rpow` | §1 |
| DI3 | No finite rate law charging `(0,∞)` has equivariant EM weights | FORMALLY_VERIFIED | `not_emWeight_eq_div`, `not_equivariant_emWeight` | §1 |
| DI4 | Power law `λ^{κ-2}dλ`: `m₁ = Γ(κ)t^{-κ}`, weight `κ/t`, infinite mass; `κ = 1` is Haar, with marginal `1/\|β\|` (Figueiredo). Uniqueness among σ-finite laws: analytic only | existence and computation: FORMALLY_VERIFIED; σ-finite uniqueness: ANALYTICALLY_PROVED, not formalized | `powerLaw_lapMom_one`, `powerLaw_lapMom_two`, `powerLaw_weight`, `powerLaw_not_integrable` | §1 |
| DI5 | No finite measure charging `(0,∞)` is invariant under all dilations | FORMALLY_VERIFIED | `not_dilation_invariant` | §1 |
| DI6 | If `m(t) → ∞` as `t → 0+`, the log posterior is unbounded above on `{β_j ≠ 0}` for every design, link and `p`: no MAP | FORMALLY_VERIFIED | `logPost_unbounded`, `tendsto_powerLaw`, `logPost_unbounded_powerLaw` | §2 |
| DI7 | 1-D posterior propriety near 0 iff `κ < 1`; improper for every `κ` with a flat likelihood | FORMALLY_VERIFIED | `integrableOn_powerLaw_gauss_iff`, `powerLaw_flat_improper` | §2 |
| DI8 | Exclusion criterion: 0 is a global minimizer of `n/2(b-z)² + ρ(\|b\|)` iff `\|z\| ≤ inf_t (t/2 + ρ(t)/(nt))`; L0 exclusion set `\|z\| ≤ √(2c/n)` is rescaling invariant | FORMALLY_VERIFIED | `excluded_iff`, `sqrt_le_thr`, `thr_at_sqrt`, `rescale_l0`, `excluded_l0_iff`, `excluded_l0_rescale_iff` | §3 |
| DI9 | Under rescaling by `d → ∞`, the threshold tends to `√(2ρ(0+)/n)` | FORMALLY_VERIFIED | `eventually_not_excluded`, `excluded_rescale_of_le` | §3 |
| DI10 | For `ρ ≥ 0` nondecreasing on `(0,∞)`: invariant nontrivial exclusion iff `ρ` is a positive constant (L0). Orthogonal/scalar problem, global minimizer | FORMALLY_VERIFIED | `invariant_selection_iff_l0` | §3 |
| DI11 | A finite-mean Laplace mixture has `ρ` continuous at 0; every `z ≠ 0` is selected for large `d` | FORMALLY_VERIFIED | `tendsto_mixPenalty`, `mixture_eventually_selected` | §3 |
| DI12 | Proper laws (mass ≤ 1, finite mean) whose penalty ratios converge to L0 have `m_H(0) → 0` | FORMALLY_VERIFIED | `tendsto_lapMom_zero_of_l0` | §4 |
| DI13 | `J(β,H) ≤ sup ℓ + sup log π + p log m_H(0)`; with `m_H(0) → 0`, trajectories with `J ≥ J₀` have bounded `H`. EM monotonicity of the augmentation is a hypothesis, not formalized | bound given `J ≥ J₀`: FORMALLY_VERIFIED; EM monotonicity: ANALYTICALLY_PROVED, not formalized | `sum_log_le`, `logPost_le`, `bounded_of_logPost_ge` | §4 |
| DI14 | Two-point witness `G_H`: size-biased weights `(1-ω, ω)`, `M_H → 0`, penalty → `-log(1-ω)`, `M_H` decreasing; rate augmentation cannot move `H` (disjoint supports) | FORMALLY_VERIFIED; collapse to `H = 1`: NUMERICALLY_SUPPORTED | `witness_sizeBiased`, `tendsto_witnessM0`, `tendsto_witness_penalty`, `witnessM0_antitone`, `rateAug_support_disjoint` | §4, §12 |
| DI15 | Rescaling = coordinate hyperparameter: `w_H(t/d)/d = w_{H/d}(t)` (scale family, GDP) | FORMALLY_VERIFIED | `scaleWeight_rescale`, `gdpWeight_rescale` | §5 |
| DI16 | Design-free Gamma EM from `(0,H₀)`, `H₀ ≤ p/c`, orthogonal column `j`: if `d_j\|x_jᵀy\| > (a+1)p/c`, coordinate `j` is nonzero at every iterate `m ≥ 1` | FORMALLY_VERIFIED + NUMERICALLY_SUPPORTED (§12) | `abs_score_le_of_isMin`, `selected_of_large_scale` | §5, §12 |

**Synthesis (§6), ANALYTICALLY_PROVED from DI3, DI6, DI10–DI13 and DI16.** The class is separable design-independent Laplace-rate mixtures, selection by global MAP or monotone EM, and coordinatewise rescaling. In this class, exact invariance, existence of the estimator and nontrivial selection are incompatible. Asymptotic invariance over bounded scale classes is open (C16c).

## Dual surrogates and selection over bounded scale classes, issue #35 (C16c)

Analytic source: `bounded-scale-selection-proof.md`.

LeanWiki formalization: issue #37, PR #38 (https://github.com/ljofreflor/lean-wiki/pull/38), squash-merged into LeanWiki `main` as `29bfeaa93fe1041e52b1c5e28a26fba13f949b3a` (`29bfeaa`). PR CI runs 49295717784 and 49295730909 passed; main CI run 49299733755 passed.
- Modules: `LeanWikiLib.Optimization.DualRescaling`, `LeanWikiLib.Statistics.BoundedScaleSelection`.
- Axiom audit (`AxiomAuditBoundedScaleSelection.lean`): 19 declarations, standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).
- All declarations below are at `29bfeaa`. FORMALLY_VERIFIED covers exactly the listed declarations. Parts marked as not formalized keep analytic status.

| ID | Statement | Status | LeanWiki reference (@ `29bfeaa`) | Analytic source |
|---|---|---|---|---|
| BS1 | `(λ,b)` majorizes `ρ(·/d)` iff `(dλ,b)` majorizes `ρ`; `(ρ_d)⋆(λ) = ρ⋆(dλ)` | FORMALLY_VERIFIED | `isMajorant_rescale_iff`, `concaveConjugate_rescale` | §1 |
| BS2 | Invariant `ρ`: dilation-invariant conjugate; majorants = `{λ ≥ 0, b ≥ sup ρ}`; tangent majorant at `t > 0` has `λ = 0` (the surrogate cannot select); `L0` is invariant | FORMALLY_VERIFIED | `concaveConjugate_dilation_of_invariant`, `le_intercept_of_invariant`, `isMajorant_iff_of_invariant`, `tangent_weight_eq_zero_of_invariant`, `scaleInvariant_l0` | §1 |
| BS3 | Nondecreasing `ρ`: exclusion antitone in the scale | FORMALLY_VERIFIED | `excluded_rescale_anti` | §2 |
| BS4 | Ramp `min(nτds, nτ²/2) ≤ ρ(s)` ⇒ every `\|z\| ≤ τ` excluded at `d` | FORMALLY_VERIFIED | `excluded_of_ramp` | §2 |
| BS5 | `m ≤ \|z\|`, `ρ(m/d) < nm²/2` ⇒ selected | FORMALLY_VERIFIED | `not_excluded_of_lt` | §2 |
| BS6 | Deterministic invariance over `[d₋,d₊]^p` under the window | FORMALLY_VERIFIED | `classSelected_of_window` | §2 |
| BS7 | Gaussian sequence model: `P(∀ d in class: Ŝ_d = S) → 1` when the window holds eventually | FORMALLY_VERIFIED | `tendsto_prob_classSelected` | §3 |
| BS8 | Chord lemma for concave nondecreasing penalties | FORMALLY_VERIFIED | `ramp_of_concave` | §4 |
| BS9 | Log/GDP penalty with `η = (τ/(2d₊))/(exp(nτ²/(2A)) − 1)` meets the window if `A log(2(1+ε)d₊/d₋ + 1) < (2ε+ε²)nτ²/2`; asymptotic class invariance for fixed `d₊/d₋`. Gamma ↔ log identification: analytic only | FORMALLY_VERIFIED + NUMERICALLY_SUPPORTED; Gamma ↔ log identification: ANALYTICALLY_PROVED, not formalized | `logPen`, `logPen_mono`, `logPen_concave`, `logPen_window`, `tendsto_prob_classSelected_logPen` | §4 |

**Scope.** Global minimizers, orthogonal design, externally fixed level `η`. The endogenous learning of the level is not addressed.

## Authentic two-point marginal MAP, issue #5 (P0)

Analytic source: `authentic-marginal-map-proof.md` (lemma and theorem numbers below refer to it).

LeanWiki formalization (LeanWiki issue #5), three squash merges into LeanWiki `main`:
- PR #40 (https://github.com/ljofreflor/lean-wiki/pull/40), merged as `dea9e8e7c2a5b2b37df87d6811ae1afbe8d56056` (`dea9e8e`). It carries the content of the closed PR #39 (`NormalLaplaceKernel`, `HellingerAffinity`). PR CI runs 50568053874 and 50568023512 passed; main CI run 50568196578 passed.
- PR #42 (https://github.com/ljofreflor/lean-wiki/pull/42), merged as `009d613e755e86dd8493e83a068e97a666f8c7f2` (`009d613`). It carries the witness module of PR #41. PR CI runs 50653109871 and 50653073837 passed; main CI run 50660893582 passed.
- PR #44 (https://github.com/ljofreflor/lean-wiki/pull/44), merged as `644f55d5e00790857345083621e1ead107bd577e` (`644f55d`). It carries the content of the still-open PR #43 (`NormalLaplaceIntegral`; the files are identical to its head `7aaf7a8` apart from the root import file). PR CI runs 50660412856 and 50660368410 passed; main CI run 50665128240 passed.
- Axiom audit: LeanWiki CI (`scripts/verify-lean.sh`) builds every LeanWikiLib module, rejects `sorry`/`admit`, and checks that every LeanWikiLib declaration depends only on `propext`, `Classical.choice`, `Quot.sound`. Module-level audits: `AxiomAuditNormalLaplaceKernel`, `AxiomAuditNormalLaplaceJensen`, `AxiomAuditHellingerAffinity`, `AxiomAuditNormalLaplaceWitness`, `AxiomAuditAffineMarginalObjective`, `AxiomAuditNormalLaplaceIntegral`, `AxiomAuditNormalLaplaceHellinger`.
- Unless stated otherwise, declarations are in namespace `LeanWikiLib.Probability.LaplaceGaussianConvolution`. Each row cites the merge that introduced the declaration; all of them are also on `fbc8360`.
- `twoRateObjective I Z n hn L η H` is exactly \(J_n\) without additive constants: \(\sum_{i\in I}\log[\eta K_n(Z_i,L)+(1-\eta)K_n(Z_i,H)]+\log\eta+\log(1-\eta)-2\log(1+H)\), with `normalLaplaceKernel n hn λ = laplaceGaussConv (1/n) λ`.

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| AM1 | Lemma 2: \(\int e^{iuz}K_n(z,\lambda)dz=e^{-u^2/(2n)}\lambda^2/(\lambda^2+u^2)\); cosine moments of \(K_n\), of the two-rate mixture and of \(\varphi_n\) at \(u=\sqrt n\); \(\int K_n=1\). Lemma 1 was already on `main` before issue #5: `integral_laplaceRateKernel_char` (module `LaplaceGaussMixtureForeign`) | FORMALLY_VERIFIED | `integral_normalLaplaceKernel_char`, `integral_normalLaplaceKernel_cos`, `integral_normalLaplaceKernel_cos_sqrt`, `integral_twoRateKernel_cos`, `integral_gaussianPDFReal_cos_sqrt`, `integral_normalLaplaceKernel_eq_one` @ `644f55d` | §2, Lemmas 1–2 |
| AM2 | Lemma 3: \(0<K_n\le\min(\lambda/2,\sqrt{n/(2\pi)})\); continuity in \(z\); joint continuity in \((\lambda,z)\) on \(\lambda>0\). The log bound for \(f_{\eta,H}\) is not stated separately | FORMALLY_VERIFIED | `normalLaplaceKernel_pos`, `normalLaplaceKernel_le_half`, `normalLaplaceKernel_le_invSqrt`, `continuous_normalLaplaceKernel` @ `dea9e8e`; `continuousOn_normalLaplaceKernel` @ `644f55d` | Lemma 3 |
| AM3 | Lemma 4: closed form of \(K_n\) through \(\Phi\) | ANALYTICALLY_PROVED, not formalized (not needed by AM1–AM10) | — | Lemma 4 |
| AM4 | Lemma 5: for \(B\) Laplace of rate \(\lambda\), \(E[B]=0\), \(E[B^2]=2/\lambda^2\); \(\varphi_n(z-y)=\varphi_n(z)e^{nzy-ny^2/2}\); \(K_n(z,\lambda)/\varphi_n(z)\ge e^{-n/\lambda^2}\) | FORMALLY_VERIFIED | `integral_mul_laplaceRateKernel`, `integral_sq_mul_laplaceRateKernel`, `gaussianPDFReal_shift_invSampleSize`, `normalLaplaceKernel_jensen_mul`, `normalLaplaceKernel_jensen` @ `dea9e8e` | Lemma 5 |
| AM5 | Lemma 6, kernel part: \(\lambda\le\lambda'\le e^\delta\lambda\Rightarrow K_n(z,\lambda')\le e^\delta K_n(z,\lambda)\). The mixing-weight comparison and the combined factor \(e^{2\delta}\) are not formalized | kernel part: FORMALLY_VERIFIED; weight part: ANALYTICALLY_PROVED, not formalized | `laplaceRateKernel_le_exp_mul`, `laplaceGaussConv_le_exp_mul`, `normalLaplaceKernel_le_exp_mul` @ `dea9e8e` | Lemma 6 |
| AM6 | Lemma 7, with the constant \((L/2)e^{-L(B+b/2+1)}/5\) (for \(n\ge 3\), \(\lvert z\rvert\le B+b/2\)) instead of the document's \(c_L\); signal event measurable, with probability → 1 | FORMALLY_VERIFIED | `witnessFloor_le_kernel`, `witnessEvent_measurable`, `witnessEvent_signal_bounds`, `witnessEvent_probability`, `witnessEvent_tendsto` @ `009d613` | Lemma 7 |
| AM7 | Lemma 8: large-rate kernel at a signal | ANALYTICALLY_PROVED, not formalized | — | Lemma 8 |
| AM8 | Theorem 1: \(J_n\) attains its maximum | ANALYTICALLY_PROVED, not formalized | — | Theorem 1 |
| AM9 | Lemma 9 and Theorem 2: polynomial grid and measurable 1-approximate selector | ANALYTICALLY_PROVED, not formalized | — | Lemma 9, Theorem 2 |
| AM10 | Theorem 3: at the comparison point \((1/n,n)\) (a proof device, not the estimator), \(J_n\ge\sum_{\text{null}}\log\varphi_n(Z_j)-(s+3)\log n-C_0\) on the signal event, whose probability → 1 under \(Z=\beta+\varepsilon/\sqrt n\), \(\varepsilon_j\sim N(0,1)\) | FORMALLY_VERIFIED | `twoRateMarginal`, `twoRateLogPrior`, `twoRateObjective`, `witness_admissible`, `witness_prior_lower`, `witness_null_sum`, `witness_signal_log`, `witness_objective_lower_bound`, `twoRate_comparison_witness` @ `009d613`; `normalLaplaceKernel_witness_log` @ `dea9e8e` | Theorem 3 |
| AM11 | Lemma 10: for \(n,L,H>0\), \(\eta\in[0,1]\) and \(\Delta=e^{-1/2}[\eta n/(L^2+n)+(1-\eta)n/(H^2+n)]\): \(\Delta^2\le 8(1-\rho)\), \(\rho\le 1-\Delta^2/8\), \(\rho\le e^{-\Delta^2/8}\), \(\mathrm{KL}(\varphi_n\Vert f_{\eta,H})\ge\Delta^2/4\) | FORMALLY_VERIFIED | `LeanWikiLib.Probability.HellingerAffinity`: `sq_gap_le_eight_mul_one_sub`, `affinity_le_exp_of_gap`, `affinity_le_exp_of_cs_gap` @ `dea9e8e`; `affinity`, `densityKL`, `PositiveDensity`, `bounded_test_cs`, `bounded_test_affinity`, `neg_two_log_affinity_le_kl`, `bounded_test_bounds` @ `644f55d`. Model instance: `twoRateKernel_cos_gap`, `twoRate_positive_density`, `integrable_twoRate_null_kl`, `twoRate_hellinger_kl` @ `644f55d` | Lemma 10 |
| AM12 | Lemmas 11–14, Theorem 4, Corollary 5, Theorems 6–7: likelihood-ratio tails, separation and learning rates of \((\hat\eta,\hat H)\) | ANALYTICALLY_PROVED, not formalized | — | §§5–8 |
| AM13 | Oracle transfer from the learned prior: \(P(\hat S=S)\to 1\) and \(\sqrt n(\hat\beta_S-\beta^0_S)\Rightarrow N_s(0,I_s)\) | CONJECTURED (open; no analytic proof) | — | §11; FRONTIER |
| AM14 | Symmetry \(K_n(-z,\lambda)=K_n(z,\lambda)\); \(J_n\) depends on scores only through their magnitudes; the full \((\eta,H)\) criterion, its exact and approximate maximizer sets and objective-only rules are invariant under columnwise translation and nonzero signed rescaling | FORMALLY_VERIFIED | `laplaceGaussConv_neg`, `normalLaplaceKernel_neg`, `twoRateMarginal_neg`, `twoRateObjective_congr_abs`; `LeanWikiLib.Statistics.AffineMarginalObjective.standardized_isStdOrth_affDesign`, `marginalCriterion_affDesign`, `marginal_argmax_affDesign`, `marginal_approx_argmax_affDesign`, `marginal_rule_affDesign` @ `009d613` | `affine-equivariance-proof.md` (issue #30); not part of the authentic-MAP document |

**Scope.** AM1–AM11 and AM14 discharge the kernel, witness and affinity inputs of the learning-rate argument. AM8–AM9 (existence and the measurable selector), AM12 (rates) and AM13 (oracle) remain open in Lean; AM13 is also open analytically.

## Full-support and variational priors, issue #5 (not the learned two-point prior)

These LeanWiki results reference issue #5 but concern a **different estimator**: a deterministic sequence of priors chosen before the signal and the data, or a prior selected by a data-free criterion. None of them learns \((\eta,H)\) from \(J_n\). They do not discharge AM8–AM13. This repository has no analytic proof for them; the analytic sources are the LeanWiki wiki pages at the cited SHA.

LeanWiki merges into `main`:
- PR #49 (https://github.com/ljofreflor/lean-wiki/pull/49), merged as `517bf593981a2ad5e4960db762b6de4b67cbd659` (`517bf59`). It also carries the content of the still-open PRs #47 and #48 (their files are identical on `main` apart from the root import file). PR CI runs 50731326133 and 50731273477 passed.
- PR #46 (https://github.com/ljofreflor/lean-wiki/pull/46), merged as `343226398cdb01abf91a13e3a0d35d4d440066c0` (`3432263`). PR CI runs 50672745398 and 50672739999 passed.
- PR #45 (https://github.com/ljofreflor/lean-wiki/pull/45), merged as `fbc8360252bf9ee2806b1c3409646098a162c94f` (`fbc8360`). PR CI runs 50671930814 and 50671889791 passed.
- Main CI: the push runs at `517bf59` and `3432263` were cancelled by the concurrency group. Run 50773278053 at `fbc8360`, which contains both, passed (full build and axiom audit).

| ID | Statement | Status | LeanWiki reference | Analytic source |
|---|---|---|---|---|
| FS1 | Existence of full-support Laplace-rate priors meeting the one-step weight budgets, with Gaussian support recovery | FORMALLY_VERIFIED | `LeanWikiLib.OracleLasso.FullSupportPrior.exists_full`, `oracle_sequence`, `gaussian_oracle`, `explicit_selection` @ `517bf59` | LeanWiki `wiki/full-support-oracle-priors.md` |
| FS2 | Orthogonal Gaussian sequence, \(p\to\infty\): there is a deterministic full-support prior sequence \(G_k\), chosen before \(\beta\), whose one-step rule recovers the support with probability → 1 and has \(\sqrt n\) active errors \(\Rightarrow N_s(0,I_s)\) (beta-min \(\ge 2r+1/n\); fixed beta-min when \(\log p/n\to 0\)) | FORMALLY_VERIFIED | `LeanWikiLib.OracleLasso.FullSupportOracle.joint_normality`, `oracle_of_success`, `exists_one_step_oracle`, `exists_oracle_fixed_beta_min` @ `517bf59` | LeanWiki `wiki/full-support-one-step-oracle.md` |
| FS3 | The same conclusion for the pilot-started EM path after the first update and for its fixed-point limit | FORMALLY_VERIFIED | `LeanWikiLib.OracleLasso.FullSupportEM.path_tendsto`, `limit_fixed`, `simultaneous`; `LeanWikiLib.OracleLasso.FullSupportEMOracle.stable_priors`, `exists_trajectory_oracle`, `exists_limit_oracle` @ `517bf59` | LeanWiki `wiki/full-support-em-limit.md` |
| FS4 | Unique minimum-collision weights on a fixed moment-constrained grid; Frank–Wolfe convergence with energy gap \(\le 8/(k+2)\); Gaussian support consistency of the one-step rule for every feasible deterministic prior | FORMALLY_VERIFIED | `LeanWikiLib.Optimization.SimplexSelection.unique_min`, `run_exists`, `gap_rate`, `tendsto_min`; `LeanWikiLib.OracleLasso.VariationalPrior.exists_grid`, `unique_prior`, `from_any_start`, `gaussian_selection` @ `fbc8360` | LeanWiki `wiki/variational-prior-selection.md` |
| FS5 | Poisson counts \(0,\dots,m\): unique mixing law over \([0,\infty)\), at most \(m+1\) contact points, explicit optimizer for \(m=1\), weak convergence of joint best-atom search. No Lasso claim | FORMALLY_VERIFIED | `LeanWikiLib.Probability.PoissonMixtureSelection.exists_unique_prior`, `gap_contacts`, `half_unique`, `step_exists`, `run_exists`, `common_limit` @ `3432263` | LeanWiki `wiki/poisson-mixture-selection.md` |

## Legacy formalization in this repository

The former `GlmOracle/` library (984 declarations) is now `LeanWikiLib.OracleLasso` on LeanWiki `main` @ `fa890bf` (PR #14). Modules `GlmOracle.X` became `LeanWikiLib.OracleLasso.X`, and the declaration namespace `GlmOracle` became `OracleLasso`; declaration names are otherwise unchanged. Its sources were removed from this repository in glm-oracle PR #16, after all 91 files were compared with the migrated copies modulo this renaming (issue #12). Earlier documents that cite `GlmOracle.*` declarations refer to the corresponding `OracleLasso.*` declarations @ `fa890bf`.
