# glm-oracle research frontier

Updated 2026-12-09 (Path LearnOracleSupport active coefficients: `LEAN_NUM_THREADS=1 lake env lean` + `:olean` EXIT=0; `AxiomAuditLearnOracleSupport` EXIT=0 on retry, 76 decls, axioms ⊆ {propext, Classical.choice, Quot.sound}). Frozen active-`B̂` iterates from `Z`, in the regime where `φ/√n →ₚ 0` is already verified, satisfy `√n |β^{(k)}−Z| = φ(|β^{(k−1)}|)/√n` and `|√n(β^{(k)}−β⁰)−√n ω|` equal to that quantity. Magnitudes initialized at `|Z|` are antitone and at least `2t`, so the orbit converges to a fixed point of the frozen step without `(H−L)²/(4n)<1`. The same nonvanishing-`βmin` and `log p = o(√n)` regime sends both gaps to `0` in probability, uniformly in the iteration and the active coordinate. `√n ω_j` is exactly `N(0,1)`. Axioms ⊆ {propext, Classical.choice, Quot.sound}. `TendstoInDistribution` is not packaged. Prior same-day fact: universal `learnHyper` does not force `φ/√n → 0`; `βmin ≥ 4t` alone does not either.

## Goal objective — evidence audit (do not mark complete)

Statuses: **verified** = Lean statement + prior lake/olean success + axiom audit (propext/Classical.choice/Quot.sound only) or executed numerical artifact; **partial** = substantial formal/numerical progress with named gaps; **written-unverified** = Lean source written, compile/axiom-audit blocked; **open** = missing or uninhabited.

| Requirement | Status | File / theorem evidence |
| --- | --- | --- |
| P0 vacuous learning / oracle semantics | **verified** (interfaces) | `GlmOracle/OracleLearning.lean`: `ConcreteLearningRule` is a genuine `Tendsto … (𝓝 1)` Prop (not `True`); constructive map excluded (`ConcreteLearning.lean`); FAILED_ATTEMPTS records vacated `:= True`. Learning *does not* close full oracle. |
| Orthogonal & Bregman deletion identities | **verified** | LeanWiki `BregmanDeletion.weightedAbs_deletion_eq_bregman`, `orthogonal_deletion_cost`; glm `MonotoneThresholdEM.orthogonal_em_deletion_cost`; num. `experiments/results_monotone_threshold_em.json` (max abs err ∼1e-13 / 1e-15). |
| Monotone thresholded GEM / greedy max-card / SI / summability / asym. exactness | **verified** (alg. cores) | LeanWiki `MonotoneThresholding.gem_nondecreasing_of_accepted`, `eta_sum_G_le_telescope`, `summableImprovement_of_telescope`; `GreedyCardinality.MaxCardinalityGreedyGoal_holds`; `ApproximateArgmin.isWeightedAbsMin_of_tendsto_approx`. Stat. GEM↔oracle coupling still **open**. |
| Fixed-point equivalence & bounded-weight impossibility | **partial** | **Verified:** `EmFixedPoint.em_limit_is_weighted_abs_min`; `EmCouple.emCoupleTwoPoint_lipschitz`; A-window majorant contraction (`adaptiveNearGapAWindowMajorant` / cone MapsTo / unique-FP-on-cone *assuming* FP); `BoundedWeightImpossibility.*`, `InactiveGaussianLawGoal_holds`, `BoundedWeightGaussianTailGoal_holds`. **Verified (2026-12-09 Path EmCouple; `lake env lean` + axioms):** frozen `emCoupleTwoPoint_abs_eq_emCoord`, `emCoordLip_lt_one_of_emCoupleLip_lt_one`, `existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone`, `truncatedConeFixedPointExistenceObligation_holds`. **Verified (2026-12-09 Path EmCoupleLearned; `lake env lean` + olean + axioms):** adaptive `TruncatedConeCarrier` / `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone` / `_of_pilotMax_bound` / `adaptiveTruncatedConeFixedPointExistenceObligation_holds` (axioms ⊆ {propext, Classical.choice, Quot.sound}; `AxiomAuditEmCoupleLearned`). Remaining: window-free joint `(β,θ)`. |
| Local tilted-variance contraction | **verified** (cert.) | `EmLocalStability.hasDerivAt_activeMagnitudeUpdate_twoPoint`; `LocalContractionCertificate` / `localContraction_of_popoviciu_gap`. Learned-hyperparameter coupling **open**. |
| Endogenous beta-min Thms I–IX | **partial** | **I** `EmFixedPoint` / `EmArgminClosed.isWeightedAbsMin_of_tendsto`; **II** `WeightedLassoStability.orthogonalMap_lipschitz`; plug-in **III-core** `quadratic_plugin_bound`; **IV** `support_stable_of_margin`; **V** score/weight pert. + `ScoreGap`; **VI** `BetaMin.no_false_neg_of_beta_min`; **VII** `OracleTransfer.support_eq_of_mem_admissible` + Prob/Measure/Op; **VIII** `EmSupportIdentification.finite_support_id_of_geometric` (cond.); endogenous sep. `EndogenousBetaMin.*` / iid under βmin. No explicit “Thm IX” name in-repo; package incomplete for full learned-EM oracle. |
| GaussianMax `nT²/(2log p)→ₚ1` | **verified** | LeanWiki `Probability/GaussianMax.lean`: `extremeValueInProbability_inactiveMax`, `GaussianMaxExtremeValueGoal_holds` (canonical iid product). |
| Inverse-prior learning without prescribing a prior | **partial** | Feasibility: `PriorFeasibility.admissible_nonempty(_normalized)`. Near-gap NPMLE + Lindsay/Carathéodory: `concreteLearningRule_nonparametricMLE_nearGap`, `lindsay_aligned_with_momentImage_caratheodory_R2`. **Verified (olean + axioms, 2026-12-09 Path EB):** near-gap + learnHyper→trueUniversal MeetsScales/weight-bounds; **active-`B̂` bridge:** `learnHyperActiveCertificate_*` + joint weight-bounds/active-envelope under βmin (`AxiomAuditEmpiricalBayesLearning`). **Verified (olean + axioms, 2026-12-09 Path LearnOracleSupport):** Lip-free null soft-threshold bridge — `MeetsScales`∧pilotMax ⇒ `trueSupportEventRand` / `supportEqEvent` vs univ ref; in-prob null theorems (`AxiomAuditLearnOracleSupport`; std axioms). **Verified (same day, nonempty):** `βmin ≥ 3t` + noise pilot-error + true-universal weight bounds ⇒ one-shot `trueSupportEventRand` (`orthogonalMap_support_iff_of_weightBounds_of_pilotError_betaMin`, `trueSupport_betaMin_of_meetsScales_of_pilotError`, `trueSupport_betaMin_of_learnHyper(_Active)_of_pilotError`, in-prob `tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_iid`). The `EmWeightBetaMin` margin `(κ+1)t < βmin` at `κ ≥ 2` implies `βmin ≥ 3t` (`betaMin_ge_three_scale_of_kappaMargin`). Margin stability `trueSupport_betaMin_stable_of_margin` and two-step re-evaluation at `βmin ≥ 4t` (`emTwoStep_support_iff_…`, `trueSupport_betaMin_emTwoStep_of_learnHyper_of_pilotError`). **Verified (same day, all iterates):** under `βmin ≥ 4t`, initialization `β⁽⁰⁾ = Z`, and frozen `(L,H,q)`, `{|β| ≥ 2t}` is forward-invariant on active coordinates (`emCoefStep_abs_ge_two_scale`, `emCoefIter_abs_ge_two_scale`). Every iterate weight lies in the decision slab `orthogonalMap_support_iff_of_decisionSlab`, so `emIterate_support_iff_of_weightBounds_of_pilotError_betaMin` and `trueSupport_betaMin_emAllIter_of_learnHyper(_Active)_of_pilotError` recover support at every finite step. In probability, uniformly in the iteration index: `tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_emAllIter_iid`. `(κ+1)t < βmin` at `κ ≥ 3` implies `βmin ≥ 4t` (`betaMin_ge_four_scale_of_kappaMargin`); `κ ≥ 2` does not. Active weights stay inside the selection-margin ball of `φ(|Z|)` (`weight_mem_selectionMargin_of_active_scale`, `emIterate_active_mem_selectionMargin`). Inactive re-evaluation at `0` need not (`inactive_zero_weight_not_mem_selectionMargin_ball`). **Verified (same day, active `φ/√n`):** `slab_div_sqrt_eq` identifies `(n t)/√n` with `√(2(1+δ) log(max(p,2)))`. Universal `learnHyper` uses `L = B/2` (`learnHyper_L_eq_half_slab`), so `φ(u)/√n` is at least half that constant at every magnitude (`learnHyper_weight_div_sqrt_ge`) and no EM iterate tends to `0` (`not_tendsto_learnHyper_emIter_weight_div_sqrt_zero`). Active-`B̂` uses `L = B̂/2` (`learnHyperActiveCertificate_L_eq_half_target`). On the pilot-error event with `βmin ≥ 4t`, every active iterate satisfies `B̂/(2√n) ≤ φ/√n ≤ B̂/√n` (`emIterate_active_weight_div_sqrt_sandwich`) and `φ/√n ≤` one third of the slab ratio, strictly below the slab (`emIterate_active_weight_div_sqrt_le_third_slab`). The boundary `β ≡ 4t`, `ω = 0`, `p = 2` stays at least `√(2(1+δ) log 2)/8` (`not_tendsto_four_scale_activeBhat_emIter_weight_div_sqrt_zero`). A floor `3t ≤ b` and `b + t ≤ βmin` gives `φ/√n ≤ 2(1+δ) log(max(p,2))/(b √n)` (`emIterate_active_weight_div_sqrt_le_envelope`). When that envelope tends to `0`, the active-`B̂` ratio tends to `0` in probability, uniformly in the iteration index and the active coordinate (`tendsto_prob_active_emIter_weight_div_sqrt_zero_iid`). The special case `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, `log(max(p,2))/√n → 0`, `δ > 0` is `tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`. **Verified (same day, active coefficients):** `emCoefIter_sqrt_sub_pilot` is `√n |β^{(k)}−Z| = φ(|β^{(k−1)}|)/√n`, and `emCoefIter_sqrt_noise_gap` equates `|√n(β^{(k)}−β⁰)−√n ω|` with that distance. `emCoefIter_tendsto_fixedPoint` converges the orbit from `Z` to a fixed point by monotonicity of the magnitudes, without `(H−L)²/(4n)<1`. The limit stays inside the same `√n` envelope (`emIterate_active_tendsto_fixedPoint_sqrt_le_envelope`). Under the βmin floor, `tendsto_prob_active_emIter_sqrt_sub_pilot_zero_of_betaMin_floor` and `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor` send both gaps to `0` in probability, uniformly in the iteration and the active coordinate. `sqrt_coord_hasLaw_stdNormal` is the exact `N(0,1)` law of `√n ω_j`. **Learning→oracle gap (precise remaining):** `TendstoInDistribution` (AEMeasurable of the data-dependent active-`B̂` certificate); uniqueness of this fixed point; re-estimating `(L,H,q)` from `β^{(k)}`; the inactive rate; full NPMLE. Hyperparameters stay frozen at the initial pilot. Winkler extremes **open** (PDF blocked). |
| Monotone-threshold EM numerical validation | **verified** (re-executed 2026-12-09) | `experiments/sim_monotone_threshold_em.py` → `results_monotone_threshold_em.json` (bit-identical to prior seed `20261208`; max abs err ∼1e-13 / 1e-15); manuscript §Numerical unchanged. Does **not** establish asymptotic oracle. |
| Docs / manuscript updates | **partial** | `FRONTIER` / `CONJECTURES` / `inverse-prior-status.tex` aligned to: verified near-gap trueUniversal; Lindsay/Carathéodory; compiled A-window majorant; **verified frozen + adaptive EmCouple cone ∃!**; full NPMLE/oracle open; Winkler PDF blocked. **PDF rebuild 2026-12-09:** `inverse-prior-status-build.pdf` (8 pages) from current `.tex`; canonical `inverse-prior-status.pdf` rewrite blocked (file lock). |
| Evidence standard (lake + axioms; no True/sorry/unjust. axioms) | **partial** | Historical `#print axioms` on transfer/stability/EmCouple Lip (`AxiomAudit*.lean`). **Path EmCouple (2026-12-09):** frozen cone-∃ audited. **Path EmCoupleLearned (2026-12-09):** `LEAN_NUM_THREADS=1 lake env lean GlmOracle/EmCoupleLearned.lean` EXIT=0; `lake build …:olean`; four adaptive cone-∃ decls audited via `AxiomAuditEmCoupleLearned.lean` (std axioms only). Grep: no `sorry`/`admit` in GlmOracle Lean. |
| Preserve beyond lean-wiki `7b31a61` / glm-oracle `b7255ff` | **verified** | Ancestors of current HEADs: lean-wiki `d6d337a`, glm-oracle `e21c41a` (+ verified EmCouple + EmCoupleLearned adaptive cone-∃). |

**Overall goal:** **not complete.** Primary blockers: learning→oracle gap (full NPMLE + support/normality transfer), Winkler PDF, RQ8 half-plane Lebesgue, window-free joint `(β,θ)`, host RAM for heavier modules.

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
| Data-driven `T` hitting `𝒜ₙ` w.p.→1 | **partial** — EB + near-gap NPMLE inhabited; Lindsay/Carathéodory packaging closed; **verified (olean+axioms, 2026-12-09):** near-gap + learnHyper→trueUniversal MeetsScales + weight-bounds; active-`B̂` certificate + joint weight-bounds/active-envelope under βmin; **null and nonempty (`βmin ≥ 3t`) soft-threshold support recovery in prob** from certificate weight bounds (`LearnOracleSupport`). **All frozen-hyperparameter EM iterates** recover nonempty support under `βmin ≥ 4t` (in prob, uniform in the iteration index). **Active `φ/√n →ₚ 0` verified** for frozen active-`B̂` iterates when `βmin` is bounded below by a positive constant and `log p = o(√n)` with `p → ∞` (`tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`). Universal `B = n t` and the margin `βmin ≥ 4t` alone do not force that limit. **Active-coefficient gap verified** in the same regime: `√n |β^{(k)}−Z| →ₚ 0` and `|√n(β^{(k)}−β⁰)−√n ω| →ₚ 0`, and the orbit converges pathwise to a frozen-step fixed point without a global contraction (`emCoefIter_tendsto_fixedPoint`). **Remaining learning→oracle gap:** distributional packaging of that `o_p(1)` gap; re-learning `(L,H,q)` along the path; full NPMLE still open | `ebConsistencyObligation_holds` / `_holds_nearGap`; `learnNearGapCertificate_meets_*`; `tendsto_prob_learnNearGapCertificate_*`; `learnHyperCertificate_*`; `learnHyperActiveCertificate_*`; `tendsto_prob_learnHyperActive_weight_bounds_and_activeEnvelope_iid`; `tendsto_prob_trueSupport_learnNearGapCertificate_null_iid`; `tendsto_prob_trueSupport_learnHyperCertificate_null_iid`; `tendsto_prob_supportEq_learnNearGapCertificate_univRef_null_iid`; `concreteLearningRule_nonparametricMLE_nearGap`; `lindsay_aligned_with_momentImage_caratheodory_R2` |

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
| Statistical beta-min separation / reactivation | det. packaging + iid indexed inhabitation under `βmin>2tₙ` **proved**; GEM budget coupling open |
| Monotonicity-only stagnation / η=0 analysis | open |
| Intrinsic hierarchical threshold (RQ8) vs post-M-step GEM | open priority; GEM remains a benchmark |

The accepted deletion cutoff is algorithmic and must not use the true support or beta-min. A monotone thresholded trajectory does not by itself establish stationary convergence or oracle properties.

## Noise-calibrated iterative selection (RQ7 / C9)

New literature acquisition queue in `REFERENCES.md`: Donoho–Johnstone and Donoho (Gaussian noise thresholds), Bickel–Ritov–Tsybakov (RE), Butucea et al. (exact recovery boundaries), She (TISP/GLM), Blumensath–Davies (IHT), van de Geer–Bühlmann–Zhou (thresholded LASSO), Ndaoud–Tsybakov (adaptive exact recovery), Qian–Field (strong consistency/LIL).

| Target | Status |
| --- | --- |
| Gaussian union bound and sharper universal-threshold tail bound | Chernoff + Finset union + upper/lower envelopes **proved**; full EV `→ₚ1` **proved** (`GaussianMaxExtremeValueGoal_holds`) |
| Simultaneous noise / endogenous active bias / beta-min separation | open |
| Statistically eligible deletion sets + actual GEM budget | open |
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
| Audit overlap with EMVS / Spike-and-Slab LASSO / GLM EM coordinate descent | pending |

## Next proof obligations

0. Prioritize RQ8: continuous/general-measure exact observed EM mono (… half-strip `b≠0` for every finite `c`-floor closed via `…_halfStrip_ge`; finite-measure `b=0` closed; remaining: Lebesgue on `{λ>0}` with unrestricted `c→−∞`); hyperparameter learning of intrinsic `(λ,c)` mixers. Do not treat post-M-step sparsification as the final algorithm.
1. Extend `EmWeightConcentrationGoalInProb` to data-learned mixers: **scale-learned fixed-shape inhabited**; controlled-odds tilted Lip inhabited abstractly but **empty on oracle scales**. **Near-gap EmWeight closed in-prob**. Signal-dependent B̂ closed. **In-prob true-universal meeting for near-gap NPMLE closed** (`tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`); remaining: full NPMLE consistency for arbitrary mixing.
1b. Couple GEM certificates to multi-step EM-iterate improvement budgets (… A-window/majorant truncated-cone contraction **compiled**; frozen-θ + adaptive cone ∃! **verified** 2026-12-09; remaining: window-free Lip).
1c. **Learning→oracle gap (C1/C1d/C6d):** near-gap + learnHyper/EB trueUniversal MeetsScales + weight-bounds, and active-`B̂` certificate + joint weight-bounds/active-envelope tendsto under βmin **verified** (Path EB). **Null soft-threshold support / univRef supportEq in prob verified. Nonempty-support one-shot `trueSupportEventRand` in prob verified** under noise pilot-error and `βmin ≥ 3t` (Lip-free; `learnHyper` / `learnHyperActive` stricter-scale bounds, not `learnNearGap` on signal pilots). **Two-step weight re-evaluation verified** at `βmin ≥ 4t`. **All frozen-`(L,H,q)` iterates from `β⁽⁰⁾=Z` verified** at `βmin ≥ 4t`: active magnitudes stay ≥ `2t`, every weight lies in the decision slab, and support matches at every finite step (in prob, uniform in the iteration index). Active weights lie in the selection-margin ball of `φ(|Z|)`; inactive `φ(0)` need not. **Active weight rate verified** for the frozen active-`B̂` certificate: under `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, and `log(max(p,2))/√n → 0`, `φ(|β^{(k)}|)/√n →ₚ 0` uniformly in the iteration index and the active coordinate (`tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`). Universal `learnHyper` (`B = n t`, `L = B/2`) and the margin `βmin ≥ 4t` alone do not. **Active coefficients verified** in that same regime, without `(H−L)²/(4n)<1`: the orbit from `Z` converges to a frozen-step fixed point (`emCoefIter_tendsto_fixedPoint`), and both `√n |β^{(k)}−Z|` and `|√n(β^{(k)}−β⁰)−√n ω|` tend to `0` in probability (`tendsto_prob_active_emIter_sqrt_sub_pilot_zero_of_betaMin_floor`, `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor`). `√n ω_j` is `N(0,1)` (`sqrt_coord_hasLaw_stdNormal`). Remaining: `TendstoInDistribution` packaging; uniqueness of the fixed point; re-estimating `(L,H,q)` from `β^{(k)}`; full NPMLE consistency (arbitrary mixing).
2. ~~Inhabit `ConcreteLearningRule` / `LearningConsistencyObligation`~~ **done** for ECME estimated scales (`DataDrivenLearning`); prove true-scale consistency via stricter estimation (`learnedWeight_meets_true_of_stricter_scales` + active-scale concentration).
3. ~~Inhabit `InactiveGaussianLawGoal`~~ **done** (`InactiveGaussianLawGoal_holds`).
4. ~~Prove `GaussianMaxExtremeValueGoal`~~ **done**; ~~universal/Bonferroni/βmin/C9a + iid centered EV inhabitation~~ **done** (`EndogenousSeparationGoalIndexed` under eventual `βmin>2tₙ`).
5. Extend oracle transfer to measurable random pilots / varying dimension with true-support witnesses.
6. Full hierarchical EM contractivity in learned `(β, θ)`; Winkler extremes (PDF blocked); general-measure `w'=−Var`; nonlinear GLM score gaps.
7. Noise-calibrated / Borel–Cantelli selection under an explicit common sampling law (C9).
8. Compare ordinary and thresholded EM empirically on matched datasets; report only executed experiments.

See `QUESTION.md` (RQ1–RQ8) and `CONJECTURES.md` (C1–C10). Primary unresolved problem: learning→oracle gap for a proper prior–learning pair (near-gap scale meeting alone is insufficient).
