# Conjectures

## C1. Existence of a proper hierarchical prior–learning pair (distribution-agnostic)

There exist a proper family $\mathcal P=\{\pi_\theta\}$ on positive Laplace rates and a well-posed data-driven rule $T$ such that, under explicit design and GLM regularity, the induced total-likelihood weights satisfy selection consistency and active-coefficient oracle normality without CV or externally prescribed $n$-dependent hyperparameters.

Status: **open for the full prior–learning → oracle pair**. The index-equivariant fast-grid posterior mean has separation probability tending to `0` and does not transfer centered `convSampleNpmle` (2026-12-10); that does not close C1. Closed subproblems (do not close C1):
- Finite-sample feasibility: `PriorFeasibility.admissible_nonempty`.
- ECME estimated-scale rule: `DataDrivenLearning.concreteLearningRule_emECME`.
- Near-gap NPMLE packaging + Lindsay/Carathéodory alignment:
  `concreteLearningRule_nonparametricMLE_nearGap`,
  `lindsay_aligned_with_momentImage_caratheodory_R2`.
- In-probability meeting of *true universal* scales under iid null pilots
  (compiled at `e21c41a`):
  `tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`.

**Precise remaining learning→oracle gap:** true-universal scale meeting
is not the full oracle. Closed half-steps (2026-12-09, Lip-free):
null `MeetsScales`∧pilotMax ⇒ soft-threshold `trueSupport` / univRef
`supportEq` in probability; nonempty support under noise pilot-error and
`βmin ≥ 3t` ⇒ one-shot `trueSupportEventRand` in probability
(`tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_iid`),
with a two-step weight re-evaluation at `βmin ≥ 4t`.
**All frozen-hyperparameter iterates** from `β⁽⁰⁾ = Z` recover support at
every finite step under `βmin ≥ 4t`
(`tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_emAllIter_iid`).
Active `φ(|β^{(k)}|)` stays in the selection-margin ball of `φ(|Z|)`.
Inactive `φ(0)` need not
(`inactive_zero_weight_not_mem_selectionMargin_ball`); support uses the
decision slab instead. `(κ+1)t < βmin` gives this iterate regime only for
`κ ≥ 3`.
**Active weight rate (2026-12-09):** universal `learnHyper` (`B = n t`,
`L = B/2`) has `φ(u)/√n` bounded below by half the slab ratio at every
magnitude, so no EM iterate tends to `0`
(`not_tendsto_learnHyper_emIter_weight_div_sqrt_zero`). The margin
`βmin ≥ 4t` only yields active-`B̂` ratios at most one third of the slab,
and the boundary `β ≡ 4t` does not tend to `0`
(`not_tendsto_four_scale_activeBhat_emIter_weight_div_sqrt_zero`).
Under a nonvanishing floor `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, and
`log(max(p,2))/√n → 0`, every active iterate of the frozen active-`B̂`
certificate satisfies `φ(|β^{(k)}|)/√n →ₚ 0`, uniformly in the iteration
index (`tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`).
**Active coefficients (2026-12-09):** for `k ≥ 1` the same floor transfers the
weight rate by the identity `√n |β^{(k)}−Z| = φ(|β^{(k−1)}|)/√n`. Magnitudes from
`|Z|` are antitone and at least `2t`, so the frozen orbit converges to a
fixed point without `(H−L)²/(4n)<1`
(`emCoefIter_tendsto_fixedPoint`). Both `√n |β^{(k)}−Z|` and
`|√n(β^{(k)}−β⁰)−√n ω|` tend to `0` in probability, uniformly in the
iteration and the active coordinate, and `√n ω_j` is exactly `N(0,1)`
(`sqrt_coord_hasLaw_stdNormal`). **Distributional limit proved:**
`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`
sends `√n (β^{(m)}_j − β⁰_j)` to `gaussianReal 0 1` for every iteration
schedule. The certificate is Borel (`measurable_estimatedActivePilotMin`).
**Inactive rate proved** for this frozen active-`B̂` pair (`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`): `min_{j ∉ S} φ(|β^{(m)}_j|)/√(n log p) →_p ∞` under the βmin floor, uniformly in the inactive coordinate and the iteration. For `p ≥ 2`, `inactiveRateDenom` is `√(n log p)`. The null model is not included: without an active pilot the floor is `t` and the ratio stays `Θ(1)`. **Adaptive re-estimation proved** (`LearnOracleAdaptive`): at each step
`learnHyperActiveCertificate` is rebuilt from `β^{(k)}` and the original pilot
`Z` is soft-thresholded. Every rebuild satisfies the decision slab
`κ n t ≤ φ(t)` and `φ(2t) ≤ n t`. The same `largeH` map still forces
`(H−L)²/(4n) > κ²(1+δ) log(max(p,2))/2`, hence `> 1` for large `p`
(`learnHyperActiveCertificate_gap_sq_div_four_n_gt`,
`eventually_emAdaptive_gap_gt_one`). Under `βmin ≥ 4t` and `|ω| ≤ t`, every
iterate recovers the true support
(`tendsto_prob_trueSupport_emAdaptive_betaMin_iid`). Under the additional
floor `βmin ≥ b0 > 0` and `t ≤ b0/4`, every active magnitude stays at least
`b0/2`, the active ratio is at most
`4(1+δ) log(max(p,2))/(b0 √n)`, and both
`φ/√n` and `|√n(β^{(k)}−β⁰)−√n ω|` tend to `0` in probability. The inactive
ratio is at least `κ (b0/2) √n / √log(max(p,2))` and tends to infinity in
probability
(`tendsto_prob_inactive_emAdaptive_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`).
**Adaptive coordinate CLT proved** (`LearnOracleAdaptiveLimit`): `learnHyperActiveCertificate` and `emAdaptiveIter` are Borel functions of the noise (`measurable_learnHyperActiveCertificate_along`, `measurable_emAdaptiveIter_along`). For every active coordinate and every iteration schedule, `√n (β^{(m)}_j − β⁰_j) →_d gaussianReal 0 1` (`tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`; a fixed iteration is `…_fixedIter_…`). The bridge is the same Slutsky argument on the laws on `ℝ`. It does not use `(H−L)²/(4n)<1`. **Population identification of an arbitrary finite Laplace-rate mixer is proved** (`arbitraryFiniteLaplaceMixer_identified`): two finitely supported positive-rate weights that induce the same marginal density `∑ w_λ (λ/2) exp(-λ|y|)` agree at every rate, and the slowest atom's mass is the exponential tail (`slowest_rate_mass_from_tail`). Sample NPMLE consistency in probability is proved conditionally on uniqueness of the population maximizer (`sampleMax_close_in_probability` / `tendsto_measureReal_exists_farSampleMax`): the outer measure of samples that admit a maximizer at `ℓ¹` distance at least `ε` tends to `0`. The finite `ℓ¹` net is `exists_simplexNet_l1`, and the strong laws are `ae_tendsto_empiricalLog` and `ae_tendsto_empiricalTrunc`. When the observations are drawn from a probability weight on the same grid, that uniqueness hypothesis is discharged (`popLogLik_eq_iff_l1On_eq_zero`, `tendsto_measureReal_exists_farSampleMax_of_wellSpecified`). For a general marginal it remains a hypothesis. A measurable selector `sampleNpmle` is an exact sample maximizer (`sampleNpmle_isSampleMax`). The event that this selector is at `ℓ¹` distance at least `ε` from the population maximizer is measurable, and its probability tends to `0` when that maximizer is unique (`tendsto_measureReal_sampleNpmle_far`; `tendsto_measureReal_sampleNpmle_far_of_wellSpecified` when the marginal is the finite mixture). The quadratic penalty is only a tie-break. The set of all far maximizers remains an outer measure. The Gaussian convolution of the marginal is identified (`NpmleGaussConv.arbitraryFiniteLaplaceMixer_gaussConv_identified`). Above a single component rate the convolved tail diverges (`tendsto_scaled_conv_above`), and above the slowest rate a nonnegative mixture with positive mass there diverges (`tendsto_scaled_gaussMixture_above`). The equicontinuity bound `empiricalLogAvg_abs_sub_le` does not use the non-integrable ratio `exp((λ_max−λ_min)|x|)`.
**Shifted orthogonal pilots (2026-12-09):** the centered convolution has barycenter `0`. At a coefficient `μ` the pilot is the translate, with barycenter `μ`, so the laws agree if and only if `μ = 0` (`shiftedPilotLaw_eq_centered_iff`). Equal shifted laws determine the coefficient and the weights (`shiftedPilotLaw_identifies`). The shifted population log-likelihood separates weights by `ℓ¹` (`shiftedPopLogLik_eq_iff`). Centering the sample by the true coefficient makes `convSampleNpmle` converge in probability under the shifted law (`shiftedSampleNpmle_close_in_probability`). Sample-mean centering of replicates of that one coefficient is proved (`NpmleGaussConvLocation.estimatedCenter_npmle_close_in_probability`). One self-centered observation is not the centered law, and pooling two distinct coefficients centers at their midpoint. A split pilot from later replicates of the same coefficient, disjoint from the held-out block, is proved (`NpmleGaussConvSplit.splitCenter_npmle_close_in_probability`, `heldOut_tendstoInDistribution_centered`). One fixed coordinate does not converge to the coefficient, and a pilot from a different coefficient shifts the limit law by `μ−μ′` (`oneCoord_not_consistent_location`, `crossHeldOut_limit_ne_centered`). A pilot converging to a constant `c ≠ μ`, dependent or not, does not restore the centered law of the single observation (`NpmleGaussConvForeign.foreignPilot_limit_eq_centered_iff`, `foreignPilot_not_tendstoInDistribution_centered`). An independent pilot does so if and only if it equals `μ` almost surely (`indepPilot_restores_centered_iff`). The orthogonal design still has no second replicate of a nonzero `β⁰_j`. Coordinates with coefficient `0` are the centered convolution: an injective enumeration of those coordinates makes `convSampleNpmle` converge in probability to the shared weights (`NpmleGaussConvInactive.zeroCoord_npmle_close_in_probability`). The posterior mean rate of those weights is the active soft-threshold penalty, and a positive selection margin makes the NPMLE penalty reproduce the true zero pattern in probability (`activeZeroPattern_zeroCoord_close_in_probability`). The active pilot is not recentered. Conditioning the zero coordinates on a slab is not this sample. A common threshold, including the inactive set of `putativeActiveSupport`, does not agree with that extraction: the probability of covering the first `n` zeros and excluding one nonzero coefficient tends to `0` (`commonThreshold_inactive_not_zeroExtract`), and the slab enumeration's disagreement does not tend to `0` (`slabSel_disagreement_not_tendsto_zero`). A shared antitone penalty, including `mixturePenalty` of one data-dependent probability weight (`mixturePenalty_antitone`, `mixturePenalty_inactive_not_zeroExtract`), and a monotone swap-invariant leave-one-out score, including `supArctan` (`looScore_inactive_not_zeroExtract`, `supArctanLoo_not_oneThreshold`), fail the same separation. A leave-one-out score dominated by a tight statistic fails without monotonicity or swap invariance (`tendsto_measureReal_looSep_of_tight`): `headMax` is monotone and not swap-invariant, while `signedGap` and bounded `asymArctan` are neither (`headMaxLoo_inactive_not_zeroExtract`, `signedGap_inactive_not_zeroExtract`, `asymArctan_inactive_not_zeroExtract`). An index-dependent posterior mean on a fixed finite rate grid, including a leave-one-out NPMLE weight, is at most the largest grid rate (`mixturePenalty_le_max`), so that separation lies in one fixed slab (`tendsto_measureReal_indexPenalty_sep`, `looNpmlePenalty_inactive_not_zeroExtract`). The neighbor-sign weight is not one shared penalty (`neighborSign_not_shared_penalty`). Letting that monotone swap-invariant score depend on `n` is the same pair obstruction (`tendsto_measureReal_looSep_param`). A window whose length tends to infinity is not dominated by any single real statistic (`growingHeadMax_not_looDominated`). For every fixed length the window maximum is not swap-invariant (`headMax_not_swapInvariant_of`), and its leave-one-out values are not one common threshold (`headMax_looThreshold_not_common_of`). Once `N n → ∞`, that leave-one-out maximum covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0`, both as a score and as the penalty `nScale * |x| ≤ looThreshold` (`tendsto_measureReal_growingHeadMaxLoo_sep`, `tendsto_measureReal_growingHeadMaxPenalty_sep`). The value at `jStar` is at least every absolute coordinate in `0, …, N n` except `jStar`, so exclusion forces those zeros below a fixed multiple of the active coordinate (`tendsto_measureReal_growingLower_exclude`, `tendsto_measureReal_zeroMax_lt_scaled`). The same maximum exceeds every fixed grid rate, so it is not a posterior mean on a fixed finite rate grid (`looHeadMax_gt_bound`, `headMaxLoo_not_mixturePenalty`). A posterior mean whose grid maximum is at most `nScale * M n`, with `M n + 2 ≤ log(n+1)/(2 λ_max)`, has separation probability tending to `0` (`logCapPosterior_inactive_not_zeroExtract`). One shared weight at each `n` remains antitone (`growingSharedPosterior_inactive_not_zeroExtract`). The Dirac posterior mean on `{1, nScale*(n+1)²(E|Y|+1)+1}` that uses the true active index does not (`fastCapPosterior_inactive_not_zeroExtract`); it is not an enumeration of inactive coordinates without that index. A penalty that is one function of the tested observation has separation probability tending to `0` on a fast grid (`tendsto_measureReal_sameValuePenalty_sep`, `fastOwnPosterior_inactive_not_zeroExtract`). It is not antitone and it exceeds every logarithmic cap. The oracle fast-cap is not this class (`fastCapPenalty_not_sameValuePenalty`). A weight that may read coordinates other than the tested index, and is not given `jStar`, remains open. These theorems do not show that every measurable readout fails.
Uniqueness of the fixed point is not claimed.
Gamma is benchmark only.

### C1 progress (2026-12-11): constructive witness in the orthogonal Gaussian model

The class of pairs (proper prior, learning rule) is **nonempty in the orthogonal Gaussian design with growing dimension**. The witness:
- prior: `λ_j | H ~ Gamma(a, rate 1/H)`, `H ~ Exp(c)`, with `a, c` fixed;
- learning rule: joint EM in `(β, H)` with `λ` latent, started at `(0, p/c)`.

Under `√(n log p) ≪ p ≪ n`, `|S| ≤ s`, `min_S |β⁰| ≥ b₀`, it gives:
- `P(Ŝ = S) → 1` at every iterate;
- `√n(β̂_S − β⁰_S) ⇒ N(0, I)` at any fixed iterate `≥ 2`.

This is formalized in LeanWiki (`GammaExpEMOracle.tendsto_prob_nullStart_oracle`, `GammaExpEMOracleCLT.tendsto_law_scaledActiveError`; issue #6).

Limits (analytic, not formalized):
- the same rule keeps persistent false positives for `p/√n → 0` (Theorem C);
- the global MAP is inconsistent for `a < 1/(2α−1)`, a strict inequality whose boundary is open (Theorem D).

### C1 progress (2026-12-11, issue #9): general fixed design

The witness extends to an arbitrary deterministic design `X` with the same learning rule and an exact weighted-LASSO β-step. The assumptions are:
- a restricted eigenvalue `φn` on `S`;
- column norms `≤ n`;
- strict sign-irrepresentability with margin `γ`;
- `√(n log p) ≪ p ≪ n`.

Under these assumptions, with probability tending to one:
- every exact null-start trajectory has support `S` at every iterate `m ≥ 1`;
- it is within `O(1/n)` of the restricted LS oracle at every `m ≥ 2`;
- the active law equals the oracle law in the limit.

This is formalized in LeanWiki PR #10, with the oracle Gaussian limit as an analytic hypothesis. Irrepresentability is needed only to **enter** the oracle region; **remaining** in it needs only the restricted eigenvalue.

C1 status:
- **open** for fixed `p`, which fails for this family;
- **open** for GLMs, where only monotonicity holds;
- **open** for designs violating irrepresentability at entry. There a persistent wrong configuration is observed numerically.

### C1 hyperparameters (2026-12-11, issue #9)

Within this family, only `H` is learnable:
- joint MAP learning of `c` or of `a` has no maximizer [F, LeanWiki PR #11];
- `c` is not consistently estimable by any method [A].

The constants `a` and `c` are fixed, independent of `n`, and untuned. Asking for a pair in which these constants are also learned is a **refinement of C1** and remains open.

## C1a. Finite-sample inverse feasibility (proved)

For all `0 < r < d` and `0 < B < A < ∞`, the set
`{π : w_π(r) ≥ A, w_π(d) ≤ B}` is nonempty. Two-point witnesses suffice.

Status: **proved** (`GlmOracle.PriorFeasibility.admissible_nonempty`).

## C1b. Divergence of upper support endpoints (proved, two-point + finite)

Along any sequence of two-point certificates, `Aₙ → ∞` forces `Hₙ → ∞`.
Finite discrete mixers satisfy `w ≤ max rate` (`FiniteMixer.finiteWeight_le_max`).

Status: **proved** (`PriorAsymptotics.tendsto_highRate_of_tendsto_inactiveTarget`;
`finiteWeight_le_max`). General-measure ess-sup version open. This does not establish lack of tightness, divergence of any particular moment, or escape of a positive amount of mass.

## C1c. Extreme points of `𝒜` (classical; formalization open)

Extreme measures of the two-constraint moment set are discrete with support
cardinality ≤ 3. This is Winkler (1988), *Math. Oper. Res.* 13:581–587, DOI 10.1287/moor.13.4.581 (metadata verified 2026-12-12; text not digested). By monotonicity of `w`, the oracle constraints over intervals reduce to exactly two linear moment constraints (`inverse-laplace-singular-proof.md` §5.1), so the theorem applies. Status: **classical result cited; Lean formalization open**.

## C1d. NPMLE learning rule (partial)

Under orthogonal Gaussian–Laplace margins, investigate whether a mixing MLE exists on finite positive rates and, under the relevant Lindsay hypotheses, admits a finite-support representative with at most the number of distinct coefficient-level observations.

Status: **partial**. Near-gap NPMLE tags inhabited
(`concreteLearningRule_nonparametricMLE_nearGap`); Lindsay packaging aligned with
moment-image Carathéodory ≤3
(`lindsay_aligned_with_momentImage_caratheodory_R2`); certificates meet estimated
scales; in-prob true-universal meeting under iid null pilots **proved**
(`tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`, HEAD `e21c41a`).
**Closed in `LearnOracleSupport`:** one-shot null / `βmin ≥ 3t` support,
frozen-`(L,H,q)` iterates at `βmin ≥ 4t`, active-`B̂` `φ/√n →ₚ 0`,
pathwise convergence of the orbit from `Z` without a global contraction,
the `o_p(1)` gap `|√n(β^{(k)}−β⁰)−√n ω|` under nonvanishing `βmin`
with `log p = o(√n)`, and the coordinate CLT
`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`, and the inactive rate `tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`.
**Adaptive `(L,H,q)` proved** in `LearnOracleAdaptive` for support, the
`b0/2` envelope, the coefficient gaps, and the inactive rate, without
`(H−L)²/(4n)<1`. **Adaptive `N(0,1)` limit proved** (`tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`). **Population identification of an arbitrary finite positive-rate Laplace mixture is proved** (`NpmleFiniteMixture.arbitraryFiniteLaplaceMixer_identified`, with the tail trichotomy `scaled_density_vanishes_below_slowest`, `slowest_rate_mass_from_tail`, `scaled_density_diverges_above_slowest`). **Sample NPMLE consistency on a well-specified finite grid is proved** (`NpmlePopulationUnique.sampleMax_close_in_probability_of_wellSpecified`): Gibbs' inequality makes the true weight the unique population maximizer in `ℓ¹`, and the outer measure of samples with a far maximizer tends to `0`. A selected maximizer converges in probability (`NpmleMeasurableSelector.sampleNpmle_close_in_probability_of_wellSpecified`). The set of all far maximizers is still an outer measure. The general-marginal theorem `sampleMax_close_in_probability` still assumes uniqueness. That hypothesis fails for the unconvolved criterion under the Gaussian convolution of the equal mixture on `{1, 3}` with variance `100`: `not_unique_popLogLik_maximizer_under_gaussConv` says the pure slow rate has strictly larger `popLogLik` than the true weight, so `sampleNpmle` is not sent to those pilot weights. **The convolved criterion is identified** (`NpmleGaussConvGibbs.convPopLogLik_eq_iff`): equal integrals of `log (finiteLaplaceGaussMixture)` under `laplaceGaussMixtureLaw` force `ℓ¹` distance `0`. The measurable selector `convSampleNpmle` converges in probability to the true weights under that law (`convSampleNpmle_close_in_probability_of_pilot`). That theorem samples i.i.d. from the centered convolution. **At a known coefficient the shifted law is identified** (`NpmleGaussConvShift.shiftedPilotLaw_identifies`): the barycenter is the coefficient (`shiftedPilot_mean_eq_coeff`), the centered law is recovered only at coefficient `0` (`shiftedPilotLaw_eq_centered_iff`), and `shiftedPopLogLik_eq_iff` separates the weights by `ℓ¹`. After centering the sample by that coefficient, `shiftedSampleNpmle_close_in_probability` sends `convSampleNpmle` to the weights. Sample-mean centering of i.i.d. replicates of one coefficient is proved (`estimatedCenter_npmle_close_in_probability`). One observation centered by itself is not the centered law (`one_observation_center_not_iid`). Pooling distinct nonzero `β⁰_j` centers at their midpoint (`center_at_pooled_barycenter_eq_centered_iff`) and the pooled sample mean does not converge to either coefficient. Split-sample centering by later replicates of the same coefficient is proved (`NpmleGaussConvSplit.splitCenter_npmle_close_in_probability`). A pilot converging to a constant other than that coefficient does not restore the centered law (`NpmleGaussConvForeign.foreignPilot_not_tendstoInDistribution_centered`), and an independent pilot does so only when it equals the coefficient (`indepPilot_restores_centered_iff`). The i.i.d. product of the wrong shift is not the centered sampling measure (`foreignPilot_blocks_centered_sample`). **Zero-coefficient recovery is proved** (`NpmleGaussConvInactive.zeroCoord_npmle_close_in_probability`): the pushforward of an injective enumeration of true zeros is the centered sample, and `convSampleNpmle` converges in probability to the shared weights. The same weights enter the active soft-threshold as `mixturePenalty`, and `activeZeroPattern_zeroCoord_close_in_probability` reproduces the zero pattern in probability when the true selection margin is positive. The pilot is not recentered. A slab-conditional law is not the centered sample (`threshold_sample_not_centered`), and the probability that every extracted zero lies in a fixed slab tends to `0`. Selection agreement with the true zero extraction is a hypothesis, not a theorem for an estimated inactive set. The decision-slab bounds for a general finite mixer remain open. Identification of the Gaussian-convolved pilot kernel is proved (`NpmleGaussConv`); the equicontinuity modulus `empiricalLogAvg_abs_sub_le` is proved and is not an integrable-ratio majorant. Above one component rate the convolved density diverges (`scaled_gaussConv_diverges_above_rate`), and above the slowest rate so does a nonnegative mixture with positive mass there (`scaled_gaussMixture_diverges_above_slowest`). Also open: boundary attainment at infinite rates; misspecification. Winkler
extreme-point theorem for measures remains **open** (PDF blocked).

## C2. Candidate dimensionality learning window

For fixed support size $s$ and $p_n\asymp n^\alpha$, the regime
$$
\sqrt{n\log p_n}\ll p_n\ll n
\quad\bigl(\tfrac12<\alpha<1\bigr)
$$
is nonempty for at least one admissible $(\mathcal P,T)$ yielding oracle properties.

Status: **research hypothesis**. Not a theorem. Need sufficient conditions, necessary conditions, counterexamples.

## C3. Dimensionality as information for shared hyperparameters

As $p_n\to\infty$, information about shared $\theta$ (and/or the mixing distribution) can increase even when information about each individual $\beta_j$ does not, under models that do **not** treat $\widehat\beta_j$ as i.i.d. draws from the prior.

Status: **open**. Distinguish information about $\beta_j$, $\lambda_j$, $\theta$, assignments, and the mixing law.

## C4. Two-Laplace mixture ECM scale (optional benchmark)

For a two-component Laplace-rate mixture with Gamma hyperprior ECM on $\lambda_H$, if responsibilities on a $\Theta(p_n)$-sized inactive set stay bounded away from zero and the ECM denominator remains $O_p(1)$, then $\lambda_H=\Theta_p(p_n)$. Combined with inactive HD rates $\sqrt{n\log p_n}$, the matching condition $p_n/\sqrt{n\log p_n}\to\infty$ is then natural — **necessity and sufficiency for this learning rule are unproved**.

Status: **open**. Responsibility obstruction (large $\lambda_H$ mis-assigning small pilots to $\lambda_L$) must be analyzed; do not assume correct support to prove correct support.

## C5. HD weight rates (candidate sufficient, not universal necessary)

Under total-likelihood normalization and suitable score concentration / design:
$$
\max_{j\in S_n}\frac{\widehat\lambda_{n,j}}{\sqrt n}\to_p 0,\qquad
\min_{j\notin S_n}\frac{\widehat\lambda_{n,j}}{\sqrt{n\log p_n}}\to_p\infty.
$$
These must be derived from $(\mathcal P,T)$, not imposed externally.

Status: **partial**. The active half
`max_{j ∈ S} φ(|β^{(k)}_j|)/√n →ₚ 0` is verified for frozen active-`B̂`
iterates when `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, `δ > 0`, and
`log(max(p,2))/√n → 0`
(`tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`),
uniformly in the iteration index. Universal `learnHyper` fails that limit
at every magnitude. `βmin ≥ 4t` alone fails it
(`not_tendsto_four_scale_activeBhat_emIter_weight_div_sqrt_zero`).
The same identity moves that rate onto the coefficients:
`√n |β^{(k)}−Z| →ₚ 0` and `|√n(β^{(k)}−β⁰)−√n ω| →ₚ 0`
(`tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor`).
That gap is packaged as convergence in distribution:
`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`
sends `√n (β^{(m)}_j − β⁰_j)` to `gaussianReal 0 1` for every iteration
schedule. The inactive half
`min_{j ∉ S} λ̂_{n,j} / √(n log p_n) →ₚ ∞` is proved for this same frozen
active-`B̂` certificate under the βmin floor
(`tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`,
`inactiveRateDenom_eq_sqrt_n_log`). The weight is at least
`κ n (b0 − t)` on the pilot-error event once `t ≤ b0/2`, because
`inactivePilotFloor` includes the active pilot. The universal slab
`κ n t` is only `κ √(2(1+δ))` after the same normalization and does not
diverge. The empty-support model is not this theorem. The same two limits
hold when `(L,H,q)` is rebuilt from `β^{(k)}` and the original pilot is
soft-thresholded (`LearnOracleAdaptive`):
`tendsto_prob_active_emAdaptive_weight_div_sqrt_zero_of_betaMin_floor` and
`tendsto_prob_inactive_emAdaptive_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`,
under `βmin ≥ b0 > 0` and `t ≤ b0/4`. The active envelope is
`4(1+δ) log(max(p,2))/(b0 √n)` because the rebuilt target uses the
`b0/2` magnitude floor. The same floor sends
`√n (β^{(m)}_j − β⁰_j)` to `gaussianReal 0 1` in distribution
(`tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`).
`βmin ≥ 4t` alone still does not send `φ/√n` to `0`.
Fixed-`p` Johnson C.2
in LeanWiki does not supply the high-dimensional inactive rate.

## C6. Endogenous freezing and oracle transfer

### C6a. EM fixed-point representation (proved, pathwise)

Convergent exact M-steps satisfy a weighted-abs problem at the limit weights.
Status: **proved** (`EmArgminClosed.isWeightedAbsMin_of_tendsto`).
Does **not** imply statistical exogeneity.

### C6b. Orthogonal Lipschitz / support stability (proved)

`|B(λ)−B(μ)| ≤ |λ−μ|/n`; support preserved under strict selection margins.
Status: **proved** (`WeightedLassoStability`).

### C6c. Beta-min with endogenous weights (proved, orthogonal deterministic)

`|β⁰| > λ̂/n + |Z−β⁰|` implies no false negative.
Status: **proved** (`BetaMin.no_false_neg_of_beta_min`). Probabilistic GLM version open.

### C6d. Uniform oracle over admissible weight region (partial)

Deterministic core: `AdmissibleWeightRegion` preserves support without
`λ̂→λ*`. Filter packaging: `Tendsto` ⇒ eventual membership.
**Probabilistic packaging proved:**
`P(region)→1 ⇒ P(support eq)→1`
(`OracleTransferMeasure.tendsto_prob_supportEq_of_tendsto_prob_admissible`).
Indexed packaging and true-support transfer are available via
`IndexedSoftThresholdExperimentGrows` /
`EmWeightConcentrationGoalInProb`. Null, nonempty-support, constant
misspecification, pilot-inflated, and shape-normalized two-point iid
Gaussian inhabitations are **proved**
(`emWeightConcentrationGoalInProb_null_iid`;
`emWeightConcentrationGoalInProb_betaMin_iid`;
`emWeightConcentrationGoalInProb_misspec_iid`;
`emWeightConcentrationGoalInProb_dataDep_iid`;
`emWeightConcentrationGoalInProb_twoPoint_iid` under `noiseScaleFitsLip`).
Near-gap / scale-learned EmWeight inhabitations and true-universal near-gap
meeting close *pieces* of concentration. `LearnOracleSupport` now also
closes one-shot soft-threshold `trueSupport` for the empty support and,
under `βmin ≥ 3t`, for nonempty support (`learnHyper` / active-`B̂`
certificates), plus a two-step re-evaluation at `βmin ≥ 4t`, plus
every frozen-`(L,H,q)` iterate from `β⁽⁰⁾ = Z` at that same margin
(`emIterate_support_iff_of_weightBounds_of_pilotError_betaMin`). They do
**not** close C6d’s full oracle transfer for a general learned mixer.
The decision slab only controls `φ ≤ n t`, and `√n · t` does not tend to 0.
The active weight rate `φ(|β^{(k)}|)/√n →ₚ 0` is verified for the frozen
active-`B̂` certificate when `βmin` is bounded below by a positive constant
and `log p = o(√n)` with `p → ∞`. For `k ≥ 1` that rate is the coefficient gap:
`|√n(β^{(k)}−β⁰)−√n ω| = φ(|β^{(k−1)}|)/√n →ₚ 0`, and `√n ω_j` has law
`gaussianReal 0 1`. That sum converges in distribution to the same law
(`tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`),
for every iteration schedule. Uniqueness of the fixed point is not claimed.
Re-estimating `(L,H,q)` from later coefficients is verified for support,
the `o_p(1)` gaps, and the inactive rate (`LearnOracleAdaptive`); the
distributional limit of the adaptive orbit is proved (`tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`). The selection-margin ball around `φ(|Z|)`
contains the active iterate weights and does not contain every inactive
`φ(0)`. Pathwise `EmWeightConcentrationGoal` is over-strong for
unbounded Gaussian pilots (P0 correction). Soft-threshold support equality with
an arbitrary reference is **not** oracle recovery of `Sₙ`. Fixed-`Z`
algorithmic path closed by
`EmIterateSupport.eventually_support_eq_of_emCoord_contraction`.

### C6e. Hierarchical EM local contractivity (partial)

Fixed-pilot orthogonal coordinate map is Lipschitz with constant
`(H−L)²/(4n)`, a contraction when that constant is `<1`, and Banach
convergence of iterates (`EmContractivity.tendsto_emCoord_iterate`).
ECM lag coupling `(β,t)` (weight at pilot `t`) is Lipschitz / contractive
with constant `(H−L)²/(2n)` (`EmCouple`). Adaptive near-gap A-window majorant
contraction / cone MapsTo / uniqueness-and-decay *assuming* a cone fixed point
were compiled before dirty cone-existence edits (`e21c41a` lineage;
`adaptiveNearGapAWindowMajorant`, truncated-cone helpers).
**Verified (2026-12-09; `lake env lean` + `#print axioms`):** frozen-θ
`emCoupleTwoPoint_abs_eq_emCoord`, `emCoordLip_lt_one_of_emCoupleLip_lt_one`,
`existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone`,
`truncatedConeFixedPointExistenceObligation_holds` (std axioms only).
**Verified (2026-12-09 Path EmCoupleLearned):** adaptive
`existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone` /
`_of_pilotMax_bound` /
`adaptiveTruncatedConeFixedPointExistenceObligation_holds`
(`AxiomAuditEmCoupleLearned`; std axioms only).
Full learned `(β,θ)` with `θ=(L,H,q)` window-free Lip remains **open**.
Support recovery for the frozen coordinate iteration under `βmin ≥ 4t` does
not use this contraction (`LearnOracleSupport.emIterate_support_iff_of_weightBounds_of_pilotError_betaMin`).
Convergence of the orbit started at the pilot does not use it either:
magnitudes are antitone and bounded below, so
`emCoefIter_tendsto_fixedPoint` produces a fixed point without
`(H−L)²/(4n)<1`. Uniqueness of that fixed point is not claimed, and the
Banach route remains unavailable at oracle-scale `H`.
The global Lipschitz bound is sufficient only; it can conflict with oracle-scale
rate gaps. Local contraction using tilted variance and inactive KKT slack is an
open extension.

### C6f. Prior sensitivity from `w' = −Var` (proved, two-point)

`Var ≤ (H−L)²/4` ⇒ Lipschitz constant of EM weights; coefficient error `ε`
stays inside margin `Δ` when `((H−L)²/4)ε < Δ`, equivalently
`|H−L| < 2√(Δ/ε)` (`rate_gap_lt_of_stability_budget`).
Status: **proved** (two-point Lipschitz; finite-mixer
`FiniteWeightDeriv.finiteWeight_lipschitz` via Popoviciu).
The rate-gap budget is a sufficient certificate, not a necessary prior restriction. General (non-finite) measure `w'=−Var` still open.


## C7. Monotone endogenous sparsification (partial)

### C7a. Exact deletion cost and generalized EM acceptance

Let $q_k=f_n+\sum_jw_j^{(k)}|\beta_j|$ be the negative auxiliary objective for the coefficient block, $u_k$ an exact minimizer, and $G_k=q_k(\beta^{(k)})-q_k(u_k)$. Let $P_J$ set coordinates in $J$ to zero.

Identity for differentiable convex $f_n$ under weighted-LASSO KKT:

$$
q_k(P_Ju_k)-q_k(u_k)=D_{f_n}(P_Ju_k,u_k).
$$

Acceptance budget $D_{f_n}(P_Ju_k,u_k)\le G_k$ yields GEM monotonicity with a common E-step. Orthogonal Gaussian cost: $n\sum_{j\in J}|u_{k,j}|^2/2$.

Status: **proved** (`BregmanDeletion.weightedAbs_deletion_eq_bregman`,
`orthogonal_deletion_cost`,
`MonotoneThresholding.gem_nondecreasing_of_accepted`). No extra L0 penalty
or permanent coordinate exclusion.

### C7b. Maximum-cardinality deletion and endogenous cutoff

For orthogonal equal-norm columns, deleting the cheapest nonzero coordinates (in increasing absolute magnitude) yields a maximum-cardinality feasible deletion set under the budget. Resolve ties and distinguish a subset rule from a pure scalar threshold. In nonorthogonal designs, cross terms can invalidate the greedy solution.

Status: **proved** for orthogonal equal-norm greedy exchange
(`GreedyCardinality.MaxCardinalityGreedyGoal_holds`). Nonorthogonal
optimality of magnitude ordering remains open. The cutoff is determined by
the auxiliary objective, not by the unknown true beta-min.

**Budget window (issue #41).** Under separation at some level, the endogenous
rule deletes exactly the inactive set iff `C_I ≤ G < C_I + (n/2) min_S u²`.
Above the window it deletes a true signal; below it, it leaves inactive
coordinates. Always `(n/2) b̂² ≤ G`, so `G_k → 0` forces `b̂_k → 0`. From the pilot
start, `G_0 ≥ Σ_{zeroed}(n/2)Z_j² + Σ_{kept} w_j²/(2n)`, and the greedy rule
over-deletes once `n β_min² ≲ p √(log p)`. Proofs and numerics are in
`research/endogenous-budget-window-proof.md`. The deterministic parts are formalized in
LeanWiki (`EndogenousBudgetWindow`, `PilotBudgetWindow`; PR #56, CI green, registry entry after merge).
Over-deletion with probability → 1 is formalized at the weaker rate
`n β_min² ≤ c₀ (p − s)/2` (`PilotOverdeletionGaussian.tendsto_prob_not_pilotSeparates_iid`,
`c₀ = P(|N(0,1)| ≥ 1)`). The sharp `p √(log p)` transition is analytic only. **Consequence: greedy
maximum-cardinality deletion is not oracle-compatible in high dimension.** The
deletion count must be capped by a statistical threshold.

### C7c. Sufficient improvement and asymptotic exactness

If $F_n$ is bounded above and every accepted update preserves a fraction $\eta>0$ of the full M-step gain, investigate $\sum_kG_k<\infty$, vanishing deletion cost, vanishing optimization error and stationary accumulation points. Under curvature, study the distance from the exact M-step. With convergence and suitable continuity, establish frozen-weight fixed-point equivalence for approximate M-steps.

Status: **partial**. Telescoping / `G_k→0` and approximate M-step closedness
**proved** (`eta_sum_G_le_telescope`, `summableImprovement_of_telescope`,
`isWeightedAbsMin_of_tendsto_approx`). Analyze $\eta=0$ separately;
monotonicity alone does not guarantee stationarity. Full-iterate
convergence and global optimality require additional arguments.

### C7d. Statistical effect and inherited impossibility

Can thresholded GEM enlarge the basin of oracle-compatible solutions or improve finite-sample support recovery? If it converges to an original-objective stationary point, the original KKT constraints still apply. Under orthogonal unit-variance Gaussian design, a deterministic weight bound $M_n$ gives the candidate bound

$$
P(\widehat S_n=S_n)\le[2\Phi(M_n/\sqrt n)-1]^{p_n-s_n}.
$$

Status: **partial**. Deterministic inactive pilot bound and thresholded-limit
inheritance **proved**
(`BoundedWeightImpossibility.exact_support_requires_inactive_pilots_le`).
Gaussian product-law packaging (`InactiveGaussianLawGoal_holds`) **proved**
under independent inactive `N(0,1/n)` laws (`HasLaw` + `iIndepFun`).
Executed homogeneous-weight sims show monotone GEM can over-delete;
post-convergence thresholding / adaptive LASSO can fare better on that
design. Issue #41 explains this: the pilot budget lies above the C7b window
whenever `p √(log p) ≳ n β_min²` (`n = 80`, `p = 30` there). Separate intermediate recovery, stopped estimators, post-processed
estimators and converged stationary solutions.

## C8. Beta-min, local stability and finite-sample recovery region

Investigate the detection boundary when rates are endogenous, including uniform pilot error, random KKT margins and local tilted variance. For the thresholded update, exact selection at an iteration requires a cutoff separating inactive and active magnitudes, with enough improvement budget to delete the inactive set. Study whether that property follows from an actual learning and thresholding rule, rather than from access to the true support.

Characterize recovery probability across $(n,p_n,s_n,\beta_{\min,n})$, design, noise, prior, learning algorithm and stopping criterion. Test whether monotone sparsification enlarges the region of reliable support recovery or only changes the trajectory. Compare with fixed-weight impossibility and the one-step mixture responsibility obstruction.

Status: **partial**. Deterministic endogenous separation ⇒ hard-threshold
support **proved** (`EndogenousBetaMin.hardThreshold_support_eq_of_separation`);
statistical `EndogenousSeparationGoal` and local tilted-variance certificates
are available but full probabilistic recovery regions remain **open**.
Empirical evidence is not an asymptotic theorem. For the greedy endogenous
rule from the pilot start (issue #41), the recovery region is analytically
`n β_min² ≫ p √(log p) + s log p`. Outside it the rule deletes a true signal
with probability tending to one.


## C9. Noise-calibrated monotone GEM and strong selection

A statistically calibrated deletion threshold (Donoho–Johnstone / restricted-design error bounds) combined with the objective-based deletion budget may enable exact support identification along the EM trajectory without adding an L0 penalty.

### C9a. Conditional noise and beta-min certificate

In orthogonal Gaussian regression with known variance, let $t_n=\sigma\sqrt{2\log(2p_n/\delta_n)/n}$ and use total likelihood normalization. On the event $\max_j|Z_j-\beta_j^0|\le t_n$, if $\beta_{\min,n}>2t_n+\sigma^2\max_{j\in S_n}w_j^{(k)}/n$, all active M-step coefficients exceed $t_n$ and all inactive coefficients are at most $t_n$. If the full candidate deletion set also satisfies the common-E-step budget, exact support follows at that iteration.

Status: **deterministic certificate + iid Gaussian statistical inhabitation proved** (`exactSupportSeparation_of_uniform_pilot_error`; `endogenousSeparationGoalIndexed_iid_of_betaMin_margin` under eventual `βmin>2tₙ`). Deterministic and in-probability deletion-budget / GEM coupling under separation are **proved** (`monotoneDeletionCertificate_of_separation_budget`; `tendsto_prob_monotoneDeletion_iid_of_betaMin_budget` under pathwise univ budget ≥ `(n/2)·p·t²`). Endogenous iteration-dependent budgets and fixed-`Ω` packaging for non-product models remain open. At the pilot step the budget hypothesis is no longer needed. If `|Z_j| ≤ 2 w_j/n` on the inactive set (for example `w_j ≥ n t_n/2` on the uniform pilot-error event), the pilot budget pays the full inactive deletion cost. Hence deleting the eligible inactive set is GEM-acceptable for any threshold `b` (`PilotBudgetWindow.inactiveCost_le_improvementBudget_pilot`, `monotoneDeletionCertificate_pilot`, issue #41). The statistical threshold is not the true beta-min. No independence of learned weights and the data is required.

### C9b. Weak and strong statistical selection

Construct an actual data-driven thresholded EM/ECM and output rule (stopping index or converged estimator) satisfying $P(\widehat S_n=S_n)\to1$. Investigate summable failure bounds on a common probability space, which would imply eventual exact support almost surely by the first Borel–Cantelli lemma.

Status: **open**. Control all error events, not only Gaussian noise. In particular, prove availability of the deletion budget and stability or justified stopping. A monotone stationary limit cannot evade the original-objective KKT obstruction. Contrast almost-sure statistical selection with finite support identification during iterations for fixed data. Compare against TISP, IHT, thresholded LASSO and exact Gaussian sequence recovery boundaries.


## C10. Intrinsic hierarchical thresholding (priority)

**Structural result:** the ordinary latent positive Laplace-rate augmentation (`c≡0` / `g=0`) produces only weighted-L1 M-steps: the intrinsic hard/soft map collapses to soft-thresholding (`intrinsicHardSoft_eq_softCandidate_of_g_zero`). A positive hard gap requires a nontrivial activation weight `g>0`.

**Representation witness:** a proper mixed-measure conditional law proportional to $\exp[-\lambda|b|-c1_{\{b\ne0\}}]$ on $\delta_0+db$, with $\lambda>0,c\ge0$, has normalization $1+2e^{-c}/\lambda$ (**proved**: `MixedMeasureHierarchy.mixedNorm_eq`). Mixing over $(\lambda,c)$ and taking the E-step over these common-support latent variables gives an exact auxiliary weighted-L1 plus weighted-L0 structure. In orthogonal Gaussian regression ($a=n/\sigma^2$), its threshold is $w/a+\sqrt{2g/a}$, with $w=E_k\lambda$ and $g=E_kc$; the exact M-step globally minimizes the mixed objective / maximizes auxiliary Q (**proved**: `isMinOn_intrinsicHardSoft`, `isMaxOn_auxiliary_of_intrinsicHardSoft`). Status: algebraic witness + coefficient M-step **proved**; finite `(λ,c)` observed-likelihood EM mono **proved** (`MixedMeasureEM.observedLogLik_mono_of_intrinsicHardSoft_mstep`); truncated Finset-support variational mono **proved** (`variational_mono_of_intrinsicHardSoft_finset_support`); continuous/general-measure exact observed mono, reference-measure dependence, integrability, reactivation, and hyperparameter estimation remain open.

**Alternative continuous representation:** investigate the exact marginal coordinate threshold $\inf_{t>0}\{t/2+(\phi_\pi(t)-\phi_\pi(0))/(at)\}$ and positive-gap behavior, where $\phi_\pi=-\log p_\pi$ and $p_\pi(0)$ is finite and positive. Distinguish marginal coordinate/ECME maximization from the ordinary EM M-step.

**Central open conjecture:** a proper hierarchy and well-posed data-driven learning/augmentation pair produces an intrinsic threshold between noise and signal, achieves support recovery in probability or almost surely (under appropriate sampling and summable failures), and retains active oracle asymptotic normality without CV or imposed sample-size-dependent tuning. No prior family or threshold function is prescribed as the solution. See RQ8 for details. Audit overlap with EMVS and Spike-and-Slab LASSO before claiming originality.

## C11. Posterior propriety of the improper a = 0 hierarchy (resolved; Lean merged at LeanWiki `257949a`, PR #18)

The model is `y | β ~ N(Xβ, I)`, `β_j | λ_j ~ Laplace(λ_j)`, `π(dλ_j | H) = λ_j⁻¹e^{−λ_j/H}dλ_j` and `H ~ Exp(c)`.

**Statement:** the posterior is proper ⟺ every column of `X` is nonzero. No condition on `n`, `p` or rank is needed.

**Corollary:** hyperpriors on `H` with infinite mass on `(1, ∞)` give infinite evidence. See `research/highdim-em-improper-proof.md` §5.

The GLM analogue is open (THEOREMS P5).

## C12-E. Entry without irrepresentability when p ≫ n (open)

Renamed from C12 on 2026-12-13, because the inverse-prior section below also used C12 (its sub-items C12a–C12d keep their names).

**Question:** is there a tuning-free initialization or first step under which the hierarchical EM enters the oracle region under a restricted eigenvalue condition alone, with no irrepresentable condition?

**Known so far:**
- Invariance holds without irrepresentability (THEOREMS H3).
- Entry from `(0, L)` and from the intrinsic start needs strict sign-irrepresentability, because the first step is a LASSO.
- Every active coordinate missed at the first step stays at zero, because the off-support weights grow to `≈ (a+1)p/c`.

**Candidate first steps:**
- screening by `|X_jᵀy|` followed by restricted least squares;
- a thresholded LASSO;
- a non-convex (GDP-weighted) first step from a small `H`.

## C12. Inverse prior structure: what is forced (issue #22, 2026-12-12)

Analytic results in `inverse-laplace-singular-proof.md`. Lean: LeanWiki PRs #25 and #26, merged as `2239c30` and `427c2cf`, and LeanWiki PR #28, merged as `7844d80`, for N5–N7. See `THEOREMS.md`, rows I1–N9.

- **Resolved (analytic).**
  - The EM weight determines the rate law up to the spike weight (I1–I3).
  - Admissibility holds iff `exp(−∫w)` is completely monotone and integrable.
  - A singular component is never necessary for `w`-based or Lebesgue-penalized estimators (V4). It is necessary for posterior-probability rules (V5).
  - L0 activation costs arise as limits of penalties without a spike in the rate law (J1–J3).
  - Gamma never produces a jump (G3).
- **C12a (refuted numerically, for the exact NPMLE; issue #24).** The conjecture was learning to feasibility in the exact-zero form. In the sequence model with `τ = √(2 log p / n)` and `b₀ ≥ (2+δ)τ`, the NPMLE `π̂` on `[0,∞]` should satisfy, with probability → 1:
  - `w_π̂(0+) ≥ (1+δ) nτ`;
  - `w_π̂(b₀ − τ) = o(√n)`.

  Status:
  - The "margin 15–19" reported in §8 came from EM stopped at a Lindsay gradient of `1 + 10⁻⁵`, with residual mass at the grid top `100/σ` (§8.1).
  - At the converged NPMLE the first condition fails on the event `Q(π̂) ≤ 0`, which has non-vanishing probability (N6–N8). There the null mass sits on the atom at `∞`, which `w` cannot see, and `w_π̂(0+)/(nτ) ≈ 0.03`.
  - The mechanism is analytic (N5–N7); the probability of the failure event is numerical (N8).
- **C12b (refuted numerically).** Exact selection by the spike-blind Lebesgue MAP with the learned penalty fails on `{Q(π̂) ≤ 0}`: LMAP keeps ≈ `p − s` coordinates (§8.1). At the converged NPMLE, LMAP is dense in 32 of 33 data sets with `Q ≤ 0` and in none of 27 with `Q > 0`. The earlier "0–0.1 Hamming errors" is an optimization artifact.
- **C12d (open; new smallest obstacle).** Stable selection by the compactified PIP, which includes `j` iff `P_π̂(λ_j < nτ | z_j) > 1/2`. In the sequence model with `b₀ ≥ (2+δ)τ`, does it select exactly with probability → 1?
  - It is a weakly continuous functional of `π̂` on `[0,∞]` (N9), so the NPMLE's weak consistency applies to it, unlike `w(0+)`.
  - Numerics (§8.1): its errors do not change across grid tops and initializations. In every fit it makes at most 3 false positives and no false negatives, and it is exact in 50–80% of the data sets at `n = 400`.
  - The missing pieces are a uniform-in-`p` weak-approximation rate for `π̂` near the boundary and the calibration `Λ = nτ`.
- **C12c (open).** A rate for the identification of the spike weight `ω` by the NPMLE. Numerics suggest that it is too slow to be useful at `n = 400` (N4).

## C13. Endogenous coordinatewise EM: dynamics and selection (issue #26, 2026-12-13)

Analytic source: `em-dynamics-proof.md`. Lean: LeanWiki PR #30 (issue #29), merged as `4165255`. See `THEOREMS.md`, rows E0–E10 (formerly D0–D10).

- **C13a (refuted analytically).** The conjecture was that the free-λ_j EM is selection consistent (O-TM-lambda-i, item 1).
  - **Scope of the refutation:** orthogonal design, known σ, least-squares start.
  - **Mechanism:** the limit selector is `|Z_j| > 2σ/√n`, which includes each null with probability 4.55% for every `n` and `p`. Hence `P(Ŝ = S*) ≤ 0.9545^{p−s}`, and consistency fails for every `p > s` (E9).
  - **Why:** the threshold `2` is the fold bifurcation of the per-coordinate EM map. It equals the existence threshold of interior critical points of the profile log penalty (E1–E4). No hyperparameter pools information across coordinates.
- **C13b (proved analytically).** Oracle normality of the active block holds for fixed `β_j ≠ 0`: `b₊(z) = z − 1/z + O(z⁻³)` (E9).
- **C13c (open).** Convergence of the coupled `(β, σ, λ)` EM with σ estimated, and its limit.
  - **Status:** the limit equation for `σ̂/σ` (E10) assumes convergence.
  - **Question:** is the coupled map monotone for some order?
  - **Numerical observation:** σ̂ is biased low, and the dispersion degenerates as `p/n → 1`.
- **C13d (open).** Non-orthogonal Gaussian designs.
  - The coordinatewise reduction fails.
  - **Question:** does the fold persist in a working statistic, for example the partial-residual score `z_j = √n|x_jᵀr_{−j}|/(σ‖x_j‖)`?
  - **Question:** do the order-theoretic arguments survive when the β-step couples coordinates?
- **C13e (deferred, P2).** GLM extension. Separate the exact M-step, ECM, generalized EM and the single IRLS step.

**Smallest obstacle** for a learned selector with consistent selection: aggregation across coordinates. Within this hierarchy the individual rates cannot implement a multiplicity-dependent threshold, and the shared rate sweeps the path toward collapse when the signal energy is small (`mean z² < 4`).

Per the directive, no new prior is introduced in this iteration.

## C14. Which scale laws `G` give an oracle EM-LASSO (issue #28, 2026-12-13)

Analytic source: `scale-family-oracle-proof.md`. Lean: LeanWiki PR #32 (issue #31), merged as `c7ca66a`. See `THEOREMS.md`, rows SF1–SF17.

Setting: `λ_j = H U_j`, `U_j ~ G` iid, `H ~ Exp(c)`, orthogonal design, EM jointly in `(β, H)`, universal start `(0, nτ_n/R)`.

- **C14a (proved analytically; Lean pending).** Sufficient: `E_G U² < ∞` and `A = sup_x x E_x[U] < ∞`. Then the trajectory is oracle for `β_min ≥ (1+ε)τ_n` under `√(n log p) = o(p)`. On the class `g = Cu^{a−1}e^{−V}` with `V′ ≥ 0`, `A = a+1`.
- **C14b (proved analytically).** Necessary for this start:
  - `E_G U² < ∞`;
  - `inf supp G = 0`;
  - `G` non-degenerate;
  - at EM fixed points, `Rp/c ≳ √(2n log p)`.
- **C14c (open; the smallest obstacle).** Laws with `R < ∞`, `inf supp G = 0` and unbounded tail index `L_G(x) = x E_x[U]` (lognormal type).
  - **Conjecture:** the trajectory is oracle at the minimal beta-min `(1+ε)τ_n` iff `L_G(x) = o(√log x)`.
  - **Sufficiency sketch:** Theorem 4.1 with `A = A_{n,p} = sup_{x ≤ x_max} L_G(x)`.
  - **Missing:** a lower bound on the active bias when `L_G` grows, which needs `H` to reach order `p/c` along the trajectory.
- **C14d (open).** Non-orthogonal designs.
  - The orthogonal theorem transfers through the region/PDW argument of THEOREMS T4/H3.
  - The obstruction is the first step, a weighted LASSO from `β = 0`. It needs sign-irrepresentability, as in C12-E.
- **C14e (resolved negatively).** "Positive dependence between rates ⇒ oracle" is false. The degenerate `G` (Corr = 1) and Pareto are counterexamples. Frozen `H` (Corr = 0) is oracle.

**What the answer does not provide.** The start `H⁰ = nτ_n/R` is the universal threshold, a deterministic `(n,p)`-calibrated choice. At equilibrium `H ≈ p/c`, so `c` acts as a hidden scale. The hierarchy does not learn the regularization level from the data.

## C15. Affine-equivariant hierarchical EM-LASSO (issue #30, 2026-12-13)

Analytic source: `affine-equivariance-proof.md`. Lean: LeanWiki issue #33, PR #34, merged as `9db2f15`; main CI run 49176410034 passed. See `THEOREMS.md`, rows AF1–AF16.

Setting:
- coordinatewise affine group `X' = XD + 1bᵀ`, with `d_j ≠ 0`;
- unpenalized intercept;
- intrinsic rates `λ_j = s_j(X) r_j`, with `r_j = H U_j`;
- EM jointly in `(β₀, β, H)`.

- **C15a (proved; FORMALLY_VERIFIED at LeanWiki `9db2f15`).** Selected-trajectory equivariance.
  - Assumptions:
    - the rate law is equivariant;
    - E-step on intrinsic rates;
    - H-step on intrinsic magnitudes `s_j|β_j|`;
    - intrinsic tie-break;
    - start `x'⁽⁰⁾ = T x⁽⁰⁾`.
  - Conclusion: `x'⁽ᵏ⁾ = T x⁽ᵏ⁾` for every `k`. Hence `S'⁽ᵏ⁾ = S⁽ᵏ⁾`, `β'⁽ᵏ⁾ = D⁻¹β⁽ᵏ⁾` and `H'⁽ᵏ⁾ = H⁽ᵏ⁾`, in finite samples, for any loss of the linear predictor.
  - Rate priors: a design-indexed rate prior is equivariant iff the law of `λ/s(X)` is constant on orbits.
  - The H-step in original units is not equivariant (counterexample).
- **C15b (proved; FORMALLY_VERIFIED at LeanWiki `9db2f15`).** Oracle transfer.
  - For designs whose standardized centered columns are orthogonal, the SF8/SF9 whole-trajectory oracle theorem holds in intrinsic units, with intrinsic beta-min `min_{j∈S} s_j|β*_j|`.
  - For iid `N(0,1)` errors, the law of `Zᵀε/n` (iid `N(0, 1/n)`) is proved in Lean from `ZᵀZ = nI` (`map_noiseMap_gaussian`), so `tendsto_prob_affOracleEvent_gaussian` has no law hypothesis. The noise variance is normalized to 1, as in SF9.
- **C15c (open).** Non-orthogonal designs and GLMs.
  - Algorithmic equivariance holds for any loss `L(η)` (C15a). This includes the penalized IRLS subproblem.
  - The design-level oracle theorem (`GammaExpEMDesignOracle`) has not been transferred to the intrinsic H-step. Its H-step bracket must be redone with intrinsic weights.
  - Entry from the null start still needs a weighted sign-irrepresentable condition on centered columns, which is invariant in that form.
- **C15d (open).** Existence of a selected trajectory for general `G` and general (non-orthogonal) designs.
  - The tie-break exists for continuous losses.
  - Existence of the H-root is formalized only for Gamma (`exists_affTraj_gamma`, orthogonal case).
- **C15e (open).** Robust or alternative equivariant scales (MAD, range).
  - Any equivariant positive scale works for C15a.
  - Their effect on the oracle constants is not studied.

**What C15 does not provide.**
- Equivariance follows from the reparametrization together with design-equivariant rates. It is not a property of the hierarchy as such.
- The hierarchy contributes the learned weights and `H`. C15a shows that they are compatible with the group.
- Endogenous learning of the regularization level is not resolved: the C14 caveats on `H⁰` and on `c` still apply.

## C16. Design-independent priors and affine-invariant selection (issue #32, 2026-12-14)

Analytic source: `design-independent-invariance-proof.md`. Lean: LeanWiki issue #35, PR #36, merged as `6b5c3f7`; main CI run 49220750976 passed. See `THEOREMS.md`, rows DI1–DI16.

Setting:
- `λ_j | H ~iid G_H` with `G_H` and the prior on `H` independent of `X`;
- Laplace coefficients;
- coordinatewise rescaling `X' = X diag(d)`.

- **C16a (refuted within the class; FORMALLY_VERIFIED at LeanWiki `6b5c3f7`, scope per DI rows).** Exact invariance.
  - No proper `G_H` has equivariant EM weights (DI3).
  - The equivariant improper power law has no MAP (DI6).
  - Nontrivial exact invariance of the global-MAP selection with a nondecreasing penalty forces L0 (DI10).
  - Finite-mean mixtures are not invariant (DI11).
  - Proper L0 limits have `m_H(0) → 0`, so monotone learning keeps `H` bounded and cannot reach them (DI12–DI13).
  - Scope: scalar/orthogonal problem, global minimizers, separable priors.
- **C16b (refuted; FORMALLY_VERIFIED at LeanWiki `6b5c3f7`).** Uniform invariance over unbounded scale classes.
  - For the design-free Gamma–Exp EM, any null orthogonal column with `x_jᵀy ≠ 0` is selected once `d_j|x_jᵀy| > (a+1)p/c` (DI16).
  - Hence `sup_{d} P(support changes) → 1`.
- **C16c (open).** Asymptotic invariance over a bounded scale class `𝒟 = [d_-, d_+]^p`.
  - Conjecture: `P(∀ d ∈ 𝒟: Ŝ(X diag d) = S) → 1` under a beta-min and a null-threshold window that absorb `d_+/d_-`.
  - By DI15 this is the SF oracle theorem with heterogeneous `H_j ∈ [H/d_+, H/d_-]`.
  - Not proved. The simulations (§12) show support changes grow with `log(d_+/d_-)` at fixed `n`.
- **C16d (open).** Non-separable priors (spike-and-slab LASSO).
  - The L0 cost depends on `λ₀/λ₁` and `θ` only.
  - The validity condition `σ(λ₀ − λ₁) > 2√n` is not invariant.
  - The derivation comes from the literature digest; Ročková 2018 and Ročková–George 2016 are pending, so it is not yet checked against the originals.

**What C16 does not claim.**
- It does not claim that RQ10b is impossible in general.
- The negative results hold for the class above: exact invariance, separable priors, global MAP or monotone EM.
- Asymptotic and non-separable versions remain open.

### C16 update (issue #35, 2026-12-14): C16c split

Analytic source: `bounded-scale-selection-proof.md`. Lean: LeanWiki PR #38, merged as `29bfeaa`; main CI run 49299733755 passed. See `THEOREMS.md`, rows BS1–BS9.

- **C16c-fixed (proved; FORMALLY_VERIFIED at LeanWiki `29bfeaa`, scope per BS rows).** Fixed design-free penalty.
  - Setting: orthogonal design, global-MAP selection.
  - A fixed design-free penalty whose level is set from `(n, p, δ, d₊)` gives `P(∀ d ∈ [d₋,d₊]^p : Ŝ_d = S) → 1` under a ramp/signal window (BS6–BS7).
  - The log/GDP (Gamma-rate) penalty meets the window when `d₊/d₋` is fixed, and more generally when `log(d₊/d₋) = o(log p)` (BS9).
- **C16c-learned (open).** Does an EM that learns the level (`η`, equivalently `H`) from the data stay inside the BS9 window over bounded classes?
  - DI16 shows failure for unbounded classes from the start `(0, p/c)`.
  - DI12–DI13 limit how far `H` can move.
- **C16e (new, open).**
  - Dual reading (BS2): tangent surrogates of invariant penalties have zero weight.
  - Question: is there a non-tangent (non-MM) learning rule that realizes `L0`-type selection while keeping the EM monotonicity guarantees?
