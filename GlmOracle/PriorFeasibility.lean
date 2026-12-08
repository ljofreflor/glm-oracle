/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import LeanWikiLib.Analysis.LaplaceTransform.Weight
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Feasibility of the inverse prior moment problem

For `0 < r < d` and `0 < B < A < ∞`, the constraints `w(r) ≥ A` and
`w(d) ≤ B` are simultaneously realizable by a two-point probability
measure on `(0,∞)`.

Two-point odds thresholds become compatible for all sufficiently large
high rates `H`. The two-point mixer is a feasibility witness, not a
prescribed prior family.
-/

namespace GlmOracle.PriorFeasibility

open LeanWikiLib.Analysis.LaplaceTransform.Weight
open Real

noncomputable def qLo (L H A r : ℝ) : ℝ :=
  (L * (A - L) / (H * (H - A))) * exp ((H - L) * r)

noncomputable def qHi (L H B d : ℝ) : ℝ :=
  (L * (B - L) / (H * (H - B))) * exp ((H - L) * d)

structure TwoPointCertificate (r d A B : ℝ) where
  L : ℝ
  H : ℝ
  q : ℝ
  hL : 0 < L
  hLB : L < B
  hBA : B < A
  hAH : A < H
  hq : 0 < q
  hLo : qLo L H A r ≤ q
  hHi : q ≤ qHi L H B d

theorem certificate_satisfies_inactive
    {r d A B : ℝ} (c : TwoPointCertificate r d A B) :
    A ≤ twoPointWeight c.L c.H c.q r :=
  (twoPoint_odds_lower c.L c.H c.q r A c.hL
      (lt_trans (lt_trans (lt_trans c.hL c.hLB) c.hBA) c.hAH) c.hq
      (lt_trans c.hLB c.hBA) c.hAH).mpr c.hLo

theorem certificate_satisfies_active
    {r d A B : ℝ} (c : TwoPointCertificate r d A B) :
    twoPointWeight c.L c.H c.q d ≤ B :=
  (twoPoint_odds_upper c.L c.H c.q d B c.hL
      (lt_trans (lt_trans (lt_trans c.hL c.hLB) c.hBA) c.hAH) c.hq
      c.hLB (lt_trans c.hBA c.hAH)).mpr c.hHi

theorem qLo_pos
    (L H A r : ℝ) (hL : 0 < L) (hAL : L < A) (hAH : A < H) :
    0 < qLo L H A r := by
  simp only [qLo]
  have hH : 0 < H := lt_trans (lt_trans hL hAL) hAH
  exact mul_pos
    (div_pos (mul_pos hL (sub_pos.mpr hAL)) (mul_pos hH (sub_pos.mpr hAH)))
    (exp_pos _)

theorem qHi_pos
    (L H B d : ℝ) (hL : 0 < L) (hLB : L < B) (hBH : B < H) :
    0 < qHi L H B d := by
  simp only [qHi]
  have hH : 0 < H := lt_trans (lt_trans hL hLB) hBH
  exact mul_pos
    (div_pos (mul_pos hL (sub_pos.mpr hLB)) (mul_pos hH (sub_pos.mpr hBH)))
    (exp_pos _)

theorem oddsRatio_eq
    (L H A B r d : ℝ)
    (hH : 0 < H) (hAH : A < H) (hBH : B < H)
    (hL : 0 < L) (hAL : L < A) (hBL : L < B) :
    qLo L H A r / qHi L H B d =
      ((A - L) / (B - L)) * ((H - B) / (H - A)) *
        exp ((H - L) * (r - d)) := by
  have hHAm : 0 < H - A := sub_pos.mpr hAH
  have hHBm : 0 < H - B := sub_pos.mpr hBH
  have hALm : 0 < A - L := sub_pos.mpr hAL
  have hBLm : 0 < B - L := sub_pos.mpr hBL
  have hHiNe : qHi L H B d ≠ 0 := (qHi_pos L H B d hL hBL hBH).ne'
  -- Direct expansion
  simp only [qLo, qHi]
  have hexp :
      exp ((H - L) * r) = exp ((H - L) * d) * exp ((H - L) * (r - d)) := by
    rw [← exp_add]; ring_nf
  calc
    ((L * (A - L) / (H * (H - A))) * exp ((H - L) * r)) /
        ((L * (B - L) / (H * (H - B))) * exp ((H - L) * d))
        =
      ((L * (A - L) / (H * (H - A))) * (exp ((H - L) * d) * exp ((H - L) * (r - d)))) /
        ((L * (B - L) / (H * (H - B))) * exp ((H - L) * d)) := by rw [hexp]
    _ = ((A - L) / (B - L)) * ((H - B) / (H - A)) * exp ((H - L) * (r - d)) := by
          field_simp [hH.ne', hHAm.ne', hHBm.ne', hL.ne', hALm.ne', hBLm.ne',
            exp_ne_zero ((H - L) * d)]

noncomputable def kappa (L A B : ℝ) : ℝ := (A - L) / (B - L)

/-- High rate large enough for `(H−B)/(H−A) ≤ 2` and exponential decay. -/
noncomputable def largeH (L A B r d : ℝ) : ℝ :=
  max (2 * A)
    (L + Real.log (max (2 * kappa L A B) 1) / (d - r) + 1)

theorem largeH_ge_two_A (L A B r d : ℝ) : 2 * A ≤ largeH L A B r d :=
  le_max_left _ _

theorem largeH_gt_A (L A B r d : ℝ) (hA : 0 < A) :
    A < largeH L A B r d :=
  lt_of_lt_of_le (by nlinarith : A < 2 * A) (largeH_ge_two_A L A B r d)

theorem frac_le_two
    (H A B : ℝ) (hB : 0 ≤ B) (hBA : B < A) (hH : 2 * A ≤ H) :
    (H - B) / (H - A) ≤ 2 := by
  have hAH : A < H := lt_of_lt_of_le (by nlinarith : A < 2 * A) hH
  have hHAm : 0 < H - A := sub_pos.mpr hAH
  have hsplit : H - B = (H - A) + (A - B) := by ring
  have hle : A - B ≤ H - A := by
    -- 2A − B ≤ H since 2A ≤ H and −B ≤ 0
    nlinarith
  calc
    (H - B) / (H - A)
        = 1 + (A - B) / (H - A) := by
          rw [hsplit, add_div, div_self hHAm.ne']
    _ ≤ 1 + 1 := by
      have : (A - B) / (H - A) ≤ 1 := (div_le_one hHAm).mpr hle
      linarith
    _ = 2 := by norm_num

theorem exp_decay_bound
    (L A B r d H : ℝ)
    (hrd : r < d)
    (hHge : L + Real.log (max (2 * kappa L A B) 1) / (d - r) + 1 ≤ H) :
    exp ((H - L) * (r - d)) ≤ 1 / max (2 * kappa L A B) 1 := by
  have hdr : 0 < d - r := sub_pos.mpr hrd
  have hmaxpos : 0 < max (2 * kappa L A B) 1 :=
    lt_of_lt_of_le zero_lt_one (le_max_right _ _)
  have hlog_nonneg : 0 ≤ Real.log (max (2 * kappa L A B) 1) :=
    Real.log_nonneg (le_max_right _ _)
  have hHL : Real.log (max (2 * kappa L A B) 1) / (d - r) ≤ H - L := by
    linarith
  have hprod : Real.log (max (2 * kappa L A B) 1) ≤ (H - L) * (d - r) :=
    (div_le_iff₀ hdr).mp hHL
  have hneg : (H - L) * (r - d) ≤ -Real.log (max (2 * kappa L A B) 1) := by
    have : (H - L) * (r - d) = -((H - L) * (d - r)) := by ring
    rw [this, neg_le_neg_iff]; exact hprod
  have hexp := exp_monotone hneg
  -- exp(-log M) = 1/M
  have : exp (-Real.log (max (2 * kappa L A B) 1)) =
      1 / max (2 * kappa L A B) 1 := by
    rw [exp_neg, exp_log hmaxpos, inv_eq_one_div]
  exact le_trans hexp (le_of_eq this)

theorem qLo_le_qHi_of_largeH
    (L A B r d H : ℝ)
    (hL : 0 < L) (hB : 0 < B) (hLB : L < B) (hBA : B < A) (hrd : r < d)
    (hH2A : 2 * A ≤ H)
    (hHexp : L + Real.log (max (2 * kappa L A B) 1) / (d - r) + 1 ≤ H) :
    qLo L H A r ≤ qHi L H B d := by
  have hA : 0 < A := lt_trans hB hBA
  have hAH : A < H := lt_of_lt_of_le (by nlinarith : A < 2 * A) hH2A
  have hH : 0 < H := lt_trans hA hAH
  have hBH : B < H := lt_trans hBA hAH
  have hAL : L < A := lt_trans hLB hBA
  have hHiPos := qHi_pos L H B d hL hLB hBH
  have hratio := oddsRatio_eq L H A B r d hH hAH hBH hL hAL hLB
  have hfrac := frac_le_two H A B hB.le hBA hH2A
  have hexp := exp_decay_bound L A B r d H hrd hHexp
  have hκpos : 0 < kappa L A B :=
    div_pos (sub_pos.mpr hAL) (sub_pos.mpr hLB)
  have hprod :
      kappa L A B * ((H - B) / (H - A)) * exp ((H - L) * (r - d)) ≤ 1 := by
    have hstep1 :
        kappa L A B * ((H - B) / (H - A)) * exp ((H - L) * (r - d)) ≤
          kappa L A B * 2 * exp ((H - L) * (r - d)) := by
      have hnn : 0 ≤ kappa L A B * exp ((H - L) * (r - d)) := by positivity
      calc
        kappa L A B * ((H - B) / (H - A)) * exp ((H - L) * (r - d))
            = (kappa L A B * exp ((H - L) * (r - d))) * ((H - B) / (H - A)) := by
              ring
        _ ≤ (kappa L A B * exp ((H - L) * (r - d))) * 2 :=
              mul_le_mul_of_nonneg_left hfrac hnn
        _ = kappa L A B * 2 * exp ((H - L) * (r - d)) := by ring
    refine le_trans hstep1 ?_
    have hstep2 :
        kappa L A B * 2 * exp ((H - L) * (r - d)) ≤
          kappa L A B * 2 * (1 / max (2 * kappa L A B) 1) :=
      mul_le_mul_of_nonneg_left hexp (by positivity)
    refine le_trans hstep2 ?_
    have hden : 0 < max (2 * kappa L A B) 1 :=
      lt_of_lt_of_le zero_lt_one (le_max_right _ _)
    have h2κ : 2 * kappa L A B ≤ max (2 * kappa L A B) 1 := le_max_left _ _
    calc
      kappa L A B * 2 * (1 / max (2 * kappa L A B) 1)
          = (2 * kappa L A B) / max (2 * kappa L A B) 1 := by ring
      _ ≤ 1 := (div_le_one hden).mpr h2κ
  have : qLo L H A r / qHi L H B d ≤ 1 := by
    rw [hratio]
    simpa [kappa] using hprod
  exact (div_le_one hHiPos).mp this

/-- Constructive feasibility with prescribed low rate `L ∈ (0,B)`. -/
theorem exists_twoPoint_certificate
    (r d A B L : ℝ)
    (hr : 0 < r) (hrd : r < d) (hB : 0 < B) (hBA : B < A)
    (hL : 0 < L) (hLB : L < B) :
    ∃ c : TwoPointCertificate r d A B, c.L = L := by
  let H := largeH L A B r d
  have hA : 0 < A := lt_trans hB hBA
  have hAH : A < H := largeH_gt_A L A B r d hA
  have hH2A : 2 * A ≤ H := largeH_ge_two_A L A B r d
  have hHexp : L + Real.log (max (2 * kappa L A B) 1) / (d - r) + 1 ≤ H :=
    le_max_right _ _
  have hcompat :=
    qLo_le_qHi_of_largeH L A B r d H hL hB hLB hBA hrd hH2A hHexp
  let q := (qLo L H A r + qHi L H B d) / 2
  have hAL : L < A := lt_trans hLB hBA
  have hBH : B < H := lt_trans hBA hAH
  have hq : 0 < q := by
    have h1 := qLo_pos L H A r hL hAL hAH
    have h2 := qHi_pos L H B d hL hLB hBH
    positivity
  have hLo : qLo L H A r ≤ q := by
    change qLo L H A r ≤ (qLo L H A r + qHi L H B d) / 2
    linarith [hcompat]
  have hHi : q ≤ qHi L H B d := by
    change (qLo L H A r + qHi L H B d) / 2 ≤ qHi L H B d
    linarith [hcompat]
  refine ⟨{
    L := L, H := H, q := q
    hL := hL, hLB := hLB, hBA := hBA, hAH := hAH
    hq := hq, hLo := hLo, hHi := hHi
  }, rfl⟩

/-- The finite-sample admissible class is nonempty. -/
theorem admissible_nonempty
    (r d A B : ℝ)
    (hr : 0 < r) (hrd : r < d) (hB : 0 < B) (hBA : B < A) :
    ∃ L H q : ℝ, 0 < L ∧ L < B ∧ B < A ∧ A < H ∧ 0 < q ∧
      A ≤ twoPointWeight L H q r ∧ twoPointWeight L H q d ≤ B := by
  let L := B / 2
  have hL : 0 < L := half_pos hB
  have hLB : L < B := half_lt_self hB
  obtain ⟨c, _⟩ := exists_twoPoint_certificate r d A B L hr hrd hB hBA hL hLB
  exact ⟨c.L, c.H, c.q, c.hL, c.hLB, c.hBA, c.hAH, c.hq,
    certificate_satisfies_inactive c, certificate_satisfies_active c⟩

/-! ## Normalized probability-measure interpretation

Odds `q > 0` encode a two-point probability measure on `{L,H}` with masses
`q/(1+q)` at `H` and `1/(1+q)` at `L`. Feasibility witnesses are therefore
actual proper priors on positive rates, not unnormalized weights.
-/

/-- High-rate mass of the two-point prior with odds `q`. -/
noncomputable def twoPointMassHigh (q : ℝ) : ℝ := q / (1 + q)

/-- Low-rate mass of the two-point prior with odds `q`. -/
noncomputable def twoPointMassLow (q : ℝ) : ℝ := 1 / (1 + q)

theorem twoPointMasses_nonneg (q : ℝ) (hq : 0 < q) :
    0 ≤ twoPointMassHigh q ∧ 0 ≤ twoPointMassLow q := by
  have hden : 0 < 1 + q := by linarith
  exact ⟨div_nonneg hq.le hden.le, div_nonneg zero_le_one hden.le⟩

theorem twoPointMasses_sum_one (q : ℝ) (hq : 0 ≤ q) :
    twoPointMassHigh q + twoPointMassLow q = 1 := by
  have hden : 1 + q ≠ 0 := by linarith
  simp only [twoPointMassHigh, twoPointMassLow]
  field_simp [hden]
  ring

/-- Every feasibility certificate induces a normalized two-point prior on
`{L,H} ⊂ (0,∞)`. -/
theorem certificate_induces_normalized_prior
    {r d A B : ℝ} (c : TwoPointCertificate r d A B) :
    0 < c.L ∧ 0 < c.H ∧
      0 ≤ twoPointMassHigh c.q ∧ 0 ≤ twoPointMassLow c.q ∧
      twoPointMassHigh c.q + twoPointMassLow c.q = 1 := by
  have hH : 0 < c.H :=
    lt_trans (lt_trans (lt_trans c.hL c.hLB) c.hBA) c.hAH
  have hnn := twoPointMasses_nonneg c.q c.hq
  exact ⟨c.hL, hH, hnn.1, hnn.2, twoPointMasses_sum_one c.q c.hq.le⟩

/-- Finite-sample feasibility is witnessed by a proper normalized prior;
this does **not** by itself establish asymptotic oracle learning. -/
theorem admissible_nonempty_normalized
    (r d A B : ℝ)
    (hr : 0 < r) (hrd : r < d) (hB : 0 < B) (hBA : B < A) :
    ∃ L H q : ℝ, 0 < L ∧ 0 < H ∧ 0 < q ∧
      twoPointMassHigh q + twoPointMassLow q = 1 ∧
      A ≤ twoPointWeight L H q r ∧ twoPointWeight L H q d ≤ B := by
  let L := B / 2
  have hL : 0 < L := half_pos hB
  have hLB : L < B := half_lt_self hB
  obtain ⟨c, _⟩ := exists_twoPoint_certificate r d A B L hr hrd hB hBA hL hLB
  have hnorm := certificate_induces_normalized_prior c
  exact ⟨c.L, c.H, c.q, c.hL, hnorm.2.1, c.hq, hnorm.2.2.2.2,
    certificate_satisfies_inactive c, certificate_satisfies_active c⟩

end GlmOracle.PriorFeasibility
