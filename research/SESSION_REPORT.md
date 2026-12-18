# Session report — Authentic hierarchical oracle reorientation (2026-12-18)

Issue #5 (glm-oracle and LeanWiki). Reoriented away from fixed-noise Laplace–Gaussian
mixture / inactive NPMLE readout tracks toward the authentic design
`Z_j=β⁰_j+ε_j/√n` and the two-point marginal MAP witness.

- Audited `research/authentic-marginal-map-proof.md`: continuity of `K_n` already by
  local DCT; clarified selector ≠ EM local max (§10); §§7–8 oracle transfer still open.
- LeanWiki branch `research/5-authentic-marginal-kernel`: new module
  `Probability.NormalLaplaceKernel` (P0A partial — positivity, envelopes, multiplicative
  rate comparison, `v=1/n` notation). Axiom audit standard only.
- Suspended further work on foreign pilots, inactive readouts, near-gap certificates,
  and global contractivity unless they discharge an explicit #5 dependency.
- **Delivered this session:**
  - LeanWiki PR https://github.com/ljofreflor/lean-wiki/pull/39 (CI Lean verification green on head through Hellinger algebra; mean-zero Laplace follow-up pushed).
  - glm-oracle PR https://github.com/ljofreflor/glm-oracle/pull/37 (architecture CI green).

| Obligación | Estado analítico | Estado Lean | PR | CI |
|---|---|---|---|---|
| P0A kernel pos/envelope/mult. | Closed in proof §2 | Formalized (`NormalLaplaceKernel`) | lean-wiki #39 | green (PR run) |
| P0A continuity in z | Closed | Reused `continuous_laplaceGaussConv` | #39 | green |
| P0A joint continuity in λ | Closed (DCT) | Not yet formalized | — | — |
| P0A Jensen `K/φ≥e^{-n/λ²}` | Closed | Mean-zero done; second moment + Jensen open | #39 | pending latest push |
| P0A CF ∫cos K = … | Closed | Algebraic CF exists; integral ID open | — | — |
| P0B existence + selector | Closed Thm 1–2 | Open | — | — |
| P0C Hellinger algebra | Closed Lemma 10 | Formalized (`HellingerAffinity`) | #39 | green |
| P0C affinity integral + LR Markov | Closed | Open | — | — |
| P0D–E learning rates | Closed Thm 4–7 | Open | — | — |
| §§7–8 oracle transfer / one-step CLT | Outline only | Open | — | — |
| P1 nonparametric mixer | Deferred | Deferred | — | — |

# Session report — Dual surrogates and selection over bounded scale classes (2026-12-14)

Issue #35 (C16c). LeanWiki issue #37, PR #38: 2 modules, 19 declarations audited with standard axioms only. PR CI runs 49295717784 and 49295730909 passed; merged on user confirmation as `29bfeaa` (main CI run 49299733755 passed).

- **Dual.**
  - Rescaling a predictor dilates the dual variable of its penalty, `(ρ_d)⋆(λ) = ρ⋆(dλ)` (BS1).
  - For an invariant penalty, every tangent affine surrogate at an active coordinate has zero weight. MM/LLA/EM surrogates of `L0` therefore cannot select (BS2).
- **Window.** A ramp at `d₊` (slope `nτd₊` at 0, level `nτ²/2`) plus a signal inequality at `d₋` gives simultaneous selection of `S` for every scale vector in `[d₋,d₊]^p` (BS3–BS6). Probability → 1 in the Gaussian sequence model (BS7).
- **Instance.**
  - The design-free log/GDP penalty with a fixed level `η` meets the window when `A log(2(1+ε)d₊/d₋+1) < (2ε+ε²)(1+δ) log p` (BS9).
  - Its level shifts by about `A log(d₊/d₋)`, and the null–signal gap grows like `log p`.
- **Numerics.**
  - Exact class test: the class-tuned log penalty succeeds in 95–99% of replications.
  - Plain LASSO and the log penalty tuned without the class fail for `d₊/d₋ ≥ 10`.
- **Not done.**
  - C16c-learned (EM-learned level);
  - non-orthogonal designs;
  - EM trajectories;
  - Lean proof of the Gamma ↔ log identification;
  - C16e.

# Session report — Design-independent priors and affine-invariant selection (2026-12-14)

Issue #32 (RQ10b). LeanWiki issue #35, PR #36 (branch `research/35-scale-invariant-selection`, commit `ae88fcf`): 6 modules, 46 declarations audited locally with standard axioms only; PR CI runs 49211459386 and 49211492376 passed; merged on user confirmation as `6b5c3f7` (main CI run 49220750976 passed).

- **Question.**
  - Is there a design-independent hierarchical rate family (`H ~ Π`, `λ_j | H ~ G_H`) that, learned by EM, gives both oracle properties and affine-invariant selection?
  - AF1–AF16 (design-dependent) are kept as the benchmark, not as the answer.
- **Results** (FORMALLY_VERIFIED at LeanWiki `6b5c3f7`, scope per THEOREMS DI rows):
  - DI1–DI5: equivariant EM weights are exactly `κ/t`; no proper law has them; the power law `λ^{κ-2}dλ` (Haar for `κ = 1`) does; no finite dilation-invariant measure exists.
  - DI6–DI7: no MAP for any `κ` (any design, link, `p`); one-dimensional propriety iff `κ < 1`.
  - DI8–DI11:
    - exclusion criterion;
    - the threshold tends to `√(2ρ(0+)/n)`;
    - invariant nontrivial selection ⇔ L0 (nondecreasing penalties);
    - finite-mean mixtures are eventually selected.
  - DI12–DI14:
    - proper L0 limits have `m_H(0) → 0`, so monotone learning keeps `H` bounded;
    - two-point witness;
    - degenerate rate augmentation.
  - DI15–DI16: rescaling = coordinate hyperparameter `H/d`; large scales force selection in the design-free Gamma EM.
  - Synthesis: in this class, exact invariance, estimator existence and nontrivial selection are incompatible. This is not a general impossibility.
- **Numerics** (`experiments/sim_design_free_invariance.py`, R = 30):
  - design-free Gamma and two-point methods change support;
  - the two-point ECM stays at `H = 1`;
  - the Haar EM is invariant, with about 2/45 false positives (fixed level).
- **Literature.** 10 sources digested. Pending: Ročková 2018, Ročková–George 2016, BGT, Feller. Novelty is claimed only as "not found in the sources reviewed".
- **Not done.**
  - C16c (bounded-class asymptotic invariance);
  - non-orthogonal DI10;
  - EM monotonicity of the indicator augmentation;
  - σ-finite power-law uniqueness in Lean;
  - C16d;
  - §19 formalizations (GDP, Zou–Li, Fan–Xue–Zou, Polson–Scott, Knight–Fu, Geyer, Wu, Widder, Feller, BGT);
  - C15c.

# Session report — Affine-equivariant hierarchical EM-LASSO (2026-12-13)

Issue #30 (RQ10, #18). LeanWiki issue #33, PR #34: 55 declarations audited with standard axioms only; PR CI runs 49175054828 and 49175058691 passed; merged on user confirmation as `9db2f15` (main CI run 49176410034 passed). THEOREMS rows AF1–AF16 are FORMALLY_VERIFIED in their listed components.

- **Question.** Is the hierarchical EM-LASSO (intrinsic rates `λ_j = s_j(X) H U_j`, unpenalized intercept, learned `H`) equivariant under `X' = XD + 1bᵀ` at every iteration? Does the oracle theorem transfer?
- **Main theorem (AF9).**
  - Assumptions: convex loss of the linear predictor, equivariant positive scales, `ψ` nondecreasing, intrinsic tie-break, exact H-step on intrinsic magnitudes, related starts.
  - Conclusion: for every `k`, `S'⁽ᵏ⁾ = S⁽ᵏ⁾`, `β'⁽ᵏ⁾ = D⁻¹β⁽ᵏ⁾` and `H'⁽ᵏ⁾ = H⁽ᵏ⁾`.
  - Scope: finite samples; no convergence, uniqueness or true-support assumption.
  - The step relation is conjugated, `F_{X'}∘T = T∘F_X`, for any loss `L(η)`.
- **Supporting results.**
  - Characterization of equivariant rate priors, both directions (AF3).
  - Laplace Jacobians for proper and improper mixtures (AF4).
  - Minimizer-set correspondence without uniqueness (AF6).
  - Tie-break: unique for convex losses, exists for continuous losses (AF7).
  - Gamma closed form (AF5, AF8).
  - Invariant certificates on `1ᵀu = 0` (AF14).
- **Oracle transfer (AF11–AF13).**
  - Setting: designs whose centered standardized columns are orthogonal.
  - The EM reduces exactly to the sequence-model EM with `ζ = Zᵀy/n = D⁻¹β* + Zᵀε/n`.
  - SF8/SF9 then give the whole-trajectory oracle property in intrinsic units, with beta-min `min s_j|β*_j|`.
  - For iid `N(0,1)` errors, the law of `Zᵀε/n` is proved in Lean through a new general lemma: orthogonal-row images of iid `N(0,1)` are iid `N(0,v)`. No law hypothesis remains.
- **Counterexamples (formal and numerical).** Each of the following breaks invariance:
  - H-step on original-unit weights;
  - unstandardized penalty;
  - column mixing;
  - original-unit stopping rules;
  - tie-break by minimal ℓ1 norm of original coefficients;
  - penalized intercept.
- **Numerics** (§13.1, 70 paired replications, `|d| ∈ [10⁻³, 10³]` with mixed signs and shifts):
  - Intrinsic methods: `dS = 0` everywhere. Errors are about 1e−13 for Gamma, and about 1e−7 for the numerically optimized half-normal H-step (optimizer tolerance).
  - Original-unit H-step and unstandardized LASSO: support changes in every replication.
- **Originality.**
  - Equivariance of the standardized LASSO and of exact EM under reparametrization is known (Lee–Shi–Gao 2022; Kunstner–Kumar–Schmidt 2021; Piironen–Vehtari 2017).
  - The contribution is the formal joint package for the learned hierarchy: prior characterization, H-step counterexample, tie-break, whole trajectory and oracle transfer.
- **Not done.**
  - C15c: design-level oracle with the intrinsic H-step, and the GLM oracle.
  - C15d: existence of a selected trajectory for general `G` and designs.
  - C15e: robust scales.
  - Endogenous learning of the regularization level (C14 caveats unchanged).

# Session report — Scale-family rate hierarchies and the oracle EM-LASSO (2026-12-13)

Issue #28. LeanWiki issue #31, PR #32: merged on user confirmation as `c7ca66a` (main CI run 49168706067 passed). LeanWiki PR #30 (issue #26 dynamics) was merged by the user as `4165255`; registry rows E1–E4 and E6 are now FORMALLY_VERIFIED.

- **Question.** Which laws `G` (with `λ_j = HU_j`, `H ~ Exp(c)`) make the joint `(β, H)` EM reach the support, keep it, and estimate the actives efficiently along the whole trajectory?
- **Sufficient** (orthogonal design): two conditions on `G`:
  - `E_G U² < ∞`;
  - bounded tail index `A = sup_x x E_x[U]`, which equals `a+1` on the class `g ∝ u^{a−1}e^{−V}` with `V′ ≥ 0`.

  Under them, the universal start `(0, nτ_n/R)` gives exact support at every iterate. It also gives `sup_{m≥2} √n‖β_S − Z_S‖∞ ≤ A/(ε√(2(1+δ)log p)) → 0`. Conditions: `√(n log p) = o(p)`, `log p = o(n)`, `s` fixed, `β_min ≥ (1+ε)τ_n` (Lean: `(2+ε)τ_n`).
- **Necessary for this start:**
  - `E U² < ∞`;
  - `inf supp G = 0`;
  - non-degenerate `G`;
  - at fixed points, `Rp/c ≳ √(2n log p)`.

  The LS start fails. Positive dependence between rates is neither necessary nor sufficient.
- **Classification.**
  - Oracle: Gamma, generalized Gamma, Weibull, half-normal, beta prime `b > 2`.
  - Not oracle: beta prime `b ≤ 2`, Pareto, degenerate.
  - Lognormal: heuristic, needs `β_min ≫ log p/√n`.
- **What is not learned.**
  - `H⁰` encodes the universal threshold, a deterministic `(n,p)` rule.
  - `H` is pinned to `≈ p/c`, so `c` is a hidden scale.
  - The oracle property survives with `H` frozen at `H⁰`.
- **Smallest open obstacle.** C14c: the exact growth of `L_G` allowed at minimal beta-min (conjecture: `o(√log x)`). Then C14d: the non-orthogonal first step.

# Session report — Dynamics of the endogenous coordinatewise EM-LASSO (2026-12-13)

Issue #26. LeanWiki issue #29, PR #30: CI passed; merged by the user as `4165255` (main CI run 49133760401 passed).

- **Question.** Why does the joint EM reach a good estimate and then abandon it?
- **Answer** (orthogonal design, exact EM):
  - **Individual rates.** Each coordinate follows `F_z(b,h) = (zb/(b+h), h√(2/(1+hb)))`. The map has a fold at `z = 2`. It preserves the competitive order, and from the least-squares start the orbit is monotone: it collapses iff `z < 2` and otherwise converges to `b₊ = z − 1/z + …`. The limit selector is the fixed-level test `|Z_j| > 2σ/√n` (4.55% null inclusion), so selection consistency fails for every `p > s`, while the active block is oracle-normal. Near `z = 2` coordinates linger for `≈ 6π/√(2−z)` iterations before collapsing (M1).
  - **Shared rate.** The trajectory sweeps the soft-thresholding path. It collapses when `H·mean(z−H)₊ < 1` for all `H > 0`, in particular when `mean z² < 4`. With strong sparse signals it passes through exact support recovery in 100% of runs and then abandons it (M2).
  - **Estimated σ.** The `(n+p)` normalization biases σ̂ down (`0.72σ` at `p/n = 0.5`), which adds false positives (M3).
- **Formal (merged at `4165255`).** 29 declarations: fixed points, Jacobian and local type, order preservation, global dichotomy, collapse from every start for `z < 2`, the basin cone, and the shared-rate collapse and energy criterion.
- **Smallest obstacle.** No hyperparameter aggregates information across coordinates into a `p`-dependent threshold without collapse.
- **Not done.** Coupled σ-dynamics (C13c), non-orthogonal designs (C13d), GLM (P2).

# Session report — NPMLE plug-in selection and flat directions at infinite rate (2026-12-12)
Issue #24, on the PR #23 branch. LeanWiki PR #28 (issue #27) merged after user confirmation as `7844d80`; main CI run 49059083182 passed. Rows N5.1–N5.2, N6 (general kernel) and N7 are FORMALLY_VERIFIED.

- **Correction.** The positive LMAP numerics of PR #23 (§8: exact selection, `w(0+) ≈ 15–19 nτ`) came from EM stopped at a Lindsay gradient of `1 + 10⁻⁵`, 0.02–0.13 nats below the optimum, with residual mass at the grid top.
- **Mechanism (Lean @ `7844d80`).**
  - Moving the atom at `∞` to a large finite rate is invisible to the likelihood (`o(1)`) but makes LMAP discard every observation (N5).
  - `w ≤ sup supp` (N7).
  - The boundary curvature `Q` decides between the atom and large rates. A maximizer that charges `∞` has `Q ≤ 0` (N6).
- **Numerics (converged fits).**
  - `Q ≤ 0` in 50–60% of data sets.
  - On that event LMAP is dense in 32 of 33 data sets, and never when `Q > 0` (0 of 27).
  - C12a/C12b are refuted numerically.
- **Derived structure.**
  - Stable selection must use weakly continuous functionals on `[0, ∞]`, and hence treat a neighborhood `[nτ, ∞]` of the boundary as null (N9).
  - The compactified PIP is invariant across grids and initializations: at most 3 false positives, no false negatives.
  - The spike that emerges is a neighborhood of `λ = ∞`, not an atom.
- **Smallest obstacle.** C12d: exact selection by the compactified PIP with probability → 1.

# Session report — Inverse prior design: inverse Laplace theorem, singular limits, emergent L0 (2026-12-12)

Issue #22. Formal results merged on LeanWiki `main`: `InverseWeight` @ `2239c30` (PR #25) and `SingularPenalty` @ `427c2cf` (PR #26). The rows I1–I3, I4 (`w′ ≤ 0`), J1, J3, J4 and G1–G5 of `THEOREMS.md` are `FORMALLY_VERIFIED`.

- **Derived, not assumed.**
  - The EM weight determines the rate law up to exactly one parameter: the mass at infinite rate, which is a spike at zero.
  - Whether a spike is "needed" depends on the estimator. It is never needed for penalized or EM estimators, and it is needed for posterior-probability selection rules.
  - L0 costs arise as penalty limits from escaping size-biased mass, while the rate law stays spike-free.
- **Benchmark.** Gamma–Exponential has no jump in any limit. A one-step kill forces a beta-min of order `log p/√n`. The iterated EM escapes this through exact zeros.
- **Learning.** The NPMLE on `[0,∞]` exists and is identifiable. In finite samples its spike weight is weakly identified.
  - The claim that its finite-rate penalty selects exactly through `w(0+)` is **withdrawn**; see the next report (issue #24).
- **Smallest obstacle.** C12a (superseded by C12d; see the next report).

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

## Session 2026-12-11 (b) — Beyond orthogonality (issue #9)

Heads:
- LeanWiki PR #10, branch `research/8-weighted-lasso-design-em` (P0; issue #8); squash-merged as `a40ec39`.
- LeanWiki PR #11, branch `research/9-gamma-exp-hyperparameter-nonexistence` (P1; issue #9); squash-merged as `d28e597`.
- glm-oracle branch `research/9-beyond-orthogonality`, pin LeanWiki main `d28e597`.

| Item | Status |
| --- | --- |
| GLM / generalized-EM monotonicity (any log-likelihood) | **formalized** (PR #10) |
| Weighted-LASSO optimality and uniqueness (`p > n` allowed) | **formalized** (PR #10) |
| Oracle-region invariance under a restricted eigenvalue only | **formalized** (PR #10) |
| Null-start entry under strict sign-irrepresentability | **formalized** (PR #10) |
| Oracle event: probability → 1, `O(1/n)` to the restricted LS oracle uniformly in `m ≥ 2` | **formalized** (PR #10) |
| Law transfer for deterministic indices | **formalized**; the oracle Gaussian limit is a hypothesis (analytic) |
| Random indices; measurable selection; trajectory convergence; relaxed entry | analytic / open |
| Joint MAP nonexistence for free `c` and free `a`; hyperprior results | **formalized** (PR #11) |
| Non-identifiability of `c` | analytic |
| P2 corrections (Theorems C, D; indices; estimator types) | applied |
| Simulations, 7 designs | executed; not used as proof |

Axiom audit: 23/23 (PR #10) and 10/10 (PR #11), standard axioms only, local. Remote CI: LeanWiki PR #10 passed (run 48873681805); LeanWiki PR #11 passed (run 48875874913); glm-oracle PR #10 passed (run 48877322976).

## Session 2026-12-11 — Gamma–Exponential joint EM witness (directive P0)

Heads:
- LeanWiki `17bfb65a3d531faf5563985a742c4a66a10602dc` (main; squash merge of PR #7, branch `research/6-gamma-exp-joint-em` at `4d718c6`; same Lean sources as the earlier branch pin `a1d2a159`).
- glm-oracle branch `research/6-gamma-exp-joint-em` (issue #6).

| Item | Status |
| --- | --- |
| EM monotonicity, exact H-step, LS obstruction, null-start oracle region | **formalized** (LeanWiki); **remotely verified** |
| Theorem A (selection consistency, every iterate `m ≥ 1`) | **formalized**; **remotely verified** |
| Active-block CLT `N_s(0, I)` for any `M_k ≥ 2` | **formalized**; **remotely verified** |
| Weight = posterior mean of `λ` (semantic anchor) | **formalized** |
| Theorems B, C, D; trajectory contraction; existence of the global maximizer | **analytic only** (`research/joint-em-gamma-exp-proof.md`) |
| Simulation checks | executed (`experiments/results_gamma_exp_em.json`) |
| P1 (admissible `m_θ` families, GLMs) | pending |

Axiom audit: 18/18 standard locally. Remote CI: lean-wiki run 48831925248 passed ("Axiom audit passed: 2274 LeanWikiLib declarations"); glm-oracle run 48832672391 passed ("1653 GlmOracle and 2274 LeanWikiLib declarations"). Local compile: `lake env lean` EXIT=0 on all three modules. Local `lake build` is blocked by the proofwidgets JS issue.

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
