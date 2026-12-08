# glm-oracle research frontier

Updated research questions and next proof obligations (2026-12-08). Existing formalization statuses are retained from the endogenous regularization / EM freezing iteration; this documentation update does not add Lean proofs.

## Inverse prior design (primary track)

| Result | Status | Location |
| --- | --- | --- |
| `w ≥ A ↔ m₂ − A m₁ ≥ 0` | **proved** | `Weight.weight_ge_iff_moment` |
| Two-point odds thresholds | **proved** | `twoPoint_odds_lower/upper` |
| Two-point weight antitone | **proved** | `twoPointWeight_anti` |
| Admissible class nonempty | **proved** | `PriorFeasibility.admissible_nonempty` |
| Moment-set convexity | **proved** | `GeneralizedMomentSets.twoScaleMomentFeasible_convex` |
| `Aₙ→∞ ⇒ Hₙ→∞` (two-point) | **proved** | `PriorAsymptotics.tendsto_highRate_of_tendsto_inactiveTarget` |
| Finite mixer `w ≤ max rate` | **proved** | `FiniteMixer.finiteWeight_le_max` |
| Two-point `w' = −Var` | **proved** | `FiniteMixer.hasDerivAt_twoPointWeight` |
| EM `[T/2,T]` invariant (conditional) | **proved** | `EmInvariant.invariant_half_interval` |
| Winkler extreme support bound | open | PDF pending; Carathéodory package ≤3 |
| Data-driven `T` hitting `𝒜ₙ` w.p.→1 | open | Replace placeholder `EBConsistencyGoal` with an explicit statistical learning proposition |

## Endogenous regularization / stability (new track)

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
| Prior sensitivity `w` Lipschitz via `Var≤(H-L)²/4` | **proved** | `PriorSensitivity.twoPointWeight_lipschitz` (two-point); `FiniteWeightDeriv.finiteWeight_lipschitz` (finite) |
| Thm VII: o_p weight error ⇒ support in prob | **proved** | `OracleTransferOp.tendsto_prob_supportEq_of_tendsto_prob_uniformError` |
| EM coord. map Lipschitz / contraction | **proved** (fixed Z) | `EmContractivity.emCoordTwoPoint_lipschitz` / `tendsto_emCoord_iterate` (Banach) |
| ECM-style coupled `(β,t)` contraction | **proved** | `EmCouple.emCoupleTwoPoint_lipschitz` (const `(H−L)²/(2n)`); learned `(L,H,q)` coupling still open |
| Fixed-Z EM iterates → support ID | **proved** | `EmIterateSupport.eventually_support_eq_of_emCoord_contraction` |
| Sufficient prior-gap stability certificate `|H−L|<2√(Δ/ε)` | **proved** | `PriorSensitivity.rate_gap_lt_of_stability_budget` |
| Finite-mixer Popoviciu / Var identity | **proved** | `popoviciu_var_le_quarter_gap`; `finiteSizeBiasedVar_eq_prob_form` / `_nonneg` / `_le_quarter_gap'` |
| Concrete scales → two-point certificate | **proved** | `ConcreteLearning.mkCertificate` / `learnedWeight_meets_*` |
| EM weight concentration in region | open | Replace `EmWeightConcentrationGoal` with a model-linked statement; abstract transfer proved |
| Bridge: β-convergence ⇒ weight hypothesis | **proved** | `EmWeightBridge.emWeightConcentrationHypothesis_of_coef_tendsto` |
| Data-driven scales / consistency | open | Replace vacuous `ConcreteLearningRule` and `rule_supplied : False` with actual rule and measurable success event |

**Distinction enforced:** algorithmic EM convergence ≠ statistical weight concentration ≠ independence of weights and scores. Equality with an arbitrary reference support is not true-support recovery. The finite rate-gap Lipschitz bound is a sufficient global certificate, not a necessary restriction on priors. A diverging upper support endpoint does not prove escape of a positive amount of probability mass.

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

## Monotone endogenous sparsification (new research track)

All entries below are analytical targets or open proof obligations, not newly compiled theorems.

| Target | Status |
| --- | --- |
| Common-E-step GEM acceptance of hard deletion without changing the objective | pending |
| Exact orthogonal deletion cost and budget | pending |
| Multivariate Bregman deletion-cost identity from weighted KKT | pending |
| Maximum-cardinality cheapest-first deletion for equal-norm orthogonal designs | pending |
| Monotonicity-only versus sufficient improvement; nonstationary stagnation | pending |
| Summability and asymptotically exact approximate M-steps | pending |
| Original-objective stationary-point obstruction for bounded weights | pending |
| Local tilted-variance contraction and learned-hyperparameter coupling | pending |
| Statistical beta-min separation, reactivation, and finite-sample comparison | pending |

The accepted deletion cutoff is algorithmic and must not use the true support or beta-min. All coordinates remain eligible for subsequent M-steps. A monotone thresholded trajectory does not by itself establish stationary convergence or oracle properties.

## Noise-calibrated iterative selection (RQ7 / C9)

New literature acquisition queue in `REFERENCES.md`: Donoho–Johnstone and Donoho (Gaussian noise thresholds), Bickel–Ritov–Tsybakov (RE), Butucea et al. (exact recovery boundaries), She (TISP/GLM), Blumensath–Davies (IHT), van de Geer–Bühlmann–Zhou (thresholded LASSO), Ndaoud–Tsybakov (adaptive exact recovery), Qian–Field (strong consistency/LIL).

| Target | Status |
| --- | --- |
| Gaussian union bound and sharper universal-threshold tail bound | pending |
| Simultaneous noise / endogenous active bias / beta-min separation | pending |
| Statistically eligible deletion sets + actual GEM budget | pending |
| Measurable stopping/output rule and probability of reaching correct support | open |
| Summable total failure events + first Borel–Cantelli | pending |
| Almost-sure selection under explicit common sampling law | open |
| Restricted-design and GLM noise/error bounds, local stability | open |

No new statistical theorem is claimed by this update. Verify the source hypotheses, noise scaling, risk versus exact selection, and dependence on true sparsity.

## Intrinsic hierarchical thresholding (RQ8 / C10; priority)

The desired hard/soft selection operator should be induced by a proper hierarchy and its EM/ECM augmentation, not added after the M-step. The monotone-deletion GEM remains a benchmark.

| Target | Status |
| --- | --- |
| Ordinary conditional Laplace-rate augmentation yields weighted-L1 only | analytical, formalize exact scope |
| Normalized mixed-measure latent (rate, activation cost) witness and genuine EM inequality | analytical, pending Lean |
| Exact orthogonal intrinsic hard/soft M-step, ties and reactivation | analytical, pending Lean |
| Mixed-reference MAP semantics and comparison with integrated model probabilities | open |
| Continuous marginal scalar threshold, positive gap and ECME monotonicity | analytical threshold formula; characterization open |
| Data-driven learning of intrinsic threshold and shrinkage rates, finite optima | open |
| Donoho/beta-min calibration, support consistency and active oracle normality | open |
| Audit overlap with EMVS / Spike-and-Slab LASSO / GLM EM coordinate descent | pending |

## Next proof obligations

0. Prioritize RQ8: derive and characterize intrinsic threshold-producing hierarchical representations; verify the mixed-measure witness and continuous alternative, then study actual hyperparameter learning. Do not treat the earlier post-M-step sparsification as the final algorithm.
1. Correct statistical learning interfaces, random-pilot/growing-dimension semantics, and scope of theorem claims; eliminate vacuous markers.
2. Prove the orthogonal deletion-cost identity, then the multivariate Bregman identity and GEM monotonicity under a common E-step.
3. Prove the maximum-cardinality deletion rule in orthogonal design, sufficient improvement, summability and approximate fixed-point transfer. Analyze monotonicity-only stagnation and inherited impossibility.
4. Establish local contraction using tilted variance and strict inactive KKT margins; study the full hierarchical map with learned hyperparameters separately.
5. Complete Gaussian tail and maximum results, Donoho-calibrated beta-min separation and the one-step mixture impossibility proof. Combine the statistical eligibility condition with the GEM deletion budget; pursue summable failure bounds and Borel–Cantelli on a common probability space.
6. Extend oracle transfer to measurable random pilots, random weights and varying dimension, using true-support witnesses and restricted asymptotic normality.
7. Resolve general-measure Laplace derivatives, tilted variance and proper probability representation; acquire Winkler if needed for extreme-point bounds.
8. Construct and analyze an actual data-driven prior learning rule that attains the admissible region, rather than merely supplying a certificate for given scales.
9. Compare ordinary and thresholded EM empirically on matched datasets with objective/KKT diagnostics. Report only executed experiments.

See `QUESTION.md` (RQ1–RQ8) and `CONJECTURES.md` (C1–C10) for the scientific specification. The primary unresolved problem remains a proper prior–learning pair yielding full oracle properties.
