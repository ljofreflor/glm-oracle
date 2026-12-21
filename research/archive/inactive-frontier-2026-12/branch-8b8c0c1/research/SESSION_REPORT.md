# Session report — State reconciliation and growing-window upper-median fast-grid mean (2026-12-11)

Reconciliation: the LeanWiki declarations cited by the two previous reports (`tendsto_measureReal_activeGapAvoid`, `growingMedSmall_*`, `windowAbsMedian`, …) were missing from the LeanWiki working tree and survived only in `stash@{1}`/`stash@{0}`; `stash@{1}` was applied (stashes kept). The uncommitted glm-oracle upper-median block depended on LeanWiki declarations that never existed; they are now proved in `LeanWikiLib.Probability.LaplaceGaussMixtureInactiveUpper`.

Path `NpmleGaussConvInactive`. The rule that gives rate `1` to every window index strictly above the window median (`growingMedLarge`) and the fast cap elsewhere is empty on constant samples and skips a zero dominated by a selected spike (`growingMedLarge_const`, `growingMedLarge_misses_dominated`). Keeping `jStar` above the median forces every covered window zero to be at most `|x jStar|` (`growingMedUpper_zero_le_active`), so separation tends to `0` (`tendsto_measureReal_growingMedUpperPenalty_sep`, `growingMedUpperPosterior_inactive_not_zeroExtract`); the posterior mean is not a fixed-grid mean (`growingMedUpperPosterior_not_fixedGrid`). The argument uses only upward closure of the selected set in absolute value. `lake env lean` EXIT=0 on both LeanWiki modules, the glm-oracle module and all three audits (`lake build` blocked by `proofwidgets/widgetJsAll`, infrastructure). Audits: 94 + 6 LeanWiki and 72 glm-oracle declarations, only `propext`, `Classical.choice`, `Quot.sound`. The goal stays open: the next obligation is a window rule whose selected set is not upward closed in absolute value (e.g. a band between two window quantiles), or a general theorem for upward-closed rules. No commit.

# Session report — Growing-window lower-median fast-grid mean (2026-12-10)

Path `NpmleGaussConvInactive`. On `{1, nScale*(n+1)²(A+1)+1}`, the Dirac weight that equals `1` at every index of `0, …, N n` whose absolute value is at most the lower median, and the fast cap elsewhere, gives that rate to at least two indices whenever `N ≥ 2`, and the small-rate set leaves every fixed finite label set (`growingMedSmall_card_ge_two`, `growingMedSmall_escapes`). It is not a same-value penalty, not index-equivariant, not a fixed window-label penalty once the window is at least twice `W`, and it exceeds every logarithmic cap (`growingMedFastPenalty_not_sameValue`, `growingMedFastPenalty_not_indexEquivariant`, `growingMedFastPenalty_not_windowLabel`, `growingMedFastPenalty_escapes_logCap`). When `N n → ∞`, exclusion of one nonzero coefficient forces that coordinate above `fastLevel`, or above `1/nScale` and at most the median. The second event tends to `0` because a thin shell is small and, above it, extracted zeros miss a fixed interval of positive centered mass (`tendsto_measureReal_activeGapAvoid`). The posterior mean has separation probability tending to `0` (`growingMedFastPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`growingMedFastPosterior_not_fixedGrid`). This does not transfer unconditionally centered `convSampleNpmle` without `ι`. Coordinate values are not conditioned on a slab. `lake env lean` EXIT=0 on both modules and both axiom audits, with oleans written for both modules. The new declarations use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a fast-grid posterior mean that awards rate `1` to every index of a growing window whose absolute value is strictly above the window median. That class is not claimed to separate or to fail. No commit.

# Session report — Growing-window smallest-index fast-grid mean (2026-12-10)

Path `NpmleGaussConvInactive`. On `{1, nScale*(n+1)²(A+1)+1}`, the Dirac weight that equals `1` at the smallest index attaining the maximum absolute value in `0, …, N n`, and the fast cap elsewhere, is not a same-value penalty, is not index-equivariant once the window contains `0` and `1`, is not a fixed window-label penalty once the window passes every label of a fixed finite set, and exceeds every logarithmic cap (`growingMinFastPenalty_not_sameValue`, `growingMinFastPenalty_not_indexEquivariant`, `growingMinFastPenalty_not_windowLabel`, `growingMinFastPenalty_escapes_logCap`, `growingMinIndex_escapes`). When `N n → ∞`, exclusion of one nonzero coefficient forces that index to be the selected maximizer or to exceed `fastLevel`. The first event tends to `0` (`tendsto_measureReal_growingMinIndex_eq`, `tendsto_measureReal_zeroMax_le_active`). The posterior mean has separation probability tending to `0` (`growingMinFastPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`growingMinFastPosterior_not_fixedGrid`). This does not transfer unconditionally centered `convSampleNpmle` without `ι`. Coordinate values are not conditioned on a slab. `lake env lean` EXIT=0 on both modules and both axiom audits. `lake build --quiet --old` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureInactive`, `GlmOracle.NpmleGaussConvInactive`, and both axiom-audit targets (toolchain `leanprover/lean4:v4.37.0-rc1`). The new declarations use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a fast-grid posterior mean that awards rate `1` to every index of a growing window whose absolute value is at most the window median. That class is not claimed to separate or to fail. No commit.

# Session report — Fixed finite window of labels on a fast grid (2026-12-10)

Path `NpmleGaussConvInactive`. A penalty that distinguishes indices only by membership in a fixed finite set `W` may read that window and is not given `jStar`. When `jStar ∉ W`, it covers the first `n` zero coordinates and excludes that nonzero coefficient with probability tending to `0` (`tendsto_measureReal_windowLabelPenalty_sep`). The empty window is a same-value penalty. The oracle fast-cap on `{jStar}` is a window-label penalty and its separation does not tend to `0` (`fastCapPenalty_windowLabel_singleton`). On `{1, nScale*(n+1)²(A+1)+1}`, the Dirac weight that equals `1` at an outside index which beats the window, and the large rate otherwise, is not a same-value penalty, is not index-equivariant, and exceeds every logarithmic cap (`windowFastPenalty_not_sameValue`, `windowFastPenalty_not_indexEquivariant`, `windowFastPenalty_escapes_logCap`). Its posterior mean has separation probability tending to `0` when `jStar ∉ W` (`windowFastPosterior_inactive_not_zeroExtract`) and, for nonempty `W`, is not a fixed-grid posterior mean (`windowFastPosterior_not_fixedGrid`). This does not transfer unconditionally centered `convSampleNpmle` without `ι`. Coordinate values are not conditioned on a slab. `lake build --quiet` EXIT=0 for the LeanWiki module, the glm-oracle module, and both axiom audits. The new declarations use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a fast-grid posterior mean whose small rate sits at a data-dependent index not confined to any fixed finite label set, and which is not index-equivariant. A smallest-index tie-break on a growing window is the natural candidate. No commit.

# Session report — Index-equivariant penalty on a fast grid (2026-12-10)

Path `NpmleGaussConvInactive`. An index-equivariant penalty may read every coordinate and is not given `jStar`. Its separation probability is `O(1/n)` and tends to `0` (`tendsto_measureReal_indexEquivariantPenalty_sep`), with constant `exp(2 λ_max |β jStar|)` from the two swapped likelihood ratios. The oracle fast-cap is not equivariant (`fastCapPenalty_not_indexEquivariant`). On `{1, nScale*(n+1)²(A+1)+1}`, the Dirac weight that equals `1` at a global maximum of the absolute values and the large rate otherwise is equivariant, is not a same-value penalty, and exceeds every logarithmic cap (`indexEqFastPenalty_not_sameValue`, `indexEqFastPenalty_escapes_logCap`). Its posterior mean has separation probability tending to `0` (`indexEqFastPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`indexEqFastPosterior_not_fixedGrid`). This does not transfer unconditionally centered `convSampleNpmle` without `ι`. Coordinate values are not conditioned on a slab. `lake build --quiet` EXIT=0 for the LeanWiki module, the glm-oracle module, and both axiom audits. The new declarations use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a fast-grid posterior mean that reads other coordinates, is not index-equivariant, and is not given `jStar`. A fixed finite window of labels is the natural next class. No commit.

# Session report — Same-value penalty on a fast grid (2026-12-10)

Path `NpmleGaussConvInactive`. A penalty that is one function of the tested observation, the same function at every index, covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` (`tendsto_measureReal_sameValuePenalty_sep`). The oracle fast-cap penalty is not this class (`fastCapPenalty_not_sameValuePenalty`). On `{1, nScale*(n+1)²(A+1)+1}`, the Dirac weight that equals `1` on `{|y| ≤ 1}` and the large rate outside is such a penalty. It is not antitone and it exceeds every logarithmic cap (`fastOwnPenalty_not_antitone`, `fastOwnPenalty_escapes_logCap`), and the posterior mean has separation probability tending to `0` (`fastOwnPosterior_inactive_not_zeroExtract`). The weight is not given the true active index. It does not transfer unconditionally centered `convSampleNpmle`. A weight that may read other coordinates is not this theorem. Coordinate values are not conditioned on a slab. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a posterior mean on a fast-growing grid whose weight may read coordinates other than the tested index and is not given `jStar`. No commit.

# Session report — Posterior mean on a growing rate grid (2026-12-10)

Path `NpmleGaussConvInactive`. A posterior mean on a finite rate grid whose largest rate may grow with `n` is not one class. Under the cap `nScale * M n` with `M n + 2 ≤ log(n+1) / (2 λ_max)`, every penalty, including every such posterior mean, covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` (`tendsto_measureReal_logCapPenalty_sep`, `logCapPosterior_inactive_not_zeroExtract`). A shared weight at each `n` remains antitone (`growingSharedPosterior_inactive_not_zeroExtract`). On the grid `{1, nScale*(n+1)²(E|Y|+1)+1}`, the Dirac weight that uses the true active index has separation probability not tending to `0` (`fastCapPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`fastCapPosterior_not_fixedGrid`). That weight does not enumerate inactive coordinates without the true index. Coordinate values are not conditioned on a slab. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a posterior mean on a fast-growing grid whose weight is a function of the sample and is not given the true active index. No commit.

Path `NpmleGaussConvInactive`. When the window length `N n` tends to infinity, no single real statistic dominates the leave-one-out maximum of `0, …, N n` (`growingHeadMax_not_looDominated`). That maximum is not swap-invariant (`headMax_not_swapInvariant_of`). It covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0`, both as a score and as the penalty `nScale * |x| ≤ looThreshold` (`tendsto_measureReal_growingHeadMaxLoo_sep`, `tendsto_measureReal_growingHeadMaxPenalty_sep`). The value exceeds every fixed grid rate, so it is not a posterior mean on a fixed finite rate grid (`headMaxLoo_not_mixturePenalty`). A monotone swap-invariant score still fails when it depends on `n` (`tendsto_measureReal_looSep_param`). Coordinate values are not conditioned on a slab. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a posterior mean on a finite rate grid whose largest rate may grow with `n`, which is not forced to dominate absolute coordinates in a growing window. No commit.

# Session report — Tight-dominated leave-one-out scores and index-dependent posterior means (2026-12-10)

Path `NpmleGaussConvInactive`. A leave-one-out score dominated by a tight statistic covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` (`tendsto_measureReal_looSep_of_tight`). `headMax` is monotone and not swap-invariant. `signedGap` and `asymArctan` are neither, and every uniformly bounded score is included (`tendsto_measureReal_headMaxLoo_sep`, `tendsto_measureReal_signedGap_sep`, `tendsto_measureReal_boundedLoo_sep`, `tendsto_measureReal_asymArctan_sep`). A posterior mean of an index-dependent probability weight on a fixed finite rate grid is at most the largest rate (`mixturePenalty_le_max`), so the same separation lies in one fixed slab (`tendsto_measureReal_indexPenalty_sep`). A leave-one-out NPMLE weight is one such mean (`looNpmlePenalty_inactive_not_zeroExtract`). `neighborSignWeight` is not one shared penalty (`neighborSign_not_shared_penalty`). Coordinate values are not conditioned on a slab. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a data-dependent inactive readout that is not dominated by a tight statistic and is not a posterior mean on a fixed finite rate grid, does not use the true index `ι`, and keeps the selected values unconditionally centered. No commit.

# Session report — Shared antitone penalties and monotone leave-one-out scores (2026-12-10)

Path `NpmleGaussConvInactive`. A penalty of the absolute value that is antitone and does not depend on the coordinate index covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` (`tendsto_measureReal_antitonePenalty_sep`). The posterior mean `mixturePenalty` is antitone (`mixturePenalty_antitone`), so one shared data-dependent weight vector is the same obstruction. A leave-one-out score of the other absolute values has the same separation probability when the score is pointwise monotone and swap-invariant (`tendsto_measureReal_looSep`). `supArctan` is such a score and is not one common threshold (`supArctan_looThreshold_not_common`). Coordinate values are not conditioned on a slab. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a data-dependent inactive readout outside those two classes that does not use the true index `ι`. No commit.

# Session report — Common-threshold agreement fails (2026-12-10)

Path `NpmleGaussConvInactive`. Under `designLaw`, every common threshold covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` (`tendsto_measureReal_thresholdSep`, `tendsto_measureReal_zeroMax_lt_active`). The increasing slab enumeration agrees with `zeroExtract` with probability tending to `0` (`tendsto_measureReal_slabSel_agrees`), and its disagreement does not (`not_tendsto_measureReal_slabSel_disagreement`), so `tendsto_measureReal_convSampleNpmle_of_selectionAgree` does not apply to `slabSel`. The inactive set is `{j | |x j| ≤ T x}`. Coordinate values are not conditioned on a slab. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: the next obligation is a data-dependent inactive readout that is not one common threshold and does not use the true index `ι`. No commit.

# Session report — Shared weights from zero coordinates (2026-12-10)

Path `NpmleGaussConvInactive`. An injective enumeration of true zero coefficients pushes the orthogonal design onto the centered convolution, and `convSampleNpmle` on those coordinates converges in probability to the shared weights (`designLaw_map_zeroExtract`, `tendsto_measureReal_convSampleNpmle_of_zeroCoords`). Conditioning on a fixed slab changes that law, and the probability that every extracted zero lies in the slab tends to `0`. A selection that agrees with the zero extraction off a vanishing event inherits consistency; that agreement is a hypothesis. The weights enter the active soft-threshold as the posterior mean rate `mixturePenalty`. The zero test is `orthogonalMap_eq_zero_iff`, and `support_stable_of_margin` preserves the zero pattern when the `ℓ¹` error is below the selection margin (`orthogonalMap_zero_iff_of_mixtureL1`, `activeZeroPattern_zeroCoord_close_in_probability`). The active pilot is a fixed real and is not recentered. Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The goal stays open: discharge agreement for a data-dependent inactive index set without conditioning values on a slab. No commit.

# Session report — Foreign-pilot obstruction for one observation (2026-12-10)

Path `NpmleGaussConvForeign`. A pilot converging in probability to `c ≠ μ` does not restore the centered law of one observation of coefficient `μ` (`not_tendstoInDistribution_sub_pilot_centered`, `map_obs_sub_const_eq_centered_iff`). An independent pilot restores that law if and only if it equals `μ` almost surely (`map_sub_indepPilot_eq_centered_iff`). The i.i.d. product of the wrong shift is not the centered sampling measure (`iidReal_foreignPilot_limit_ne_centered`). Compile and axiom audit use only `propext`, `Classical.choice`, and `Quot.sound`. The centered selector is not claimed to be inconsistent under the wrong shift. The goal stays open: the next obligation is a route to the shared weights that does not center this observation by such a pilot. No commit.

# Session report — Hierarchical iid rate learning (constructive oracle track)

Date: 2026-12-09 (continuation)

Audited baseline HEADs at session brief:
- LeanWiki: `152b915050749e674c66cbce440f8dc53716d432`
- GLM Oracle: `707dadeae81db030f45538f2e9be5cfb7f25bf5d`

Session-end LeanWiki HEAD: `c7d9b1e7c5813753f2deacab610287c7b51b5ef7` (plus subsequent CF commit if present — see Commits).

## Scientific invariant

Central hierarchy: `Y|β ∼ GLM`, `β_j|λ_j ∼ Laplace(λ_j)`, `λ_j|π iid ∼ π`, with unknown common `π` learned from data. No spike-and-slab, inclusion indicators, prescribed component count, external L0, or oracle hyperparameter sequences as hypotheses of the general problem. Families are allowed only as constructive witnesses. Distinguish ordinary EM, refined MM, authentic marginal learning, and joint MAP.

## Results this session

### 1. Two-point activation cost = Bernoulli KL (P0) — **verified in Lean**

Module: `lean-wiki/.../ActivationCostTwoPoint.lean`  
Commit: `d6490278f1afbf92e50db9c0e4aeb1f01d310002`

| Declaration | Status |
| --- | --- |
| `0 < h(t) < 1`, `1-h = L e^{-Lt}/m` | verified |
| `log(h(t)/h(0)) = ρ(t)-H t` | verified |
| `log((1-h(t))/(1-h(0))) = ρ(t)-L t` | verified |
| `g(t) = KL(q_t‖q_0)` | verified |
| Bregman `KL(q_s‖q_t) = ρ(s)+(t-s)w(s)-ρ(t)` | verified |
| `HasDerivAt ρ' = w`, `g' = t Var` | verified |
| `g ≥ 0`; `g(t)>0` for `t>0`, `L≠H` (MVT + disc.) | verified |
| Refined majorant `M(t\|s)=w(s)t+g(s)1_{t>0}`: `ρ≤M`, contact, `M(0)=\ρ(0)` | verified |

Compile: `lake build …ActivationCostTwoPoint` + `AxiomAuditActivationCostTwoPoint` EXIT=0.  
Axioms: `{propext, Classical.choice, Quot.sound}` only. No `sorry`/`admit`.

### 2. Intrinsic threshold bridge (P0, partial) — **verified in Lean**

Module: `…/Optimization/RefinedMajorantThreshold.lean`  
Commit: `dd07643`

| Declaration | Status |
| --- | --- |
| `twoPointAbsThreshold = w/a + √(2g/a)` | verified |
| Positive update ⇒ soft candidate, strict beat of zero | verified |
| Active branch = `|Z|-w/a` = frozen `magnitudeStep` | verified |
| Two-update lock under **recalibrated** contact | **open** (soft-threshold is not idempotent; requires antitone `w` + monotone `g`) |
| Inf representation `𝒯_a(π)=inf_s[…]=inf_{t>0}[t/2+ρ(t)/(a t)]` | **open** (analytic; exchange of infima pending) |

Axioms audited: std only.

### 3. Joint-norm deterministic bridge — **verified in Lean**

Module: `…/Analysis/Normed/FinMaxToEuclidean.lean`  
Commit: `c7d9b1e`

`‖v‖₂ ≤ √s · ε` whenever `|v_j|≤ε` for all `j : Fin s`.  
Statistical packaging `√n‖β̂_S^{(k)}-Z_S‖₂ →ₚ 0` and multivariate Slutsky / random stopping still **open** in glm-oracle (coordinate CLT already verified).

### 4. Authentic marginal CF algebra (P0 witness engine) — **verified in Lean**

Module: `…/Probability/LaplaceGaussianCF.lean`

Algebraic identity
`twoPointHierarchicalNullCF n L H η √n = e^{-1/2}[η L²/(L²+n)+(1-η)H²/(H²+n)]`
under the Laplace CF factor. This is **not** yet the full authentic `J_n` maximizer theorem.

### 5. Joint `ℓ²` lift (P0 partial) — **verified in Lean**

Module: `glm-oracle/GlmOracle/JointActiveL2.lean`  
Commit: (see glm HEAD)

| Declaration | Status |
| --- | --- |
| `euclideanNorm_le_of_max_le_div_sqrt` | verified |
| `sqrt_n_euclidean_le_of_forall_sqrt_n_abs_le` | verified |
| In-prob packaging on LearnOracleSupport events | **open** |
| Multivariate Slutsky + random stopping `K_n` | **open** |

### 6. Calibrated oracle / authentic learning — status

| Target | Status |
| --- | --- |
| Frozen/adaptive calibrated active-`B̂`: support, rates, univariate CLT | **verified** (prior sessions; classify as **calibrated-prior oracle**, not NPMLE) |
| Joint `N_s(0,I_s)` + measurable stopping `K_n` | deterministic `ℓ²` bridge **verified**; Slutsky/stopping **open** |
| Authentic `J_n(η,H)` maximizer rates | **open** (CF engine started; full Hellinger/grid argument in progress) |
| Prior-family-free entropic transfer | **open** |
| Regularized nonparametric existence / Carathéodory | **open** |

## Obstacles (precise)

1. Soft-threshold is **not** a projection: for `thr < Z ≤ 2 thr`, `soft(soft(Z)) = 0 ≠ soft(Z)`. Support lock under recalibrated contacts needs the antitone-`w`/increasing-`g` argument, not idempotence.
2. Authentic marginal rates proof subagent (GPT-5.5) blocked by weekly usage; Grok follow-up launched.
3. Host disk/RAM: keep `LEAN_NUM_THREADS=1`; do not redirect large lake logs to Temp.
4. glm-oracle push previously 403 (auth); LeanWiki ahead of origin by several commits — push when authorized.

## Commits (LeanWiki, this session)

1. `d649027` — Prove two-point activation cost equals Bernoulli KL with refined majorant.
2. `dd07643` — Bridge two-point activation cost to intrinsic hard/soft threshold.
3. `c7d9b1e` — Add Euclidean-vs-max-norm comparison on Fin s.
4. (LaplaceGaussianCF commit immediately following).

GLM Oracle: documentation updates this session; no new verified glm Lean decls yet beyond prior calibrated path.

## Next obligations (dependency order)

1. Package joint `Fin s` CLT + stopping rule in glm-oracle using `FinMaxToEuclidean` + existing uniform max gap.
2. Close authentic `J_n` rates (Hellinger + grid) analytically, then formalize.
3. Entropic binary-reduction oracle transfer; specialize to learned two-point rates.
4. Regularized nonparametric existence (`𝒫_L`, directional condition, ≤ p+2 atoms).
5. Infimum representation of `𝒯_a` and recalibrated two-step support lock.
