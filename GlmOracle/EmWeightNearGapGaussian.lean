/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.EmWeightTwoPointGaussian
import GlmOracle.EmWeightCertificateObstruction
import GlmOracle.PriorFeasibility
import GlmOracle.DataDrivenLearning
import Mathlib.Tactic

/-!
# EmWeight under near-gap high-rate control

Popoviciu / controlled-odds tilted Lip cannot transfer EmWeight along
oracle-scale certificates. This module uses the near-gap increment
`|φ(τ)−φ(0)| ≤ H−A` on `[0,t]` (inactive) and the diameter bound
`|φ(t₁)−φ(t₂)| ≤ H−L` (active), under the structural hypotheses
`A ≤ φ(t)`, `A ≤ φ(0)`, and `H ≤ A + 1/t`, together with
`(κ−1) n t² > 1` for the inactive slack comparison.
-/

namespace GlmOracle.EmWeightNearGapGaussian

open GlmOracle.EmWeightTwoPointGaussian
open GlmOracle.EmWeightCertificateObstruction
open GlmOracle.PriorFeasibility
open GlmOracle.EndogenousBetaMin
open GlmOracle.DataDrivenScales
open GlmOracle.DataDrivenLearning
open GlmOracle.OracleTransfer
open GlmOracle.EmWeightBetaMinGaussian
open LeanWikiLib.Analysis.LaplaceTransform.Weight
open LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
open LeanWikiLib.Optimization.WeightedLassoStability
open Real Finset

private theorem abs_add_error_ge
    (β ε Z : ℝ) (herr : |Z - β| ≤ ε) : |β| - ε ≤ |Z| := by
  have : |β| ≤ |Z| + |Z - β| := by
    calc
      |β| = |Z + (β - Z)| := by ring_nf
      _ ≤ |Z| + |β - Z| := abs_add_le _ _
      _ = |Z| + |Z - β| := by rw [abs_sub_comm]
  linarith

/-- Near-gap beta-min threshold using inactive `1/(n t)` and active diameter. -/
noncomputable def nearGapBetaMinThreshold (κ n t H L : ℝ) : ℝ :=
  (κ + 1) * t + max (1 / (n * t)) ((H - L) / n)

theorem nearGap_threshold_gt_kappa_plus_one
    (κ n t H L : ℝ) (ht : 0 < t) (hn : 0 < n) (hHL : L ≤ H) :
    (κ + 1) * t < nearGapBetaMinThreshold κ n t H L := by
  dsimp [nearGapBetaMinThreshold]
  have h1 : 0 < 1 / (n * t) := by positivity
  linarith [le_max_left (1 / (n * t)) ((H - L) / n)]

/-- Weight-error bound: inactive near-gap / active diameter. -/
theorem weightError_le_of_pilotError_nearGap
    {p : ℕ} (n : ℕ) (κ t L H q A : ℝ)
    (beta0 ω : Fin p → ℝ)
    (hκ : 0 ≤ κ) (ht : 0 < t) (hL : 0 < L) (hLH : L < H) (hq : 0 < q)
    (hAφ : A ≤ twoPointWeight L H q t)
    (hφA : A ≤ twoPointWeight L H q 0)
    (hnear : H - A ≤ 1 / t)
    (herr : ∀ j, |ω j| ≤ t) :
    ∀ j,
      |lamTwoPoint n κ t L H q (fun i => |beta0 i + ω i|) j -
          lamTwoPoint n κ t L H q (fun i => |beta0 i|) j| ≤
        κ * (n : ℝ) * t / twoPointWeight L H q 0 *
          (if beta0 j = 0 then 1 / t else H - L) := by
  intro j
  set φ0 := twoPointWeight L H q 0
  have hφ0 : 0 < φ0 := twoPointWeight_pos_at_zero L H q hL hLH hq
  set scale := κ * (n : ℝ) * t
  have hscale : 0 ≤ scale := by positivity
  have hrew :
      lamTwoPoint n κ t L H q (fun i => |beta0 i + ω i|) j -
          lamTwoPoint n κ t L H q (fun i => |beta0 i|) j =
        scale / φ0 *
          (twoPointWeight L H q (|beta0 j + ω j|) -
            twoPointWeight L H q (|beta0 j|)) := by
    dsimp [lamTwoPoint, scale, φ0]
    field_simp [hφ0.ne']
  have habs :
      |lamTwoPoint n κ t L H q (fun i => |beta0 i + ω i|) j -
          lamTwoPoint n κ t L H q (fun i => |beta0 i|) j| =
        scale / φ0 *
          |twoPointWeight L H q (|beta0 j + ω j|) -
            twoPointWeight L H q (|beta0 j|)| := by
    rw [hrew, abs_mul, abs_div, abs_of_nonneg hscale, abs_of_pos hφ0]
  rw [habs]
  have hnn : 0 ≤ scale / φ0 := div_nonneg hscale hφ0.le
  by_cases hj : beta0 j = 0
  · have hω : |beta0 j + ω j| = |ω j| := by simp [hj]
    have h0 : |beta0 j| = 0 := by simp [hj]
    have hφ :
        |twoPointWeight L H q (|beta0 j + ω j|) -
            twoPointWeight L H q (|beta0 j|)| ≤ 1 / t := by
      rw [hω, h0]
      have hAH : A ≤ H :=
        le_trans hAφ (twoPointWeight_le_max L H q t hL hLH.le hq)
      have hinc :=
        twoPointWeight_diff_le_near_gap L H q A t (|ω j|) hL hLH hq
          ht.le (abs_nonneg _) (herr j) hAφ hAH
      exact le_trans hinc hnear
    have := mul_le_mul_of_nonneg_left hφ hnn
    simpa [hj, scale, φ0] using this
  · have hφ :=
      twoPointWeight_diff_le_gap L H q (|beta0 j + ω j|) (|beta0 j|)
        hL hLH.le hq
    have := mul_le_mul_of_nonneg_left hφ hnn
    simpa [hj, scale, φ0] using this

/-- Pathwise admissibility under near-gap high-rate control. -/
theorem admissible_of_pilotError_nearGap
    (n p : ℕ) (δ κ L H q A : ℝ) [NeZero p]
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 1 < κ)
    (hL : 0 < L) (hLH : L < H) (hq : 0 < q)
    (beta0 : Fin p → ℝ) (ω : Fin p → ℝ)
    (herr : ∀ j, |ω j| ≤ universalNoiseScale n p δ)
    (hS : (supportOf beta0).Nonempty)
    (hA : A = κ * (n : ℝ) * universalNoiseScale n p δ)
    (hAφ : A ≤ twoPointWeight L H q (universalNoiseScale n p δ))
    (hφA : A ≤ twoPointWeight L H q 0)
    (hnear : H ≤ A + 1 / universalNoiseScale n p δ)
    (hprod : 1 < (κ - 1) * (n : ℝ) * universalNoiseScale n p δ ^ 2)
    (hmargin :
      nearGapBetaMinThreshold κ (n : ℝ) (universalNoiseScale n p δ) H L <
        betaMin beta0 (supportOf beta0) hS) :
    lamTwoPoint n κ (universalNoiseScale n p δ) L H q
        (fun j => |beta0 j + ω j|) ∈
      AdmissibleWeightRegion (n : ℝ)
        (lamTwoPoint n κ (universalNoiseScale n p δ) L H q
          (fun j => |beta0 j|))
        (fun j => beta0 j + ω j) := by
  intro j
  set t := universalNoiseScale n p δ
  set φ0 := twoPointWeight L H q 0
  set lamStar := lamTwoPoint n κ t L H q (fun i => |beta0 i|)
  set lamHat := lamTwoPoint n κ t L H q (fun i => |beta0 i + ω i|)
  have ht : 0 < t := universalNoiseScale_pos n p δ hn hδ
  have hn0 : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hκpos : (0 : ℝ) < κ := lt_trans (by norm_num) hκ
  have hφ0 : 0 < φ0 := twoPointWeight_pos_at_zero L H q hL hLH hq
  have hnear' : H - A ≤ 1 / t := by linarith [hnear]
  have herrBound :=
    weightError_le_of_pilotError_nearGap n κ t L H q A beta0 ω
      hκpos.le ht hL hLH hq hAφ hφA hnear' herr j
  dsimp [selectionMargin]
  have hanti := twoPointWeight_anti L H q hL hLH hq
  by_cases hj : beta0 j = 0
  · have hStar : lamStar j = κ * (n : ℝ) * t := by
      dsimp [lamStar, lamTwoPoint]
      have habs0 : |beta0 j| = 0 := by simp [hj]
      rw [habs0]
      have hφ0ne : twoPointWeight L H q 0 ≠ 0 := hφ0.ne'
      field_simp [hφ0ne]
    have hZ : |beta0 j + ω j| = |ω j| := by simp [hj]
    have hnt : (n : ℝ) * |beta0 j + ω j| ≤ (n : ℝ) * t := by
      rw [hZ]; exact mul_le_mul_of_nonneg_left (herr j) hn0.le
    have hstrict : (n : ℝ) * t < κ * (n : ℝ) * t := by
      have : (1 : ℝ) * ((n : ℝ) * t) < κ * ((n : ℝ) * t) :=
        mul_lt_mul_of_pos_right hκ (mul_pos hn0 ht)
      simpa [one_mul, mul_assoc] using this
    have hlt : (n : ℝ) * |beta0 j + ω j| < κ * (n : ℝ) * t :=
      lt_of_le_of_lt hnt hstrict
    have habsMar :
        |(n : ℝ) * |beta0 j + ω j| - lamStar j| =
          κ * (n : ℝ) * t - (n : ℝ) * |beta0 j + ω j| := by
      rw [hStar, abs_sub_comm, abs_of_pos (sub_pos.mpr hlt)]
    have hmar : (κ - 1) * (n : ℝ) * t ≤
        κ * (n : ℝ) * t - (n : ℝ) * |beta0 j + ω j| := by
      have : κ * (n : ℝ) * t - (n : ℝ) * t ≤
          κ * (n : ℝ) * t - (n : ℝ) * |beta0 j + ω j| :=
        sub_le_sub_left hnt _
      linarith
    have herr' :
        |lamHat j - lamStar j| ≤ κ * (n : ℝ) * t / φ0 * (1 / t) := by
      simpa [hj, lamHat, lamStar, φ0] using herrBound
    have hscale : κ * (n : ℝ) * t / φ0 * (1 / t) ≤ 1 / t := by
      have habsΔ : |1 / t| = 1 / t := abs_of_nonneg (one_div_nonneg.mpr ht.le)
      have h :=
        nearGap_scaled_error_le_inv_t n κ t A φ0 (1 / t) hn hκpos ht hA hφA
          habsΔ.le
      rw [habsΔ] at h
      exact h
    have hslack := nearGap_inv_t_lt_inactive_slack n κ t hn hκ ht hprod
    calc
      |lamHat j - lamStar j| ≤ κ * (n : ℝ) * t / φ0 * (1 / t) := herr'
      _ ≤ 1 / t := hscale
      _ < (κ - 1) * (n : ℝ) * t := hslack
      _ ≤ κ * (n : ℝ) * t - (n : ℝ) * |beta0 j + ω j| := hmar
      _ = |(n : ℝ) * |beta0 j + ω j| - lamStar j| := habsMar.symm
  · have hjS : j ∈ supportOf beta0 := (mem_supportOf_iff beta0 j).mpr hj
    have hβmin : betaMin beta0 (supportOf beta0) hS ≤ |beta0 j| :=
      inf'_le _ hjS
    have hZabs : |beta0 j + ω j - beta0 j| ≤ t := by simpa using herr j
    have hlow : |beta0 j| - t ≤ |beta0 j + ω j| :=
      abs_add_error_ge (beta0 j) t (beta0 j + ω j) hZabs
    have hgapβ :
        nearGapBetaMinThreshold κ (n : ℝ) t H L < |beta0 j| :=
      lt_of_lt_of_le hmargin hβmin
    have hφβ_le : twoPointWeight L H q (|beta0 j|) ≤ φ0 :=
      hanti (abs_nonneg (beta0 j))
    have hStar_le : lamStar j ≤ κ * (n : ℝ) * t := by
      dsimp [lamStar, lamTwoPoint]
      have : twoPointWeight L H q (|beta0 j|) / φ0 ≤ 1 :=
        (div_le_one hφ0).mpr hφβ_le
      have hnn : 0 ≤ κ * (n : ℝ) * t := by positivity
      have hmul :
          κ * (n : ℝ) * t * twoPointWeight L H q (|beta0 j|) / φ0 =
            κ * (n : ℝ) * t * (twoPointWeight L H q (|beta0 j|) / φ0) := by
        ring
      change κ * (n : ℝ) * t * twoPointWeight L H q (|beta0 j|) /
          twoPointWeight L H q 0 ≤ κ * (n : ℝ) * t
      rw [show κ * (n : ℝ) * t * twoPointWeight L H q (|beta0 j|) /
          twoPointWeight L H q 0 =
          κ * (n : ℝ) * t * (twoPointWeight L H q (|beta0 j|) / φ0) by
            simp [φ0]; ring]
      calc
        κ * (n : ℝ) * t * (twoPointWeight L H q (|beta0 j|) / φ0) ≤
            κ * (n : ℝ) * t * 1 := mul_le_mul_of_nonneg_left this hnn
        _ = κ * (n : ℝ) * t := by ring
    have hdiam : 0 ≤ H - L := sub_nonneg.mpr hLH.le
    have hthr_active :
        (κ + 1) * t + (H - L) / n ≤
          nearGapBetaMinThreshold κ (n : ℝ) t H L := by
      dsimp [nearGapBetaMinThreshold]
      have := le_max_right (1 / ((n : ℝ) * t)) ((H - L) / n)
      linarith
    have hZlow : κ * t + (H - L) / n < |beta0 j + ω j| := by
      have : (κ + 1) * t + (H - L) / n < |beta0 j| :=
        lt_of_le_of_lt hthr_active hgapβ
      have : κ * t + (H - L) / n < |beta0 j| - t := by linarith
      exact lt_of_lt_of_le this hlow
    have hlt : κ * (n : ℝ) * t + (H - L) <
        (n : ℝ) * |beta0 j + ω j| := by
      have := mul_lt_mul_of_pos_left hZlow hn0
      have hID :
          (n : ℝ) * (κ * t + (H - L) / n) =
            κ * (n : ℝ) * t + (H - L) := by
        field_simp [hn0.ne']
      linarith
    have hlt' : lamStar j < (n : ℝ) * |beta0 j + ω j| :=
      lt_of_le_of_lt hStar_le (lt_trans (by linarith [hdiam]) hlt)
    have habsMar :
        |(n : ℝ) * |beta0 j + ω j| - lamStar j| =
          (n : ℝ) * |beta0 j + ω j| - lamStar j :=
      abs_of_pos (sub_pos.mpr hlt')
    have herr' :
        |lamHat j - lamStar j| ≤ κ * (n : ℝ) * t / φ0 * (H - L) := by
      simpa [hj, lamHat, lamStar, φ0] using herrBound
    have hscale : κ * (n : ℝ) * t / φ0 * (H - L) ≤ H - L := by
      have hle : κ * (n : ℝ) * t / φ0 ≤ 1 := by
        have : κ * (n : ℝ) * t / φ0 ≤ A / φ0 := by simp [hA]
        exact le_trans this ((div_le_one hφ0).mpr hφA)
      convert mul_le_mul_of_nonneg_right hle hdiam using 1
      ring
    have hmar :
        H - L < (n : ℝ) * |beta0 j + ω j| - lamStar j := by
      have hge :
          (n : ℝ) * |beta0 j + ω j| - κ * (n : ℝ) * t ≤
            (n : ℝ) * |beta0 j + ω j| - lamStar j :=
        sub_le_sub_left hStar_le _
      exact lt_of_lt_of_le (by linarith [hlt]) hge
    calc
      |lamHat j - lamStar j| ≤ κ * (n : ℝ) * t / φ0 * (H - L) := herr'
      _ ≤ H - L := hscale
      _ < (n : ℝ) * |beta0 j + ω j| - lamStar j := hmar
      _ = |(n : ℝ) * |beta0 j + ω j| - lamStar j| := habsMar.symm

end GlmOracle.EmWeightNearGapGaussian
