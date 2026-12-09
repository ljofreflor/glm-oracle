# Failed attempts and precise obstructions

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
`TendstoInDistribution` is still open, and the obstruction is measurability
of the data-dependent active-`B̂` certificate, not the `o_p(1)` gap.

## Deterministic `Tendsto` as `→ₚ`

`ExtremeValueMarker` is a real-sequence limit. Probabilistic EV requires
`ExtremeValueInProbability` (measure of deviation events → 0). Algebraic
EV identities alone do not prove Gaussian maxima converge in probability.
