# Failed attempts and precise obstructions

## An order-sensitive keep-or-swap is not the centered product (2026-12-13)

Do not treat sorting as the only order-sensitive keep-or-swap that changes the pair law. `ruleAsym δ` is the set of pairs that `δ` swaps while the swapped pair is kept. It is empty when the decision ignores order (`ruleAsym_empty_of_pairSwapInvariant`). `applyRule` misses that set. If the set has positive product mass, the pushforward is not the product (`not_map_applyRule_prod_of_asym`).

On `evenSpike` the selected index is still one of the two predetermined odds of its pair (`oddRuleIndex_rearranges_pair`), so every selected coefficient is `0` (`evenSpike_oddRule_pair_zero`). The formula does not discover unknown zeros. If the first pair's asymmetric set has positive mass under the centered convolution, the readout is not the centered product (`oddRuleRead_ne_centered_of_asym`). The centered selector is not called. This does not say that `convSampleNpmle` diverges.

`thresholdSwapRule` swaps when the first coordinate exceeds `1` and the second is negative. It is not swap-invariant and it is not the full sort (`thresholdSwapRule_not_invariant`, `thresholdSwapRule_ne_pairSort`). The rectangle `[3/2, 2] × [-1/2, -1/4]` charges the asymmetric set (`thresholdSwap_asym_pos`, `not_map_thresholdSwap_prod`, `thresholdSwapRead_ne_centered`). Agreement on the selected odds determines the indices (`thresholdSwap_selectedBlock`). Every even coefficient equals `1`.

Do not read this as a theorem about a null asymmetric set. Do not read it as a theorem about a readout that is not a keep-or-swap of these pairs. Do not claim that every measurable readout fails. Do not reopen the swap-invariant rearrangement, the countable level cut, the three-level cut, the anchor split, the head-block theorem, the vanishing-miss theorem, `signOddRead`, `rareOddRead`, the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not slab-condition the selected values. Do not foreign-center a nonzero coefficient.

## A swap-invariant pair rearrangement is not an arbitrary function of the selected tuple (2026-12-13)

Do not treat a countable level cut as the only self-measurable readout that transfers. `oddRuleRead` keeps or swaps each pair `(4t+1, 4t+3)` of one fixed enumeration of the odds, by a measurable decision that does not see order. Agreement on the selected coordinates determines the indices (`oddRule_selectedBlock`). If every odd coefficient equals `c`, the pushforward is the i.i.d. shift by `c` (`designLaw_map_oddRule_of_const`). When `c = 0`, that law is the centered product and `convSampleNpmle` converges (`designLaw_map_oddRule`, `tendsto_measureReal_convSampleNpmle_of_oddRule`). The centered selector runs only after that pushforward.

`pairSwapRead` swaps a pair when the two values sum to a negative number. Every pattern `ℕ → Bool` occurs, so the index is not a level cut (`pairSwapIndex_not_level`, `tendsto_measureReal_convSampleNpmle_of_pairSwap`). On `evenSpike` every odd coefficient is `0`. Every even coefficient equals `1`.

Do not look for one such rule that is eventually centered for every coefficient vector with infinitely many nonzeros. The constant vector `1` shifts every odd coordinate (`oddRuleRead_ne_centered_of_shift`, `not_forall_unbounded_oddRule_eventually_centered`).

Do not drop the invariance hypothesis without a new argument. Sorting each pair so that the first entry is the smaller one does not preserve `μ ⊗ μ` when `[1, 2]` and `[0, 1/2]` both have positive mass (`not_map_pairSort_prod`). On `evenSpike` the sorted readout is not the centered product (`pairSortRead_ne_centered`). That obstruction is this rule. Do not claim that every order-sensitive rule fails. Do not claim that every measurable readout fails.

The pairing is fixed in advance. The formula does not discover unknown zeros. A self-measurable readout that is not a swap-invariant rearrangement of the pairs of one fixed enumeration is not this theorem. Do not reopen the countable level cut, the three-level cut, the anchor split, the head-block theorem, the vanishing-miss theorem, `signOddRead`, `rareOddRead`, the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not slab-condition the selected values. Do not foreign-center a nonzero coefficient.

## A countable level cut is not an arbitrary function of the selected tuple (2026-12-13)

Do not treat a three-level cut as the only self-measurable readout that transfers. `levelRead` follows one enumeration from a fixed countable family according to an arbitrary measurable `ℕ`-valued functional `phi` of the selected tuple. When every enumeration sees the same value of `phi`, agreement on the selected coordinates determines the indices (`level_selectedBlock`). If each enumeration is injective and lands on coefficient `c`, the pushforward is the i.i.d. shift by `c` (`designLaw_map_level_of_const`). When `c = 0`, that law is the centered product and `convSampleNpmle` converges (`designLaw_map_level`, `tendsto_measureReal_convSampleNpmle_of_level`). The centered selector runs only after that pushforward.

`floorSlotRead` sets slot `0` to the odd index `2k+3`, where `k` is the floor of the absolute value of the shared odd coordinate `1`. On `evenSpike` every selected coefficient is `0`. Every value `3, 5, 7, …` has positive mass. Slot `0` is unbounded, so the index is not a three-level cut and not a sign split. It is not an anchor split, not an index readout, not head-disjoint, not the `n` smallest absolute values, and not the spike-dropped block (`floorSlot_level_pos`, `floorSlotIndex_unbounded`, `floorSlotIndex_not_ae_fixed`, `floorSlotIndex_not_tuplePiece`, `floorSlotIndex_not_signSplit`, `floorSlotRead_ne_anchorSplit`, `floorSlotRead_ne_indexRead`, `floorSlot_not_headDisjoint`, `floorSlotRead_ne_smallAbsRead`, `floorSlotRead_ne_spikeDropRead`, `tendsto_measureReal_convSampleNpmle_of_floorSlot`). Every even coefficient equals `1`.

Do not look for one such family that is eventually centered for every coefficient vector with infinitely many nonzeros. The constant vector `1` shifts every coordinate (`levelRead_ne_centered_of_shift`, `not_forall_unbounded_level_eventually_centered`).

Do not read this transfer as a theorem about every function of the selected tuple. The countable family is fixed in advance. The index at each slot is the corresponding slot of one chosen enumeration. The invariance hypothesis is essential: a decision that is not a function of the selected tuple is not this theorem. The formula does not discover unknown zeros. A self-measurable readout whose index is not a level cut of one invariant `ℕ`-valued functional of a fixed countable family is not this theorem. Do not claim that class fails. Do not claim that every measurable readout fails. Do not reopen the three-level cut, the anchor split, the head-block theorem, the vanishing-miss theorem, `signOddRead`, `rareOddRead`, the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not slab-condition the selected values. Do not foreign-center a nonzero coefficient.

## A three-level cut is not an arbitrary function of the selected tuple (2026-12-13)

Do not treat an anchor split as the only self-measurable readout that transfers. `tuplePieceRead` follows one of three fixed enumerations according to an arbitrary measurable functional `phi` of the selected tuple, cut at `0` and at `1`. When the three enumerations see the same value of `phi`, agreement on the selected coordinates determines the indices (`tuplePiece_selectedBlock`). If each enumeration is injective and lands on coefficient `c`, the pushforward is the i.i.d. shift by `c` (`designLaw_map_tuplePiece_of_const`). When `c = 0`, that law is the centered product and `convSampleNpmle` converges (`designLaw_map_tuplePiece`, `tendsto_measureReal_convSampleNpmle_of_tuplePiece`). The centered selector runs only after that pushforward.

`cycleSumRead` rotates the first three odd coordinates by the sum of those three selected values. On `evenSpike` every selected coefficient is `0`. All three pieces have positive mass. Slot `0` is `1`, `3`, or `5`, so the index is not a sign split of two fixed enumerations, not an anchor split, not an index readout, not head-disjoint, not the `n` smallest absolute values, and not the spike-dropped block (`cycleSum_piece_pos`, `cycleSumIndex_not_ae_fixed`, `cycleSumIndex_not_signSplit`, `cycleSumRead_ne_anchorSplit`, `cycleSumRead_ne_indexRead`, `cycleSum_not_headDisjoint`, `cycleSumRead_ne_smallAbsRead`, `cycleSumRead_ne_spikeDropRead`, `tendsto_measureReal_convSampleNpmle_of_cycleSum`). Every even coefficient equals `1`.

Do not look for one such triple that is eventually centered for every coefficient vector with infinitely many nonzeros. The constant vector `1` shifts every coordinate (`tuplePieceRead_ne_centered_of_shift`, `not_forall_unbounded_tuplePiece_eventually_centered`).

Do not read this transfer as a theorem about every function of the selected tuple. The three pools are fixed in advance. The index image has size at most three. The invariance hypothesis is essential: a decision that is not a function of the selected tuple is not this theorem. The formula does not discover unknown zeros. A self-measurable readout whose index image is not a three-level cut of one invariant real functional of a fixed triple of enumerations is not this theorem. An index that takes unboundedly many values, as a function of the selected tuple, is in that class. Do not claim that class fails. Do not claim that every measurable readout fails. Do not reopen the anchor split, the head-block theorem, the vanishing-miss theorem, `signOddRead`, `rareOddRead`, the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not slab-condition the selected values. Do not foreign-center a nonzero coefficient.

## The selected anchor is inside the block, so a head-disjoint proof does not apply (2026-12-13)

Do not treat a choice measurable from the selected block as a head-block readout. `anchorSplitRead` follows one of two enumerations according to the sign of an anchor that both enumerations emit at slot `0`. Agreement on the selected coordinates determines the branch (`anchorSplit_selectedBlock`). The deciding coordinate is selected, so the head-disjoint hypotheses fail together (`innerOdd_not_headDisjoint`).

Do not treat that dependence as an obstruction when both pools are fixed injective enumerations of zeros. On `{x anchor ≤ 0}` the readout equals `zeroExtract ρLow`, and on the complement it equals `zeroExtract ρHigh`. Each branch event is the corresponding constraint on the first coordinate of a centered sample. The two pushforwards glue to `iidReal` of the centered convolution (`designLaw_map_anchorSplit`), and `convSampleNpmle` converges (`tendsto_measureReal_convSampleNpmle_of_anchorSplit`). `innerOddRead` splits coordinate `1` between `1, 3, 7, 11, …` and `1, 5, 9, 13, …`. On `evenSpike` both pools are zeros, both signs have positive mass, slot `1` is not almost surely fixed, and the readout is not an index readout, not `smallAbsRead`, and not `spikeDropRead` (`innerOdd_branch_pos`, `innerOddIndex_not_ae_fixed`, `innerOddRead_ne_indexRead`, `innerOddRead_ne_smallAbsRead`, `innerOddRead_ne_spikeDropRead`, `tendsto_measureReal_convSampleNpmle_of_innerOdd`). Every even coefficient equals `1`. The centered selector runs only after the pushforward is the centered product.

Do not look for one anchor split that is eventually centered for every coefficient vector with infinitely many nonzeros. The constant vector `1` makes the anchor nonzero, so slot `0` of the readout is a shifted coordinate (`anchorSplitRead_ne_centered_of_anchor`, `not_forall_unbounded_anchorSplit_eventually_centered`).

Do not read this transfer as a theorem about an arbitrary function of the selected tuple. The two pools are fixed in advance. The sign chooses between them. The formula does not discover unknown zeros. A self-measurable readout whose indices are not that sign split, other than the `n` smallest absolute values and the spike-dropped block, is not this theorem. Do not claim that class fails. Do not claim that every measurable readout fails. Do not reopen the head-block theorem, the vanishing-miss theorem, `signOddRead`, `rareOddRead`, the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not slab-condition the selected values. Do not foreign-center a nonzero coefficient.

## Exact centering of the pushforward is not required once the miss probability tends to 0 (2026-12-13)

Do not require every selected coefficient to be zero on every sample before transferring `convSampleNpmle`. If a head-measurable choice in a disjoint block is injective and measurable, and the probability that some selected coefficient is nonzero tends to `0`, the far probability tends to `0` (`tendsto_measureReal_convSampleNpmle_of_headBlock_vanishing`). On the miss set the proof uses the indices of one good sample. That repaired readout has the centered pushforward, and the centered selector runs only there.

Do not treat failure of the exact pushforward equality as failure of convergence in probability. On `evenSpike`, `rareOddRead` chooses `2 i + 1` when `|x 0| ≤ n` and `2 i + 2` otherwise. The miss set is `{|x 0| > n}`. Its probability is positive at every `n` and tends to `0`. For `n ≥ 1` both branches have positive mass. The readout is not an index readout and not almost surely a fixed index. The selected coefficients are not zeros for every sample at any `n`. The pushforward is not the centered product (`rareOdd_branch_pos`, `rareOddIndex_not_ae_fixed`, `rareOddRead_ne_indexRead`, `not_rareOdd_eventually_all_zero`, `rareOddRead_ne_centered`, `tendsto_measureReal_rareOdd_miss`, `tendsto_measureReal_convSampleNpmle_of_rareOdd`). Every even coefficient equals `1`.

Do not look for one head-block choice whose miss probability tends to `0` for every coefficient vector with infinitely many nonzeros. The constant vector `1` has miss probability `1` for every index choice (`not_forall_unbounded_headBlock_miss_tendsto`).

Do not expect the head to discover unknown zeros in the block. The formula must already land in the zero set with probability tending to `1`. A choice measurable with respect to the selected block itself, other than the `n` smallest absolute values and the spike-dropped block, is not this theorem. Do not claim that class fails. Do not claim that every measurable readout fails. Do not reopen the exact-zero head-block theorem, `signOddRead`, the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes. Do not instantiate `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. Do not slab-condition the selected values. Do not foreign-center a nonzero coefficient.

## A head-block readout with a common nonzero coefficient is not a centered sample (2026-12-13)

Do not transfer `convSampleNpmle` by a head-measurable choice of indices in a disjoint block when every selected coefficient equals a nonzero constant. The pushforward is the i.i.d. product of that shift (`designLaw_map_headBlockRead`), which is the centered product if and only if the shift is `0` (`headBlockRead_ne_centered_of_shift`). The constant vector `1` fails at every `n` (`headBlockRead_ne_centered_of_constant`, `not_forall_unbounded_headBlock_eventually_centered`). Do not look for one head-block choice that is eventually centered for every coefficient vector with infinitely many nonzeros.

Do not treat that obstruction as a failure of every such design. If the choice is injective, measurable, depends on the sample only through a finite head `H`, lands outside `H`, and eventually lands in the zero set for every sample, the pushforward is centered and `convSampleNpmle` converges (`tendsto_measureReal_convSampleNpmle_of_headBlock`). `signOddRead` uses the sign of coordinate `0` to choose `2 i + 1` or `2 i + 3`. On `evenSpike` both branches are zeros, both signs have positive mass, and the index is not almost surely fixed (`signOdd_branch_pos`, `signOddIndex_not_ae_fixed`, `signOddRead_ne_indexRead`, `tendsto_measureReal_convSampleNpmle_of_signOdd`). The centered selector is applied only after that pushforward. The pilot is not recentered. The selected values are not slab-conditioned.

Do not expect the head to discover unknown zeros in the block. The block is independent of the head, so the index formula must already land in the zero set. A landing that fails only on a vanishing event is not this theorem. A choice measurable with respect to the selected block itself is not this theorem. Do not claim that every measurable readout fails. Do not reopen the index readout, `oddRead`, the finite-support tail, the `n` smallest absolute values, the spike-dropped block, or the penalty classes.

## An index readout that hits a nonzero is not a centered sample (2026-12-13)

Do not transfer `convSampleNpmle` by `tailRead` when the nonzero set is unbounded. For every `n` some coordinate `j ≥ n` has `β j ≠ 0`, so the tail pushforward is not `iidReal` of the centered convolution (`tailRead_ne_centered_of_unbounded`, `tailRead_not_centered_of_unbounded`). Do not look for one index map `ρ`, independent of the sample and not given `ι`, that is eventually centered for every coefficient vector with infinitely many nonzeros. The constant vector `1` fails at every `n` (`indexRead_ne_centered_of_constant`, `not_forall_unbounded_indexRead_eventually_centered`).

Do not treat that obstruction as a failure of every design with infinitely many nonzeros. If `ρ n` is injective and eventually lands in the zero set, the pushforward is centered and `convSampleNpmle` converges (`tendsto_measureReal_convSampleNpmle_of_indexRead`). `evenSpike` equals `1` on the evens, and `oddRead` reads the odds (`evenSpike_unbounded`, `tendsto_measureReal_convSampleNpmle_of_oddRead`). The centered selector is applied only after that pushforward. The pilot is not recentered.

Do not claim that every measurable readout fails. A readout that chooses its indices from the sample is not this theorem. Do not slab-condition the selected values. Do not reopen the finite-support tail, the `n` smallest absolute values, the spike-dropped block, the smallest quantile-band label, the full quantile band, the upward-closed class, the upper median, top-`K`, the lower median, the smallest-index maximizer, the fixed window-label penalty, the index-equivariant penalty, or the same-value fast-grid mean.

## The n smallest absolute values do not match a fixed zero enumeration (2026-12-13)

Do not discharge `tendsto_measureReal_convSampleNpmle_of_selectionAgree` by the `n` indices of smallest absolute value on `0, …, N n`, or by those indices after the absolute-value maximum is removed. Ties break toward the smaller index (`absLexLt`). The rank-`0` index depends on the sample (`smallAbsIndex_data_dependent`). When `i < n ≤ N`, the selected index is not the absolute-value maximum (`spikeDropIndex_ne_absMax`). If the window has at least `n` indices and contains one fixed nonzero coefficient, agreement with every injective zero enumeration tends to `0` (`tendsto_measureReal_smallAbsRead_agrees`, `tendsto_measureReal_spikeDropRead_agrees`). Index agreement forces the enumerated zeros to lie at most at `|x jStar|` (`tendsto_measureReal_zeroMax_le_active`). The disagreement does not tend to `0` (`not_tendsto_measureReal_smallAbsRead_disagreement`, `not_tendsto_measureReal_spikeDropRead_disagreement`). The coordinate values are not conditioned on a slab.

Do not treat a fixed enumeration of the tail `n, n+1, …` as this obstruction. When only finitely many coefficients are nonzero, that tail is centered for every large `n` and `convSampleNpmle` converges (`tendsto_measureReal_convSampleNpmle_of_tailRead`). The enumeration depends on `n`. One `n`-independent `ι` still disagrees (`not_tendsto_measureReal_tailRead_fixedEnum_disagreement`). Infinite nonzero support is outside the tail theorem. Do not claim that every measurable readout fails. Do not reopen the smallest quantile-band label, the full quantile band, the upward-closed class, the upper median, top-`K`, the lower median, the smallest-index maximizer, the fixed window-label penalty, the index-equivariant penalty, or the same-value fast-grid mean.

## Universal separation tending to 0 fails for the smallest quantile-band label (2026-12-13)

Do not claim that `bandMinPenalty` covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` for every coefficient vector. `bandMinLabel` keeps only the smallest index of `quantileBand`. On `0, 1, 2, 3, 4` that index is `3` and index `4` is dropped (`bandMin_not_absUpwardClosed`), so the rate-`1` set is not upward closed. On `twoPointWindow` the band is `{1, 2}` and only index `1` is kept (`bandMinLabel_ne_quantileBand`). Swapping those two indices does not move the penalty (`bandMinPenalty_not_swap_window`). For every design with `β 0 ≠ 0` and `β j = 0` for `j ≠ 0`, some `nScale > 0` makes the separation probability on the window `0, …, n` fail to tend to `0` (`exists_nScale_not_tendsto_measureReal_bandMinPenalty_sep`, `exists_nScale_bandMinPosterior_sep_not_tendsto`). The posterior mean is not a fixed-grid mean (`bandMinPosterior_not_fixedGrid`).

Do not transfer unconditionally centered `convSampleNpmle` from this penalty. The rate-`1` set is one index, and selection agreement with an enumeration of the true zeros is not discharged. Do not claim that separation stays away from `0` for every coefficient vector. Do not claim that every measurable readout fails. Do not reopen the full quantile band, the upward-closed class, the upper median, top-`K`, the lower median, the smallest-index maximizer, the fixed window-label penalty, the index-equivariant penalty, or the same-value fast-grid mean.

## A growing-window quantile band fails to separate an active index (2026-12-13)

Do not read inactive coordinates by placing rate `1` at every index of `0, …, N n` whose absolute value lies strictly above `windowAbsMedian` and at most `windowAbsUpper`, and the fast cap elsewhere, when `N n → ∞`. `windowAbsUpper` is the least absolute value on the window that already covers more than `(3 N) / 4` indices. On `0, 1, 2, 3, 4` the median is `2`, the upper cutoff is `3`, the band keeps index `3`, and it drops index `4` (`quantileBand_not_absUpwardClosed`). The upper median keeps index `4` (`quantileBand_ne_growingMedLarge`). The penalty is not a same-value penalty and not index-equivariant (`quantileBandPenalty_not_sameValue`, `quantileBandPenalty_not_indexEquivariant`). It is invariant under swaps of two indices inside the window (`quantileBandPenalty_swap_window`). Those swaps, with the likelihood ratio `designLaw_real_le_swap`, bound the separation probability by `R / m` for every fixed `m`, so the probability tends to `0` (`tendsto_measureReal_quantileBandPenalty_sep`). The posterior mean on `fastCapGrid` has the same limit (`quantileBandPosterior_inactive_not_zeroExtract`) and is not a fixed-grid posterior mean (`quantileBandPosterior_not_fixedGrid`). The coordinate values are not conditioned on a slab.

Do not retry this band. A keep-set that is not invariant under swaps of two indices inside the window is not this theorem. The smallest label inside the quantile band is settled separately: universal separation tending to `0` is false on the one-spike design, and centered `convSampleNpmle` is not transferred. Do not claim that every measurable readout fails. Do not claim that every swap-invariant window penalty is this theorem: the verified statement is this band. Do not reopen the upward-closed class, the upper median, top-`K`, the lower median, the smallest-index maximizer, the fixed window-label penalty, the index-equivariant penalty, or the same-value fast-grid mean.

## Every upward-closed fast-cap penalty on a growing window fails to separate an active index (2026-12-13)

Do not read inactive coordinates by a penalty that equals `1` on a keep-set which is upward closed in absolute value on `0, …, N n`, and equals the fast cap elsewhere, when `N n → ∞`. Upward closure means that a strictly larger absolute value in the window stays in the keep-set (`absUpwardClosed`). If the penalty keeps `jStar` inside the window, every covered window zero is at most `|x jStar|` (`upwardClosed_zero_le_active`); otherwise `|x jStar|` exceeds `fastLevel`. Both events tend to `0` (`tendsto_measureReal_upwardClosedPenalty_sep`). The upper median is this class (`growingMedLarge_absUpwardClosed`, `tendsto_measureReal_growingMedUpperPenalty_sep_of_upwardClosed`). Top-`K` is this class (`windowTopKeep_absUpwardClosed`, `tendsto_measureReal_windowTopPenalty_sep`) and is not the upper median: on `0, 1, 2, 3` the upper median keeps index `2` and top-`1` does not (`windowTopKeep_ne_growingMedLarge`). An index past the window carries the fast cap, which exceeds every fixed bound (`windowTopPenalty_outside`, `exists_windowTopPenalty_outside_gt`). The coordinate values are not conditioned on a slab.

Do not try another upward-closed rule (upper quantile, top-`K`, any superset of a selected index that is closed under strictly larger absolute values) as a separating candidate. Do not claim that a keep-set which is not upward closed separates or fails. A quantile band, rate `1` strictly above the window median and at most a higher window quantile, is not this theorem. Do not claim that every measurable readout fails. Do not reopen the upper-median, lower-median, smallest-index, fixed window-label, index-equivariant, or same-value fast-grid means.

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
Remaining: unconditional uniqueness of the fixed point, without a hypothesis that the size-biased variance stays strictly below `n` on the interval. Interval uniqueness under that hypothesis, including the exponential tilt at the left endpoint, is verified (`eq_of_magnitudeStep_twoPoint_fixed_of_expGap`, `eq_of_emCoordTwoPoint_fixed_of_expGap`). Do not treat the Popoviciu gap as necessary for that interval statement, and do not treat the interval statement as uniqueness on the whole half-line. For `κ ≥ 2` the active slab `[2t, |Z|]` of the frozen active-`B̂` certificate does not meet the tilt bound: `expTilt` at `2t` is at least `κ(1+δ) log(max(p,2)) n (floor/m) > n` (`not_expTilt_lt_n_of_kappa_ge_two`, `emOrbit_fixedPoint_not_expTilt_of_kappa_ge_two`). Do not apply `eq_of_emCoordTwoPoint_fixed_of_expGap` to that orbit. Do not read the envelope lower bound as `Var ≥ n`. Do not claim that `factor ≤ 1` makes the tilt fail, and do not claim that it holds, on the whole band: `factor ≥ 1` forces the tilt strictly above `n` (`expTilt_gt_n_of_ratio_ge_one`), while `factor ≤ 9/10` with estimated active minimum at least `3t` forces it strictly below `n` (`expTilt_lt_n_of_ratio_le_nine_tenths`). The band `9/10 < factor < 1` is mixed. Factor at most `99/100`, with estimated active minimum at least `3t`, forces the tilt strictly below `n` (`expTilt_lt_n_of_ratio_le_ninety_nine_hundredths`). Above `99/100`, `κ = 143/100` and `δ = 0` still has tilt `< n` (`emOrbit_fixedPoint_expTilt_lt_n_of_kappa_oneFortyThree`), while `κ = 101/100`, `δ = 2139/5000`, and pilot `3t` has tilt `> n` (`emOrbit_fixedPoint_expTilt_gt_n_of_near_one`). Do not treat `9/10` or `99/100` as the crossing. Do not treat the sign as a function of the factor alone. Do not treat high-mass at most `1` as a uniform sign: `κ = 143/100` still has tilt `< n`, and `κ = 101/100`, `δ = 2135/5000`, pilot `3t` has high-mass at most `1`, strictly above `1 - 4/483`, and tilt `> n` (`emOrbit_fixedPoint_expTilt_gt_n_of_hiMass_le_one`). The band `1 - 4/483 <` high-mass `≤ 1`, inside `99/100 < factor < 1` and with estimated active minimum at least `3t`, has both signs (`emOrbit_fixedPoint_expTilt_gt_n_of_hiMass_le_one`, `emOrbit_fixedPoint_expTilt_lt_n_of_thinHiMass`). Do not treat that thin band as a uniform uniqueness region, and do not raise the cut `1 - 4/483` through it. The pilot-`3t` point of that band has one slab fixed point of `emCoefStep`: the size-biased variance at `2t` is strictly below `n`, the odds are strictly below `1`, and the variance decreases past `2t` (`eq_of_emCoefStep_fixed_of_pilot_three_t`, `twoPointSizeBiasedVar_eq_tiltOdds`, `twoPointSizeBiasedVar_lt_of_gt`). The argument is `eq_of_orthogonalMap_twoPoint_fixed_of_var_lt`. Do not apply `eq_of_emCoordTwoPoint_fixed_of_expGap` there: the exponential tilt at `2t` is strictly above `n`. Do not treat this orbit as uniqueness for every point of the thin band. High-mass at most `1 - 4/483`, with estimated active minimum at least `3t`, forces the tilt strictly below `n` and makes slab fixed points of `emCoefStep` coincide (`expTilt_lt_n_of_hiMass_le_one_sub_four_div_fourEightyThree`, `eq_of_emCoefStep_fixed_of_hiMass_le_one_sub_four_div_fourEightyThree`). Population identification of an arbitrary finite Laplace-rate mixer is verified in `NpmleFiniteMixture`. Sample NPMLE consistency in outer measure is verified for a well-specified finite mixture (`tendsto_measureReal_exists_farSampleMax_of_wellSpecified`). The general-marginal theorem `tendsto_measureReal_exists_farSampleMax` still assumes uniqueness. Do not treat that hypothesis as proved when the marginal is not the mixture law. Re-estimation that keeps the decision slab is verified in `LearnOracleAdaptive`; it does not put `(H−L)²/(4n)` below `1`.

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
