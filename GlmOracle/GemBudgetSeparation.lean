/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.EndogenousBetaMin
import GlmOracle.MonotoneThresholdEM
import Mathlib.Tactic

/-!
# GEM deletion budget under exact support separation

Under `ExactSupportSeparation u b S`, every inactive coordinate satisfies
`|uⱼ| ≤ b`. The orthogonal deletion cost of zeroing all inactive nonzero
coordinates is therefore at most `(n/2) · (#Sᶜ) · b²`.

If the improvement budget meets that bound, the full inactive deletion set
is a monotone GEM certificate. This couples the statistical separation event
to algorithmic budget acceptance without using the true support in the
threshold rule (the threshold `b` is exogenous; `S` appears only in the
certificate).
-/

namespace GlmOracle.GemBudgetSeparation

open GlmOracle.EndogenousBetaMin
open GlmOracle.MonotoneThresholdEM
open LeanWikiLib.Optimization.SparsityBudget
open LeanWikiLib.Optimization.BregmanDeletion
open Finset Real

/-- Candidate inactive deletion predicate at threshold `b` relative to `S`. -/
def eligibleInactive {p : ℕ} (u : Fin p → ℝ) (b : ℝ)
    (S : Finset (Fin p)) (j : Fin p) : Prop :=
  j ∉ S ∧ u j ≠ 0 ∧ |u j| ≤ b

noncomputable instance eligibleInactive_decidable {p : ℕ}
    (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p)) :
    DecidablePred (eligibleInactive u b S) := by
  classical
  exact inferInstance

/-- Under separation, eligibility is exactly “inactive and nonzero”. -/
theorem eligibleInactive_iff_of_separation {p : ℕ}
    (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (hsep : ExactSupportSeparation u b S) (j : Fin p) :
    eligibleInactive u b S j ↔ j ∉ S ∧ u j ≠ 0 := by
  obtain ⟨hb0, hinact, _⟩ := hsep
  constructor
  · intro h; exact ⟨h.1, h.2.1⟩
  · intro h
    exact ⟨h.1, h.2, hinact j h.1⟩

/-- Orthogonal deletion cost of the eligible inactive set. -/
noncomputable def eligibleDeletionCost {p : ℕ}
    (n : ℝ) (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p)) : ℝ :=
  orthogonalDeletionCost n u (eligibleInactive u b S)

/-- Cost bound: each eligible coordinate contributes at most `b²`. -/
theorem eligibleDeletionCost_le_card_mul_sq
    {p : ℕ} (n : ℝ) (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (hn : 0 ≤ n) (hb0 : 0 ≤ b)
    (hsep : ExactSupportSeparation u b S) :
    eligibleDeletionCost n u b S ≤
      (n / 2) * ((univ.filter (fun j => j ∉ S)).card : ℝ) * b ^ 2 := by
  classical
  dsimp [eligibleDeletionCost, orthogonalDeletionCost]
  have hb2 : 0 ≤ b ^ 2 := sq_nonneg b
  have hterm : ∀ j,
      (if eligibleInactive u b S j then (u j) ^ 2 else 0) ≤
        (if j ∉ S then b ^ 2 else 0) := by
    intro j
    by_cases hS : j ∈ S
    · have : ¬ eligibleInactive u b S j := fun h => h.1 hS
      simp [this, hS]
    · have hle : |u j| ≤ b := hsep.2.1 j hS
      by_cases hu0 : u j = 0
      · have : ¬ eligibleInactive u b S j := by
          intro h; exact h.2.1 hu0
        simpa [this, hS] using hb2
      · have helig : eligibleInactive u b S j := ⟨hS, hu0, hle⟩
        have hsq : (u j) ^ 2 ≤ b ^ 2 := by
          have : (u j) ^ 2 = |u j| ^ 2 := (sq_abs (u j)).symm
          rw [this]
          exact pow_le_pow_left₀ (abs_nonneg _) hle 2
        simpa [helig, hS] using hsq
  have hsum :
      ∑ j, (if eligibleInactive u b S j then (u j) ^ 2 else 0) ≤
        ∑ j, (if j ∉ S then b ^ 2 else 0) :=
    sum_le_sum fun j _ => hterm j
  have hrew :
      ∑ j, (if j ∉ S then b ^ 2 else 0) =
        ((univ.filter (fun j => j ∉ S)).card : ℝ) * b ^ 2 := by
    rw [← sum_filter]
    simp [sum_const, nsmul_eq_mul, mul_comm]
  have hnn : 0 ≤ n / 2 := div_nonneg hn (by norm_num)
  calc
    (n / 2) * ∑ j, (if eligibleInactive u b S j then (u j) ^ 2 else 0)
        ≤ (n / 2) * ∑ j, (if j ∉ S then b ^ 2 else 0) :=
      mul_le_mul_of_nonneg_left hsum hnn
    _ = (n / 2) * (((univ.filter (fun j => j ∉ S)).card : ℝ) * b ^ 2) := by
        rw [hrew]
    _ = (n / 2) * ((univ.filter (fun j => j ∉ S)).card : ℝ) * b ^ 2 := by
        ring

/-- Monotone GEM certificate when the improvement budget dominates the
eligible-inactive cost upper bound. -/
theorem monotoneDeletionCertificate_of_separation_budget
    {p : ℕ} (n : ℝ) (u βold : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (q : (Fin p → ℝ) → ℝ)
    (hn : 0 ≤ n) (hsep : ExactSupportSeparation u b S)
    (hbudget :
      (n / 2) * ((univ.filter (fun j => j ∉ S)).card : ℝ) * b ^ 2 ≤
        improvementBudget q βold u) :
    monotoneDeletionCertificate n u βold (eligibleInactive u b S) q := by
  dsimp [monotoneDeletionCertificate]
  have hb0 : 0 ≤ b := hsep.1
  have hcost := eligibleDeletionCost_le_card_mul_sq n u b S hn hb0 hsep
  exact le_trans (by simpa [eligibleDeletionCost] using hcost) hbudget

/-- Special case: if `βold = u` then the improvement budget is zero, so the
certificate requires vanishing eligible cost (e.g. no inactive nonzeros). -/
theorem eligibleDeletionCost_eq_zero_of_no_inactive_nonzero
    {p : ℕ} (n : ℝ) (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (h : ∀ j, ¬ eligibleInactive u b S j) :
    eligibleDeletionCost n u b S = 0 := by
  dsimp [eligibleDeletionCost, orthogonalDeletionCost]
  simp [h]

end GlmOracle.GemBudgetSeparation
