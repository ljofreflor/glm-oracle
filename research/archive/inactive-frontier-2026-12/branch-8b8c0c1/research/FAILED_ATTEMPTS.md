# Failed attempts and precise obstructions

## A growing-window upper-median fast-grid mean does not separate an active index (2026-12-11)

Do not read inactive coordinates by placing rate `1` at every index of `0, …, N n` whose absolute value is strictly above the window median (`growingMedLarge`), and the fast cap elsewhere, when `N n → ∞`. The rule is empty on a constant sample (`growingMedLarge_const`) and skips a zero that is at most a selected spike (`growingMedLarge_misses_dominated`), so it is neither the lower-median rule nor the smallest-index maximizer. Exclusion of one nonzero coefficient still forces that coefficient above `fastLevel`, or above the median; in the second case every covered zero of the window strictly above `|x jStar|` would itself be above the median, receive rate `1` and fail exclusion, so every covered window zero is at most `|x jStar|` (`growingMedUpper_zero_le_active`). Both events tend to `0` (`tendsto_measureReal_growingMedUpperPenalty_sep`, via `tendsto_measureReal_zeroMax_le_active`). The posterior mean on `fastCapGrid` has separation probability tending to `0` (`growingMedUpperPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`growingMedUpperPosterior_not_fixedGrid`). The coordinate values are not conditioned on a slab.

The argument uses only that the selected set is upward closed in absolute value within the window, so do not try other upward-closed rules (top-`k`, upper quantiles) as separating candidates. Do not claim that a rule whose selected set is not upward closed (for example a band between two window quantiles) separates or fails. Do not claim that every measurable readout fails. Do not reopen the lower-median, smallest-index, fixed window-label, index-equivariant or same-value fast-grid means.

## A growing-window lower-median fast-grid mean does not separate an active index (2026-12-10)

Do not read inactive coordinates by placing rate `1` at every index of `0, …, N n` whose absolute value is at most the lower median of that window, and the fast cap elsewhere, when `N n → ∞`. For `N ≥ 2` the small-rate set contains at least two indices on every sample (`growingMedSmall_card_ge_two`), and on the zero sample it leaves every fixed finite label set (`growingMedSmall_escapes`). The penalty is not a same-value penalty (`growingMedFastPenalty_not_sameValue`), not index-equivariant (`growingMedFastPenalty_not_indexEquivariant`), and not a fixed window-label penalty once the window is long enough that `W` is at most half of it (`growingMedFastPenalty_not_windowLabel`). It exceeds every logarithmic cap (`growingMedFastPenalty_escapes_logCap`). Exclusion of one nonzero coefficient still forces that coefficient strictly above `fastLevel`, or strictly above `1/nScale` and at most the median. The first event is one tight coordinate. The second forces every extracted zero inside the window to be at most `1/nScale` or strictly larger than `|x jStar|`. A thin shell is estimated by the uniform density ceiling, and above that shell the zeros miss a fixed interval of positive centered mass (`tendsto_measureReal_activeGapAvoid`). The posterior mean on `fastCapGrid` has separation probability tending to `0` (`growingMedFastPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`growingMedFastPosterior_not_fixedGrid`). It does not transfer unconditionally centered `convSampleNpmle`. The coordinate values are not conditioned on a slab.

Do not claim that every fast-grid posterior mean on a growing window fails. A rule that awards rate `1` to every index whose absolute value is strictly above the window median is not this theorem. Do not claim that class separates or fails. Do not claim that every measurable readout fails. Hardcoding one constant index remains the oracle fast-cap when that index is `jStar`. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, the fixed-grid posterior mean, the growing-window leave-one-out maximum, the logarithmic cap, the oracle-index fast-cap, the same-value penalty, the index-equivariant penalty, the fixed finite window-label penalty, or the growing-window smallest-index fast-grid mean. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A growing-window smallest-index fast-grid mean does not separate an active index (2026-12-10)

Do not read inactive coordinates by placing rate `1` at the smallest index that attains the maximum absolute value in `0, …, N n`, and the fast cap elsewhere, when `N n → ∞`. The selected index is not confined to any fixed finite label set (`growingMinIndex_escapes`), and for `1 ≤ N` the penalty is not index-equivariant (`growingMinFastPenalty_not_indexEquivariant`). It is not a same-value penalty (`growingMinFastPenalty_not_sameValue`) and, once the window passes `labelPast W`, it is not a window-label penalty (`growingMinFastPenalty_not_windowLabel`). It exceeds every logarithmic cap (`growingMinFastPenalty_escapes_logCap`). Exclusion of one nonzero coefficient still forces that coefficient to be the selected maximizer or to exceed `fastLevel`. The first event forces every zero in a long initial segment to lie at most at `|x jStar|`, and that probability tends to `0` (`tendsto_measureReal_zeroMax_le_active`, `tendsto_measureReal_growingMinIndex_eq`). The second event is one tight coordinate. The posterior mean on `fastCapGrid` has separation probability tending to `0` (`growingMinFastPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`growingMinFastPosterior_not_fixedGrid`). It does not transfer unconditionally centered `convSampleNpmle`. The coordinate values are not conditioned on a slab.

Do not claim that every fast-grid posterior mean whose small-rate set can contain more than one index fails. The lower-median rule is the next obstruction (`growingMedFastPosterior_inactive_not_zeroExtract`), not an open class. Do not claim that every measurable readout fails. Hardcoding one constant index remains the oracle fast-cap when that index is `jStar`. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, the fixed-grid posterior mean, the growing-window leave-one-out maximum, the logarithmic cap, the oracle-index fast-cap, the same-value penalty, the index-equivariant penalty, or the fixed finite window-label penalty. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A fixed finite window of labels on a fast grid does not separate an active index outside the window (2026-12-10)

Do not read inactive coordinates by a penalty that distinguishes indices only through membership in a fixed finite set `W`. If two samples agree on `W`, the tested values agree, and the indices are both in `W` or both outside, the penalties agree. When `jStar ∉ W`, the event that the penalty covers the first `n` zero coordinates and excludes that nonzero coefficient has probability tending to `0` (`tendsto_measureReal_windowLabelPenalty_sep`). The outside indices, including `jStar`, share one keep-set. At least `n − |W|` extracted zeros lie outside `W`. On a compact the shifted convolved density is at most `convShiftRatio` times the centered density, and `α(1−α)^m ≤ 1/m`. The coordinate values are not conditioned on a slab. The empty window is the same-value penalty.

The Dirac weight on `{1, nScale * fastLevel + 1}` that equals `1` at an outside index which beats every absolute value on `W`, and the large rate otherwise, is this class. For nonempty `W` it is not a same-value penalty (`windowFastPenalty_not_sameValue`), it is not index-equivariant (`windowFastPenalty_not_indexEquivariant`), and it exceeds every logarithmic cap (`windowFastPenalty_escapes_logCap`). Its posterior mean has separation probability tending to `0` when `jStar ∉ W` (`windowFastPosterior_inactive_not_zeroExtract`). It is not a fixed-grid posterior mean (`windowFastPosterior_not_fixedGrid`). It does not transfer unconditionally centered `convSampleNpmle`.

Do not drop the hypothesis `jStar ∉ W`. The oracle fast-cap on the singleton `{jStar}` is a window-label penalty (`fastCapPenalty_windowLabel_singleton`) and its separation does not tend to `0`. Do not treat the global-maximum penalty as a window-label penalty (`indexEqFastPenalty_not_windowLabel`). Do not claim that every weight with `jStar ∈ W` has separation tending to `0`, and do not claim that every weight whose small rate can leave every fixed finite label set fails. A smallest-index tie-break on a window whose length tends to infinity is the natural next class. Do not claim that class separates or fails. Do not claim that every measurable readout fails. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, the fixed-grid posterior mean, the growing-window leave-one-out maximum, the logarithmic cap, the oracle-index fast-cap, the same-value penalty, or the index-equivariant penalty. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. The compact density comparison is not that ratio. Do not force `(H−L)²/(4n)<1`.

## An index-equivariant penalty on a fast grid does not separate inactive coordinates (2026-12-10)

Do not read inactive coordinates by an index-equivariant penalty, even one that reads every coordinate and is not given `jStar`. If permuting the sample permutes the penalties, the event that the penalty covers the first `n` zero coordinates and excludes one nonzero coefficient has probability `O(1/n)` (`tendsto_measureReal_indexEquivariantPenalty_sep`). The constant is `exp(2 λ_max |β jStar|)`, from the two swapped likelihood ratios. Each ratio is at most `exp(λ_max |β|)`. The comparison is pointwise. The coordinate values are not conditioned on a slab. The `n` alternatives obtained by swapping the active index with one extracted zero are disjoint.

The Dirac weight on `{1, nScale * fastLevel + 1}` that equals `1` at a global maximum of the absolute values, and the large rate otherwise, is this class. It is not a same-value penalty (`indexEqFastPenalty_not_sameValue`) and it exceeds every logarithmic cap (`indexEqFastPenalty_escapes_logCap`). Its posterior mean has separation probability tending to `0` (`indexEqFastPosterior_inactive_not_zeroExtract`). It is not a fixed-grid posterior mean (`indexEqFastPosterior_not_fixedGrid`). It does not transfer unconditionally centered `convSampleNpmle`.

Do not treat the oracle fast-cap as equivariant (`fastCapPenalty_not_indexEquivariant`). Do not claim that every weight without a `jStar` parameter has separation tending to `0`: hardcoding a constant index equals the oracle fast-cap when that index is `jStar`. Do not claim that every weight which is not index-equivariant fails. A fast-grid posterior mean that reads other coordinates, is not index-equivariant, and is not given `jStar` is not this theorem. A fixed finite window of labels is the natural next class. Do not quantify over all non-equivariant weights. Do not claim that every measurable readout fails. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, the fixed-grid posterior mean, the growing-window leave-one-out maximum, the logarithmic cap, the oracle-index fast-cap, or the same-value penalty. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A same-value penalty on a fast grid does not separate inactive coordinates (2026-12-10)

Do not read inactive coordinates by a penalty that is one function of the tested observation. If `x j = x' k` implies `φ x j = φ x' k`, the event that the penalty covers the first `n` zero coordinates and excludes one nonzero coefficient has probability tending to `0` (`tendsto_measureReal_sameValuePenalty_sep`). The keep-set splits into a compact piece and a tail. On `[-T, T]` the shifted convolved density is at most `convShiftRatio` times the centered density. That comparison is an upper bound. The coordinate values are not conditioned on the compact. The product `α (1-α)^n` is at most `1/n`.

The Dirac weight on `{1, nScale * fastLevel + 1}` that equals `1` when `|y| ≤ 1` and the large rate otherwise is this class. It is not antitone (`fastOwnPenalty_not_antitone`) and it exceeds every logarithmic cap (`fastOwnPenalty_escapes_logCap`). Its posterior mean has separation probability tending to `0` (`fastOwnPosterior_inactive_not_zeroExtract`). It does not transfer unconditionally centered `convSampleNpmle`.

Do not treat the oracle fast-cap as this class. That penalty uses `jStar` (`fastCapPenalty_not_sameValuePenalty`). Do not claim that every weight computed from the sample, without a `jStar` parameter, has separation tending to `0`: a weight that hardcodes a constant index equals the oracle fast-cap when that index is `jStar`. A weight that may read coordinates other than the tested one is not this theorem. Do not claim that class fails, and do not claim that it transfers `convSampleNpmle`. Do not claim that every measurable readout fails. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, the fixed-grid posterior mean, the growing-window leave-one-out maximum, the logarithmic cap, or the oracle-index fast-cap. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. The compact density comparison is not that ratio. Do not force `(H−L)²/(4n)<1`.

## A growing-grid posterior mean splits by the size of the largest rate (2026-12-10)

Do not treat every posterior mean on a finite rate grid whose largest rate may grow with `n` as one failing class. If the largest rate is at most `nScale * M n` and `M n + 2 ≤ log(n+1) / (2 λ_max)` for the fastest rate of the data-generating convolution, the separation probability tends to `0` for every penalty under that cap (`tendsto_measureReal_logCapPenalty_sep`, `logCapPosterior_inactive_not_zeroExtract`). The mass on `[M+1, M+2]` comes from the density floor `convFloorConst * exp(-λ_max |z|)`. The slab is an upper bound in the estimate. The coordinate values are not conditioned on it.

Do not treat a shared weight on an `n`-dependent grid as a new class. One weight vector at each `n` is still antitone (`mixturePenalty_antitone`, `growingSharedPosterior_inactive_not_zeroExtract`, `tendsto_measureReal_antitonePenalty_sep_param`).

Do not claim that the same vanishing holds for every growing cap. On `{1, nScale * (n+1)² (E|Y|+1) + 1}`, the Dirac weight at `1` on one fixed active index and at the large rate elsewhere has separation probability not tending to `0` (`fastCapPosterior_inactive_not_zeroExtract`). That weight is given the true index `jStar`. Do not call it an enumeration of inactive coordinates, and do not use it to transfer `convSampleNpmle` without `ι`. It is not a posterior mean on a fixed finite grid (`fastCapPosterior_not_fixedGrid`). Do not claim the gap between the logarithmic cap and this `n²` cap is settled. Do not claim that a posterior mean whose weight is a function of the sample and is not given `jStar` fails, or that it recovers the centered selector. Do not claim that every measurable readout fails. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, the fixed-grid posterior mean, or the growing-window leave-one-out maximum. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A growing-window leave-one-out maximum does not separate inactive coordinates (2026-12-10)

Do not read inactive coordinates by the leave-one-out maximum of `0, …, N n` when `N n → ∞`. No single real statistic dominates that family (`growingHeadMax_not_looDominated`), so this is not `tendsto_measureReal_looSep_of_tight`. For every fixed length the maximum is not swap-invariant (`headMax_not_swapInvariant_of`). The value at the tested index is still at least every other absolute coordinate in the window (`headMax_looWindowLower`). Excluding one nonzero coefficient then forces every zero index inside the window strictly below a fixed multiple of that coefficient, and the probability tends to `0` (`tendsto_measureReal_growingLower_exclude`, `tendsto_measureReal_zeroMax_lt_scaled`). The same bound is the penalty test `nScale * |x| ≤ looThreshold` (`tendsto_measureReal_growingHeadMaxPenalty_sep`). The maximum exceeds every fixed grid rate (`looHeadMax_gt_bound`), so it is not a posterior mean on a fixed finite rate grid (`headMaxLoo_not_mixturePenalty`). The slab appears only as an upper bound in the estimate. The coordinate values are not conditioned on it.

Do not treat an `n`-dependent monotone swap-invariant score as a new class. The pair argument applies at each `n` (`tendsto_measureReal_looSep_param`). Do not claim that a posterior mean on a finite rate grid whose largest rate grows with `n` fails. That penalty need not dominate the absolute values in a growing window. Do not claim that every measurable readout fails. Do not treat the vanishing of this separation event as a proof that an arbitrary enumeration fails `selectionAgree`. Do not reopen the common threshold, the shared antitone penalty, the monotone swap-invariant leave-one-out score, the tight-dominated leave-one-out score, or the fixed-grid posterior mean. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A tight-dominated leave-one-out score and a fixed-grid index-dependent posterior mean do not separate inactive coordinates (2026-12-10)

Do not read inactive coordinates by a leave-one-out score that is dominated by a tight statistic of the sample. If `looThreshold g x j ≤ Φ x` for every index and `Φ` is tight, the event that the score covers the first `n` zero coordinates and excludes one nonzero coefficient has probability tending to `0` (`tendsto_measureReal_looSep_of_tight`). The window maximum `headMax` is monotone and fails swap invariance (`headMax_not_swapInvariant`, `tendsto_measureReal_headMaxLoo_sep`). `signedGap` and `asymArctan` are neither monotone nor swap-invariant, and both fail (`tendsto_measureReal_signedGap_sep`, `tendsto_measureReal_asymArctan_sep`). Every uniformly bounded score is the same obstruction (`tendsto_measureReal_boundedLoo_sep`). The slab appears only as an upper bound in the estimate. The coordinate values are not conditioned on it.

Do not replace that score by a posterior mean of a probability weight on a fixed finite rate grid, even when the weight depends on the index and on the rest of the sample. The mean is at most the largest rate (`mixturePenalty_le_max`), so `nScale |x| ≤ penalty` forces the covered zeros into one fixed slab and the separation probability tends to `0` (`tendsto_measureReal_indexPenalty_sep`). A leave-one-out NPMLE weight is one such mean (`looNpmlePenalty_inactive_not_zeroExtract`). `neighborSignWeight` is not one shared penalty of the sample (`neighborSign_not_shared_penalty`).

Do not claim that a score whose leave-one-out value is not dominated by any tight statistic fails by this theorem. An `n`-dependent window that grows with the sample is not this theorem; that case is `tendsto_measureReal_growingHeadMaxLoo_sep`. Do not claim that a penalty outside the posterior mean on a fixed finite rate grid fails by this theorem. The growing-window maximum is settled separately and is not a fixed-grid posterior mean. Do not claim that every measurable readout fails. Do not treat the vanishing of this separation event as a proof that an arbitrary enumeration fails `selectionAgree`. Do not reopen the common threshold, the shared antitone penalty, or the monotone swap-invariant leave-one-out score. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A shared antitone penalty and a monotone leave-one-out score do not separate inactive coordinates (2026-12-10)

Do not read inactive coordinates by one sample-dependent penalty of the absolute value. If `φ x` is antitone, the event that `n |x (ι i)| ≤ φ x |x (ι i)|` for every `i < n` and `φ x |x jStar| < n |x jStar|` has probability tending to `0` (`tendsto_measureReal_antitonePenalty_sep`). The posterior mean `mixturePenalty` is antitone for every probability weight on a positive-rate grid (`mixturePenalty_antitone`), including a weight recomputed from the whole sample (`mixturePenalty_inactive_not_zeroExtract`). A constant penalty is the common threshold already excluded.

Do not replace that penalty by a leave-one-out score `g (LooAbsInput x j)` when `g` increases whenever every coordinate increases and `g` is unchanged by swapping two indices (`tendsto_measureReal_looSep`). `supArctan` satisfies both hypotheses and is not one common threshold (`supArctan_looThreshold_not_common`), and its separation probability still tends to `0`. The comparison does not condition the coordinate values on a slab.

Do not treat a single order-statistic cutoff as a new class: the cutoff is some `T x`, and that rule is `tendsto_measureReal_thresholdSep`. Do not claim that every measurable readout fails. A score that is not monotone or not swap-invariant, and a leave-one-out NPMLE weight, are settled only inside the later tight-dominated and fixed-grid posterior-mean obstructions. A window maximum changes when an in-window index is swapped with an out-of-window index, so it is not an instance of `SwapInvariant`. These theorems do not refute `selectionAgree` for an arbitrary enumeration of the inactive set. They refute the separation event that covers the first `n` zeros and excludes one nonzero coefficient. Do not import `LearnOracleSupport`: its noise is `√n ω_j` with law `gaussianReal 0 1`, not `designLaw`. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A common threshold does not agree with the zero extraction (2026-12-10)

Do not discharge `tendsto_measureReal_convSampleNpmle_of_selectionAgree` by a common threshold under `designLaw`. For every `T : (ℕ → ℝ) → ℝ`, the probability that the first `n` zero coordinates lie in `{|y| ≤ T x}` and one fixed nonzero coefficient lies outside it tends to `0` (`tendsto_measureReal_thresholdSep`). The event is contained in `{|x (ι i)| < |x jStar| for all i < n}` (`tendsto_measureReal_zeroMax_lt_active`). The inactive set of `DataDrivenScales.putativeActiveSupport` is this rule: `j` is inactive when `|pilot j| ≤ thr`.

The increasing enumeration `slabSel` is one such rule. It agrees with `zeroExtract` on the first `n` coordinates with probability tending to `0` (`tendsto_measureReal_slabSel_agrees`), and the disagreement does not tend to `0` (`not_tendsto_measureReal_slabSel_disagreement`). Do not condition the coordinate values on the slab to force the centered law. The obstruction is the unconditional probability of the agreement event.

`LearnOracleSupport` recovers support when the noise is `√n ω_j` with law `gaussianReal 0 1` and the threshold vanishes. That is not `designLaw`, whose noise scale is fixed. Do not import that module in order to transfer the centered selector. Do not treat `zeroExtract ι` as data-dependent. Do not center a nonzero `β⁰_j` by a foreign constant. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. A coordinatewise soft-threshold with one shared `(L, H, q)` is still one slab. Do not claim that every measurable readout fails: the true zero enumeration agrees surely. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A slab is not the centered zero-coordinate sample (2026-12-10)

Do not feed threshold-selected coordinates to `convSampleNpmle` as if they were unconditional zeros. Conditioning one centered observation on `{|y| ≤ t}` changes the law (`thresholdCond_ne_centered`). The i.i.d. product of that conditional law is not `iidReal` of the centered convolution (`iidReal_thresholdCond_ne_centered`). For any fixed threshold, the probability that the first `m` extracted zero coordinates all lie in the slab tends to `0` (`tendsto_measureReal_zeroCoords_in_slab`).

`tendsto_measureReal_convSampleNpmle_of_selectionAgree` assumes agreement with `zeroExtract` on the first `n` coordinates off an event of vanishing probability. For a common threshold that hypothesis is false (`not_tendsto_measureReal_slabSel_disagreement`). Do not treat the true zero enumeration as a data-dependent selection. Do not center a nonzero `β⁰_j` by a foreign constant in order to enlarge the inactive sample. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## A pilot at the wrong constant does not center one observation (2026-12-10)

Do not treat other coefficients as replicates of `β⁰_j`. If a pilot converges in probability to a constant `c ≠ μ`, the residual of one observation of `μ` converges in distribution to the convolution shifted by `μ − c` (`map_obs_sub_const`), not to the centered law (`map_obs_sub_const_eq_centered_iff`). Uniqueness of distributional limits then blocks convergence in distribution to any centered random variable (`not_tendstoInDistribution_sub_pilot_centered`). This does not require the pilot to be independent of the observation.

An independent pilot restores the exact centered law if and only if it equals `μ` almost surely (`map_sub_indepPilot_eq_centered_iff`). A measurable function of other coefficients does that only when the function is the constant `μ`, which is the known-location theorem. Do not cancel the characteristic function at a frequency where it might vanish: `charFun_laplaceGaussMixtureLaw_ne_zero` uses the Gaussian factor and the positive convex combination of `λ²/(λ²+t²)`.

Do not apply `tendsto_measureReal_convSampleNpmle_of_pilot` to the wrong-shift product. That product is not `iidReal` of the centered law (`iidReal_foreignPilot_limit_ne_centered`). Do not claim from this that `convSampleNpmle` is inconsistent under the shifted law: the population maximizer under the nonzero shift is not compared. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

## Split centering is not a known location, and it is not one orthogonal coordinate (2026-12-10)

Do not reduce `splitCenter` to `tendsto_measureReal_convSampleNpmle_of_shift` by treating `splitPilot` as a nonrandom location. For `n > 0`, `splitPilot n (centerPilot μ x) = splitPilot n x − μ` and `splitCenter n (centerPilot μ x) = splitCenter n x`. The verified consistency theorem rebuilds the finite-net argument on the centered law and transports it only after that identity. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient.

Do not use the held-out coordinate as the pilot. `splitPilot` does not read coordinates `0, …, n−1` (`splitPilot_update_head`). On the witness with `1` at coordinate `0` and `0` elsewhere, `heldOut 1` is `1` and `centerByMean 1` at that coordinate is `0` (`heldOut_ne_self_center`).

Do not replace the second block by one fixed coordinate. That coordinate does not converge to the coefficient (`not_ae_const_coord_tendsto_coeff`). Do not center the observation by the sample mean of a different coefficient: the limit law is `shiftedLaplaceGaussMixtureLaw (μ − μ′)`, which equals the centered law if and only if `μ = μ′` (`map_crossHeldOut_limit`, `crossHeldOut_limit_ne_centered`).

The split pilot still requires a second block of replicates of the same coefficient. That block is not present when each coefficient is observed once. Do not reopen the unconvolved maximizer. Do not integrate `exp((λ_max−λ_min)|x|)`. Do not force `(H−L)²/(4n)<1`.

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
