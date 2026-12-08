/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.OracleTransfer
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic

/-!
# Probabilistic uniform oracle transfer (Theorem VII, measure form)

The deterministic admissible region already transfers support without requiring
`λ̂ → λ*`. This module packages the **statistical** companion:

if `P(λ̂ ∈ AdmissibleWeightRegion) → 1`, then
`P(support(λ̂) = support(λ*)) → 1`.

No independence between weights and scores is used. Constructing EM/EB weights
with high-probability region membership remains open
(`EmWeightConcentrationGoal`).
-/

namespace GlmOracle.OracleTransferMeasure

open GlmOracle.OracleTransfer
open LeanWikiLib.Optimization.WeightedLassoStability
open MeasureTheory Filter Topology

variable {Ω : Type*} [MeasurableSpace Ω]

/-- Event: endogenous weights lie in the admissible margin ball. -/
def admissibleEvent {p : ℕ} (n : ℝ) (lamStar Z : Fin p → ℝ)
    (lamHat : Ω → Fin p → ℝ) : Set Ω :=
  {ω | lamHat ω ∈ AdmissibleWeightRegion n lamStar Z}

/-- Event: soft-threshold supports agree with the reference. -/
def supportEqEvent {p : ℕ} (n : ℝ) (lamStar Z : Fin p → ℝ)
    (lamHat : Ω → Fin p → ℝ) : Set Ω :=
  {ω | ∀ j, orthogonalMap n (lamHat ω j) (Z j) = 0 ↔
      orthogonalMap n (lamStar j) (Z j) = 0}

/-- Pathwise inclusion: region membership ⇒ support equality. -/
theorem subset_supportEq_of_admissible
    {p : ℕ} (n : ℝ) (lamStar Z : Fin p → ℝ) (lamHat : Ω → Fin p → ℝ)
    (hn : 0 < n)
    (hStar : ∀ j, 0 ≤ lamStar j)
    (hHat : ∀ ω j, 0 ≤ lamHat ω j) :
    admissibleEvent n lamStar Z lamHat ⊆
      supportEqEvent n lamStar Z lamHat := by
  intro ω hω
  exact support_eq_of_mem_admissible n lamStar (lamHat ω) Z hn hStar
    (fun j => hHat ω j) hω

/-- Measure monotonicity: region probability lower-bounds support-equality
probability. Uniform transfer **without** deterministic `λ̂ → λ*`. -/
theorem measure_supportEq_ge_admissible
    {p : ℕ} (μ : Measure Ω) (n : ℝ) (lamStar Z : Fin p → ℝ)
    (lamHat : Ω → Fin p → ℝ)
    (hn : 0 < n)
    (hStar : ∀ j, 0 ≤ lamStar j)
    (hHat : ∀ ω j, 0 ≤ lamHat ω j) :
    μ (admissibleEvent n lamStar Z lamHat) ≤
      μ (supportEqEvent n lamStar Z lamHat) :=
  measure_mono (subset_supportEq_of_admissible n lamStar Z lamHat hn hStar hHat)

/-- If admissible-region probability tends to 1, so does support-equality
probability. -/
theorem tendsto_prob_supportEq_of_tendsto_prob_admissible
    {p : ℕ} (μ : ℕ → Measure Ω)
    [∀ k, IsProbabilityMeasure (μ k)]
    (n : ℕ → ℝ) (lamStar : ℕ → Fin p → ℝ) (Z : ℕ → Fin p → ℝ)
    (lamHat : ℕ → Ω → Fin p → ℝ)
    (hn : ∀ k, 0 < n k)
    (hStar : ∀ k j, 0 ≤ lamStar k j)
    (hHat : ∀ k ω j, 0 ≤ lamHat k ω j)
    (hadm :
      Tendsto (fun k => (μ k).real
          (admissibleEvent (n k) (lamStar k) (Z k) (lamHat k)))
        atTop (𝓝 1)) :
    Tendsto (fun k => (μ k).real
        (supportEqEvent (n k) (lamStar k) (Z k) (lamHat k)))
      atTop (𝓝 1) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hadm tendsto_const_nhds ?_ ?_
  · intro k
    have hmono :=
      measure_supportEq_ge_admissible (μ k) (n k) (lamStar k) (Z k)
        (lamHat k) (hn k) (hStar k) (hHat k)
    exact ENNReal.toReal_mono (measure_ne_top _ _) hmono
  · intro k
    exact measureReal_le_one

/-- Open statistical obligation (precise form):
∃ probability spaces and references with positive margins such that
`P(λ̂_n ∈ AdmissibleWeightRegion) → 1`.
The transfer theorem above then yields support oracle transfer in probability.
This Prop is intentionally not proved here. -/
def EmWeightConcentrationGoal (p : ℕ) : Prop :=
  ∃ (Ω : Type) (_ : MeasurableSpace Ω) (μ : ℕ → Measure Ω)
    (_ : ∀ k, IsProbabilityMeasure (μ k))
    (n : ℕ → ℝ) (lamStar : ℕ → Fin p → ℝ) (Z : ℕ → Fin p → ℝ)
    (lamHat : ℕ → Ω → Fin p → ℝ),
      (∀ k, 0 < n k) ∧
      (∀ k j, 0 ≤ lamStar k j) ∧
      (∀ k ω j, 0 ≤ lamHat k ω j) ∧
      (∀ k j, 0 < selectionMargin (n k) (lamStar k j) (Z k j)) ∧
      Tendsto (fun k => (μ k).real
          (admissibleEvent (n k) (lamStar k) (Z k) (lamHat k)))
        atTop (𝓝 1)

end GlmOracle.OracleTransferMeasure
