/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import LeanWikiLib.Optimization.WeightedLassoStability
import LeanWikiLib.Optimization.SoftThreshold
import LeanWikiLib.Probability.GaussianMax
import Mathlib.Tactic

/-!
# Bounded-weight support-recovery obstruction (orthogonal)

If every effective weight is bounded by `M`, then any soft-threshold stationary
point with exact inactive zeros must satisfy `n |Zⱼ| ≤ M` for each inactive
pilot. Thresholded GEM that converges to stationary points of the original
weighted-LASSO objective therefore inherits this obstruction.

**Scope.** Orthogonal separable soft-threshold / KKT.

Probabilistic packaging: under a product hypothesis for inactive coordinates
with common factor `α = 2Φ(M/√n)−1`, recovery probability is ≤ `α^{p−s}`.
Connecting that factor to independent `N(0,1/n)` laws via Mathlib `HasLaw`
remains the open research obligation (`InactiveGaussianLawGoal`).
-/

namespace GlmOracle.BoundedWeightImpossibility

open LeanWikiLib.Optimization
open LeanWikiLib.Optimization.WeightedLassoStability
open LeanWikiLib.Probability.GaussianMax
open Real MeasureTheory

/-- Soft-threshold support equals active set `S`: zeros exactly off `S`. -/
def SoftThresholdSupportEq {p : ℕ} (n : ℝ) (lam Z : Fin p → ℝ)
    (S : Finset (Fin p)) : Prop :=
  ∀ j, orthogonalMap n (lam j) (Z j) = 0 ↔ j ∉ S

/-- Inactive KKT / soft-threshold zero at weight `lam` requires `|Z| ≤ lam/n`. -/
theorem inactive_requires_pilot_bound
    (n lam Z : ℝ) (hn : 0 < n) (hlam : 0 ≤ lam)
    (h0 : orthogonalMap n lam Z = 0) :
    |Z| ≤ lam / n :=
  (softThreshold_eq_zero_iff (lam / n) Z (div_nonneg hlam hn.le)).mp
    (by simpa [orthogonalMap] using h0)

/-- Deterministic necessary condition for exact support recovery under
uniform weight bound: every inactive pilot satisfies `n|Zⱼ| ≤ M`. -/
theorem exact_support_requires_inactive_pilots_le
    {p : ℕ} (n M : ℝ) (lam Z : Fin p → ℝ)
    (hn : 0 < n) (_hM : 0 ≤ M)
    (hw : ∀ j, 0 ≤ lam j) (hbound : ∀ j, lam j ≤ M)
    (S : Finset (Fin p))
    (hrec : SoftThresholdSupportEq n lam Z S) :
    ∀ j ∉ S, n * |Z j| ≤ M := by
  intro j hj
  have h0 : orthogonalMap n (lam j) (Z j) = 0 := (hrec j).mpr hj
  have hle := inactive_requires_pilot_bound n (lam j) (Z j) hn (hw j) h0
  have : |Z j| ≤ M / n :=
    le_trans hle (div_le_div_of_nonneg_right (hbound j) hn.le)
  calc
    n * |Z j| ≤ n * (M / n) := mul_le_mul_of_nonneg_left this hn.le
    _ = M := by field_simp [hn.ne']

/-- Thresholded GEM inheritance: any soft-threshold stationary representation
under weights `≤ M` with support `S` obeys the inactive pilot bound. -/
theorem thresholded_limit_inherits_inactive_bound
    {p : ℕ} (n M : ℝ) (lam Z : Fin p → ℝ)
    (hn : 0 < n) (hM : 0 ≤ M)
    (hw : ∀ j, 0 ≤ lam j) (hbound : ∀ j, lam j ≤ M)
    (S : Finset (Fin p))
    (hrec : SoftThresholdSupportEq n lam Z S) :
    ∀ j ∉ S, n * |Z j| ≤ M :=
  exact_support_requires_inactive_pilots_le n M lam Z hn hM hw hbound S hrec

/-- Hypotheses under which the CDF product bound applies. -/
structure InactivePilotProductBound
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (n p s : ℕ) (M : ℝ) (A : Set Ω) where
  hn : 0 < n
  hs : s ≤ p
  hM : 0 ≤ M
  /-- Joint recovery measure equals a product over `p − s` inactive factors. -/
  hprod :
    μ.real A =
      (inactivePilotFactor (M / Real.sqrt (n : ℝ))) ^ (p - s) ∨
    μ.real A ≤
      (inactivePilotFactor (M / Real.sqrt (n : ℝ))) ^ (p - s)
  hα0 : 0 ≤ inactivePilotFactor (M / Real.sqrt (n : ℝ))
  hα1 : inactivePilotFactor (M / Real.sqrt (n : ℝ)) ≤ 1

/-- From a product / upper-bound hypothesis: selection probability ≤
`(2Φ(M/√n) − 1)^{p−s}`. -/
theorem selection_prob_le_of_productBound
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (n p s : ℕ) (M : ℝ) (A : Set Ω)
    (h : InactivePilotProductBound μ n p s M A) :
    μ.real A ≤
      inactivePilotFactor (M / Real.sqrt (n : ℝ)) ^ (p - s) := by
  cases h.hprod with
  | inl heq => exact heq.le
  | inr hle => exact hle

/-- Open obligation: identify independent inactive `N(0,1/n)` pilots with
`InactivePilotProductBound` for the recovery event
`{ω | SoftThresholdSupportEq …}` under a deterministic weight bound `M`.

This is a precise research Prop: inhabiting it requires Mathlib Gaussian
`HasLaw` + independence (or an explicit product formula), not a vacuous
`True`/`False` marker. -/
def InactiveGaussianLawGoal.{u} (n p s : ℕ) (M : ℝ) : Prop :=
  0 < n ∧ s ≤ p ∧ 0 ≤ M ∧
    ∀ {Ω : Type u} [MeasurableSpace Ω] (μ : Measure Ω)
      [IsProbabilityMeasure μ]
      (Z : Ω → Fin p → ℝ) (lam : Fin p → ℝ) (S : Finset (Fin p)),
      S.card = s →
      (∀ j, 0 ≤ lam j) →
      (∀ j, lam j ≤ M) →
      InactivePilotProductBound (μ := μ) n p s M
        {ω | SoftThresholdSupportEq (n : ℝ) lam (Z ω) S}

/-- Legacy name: the Gaussian tail / selection bound goal. -/
def BoundedWeightGaussianTailGoal (n p s : ℕ) (M : ℝ) : Prop :=
  InactiveGaussianLawGoal.{0} n p s M

end GlmOracle.BoundedWeightImpossibility
