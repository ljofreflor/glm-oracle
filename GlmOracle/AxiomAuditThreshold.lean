/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.EndogenousBetaMin
import GlmOracle.BoundedWeightImpossibility
import GlmOracle.MonotoneThresholdEM

/-!
Axiom audit for thresholding / impossibility cores from this iteration.
-/

#print axioms GlmOracle.EndogenousBetaMin.hardThreshold_support_eq_of_separation
#print axioms GlmOracle.EndogenousBetaMin.active_margin_of_betaMin_estimation
#print axioms GlmOracle.EndogenousBetaMin.exactSupportSeparation_of_betaMin_and_inactiveMax
#print axioms GlmOracle.EndogenousBetaMin.tendsto_prob_inter_of_tendsto_one_measurable
#print axioms GlmOracle.EndogenousBetaMin.endogenousSeparation_of_inactive_active_events
#print axioms GlmOracle.EndogenousBetaMin.tendsto_prob_active_margin_of_estimation
#print axioms GlmOracle.BoundedWeightImpossibility.exact_support_requires_inactive_pilots_le
#print axioms GlmOracle.BoundedWeightImpossibility.selection_prob_le_of_productBound
#print axioms GlmOracle.BoundedWeightImpossibility.thresholded_limit_inherits_inactive_bound
