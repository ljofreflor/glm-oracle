/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.EmContractivity
import LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
import Mathlib.Tactic

/-!
# Coupled `(β, t)` EM dynamics (ECM-style)

Beyond the 1D map `β ↦ softThreshold(w(|β|)/n, Z)`, hierarchical EM often
evaluates the weight at a pilot / previous absolute coefficient `t` and then
updates `β`. The joint state map

  `(β, t) ↦ (softThreshold(w(t)/n, Z), |softThreshold(w(t)/n, Z)|)`

is Lipschitz on `ℝ × ℝ` with constant `(H−L)²/(2n)` in the product metric
`|Δβ| + |Δt|`. When that constant is `< 1`, the joint map is a contraction.

This is still not a full hyperparameter `(β, θ)` coupling with learned
`(L,H,q)`, but it is the natural ECM lag coupling for endogenous weights.
Distinguish: algorithmic joint contraction ≠ statistical concentration of
learned mixers.
-/

namespace GlmOracle.EmCouple

open LeanWikiLib.Analysis.LaplaceTransform.Weight
open LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
open LeanWikiLib.Analysis.LaplaceTransform.PriorSensitivity
open LeanWikiLib.Optimization.WeightedLassoStability
open Real

/-- Product absolute metric on `ℝ × ℝ`. -/
noncomputable def prodAbs (s s' : ℝ × ℝ) : ℝ :=
  |s.1 - s'.1| + |s.2 - s'.2|

/-- ECM-style joint update: weight at pilot `t`, then refresh absolute level. -/
noncomputable def emCoupleTwoPoint (n L H q Z : ℝ) (s : ℝ × ℝ) : ℝ × ℝ :=
  let β' := orthogonalMap n (twoPointWeight L H q s.2) Z
  (β', |β'|)

theorem emCoupleTwoPoint_lipschitz
    (n L H q Z : ℝ) (hn : 0 < n) (hL : 0 < L) (hLH : L < H) (hq : 0 < q)
    (s s' : ℝ × ℝ) :
    prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L H q Z s') ≤
      ((H - L) ^ 2 / (2 * n)) * prodAbs s s' := by
  set w := twoPointWeight L H q s.2
  set w' := twoPointWeight L H q s'.2
  set β1 := orthogonalMap n w Z
  set β2 := orthogonalMap n w' Z
  have hw : 0 ≤ w := le_trans hL.le
    (twoPointWeight_ge_min L H q s.2 hL hLH.le hq)
  have hw'0 : 0 ≤ w' := le_trans hL.le
    (twoPointWeight_ge_min L H q s'.2 hL hLH.le hq)
  have hβ : |β1 - β2| ≤ |w - w'| / n :=
    orthogonalMap_lipschitz n w w' Z hn hw hw'0
  have hwt : |w - w'| ≤ ((H - L) ^ 2 / 4) * |s.2 - s'.2| :=
    twoPointWeight_lipschitz L H q hL hLH hq s.2 s'.2
  have hβbound : |β1 - β2| ≤ ((H - L) ^ 2 / (4 * n)) * |s.2 - s'.2| := by
    have : |w - w'| / n ≤ (((H - L) ^ 2 / 4) * |s.2 - s'.2|) / n :=
      div_le_div_of_nonneg_right hwt hn.le
    calc
      |β1 - β2| ≤ |w - w'| / n := hβ
      _ ≤ (((H - L) ^ 2 / 4) * |s.2 - s'.2|) / n := this
      _ = ((H - L) ^ 2 / (4 * n)) * |s.2 - s'.2| := by ring
  have ht' : abs (|β1| - |β2|) ≤ |β1 - β2| := abs_abs_sub_abs_le_abs_sub _ _
  have hprod :
      prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L H q Z s') =
        |β1 - β2| + abs (|β1| - |β2|) := by
    simp [emCoupleTwoPoint, prodAbs, β1, β2, w, w']
  have ht : |s.2 - s'.2| ≤ prodAbs s s' := by
    change |s.2 - s'.2| ≤ |s.1 - s'.1| + |s.2 - s'.2|
    exact le_add_of_nonneg_left (abs_nonneg _)
  calc
    prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L H q Z s')
        = |β1 - β2| + abs (|β1| - |β2|) := hprod
    _ ≤ |β1 - β2| + |β1 - β2| := add_le_add_right ht' _
    _ = 2 * |β1 - β2| := by ring
    _ ≤ 2 * (((H - L) ^ 2 / (4 * n)) * |s.2 - s'.2|) := by
          exact mul_le_mul_of_nonneg_left hβbound (by norm_num)
    _ = ((H - L) ^ 2 / (2 * n)) * |s.2 - s'.2| := by ring
    _ ≤ ((H - L) ^ 2 / (2 * n)) * prodAbs s s' :=
          mul_le_mul_of_nonneg_left ht (by positivity)

/-- Contraction of the coupled map when `(H−L)²/(2n) < 1`. -/
theorem emCoupleTwoPoint_is_contraction
    (n L H q Z : ℝ) (hn : 0 < n) (hL : 0 < L) (hLH : L < H) (hq : 0 < q)
    (hcontr : (H - L) ^ 2 / (2 * n) < 1) :
    ∃ K, 0 ≤ K ∧ K < 1 ∧
      ∀ s s',
        prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L H q Z s') ≤
          K * prodAbs s s' :=
  ⟨(H - L) ^ 2 / (2 * n), by positivity, hcontr,
    fun s s' => emCoupleTwoPoint_lipschitz n L H q Z hn hL hLH hq s s'⟩

/-- At fixed state, changing mixer hypers moves the ECM image by at most
`(2/n)·|Δw|` in the product metric (soft-threshold Lip + absolute-value 1-Lip). -/
theorem emCoupleTwoPoint_fixedState_prodAbs_le
    (n L H q L' H' q' Z : ℝ) (hn : 0 < n) (s : ℝ × ℝ)
    (hw : 0 ≤ twoPointWeight L H q s.2)
    (hw' : 0 ≤ twoPointWeight L' H' q' s.2) :
    prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L' H' q' Z s) ≤
      (2 / n) *
        |twoPointWeight L H q s.2 - twoPointWeight L' H' q' s.2| := by
  set w := twoPointWeight L H q s.2
  set w' := twoPointWeight L' H' q' s.2
  set β := orthogonalMap n w Z
  set β' := orthogonalMap n w' Z
  have hβ : |β - β'| ≤ |w - w'| / n :=
    orthogonalMap_lipschitz n w w' Z hn hw hw'
  have ht : |(|β| - |β'|)| ≤ |β - β'| := abs_abs_sub_abs_le_abs_sub _ _
  have hprod :
      prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L' H' q' Z s) =
        |β - β'| + |(|β| - |β'|)| := by
    simp [emCoupleTwoPoint, prodAbs, β, β', w, w']
  calc
    prodAbs (emCoupleTwoPoint n L H q Z s) (emCoupleTwoPoint n L' H' q' Z s)
        = |β - β'| + |(|β| - |β'|)| := hprod
    _ ≤ |β - β'| + |β - β'| := add_le_add le_rfl ht
    _ = 2 * |β - β'| := by ring
    _ ≤ 2 * (|w - w'| / n) := mul_le_mul_of_nonneg_left hβ (by norm_num)
    _ = (2 / n) * |w - w'| := by field_simp [hn.ne']

theorem prodAbs_nonneg (s s' : ℝ × ℝ) : 0 ≤ prodAbs s s' :=
  add_nonneg (abs_nonneg _) (abs_nonneg _)

/-- Geometric decay of product distance under a global Lip bound in `prodAbs`. -/
theorem prodAbs_iterate_le
    (F : ℝ × ℝ → ℝ × ℝ) (K : ℝ) (hK : 0 ≤ K)
    (hLip : ∀ s s', prodAbs (F s) (F s') ≤ K * prodAbs s s')
    (s s' : ℝ × ℝ) (k : ℕ) :
    prodAbs (F^[k] s) (F^[k] s') ≤ K ^ k * prodAbs s s' := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    calc
      prodAbs (F (F^[k] s)) (F (F^[k] s')) ≤ K * prodAbs (F^[k] s) (F^[k] s') :=
        hLip _ _
      _ ≤ K * (K ^ k * prodAbs s s') :=
        mul_le_mul_of_nonneg_left ih hK
      _ = K ^ (k + 1) * prodAbs s s' := by ring

/-- One-step move along iterates decays geometrically. -/
theorem prodAbs_succ_iterate_le
    (F : ℝ × ℝ → ℝ × ℝ) (K : ℝ) (hK : 0 ≤ K)
    (hLip : ∀ s s', prodAbs (F s) (F s') ≤ K * prodAbs s s')
    (s : ℝ × ℝ) (k : ℕ) :
    prodAbs (F^[k + 1] s) (F^[k] s) ≤ K ^ k * prodAbs (F s) s := by
  simpa [Function.iterate_succ_apply] using
    prodAbs_iterate_le F K hK hLip (F s) s k

end GlmOracle.EmCouple
