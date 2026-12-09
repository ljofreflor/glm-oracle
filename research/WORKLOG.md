# glm-oracle worklog

## 2026-12-09 — adaptive ECM iterate decay + ∀-pairs A-window contraction

### Verified (glm-oracle / EmCouple + EmCoupleLearned; `lake build :olean` OK)
- `prodAbs_nonneg` / `prodAbs_iterate_le` / `prodAbs_succ_iterate_le`
- `emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform_forall`
  (uniform majorant `K₀<1` on `{0≤t≤T}`)
- `emCoupleAdaptiveNearGapMap_iterate_prodAbs_le`
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound`

### Still open
- Explicit majorant discharge from `(A₀,Amax,T,C,n)`;
  window-free joint Lip; Banach fixed-point packaging in `prodAbs`.

## 2026-12-09 — half-strip Lebesgue for arbitrary finite `c`-floor

### Verified (lean-wiki / ContinuousMixedEM; `lake env lean` OK)
- `integrable_exp_moment_volume_halfStrip_ge`
- `isSigmaCompact_halfStrip_ge`
- `integrable_exp_completeLogMixedCont_volume_halfStrip_ge`
- `integrable_exp_moment_volume_halfStrip_of_ge_zero` (specialization)
- Still open: full half-plane with unrestricted `c → −∞` (moment explodes when `b ≠ 0`)

## 2026-12-09 — NPMLE true-universal meeting in prob + A-window contraction

### Verified (glm-oracle / EmpiricalBayesLearning; `lake env lean` OK)
- `tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`
  (pilotMax event ⊆ MeetsScales(trueUniversal) + measure mono +
  `tendsto_prob_pilotMaxAbs_le_universal_iid`)
- `tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid_of_nonneg_delta`
  (discharges `hu` via `universal_nearGap_Br_of_nonneg_delta`)

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK)
- `emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform`
  (strict contraction packaging when uniform A-window Lip coeff `< 1`)

### Still open
- Full nonparametric NPMLE consistency beyond near-gap / universal scales;
  window-free joint Lip; Banach iterates for adaptive couple;
  Winkler PDF; full half-plane Lebesgue.

## 2026-12-09 — `b=0` finite moments + Mathlib Carathéodory moment-image

### Verified (lean-wiki / ContinuousMixedEM; `lake build` OK)
- `exp_moment_eq_one_of_b_eq_zero` / `integrable_exp_moment_of_b_eq_zero`
- `integrable_exp_completeLogMixedCont_of_b_eq_zero` /
  `_of_b_eq_zero_compact`
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound`

### Verified (lean-wiki / GeneralizedMomentSets; `lake build` OK)
- `exists_finset_card_le_finrank_succ_of_mem_convexHull` (Mathlib Carathéodory)
- `exists_finset_card_le_three_of_mem_convexHull_R2` (`finrank ℝ×ℝ = 2`)
- `winklerPackage_two_constraints_le_three`

### Verified (glm-oracle / EmpiricalBayesLearning; `lake env lean` OK)
- `lindsay_aligned_with_momentImage_caratheodory_R2`
- `exists_momentImage_finset_card_le_three`

### Still open
- Full Winkler extreme-point theorem (PDF pending);
  NPMLE consistency; window-free joint Lip; full half-plane Lebesgue.

## 2026-12-09 — uniform A-window `Cq` for adaptive ECM

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK)
- `learnNearGapHyper_q_lipschitz_of_pilotMax_lip_uniform`
  (pair-free odds Lip via `KhiU = …(2·nearGapH Amax − B)…`)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window_uniform`
  (discharges `|Δq|` into `of_Hq_pilotLip` with fixed `Cq`)

### Still open
- Window-free global joint Lip (no A₀/Amax hypothesis);
  NPMLE; Winkler; unbounded `{λ>0}` moments.

## 2026-12-09 — σ-compact continuous EM packaging (lean-wiki)

### Verified (lean-wiki / ContinuousMixedEM; `lake env lean` OK)
- `continuous_exp_moment` / `integrableOn_exp_moment_of_isCompact`
- `integrable_exp_moment_of_isCompact_support`
- `measure_lamPos_compl_eq_zero_of_subset_support`
- `integrable_exp_completeLogMixedCont_of_isSigmaCompact_support`
- `integrable_exp_completeLogMixedCont_of_isCompact_support_finite`
- `isCompact_Icc_prod_subset_lamPos` /
  `integrable_exp_completeLogMixedCont_of_rectangle`
- `isSigmaCompact_lamPos` /
  `integrable_exp_completeLogMixedCont_of_lamPos_support`
- `integrableOn_exp_neg_mul_Ici` / `isSigmaCompact_halfStrip`
- `integrable_exp_moment_volume_halfStrip` /
  `integrable_exp_completeLogMixedCont_volume_halfStrip`
  (`b ≠ 0`, Lebesgue on `[ε,∞)×[0,∞)`)

### Still open
- Full half-plane Lebesgue (unrestricted `c`); NPMLE consistency;
  full Winkler; window-free joint adaptive Lip.

## 2026-12-09 — learnNearGapHyper `q` Lip → adaptive ECM window

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK; axioms: propext/Classical.choice/Quot.sound)
- `learnNearGapHyper_q_abs_sub_le_of_A_bound` (certificate odds via pilot scales)
- `learnNearGapHyper_q_abs_sub_le_of_pilotMax` (compose with `scalesFromPilots_A_lipschitz`)
- `learnNearGapHyper_q_lipschitz_of_pilotMax_lip` (state Lip under pilot-max Lip + A-window)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window` (discharges `|Δq|` into adaptive ECM Lip)

### Still open
- Global (window-free) joint Lip; NPMLE; Winkler; σ-compact EM; large-H EmWeight.

## 2026-12-09 — near-gap `q` local Lipschitz in inactive target

### Verified (glm-oracle / PriorFeasibility; `lake env lean` OK)
- `qLo_nearGapH_eq*` / `qHi_nearGapH_eq`
- `mkNearGapCertificate_q_eq` / `mkNearGapCertificate_q_abs_sub_le`
- Factor Lip: `nearGapQLoRational/Exp_abs_sub_le`, `nearGapQHiRational/Exp_*`
- Product Lip: `qLo_nearGapH_abs_sub_le`, `qHi_nearGapH_abs_sub_le`
- Certificate odds: `mkNearGapCertificate_q_abs_sub_le_of_A_bound`
  (`|Δq| ≤ ((Klo+Khi)/2)·|ΔA|` on `A₀ ≤ A,A' ≤ Amax`)

### Closed downstream
- PilotMax / state transfer and adaptive ECM window packaging (see entry above).

## 2026-12-09 — wire `|Δw|` into adaptive ECM Lip off pilot-max

### Verified (lean-wiki / Weight)
- `twoPointWeight_abs_sub_le_of_H` (fixed-`q`, `t≥0`)
- `twoPointWeight_abs_sub_le_of_q` (fixed-`H`)
- `twoPointWeight_abs_sub_le_of_H_q` (triangle in `(H,q)` at fixed `L`)
- Axiom audit (Weight): `propext` / `Classical.choice` / `Quot.sound` only.

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK)
- `learnNearGapHyper_H_lipschitz_of_pilotMax_lip`
- `learnNearGapHyper_weight_abs_sub_le` (`L` pilot-invariant)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_weightBound`
- `learnNearGapHyper_weight_abs_sub_le_of_pilotLip`
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_Hq_pilotLip`
  (joint Lip under pilot-max Lip + `|Δq|` Lip + `t≥0`)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_same_q_pilotLip`

### Still open
- Full `lake build` blocked by disk/OOM on this machine; use sequential
  `lake env lean` until free space recovers.
- NPMLE consistency; Winkler; σ-compact EM; large-H EmWeight;
  window-free global joint Lip.

## 2026-12-09 — goal evidence snapshot (partial audit)

### Present in tree (spot-checked)
- Thms I–VIII cores / Bregman / GEM / greedy / GaussianMax EV: Lean decls present
  (`EmArgminClosed`, `orthogonalMap_lipschitz`, `BetaMin`, `OracleTransfer*`,
  `BregmanDeletion`, `MaxCardinalityGreedyGoal_holds`,
  `GaussianMaxExtremeValueGoal_holds`, …).
- P0: no `sorry` / vacuous `True` learning predicates in GlmOracle Lean (grep).
- Sims executed: `experiments/results_monotone_threshold_em.json`; manuscript §Numerical.
- HEADs beyond baselines: lean-wiki `48d62d2`, glm-oracle `c0c9c02`
  (vs `7b31a61` / `b7255ff`).

### Not closed (blocks goal completion)
- Full inverse-prior learning ⇒ oracle properties (NPMLE consistency; Winkler PDF).
- Joint adaptive `(β,θ)` contraction off `pilotMax≤t` (ρ-in-`H` at `t>0` still open).
- Large-H EmWeight; σ-compact non-atomic continuous EM; GLM score gaps.

## 2026-12-09 — two-point ρ Lipschitz in odds q and in H

### Verified (lean-wiki / Weight)
- `abs_exp_sub_le` (`|e^x−e^y| ≤ e^{max}·|x−y|`)
- `twoPointRho_abs_sub_le_of_q` / `_of_nonneg_t`
- `twoPointRho_abs_sub_le_of_H_at_zero`
- `twoPointRho_abs_sub_le_of_H` (`t≥0`: explicit Lip constant in `H`)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Wire `|Δw|` bound into adaptive ECM contraction off pilot-max.

## 2026-12-09 — two-point weight ΔH/Δρ decomposition

### Verified (lean-wiki / Weight)
- `twoPointRho_nonneg` / `twoPointRho_le_one`
- `twoPointWeight_abs_sub_le`
  (`|Δw| ≤ |ΔH| + max(H−L,H'−L)·|Δρ|` at fixed `L`)
- Compiles; feeds EmCouple adaptive triangle `|Δw|` term.

### Still open
- Lipschitz control of `|Δρ|` in `(H,q)`; close joint adaptive contraction.

## 2026-12-09 — adaptive ECM triangle seed (joint Lip)

### Verified (glm-oracle / EmCouple + EmCoupleLearned)
- `emCoupleTwoPoint_fixedState_prodAbs_le` (`(2/n)·|Δw|` at fixed state)
- `learnNearGapHyper_gap_lipschitz_of_pilotMax_lip` (state Lip via pilotMax Lip)
- `emCoupleAdaptiveNearGapMap_prodAbs_triangle`
  (same-θ ECM Lip + fixed-state hypersensitity; weight-diff control open)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Bound `|Δ twoPointWeight|` under near-gap hypers changes; close joint
  adaptive contraction off pilot-max; NPMLE; Winkler; σ-compact mixers.

## 2026-12-09 — pilot Lipschitz of near-gap hypers + finite Dirac EM moments

### Verified (glm-oracle)
- `DataDrivenLearning.inactivePilotFloor_lipschitz`
- `DataDrivenLearning.scalesFromPilots_A_lipschitz`
- `EmCoupleLearned.learnNearGapHyper_L_eq` / `_L_eq_of_pilots`
- `EmCoupleLearned.learnNearGapHyper_H_eq` / `_H_lipschitz`
- `EmCoupleLearned.learnNearGapHyper_gap_lipschitz`
  (`|Δ(H−L)| ≤ κ n |Δ pilotMax|`; seed for joint adaptive `(β,θ)` Lip)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Verified (lean-wiki / ContinuousMixedEM)
- `finiteAtomMeasure_eq_sum_dirac`
- `integrable_exp_moment_finiteAtomMeasure`
- `integrable_exp_completeLogMixedCont_finiteAtomMeasure`
  (concrete finite-Dirac mixer exponential-moment discharge)

### Still open
- Full multi-step joint `(β,θ)` Lip/contraction off the pilot-max event;
  NPMLE consistency beyond Lindsay packaging; Winkler PDF;
  σ-compact continuous mixers beyond finite Diracs; large-H EmWeight.

## 2026-12-09 — near-gap NPMLE packaging / meets estimated scales

### Verified (glm-oracle / EmpiricalBayesLearning)
- `learnNearGapCertificate_meets_estimated_scales`
- `universal_nt_sq_eq` / `universal_nearGap_Br_of_nonneg_delta`
- `npmleNearGapPipeline` +
  `concreteLearningRule_nonparametricMLE_nearGap`
  (data-driven near-gap finite-support rule tagged `nonparametricMLE`;
  pathwise meets estimated scales; full NPMLE consistency still open)
- `ebConsistencyObligation_holds_nearGap` (`Or.inr` packaging)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.
- P0 scan: no `sorry` / vacuous `True` learning predicates in GlmOracle Lean.

### Still open
- Full NPMLE consistency / recovery of oracle-admissible class;
  Winkler; concrete continuous-EM mixer moments; joint `(β,θ)` off
  pilot-max.

## 2026-12-09 — exponential-moment continuous Laplace integrability

### Verified (lean-wiki / ContinuousMixedEM)
- `exp_completeLogMixedCont_le` / `_le_mul` (`mixedNorm ≥ 1` ⇒ kernel ≤
  pure exponential decay)
- `integrable_exp_completeLogMixedCont_of_exp_moments` (support in
  `{λ>0}` + integrable `e^{-λ|b|-c·1_{b≠0}}` ⇒ integrable Laplace kernel)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Discharge exponential moments for concrete mixers; NPMLE; Winkler;
  multi-step joint `(β,θ)` off the pilot-max event.

## 2026-12-09 — adaptive near-gap ECM couple (pilotMax event)

### Verified (glm-oracle / EmCoupleLearned)
- `emCoupleAdaptiveNearGapMap` (state-dependent pilot readout → learn θ → ECM)
- `emCoupleAdaptiveNearGapMap_eq_frozen_of_constPilot`
- `learnNearGapHyper_eq_of_pilotMax_le` (hypers collapse on `pilotMax ≤ t`)
- `emCoupleAdaptiveNearGapMap_is_contraction_of_pilotMax_bound`
  (adaptive map contracts when all readouts obey the pilot-max bound and the
  universal scale-gap criterion holds)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Multi-step joint `(β,θ)` outside the pilot-max event; full exponential-moment
  continuous EM; NPMLE; Winkler.

## 2026-12-09 — general-measure EM packaging (integrability hyps)

### Verified (lean-wiki / ContinuousMixedEM)
- `integral_posteriorDensityCont_eq_one` (from `Z>0` alone)
- `observedLogLikCont_eq_emQ_add_entropy_posterior` (integrable ρ, ρ·f)
- `observedLogLikCont_ge_emQ_add_entropy` (Gibbs/KL; no compact support)
- `meanLamCont_posterior_nonneg` / `meanCCont_posterior_nonneg` (a.e. signs)
- `observedLogLikCont_mono_of_intrinsicHardSoft` (packages ELBO + Q-mono +
  variational under Laplace positivity + integrability + a.e. signs)
- `laplaceMassCont_pos_of_pos_measure_compact` (positive-measure compact
  `K ⊆ lamPos` + integrable kernel ⇒ `Z>0`)
- Compact-support theorems now specialize the general forms.
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Full exponential-moment / σ-compact integrability discharge; NPMLE
  consistency; Winkler; joint adaptive `(β,θ)`.

## 2026-12-09 — compact-support variational `ℓ≥Q+H` + observed EM mono

### Verified (lean-wiki / ContinuousMixedEM)
- `observedLogLikCont_ge_emQ_add_entropy_of_isCompact_support`
  (Gibbs/KL via `log x ≤ x−1`; arbitrary continuous strictly positive
  probability density on compact support)
- `observedLogLikCont_mono_of_intrinsicHardSoft_of_isCompact_support`
  (ELBO equality at posterior + Q-mono + variational inequality at
  updated coefficient with frozen E-step density)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.
- `lake build LeanWikiLib.Analysis.LaplaceTransform.ContinuousMixedEM` OK.

### Still open
- General-measure posterior disintegration beyond compact support;
  NPMLE consistency beyond Lindsay packaging; Winkler; joint adaptive
  `(β,θ)`.

## 2026-12-09 — continuous Q-gap / Q-mono + mean nonnegativity

### Verified (lean-wiki / ContinuousMixedEM)
- `completeLogMixedCont_sub_eq_neg_intrinsicObj_sub`
- `integral_density_mul_intrinsicObj`
- `emQCont_sub_eq_neg_intrinsic_sub`
- `emQCont_le_intrinsicHardSoft`
- `emQCont_le_intrinsicHardSoft_posterior_of_isCompact_support`
- `meanLamCont_posterior_nonneg_of_isCompact_support` /
  `meanCCont_posterior_nonneg_of_isCompact_support`
- Prior: compact-support well-definedness + posterior ELBO identity
  (axioms: propext / Classical.choice / Quot.sound).

### Still open (superseded by next entry)
- Continuous variational inequality `ℓ ≥ Q+H` (Gibbs/KL) then
  compact-support observed mono; general-measure disintegration;
  NPMLE consistency; Winkler; joint adaptive `(β,θ)`.

## 2026-12-09 — compact-support well-definedness + continuous ELBO

### Verified (lean-wiki / ContinuousMixedEM)
- `integral_exp_completeLogMixedCont_pos_of_isCompact`
- `integrable_exp_completeLogMixedCont_of_isCompact_support` /
  `integral_exp_completeLogMixedCont_pos_of_isCompact_support`
- ELBO scaffolding: `laplaceMassCont` / `posteriorDensityCont` /
  `emQCont` / `entropyCont`
- `integral_posteriorDensityCont_eq_one_of_isCompact_support` /
  `observedLogLikCont_eq_emQ_add_entropy_posterior_of_isCompact_support`
- Continuous means / gap: `meanLamCont` / `meanCCont` /
  `completeLogMixedCont_sub`
  (axioms: propext / Classical.choice / Quot.sound).

### Verified (glm-oracle)
- `EmCoupleLearned.emCoupleLearnNearGapMap_is_contraction_of_scaleGap`
- `EmpiricalBayesLearning.learnNearGapCertificate_lindsay`
  (same axiom audit).

### Still open
- Continuous `emQCont` mono under intrinsic hard/soft;
  general-measure posterior disintegration; NPMLE consistency beyond
  Lindsay packaging; Winkler extreme support; joint adaptive `(β,θ)`.

## 2026-12-09 — continuous EM analytic bridge + frozen-θ EmCouple

### Verified (lean-wiki)
- `ContinuousMixedEM.continuousOn_mixedNorm_ne_zero` /
  `continuousOn_log_mixedNorm` / `completeLogMixedCont` /
  `integrableOn_log_mixedNorm_of_isCompact` /
  `integrableOn_completeLogMixedCont_of_isCompact`
- `finiteAtomMeasure` / `observedLogLikCont` /
  `integral_exp_completeLog_finiteAtomMeasure` /
  `observedLogLikCont_mono_of_finiteAtomMeasure`
- Weighted Dirac: `weightedAtomMeasure` /
  `meanLamMixed_eq_integral_fst` / `meanCMixed_eq_integral_snd` /
  `observedLogLik_weighted_mono_of_intrinsicHardSoft` /
  `observedLogLikCont_weighted_mono_of_intrinsicHardSoft`
  (axioms: propext / Classical.choice / Quot.sound).

### Verified (glm-oracle)
- `EmCoupleLearned.mkNearGapCertificate_gap_eq` /
  `emCoupleTwoPoint_learnNearGap_lipschitz` / `_is_contraction` /
  `emCoupleTwoPoint_learnHyper_*`
  (same axiom audit).
- `EmWeightLearnedGemCouple` one-step learned GEM couple (prior turn).

### Also verified
- `EmpiricalBayesLearning.learnHyperCertificate` /
  `_lindsay` / `_meets_estimated_scales` (support-2 Lindsay package).

### Still open
- General-measure continuous EM posterior mono; NPMLE consistency
  (existence/recovery beyond Lindsay packaging); Winkler extreme support;
  joint adaptive `(β,θ)` trajectories.

## 2026-12-08 — learned `(L,H,q)` EmWeight–GEM couple

### Verified
- `EmWeightLearnedGemCouple.monotoneDeletionCertificate_learnHyper_softThreshold_couple`
- `learnNearGapHyper` / `nearGapCertFromPilots` under `κ≥2`, `n t²≥2log2`
- `monotoneDeletionCertificate_learnNearGap_softThreshold_couple`
  (axioms: propext / Classical.choice / Quot.sound).

### Still open
- Continuous EM integrability / general-measure mono; NPMLE Lindsay;
  Winkler extreme support; multi-step joint `(β,θ)` trajectories.

## 2026-12-08 — signal-dependent B̂ scales

### Verified
- `DataDrivenScales.estimatedActiveTarget` / `_pos` / `_le_universal` /
  `_lt_universal_of_separation` /
  `tendsto_prob_estimatedActiveTarget_lt_universal_iid`
  (axioms: propext / Classical.choice / Quot.sound).
- `DataDrivenLearning.scalesFromPilotsActive` /
  `scalesFromPilotsActive_stricter_than_scalesFromPilots` /
  `learnedWeight_meets_true_of_scalesFromPilotsActive`
  (same axiom audit).
- Dependent modules `EmWeightNearGapGaussian`, `EmWeightGemCouple`,
  `EmWeightScaleLearnedGaussian` rebuild clean.

## 2026-12-08 — monotone thresholding EM iteration (continued)

### Corrections
- Learning interfaces: vacuous `True` predicates removed earlier; constructive
  feasibility map excluded from `ConcreteLearningRule`.
- Popoviciu gap documented as sufficient, not necessary.
- Probabilistic transfer tied to true support `Sₙ` via
  `IndexedSoftThresholdExperiment`.
- Open goals no longer encoded as `False` /
  tautological `P ≤ α → P ≤ α`.

### Verified this session
- `EndogenousBetaMin.hardThreshold_support_eq_of_separation` (build + axioms).
- `GaussianMax`: `ExtremeValueInProbability`, `stdNormalCdf`,
  `extremeValueRatio_of_exactEV`, `extremeValueRatio_mem_Icc_of_bounds`,
  Chernoff tails `gaussianReal_ge_le_exp` /
  `gaussianReal_abs_ge_le_two_exp` /
  `gaussianReal_abs_ge_le_two_exp_of_inv_n`,
  Finset union `inactive_max_tail_le_chernoff_union` /
  `inactive_max_tail_le_two_p_exp`,
  upper envelope `two_p_exp_le_pow_of_scale` /
  `tendsto_two_p_exp_of_scale` /
  `tendsto_inactive_max_upper_envelope`,
  density lower bounds `gaussianPDFReal_antitoneOn_Ici` /
  `gaussianReal_Icc_ge_mul_pdf` / `gaussianReal_ge_ge_mul_pdf`,
  lower-scale algebra `p_exp_ge_pow_of_lower_scale`
  (axioms: propext/choice/Quot.sound only).
- `BoundedWeightImpossibility`: corrected `InactiveGaussianLawGoal` to
  include `HasLaw` + `iIndepFun` (was incorrectly ∀ arbitrary `Z`);
  `selection_prob_le_of_productBound`;
  pathwise `softThresholdSupportEq_subset_inactive_pilots`;
  independence factorization `inactive_pilots_measure_eq_prod` /
  `inactive_pilots_measure_eq_pow`; `hasLaw_inactive_abs_le`.
  Lower-EV helpers: `one_sub_pow_le_exp`, `max_cdf_le_exp_of_product`.
  CDF identities: `stdNormalCdf_neg`,
  `stdNormal_abs_le_eq_inactivePilotFactor`,
  `gaussianReal_invN_abs_le_eq_inactivePilotFactor`.
  Lower density rewrite: `invN_width_sq_expansion`,
  `invN_density_prefactor`, `gaussianReal_invN_ge_ge_density`,
  `GaussianMaxLowerDensityRewriteGoal_holds`.
  Lower asymptotics: `tendsto_half_delta_mul_sub_sqrt`,
  `tendsto_rpow_div_exp_sqrt_log`,
  `tendsto_rpow_div_exp_const_sqrt_log`.
  Lower envelope assembly: `p_mul_tail_ge_of_lower_scale`,
  `tendsto_lower_scale_density_envelope`,
  `tendsto_p_mul_tail_of_lower_scale`,
  `tendsto_p_mul_abs_tail_of_lower_scale`,
  `tendsto_exp_neg_p_mul_abs_tail_of_lower_scale`,
  `tendsto_inactive_max_lower_envelope` (under uniform `(1-α)^p` bound).
  Independent inactive-max product: `inactive_max_lt_eq_one_sub_pow`,
  `tendsto_inactive_max_lt_of_lower_scale`,
  `tendsto_inactiveMax_lt_of_lower_scale` (via `inactiveMax`),
  `tendsto_ev_ratio_le_one_sub_of_lower_scale` (ratio lower half),
  `tendsto_ev_ratio_ge_one_add_of_upper_scale` (ratio upper half).
- `PriorFeasibility.certificate_induces_normalized_prior` /
  `admissible_nonempty_normalized`.
- Numerical: orthogonal / Bregman identities to ~1e-13; expanded method
  comparison (incl. adaptive LASSO + oracle benchmark) written to
  `experiments/results_monotone_threshold_em.json`. Homogeneous-weight GEM
  over-deletes; post-convergence threshold / adaptive LASSO fare better in
  this design — confirms sparsification need not improve oracle recovery.

### Still open
- Fixed-`Ω` `EndogenousSeparationGoal` for non-product models; endogenous
  (iteration-dependent) GEM budgets beyond exogenous univ lower bounds.
- Local/tilted-variance EmWeight for data-learned mixers (global Popoviciu
  route for large-H certificates formally obstructed);
  NPMLE Lindsay consistency; general-measure `w'=−Var`.
  (EBConsistencyGoal inhabited via empiricalBayesMarginal tag; learnHyper
  collapses to univ mixer on pilotMax; EmWeight two-point + ECME + GEM closed.)

### Newly closed (scale-learned fixed-shape EmWeight)
- `EmWeightScaleLearnedGaussian.emWeightConcentrationGoalInProb_scaleLearned_iid`:
  `λ̂ = κ n · inactivePilotFloor · φ/φ(0)` with fixed `(L,H,q)`; collapses to
  two-point EmWeight on `pilotMax ≤ t`.
- Bypasses large-H certificate odds explosion while remaining data-dependent.

### Newly closed (tilted local variance / Lip infrastructure)
- LeanWiki `twoPointSizeBiasedVar_le_tiltB_mul_gap_sq` /
  `tiltB_div_sum_le_exp_gap` / `twoPointSizeBiasedVar_le_exp_gap` /
  `twoPointWeight_lipschitz_of_var_bound` /
  `twoPointWeight_diff_le_exp_gap_at_zero`.
- `EmWeightCertificateObstruction.tiltedLip` /
  `tiltedLip_le_popoviciu_of_small_odds` /
  `mkCertificate_weight_diff_le_tilted`: tilted Lip beats Popoviciu when
  `q H / L ≤ 1/4`; remaining gate is certificate odds small enough.

### Newly closed (first EM soft-threshold GEM surplus)
- LeanWiki `softThresholdObj_pilot_gap_of_le(_nonneg|_ge_half)`.
- `GemBudgetSeparation.improvementBudget_pilot_to_zero_eq` /
  `_nonneg` / `_ge_half`: when `|Zⱼ| ≤ wⱼ/n`, pilot→0 orthogonal
  improvement budget is ≥ `(1/2) Σ wⱼ|Zⱼ|`.
- `monotoneDeletionCertificate_of_pilot_to_zero`: first EM iterate on a
  fully soft-thresholded-to-zero design yields a GEM certificate (cost 0).
- `tendsto_prob_monotoneDeletion_iid_pilot_to_zero`: in-prob under iid
  inactive Gaussians with homogeneous `κ n t` weights (`1 < κ`).
- `softThresholdMStep` / `improvementBudget_pilot_to_soft_nonneg`: general
  (active+inactive) first soft-threshold EM surplus is nonnegative.
- `monotoneDeletionCertificate_of_separation_softThreshold`: under separation
  and inactive weight floor `b ≤ w/n`, the soft-threshold M-step is a GEM
  certificate (inactive coordinates already zero).
- `tendsto_prob_monotoneDeletion_iid_softThreshold`: in-prob sandwich from
  `endogenousSeparationGoalIndexed_iid_of_betaMin_margin` under homogeneous
  `κ n t` weights (`1 < κ`); axioms propext/choice/Quot.sound only.

### Newly closed (near-gap pathwise EmWeight)
- `twoPointWeight_diff_le_gap`: diameter `|φ(t₁)−φ(t₂)| ≤ H−L`.
- `weightError_le_of_pilotError_nearGap` /
  `admissible_of_pilotError_nearGap`: shape-normalized EmWeight under
  `H ≤ A+1/t`, with inactive error `≤1/t` and active diameter `H−L`
  (beta-min threshold `(κ+1)t + max(1/(nt),(H−L)/n)`).

### Newly closed (near-gap certificate + in-prob EmWeight)
- `qLo_le_qHi_nearGap` / `mkNearGapCertificate`: constructive feasibility for
  `H=A+1/r` under `A/B≥2` and `B r ≥ 2 log 2` (odds-ratio ≤ κ=2 corner `<1`).
- `mkNearGapCertificate_emWeightHyps`: certificate implies EmWeight hyps
  `A≤φ(r)`, `A≤φ(0)`, `H≤A+1/r`.
- `referenceRecovers_of_pilotError_nearGap` /
  `emWeightConcentrationGoalInProb_nearGap_iid` /
  `emWeightConcentrationGoalInProb_mkNearGap_iid`: in-prob sandwich
  (fixed shape and per-index certificates). Axioms: propext/choice/Quot.sound.

### Newly closed (tilted-odds emptiness + near-gap inactive margin)
- `tiltedOdds_gt_sep_envelope`: every two-point certificate satisfies
  `q H/L > (A−B) r e exp((A−B)r)`; controlled odds `≤1/4` is empty once the
  envelope exceeds `1/4` (`not_tiltedOdds_le_quarter_of_*`).
- `nearGapH = A+1/r`; `twoPointWeight_diff_le_nearGapH`: inactive increment
  `≤ 1/r` on `[0,r]`.
- `nearGap_scaled_error_le_inv_t` / `nearGap_inv_t_lt_inactive_slack`:
  shape-normalized inactive error `≤1/t` beats slack `(κ−1) n t` when
  `(κ−1) n t² > 1`. Active-branch near-gap EmWeight still open.

### Newly closed (frozen-weight multi-iterate GEM)
- `improvementBudget_to_soft_nonneg`: soft-threshold M-step improves
  orthogonal weighted-abs from an arbitrary previous iterate (frozen w).
- `monotoneDeletionCertificate_of_separation_softThreshold_from`: under
  separation + inactive floor, any previous vector yields a GEM certificate
  for the soft-threshold M-step.
- `inactive_weight_floor_of_le` /
  `monotoneDeletionCertificate_of_separation_softThreshold_weightRefresh`:
  inactive-monotone weight refresh preserves GEM certificates.
- `EmWeightGemCouple.monotoneDeletionCertificate_emWeight_softThreshold_couple`:
  endogenous shape-normalized EmWeight refresh after soft-threshold zeros
  inactives; next soft-threshold is a GEM certificate. Learned `(L,H,q)`
  coupling still open.
- Re-executed `experiments/sim_monotone_threshold_em.py` →
  `results_monotone_threshold_em.json` (orthogonal deletion / Bregman identities
  max abs err ~1e-13; method comparison n=80,p=30,s=5,reps=40).

### Newly closed (controlled-odds tilted EmWeight)
- LeanWiki `twoPointWeight_diff_le_tilted`: global nonnegative tilted Lip
  `|φ(t₁)−φ(t₂)| ≤ (q H/L)(H−L)² |t₁−t₂|`.
- `EmWeightTiltedOddsGaussian.admissible_of_pilotError_tiltedOdds` /
  `referenceRecovers_of_pilotError_tiltedOdds` /
  `emWeightConcentrationGoalInProb_tiltedOdds_iid`: shape-normalized
  two-point EmWeight under `noiseScaleFitsTilted` (weaker than Popoviciu
  whenever `q H/L ≤ 1/4`). Does **not** rescue `mkCertificate` odds.
  Axioms: propext/choice/Quot.sound only.

### Newly closed (large-H certificate Lip obstruction)
- `EmWeightCertificateObstruction.mkCertificate_L_le_quarter_H` /
  `twoPointLip_mkCertificate_ge_H_sq` /
  `noiseScaleFitQuantity_mkCertificate_univ_ge` (≥ `(9/32) κ² n t²`) /
  `eventually_not_noiseScaleFitsLip_mkCertificate_univ`.
- Formal negative result: global Popoviciu cannot transfer EmWeight along
  `mkCertificate ∘ trueScalesUniversal` when `n t² → ∞`.

### Newly closed (RQ8 continuous Dirac specialization)
- LeanWiki `ContinuousMixedEM.finiteAtomicContinuousSpecialization_holds` /
  `truncatedContinuousVariationalSpecialization_holds`: finite/truncated
  atomic mixers are discharged specializations of the continuous problem.
- General-measure integrability / posterior disintegration still open.

### Newly closed (RQ8 truncated E-step / Finset ELBO interface)
- LeanWiki `MixedMeasureEM.elbo₀_mono_of_intrinsicHardSoft_mstep_finset_support`
  / `observedLogLik_ge_elbo₀_after_intrinsicHardSoft_finset_support` /
  `variational_mono_of_intrinsicHardSoft_finset_support`: truncated weights
  raise the `entropy₀` ELBO under intrinsic hard/soft M-step; updated
  likelihood dominates that ELBO (exact ℓ mono still needs the posterior).
- Axiom audit: propext / Classical.choice / Quot.sound only.

### Newly closed (EB consistency + learnHyper collapse)
- `scalesFromPilots_eq_trueUniversal_of_pilotMax_le` /
  `learnHyper_eq_univ_of_pilotMax_le`.
- `concreteLearningRule_empiricalBayesMarginal` /
  `ebConsistencyObligation_holds` / `ebConsistencyGoal_holds`.

### Newly closed (spike GEM budget witness)
- `spikeBudgetQ` / `improvementBudget_spike_of_ne`.
- `tendsto_prob_monotoneDeletion_iid_spikeBudget'`: concrete exogenous
  surplus inhabiting in-prob GEM coupling under βmin.

### Newly closed (active-pilot envelope)
- `activePilotMin` / `activePilotMin_gt_of_separation`.
- `activeTarget_lt_n_mul_activePilotMin_of_separation`.
- `tendsto_prob_activePilotMin_gt_universal_iid` under eventual `βmin>2t`.
- RQ8 continuous/general-measure exact observed EM; hyperparameter learning.
  (Finite `(λ,c)` observed mono + truncated Finset ELBO variational mono
  closed; exact continuous/general-measure ℓ mono still open.)

### Newly closed (shape-normalized two-point EmWeight)
- `EmWeightTwoPointGaussian.emWeightConcentrationGoalInProb_twoPoint_iid`:
  `λ*_j=κ n t·φ(|βⱼ|)/φ(0)`, `λ̂ⱼ=κ n t·φ(|Zⱼ|)/φ(0)` with
  `φ=twoPointWeight L H q`, under `noiseScaleFitsLip` and strengthened βmin.
- `noiseScaleFitsLip_of_lt_bound` /
  `eventually_noiseScaleFitsLip_of_tendsto_zero`: `t→0` discharges the
  Lip-fit hypothesis on typical `(n,p)` regimes.
- Axiom audit: propext / Classical.choice / Quot.sound only.

### Newly closed (data-dependent EmWeight)
- `EmWeightDataDependentGaussian.emWeightConcentrationGoalInProb_dataDep_iid`:
  `λ̂ⱼ=κ n(t+α|ωⱼ|)` with `0<α<1−1/κ` under `βmin>(κ+1+κα)t`.

### Newly closed (in-prob GEM budget coupling)
- `eligibleDeletionCost_le_p_mul_sq` / `_of_separation_budget_univ`.
- `tendsto_prob_monotoneDeletion_iid_of_betaMin_budget`: under eventual
  `βmin>2t` and pathwise budget ≥ `(n/2)·p·t²`,
  `P(monotoneDeletionCertificate)→1` on iid N(0,1/n).

### Newly closed (nonempty EmWeight + GEM budget + misspec)
- `EmWeightBetaMinGaussian.emWeightConcentrationGoalInProb_betaMin_iid`:
  under eventual `βmin>(κ+1)t` and constant `λ̂=λ*=κ n t`,
  `P(admissible ∩ reference recovers S)→1` on iid N(0,1/n) noise.
- Deterministic certificates:
  `referenceRecovers_noise_of_pilotError_betaMin`,
  `admissible_of_pilotError_betaMin`.
- `GemBudgetSeparation.monotoneDeletionCertificate_of_separation_budget`:
  `ExactSupportSeparation` + budget ≥ `(n/2)·(#Sᶜ)·b²` ⇒ full inactive
  deletion is a monotone GEM certificate.
- `EmWeightMisspecGaussian.emWeightConcentrationGoalInProb_misspec_iid`:
  constant `λ̂=κ̂ n t ≠ λ*=κ n t` (`1<κ̂<κ`) under strengthened
  `βmin>(2κ−κ̂+1)t`.
- Axiom audit: propext / Classical.choice / Quot.sound only.

### Newly closed (C9a / EndogenousSeparation packaging)
- `tendsto_prob_inactive_control_of_noise_cutoff`.
- `exactSupportSeparation_of_uniform_pilot_error` (βmin > 2t certificate).
- `endogenousSeparationGoal_of_inactive_active` (assembles the Goal).
- `tendsto_prob_exactSeparation_of_pilot_error` /
  `endogenousSeparationGoal_of_pilot_error_threshold`
  (statistical C9a under pilot-error concentration + eventual βmin margin).
- LeanWiki: `tendsto_prob_forall_abs_le_universal_threshold` / `_iid`.
- glm-oracle: `tendsto_prob_centered_pilot_error_iid` and
  `endogenousSeparationGoalIndexed_iid_of_betaMin_margin`
  (indexed C9a inhabitation on iid N(0,1/n) product).

### Newly closed (C9b Borel–Cantelli packaging)
- LeanWiki `BorelCantelliSelection`: summable failures ⇒ a.e. eventual success
  (`ae_eventually_mem_success`); concrete summability open.

### Newly closed (EmWeight in-probability packaging, P0)
- `EmWeightConcentrationGoalInProb` / `IndexedSoftThresholdExperimentGrows`
  (pathwise reference recovery replaced by high-prob joint event).
- Null iid Gaussian inhabitation:
  `emWeightConcentrationGoalInProb_null_iid`,
  `tendsto_prob_trueSupport_null_iid`.

### Newly closed (ConcreteLearningRule / ECME estimated scales)
- `DataDrivenLearning.scalesFromPilots` (universal + pilot-max floor).
- `concreteLearningRule_emECME`, `learningConsistencyObligation_holds`
  (meets estimated scales pathwise).
- `learnedWeight_meets_trueUniversal` (pathwise transfer to universal-calibrated
  true scales when `1 < κ₀ ≤ κ`).
- `EmWeightBridge.uniformWeightError_le/lt_of_uniformPilotError*`.

### Newly closed (DataDrivenScales inactive concentration)
- `pilotMaxAbs_le_iff` / match to LeanWiki `inactiveMax`.
- `inactiveTarget_ge_n_mul_pilotMax` (κ≥1 algebraic envelope).
- `tendsto_prob_pilotMaxAbs_le_universal_iid`.
- `tendsto_prob_inactiveTarget_ge_n_pilotMax_iid`.

### Newly closed (RQ8 mixed-measure witness, algebraic)
- `mixedNorm = 1 + 2 e^{-c}/lam` and positivity
  (`MixedMeasureHierarchy`).
- C10 degeneration: `g = 0` ⇒ intrinsic hard/soft = soft candidate.
- Global M-step: `isMinOn_intrinsicHardSoft`; auxiliary Q maximized by
  hard/soft (`isMaxOn_auxiliary_of_intrinsicHardSoft`).
- Rate-only finite mixer observed-likelihood mono after soft M-step
  (`MixedMeasureEM.observedLogLik_mono_of_softCandidate_mstep`).
- General finite `(λ,c)` observed-likelihood mono after intrinsic hard/soft
  (`MixedMeasureEM.observedLogLik_mono_of_intrinsicHardSoft_mstep`).

### Newly closed (EndogenousSeparation packaging)
- Bonferroni: `tendsto_prob_inter_of_tendsto_one_measurable` and
  `endogenousSeparation_of_inactive_active_events`.
- Deterministic βmin→active margin:
  `active_margin_of_betaMin_estimation`,
  `exactSupportSeparation_of_betaMin_and_inactiveMax`
  (axiom audit: propext/choice/Quot.sound).
- Conditional active-margin concentration:
  `tendsto_prob_active_margin_of_estimation`
  (pathwise βmin margin + estimation event →1).
- LeanWiki: `tendsto_prob_T_le_universal_threshold` under EV.

### Newly closed (RQ8 algebraic core)
- Orthogonal mixed L1+L0 M-step: `f(0)−f(u)=(a/2)u²−g` and
  `|Z|>w/a+√(2g/a)` characterization
  (`LeanWikiLib.Optimization.IntrinsicThreshold`,
  `GlmOracle.IntrinsicThresholdMStep`).
- Operator cases: `|Z|≤w/a+√(2g/a)` ⇒ hard/soft returns 0;
  `|Z|>w/a+√(2g/a)` ⇒ returns soft candidate
  (`intrinsicHardSoft_eq_zero_of_abs_le` / `_eq_soft_of_abs_gt`).

### Newly closed
- `InactiveGaussianLawGoal_holds` / `BoundedWeightGaussianTailGoal_holds`.
- `extremeValueInProbability_inactiveMax` + `GaussianMaxExtremeValueGoal_holds`
  (`n T²/(2 log p) →ₚ 1` on canonical iid inactive Gaussians; axiom audit
  `propext`/`Classical.choice`/`Quot.sound` only).
- `tendsto_n_mul_T_le_of_extremeValue`: under EV + `p→∞`, fixed `M` satisfies
  `P(n T ≤ M) → 0` (probabilistic bounded-weight obstruction).
- `tendsto_null_softThreshold_of_extremeValue`: null soft-threshold recovery
  under weights `≤ M` has probability → 0 under EV.
