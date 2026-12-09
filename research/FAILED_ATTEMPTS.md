# Failed attempts and precise obstructions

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
Remaining: uniqueness of the fixed point, measurability of the adaptive orbit, and full NPMLE. Re-estimation that keeps the decision slab is verified in `LearnOracleAdaptive`; it does not put `(H−L)²/(4n)` below `1`.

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
