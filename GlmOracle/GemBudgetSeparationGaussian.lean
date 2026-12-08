/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.GemBudgetSeparation
import GlmOracle.EndogenousSeparationGaussian
import Mathlib.Tactic

/-!
# In-probability GEM budget–separation coupling (iid Gaussians)

Under eventual `βmin > 2 tₖ`, exact support separation holds with probability
→ 1. The deterministic GEM coupling then yields a monotone deletion
certificate on that event whenever the improvement budget dominates the
worst-case inactive cost `(n/2)·p·t²` (using `#Sᶜ ≤ p`).

Thus, with a pathwise budget lower bound of that form,
`P(monotoneDeletionCertificate) → 1`.
-/

namespace GlmOracle.GemBudgetSeparationGaussian

open GlmOracle.GemBudgetSeparation
open GlmOracle.EndogenousBetaMin
open GlmOracle.EndogenousSeparationGaussian
open LeanWikiLib.Optimization.SparsityBudget
open LeanWikiLib.Probability.GaussianMax
open MeasureTheory Filter Topology Real Finset

/-- Inactive-complement cardinality is at most `p`. -/
theorem card_inactive_le_p {p : ℕ} (S : Finset (Fin p)) :
    ((univ.filter (fun j : Fin p => j ∉ S)).card : ℝ) ≤ (p : ℝ) := by
  have hcard :
      (univ.filter (fun j : Fin p => j ∉ S)).card ≤ Fintype.card (Fin p) :=
    card_le_univ _
  have hcard' : (univ.filter (fun j : Fin p => j ∉ S)).card ≤ p := by
    simpa [Fintype.card_fin] using hcard
  exact Nat.cast_le.mpr hcard'

/-- Worst-case cost bound using `#Sᶜ ≤ p`. -/
theorem eligibleDeletionCost_le_p_mul_sq
    {p : ℕ} (n : ℝ) (u : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (hn : 0 ≤ n) (hb0 : 0 ≤ b)
    (hsep : ExactSupportSeparation u b S) :
    eligibleDeletionCost n u b S ≤ (n / 2) * (p : ℝ) * b ^ 2 := by
  have h1 := eligibleDeletionCost_le_card_mul_sq n u b S hn hb0 hsep
  have h2 := card_inactive_le_p S
  have hnn : 0 ≤ n / 2 := div_nonneg hn (by norm_num)
  have hb2 : 0 ≤ b ^ 2 := sq_nonneg b
  calc
    eligibleDeletionCost n u b S
        ≤ (n / 2) * ((univ.filter (fun j => j ∉ S)).card : ℝ) * b ^ 2 := h1
    _ ≤ (n / 2) * (p : ℝ) * b ^ 2 := by
        have := mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right h2 hb2) hnn
        simpa [mul_assoc] using this

/-- Separation + univ budget ⇒ monotone GEM certificate. -/
theorem monotoneDeletionCertificate_of_separation_budget_univ
    {p : ℕ} (n : ℝ) (u βold : Fin p → ℝ) (b : ℝ) (S : Finset (Fin p))
    (q : (Fin p → ℝ) → ℝ)
    (hn : 0 ≤ n) (hsep : ExactSupportSeparation u b S)
    (hbudget : (n / 2) * (p : ℝ) * b ^ 2 ≤ improvementBudget q βold u) :
    monotoneDeletionCertificate n u βold (eligibleInactive u b S) q := by
  have hb0 : 0 ≤ b := hsep.1
  have hcost := eligibleDeletionCost_le_p_mul_sq n u b S hn hb0 hsep
  dsimp [monotoneDeletionCertificate]
  exact le_trans (by simpa [eligibleDeletionCost] using hcost) hbudget

/-- In-probability GEM certificate under iid separation and pathwise univ budget. -/
theorem tendsto_prob_monotoneDeletion_iid_of_betaMin_budget
    (n p : ℕ → ℕ) (δ : ℝ) (hδ : 0 < δ)
    (hn : ∀ k, 0 < n k) (hp2 : ∀ k, 2 ≤ p k)
    [∀ k, NeZero (p k)]
    (hp_top : Tendsto (fun k => (p k : ℝ)) atTop atTop)
    (beta0 : (k : ℕ) → Fin (p k) → ℝ)
    (S : (k : ℕ) → Finset (Fin (p k)))
    (hS : ∀ k, (S k).Nonempty)
    (hS_eq : ∀ k,
      S k = ({j : Fin (p k) | beta0 k j ≠ 0} : Finset (Fin (p k))))
    (hsupp : ∀ k j, j ∈ S k ↔ beta0 k j ≠ 0)
    (hmargin : ∀ᶠ k in atTop,
      2 * universalThresh n p δ k < betaMin (beta0 k) (S k) (hS k))
    (βold : (k : ℕ) → (Fin (p k) → ℝ) → Fin (p k) → ℝ)
    (q : (k : ℕ) → (Fin (p k) → ℝ) → ℝ)
    (hbudget : ∀ k ω,
      ((n k : ℝ) / 2) * (p k : ℝ) * (universalThresh n p δ k) ^ 2 ≤
        improvementBudget (q k) (βold k ω)
          (fun j => beta0 k j + ω j)) :
    Tendsto (fun k =>
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
        {ω : Fin (p k) → ℝ |
          monotoneDeletionCertificate (n k : ℝ)
            (fun j => beta0 k j + ω j) (βold k ω)
            (eligibleInactive (fun j => beta0 k j + ω j)
              (universalThresh n p δ k) (S k))
            (q k)})
      atTop (nhds (1 : ℝ)) := by
  have hSep :=
    endogenousSeparationGoalIndexed_iid_of_betaMin_margin n p δ hδ hn hp2
      hp_top beta0 S hS hS_eq hsupp hmargin
  obtain ⟨_, hTendSep⟩ := hSep
  have hsub :
      ∀ k,
        {ω : Fin (p k) → ℝ |
            ExactSupportSeparation (fun j => beta0 k j + ω j)
              (universalThresh n p δ k) (S k)} ⊆
          {ω |
            monotoneDeletionCertificate (n k : ℝ)
              (fun j => beta0 k j + ω j) (βold k ω)
              (eligibleInactive (fun j => beta0 k j + ω j)
                (universalThresh n p δ k) (S k))
              (q k)} := by
    intro k ω hsep
    exact monotoneDeletionCertificate_of_separation_budget_univ
      (n k : ℝ) (fun j => beta0 k j + ω j) (βold k ω)
      (universalThresh n p δ k) (S k) (q k)
      (Nat.cast_nonneg _) hsep (hbudget k ω)
  have hle : ∀ k,
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
          {ω | ExactSupportSeparation (fun j => beta0 k j + ω j)
            (universalThresh n p δ k) (S k)} ≤
        (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
          {ω |
            monotoneDeletionCertificate (n k : ℝ)
              (fun j => beta0 k j + ω j) (βold k ω)
              (eligibleInactive (fun j => beta0 k j + ω j)
                (universalThresh n p δ k) (S k))
              (q k)} :=
    fun k => measureReal_mono (hsub k)
  have hCert_le_one : ∀ k,
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
          {ω |
            monotoneDeletionCertificate (n k : ℝ)
              (fun j => beta0 k j + ω j) (βold k ω)
              (eligibleInactive (fun j => beta0 k j + ω j)
                (universalThresh n p δ k) (S k))
              (q k)} ≤ 1 := by
    intro k
    haveI : IsProbabilityMeasure
        (iidInactiveGaussianMeasure (n k) (p k) (hn k)) :=
      iidInactiveGaussianMeasure_isProbability (n k) (p k) (hn k)
    calc
      _ ≤ (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real Set.univ :=
        measureReal_mono (Set.subset_univ _)
      _ = 1 := by rw [probReal_univ]
  -- Rewrite separation event to the `hS_eq` form used by `hTendSep`.
  have hTendSep' :
      Tendsto (fun k =>
        (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
          {ω | ExactSupportSeparation (fun j => beta0 k j + ω j)
            (universalThresh n p δ k) (S k)})
        atTop (nhds 1) := by
    refine (tendsto_congr fun k => ?_).mp hTendSep
    simp [hS_eq k, ExactSupportSeparation]
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hTendSep' tendsto_const_nhds
    hle hCert_le_one

end GlmOracle.GemBudgetSeparationGaussian
