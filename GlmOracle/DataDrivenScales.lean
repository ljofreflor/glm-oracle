/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.OracleLearning
import GlmOracle.ConcreteLearning
import Mathlib.Tactic

/-!
# Data-driven oracle-scale estimators (interface)

Construct measurable maps from observed pilots to candidate oracle scales.
These observe data, so they are eligible for `ConcreteLearningRule` (unlike
`constructiveFeasibilityMap`). Concentration of the estimated scales onto a
stricter envelope of the true targets remains open; combined with
`learnedWeight_meets_true_of_stricter_scales` that would discharge learning.
-/

namespace GlmOracle.DataDrivenScales

open GlmOracle.OracleLearning
open GlmOracle.ConcreteLearning
open Real Finset

/-- Inactive-max pilot magnitude on `Fin p`. -/
noncomputable def pilotMaxAbs {p : ℕ} [NeZero p] (pilot : Fin p → ℝ) : ℝ :=
  (univ : Finset (Fin p)).sup' univ_nonempty fun j => |pilot j|

/-- Universal-threshold scale from `(n,p,δ)` (deterministic calibration). -/
noncomputable def universalNoiseScale (n p : ℕ) (δ : ℝ) : ℝ :=
  Real.sqrt
    ((2 * (1 + δ) * Real.log ((max p 2 : ℕ) : ℝ)) / (n : ℝ))

/-- Candidate inactive weight target from noise scale and sample size:
`A = κ · n · tₙ` with `κ ≥ 1` (grows like `√(n log p)`). -/
noncomputable def inactiveTargetFromUniversal
    (n p : ℕ) (δ κ : ℝ) : ℝ :=
  κ * (n : ℝ) * universalNoiseScale n p δ

/-- Procedure tag: data-using ECME / threshold calibration (not constructive). -/
def procedure : LearningProcedure := LearningProcedure.emECME

theorem procedure_ne_constructive :
    procedure ≠ LearningProcedure.constructiveFeasibilityMap := by
  intro h
  cases h

/-- Pilot-max is nonnegative. -/
theorem pilotMaxAbs_nonneg {p : ℕ} [NeZero p] (pilot : Fin p → ℝ) :
    0 ≤ pilotMaxAbs pilot := by
  obtain ⟨j, hj⟩ := univ_nonempty (α := Fin p)
  have : |pilot j| ≤ pilotMaxAbs pilot := by
    simp only [pilotMaxAbs]
    exact le_sup' (fun i => |pilot i|) hj
  exact le_trans (abs_nonneg _) this

/-- Universal noise scale is nonnegative. -/
theorem universalNoiseScale_nonneg (n p : ℕ) (δ : ℝ) :
    0 ≤ universalNoiseScale n p δ :=
  Real.sqrt_nonneg _

end GlmOracle.DataDrivenScales
