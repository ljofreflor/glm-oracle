/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import LeanWikiLib.Optimization.GreedyCardinality
import LeanWikiLib.Optimization.MonotoneThresholding
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic

/-!
# Endogenous threshold vs statistical beta-min

Distinguish the true signal strength
`βmin,ₙ = min_{j∈Sₙ} |β⁰ⱼ|`
from the algorithmic deletion threshold `b̂ₙ,ₖ` produced by the greedy
sparsity budget at EM iteration `k`.
-/

namespace GlmOracle.EndogenousBetaMin

open LeanWikiLib.Optimization.GreedyCardinality
open LeanWikiLib.Optimization.MonotoneThresholding
open Real Finset MeasureTheory Filter Topology

/-- True beta-min on a nonempty active set `S`. -/
noncomputable def betaMin {p : ℕ} (beta0 : Fin p → ℝ)
    (S : Finset (Fin p)) (hS : S.Nonempty) : ℝ :=
  S.inf' hS fun j => |beta0 j|

/-- Endogenous magnitude threshold from a greedy feasible prefix. -/
noncomputable def endogenousThreshold (n G : ℝ) (u : List ℝ) : ℝ :=
  let sortedU := u.mergeSort (fun a b => |a| ≤ |b|)
  let costs := sortedU.map fun x => (n / 2) * x ^ 2
  let k := greedyCard G costs
  if k = 0 then 0 else |sortedU.getD (k - 1) 0|

theorem endogenous_order_agrees (n a b : ℝ) (hn : 0 ≤ n)
    (h : |a| ≤ |b|) :
    (n / 2) * a ^ 2 ≤ (n / 2) * b ^ 2 :=
  cost_mono_of_abs_mono n a b hn h

/-- Deterministic separation certificate (`b ≥ 0`). -/
def ExactSupportSeparation {p : ℕ} (u : Fin p → ℝ) (b : ℝ)
    (S : Finset (Fin p)) : Prop :=
  0 ≤ b ∧ (∀ j ∉ S, |u j| ≤ b) ∧ (∀ j ∈ S, b < |u j|)

/-- Separation ⇒ hard-threshold support equals `S`. -/
theorem hardThreshold_support_eq_of_separation
    {p : ℕ} (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (hsep : ExactSupportSeparation u b S) :
    ∀ j, hardThreshold b (u j) = 0 ↔ j ∉ S := by
  intro j
  obtain ⟨hb0, hinact, hact⟩ := hsep
  constructor
  · intro h0
    by_cases hS : j ∈ S
    · have hb : b < |u j| := hact j hS
      have hpos : 0 < |u j| := lt_of_le_of_lt hb0 hb
      have hu0 : u j ≠ 0 := abs_pos.mp hpos
      have hkeep : hardThreshold b (u j) = u j := by
        simp [hardThreshold, not_le.mpr hb]
      have : hardThreshold b (u j) ≠ 0 := by simpa [hkeep] using hu0
      exact (this h0).elim
    · exact hS
  · intro hj
    have hle : |u j| ≤ b := hinact j hj
    simp [hardThreshold, hle]

/-- Open statistical separation obligation: with positive probability tending
to 1, the endogenous threshold separates inactive and active M-step
coordinates relative to the true support `S`.

Inhabiting this requires uniform estimation error + beta-min + budget control;
it is not discharged by the deterministic certificate above. -/
def EndogenousSeparationGoal
    {Ω : Type*} [MeasurableSpace Ω] (μ : ℕ → Measure Ω)
    (p : ℕ → ℕ) (u : (n : ℕ) → Ω → Fin (p n) → ℝ)
    (bHat : (n : ℕ) → Ω → ℝ)
    (beta0 : (n : ℕ) → Fin (p n) → ℝ) : Prop :=
  (∀ n, IsProbabilityMeasure (μ n)) ∧
  Tendsto (fun n => (μ n).real
      {ω | ExactSupportSeparation (u n ω) (bHat n ω)
        {j : Fin (p n) | beta0 n j ≠ 0}})
    atTop (nhds (1 : ℝ))

end GlmOracle.EndogenousBetaMin
