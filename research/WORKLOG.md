# glm-oracle worklog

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
  `gaussianReal_abs_ge_le_two_exp` (axioms: propext/choice/Quot.sound).
- `BoundedWeightImpossibility.InactiveGaussianLawGoal` packaging;
  `selection_prob_le_of_productBound`.
- `PriorFeasibility.certificate_induces_normalized_prior` /
  `admissible_nonempty_normalized`.
- Numerical: orthogonal / Bregman identities to ~1e-13; expanded method
  comparison (incl. adaptive LASSO + oracle benchmark) written to
  `experiments/results_monotone_threshold_em.json`. Homogeneous-weight GEM
  over-deletes; post-convergence threshold / adaptive LASSO fare better in
  this design — confirms sparsification need not improve oracle recovery.

### Still open
- `GaussianMaxExtremeValueGoal` (`→ₚ 1`).
- `InactiveGaussianLawGoal` inhabited from `HasLaw` + independence.
- `EndogenousSeparationGoal` (statistical).
- `ConcreteLearningRule` / `EmWeightConcentrationGoal` inhabited.
- Inverse-prior data-driven learning; general-measure `w'=−Var`.
