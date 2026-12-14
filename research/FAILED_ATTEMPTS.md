# Failed attempts and precise obstructions

## Affine equivariance: constructions that are not equivariant (issue #30; 2026-12-13)

- **H-step on original-unit weights `hStep(Σ w_j)`.**
  - `w' = |d|w` changes the sum unless all `|d_j| = 1`.
  - Lean: `originalUnits_hStep_not_invariant(_example)`.
  - Numerically, support differs in every replication (20/20/20/10).
  - Use intrinsic magnitudes `s_j|β_j|`.
- **Unstandardized penalty `λΣ|β_j|`.**
  - Lean: `unstandardized_lasso_not_invariant`.
  - Mean support difference 18–92 in the simulations.
- **Original-unit stopping rules** (EM and inner solver). The EM stopping iteration differs in 64 of 70 replications. The inner-solver rule breaks exact equivariance at the level of its tolerance.
- **Tie-break by minimal ℓ1 norm of original coefficients.** Different supports on a collinear pair. Use the intrinsic quadratic tie-break.
- **First probabilistic-transfer attempt.**
  - Taking the image measure of a non-measurable event with `Measure.le_map_apply` gives the wrong inequality direction.
  - Replaced by the measurable event `{∀j, |ω_j| ≤ τ}` with `Measure.map_apply`.
- **Treating Gaussian rotation invariance as missing.**
  - The first version stated the law of `Zᵀε/n` as an explicit hypothesis, without searching the Gaussian part of Mathlib.
  - The pinned Mathlib has `stdGaussian`, `charFunDual_pi` and `Measure.ext_of_charFunDual`, which were enough to prove it (commit `b974f1f`).
  - Lesson: search `Mathlib/Probability/Distributions/Gaussian/` before recording a Gaussian law as a frontier.

## Scale-family EM: starts and hypotheses that do not work (issue #28; 2026-12-13)

- **Least-squares start, any `G` with bounded tail index `A`.**
  - Obstruction: a null with `|ε_j| ≥ 2√A` has an invariant floor under `b ↦ |Z_j| − A/(nb)`, so it never returns to zero.
  - With `p − s → ∞` nulls, some survive with probability → 1 (§6.3).
  - Use the null start.
- **Starting at the equilibrium scale `H⁰ = p/c`.**
  - The first threshold is `Rp/(cn)`, which is much larger than `τ_n` when `p ≫ √(n log p)`.
  - Every active with `β_min < Rp/(cn)` is killed at step 1 and then absorbed.
  - The equilibrium scale is a property of fixed points, not a valid start.
- **"Heavy-tailed penalty ⇒ oracle".**
  - Beta prime with `b ≤ 2` has the heaviest tail and fails, because `E U² = ∞` makes zero absorbing.
  - The criterion is the behavior of `G` at `0` together with a finite second moment.
- **"Positive dependence between rates ⇒ oracle".**
  - The degenerate law (correlation 1) and Pareto are counterexamples.
  - Frozen `H` (correlation 0) is oracle.
- **Lognormal through the identity.** `ψ = log u/σ²` is negative near `0`, so `t w ≤ a+1` fails. `L_G` grows like `log x`, and the bounded-`A` proof does not apply.

## NPMLE plug-in selection through `w(0+)` (issue #24; 2026-12-12)

- **Claim withdrawn.** The claim was that the NPMLE's spike-blind Lebesgue-MAP penalty selects exactly and satisfies `w(0+) ≥ nτ` with margin 15–19 (PR #23, §8, finding 3).
  - It was read from EM fits stopped at a Lindsay gradient of `1 + 10⁻⁵`, 0.02–0.13 nats below the optimum.
  - Those fits kept 0.7–0.86 of the mass at rates `≥ 10/σ`, up to the grid top `100/σ`.
  - At the converged fit on the same grid and data, the mass moves to the atom at `∞` when `Q < 0`. LMAP then makes 1737–1810 Hamming errors out of 2000 coordinates (6 of 9 converged cases; §8.1).
- **Obstruction.**
  - `w(0+) = ∫λ² dπ / ∫λ dπ` and the LMAP jump are unbounded functionals on `[0, ∞]`. Moving a fixed mass from `∞` to a large finite rate changes the likelihood by `o(1)` and sends both to `∞` (N5, LeanWiki `7844d80`).
  - No likelihood-based learning theorem can control them without controlling the fine structure of the NPMLE near the boundary. That structure is decided by the sign of the curvature `Q` (N6), a fluctuation (N8).
- **Do not** report plug-in quantities that weight large rates (`w(0+)`, `κ`, LMAP thresholds) from early-stopped or grid-truncated NPMLE fits.
- **Do not** read the grid top as a modeling choice: it silently sets `w(0+)`.
- Use converged fits (`sim_npmle_gridtop.py`, Newton-polished) and weakly continuous functionals (N9).

## Gamma–Exponential joint EM: initializations and regimes that fail (2026-12-11)

- **Least-squares start.** For `|Z_j|` above a fixed level, no EM iterate ever zeroes coordinate `j` (`GammaExpEM.emIter_abs_ge_of_large`). Starting at `β = Z` therefore keeps all `p` coordinates with noise of order `√(log p / n)` alive once `H` adapts. Simulations: 3.8–151 false positives. Do not use LS pilots for this witness.
- **Coordinatewise start `{0, Z_j}` with `a ≤ 1/(2α−1)`.** The directive condition `(a+1)(α−½) > α` is necessary for this start (Theorem B, analytic). With `a = 1`, `α = 0.6`, exact support has frequency 0.44 / 0.06. The resulting J exceeds the null-start J, so these runs reach a better maximizer that is not oracle.
- **Global MAP as the target.** For `a ≤ 1/(2α−1)` the global maximizer of `J` is not selection-consistent (Theorem D). Proving oracle properties of the *global* MAP is therefore false in that range. The oracle object is the null-start EM local maximizer.
- **Fixed or slowly growing `p`.** For `p/√n → 0` the null-start EM kills actives of size `O(1)` (Theorem C). The witness cannot be transferred to fixed-`p` regimes without a different learning rule.

## Estimated centering is not the known-location pushforward (2026-12-10)

Do not reduce `centerByMean` to `tendsto_measureReal_convSampleNpmle_of_shift` by treating the sample mean as a nonrandom location. For `n > 0`, `centerByMean n (centerPilot μ x) = centerByMean n x`, so the residuals do not have the centered product law: their first `n` coordinates sum to `0` (`sum_range_centerByMean`). The verified consistency theorem rebuilds the finite-net argument on the centered law and transports it only after that identity. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient.

One observation is an obstruction. `sampleMean 1 x = x 0`, so `centerByMean 1 x 0 = 0`. The pushforward of `centerByMean 1` is not `iidReal` of the centered convolution (`not_map_centerByMean_one_eq_iid`).

Pooling distinct active coefficients is an obstruction. Centering at `(μ+μ')/2` restores the centered law if and only if `μ = μ'` (`center_at_pooledBarycenter_eq_centered_iff`). The average of the two sample means converges to that midpoint and not to either coefficient when they differ (`not_tendsto_pooledSampleMean_left`, `not_tendsto_pooledSampleMean_right`).

Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## Centered convolution selector at a nonzero coefficient (2026-12-09)

Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. The barycenter of `laplaceGaussMixtureLaw` is `0`. The pilot at `μ` is the translate by `μ`, whose barycenter is `μ`, so the laws agree if and only if `μ = 0` (`shiftedLaplaceGaussMixtureLaw_eq_center_iff`). The verified transfer centers each observation by the true coefficient (`tendsto_measureReal_convSampleNpmle_of_shift`). That location is not a sample mean. Distinct active coefficients are not one common shift, so the i.i.d. theorem does not pool them. Do not reopen `popLogLik_lt_slow_of_gaussConv`. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## True mixing weight as the unconvolved maximizer under Gaussian convolution (2026-12-09)

The selector `sampleNpmle` maximizes the average of `log` of the unconvolved Laplace mixture density. When the marginal is that mixture, Gibbs' inequality makes the true weight the unique maximizer. The same claim is false for the Gaussian convolution of the mixture. On rates `{1, 3}` with equal weights and noise variance `100`, the pure slow rate has strictly larger population log-likelihood (`popLogLik_lt_slow_of_gaussConv`). Do not instantiate `tendsto_measureReal_sampleNpmle_far` at the pilot's true weights. The identification theorem `finiteLaplaceGaussMixture_weight_unique` applies to the convolved density, which this selector does not maximize. The comparison does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The replacement criterion is now proved separately: `convPopLogLik_eq_iff_l1On_eq_zero` and `tendsto_measureReal_convSampleNpmle_of_pilot`. Do not reopen the unconvolved maximizer in order to recover the pilot weights.

## Approximate net maximizer as the sample NPMLE (2026-12-09)

An approximate maximizer on the finite `ℓ¹` net is not an exact `IsSampleMax`, so it does not sit inside the outer-measure bad set. A single penalty that vanishes at the same rate as the mesh does not force the net argmax onto the perturbed maximizer. The verified selector uses a double limit: the lexicographic argmax of a strictly concave quadratic penalty on the net, then the penalty sent to zero. That produces one exact maximizer. The set of all far maximizers remains only an outer measure.

## Soft-threshold idempotence as support lock (2026-12-09)

Attempt: prove support lock by claiming `softThreshold` is a projection
(`soft(soft(Z))=soft(Z)`). Obstruction: for `thr < Z ≤ 2 thr`,
`soft(Z)=Z-thr ∈ (0,thr]` and `soft(soft(Z))=0`. Correct lock under frozen
`(w,g)` is trivial replay of the same pilot map; under recalibrated contact it
needs antitone `w` and increasing `g` (or MM monotonicity), not soft
idempotence.

## GPT-5.5 weekly limit blocking authentic-rate subagent (2026-12-09)

Analytical rates proof for authentic `J_n(η,H)` delegated to GPT-5.5 hit weekly
usage. Obstruction is infrastructural, not mathematical. Grok follow-up used;
CF algebra formalized independently in LeanWiki.

## Inverse prior — prescribing named families

Treating Gamma / horseshoe / finite mixtures / DP as the *definition* of the
solution collapses the research question to a hyperparameter-rate verification
problem. Obstruction: does not characterize the admissible class; may miss
feasible non-named measures and invent infeasible learning rules.

## Bernstein penalty oracle as automatic learning

Zhang (2015) Theorem 17 yields oracle properties for Bernstein penalties under
**externally prescribed** sequences `η_n`, `α_n`. Obstruction relative to
glm-oracle: those sequences are not produced by a data-driven hyperparameter
estimator of a proper rate prior. Useful as regularity benchmark only.

## Improper Laplace-exponent pseudo-priors

Zhang–Li (2013) ECME updates derived under improper / pseudo-priors. Obstruction:
normalization constants depending on unknown hyperparameters appear under proper
priors; discarding them silently invalidates the update.

## Two-Laplace one-step impossibility (partial)

Deterministic obstruction core (`weight_over_nT_bound`, EV algebraic identity)
compiles. Full `P(Ŝ=S)→0` under `p≍n^α`, `α>1/2`, blocked on probabilistic
Gaussian maximum `nT²/(2 log p)→ₚ1` and random-hyperparameter bookkeeping without
unjustified independence assumptions.

## Algorithmic EM convergence as statistical freezing

Treating `Tendsto (βₖ, λₖ)` as sufficient for oracle transfer. Obstruction:
Thm I gives only a pathwise weighted-LASSO representation at the realized
`λ̂(ω)`. Without a rate `‖λ̂ₙ − λₙ*‖ = o_p(√n)` (or membership in a uniform
admissible region), plug-in equivalence and asymptotic normality do not follow.
Independence of weights and scores is a separate, unjustified assumption.

## Folded-concave exact oracle import for Laplace mixtures

Fan–Xue–Zou strong oracle / LLA exact recovery uses penalty derivatives that
vanish outside a neighborhood of zero. Proper Laplace-mixture EM weights stay
strictly positive at finite arguments, so exact equality with the unpenalized
oracle estimator cannot be imported. Use asymptotic equivalence / margins
instead (`WeightedLassoStability`).

## Vacuous `ConcreteLearningRule := True`

Discharging a learning-rule marker by `trivial` establishes no statistical
map from data to mixers. Replaced by `LearningPipeline` /
`ConcreteLearningRule` requiring measurable data-driven learning and
excluding `constructiveFeasibilityMap`.

## Unconstrained `∃` EmWeightConcentrationGoal

Existential packaging over arbitrary `(Z, lamHat, lamStar)` admits unrelated
deterministic constructions. Replaced by a predicate on a given
`IndexedSoftThresholdExperiment` with pathwise reference recovery of `Sₙ`.

## Treating Popoviciu gap bound as necessary

`((H−L)²/4)ε < Δ` is a sufficient Lipschitz certificate, not a necessary
condition on admissible priors. Documentation corrected; local tilted-variance
contraction remains the intended dynamical route.

## Large-H `mkCertificate` + global Popoviciu EmWeight transfer

`mkCertificate` forces `H ≥ 2A` and `L ≤ H/4`, hence
`κ · Lip · t / φ(0) ≥ (9/32) κ² n t²`
(`noiseScaleFitQuantity_mkCertificate_univ_ge`). Under `n t² → ∞` the fit
predicate `noiseScaleFitsLip` fails eventually
(`eventually_not_noiseScaleFitsLip_mkCertificate_univ`). Obstruction: cannot
inherit `emWeightConcentrationGoalInProb_twoPoint_iid` along the large-H
certificate sequence; need local / tilted-variance control or a different
feasibility embedding.

## Tilted zero-envelope Lip for `H = 2A` certificates

Tilted Lip `(q H / L)(H−L)²` beats Popoviciu only when `q H / L ≤ 1/4`
(`tiltedLip_le_popoviciu_of_small_odds`). Controlled-odds EmWeight under that
hypothesis is inhabited abstractly
(`emWeightConcentrationGoalInProb_tiltedOdds_iid`), but the hypothesis is
**empty on every oracle-scale two-point certificate**:
`q H/L > (A−B) r e exp((A−B)r)` (`tiltedOdds_gt_sep_envelope`), which already
exceeds `1/4` for universal scales once `(κ−1) n t²` is moderate. Replacing
`largeH` by the near-gap `H=A+1/r` does not restore controlled odds. For
`largeH = max(2A, …)` the `2A` branch dominates as `n t → ∞`, and
`qLo = (L(A−L)/(H(H−A))) exp((H−L)r)` has
`exp((H−L)r) ≳ exp(c n t²) → ∞`, so certificate odds explode and the
zero-envelope tilted bound is *worse* than Popoviciu. Obstruction: need a
feasibility embedding with controlled `q H / L`, or EmWeight via
fixed-shape / scale-only maps (already inhabited), not raw large-H rates.

## Claiming oracle recovery from soft-threshold support equality alone

Agreement of two soft-threshold supports is not selection consistency for
`Sₙ = {j : β⁰ⱼ ≠ 0}` unless the reference recovers `Sₙ`.

## Encoding open probabilistic claims as `False` or `True`

`BoundedWeightGaussianTailGoal := … ∧ False` and
`EndogenousSeparationGoal := False` make openness look like a discharged
contradiction marker. Replaced by precise uninhabited Props
(`InactiveGaussianLawGoal`, indexed `EndogenousSeparationGoal`).

## Putting every EM weight in the selection-margin ball of `φ(|Z|)`

`support_stable_of_margin` keeps the soft-threshold decision when
`|λ̂ − φ(|Z|)|` is strictly below `selectionMargin`. Active iterates under
`βmin ≥ 4t` do land in that ball
(`emIterate_active_mem_selectionMargin`). Inactive re-evaluation at `0`
need not: `φ(0) − φ(|Z|)` can exceed `φ(|Z|) − n|Z|` while both weights
still zero the coordinate. Witness
`inactive_zero_weight_not_mem_selectionMargin_ball` (`n = L = q = Z = 1`,
`H = 3`). Support of later iterates is the decision slab
(inactive `λ ≥ n|Z|`, active `λ ≤ n t`), not ball membership for every
coordinate.

## Reading `φ/√n → 0` off the decision slab or off `βmin ≥ 4t`

The slab `φ ≤ n t` divides by `√n` to `√(2(1+δ) log(max(p,2)))`
(`slab_div_sqrt_eq`), which does not tend to `0`. Universal `learnHyper`
sets `L = B/2` with that same `B = n t`, so `φ(u)/√n` is bounded below by
half the slab ratio at every magnitude
(`not_tendsto_learnHyper_emIter_weight_div_sqrt_zero`). Active-`B̂` under
only `βmin ≥ 4t` improves the ratio by at most a factor `1/3`
(`emIterate_active_weight_div_sqrt_le_third_slab`). The boundary
`p = 2`, `β ≡ 4t`, `ω = 0` stays at least `√(2(1+δ) log 2)/8`
(`not_tendsto_four_scale_activeBhat_emIter_weight_div_sqrt_zero`).
The limit that does hold is the envelope
`2(1+δ) log(max(p,2))/(b √n)` for a floor `b` with `3t ≤ b` and
`b + t ≤ βmin`, in particular nonvanishing `βmin` and `log p = o(√n)`
with `p → ∞`. Do not retry inactive `φ(0)` inside the selection-margin
ball of `φ(|Z|)`.

## Global Lipschitz `(H−L)²/(4n) < 1` as the route to active-coefficient convergence

`EmContractivity.tendsto_emCoord_iterate` needs that constant strictly below
`1`. At oracle-scale `H` the constant need not be below `1`, so the Banach
argument does not apply to these frozen active-`B̂` iterates. The orbit
initialized at the pilot is a different object: on the branch
`φ(|β|) < n|Z|`, the step is `Z` minus the shrinkage `φ(|β|)/n`, `φ` is
antitone, and `{|β| ≥ 2t}` is forward-invariant when `|Z| ≥ 3t` and
`φ(2t) ≤ n t`. Magnitudes are therefore antitone and bounded below, and
`emCoefIter_tendsto_fixedPoint` converges without the global Lipschitz
hypothesis. Do not retry the Banach fixed-point argument for this orbit.
Do not re-estimate `(L,H,q)` from `β^{(k)}` in order to force the constant
below `1`. Uniqueness of the limit is not part of the monotone argument.
Do not put inactive `φ(0)` back into the selection-margin ball of `φ(|Z|)`.
The finite active-set filter is Borel: on each piece
`putativeActiveSupport = S` the value is a minimum of absolute coordinates,
or the threshold when `S` is empty
(`measurable_estimatedActivePilotMin`). Slutsky on the laws on `ℝ` does not
need independence of the shrinkage and `ω_j`, and it does not need one common
sample space. Do not treat measurability of this certificate as open.
`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`
is the resulting `N(0,1)` limit. Do not re-estimate `(L,H,q)` to force the
Lipschitz constant. The inactive rate is now proved for this certificate
(`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`).
Remaining: uniqueness of the fixed point. Population identification of an arbitrary finite Laplace-rate mixer is verified in `NpmleFiniteMixture`. Sample NPMLE consistency in outer measure is verified for a well-specified finite mixture (`tendsto_measureReal_exists_farSampleMax_of_wellSpecified`). The general-marginal theorem `tendsto_measureReal_exists_farSampleMax` still assumes uniqueness. Do not treat that hypothesis as proved when the marginal is not the mixture law. Re-estimation that keeps the decision slab is verified in `LearnOracleAdaptive`; it does not put `(H−L)²/(4n)` below `1`.

## 2026-12-09 — Lipschitz majorant for the mixture log-likelihood

The pointwise bound `|log f_w(x) - log f_{w'}(x)| ≤ ‖w-w'‖_1 · (max_λ f_λ(x) / min_λ f_λ(x))` has ratio comparable to `exp((λ_max-λ_min)|x|)`. Under a Laplace component of rate `λ_min`, that function has infinite expectation once `λ_max ≥ 2 λ_min`. Do not use this comparison as a uniform law of large numbers on an arbitrary finite rate grid. The replacement that is formalized is the slab bound `empiricalLogAvg_abs_sub_le`: inside `|x| ≤ M` the log-likelihood is Lipschitz in the ℓ¹ distance of the weights, with constant `equicontinuityConst`, and off the slab the oscillation is charged to `logEnvelope`, of order `λ_max |x|`. That modulus is now a uniform law on a finite `ℓ¹` net: `exists_simplexNet_l1`, `ae_tendsto_empiricalLog`, `ae_tendsto_empiricalTrunc`, and `tendsto_measureReal_exists_farSampleMax`. The transfer assumes a unique population maximizer. That hypothesis is discharged when the marginal is the finite mixture (`l1On_eq_zero_of_popLogLik_eq`). Do not treat it as proved for any other marginal, and do not return to the ratio majorant. The Gaussian convolution of the mixture is identified separately in `LaplaceGaussianConvolution` / `NpmleGaussConv`; above a single component rate, `tendsto_scaled_conv_above` sends the scaled convolution to `+∞`, and `tendsto_scaled_gaussMixture_above` is the same divergence for a nonnegative mixture above its slowest rate.

## Deterministic `Tendsto` as `→ₚ`

`ExtremeValueMarker` is a real-sequence limit. Probabilistic EV requires
`ExtremeValueInProbability` (measure of deviation events → 0). Algebraic
EV identities alone do not prove Gaussian maxima converge in probability.

## 2026-12-09 — HasDerivAt packaging for twoPointPenalty / ActivationCost

Attempted to prove `HasDerivAt twoPointPenalty w` and `HasDerivAt twoPointActivationCost (t*Var)` by composing `hasDerivAt_twoPointM1`, quotient rule, and `Real.hasDerivAt_log`.

Obstruction: Mathlib function-division `f / g` vs pointwise `fun u => f u / c`, together with `convert`/`simpa` eta mismatches on `HasDerivAt` (and `id * w` vs `fun u => u * w u`). The derivative *values* reduce correctly (`-(m2*c)/c^2 = -m2/c`, `w-(1*w+t*(-Var))=t*Var`), but closing the `HasDerivAt` type equality stalled after several rewrite strategies.

Recorded workaround: keep definitions + contact exactness + re-export of `twoPointWeight_deriv` verified; resume derivative packaging with an explicit `HasDerivAt.congr` / `funext` layer next session. Do not retry the same `convert using 1` pattern without fixing the function eta first.

## Reading the inactive rate off the universal slab `κ n t`

`slab_div_sqrt_eq` gives `(n t)/√n = √(2(1+δ) log(max(p,2)))`, so
`κ n t / √(n log(max(p,2))) = κ √(2(1+δ))`, a constant. That is the inactive
target only when `inactivePilotFloor = t`. On the pure null, `pilotMax ≤ t`
forces that collapse, and the ratio does not tend to infinity.

The frozen active-`B̂` certificate under a nonvanishing `βmin` is different:
`inactivePilotFloor = max(t, pilotMax(Z))` and some active pilot is at least
`βmin − t`, so `φ(t) ≥ κ n (βmin − t)`. Inactive iterates stay in `[0, t]`,
and antitonicity keeps every weight at least that large. Division by
`√(n log p)` then tends to infinity in probability. Do not retry the
universal-slab normalization as if it were this certificate's inactive target.
Do not put inactive `φ(0)` back into the selection-margin ball of `φ(|Z|)`.
Do not re-estimate `(L,H,q)` from `β^{(k)}` in order to force
`(H−L)²/(4n) < 1`.

## Re-estimating `(L,H,q)` in order to force `(H−L)²/(4n) < 1`

`mkCertificate` still sets `H = largeH ≥ 2A` and `L < A`, so
`H − L > κ n t` for every pilot, including every adaptive iterate.
`learnHyperActiveCertificate_gap_sq_div_four_n_gt` gives
`(H−L)²/(4n) > κ²(1+δ) log(max(p,2))/2`, and
`eventually_emAdaptive_gap_gt_one` sends that ratio above `1` once `p → ∞`.
Rebuilding the certificate from `β^{(k)}` does not enter the Banach regime.

The verified route is the decision slab. Every rebuild satisfies
`κ n t ≤ φ(t)` and `φ(2t) ≤ n t`
(`learnHyperActiveCertificate_weight_ge_univ`,
`learnHyperActiveCertificate_weight_le_two_scale`). Under `βmin ≥ 4t` and
`|ω| ≤ t`, inactive coordinates of `emAdaptiveIter` are zero from step 1 and
active magnitudes stay at least `2t`, so the true support is recovered at
every finite step. The rate needs the stronger floor `βmin ≥ b0 > 0` with
`t ≤ b0/4`: every active magnitude stays at least `b0/2` simultaneously,
because the rebuilt target depends on the minimum. Then
`φ/√n ≤ 4(1+δ) log(max(p,2))/(b0 √n)`. The margin `βmin ≥ 4t` alone still
does not send `φ/√n` to `0`.

Do not retry the global Lipschitz argument on this orbit. Do not put inactive
`φ(0)` into the selection-margin ball of `φ(|Z|)`. The adaptive orbit and
the rebuilt certificate are Borel (`measurable_emAdaptiveIter_along`,
`measurable_learnHyperActiveCertificate_along`), and the coordinate limit
is `tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`.
That argument is Slutsky on the laws on `ℝ`. It does not use independence
of the shrinkage and `ω_j`, and it does not use `(H−L)²/(4n) < 1`.
Do not treat measurability of this orbit as open. Uniqueness of the fixed
point is still not claimed. Full NPMLE remains open.

## 2026-12-11 — Relaxed entry of the joint EM under a restricted eigenvalue only (issue #9)

The attempt: enter the oracle region without irrepresentability. The first step (a uniform LASSO at `(a+1)p/c`) produces false positives, and the second step is supposed to remove them using the weights `(a+1)/(1/H + |β_j|)`.

The obstruction:
- the weight stays of order `(a+1)H` only on the GDP flat zone `|β_j| ≲ c/p`;
- first-step false positives have size of order `p/n`, which is much larger than `c/p` when `p² ≫ n log p`;
- their weight is then of order `n/p`, below the score noise level `√(n log p)` when `p ≫ √(n/log p)`.

The invariance argument therefore does not apply. Do not retry it without a finer bound on the first-step false positives. See `joint-em-nonorthogonal-proof.md` §5. The numerical eq(.6) recovery at `m = 2` is not explained by the theory.

## 2026-12-11 — Learning `(a, c)` by joint MAP (issue #9)

With free `c` (`p ≥ 2`) or free `a`, the joint log posterior has no maximizer: the collapse `β = 0` with `H → ∞` or `a → ∞` (LeanWiki PR #11). A `Gamma(α, r)` hyperprior on `c` with `α < p` does not fix this. Shape `α ≥ p` would be dimension-dependent and is excluded.

`c` is not consistently estimable at all: the data depend on `c` only through a single latent `H`, and TV ≤ 1/4. Do not present a constrained or boundary-attained optimization over `(a, c)` as learning.

## 2026-12-12 — Restricting the admissible class to Bernstein weights

Requiring `w` to be completely monotone (equivalently, every tilt of the size-biased law is infinitely divisible) excludes the two-point laws. Those are admissible, oracle-feasible and extreme in the moment set. **Obstruction:** Bernstein is sufficient for admissibility, not necessary (`inverse-laplace-singular-proof.md` I5). The necessary and sufficient condition is complete monotonicity and integrability of `exp(−∫w)` (I3).

## 2026-12-12 — Learning the spike weight from the EM weight

Any procedure that sees the prior only through `w` (one-step, Lebesgue-EM, Lebesgue-MAP) cannot estimate `ω`. **Obstruction:** the segment `π_C = Cπ₁ + (1 − CI)δ_∞` has a constant weight (I2, S1). `ω` is visible only through the marginal likelihood of the data (N2).

## 2026-12-12 — Latent-rate EM with a point-mass spike

With the spike as the atom `λ = ∞`, `E[λ_j | β_j = 0] = ∞`, so zeros are absorbing (S2). **Obstruction:** no reactivation is possible. Use ECME on the actual marginal likelihood, or a Lebesgue step with `w(0+) < ∞`.

## 2026-12-12 — Selecting with posterior inclusion probabilities from a grid NPMLE

The fitted atom at `∞` (0.05–0.19) does not estimate `1 − s/p`. Null mass migrates to large finite rates under grid refinement, and the inclusion rule selects every coordinate. Counting rates `≥ 10/σ` as null is unstable (0.6–200 Hamming errors). **Obstruction:** weak finite-sample identifiability of the boundary atom (N4). The spike-blind Lebesgue MAP is stable.

## 2026-12-12 — Dense-pilot oracle constraint for learned priors

Asking the NPMLE weight to satisfy `w(τ) ≥ nτ` (kill from a dense least-squares pilot) fails by a factor of 12–50 numerically. The learned prior kills through `w(0+)`. **Obstruction:** the dense-pilot constraint is the one-step Gamma gap regime (G5). The relevant constraint for MAP or EM from exact zeros is at `t = 0+`.

## 2026-12-13 — Reading the historical toy map as evidence of generic collapse (issue #26)

`toy_lambda_j_map.R` (glmNetAutoLambda) reported that the free-λ_j map is attracted to `(0, ∞)` "even when `xy` is moderately large".

**Obstruction:** the toy's signal case `xy = 2`, `x2 = 1`, `σ = 1` is exactly `z = 2`, the fold point of the map, and its start `(0.5, 1)` lies below the fold point in the competitive order. Collapse there is the predicted fold behaviour, not a generic property. With the same start, `z = 2.5` converges to `b₊ = 2` (`em-dynamics-proof.md` A6). Do not cite the toy as evidence of collapse for `z > 2`.

## 2026-12-13 — Historical σ-step with the L1 substitute (issue #26)

The single-λ note implements `σ² = (RSS + λσ‖β^{(k+1)}‖₁)/(n+p)`.

**Obstruction:** the L1 term equals the M-step quadratic term `Σ_j ω_j^{(k)}(β_j^{(k+1)})²` only at a fixed point. The iteration is therefore not EM, and no monotonicity argument applies to it. Use the exact quadratic term.

## 2026-12-14 — Learning the two-point L0 witness by EM (issue #32)

- **Attempt.** Learn the two-point witness `G_H = (1-q_H)δ_{1/H} + q_Hδ_H` by EM, hoping that `H → ∞` reaches the L0 limit (DI14).
- **Rate augmentation.** Augmenting the rates `λ_j` is degenerate. The supports `{1/H₀, H₀}` and `{1/H, H}` are disjoint for `H ≠ H₀`, so the M-step cannot move `H` (`rateAug_support_disjoint`).
- **Indicator ECM.** With indicator augmentation, `H` stayed at `1` at every iterate of every replication (§12), with roughly 40–43 false positives out of 45 nulls.
- **Obstruction (DI12–DI13).** Proper laws converging to L0 have `m_H(0) → 0`, so the marginal objective drops as `p log m_H(0)` when `H` grows. A monotone learner therefore never reaches the L0 limit.
- **Do not retry** without a learning rule that does not ascend this objective.

## 2026-12-14 — Design-free Gamma EM as an approximately invariant selector (issue #32)

- **Expectation.** The design-free joint Gamma–Exp EM, which keeps no design scale, would be approximately invariant.
- **Result.** It is not. Rescaling column `j` by `d` acts as the coordinate hyperparameter `H/d` (DI15), and large `d` forces selection (DI16).
- **Numerics.** Support changes 0.63 / 5.37 / 12.83 for `r = 0.3 / 1 / 2` (orthogonal design). A single rescaled null column is selected in 60% of runs at `d = 10` and in 100% at `d ≥ 1000`.
- **Obstruction.** A design-free hierarchy cannot distinguish a large coefficient from a large predictor scale.
