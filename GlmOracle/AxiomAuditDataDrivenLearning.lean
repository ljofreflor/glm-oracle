/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.DataDrivenLearning
import GlmOracle.EmWeightBridge

/-!
Axiom audit for data-driven ECME learning and Lipschitz weight-error transfer.
-/

#print axioms GlmOracle.DataDrivenLearning.concreteLearningRule_emECME
#print axioms GlmOracle.DataDrivenLearning.learningConsistencyObligation_holds
#print axioms GlmOracle.DataDrivenLearning.emECME_meets_estimated_scales
#print axioms GlmOracle.DataDrivenLearning.scalesFromPilots_stricter_than_trueUniversal
#print axioms GlmOracle.DataDrivenLearning.learnedWeight_meets_trueUniversal
#print axioms GlmOracle.EmWeightBridge.uniformWeightError_le_of_uniformPilotError
#print axioms GlmOracle.EmWeightBridge.uniformWeightError_lt_of_uniformPilotError_div
