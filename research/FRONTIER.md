# glm-oracle research frontier

## Authentic hierarchical oracle (issue #5; reoriented 2026-12-18) — ACTIVE P0

**Objective.** Close the two-point marginal-MAP witness: learn \((\eta,H)\) from
\(J_n\) under the true orthogonal design \(Z_j=\beta^0_j+\varepsilon_j/\sqrt n\),
then transfer to one-step support recovery and active CLT. Do **not** confuse this
with fixed-variance Laplace–Gaussian mixture sampling, foreign pilots, or
inactive NPMLE readout geometry.

**Analytical status.** `research/authentic-marginal-map-proof.md` covers kernel
calculus, existence, measurable 1-approximate selectors, Hellinger/cosine
separation, and learning rates through Theorem 7. Continuity of \(K_n\) is by
local dominated convergence (not differentiation under the integral). §10 now
distinguishes the near-global selector from EM local maxima. §§7–8 of the
research directive (activation cost → null deletion → active bias → one-step
oracle) remain open analytically.

**LeanWiki status (issue #5, branch `research/5-authentic-marginal-kernel`, PR #39).**
- P0A partial: `NormalLaplaceKernel.lean` — positivity, Laplace/Gaussian envelopes,
  multiplicative rate comparison, authentic `v=1/n` notation, continuity in \(z\).
- P0C algebra: `HellingerAffinity.lean` — \(\Delta^2\le 8(1-\rho)\) and
  \(\rho\le\exp(-\Delta^2/8)\) from the CS factorization (Lemma 10 packaging).
- Axiom audits ⊆ {propext, Classical.choice, Quot.sound}.
- Still missing: Jensen ratio bound, joint continuity in \(\lambda\), CF integral
  identification with `integral_laplaceRateKernel_char`, integral Hellinger
  affinity, LR Markov product, learning rates, oracle transfer.

**Suspended (valid but not this theorem).** Fixed-noise selection, foreign
pilots, replication centering, null extraction via known support, non-equivariant
penalties, near-gap certificates, global contractivity as a mandatory gate.
Prior Lean on those tracks is retained; no further resources unless an explicit
dependency of issue #5 appears.

**Next.** Jensen \(K_n/\varphi_n\ge e^{-n/\lambda^2}\); Hellinger affinity from the
cosine gap; then existence/selector and learning rates; then §§7–8 oracle transfer.

## Bounded scale classes and dual surrogates (issue #35, C16c; 2026-12-14)

- **Done** (analytic and formal; LeanWiki issue #37, PR #38, merged as `29bfeaa`; main CI run 49299733755 passed; 19 audited declarations). BS1–BS9.
  - Rescaling dilates the dual variable.
  - Invariant penalties have zero tangent surrogate weight.
  - Window conditions give simultaneous invariance over `[d₋,d₊]^p`, with probability → 1 in the Gaussian sequence model.
  - The design-free log/GDP penalty with a fixed level meets the window for bounded `d₊/d₋`.
- **Numerics** (`experiments/sim_bounded_scale_selection.py`, R = 300, exact class test):
  - log penalty tuned on the class: 0.95–0.99 in every cell where the sufficient window holds;
  - LASSO and the log penalty tuned at `d₊ = 1`: 0 to 0.05 for `d₊/d₋ ≥ 10`.
- **Open:**
  1. C16c-learned: learning the level by EM while staying in the window.
  2. Non-orthogonal designs.
  3. EM trajectories instead of global MAP.
  4. C16e.
- **Next.** LeanWiki #38 merged on user confirmation (2026-12-14) as `29bfeaa`; SHA recorded in BS1–BS9 and in the manuscript. Next: C16c-learned.

## Design-independent priors and scale-invariant selection (issue #32, RQ10b; 2026-12-14)

- **Done** (analytic and formal; LeanWiki issue #35, PR #36, merged as `6b5c3f7`; main CI run 49220750976 passed; 6 modules, 46 audited declarations; formal scope per THEOREMS DI rows):
  - Rows DI1–DI16 and the §6 synthesis of `design-independent-invariance-proof.md`.
  - Within separable design-independent mixtures, global-MAP or monotone-EM selection and coordinatewise rescaling, exact invariance, existence of the estimator and nontrivial selection are incompatible.
  - AF1–AF16 (design-dependent, RQ10) stay as the benchmark.
- **Numerics** (§12): `gamma_free` and `twopoint_free` change support; `haar_free` is invariant but is a fixed-level test (about 2 false positives among 45 nulls).
- **Open, in order:**
  1. **C16c.** Asymptotic invariance over bounded scale classes `[d_-, d_+]^p`. Route: the SF oracle theorem with heterogeneous `H_j ∈ [H/d_+, H/d_-]` (DI15).
  2. **DI10 beyond the scalar case.** Non-orthogonal designs; non-monotone penalties.
  3. **EM monotonicity of the two-point indicator augmentation** (used as a hypothesis in DI13).
  4. **σ-finite uniqueness of the power law (DI4).** This is Laplace uniqueness for infinite measures; the TauCeti Laplace uniqueness covers finite measures only.
  5. **C16d.** Non-separable SSL. Blocked on Ročková 2018 and Ročková–George 2016 (pending).
  6. **C14c Karamata.** Still blocked on BGT; Kevei and Meerschaert–Scheffler do not replace it.
- **Next.**
  - LeanWiki #36 merged on user confirmation (2026-12-14) as `6b5c3f7`; SHA recorded in DI1–DI16 and in the manuscript.
  - Attempt C16c.

## Affine-equivariant hierarchical EM-LASSO (issue #30; 2026-12-13)

- **Done** (analytic and formal; LeanWiki issue #33, PR #34, merged as `9db2f15`; main CI run 49176410034 passed; 5 modules, 55 audited declarations, standard axioms only; formal scope per THEOREMS AF rows):
  - group action and invariants (AF1, AF2);
  - characterization of equivariant rate priors (AF3);
  - E, β and H steps (AF5–AF8);
  - main trajectory theorem (AF9);
  - oracle transfer for orthogonally standardizable designs (AF11–AF13);
  - certificate invariance (AF14);
  - counterexamples (AF15).
- **Paired simulations** (`affine-equivariance-proof.md` §13.1):
  - the intrinsic methods show `dS = 0` in every replication of four designs, including rank-deficient and `p > n`;
  - errors at machine precision (Gamma) or at the optimizer tolerance, about 1e−7 (half-normal);
  - the original-unit H-step and the unstandardized LASSO change support in every replication.
- **Open, in order:**
  1. **C15c.** Transfer the design-level oracle theorem to the intrinsic H-step. The H-step bracket of `GammaExpEMDesignOracle` must be redone with intrinsic weights.
  2. **Reuse of the Mathlib Gaussian library.** It was used to discharge the AF13 noise law, via `stdGaussian`, `Measure.ext_of_charFunDual` and `charFunDual_pi`. The same library (`multivariateGaussian`, `IsGaussian.ext`, `HasGaussianLaw.map`) is the natural route to the T6 `hlaw` of `GammaExpEMDesignOracle` (issue #9). That is not attempted here.
  3. **C15d.** Existence of a selected trajectory for general `G` and general designs.
  4. **GLM oracle in intrinsic units.** Only algorithmic equivariance is done.
  5. **C15e.** Robust scales.
- **Next.**
  - LeanWiki #34 merged on user confirmation (2026-12-13) as `9db2f15`; SHA recorded in AF1–AF16 and in the manuscript.
  - Next: attempt C15c.

## Scale-family rate hierarchies (issue #28; 2026-12-13)

- **Done** (analytic; Lean in LeanWiki PR #32, merged as `c7ca66a`, main CI 49168706067 passed; formal scope per THEOREMS SF rows):
  - sufficient pair `E U² < ∞` and `sup_x x E_x[U] < ∞` for an oracle trajectory from the universal start;
  - necessary conditions for that start;
  - fixed-point pinning `H ≈ p/c`;
  - family classification (SF1–SF17).
- **Open, in order:**
  1. **C14c** (smallest obstacle). Laws with unbounded tail index `L_G` (lognormal type) at the minimal beta-min.
     - Needed: a lower bound on the active bias showing that `H` reaches order `p/c` along the trajectory, so that `L_G(Hβ) ≍ L_G(p/c)`.
     - Conjecture: the boundary is `L_G(x) = o(√log x)`.
  2. **Formal `(1+ε)τ_n` constant.** It needs a separate active-noise event in `Statistics.ScaleFamilyOracle`; the current Lean result uses the all-coordinate event, which gives `(2+ε)`.
  3. **Probability half of SF12** (lower tail of the Gaussian maximum) in Lean.
  4. **General M-step existence** in Lean (IVT; `ψ(∞) > a` from properness). Only Gamma is formalized.
  5. **C14d: non-orthogonal designs.**
     - Invariance transfers (T4/H3).
     - The first weighted-LASSO step needs sign-irrepresentability (C12-E).
  6. **Learning without a hidden scale.** `c` sets the equilibrium null threshold `Rp/(cn)`.
     - A scale-free hyperprior (`dH/H`) has infinite evidence (P3).
     - The question is whether some proper, `p`-free hyperprior yields `H⁰`-free selection. This is the RQ8 core and is open.
- **Next.**
  - Merge LeanWiki #32 after user confirmation; record its SHA in SF1–SF17.
  - Then attempt C14c.


## Dynamics of the endogenous coordinatewise EM-LASSO (issue #26; 2026-12-13)

- **Done.**
  - **Analytic** (`em-dynamics-proof.md`):
    - audit of the historical derivations (E0);
    - universal planar map, fixed points, fold at `z = 2`, local type (E1–E3);
    - order-theoretic global dichotomy and basins (E4);
    - fold delay `6π/√(2−z)` (E5);
    - shared-rate path sweep and collapse criterion (E6–E7);
    - nested threshold-sweep supports and oracle window (E8);
    - limit selector `|Z_j| > 2σ/√n`, no selection consistency, active-block normality (E9);
    - dispersion bias (E10).
  - **Lean.** LeanWiki PR #30 (issue #29), 29 declarations, local audit standard, PR CI passed. **Not merged.**
  - **Numerical.** `sim_em_dynamics_scalar.py` and `sim_em_dynamics_vector.py`; every prediction tested was confirmed (§10).
- **Answer to the iteration's question.** The EM reaches a good estimate and abandons it through three mechanisms:
  - **M2, path sweep** under a shared rate. It is generic: collapse whenever `mean z² < 4`. Exact recovery is attained, then abandoned, in 100% of strong-signal runs.
  - **M1, fold delay** under individual rates. Weak signals with `z < 2` die late.
  - **M3, dispersion bias** with σ estimated.

  Individual rates never reach a multiplicity-adapted threshold: their limit is a fixed-level 4.55% test.
- **Smallest obstacle.** No hyperparameter of the hierarchy aggregates information across coordinates in a way that yields a `p`-dependent threshold without collapsing.
- **Open.**
  - C13c: the coupled σ-dynamics (convergence and limit).
  - C13d: non-orthogonal designs (working statistic and order structure).
  - C13e: GLM (P2), deferred by design.
- **Next.**
  - Done 2026-12-13: LeanWiki #30 merged as `4165255`; SHA recorded in rows E0–E10 (formerly D0–D10).
  - Attempt C13d with the partial-residual working statistic.


## Inverse prior design: inverse Laplace theorem and singular limits (issue #22; 2026-12-12)

- **Done.**
  - **Analytic.** `inverse-laplace-singular-proof.md`: I1–I5, S1–S2, J1–J5, G1–G5, V1–V5, N1–N3.
  - **Numerical.** N4 (`sim_npmle_boundary.py`).
  - **Lean (merged).**
    - `InverseWeight` @ `2239c30` (LeanWiki PR #25, 21/21 standard);
    - `SingularPenalty` @ `427c2cf` (LeanWiki PR #26, 16/16 standard).
- **C12a/C12b refuted numerically (issue #24, §6.1, §8.1).** Spike-blind plug-in selection from the NPMLE is decided by mass near `λ = ∞` that the likelihood barely sees.
  - Mechanism: N5–N7, formal in LeanWiki `7844d80` (PR #28, issue #27; main CI run 49059083182; audit 20/20 standard), except the Gaussian instance and N5.3–N5.4, which are analytic.
  - Probability of the failure event, numerical: N8.
- **Precise obstacle (C12d).** Exact selection by the compactified PIP `P_π̂(λ_j < nτ | z_j) > 1/2` with probability → 1. Needed:
  - a rate for the weak approximation of the NPMLE on `[0, ∞]` near the boundary, uniform over coordinates;
  - a justification of the calibration `Λ = nτ`.
- **Missing lemmas.**
  - A vague-limit converse for J2 (the jump is equivalent to escaping size-biased mass), formal.
  - A two-point "not completely monotone" counterexample (I5), formal.
  - The infinite-divisibility equivalence (Feller XIII.7). No Lean source is known yet; search Mathlib and Tau Ceti first.
- **Next.**
  - Attempt C12d in the sequence model. Possible first step: posterior probabilities of `[Λ, ∞]` under the true two-group law, then a stability bound under weak perturbation of the prior.
  - Formalize the Gaussian instance of N6 (`φ_σ` bounded, `C²`, `∂²_β φ_σ(z − β)|_{β=0} = φ_σ″(z)`) and the weak continuity of N9.
  - Extend the NPMLE experiment to larger `n` to see the bias term.

## High dimension (p ≫ n) and the improper a = 0 prior (issues #14, #15; 2026-12-12)

Analytic source: `research/highdim-em-improper-proof.md`. Registry: `research/THEOREMS.md` (H1–H8, P1–P5).

- **Null start fails when p ≫ n** (Lean: LeanWiki `36d7cf6`, PR #16 merged). From `(0, p/c)`, the EM never moves when `‖Xᵀy‖∞ < (a+1)p/c`, which holds with probability → 1 when `n/p → 0`. The general-design theorem is therefore restricted to `p ≪ n`.
- **Generalized region and entry from `(0, L)`** (LeanWiki `36d7cf6`). The oracle property holds for `√(n log p) ≪ L ≪ min(n b₀, p)`, with no `p/n` condition. A vanishing `b₀ ≫ √(log p/n)` is allowed, and `‖β^m − β^or‖∞ = O(1/(n b₀))` uniformly in `m ≥ 2`. This answers the vanishing beta-min obligation.
- **Intrinsic start** `H₀ = min(√(T‖Xᵀy‖∞)/(a+1), p/(2c))`, `T = √(4n log p)` (LeanWiki `36d7cf6`).
  - The fixed beta-min case is formal.
  - The vanishing case `b₀ ≫ (log p/n)^{1/4}√‖β*‖₁` is analytic.
  - The global null is detected at the first step.
  - Finite-sample cost: the scale is a geometric mean, so it approaches the window at rate `(log p/(n b₀²))^{1/4}`.
- **Posterior propriety for a = 0** (Lean: LeanWiki `257949a`, PR #18 merged). The posterior is proper iff no column of `X` is zero (any `n`, `p`, rank). Flat and `dH/H` hyperpriors on `H` are improper for every `X`, `y`, so the `Exp(c)` hyperprior cannot be dropped.
- **Open obligations:**
  1. Entry without irrepresentability (H8, C12-E). After entry, `H → p/c` makes the off-support weights `≈ (a+1)p/c`, so any active coordinate missed at step 1 is never recovered (observed numerically). A different first step is needed.
  2. Formalize the vanishing beta-min intrinsic start (H6).
  3. Propriety and the PDW argument for GLMs (P5).
  4. The sharp tail condition on the hyperprior (P4).
  5. Write out and formalize D6: invariance of the oracle region under Gap-Safe-certified inexact β-steps (D1–D4 are merged at LeanWiki `1f37d9a`).

## Joint EM, Gamma–Exponential witness (issue #6; 2026-12-11)

Model: Park–Casella individual rates `λ_j | H ~ Gamma(a, rate 1/H)`, `H ~ Exp(c)`, with `(a, c)` fixed. The EM keeps `λ` latent and learns `(β, H)` jointly. This is **not** marginal learning that integrates out `β` (issue #5).

Setting: orthogonal Gaussian design `Z_j = β⁰_j + ω_j`, `ω_j ~ N(0, 1/n)`.

Sources:
- analytic proof: `research/joint-em-gamma-exp-proof.md`;
- simulation: `experiments/sim_gamma_exp_em.py`;
- Lean: LeanWiki issue #6, PR #7 (squash-merged), main commit `17bfb65a3d531faf5563985a742c4a66a10602dc`, pinned in `ci/lean-wiki-revision`.

| Result | Analytic | Lean (LeanWiki) | Remote CI |
| --- | --- | --- | --- |
| GDP marginal; posterior `λ \| β, H ~ Gamma(a+1, 1/H + \|β\|)` | proved (§1) | weight = posterior mean: `GammaExpEM.gdpWeight_eq_gammaEmWeight` | passed (lean-wiki run 48831925248; glm-oracle run 48832672391) |
| Existence of the joint maximizer; `Ĥ ≤ p/c`; KKT at zero | proved (§2) | `nullStart_snd_le` only (along the null start) | — |
| Exact H-step; EM monotonicity | proved (§3) | `hObj_le_hStep`, `hObj_gap`, `jointObj_le_emStep` | passed |
| LS-start obstruction | proved (§4) | `emIter_abs_ge_of_large` | passed |
| Deterministic oracle region for the null start; `O(1/n)` active bias | proved (§5) | `nullStart_oracle`, `nullStart_oracle_bias`, `nullStart_support_eq` | passed |
| **Theorem A**: `P(every iterate m ≥ 1 oracle) → 1` when `√(n log p) ≪ p ≪ n` | proved (§5) | `GammaExpEMOracle.tendsto_prob_nullStart_oracle` | passed |
| **CLT**: `√n(β̂^{M}_S − β⁰_S) ⇒ N_s(0, I)` for any deterministic `M_k ≥ 2` | proved (§7) | `GammaExpEMOracleCLT.tendsto_law_scaledActiveError` | passed |
| Theorem B: coordinatewise start `{0, Z_j}` needs `a > 1/(2α−1)` | proved (§6) | open | — |
| Theorem C: persistent false positives for `p/√n → 0` (includes fixed `p`); every local maximizer has a wrong support | proved (§8; local-maximizer extension 2026-12-11) | open | — |
| Theorem D: global MAP not selection-consistent when `a < 1/(2α−1)` (strict; boundary open) | proved (§8) | open | — |
| Contraction / convergence of the EM trajectory | proved (§9) | open (the CLT does not need it) | — |

Next obligations, in order:
1. Formalize Theorem C (small-ball lower bound). It is the negative boundary of the witness.
2. Formalize the Theorem B concavity lemma.
3. Formalize existence and `Ĥ ≤ p/c` for the global maximizer.
4. Handle data-dependent stopping indices.
5. P1: admissible families via `m_θ`, then GLMs.

Scientific reading:
- The witness answers the primary question **positively in growing dimension only**. The learned `Ĥ ≈ (p − (a+1)s)/c` is driven by `p`.
- At fixed `p` the same EM fails (Theorem C). That is consistent with central obligation 2 in QUESTION.md.
- The oracle solution is a *local* maximizer reached from the null start. It is not the global MAP.

Updated 2026-12-10 (Path NpmleGaussConvLocation: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureLocation.lean`. `lake build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureLocation` and `GlmOracle.NpmleGaussConvLocation`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. For i.i.d. replicates of one shifted pilot, the sample mean converges almost surely to that coefficient (`ae_tendsto_sampleMean_shifted`). Subtracting it, `tendsto_measureReal_convSampleNpmle_of_sampleMean` sends `convSampleNpmle` to the mixing weights in probability. The modulus is the slab Lipschitz constant `convLocConst` times the location error, plus a multiple of the truncated envelope (`convEmp_shift_abs_sub`); it does not integrate `exp((lam_max-lam_min)|x|)`. The centered proof is not an instance of `tendsto_measureReal_convSampleNpmle_of_pilot`, and the shifted statement is transported only for `n > 0` by `centerByMean_centerPilot`. Residuals of the first `n` coordinates sum to `0` (`sum_range_centerByMean`). One observation centered by itself is not the centered law (`not_map_centerByMean_one_eq_iid`). The average of two distinct coefficients restores the centered law if and only if they agree (`center_at_pooledBarycenter_eq_centered_iff`), and the pooled sample mean does not converge to either coefficient (`not_tendsto_pooledSampleMean_left`, `not_tendsto_pooledSampleMean_right`). glm-oracle aliases: `sampleMean_tendsto_coeff`, `estimatedCenter_npmle_close_in_probability`, `centerByMean_sum_zero`, `one_observation_center_not_iid`, `center_at_pooled_barycenter_eq_centered_iff`, `pooled_barycenter_ne_left`, `pooled_barycenter_ne_right`, `not_tendsto_pooledSampleMean_left`, `not_tendsto_pooledSampleMean_right`. The replicates are one coefficient. A single orthogonal coordinate, a median, and the outer measure of every far maximizer are not proved. `(H-L)^2/(4n)<1` is not used. The goal remains open: the next obligation is a location for one observation of one coefficient that neither centers that observation by itself nor pools a different active `beta^0_j`.

Updated 2026-12-09 (Path NpmleGaussConvShift: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureShift.lean`. `lake build` EXIT=0 for `LeanWikiLib.AxiomAuditLaplaceGaussMixtureShift` and `GlmOracle.AxiomAuditNpmleGaussConvShift`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. The centered convolution has barycenter `0` (`integral_id_laplaceGaussMixtureLaw`). The pilot at coefficient `mu` is its translate (`shiftedLaplaceGaussMixtureLaw`), with barycenter `mu` (`integral_id_shiftedLaplaceGaussMixtureLaw`), so the two laws agree if and only if `mu = 0` (`shiftedLaplaceGaussMixtureLaw_eq_center_iff`). The translate is Lebesgue measure with density `finiteLaplaceGaussMixture (· - mu)` (`shiftedLaplaceGaussMixtureLaw_eq_withDensity`). Equal shifted laws have the same coefficient and the same weights (`shiftedLaplaceGaussMixtureLaw_injective`). The population integral of `log (finiteLaplaceGaussMixture (· - mu))` against the shifted law equals the centered `convPopLogLik` (`shiftedConvPopLogLik_eq`), so Gibbs and `l1` uniqueness transfer (`shiftedConvPopLogLik_le_of_wellSpecified`, `l1On_eq_zero_of_shiftedConvPopLogLik_eq`, `shiftedConvPopLogLik_eq_iff_l1On_eq_zero`). `convSampleNpmle` on the sample centered by the true coefficient maximizes the shifted empirical criterion (`convSampleNpmle_isShiftedSampleMax`) and converges in probability under the i.i.d. shifted law (`tendsto_measureReal_convSampleNpmle_of_shift`). glm-oracle aliases: `centeredPilot_mean_zero`, `shiftedPilot_mean_eq_coeff`, `shiftedPilotLaw_eq_centered_iff`, `shiftedPilotLaw_eq_withDensity`, `shiftedPilot_weight_unique`, `shiftedPilotLaw_identifies`, `shiftedPopulationLogLik_le`, `shiftedPopulationMaximizer_l1_unique`, `shiftedPopLogLik_eq_iff`, `centeredNpmle_is_shifted_maximizer`, `shiftedSampleNpmle_close_in_probability`. The centering location is the true coefficient, not a sample mean. Distinct active coefficients are not one common shift, so this theorem does not pool them. The outer measure of every far maximizer is not transferred. The unconvolved maximizer under the same convolution remains false (`popLogLik_lt_slow_of_gaussConv`). The argument does not integrate `exp((lam_max-lam_min)|x|)` and does not use `(H-L)^2/(4n)<1`. The goal remains open: the next obligation is to replace the known coefficient by an estimator of the location, without pooling distinct `beta^0_j`.

Updated 2026-12-09 (Path NpmleGaussConvGibbs: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureMeasurableArgmax.lean` and `GlmOracle/NpmleGaussConvGibbs.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureMeasurableArgmax` and `GlmOracle.NpmleGaussConvGibbs`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. Under `laplaceGaussMixtureLaw`, `convPopLogLik_le_of_wellSpecified` is the Gibbs bound for `? log (finiteLaplaceGaussMixture v s w)`, and `l1On_eq_zero_of_convPopLogLik_eq` says equal integrals force `l1` distance `0`. `convSampleNpmle` is a measurable maximizer of the convolved empirical log-likelihood. `tendsto_measureReal_convSampleNpmle_of_pilot` sends the probability of an `l1` error of at least `?` to `0` under the pilot kernel. The unconvolved maximizer under the same convolution remains false (`popLogLik_lt_slow_of_gaussConv`). The argument does not integrate `exp((lam_max-lam_min)|x|)` and does not use `(H-L)^2/(4n)<1`. The goal remains open: the selector is an i.i.d. law on the centered convolution, and the next obligation is the likelihood of the rate weights in the orthogonal coefficient pilots, where active coefficients are location shifts of that convolution.

Updated 2026-12-09 (Path NpmleGaussConvMisspec: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussianConvolutionMisspec.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussianConvolutionMisspec` and `GlmOracle.NpmleGaussConvMisspec`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. The unconvolved population log-likelihood is misspecified for the Gaussian convolution of the equal mixture on rates `{1, 3}` with variance `100`. `popLogLik_lt_slow_of_gaussConv` says the pure rate-`1` weight has strictly larger `popLogLik` than the true weight, and `not_popLogLik_unique_maximizer_of_gaussConv` records that both weights are probability weights, their `l1` distance is positive, and the inequality is strict. `sampleNpmle` maximizes the unconvolved likelihood, so `tendsto_measureReal_sampleNpmle_far` does not send it to those pilot weights. The comparison integrates a bounded log-density ratio against the product of the mixture and an independent `N(0, 100)`. It does not integrate `exp((lam_max-lam_min)|x|)` and does not use `(H-L)^2/(4n)<1`. The goal remains open: the next obligation is a Gibbs uniqueness theorem for the population log-likelihood of `finiteLaplaceGaussMixture` under its own law, then a measurable sample selector for that convolved criterion.

Updated 2026-12-09 (Path NpmleMeasurableSelector: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceMixtureMeasurableArgmax.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceMixtureMeasurableArgmax` and `GlmOracle.NpmleMeasurableSelector`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. `sampleNpmle` is an exact sample maximizer. It is the double limit of a lexicographic argmax of `gridL - (1/(m+1)) gridQ` on the finite `l1` net. The quadratic penalty is only a tie-break. `measurable_sampleNpmle` and `measurableSet_sampleNpmle_far` make the selected far event measurable, and `tendsto_measureReal_sampleNpmle_far` sends its probability to `0` when the population maximizer is unique in `l1`. `tendsto_measureReal_sampleNpmle_far_of_wellSpecified` discharges that uniqueness for the finite Laplace mixture. The set of all far maximizers remains an outer measure. For a marginal that is not that mixture, uniqueness remains a hypothesis. The argument does not integrate `exp((lam_max-lam_min)|x|)` and does not use `(H-L)^2/(4n)<1`. The goal remains open: the next obligation on this path is uniqueness of the population maximizer when the marginal is the Gaussian convolution of the finite mixture, so the same selector applies to that pilot kernel.

Updated 2026-12-09 (Path NpmlePopulationUnique: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceMixturePopulationGibbs.lean` and `LaplaceGaussianConvolutionTail.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceMixturePopulationGibbs`, `LaplaceGaussianConvolutionTail`, `GlmOracle.NpmlePopulationUnique`, and `GlmOracle.NpmleGaussConv`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. Under the law of a probability weight on a nonempty positive-rate grid, `popLogLik_le_of_wellSpecified` is the Gibbs bound and `l1On_eq_zero_of_popLogLik_eq` says equal population log-likelihoods force `l1` distance `0`. `tendsto_measureReal_exists_farSampleMax_of_wellSpecified` therefore discharges the uniqueness hypothesis of the finite-net sample theorem. The conclusion is still an outer measure, not a measurable argmax. For a marginal that is not that mixture, uniqueness remains a hypothesis. `tendsto_scaled_gaussMixture_above` sends a nonnegative convolved mixture to `+?` above its slowest rate. The argument does not integrate `exp((?_max??_min)|x|)` and does not use `(H?L)²/(4n)<1`. The goal remains open: the next obligation on this path is a measurable sample-NPMLE selector.

Updated 2026-12-09 (Path NpmleSampleConsistency: `LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `SimplexL1Net.lean`, `LaplaceMixtureUniformLLN.lean`, and `LaplaceGaussianConvolutionTail.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.SimplexL1Net`, `LaplaceMixtureUniformLLN`, and `LaplaceGaussianConvolutionTail`, and for `GlmOracle.NpmleSampleConsistency` and `GlmOracle.NpmleGaussConv`. Axiom audits EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. `exists_simplexNet_l1` is a finite `?¹` net of the probability simplex with mesh `2 (card ? 1) / N`. `ae_tendsto_empiricalLog` and `ae_tendsto_empiricalTrunc` are the strong laws for the empirical log-likelihood and for the truncated envelope of order `?_max |y|`. `tendsto_measureReal_exists_farSampleMax` says that if the population log-likelihood has a unique maximizer, the outer measure of samples that admit a maximizer at `?¹` distance at least `?` tends to `0`. Uniqueness is a hypothesis, not a theorem. The argument does not integrate `exp((?_max??_min)|x|)` and does not use `(H?L)²/(4n)<1`. `tendsto_scaled_conv_above` sends the Gaussian convolution to `+?` above a single component rate. The mixture form of that divergence is not formalized. The goal remains open: the next obligation is to discharge uniqueness of the population maximizer under a well-specified finite Laplace mixture.

Updated 2026-12-09 (Path NpmleGaussConv: `LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LaplaceGaussianConvolution.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussianConvolution` and `LaplaceMixtureEquicontinuity`. Axiom audits of both modules EXIT=0; every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. `empiricalLogAvg_abs_sub_le` is the slab Lipschitz / envelope oscillation bound and does not integrate `exp((?_max??_min)|x|)`. `finiteLaplaceGauss_weight_unique_support` identifies a finite positive-rate mixer from its convolution with `N(0,v)`, `v ? 0`, and `tendsto_scaled_conv_below` / `tendsto_scaled_conv_at` are the tail limits below and at a component rate. Sample NPMLE convergence in probability is not proved: the missing step is a finite-net strong law for the log-likelihood and for `logEnvelope`, plus the argmax transfer. `(H?L)²/(4n)<1` is not used. Goal remains open.

Updated 2026-12-09 (Path NpmleFiniteMixture: `LEAN_NUM_THREADS=1 lake env lean` EXIT=0 on `LaplaceMixtureIdentifiability.lean` and `NpmleFiniteMixture.lean`; both `:olean` builds EXIT=0; both axiom audits EXIT=0, axioms `{propext, Classical.choice, Quot.sound}`. `arbitraryFiniteLaplaceMixer_identified` says two finitely supported positive-rate Laplace mixers with the same marginal density agree at every rate. `slowest_rate_mass_from_tail` recovers the slowest atom from the exponential tail, with vanishing below that rate and divergence above it for nonnegative weights. This does not use `(H-L)^2/(4n)<1`. Sample NPMLE convergence in probability remains open. The component-density Lipschitz ratio `exp((lam_max-lam_min)|x|)` is not a usable uniform-LLN majorant once `lam_max >= 2 lam_min`. The orthogonal pilot is a Gaussian convolution of this marginal and is not the kernel identified here. Prior Path KL/refined majorant/FinMax/CF: LeanWiki `362a900` — `g=KL`+refined majorant+intrinsic bridge+`‖·‖₂≤√s max`+hierarchical null CF algebra verified/audited. Joint `Fin s` CLT packaging and authentic `J_n(η,H)` rates remain open. Prior Path LearnOracleAdaptiveLimit: `LEAN_NUM_THREADS=1 lake env lean` EXIT=0; `lake --old build GlmOracle.LearnOracleAdaptiveLimit:olean` EXIT=0; `AxiomAuditLearnOracleAdaptiveLimit` EXIT=0, 9 decls, axioms ? {propext, Classical.choice, Quot.sound}. `learnHyperActiveCertificate` and `emAdaptiveIter` are Borel along the orbit. For every active coordinate and every iteration schedule, `?n (?^{(m)}_j ? ??_j) ?_d gaussianReal 0 1` (`tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`). The argument does not use `(H?L)²/(4n)<1`. Prior same-day Path LearnOracleAdaptive: `LEAN_NUM_THREADS=1 lake env lean` EXIT=0; `lake --old build GlmOracle.LearnOracleAdaptive:olean` EXIT=0; `AxiomAuditLearnOracleAdaptive` EXIT=0, 28 decls, axioms ⊆ {propext, Classical.choice, Quot.sound}. Rebuilding `(L,H,q)` from the current coefficient vector preserves support, the active envelope, the coefficient gaps, and the inactive rate. The rebuilt ratio `(H−L)²/(4n)` still exceeds `1` for large `p`. Prior same-day Path LearnOracleSupport distributional limit: `LEAN_NUM_THREADS=1 lake env lean` EXIT=0; `lake --old build GlmOracle.LearnOracleSupport:olean` EXIT=0; `AxiomAuditLearnOracleSupport` EXIT=0, 87 decls, axioms ⊆ {propext, Classical.choice, Quot.sound}). Frozen active-`B̂` iterates from `Z`, in the regime where `φ/√n →ₚ 0` is already verified, satisfy `√n |β^{(k)}−Z| = φ(|β^{(k−1)}|)/√n` and `|√n(β^{(k)}−β⁰)−√n ω|` equal to that quantity. Magnitudes initialized at `|Z|` are antitone and at least `2t`, so the orbit converges to a fixed point of the frozen step without `(H−L)²/(4n)<1`. The same nonvanishing-`βmin` and `log p = o(√n)` regime sends both gaps to `0` in probability, uniformly in the iteration and the active coordinate. `√n ω_j` is exactly `N(0,1)`. The active-`B̂` certificate is Borel: `putativeActiveSupport` is a finite filter, and on each piece the active minimum is a minimum of absolute coordinates (`measurable_estimatedActivePilotMin`). For every active coordinate and every iteration schedule `m`, `√n (β^{(m)}_j − β⁰_j)` converges in distribution to `gaussianReal 0 1` (`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`; a fixed iteration is `…_fixedIter_…`). The bridge is Slutsky on the laws on `ℝ`: `sqrt_coord_tendstoInDistribution_stdNormal` and the complement `tendsto_measureReal_active_emIter_sqrt_gap_ge_of_betaMin_floor`. It does not use independence of the shrinkage and `ω_j`. Uniqueness of the fixed point is not claimed, and no random fixed point is defined off the pilot-error event. Inactive rate verified for the same frozen active-`B̂` certificate: with nonempty support and `βmin ≥ b0 > 0`, every inactive iterate satisfies `φ(|β^{(m)}_j|)/√(n log(max(p,2))) →_p ∞` (`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`; for `p ≥ 2` the denominator is `√(n log p)`). The lower bound is the signal-inflated target `κ n (βmin − t)`, not the universal slab `κ n t`. The null model, where the floor collapses to `t`, stays `Θ(1)`. Adaptive re-estimation of `(L,H,q)` from each coefficient vector is verified for support, the active rate, the coefficient gaps, and the inactive rate (`LearnOracleAdaptive`). The rebuilt ratio `(H−L)²/(4n)` still exceeds `1` for large `p`. The adaptive certificate and orbit are Borel, and the coordinate CLT is verified. Uniqueness of the fixed point and full NPMLE remain open. Prior same-day fact: universal `learnHyper` does not force `φ/√n → 0`; `βmin ≥ 4t` alone does not either.

## Joint EM beyond orthogonality (issue #9; 2026-12-11)

Analytic source: `research/joint-em-nonorthogonal-proof.md`. Simulation: `experiments/sim_gamma_exp_em_design.py` and `experiments/results_gamma_exp_em_design.json`.

Lean status:
- P0 is in LeanWiki PR #10 (issue #8; 23 declarations; local audit standard; remote CI passed). Squash-merged into LeanWiki main as `a40ec39`.
- P1 is in LeanWiki PR #11 (issue #9; 10 declarations; local audit standard; remote CI passed, run 48875874913). Squash-merged into LeanWiki main as `d28e597`.
- glm-oracle pins LeanWiki main `d28e597ac27dd8d5f84ec35e065d3b6ccb89f94c` (both modules); LeanWiki main CI passed on it (run 48893725066).

| Result | Status |
| --- | --- |
| Monotonicity for any log-likelihood (GLMs, generalized EM) | [F] `jointObjGen_le_of_surrogate` |
| Weighted-LASSO KKT gap and uniqueness under injectivity on the support (`p > n` allowed) | [F] `wlObj_gap`, `eq_of_wlKKT_strict` |
| Invariance of the oracle region under a restricted eigenvalue only, with no irrepresentable condition | [F] `designEMStep_region` |
| Entry from the null start under strict sign-irrepresentability; `H^1 = p/c` | [F] `designEMStep_nullStart` |
| `P(every exact trajectory is oracle for all m ≥ 1, at distance O(1/n) from the restricted LS oracle for all m ≥ 2) → 1` when `√(n log p) ≪ p ≪ n` | [F] `tendsto_prob_designEMOracleEvent` |
| Law transfer to the EM for deterministic `M_k ≥ 2` | [F] `tendsto_law_designEM_of_oracle` (oracle law `hlaw` is a hypothesis) |
| Oracle law `N(0, G⁻¹)`; random indices; measurable selection | [A] |
| Relaxed entry under a restricted eigenvalue only | obstruction identified [A]: flat zone `c/p` ≪ first-step error `p/n` |
| Free `c` or free `a`: joint MAP has no maximizer; `Gamma(α<p)` hyperprior on `c` does not fix it; hyperprior on `a` bounds it | [F] `GammaExpHyper.*` |
| `c` not consistently estimable from data (single latent `H`, TV ≤ 1/4) | [A] |

Smallest next steps:
1. Formalize `hlaw`: the Gaussian law of `√n(X_SᵀX_S)⁻¹X_Sᵀε` and its limit.
2. Relaxed entry: bound the first-step false positives by `O(c/p)`, or find a counterexample.
3. GLM analogue of the invariance theorem under restricted strong concavity.

## Goal objective — evidence audit (do not mark complete)

Statuses: **verified** = Lean statement + prior lake/olean success + axiom audit (propext/Classical.choice/Quot.sound only) or executed numerical artifact; **partial** = substantial formal/numerical progress with named gaps; **written-unverified** = Lean source written, compile/axiom-audit blocked; **open** = missing or uninhabited.

| Requirement | Status | File / theorem evidence |
| --- | --- | --- |
| P0 vacuous learning / oracle semantics | **verified** (interfaces) | `GlmOracle/OracleLearning.lean`: `ConcreteLearningRule` is a genuine `Tendsto … (𝓝 1)` Prop (not `True`); constructive map excluded (`ConcreteLearning.lean`); FAILED_ATTEMPTS records vacated `:= True`. Learning *does not* close full oracle. |
| Orthogonal & Bregman deletion identities | **verified** | LeanWiki `BregmanDeletion.weightedAbs_deletion_eq_bregman`, `orthogonal_deletion_cost`; glm `MonotoneThresholdEM.orthogonal_em_deletion_cost`; num. `experiments/results_monotone_threshold_em.json` (max abs err ∼1e-13 / 1e-15). |
| Monotone thresholded GEM / greedy max-card / SI / summability / asym. exactness | **verified** (alg. cores) | LeanWiki `MonotoneThresholding.gem_nondecreasing_of_accepted`, `eta_sum_G_le_telescope`, `summableImprovement_of_telescope`; `GreedyCardinality.MaxCardinalityGreedyGoal_holds`; `ApproximateArgmin.isWeightedAbsMin_of_tendsto_approx`. Stat. GEM↔oracle coupling still **open**. |
| Fixed-point equivalence & bounded-weight impossibility | **partial** | **Verified:** `EmFixedPoint.em_limit_is_weighted_abs_min`; `EmCouple.emCoupleTwoPoint_lipschitz`; A-window majorant contraction (`adaptiveNearGapAWindowMajorant` / cone MapsTo / unique-FP-on-cone *assuming* FP); `BoundedWeightImpossibility.*`, `InactiveGaussianLawGoal_holds`, `BoundedWeightGaussianTailGoal_holds`. **Verified (2026-12-09 Path EmCouple; `lake env lean` + axioms):** frozen `emCoupleTwoPoint_abs_eq_emCoord`, `emCoordLip_lt_one_of_emCoupleLip_lt_one`, `existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone`, `truncatedConeFixedPointExistenceObligation_holds`. **Verified (2026-12-09 Path EmCoupleLearned; `lake env lean` + olean + axioms):** adaptive `TruncatedConeCarrier` / `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone` / `_of_pilotMax_bound` / `adaptiveTruncatedConeFixedPointExistenceObligation_holds` (axioms ⊆ {propext, Classical.choice, Quot.sound}; `AxiomAuditEmCoupleLearned`). Remaining: window-free joint `(β,θ)`. |
| Local tilted-variance contraction | **verified** (cert.) | `EmLocalStability.hasDerivAt_activeMagnitudeUpdate_twoPoint`; `LocalContractionCertificate` / `localContraction_of_popoviciu_gap`. Learned-hyperparameter coupling **open**. |
| Endogenous beta-min Thms I–IX | **partial** | **I** `EmFixedPoint` / `EmArgminClosed.isWeightedAbsMin_of_tendsto`; **II** `WeightedLassoStability.orthogonalMap_lipschitz`; plug-in **III-core** `quadratic_plugin_bound`; **IV** `support_stable_of_margin`; **V** score/weight pert. + `ScoreGap`; **VI** `BetaMin.no_false_neg_of_beta_min`; **VII** `OracleTransfer.support_eq_of_mem_admissible` + Prob/Measure/Op; **VIII** `EmSupportIdentification.finite_support_id_of_geometric` (cond.); endogenous sep. `EndogenousBetaMin.*` / iid under βmin. **IX (issue #41; LeanWiki issue #53, PR #56 unmerged; push CI green at `4ace6fd`, run 50873824932, standard axioms only):** budget window `EndogenousBudgetWindow.exactSupportSeparation_endogenous_of_window` / `not_exactSupportSeparation_endogenous_of_budget` / `eventually_endogenousThreshold_lt`; pilot budget `PilotBudgetWindow.improvementBudget_pilot_ge` / `inactiveCost_le_improvementBudget_pilot` / `pilot_overdeletion`. Negative: the greedy endogenous rule from the pilot over-deletes once `n β_min² ≲ p √(log p)` (analytic, `endogenous-budget-window-proof.md` §4). It over-deletes w.p. → 1 at the weaker rate `n β_min² ≤ c₀(p − s)/2` (formal: `PilotOverdeletionGaussian.tendsto_prob_not_pilotSeparates_iid`, at `b1a13a0`). Package incomplete for full learned-EM oracle. |
| GaussianMax `nT²/(2log p)→ₚ1` | **verified** | LeanWiki `Probability/GaussianMax.lean`: `extremeValueInProbability_inactiveMax`, `GaussianMaxExtremeValueGoal_holds` (canonical iid product). |
| Inverse-prior learning without prescribing a prior | **partial** | Feasibility: `PriorFeasibility.admissible_nonempty(_normalized)`. Near-gap NPMLE + Lindsay/Carathéodory: `concreteLearningRule_nonparametricMLE_nearGap`, `lindsay_aligned_with_momentImage_caratheodory_R2`. **Verified (olean + axioms, 2026-12-09 Path EB):** near-gap + learnHyper→trueUniversal MeetsScales/weight-bounds; **active-`B̂` bridge:** `learnHyperActiveCertificate_*` + joint weight-bounds/active-envelope under βmin (`AxiomAuditEmpiricalBayesLearning`). **Verified (olean + axioms, 2026-12-09 Path LearnOracleSupport):** Lip-free null soft-threshold bridge — `MeetsScales`∧pilotMax ⇒ `trueSupportEventRand` / `supportEqEvent` vs univ ref; in-prob null theorems (`AxiomAuditLearnOracleSupport`; std axioms). **Verified (same day, nonempty):** `βmin ≥ 3t` + noise pilot-error + true-universal weight bounds ⇒ one-shot `trueSupportEventRand` (`orthogonalMap_support_iff_of_weightBounds_of_pilotError_betaMin`, `trueSupport_betaMin_of_meetsScales_of_pilotError`, `trueSupport_betaMin_of_learnHyper(_Active)_of_pilotError`, in-prob `tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_iid`). The `EmWeightBetaMin` margin `(κ+1)t < βmin` at `κ ≥ 2` implies `βmin ≥ 3t` (`betaMin_ge_three_scale_of_kappaMargin`). Margin stability `trueSupport_betaMin_stable_of_margin` and two-step re-evaluation at `βmin ≥ 4t` (`emTwoStep_support_iff_…`, `trueSupport_betaMin_emTwoStep_of_learnHyper_of_pilotError`). **Verified (same day, all iterates):** under `βmin ≥ 4t`, initialization `β⁽⁰⁾ = Z`, and frozen `(L,H,q)`, `{|β| ≥ 2t}` is forward-invariant on active coordinates (`emCoefStep_abs_ge_two_scale`, `emCoefIter_abs_ge_two_scale`). Every iterate weight lies in the decision slab `orthogonalMap_support_iff_of_decisionSlab`, so `emIterate_support_iff_of_weightBounds_of_pilotError_betaMin` and `trueSupport_betaMin_emAllIter_of_learnHyper(_Active)_of_pilotError` recover support at every finite step. In probability, uniformly in the iteration index: `tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_emAllIter_iid`. `(κ+1)t < βmin` at `κ ≥ 3` implies `βmin ≥ 4t` (`betaMin_ge_four_scale_of_kappaMargin`); `κ ≥ 2` does not. Active weights stay inside the selection-margin ball of `φ(|Z|)` (`weight_mem_selectionMargin_of_active_scale`, `emIterate_active_mem_selectionMargin`). Inactive re-evaluation at `0` need not (`inactive_zero_weight_not_mem_selectionMargin_ball`). **Verified (same day, active `φ/√n`):** `slab_div_sqrt_eq` identifies `(n t)/√n` with `√(2(1+δ) log(max(p,2)))`. Universal `learnHyper` uses `L = B/2` (`learnHyper_L_eq_half_slab`), so `φ(u)/√n` is at least half that constant at every magnitude (`learnHyper_weight_div_sqrt_ge`) and no EM iterate tends to `0` (`not_tendsto_learnHyper_emIter_weight_div_sqrt_zero`). Active-`B̂` uses `L = B̂/2` (`learnHyperActiveCertificate_L_eq_half_target`). On the pilot-error event with `βmin ≥ 4t`, every active iterate satisfies `B̂/(2√n) ≤ φ/√n ≤ B̂/√n` (`emIterate_active_weight_div_sqrt_sandwich`) and `φ/√n ≤` one third of the slab ratio, strictly below the slab (`emIterate_active_weight_div_sqrt_le_third_slab`). The boundary `β ≡ 4t`, `ω = 0`, `p = 2` stays at least `√(2(1+δ) log 2)/8` (`not_tendsto_four_scale_activeBhat_emIter_weight_div_sqrt_zero`). A floor `3t ≤ b` and `b + t ≤ βmin` gives `φ/√n ≤ 2(1+δ) log(max(p,2))/(b √n)` (`emIterate_active_weight_div_sqrt_le_envelope`). When that envelope tends to `0`, the active-`B̂` ratio tends to `0` in probability, uniformly in the iteration index and the active coordinate (`tendsto_prob_active_emIter_weight_div_sqrt_zero_iid`). The special case `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, `log(max(p,2))/√n → 0`, `δ > 0` is `tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`. **Verified (same day, active coefficients):** `emCoefIter_sqrt_sub_pilot` is `√n |β^{(k)}−Z| = φ(|β^{(k−1)}|)/√n`, and `emCoefIter_sqrt_noise_gap` equates `|√n(β^{(k)}−β⁰)−√n ω|` with that distance. `emCoefIter_tendsto_fixedPoint` converges the orbit from `Z` to a fixed point by monotonicity of the magnitudes, without `(H−L)²/(4n)<1`. The limit stays inside the same `√n` envelope (`emIterate_active_tendsto_fixedPoint_sqrt_le_envelope`). Under the βmin floor, `tendsto_prob_active_emIter_sqrt_sub_pilot_zero_of_betaMin_floor` and `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor` send both gaps to `0` in probability, uniformly in the iteration and the active coordinate. `sqrt_coord_hasLaw_stdNormal` is the exact `N(0,1)` law of `√n ω_j`. **Verified (same day, distributional limit):** `measurable_estimatedActivePilotMin`. `sqrt_coord_tendstoInDistribution_stdNormal` and `tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor` (any schedule `m`; fixed `m` is `tendstoInDistribution_active_emIter_sqrt_error_stdNormal_fixedIter_of_betaMin_floor`) give `√n (β^{(m)}_j − β⁰_j) →_d gaussianReal 0 1` under the βmin floor. `tendsto_measureReal_active_emIter_sqrt_gap_ge_of_betaMin_floor` is the measurable complement of the `o_p(1)` gap. **Learning→oracle gap (precise remaining):** uniqueness of the monotone fixed point is not claimed; no random fixed point is defined off the pilot-error event; full NPMLE. Adaptive re-estimation is verified in `LearnOracleAdaptive` for support, rates, coefficient gaps, and the inactive divergence, and the rebuilt `(H−L)²/(4n)` still exceeds `1` for large `p`. Frozen inactive rate verified (`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`) under the βmin floor: `min_{j∉S} φ/√(n log p) →_p ∞`. The null model is not this regime. Hyperparameters stay frozen at the initial pilot in that module. Adaptive rebuild from the current coefficient vector is verified separately in `LearnOracleAdaptive`. Winkler extremes **open** (PDF blocked). |
| Monotone-threshold EM numerical validation | **verified** (re-executed 2026-12-09) | `experiments/sim_monotone_threshold_em.py` → `results_monotone_threshold_em.json` (bit-identical to prior seed `20261208`; max abs err ∼1e-13 / 1e-15); manuscript §Numerical unchanged. Does **not** establish asymptotic oracle. **2026-12-21:** `experiments/sim_pilot_budget_window.py` → `results_pilot_budget_window.json` (seed `20261221`). The pilot budget lands above the window from `p ≈ 75–100` at `n = 2000`, `β_min = 0.5` (universal weights), and from `p = 20` at `n = 200`. There were 0 violations of the deterministic lower bound. |
| Docs / manuscript updates | **partial** | `FRONTIER` / `CONJECTURES` / `inverse-prior-status.tex` aligned to: verified near-gap trueUniversal; Lindsay/Carathéodory; compiled A-window majorant; **verified frozen + adaptive EmCouple cone ∃!**; full NPMLE/oracle open; Winkler PDF blocked. **PDF rebuild 2026-12-09:** `inverse-prior-status-build.pdf` (8 pages) from current `.tex`; canonical `inverse-prior-status.pdf` rewrite blocked (file lock). |
| Evidence standard (lake + axioms; no True/sorry/unjust. axioms) | **partial** | Historical `#print axioms` on transfer/stability/EmCouple Lip (`AxiomAudit*.lean`). **Path EmCouple (2026-12-09):** frozen cone-∃ audited. **Path EmCoupleLearned (2026-12-09):** `LEAN_NUM_THREADS=1 lake env lean GlmOracle/EmCoupleLearned.lean` EXIT=0; `lake build …:olean`; four adaptive cone-∃ decls audited via `AxiomAuditEmCoupleLearned.lean` (std axioms only). Grep: no `sorry`/`admit` in GlmOracle Lean. |
| Preserve beyond lean-wiki `7b31a61` / glm-oracle `b7255ff` | **verified** | Ancestors of current HEADs: lean-wiki `d6d337a`, glm-oracle `e21c41a` (+ verified EmCouple + EmCoupleLearned adaptive cone-∃). |

**Overall goal:** **not complete.** Primary blockers: learning→oracle gap (full NPMLE and uniqueness of the fixed point; the adaptive coordinate CLT is verified; adaptive re-estimation of `(L,H,q)` preserves support, rates, and CLT precursors and is verified; the frozen active-`B̂` coordinate CLT and the inactive rate are verified), Winkler PDF, RQ8 half-plane Lebesgue, window-free joint `(β,θ)`, host RAM for heavier modules.

## Inverse prior design (primary track)

| Result | Status | Location |
| --- | --- | --- |
| `w ≥ A ↔ m₂ − A m₁ ≥ 0` | **proved** | `Weight.weight_ge_iff_moment` |
| Two-point odds thresholds | **proved** | `twoPoint_odds_lower/upper` |
| Two-point weight antitone | **proved** | `twoPointWeight_anti` |
| Admissible class nonempty | **proved** | `PriorFeasibility.admissible_nonempty` |
| Feasibility ⇒ normalized 2-pt prior | **proved** | `certificate_induces_normalized_prior` / `admissible_nonempty_normalized` (not asymptotic oracle learning) |
| Moment-set convexity | **proved** | `GeneralizedMomentSets.twoScaleMomentFeasible_convex` |
| `Aₙ→∞ ⇒ Hₙ→∞` (two-point) | **proved** | `PriorAsymptotics.tendsto_highRate_of_tendsto_inactiveTarget` |
| Finite mixer `w ≤ max rate` | **proved** | `FiniteMixer.finiteWeight_le_max` |
| Two-point `w' = −Var` | **proved** | `FiniteMixer.hasDerivAt_twoPointWeight` |
| EM `[T/2,T]` invariant (conditional) | **proved** | `EmInvariant.invariant_half_interval` |
| Winkler extreme support bound | **moment-image Carathéodory ≤3 proved** (Mathlib); full extreme-point theorem for measures open | PDF pending; `exists_finset_card_le_three_of_mem_convexHull_R2`; `winklerPackage_two_constraints_le_three`; glm-oracle `lindsay_aligned_with_momentImage_caratheodory_R2` |
| Data-driven `T` hitting `𝒜ₙ` w.p.→1 | **partial** — EB + near-gap NPMLE inhabited; Lindsay/Carathéodory packaging closed; **verified (olean+axioms, 2026-12-09):** near-gap + learnHyper→trueUniversal MeetsScales + weight-bounds; active-`B̂` certificate + joint weight-bounds/active-envelope under βmin; **null and nonempty (`βmin ≥ 3t`) soft-threshold support recovery in prob** from certificate weight bounds (`LearnOracleSupport`). **All frozen-hyperparameter EM iterates** recover nonempty support under `βmin ≥ 4t` (in prob, uniform in the iteration index). **Active `φ/√n →ₚ 0` verified** for frozen active-`B̂` iterates when `βmin` is bounded below by a positive constant and `log p = o(√n)` with `p → ∞` (`tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`). Universal `B = n t` and the margin `βmin ≥ 4t` alone do not force that limit. **Active-coefficient gap verified** in the same regime: `√n |β^{(k)}−Z| →ₚ 0` and `|√n(β^{(k)}−β⁰)−√n ω| →ₚ 0`, and the orbit converges pathwise to a frozen-step fixed point without a global contraction (`emCoefIter_tendsto_fixedPoint`). Inactive rate verified under the βmin floor (`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`). **Remaining learning→oracle gap:** full NPMLE still open. Adaptive re-estimation of `(L,H,q)` is verified (`LearnOracleAdaptive`) and does not force `(H−L)²/(4n)` below `1`. The null model does not send the inactive ratio to infinity | `ebConsistencyObligation_holds` / `_holds_nearGap`; `learnNearGapCertificate_meets_*`; `tendsto_prob_learnNearGapCertificate_*`; `learnHyperCertificate_*`; `learnHyperActiveCertificate_*`; `tendsto_prob_learnHyperActive_weight_bounds_and_activeEnvelope_iid`; `tendsto_prob_trueSupport_learnNearGapCertificate_null_iid`; `tendsto_prob_trueSupport_learnHyperCertificate_null_iid`; `tendsto_prob_supportEq_learnNearGapCertificate_univRef_null_iid`; `concreteLearningRule_nonparametricMLE_nearGap`; `lindsay_aligned_with_momentImage_caratheodory_R2` |

## Endogenous regularization / stability

| Result | Status | Location |
| --- | --- | --- |
| Thm I: EM limit is weighted-abs min | **proved** | `EmArgminClosed.isWeightedAbsMin_of_tendsto` / `EmFixedPoint` |
| Soft-threshold Lipschitz in threshold | **proved** | `WeightedLassoStability.softThreshold_lipschitz_threshold` |
| Thm II (orthogonal): `‖B(λ)−B(μ)‖ ≤ ‖λ−μ‖/n` | **proved** | `orthogonalMap_lipschitz` |
| Deterministic plug-in scaling | **proved** | `quadratic_plugin_bound` |
| Thm IV: support stable under selection margin | **proved** | `support_stable_of_margin` |
| Thm VI: beta-min no false neg (orthogonal) | **proved** | `BetaMin.no_false_neg_of_beta_min` |
| Thm VIII: finite support id under geometric weights | **proved** (conditional on contraction) | `EmSupportIdentification.finite_support_id_of_geometric` |
| Thm V: inactive under score+weight pert. | **proved** (alg.) | `inactive_feasibility_stable_of_score_and_weight_pert` |
| Thm V: cross-Gram score gap (linear) | **proved** | `ScoreGap.abs_linearScore_gap_le_of_crossBlock` + inactive plug-in |
| Thm VII: admissible weight region (det. core) | **proved** | `OracleTransfer.support_eq_of_mem_admissible` |
| Thm VII: eventual membership under Tendsto | **proved** | `OracleTransferProb.eventually_mem_admissible_of_tendsto` |
| Thm VII: probabilistic region⇒reference support (fixed dimension, deterministic pilot) | **proved** | `OracleTransferMeasure.tendsto_prob_supportEq_of_tendsto_prob_admissible` |
| Prior sensitivity `w` Lipschitz via `Var≤(H-L)²/4` | **proved** | `PriorSensitivity.twoPointWeight_lipschitz` (two-point); `FiniteWeightDeriv.finiteWeight_lipschitz` (finite); fixed-`L` hypers decomposition `twoPointWeight_abs_sub_le`; `|Δρ|`/`|Δw|` in `(H,q)` **proved**; near-gap `|Δq|` local in `A` **proved**; pilotMax→`learnNearGapHyper.q` Lip **proved** (`learnNearGapHyper_q_abs_sub_le_of_A_bound` / `_of_pilotMax` / `_lipschitz_of_pilotMax_lip`) |
| Thm VII: o_p weight error ⇒ support in prob | **proved** | `OracleTransferOp.tendsto_prob_supportEq_of_tendsto_prob_uniformError` |
| EM coord. map Lipschitz / contraction | **proved** (fixed Z); active pilot orbit also converges without the Lip | `EmContractivity.emCoordTwoPoint_lipschitz` / `tendsto_emCoord_iterate` (Banach, requires `(H−L)²/(4n) < 1`). Frozen active iterates from the pilot converge by antitonicity (`LearnOracleSupport.emCoefIter_tendsto_fixedPoint`); oracle-scale `H` still makes the global Lipschitz constant fail |
| ECM-style coupled `(β,t)` contraction | **proved** (core / A-window / frozen-θ + adaptive cone ∃!) | Core: `EmCouple.emCoupleTwoPoint_lipschitz`; frozen-θ / adaptive on `pilotMax≤t`; pilot→`H`/`gap`/`q` Lip; A-window pair + ∀-pairs contraction; geometric `prodAbs` iterate decay; explicit `adaptiveNearGapAWindowMajorant` + `_forall_of_majorant`. Cone MapsTo + majorant contraction + uniqueness/decay. **Verified (2026-12-09; `lake env lean` + axioms):** frozen `existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone` / `truncatedConeFixedPointExistenceObligation_holds`. **Verified (2026-12-09 Path EmCoupleLearned):** adaptive `TruncatedConeCarrier` → `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone` / `_of_pilotMax_bound` / `adaptiveTruncatedConeFixedPointExistenceObligation_holds` (std axioms). Remaining: window-free Lip |
| Fixed-Z EM iterates → support ID | **proved** | `EmIterateSupport.eventually_support_eq_of_emCoord_contraction` |
| Prior gap restriction `|H−L|<2√(Δ/ε)` | **proved** (sufficient certificate; **not** necessary) | `PriorSensitivity.rate_gap_lt_of_stability_budget` |
| Finite-mixer Popoviciu / Var identity | **proved** | `popoviciu_var_le_quarter_gap`; `finiteSizeBiasedVar_eq_prob_form` / `_nonneg` / `_le_quarter_gap'` |
| Concrete scales → two-point certificate | **proved** | `ConcreteLearning.mkCertificate` / `learnedWeight_meets_*` (feasibility map, **not** EB) |
| Stricter estimated scales ⇒ true targets | **proved** | `learnedWeight_meets_true_of_stricter_scales` (reduces learning to scale estimation) |
| Data-driven scale interface (EM/ECME) | **inactive + active-pilot halves**; signal-dependent B̂ **proved** | `P(pilotMax≤t)→1`, `P(n·pilotMax≤Â)→1`, `P(t<activePilotMin)→1` under βmin; `estimatedActiveTarget` / `scalesFromPilotsActive`; `learnedWeight_meets_true_of_scalesFromPilotsActive`; one-step learned `(L,H,q)` GEM couple closed |
| EM weight concentration in region | **in-prob null/βmin/misspec/pilot-inflated/two-point/scale-learned/tilted-odds/near-gap inhabited**; large-H cert open | `…_tiltedOdds_iid` (vacuous on oracle scales); `admissible_of_pilotError_nearGap`; `qLo_le_qHi_nearGap` / `mkNearGapCertificate`; `…_nearGap_iid` / `…_mkNearGap_iid` |
| GEM deletion budget under separation | **proved** (det. + in-prob + spike + pilot→0 + soft-threshold under separation, in-prob + frozen multi-iterate + monotone weight-refresh + EmWeight couple + learned hypers) | `…_softThreshold`; `…_weightRefresh`; `EmWeightGemCouple.…_softThreshold_couple`; `EmWeightLearnedGemCouple.…_learnHyper/…_learnNearGap_…`; multi-step `(β,θ)` still open |
| Bridge: β-convergence ⇒ weight hypothesis | **proved** | `EmWeightBridge.emWeightConcentrationHypothesis_of_coef_tendsto` |
| Lipschitz pilot→weight error transfer | **proved** | `uniformWeightError_le/lt_of_uniformPilotError*` (Popoviciu Lip) |
| Data-driven learning interface | **defined**; ECME estimated-scale rule **inhabited** | `DataDrivenLearning.concreteLearningRule_emECME` / `learningConsistencyObligation_holds` |
| Universal true-scale transfer (inactive κ₀≤κ) | **proved** (pathwise) | `learnedWeight_meets_trueUniversal`; active-pilot envelope `tendsto_prob_activePilotMin_gt_universal_iid`; `estimatedActiveTarget_lt_universal` / in-prob under separation; active-scale true transfer `learnedWeight_meets_true_of_scalesFromPilotsActive` |
| Bregman deletion identity | **proved** | LeanWiki `BregmanDeletion.weightedAbs_deletion_eq_bregman` |
| Orthogonal deletion cost `nΣ uⱼ²/2` | **proved** | `orthogonal_deletion_cost` / `MonotoneThresholdEM.orthogonal_em_deletion_cost` |
| GEM acceptance ⇒ F nondecreasing | **proved** | `MonotoneThresholding.gem_nondecreasing_of_accepted` |
| Sufficient-improvement telescoping | **proved** | `MonotoneThresholding.eta_sum_G_le_telescope` |
| Greedy max-cardinality exchange | **proved** | `GreedyCardinality.MaxCardinalityGreedyGoal_holds` |
| Sufficient-improvement `G_k→0` | **proved** | `MonotoneThresholding.summableImprovement_of_telescope` |
| Approximate M-step closedness | **proved** | `ApproximateArgmin.isWeightedAbsMin_of_tendsto_approx` |
| Endogenous separation ⇒ support | **proved** (det.) | `EndogenousBetaMin.hardThreshold_support_eq_of_separation` |
| Bonferroni `P(A)→1∧P(B)→1⇒P(A∩B)→1` | **proved** | `tendsto_prob_inter_of_tendsto_one_measurable` / `endogenousSeparation_of_inactive_active_events` |
| Active margin from βmin + uniform pilot error | **proved** (det.) | `active_margin_of_betaMin_estimation` / `exactSupportSeparation_of_betaMin_and_inactiveMax` |
| Active margin in prob from estimation event | **proved** (conditional) | `tendsto_prob_active_margin_of_estimation` under pathwise βmin margin |
| Universal inactive threshold under EV | **proved** | LeanWiki `tendsto_prob_T_le_universal_threshold` |
| Probabilistic endogenous separation (indexed) | **proved under βmin margin** | iid centered Gaussians: `tendsto_prob_centered_pilot_error_iid` + `endogenousSeparationGoalIndexed_iid_of_betaMin_margin` |
| Bounded-weight inactive pilot bound | **proved** | `BoundedWeightImpossibility.exact_support_requires_inactive_pilots_le` |
| Bounded-weight Gaussian tail / law | **proved** | `InactiveGaussianLawGoal_holds` / `BoundedWeightGaussianTailGoal_holds` under `HasLaw`+`iIndepFun`; pathwise subset, product factorization, abs-le↔`inactivePilotFactor` scaling |
| GaussianMax `→ₚ1` interface | **proved** | `extremeValueInProbability_inactiveMax`, `GaussianMaxExtremeValueGoal_holds` on canonical iid product |
| Gaussian Chernoff tails | **proved** | `gaussianReal_ge_le_exp`, `gaussianReal_abs_ge_le_two_exp`, `gaussianReal_abs_ge_le_two_exp_of_inv_n` |
| Inactive max union / upper envelope | **proved** | `inactive_max_tail_le_chernoff_union`, `inactive_max_tail_le_two_p_exp`, `tendsto_two_p_exp_of_scale` |
| Gaussian density lower bound | **proved** | `gaussianReal_Icc_ge_mul_pdf`, `gaussianReal_ge_ge_mul_pdf`; lower-scale `p_exp_ge_pow_of_lower_scale` |
| Lower EV product / `1−x≤e^{−x}` →ₚ packaging | **proved** | ratio halves combined via monotone ε₀∈(0,1); iid `Measure.pi` inhabitation audited |
| Local active-branch `F_Z'=Var/n` | **proved** | `EmLocalStability.hasDerivAt_activeMagnitudeUpdate_twoPoint` |
| Local contraction `Var<n` | **proved** (cert.) | `LocalContractionCertificate`; Popoviciu gap sufficient via `localContraction_of_popoviciu_gap` |

**Distinction enforced:** algorithmic EM convergence ≠ statistical weight concentration ≠ independence of weights and scores.
Soft-threshold support equality with a reference ≠ oracle recovery of `Sₙ` unless the reference recovers `Sₙ`.
The finite rate-gap Lipschitz bound is a sufficient global certificate, not a necessary restriction on priors.

Axiom audits (key theorems): `propext`, `Classical.choice`, `Quot.sound` only.

## Literature

| Source | Status |
| --- | --- |
| Zhang 1510.08633 | acquired; Thm 17 = prescribed rates |
| Zhang–Li 1308.6069 | acquired; properness warning |
| Lindsay 1983 | acquired (text); NPMLE support ≤ K |
| Winkler 1988 | abstract only; PDF pending. OA hunt 2026-12-09: Unpaywall closed / no repository copy; Semantic Scholar CLOSED; INFORMS PDF 403; no author-hosted open PDF. `pending.jsonl` updated with attempted URLs + blocker; `inbox/` still empty. |
| Bertsimas–Popescu 2005 | acquired; exponential kernels ≠ polynomial SDP |
| Fan–Xue–Zou 2014 | reuse existing formalizations; folded-concave vanishing not automatic for Laplace mixtures |
| Hjort–Pollard | ConvexArgmin Lemma 2 core present |
| Wu 1983 EM | ExpectationMaximization core present |
| Huang–Zhang 2012 | WeightedLasso KKT core present |

## Monotone endogenous sparsification

| Target | Status |
| --- | --- |
| Common-E-step GEM acceptance of hard deletion | **proved** (`gem_nondecreasing_of_accepted`) |
| Exact orthogonal deletion cost and budget | **proved** (`orthogonal_deletion_cost`) |
| Multivariate Bregman deletion-cost identity from weighted KKT | **proved** (`weightedAbs_deletion_eq_bregman`) |
| Maximum-cardinality cheapest-first deletion (orthogonal) | **proved** (`MaxCardinalityGreedyGoal_holds`) |
| Sufficient improvement, summability, asymptotic exactness | **proved** (`eta_sum_G_le_telescope`, `summableImprovement_of_telescope`) |
| Approximate M-step fixed-point transfer | **proved** (`isWeightedAbsMin_of_tendsto_approx`) |
| Bounded-weight stationary obstruction (deterministic) | **proved**; Gaussian law + EV null-recovery **proved** |
| Local tilted-variance contraction | **proved** (certificate); learned-hyperparameter coupling open |
| Statistical beta-min separation / reactivation | det. packaging + iid indexed inhabitation under `βmin>2tₙ` **proved**; GEM budget coupling at the pilot step **proved** (lower window edge; issue #41); later iterations open |
| Endogenous greedy deletion (C7b) vs true support | budget window **proved**; pilot over-deletion **proved** (det.); over-deletion w.p. → 1 **proved** at rate `n β_min² ≤ c₀(p − s)/2`; sharp transition `n β_min² ≍ p √(log p)` analytic only (issue #41) |
| Monotonicity-only stagnation / η=0 analysis | open |
| Intrinsic hierarchical threshold (RQ8) vs post-M-step GEM | open priority; GEM remains a benchmark |

The accepted deletion cutoff is algorithmic and must not use the true support or beta-min. A monotone thresholded trajectory does not by itself establish stationary convergence or oracle properties.

## Noise-calibrated iterative selection (RQ7 / C9)

New literature acquisition queue in `REFERENCES.md`: Donoho–Johnstone and Donoho (Gaussian noise thresholds), Bickel–Ritov–Tsybakov (RE), Butucea et al. (exact recovery boundaries), She (TISP/GLM), Blumensath–Davies (IHT), van de Geer–Bühlmann–Zhou (thresholded LASSO), Ndaoud–Tsybakov (adaptive exact recovery), Qian–Field (strong consistency/LIL).

| Target | Status |
| --- | --- |
| Gaussian union bound and sharper universal-threshold tail bound | Chernoff + Finset union + upper/lower envelopes **proved**; full EV `→ₚ1` **proved** (`GaussianMaxExtremeValueGoal_holds`) |
| Simultaneous noise / endogenous active bias / beta-min separation | open |
| Statistically eligible deletion sets + actual GEM budget | **partial**: at the pilot step the actual budget pays the full inactive deletion cost when `|Z_j| ≤ 2w_j/n` on `I` (`inactiveCost_le_improvementBudget_pilot`, issue #41); later iterations open |
| Measurable stopping/output rule and probability of reaching correct support | open |
| Summable total failure events + first Borel–Cantelli | **abstract packaging proved** (`BorelCantelliSelection`); summability for concrete algorithm open |
| Almost-sure selection under explicit common sampling law | open (needs summable failure for a concrete rule) |
| Restricted-design and GLM noise/error bounds, local stability | open |

## Intrinsic hierarchical thresholding (RQ8 / C10; priority)

The desired hard/soft selection operator should be induced by a proper hierarchy and its EM/ECM augmentation, not added after the M-step. The monotone-deletion GEM remains a benchmark.

| Target | Status |
| --- | --- |
| Ordinary conditional Laplace-rate augmentation yields weighted-L1 only | **proved** (`g=0` ⇒ intrinsic = soft; `intrinsicHardSoft_eq_softCandidate_of_g_zero`) |
| Normalized mixed-measure latent (rate, activation cost) witness and genuine EM inequality | **norm + auxiliary-Q M-step proved**; **finite `(λ,c)` observed EM mono proved**; **truncated Finset ELBO proved**; continuous `log Z` continuity + compact integrability **proved**; compact-support Laplace positivity / well-definedness **proved**; continuous posterior ELBO identity **proved**; continuous Q-gap / Q-mono under intrinsic hard/soft **proved**; posterior mean nonnegativity on `{λ>0}∩{c≥0}` **proved**; finite/weighted-Dirac continuous mono **proved**; compact-support variational `ℓ≥Q+H` + observed mono **proved**; general-measure integrability packaging **proved**; Laplace positivity from positive-measure compact **proved**; exponential-moment domination + integrability of the continuous Laplace kernel **proved** (`exp_completeLogMixedCont_le`, `integrable_exp_completeLogMixedCont_of_exp_moments`); concrete finite-Dirac mixer discharge **proved**; σ-compact / compact-rectangle non-atomic packaging **proved**; half-strip Lebesgue discharge for `b≠0` **proved** (incl. arbitrary finite `c`-floor `[ε,∞)×[c₀,∞)` via `…_halfStrip_ge`); finite-measure `b=0` discharge **proved**; remaining: full half-plane Lebesgue with unrestricted `c→−∞` (moment explodes) |
| Exact orthogonal intrinsic hard/soft M-step, ties and reactivation | **global M-step optimality proved** (`isMinOn_intrinsicHardSoft`); ties/reactivation + learning open |
| Mixed-reference MAP semantics and comparison with integrated model probabilities | open |
| Continuous marginal scalar threshold, positive gap and ECME monotonicity | analytical threshold formula; characterization open |
| Data-driven learning of intrinsic threshold and shrinkage rates, finite optima | open |
| Donoho/beta-min calibration, support consistency and active oracle normality | open |
| Audit overlap with EMVS / Spike-and-Slab LASSO / GLM EM coordinate descent | passed |

## Next proof obligations

0. Prioritize RQ8: continuous/general-measure exact observed EM mono (… half-strip `b≠0` for every finite `c`-floor closed via `…_halfStrip_ge`; finite-measure `b=0` closed; remaining: Lebesgue on `{λ>0}` with unrestricted `c→−∞`); hyperparameter learning of intrinsic `(λ,c)` mixers. Do not treat post-M-step sparsification as the final algorithm.
1. Extend `EmWeightConcentrationGoalInProb` to data-learned mixers: **scale-learned fixed-shape inhabited**; controlled-odds tilted Lip inhabited abstractly but **empty on oracle scales**. **Near-gap EmWeight closed in-prob**. Signal-dependent B̂ closed. **In-prob true-universal meeting for near-gap NPMLE closed** (`tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`); population identification of an arbitrary finite positive-rate Laplace mixture is verified (`arbitraryFiniteLaplaceMixer_identified`); well-specified finite-grid sample NPMLE consistency is verified in outer measure (`tendsto_measureReal_exists_farSampleMax_of_wellSpecified`). The equicontinuity modulus `empiricalLogAvg_abs_sub_le` replaces the non-integrable component-density ratio on a finite grid, and the Gaussian convolution of the marginal is identified (`NpmleGaussConv.arbitraryFiniteLaplaceMixer_gaussConv_identified`). A measurable argmax selector is not formalized.
1b. Couple GEM certificates to multi-step EM-iterate improvement budgets (… A-window/majorant truncated-cone contraction **compiled**; frozen-θ + adaptive cone ∃! **verified** 2026-12-09; remaining: window-free Lip).
1c. **Learning→oracle gap (C1/C1d/C6d):** near-gap + learnHyper/EB trueUniversal MeetsScales + weight-bounds, and active-`B̂` certificate + joint weight-bounds/active-envelope tendsto under βmin **verified** (Path EB). **Null soft-threshold support / univRef supportEq in prob verified. Nonempty-support one-shot `trueSupportEventRand` in prob verified** under noise pilot-error and `βmin ≥ 3t` (Lip-free; `learnHyper` / `learnHyperActive` stricter-scale bounds, not `learnNearGap` on signal pilots). **Two-step weight re-evaluation verified** at `βmin ≥ 4t`. **All frozen-`(L,H,q)` iterates from `β⁽⁰⁾=Z` verified** at `βmin ≥ 4t`: active magnitudes stay ≥ `2t`, every weight lies in the decision slab, and support matches at every finite step (in prob, uniform in the iteration index). Active weights lie in the selection-margin ball of `φ(|Z|)`; inactive `φ(0)` need not. **Active weight rate verified** for the frozen active-`B̂` certificate: under `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, and `log(max(p,2))/√n → 0`, `φ(|β^{(k)}|)/√n →ₚ 0` uniformly in the iteration index and the active coordinate (`tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`). Universal `learnHyper` (`B = n t`, `L = B/2`) and the margin `βmin ≥ 4t` alone do not. **Active coefficients verified** in that same regime, without `(H−L)²/(4n)<1`: the orbit from `Z` converges to a frozen-step fixed point (`emCoefIter_tendsto_fixedPoint`), and both `√n |β^{(k)}−Z|` and `|√n(β^{(k)}−β⁰)−√n ω|` tend to `0` in probability (`tendsto_prob_active_emIter_sqrt_sub_pilot_zero_of_betaMin_floor`, `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor`). `√n ω_j` is `N(0,1)` (`sqrt_coord_hasLaw_stdNormal`). **Distributional limit verified** in that regime: for every active coordinate and every iteration schedule, `√n (β^{(m)}_j − β⁰_j) →_d gaussianReal 0 1` (`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`). The certificate is Borel by the finite active-set filter. Remaining: uniqueness of the fixed point (not claimed); a measurable sample-NPMLE selector. Well-specified finite-grid consistency in outer measure is verified (`tendsto_measureReal_exists_farSampleMax_of_wellSpecified`). Population identification of an arbitrary finite positive-rate Laplace mixture is verified (`arbitraryFiniteLaplaceMixer_identified`). Adaptive re-estimation of `(L,H,q)` is verified for the decision slab, support, the `b0/2` envelope, and the inactive divergence (`LearnOracleAdaptive`). Inactive rate verified in this regime (`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`); the empty-support model is excluded because `inactivePilotFloor` then collapses to `t`.
2. ~~Inhabit `ConcreteLearningRule` / `LearningConsistencyObligation`~~ **done** for ECME estimated scales (`DataDrivenLearning`); prove true-scale consistency via stricter estimation (`learnedWeight_meets_true_of_stricter_scales` + active-scale concentration).
3. ~~Inhabit `InactiveGaussianLawGoal`~~ **done** (`InactiveGaussianLawGoal_holds`).
4. ~~Prove `GaussianMaxExtremeValueGoal`~~ **done**; ~~universal/Bonferroni/βmin/C9a + iid centered EV inhabitation~~ **done** (`EndogenousSeparationGoalIndexed` under eventual `βmin>2tₙ`).
5. Extend oracle transfer to measurable random pilots / varying dimension with true-support witnesses.
6. Full hierarchical EM contractivity in learned `(β, θ)`; Winkler extremes (PDF blocked); general-measure `w'=−Var`; nonlinear GLM score gaps.
7. Noise-calibrated / Borel–Cantelli selection under an explicit common sampling law (C9).
8. Compare ordinary and thresholded EM empirically on matched datasets; report only executed experiments.

See `QUESTION.md` (RQ1–RQ8) and `CONJECTURES.md` (C1–C10). Primary unresolved problem: learning→oracle gap for a proper prior–learning pair (near-gap scale meeting alone is insufficient).
