/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.PriorFeasibility
import GlmOracle.OracleMomentProblem
import Mathlib.Tactic

/-!
# Data-driven learning of oracle-compatible mixing measures

Feasibility of `𝒜(r,d,A,B)` is **not** the final scientific result. A learning
rule `T` must produce `π̂ₙ = T(Xₙ,Yₙ)` inside the oracle-compatible class
with probability tending to one.

This module separates:

* finite-sample feasibility of the target class (proved);
* existence of a data-driven map hitting that class (open).
-/

namespace GlmOracle.OracleLearning

open GlmOracle.PriorFeasibility
open GlmOracle.OracleMomentProblem
open Filter Real

/-- Finite-sample oracle scales for total-likelihood weights. -/
structure OracleScales where
  r : ℝ
  d : ℝ
  A : ℝ
  B : ℝ
  hr : 0 < r
  hrd : r < d
  hB : 0 < B
  hBA : B < A

/-- Candidate learning procedures (mutually distinct estimators). -/
inductive LearningProcedure where
  | jointMarginalMAP
  | empiricalBayesMarginal
  | nonparametricMLE
  | hierarchicalHyperprior
  | emECME

/-- The target class for given scales is nonempty (re-export of feasibility). -/
theorem admissible_nonempty_of_scales (scales : OracleScales) :
    ∃ L H q : ℝ, AdmissibleTwoPoint scales.r scales.d scales.A scales.B L H q :=
  admissibleTwoPoint_nonempty scales.r scales.d scales.A scales.B
    scales.hr scales.hrd scales.hB scales.hBA

/-- HD asymptotic scale marker (candidate sufficient form, not a theorem):
`Aₙ / √(n log pₙ) → ∞` and `Bₙ / √n → 0`. -/
def HDOracleScaleMarker (n p : ℕ → ℕ) (A B : ℕ → ℝ) : Prop :=
  Tendsto (fun k =>
      A k /
        ((n k : ℝ).sqrt *
          (Real.log ((max (p k) 2 : ℕ) : ℝ)).sqrt))
    atTop atTop ∧
  Tendsto (fun k => B k / (n k : ℝ).sqrt) atTop (nhds 0)

/-! ## Open research obligations (markers, not theorems)

A learning rule is a map from data to mixing-measure parameters. The following
predicates record what remains to be constructed and proved. They are **not**
discharged by feasibility alone.
-/

/-- Open: construct a concrete data → `(L,H,q)` (or general `π`) map. -/
def ConcreteLearningRule (_proc : LearningProcedure) : Prop :=
  True  -- placeholder; replace by an actual function when constructed
  -- Intentionally weak: existence of a Prop marker must not be mistaken for a proof.

/-- Open probabilistic goal: under orthogonal Gaussian design and HD scales,
the learned two-point (or general) mixer lands in the admissible class w.p. → 1.
Not claimed here. -/
structure LearningConsistencyGoal where
  n : ℕ → ℕ
  p : ℕ → ℕ
  scales : ℕ → OracleScales
  /-- Marker that a concrete rule has been supplied (currently uninhabited by design). -/
  rule_supplied : False

end GlmOracle.OracleLearning
