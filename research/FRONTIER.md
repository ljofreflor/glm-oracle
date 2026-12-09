# glm-oracle research frontier

Updated after monotone adaptive thresholding EM iteration and remote RQ8/C9–C10 documentation merge (2026-12-08).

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
| Data-driven `T` hitting `𝒜ₙ` w.p.→1 | **EB + near-gap NPMLE tags inhabited**; Lindsay packaging for 2-pt closed; certificates meet estimated scales; **in-prob meeting of true universal scales under iid null pilots proved** (`tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`); full NPMLE estimator consistency (arbitrary mixing) still open | `ebConsistencyObligation_holds` / `_holds_nearGap`; `learnNearGapCertificate_meets_estimated_scales` / `_meets_trueUniversal_of_pilotMax_le`; `tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid(_of_nonneg_delta)`; `concreteLearningRule_nonparametricMLE_nearGap` |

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
| EM coord. map Lipschitz / contraction | **proved** (fixed Z) | `EmContractivity.emCoordTwoPoint_lipschitz` / `tendsto_emCoord_iterate` (Banach) |
| ECM-style coupled `(β,t)` contraction | **proved** | `EmCouple.emCoupleTwoPoint_lipschitz`; frozen-θ / adaptive on `pilotMax≤t` **proved**; pilot→`H`/`gap`/`q` Lip + `|Δw|` packaging **proved**; adaptive ECM Lip on inactive-target window **proved** (pair + uniform `Cq`); pair + **∀-pairs truncated-cone** A-window contraction (`…_is_contraction_of_A_window_uniform` / `_forall`); geometric iterate decay `prodAbs_iterate_le` / `emCoupleAdaptiveNearGapMap_iterate_prodAbs_le`; remaining: discharge uniform majorant from `(A₀,Amax,T)`, window-free Lip, Banach fixed-point |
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
| Winkler 1988 | abstract only; PDF pending |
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
1b. Couple GEM certificates to multi-step EM-iterate improvement budgets (… A-window pair + ∀-pairs truncated-cone contraction closed; geometric `prodAbs` iterate decay closed; remaining: discharge uniform majorant from scales, window-free Lip, Banach fixed-point).
2. ~~Inhabit `ConcreteLearningRule` / `LearningConsistencyObligation`~~ **done** for ECME estimated scales (`DataDrivenLearning`); prove true-scale consistency via stricter estimation (`learnedWeight_meets_true_of_stricter_scales` + active-scale concentration).
3. ~~Inhabit `InactiveGaussianLawGoal`~~ **done** (`InactiveGaussianLawGoal_holds`).
4. ~~Prove `GaussianMaxExtremeValueGoal`~~ **done**; ~~universal/Bonferroni/βmin/C9a + iid centered EV inhabitation~~ **done** (`EndogenousSeparationGoalIndexed` under eventual `βmin>2tₙ`).
5. Extend oracle transfer to measurable random pilots / varying dimension with true-support witnesses.
6. Full hierarchical EM contractivity in learned `(β, θ)`; Winkler extremes; general-measure `w'=−Var`; nonlinear GLM score gaps.
7. Noise-calibrated / Borel–Cantelli selection under an explicit common sampling law (C9).
8. Compare ordinary and thresholded EM empirically on matched datasets; report only executed experiments.

See `QUESTION.md` (RQ1–RQ8) and `CONJECTURES.md` (C1–C10). The primary unresolved problem remains a proper prior–learning pair yielding full oracle properties.
