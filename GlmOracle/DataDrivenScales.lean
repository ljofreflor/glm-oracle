/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.OracleLearning
import GlmOracle.ConcreteLearning
import LeanWikiLib.Probability.GaussianMax
import Mathlib.Tactic

/-!
# Data-driven oracle-scale estimators (interface)

Construct measurable maps from observed pilots to candidate oracle scales.
These observe data, so they are eligible for `ConcreteLearningRule` (unlike
`constructiveFeasibilityMap`). Concentration of the estimated scales onto a
stricter envelope of the true targets remains partially open; the inactive
pilot-max vs universal-threshold half is tied to LeanWiki GaussianMax EV.

Combined with `learnedWeight_meets_true_of_stricter_scales`, consistent
stricter scale estimation would discharge learning.
-/

namespace GlmOracle.DataDrivenScales

open GlmOracle.OracleLearning
open GlmOracle.ConcreteLearning
open LeanWikiLib.Probability.GaussianMax
open MeasureTheory Filter Topology Real Finset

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

/-- `pilotMaxAbs` matches LeanWiki `inactiveMax` on the identity product. -/
theorem pilotMaxAbs_eq_inactiveMax {p : ℕ} [NeZero p] (pilot : Fin p → ℝ) :
    pilotMaxAbs pilot = inactiveMax (fun j (ω : Fin p → ℝ) => ω j) pilot := by
  simp [pilotMaxAbs, inactiveMax]

/-- Coordinatewise absolute bound iff pilot-max is below the threshold. -/
theorem pilotMaxAbs_le_iff {p : ℕ} [NeZero p] (pilot : Fin p → ℝ) (t : ℝ) :
    pilotMaxAbs pilot ≤ t ↔ ∀ j, |pilot j| ≤ t := by
  constructor
  · intro h j
    have : |pilot j| ≤ pilotMaxAbs pilot := by
      simp only [pilotMaxAbs]
      exact le_sup' (fun i => |pilot i|) (mem_univ j)
    exact le_trans this h
  · intro h
    obtain ⟨j0, hj0⟩ := univ_nonempty (α := Fin p)
    have hle : ∀ j ∈ univ, |pilot j| ≤ t := fun j _ => h j
    simpa [pilotMaxAbs] using (sup'_le univ_nonempty (fun j => |pilot j|) hle)

/-- Under κ ≥ 1, the universal inactive target dominates `n · pilotMax`
whenever the pilot-max sits below the universal noise scale. -/
theorem inactiveTarget_ge_n_mul_pilotMax
    (n p : ℕ) (δ κ : ℝ) (hκ : 1 ≤ κ) [NeZero p]
    (pilot : Fin p → ℝ)
    (hle : pilotMaxAbs pilot ≤ universalNoiseScale n p δ) :
    (n : ℝ) * pilotMaxAbs pilot ≤ inactiveTargetFromUniversal n p δ κ := by
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hpil : 0 ≤ pilotMaxAbs pilot := pilotMaxAbs_nonneg pilot
  have ht : 0 ≤ universalNoiseScale n p δ := universalNoiseScale_nonneg n p δ
  have h1 : (n : ℝ) * pilotMaxAbs pilot ≤ (n : ℝ) * universalNoiseScale n p δ :=
    mul_le_mul_of_nonneg_left hle hn0
  have h2 : (n : ℝ) * universalNoiseScale n p δ ≤
      κ * (n : ℝ) * universalNoiseScale n p δ := by
    have : (1 : ℝ) * ((n : ℝ) * universalNoiseScale n p δ) ≤
        κ * ((n : ℝ) * universalNoiseScale n p δ) :=
      mul_le_mul_of_nonneg_right hκ (mul_nonneg hn0 ht)
    simpa [one_mul, mul_assoc] using this
  calc
    (n : ℝ) * pilotMaxAbs pilot ≤ (n : ℝ) * universalNoiseScale n p δ := h1
    _ ≤ κ * (n : ℝ) * universalNoiseScale n p δ := h2
    _ = inactiveTargetFromUniversal n p δ κ := rfl

/-- Iid N(0,1/n) product: `P(pilotMaxAbs ≤ universalNoiseScale) → 1`. -/
theorem tendsto_prob_pilotMaxAbs_le_universal_iid
    (n p : ℕ → ℕ) (δ : ℝ) (hδ : 0 < δ)
    (hn : ∀ k, 0 < n k) (hp2 : ∀ k, 2 ≤ p k)
    [∀ k, NeZero (p k)]
    (hp_top : Tendsto (fun k => (p k : ℝ)) atTop atTop) :
    Tendsto (fun k =>
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
        {ω : Fin (p k) → ℝ |
          pilotMaxAbs ω ≤ universalNoiseScale (n k) (p k) δ})
      atTop (nhds 1) := by
  have hcoord :=
    tendsto_prob_forall_abs_le_universal_iid n p δ hδ hn hp2 hp_top
  refine (tendsto_congr fun k => ?_).mpr hcoord
  set t : ℝ := universalNoiseScale (n k) (p k) δ
  have hset :
      {ω : Fin (p k) → ℝ | pilotMaxAbs ω ≤ t} =
        {ω | ∀ j, |ω j| ≤ t} := by
    ext ω
    simp only [Set.mem_setOf_eq]
    exact pilotMaxAbs_le_iff ω t
  simp only [universalNoiseScale, t] at hset ⊢
  exact congrArg _ hset

/-- Consequently, with κ ≥ 1 the data-driven inactive target eventually
dominates `n · pilotMaxAbs` with probability → 1 (iid Gaussian pilots). -/
theorem tendsto_prob_inactiveTarget_ge_n_pilotMax_iid
    (n p : ℕ → ℕ) (δ κ : ℝ) (hδ : 0 < δ) (hκ : 1 ≤ κ)
    (hn : ∀ k, 0 < n k) (hp2 : ∀ k, 2 ≤ p k)
    [∀ k, NeZero (p k)]
    (hp_top : Tendsto (fun k => (p k : ℝ)) atTop atTop) :
    Tendsto (fun k =>
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
        {ω : Fin (p k) → ℝ |
          (n k : ℝ) * pilotMaxAbs ω ≤
            inactiveTargetFromUniversal (n k) (p k) δ κ})
      atTop (nhds 1) := by
  have hmax :=
    tendsto_prob_pilotMaxAbs_le_universal_iid n p δ hδ hn hp2 hp_top
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hmax tendsto_const_nhds ?_ ?_
  · intro k
    have : IsProbabilityMeasure (iidInactiveGaussianMeasure (n k) (p k) (hn k)) :=
      iidInactiveGaussianMeasure_isProbability (n k) (p k) (hn k)
    refine measureReal_mono ?_
    intro ω hω
    exact inactiveTarget_ge_n_mul_pilotMax (n k) (p k) δ κ hκ ω hω
  · intro k
    have : IsProbabilityMeasure (iidInactiveGaussianMeasure (n k) (p k) (hn k)) :=
      iidInactiveGaussianMeasure_isProbability (n k) (p k) (hn k)
    exact measureReal_le_one

end GlmOracle.DataDrivenScales
