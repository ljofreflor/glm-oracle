/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import LeanWikiLib.Analysis.LaplaceTransform.Weight
import LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
import Mathlib.Analysis.Complex.ExponentialBounds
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
open LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
open Real Set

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

/-! ## Near-gap certificates and tilted-odds obstruction

The inactive odds threshold alone forces
`q H / L ≥ ((A−L)/(H−A)) exp((H−L) r)`, minimized (over `H>A`) at
`H = A + 1/r` with value `(A−L) r e exp((A−L) r)`. Combined with `L < B`,
every two-point certificate satisfies
`q H / L > (A−B) r e exp((A−B) r)`. On oracle scales this exceeds `1/4`,
so the controlled-odds tilted EmWeight hypothesis is empty there.

The near-gap high rate `H = A + 1/r` remains a feasible constructive
alternative to `largeH` (when the odds interval is nonempty), and yields
the sharp inactive weight increment `|φ(τ)−φ(0)| ≤ H−A` on `[0,r]`.
-/

/-- Algebraic identity for the inactive tilted-odds threshold. -/
theorem qLo_mul_H_div_L
    (L H A r : ℝ) (hL : 0 < L) (hAL : L < A) (hAH : A < H) :
    qLo L H A r * H / L = (A - L) / (H - A) * exp ((H - L) * r) := by
  have hH : 0 < H := lt_trans (lt_trans hL hAL) hAH
  have hHA : 0 < H - A := sub_pos.mpr hAH
  have hAL' : 0 < A - L := sub_pos.mpr hAL
  simp only [qLo]
  field_simp [hL.ne', hH.ne', hHA.ne', hAL'.ne']

/-- `e^x / x ≥ e` for `x > 0` (minimum at `x = 1`). -/
theorem exp_div_self_ge_e (x : ℝ) (hx : 0 < x) : Real.exp 1 ≤ exp x / x := by
  have hxne : x ≠ 0 := hx.ne'
  have h : x ≤ exp (x - 1) := by
    have := Real.add_one_le_exp (x - 1)
    linarith
  have : Real.exp 1 * x ≤ exp x := by
    calc
      Real.exp 1 * x ≤ Real.exp 1 * exp (x - 1) :=
        mul_le_mul_of_nonneg_left h (exp_pos _).le
      _ = exp (1 + (x - 1)) := by rw [← exp_add]
      _ = exp x := by ring_nf
  exact (le_div_iff₀ hx).mpr this

/-- Near-gap lower envelope of the inactive tilted-odds threshold. -/
theorem qLo_mul_H_div_L_ge_nearGap
    (L H A r : ℝ) (hL : 0 < L) (hAL : L < A) (hAH : A < H) (hr : 0 < r) :
    (A - L) * r * Real.exp 1 * exp ((A - L) * r) ≤
      qLo L H A r * H / L := by
  have hδ : 0 < H - A := sub_pos.mpr hAH
  have hc : 0 < A - L := sub_pos.mpr hAL
  have hy : 0 < (H - A) * r := mul_pos hδ hr
  have hid := qLo_mul_H_div_L L H A r hL hAL hAH
  have hrew :
      (A - L) / (H - A) * exp ((H - L) * r) =
        (A - L) * r * exp ((A - L) * r) * (exp ((H - A) * r) / ((H - A) * r)) := by
    have : (H - L) * r = (A - L) * r + (H - A) * r := by ring
    rw [this, exp_add]
    field_simp [hδ.ne', hr.ne', hy.ne']
  have hmin := exp_div_self_ge_e ((H - A) * r) hy
  have hnn : 0 ≤ (A - L) * r * exp ((A - L) * r) := by positivity
  calc
    (A - L) * r * Real.exp 1 * exp ((A - L) * r)
        = (A - L) * r * exp ((A - L) * r) * Real.exp 1 := by ring
    _ ≤ (A - L) * r * exp ((A - L) * r) *
          (exp ((H - A) * r) / ((H - A) * r)) :=
        mul_le_mul_of_nonneg_left hmin hnn
    _ = (A - L) / (H - A) * exp ((H - L) * r) := by rw [← hrew]
    _ = qLo L H A r * H / L := hid.symm

/-- `x ↦ x eˣ` is strictly increasing on `(0,∞)`. -/
theorem mul_exp_strictMonoOn_Ioi :
    StrictMonoOn (fun x : ℝ => x * exp x) (Ioi 0) := by
  intro u _hu v hv huv
  have hv0 : 0 < v := hv
  exact lt_trans
    (mul_lt_mul_of_pos_right huv (exp_pos _))
    (mul_lt_mul_of_pos_left (exp_lt_exp.mpr huv) hv0)

/-- Every two-point certificate has tilted odds above the oracle separation
envelope `(A−B) r e exp((A−B) r)`. -/
theorem tiltedOdds_gt_sep_envelope
    {r d A B : ℝ} (c : TwoPointCertificate r d A B) (hr : 0 < r) :
    (A - B) * r * Real.exp 1 * exp ((A - B) * r) < c.q * c.H / c.L := by
  have hAL : c.L < A := lt_trans c.hLB c.hBA
  have hH : 0 < c.H := lt_trans (lt_trans (lt_trans c.hL c.hLB) c.hBA) c.hAH
  have hbase :=
    qLo_mul_H_div_L_ge_nearGap c.L c.H A r c.hL hAL c.hAH hr
  have hc : 0 < A - c.L := sub_pos.mpr hAL
  have hsep : 0 < A - B := sub_pos.mpr c.hBA
  have hstrict : A - B < A - c.L := by linarith [c.hLB]
  have hu : 0 < (A - B) * r := mul_pos hsep hr
  have hv : 0 < (A - c.L) * r := mul_pos hc hr
  have huv : (A - B) * r < (A - c.L) * r :=
    mul_lt_mul_of_pos_right hstrict hr
  have hmul_exp := mul_exp_strictMonoOn_Ioi hu hv huv
  have hf_mono :
      (A - B) * r * Real.exp 1 * exp ((A - B) * r) <
        (A - c.L) * r * Real.exp 1 * exp ((A - c.L) * r) := by
    have : (A - B) * r * exp ((A - B) * r) <
        (A - c.L) * r * exp ((A - c.L) * r) := hmul_exp
    have he : 0 < Real.exp 1 := exp_pos _
    nlinarith
  have hcmp :
      qLo c.L c.H A r * c.H / c.L ≤ c.q * c.H / c.L := by
    have hnn : 0 ≤ c.H / c.L := div_nonneg hH.le c.hL.le
    have := mul_le_mul_of_nonneg_right c.hLo hnn
    convert this using 1 <;> ring
  exact lt_of_lt_of_le (lt_of_lt_of_le hf_mono hbase) hcmp

/-- Near-gap high rate maximizing the inactive envelope. -/
noncomputable def nearGapH (A r : ℝ) : ℝ := A + 1 / r

theorem nearGapH_gt_A (A r : ℝ) (hr : 0 < r) : A < nearGapH A r := by
  dsimp [nearGapH]
  have : 0 < 1 / r := one_div_pos.mpr hr
  linarith

/-- Inactive increment on `[0, τ]` under `A ≤ φ(r)` and `φ ≤ H`. -/
theorem twoPointWeight_diff_le_near_gap
    (L H q A r τ : ℝ) (hL : 0 < L) (hLH : L < H) (hq : 0 < q)
    (hr : 0 ≤ r) (hτ : 0 ≤ τ) (hτr : τ ≤ r)
    (hA : A ≤ twoPointWeight L H q r)
    (hAH : A ≤ H) :
    |twoPointWeight L H q τ - twoPointWeight L H q 0| ≤ H - A := by
  have hanti := twoPointWeight_anti L H q hL hLH hq
  have hφ0_le : twoPointWeight L H q 0 ≤ H :=
    twoPointWeight_le_max L H q 0 hL hLH.le hq
  have hφτ_le_0 : twoPointWeight L H q τ ≤ twoPointWeight L H q 0 :=
    hanti hτ
  have hφr_le_τ : twoPointWeight L H q r ≤ twoPointWeight L H q τ :=
    hanti hτr
  have hdrop : twoPointWeight L H q 0 - twoPointWeight L H q τ ≤ H - A := by
    have : twoPointWeight L H q 0 - twoPointWeight L H q τ ≤
        H - twoPointWeight L H q r := by
      linarith [hφ0_le, hφr_le_τ]
    exact le_trans this (by linarith [hA])
  have habs :
      |twoPointWeight L H q τ - twoPointWeight L H q 0| =
        twoPointWeight L H q 0 - twoPointWeight L H q τ := by
    rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hφτ_le_0)]
  exact habs ▸ hdrop

/-- Controlled-odds EmWeight hypothesis is incompatible with a separation
envelope of at least `1/4`. -/
theorem not_tiltedOdds_le_quarter_of_sep_envelope
    {r d A B : ℝ} (c : TwoPointCertificate r d A B) (hr : 0 < r)
    (henv : (1 : ℝ) / 4 ≤
      (A - B) * r * Real.exp 1 * exp ((A - B) * r)) :
    ¬ (c.q * c.H / c.L ≤ 1 / 4) := by
  intro hsmall
  have hgt := tiltedOdds_gt_sep_envelope c hr
  linarith

/-- Near-gap gap identity: `H − A = 1/r`. -/
theorem nearGapH_sub_A (A r : ℝ) (hr : r ≠ 0) :
    nearGapH A r - A = 1 / r := by
  simp [nearGapH, hr]

/-- Certificate weight increment on `[0,r]` is at most the near-gap size
whenever the mixer meets the inactive target and uses the near-gap high rate. -/
theorem twoPointWeight_diff_le_nearGapH
    (L A q r τ : ℝ) (hL : 0 < L) (hq : 0 < q) (hr : 0 < r)
    (hτ : 0 ≤ τ) (hτr : τ ≤ r) (hLA : L < A)
    (hA : A ≤ twoPointWeight L (nearGapH A r) q r) :
    |twoPointWeight L (nearGapH A r) q τ -
        twoPointWeight L (nearGapH A r) q 0| ≤ 1 / r := by
  have hAH := nearGapH_gt_A A r hr
  have hLH : L < nearGapH A r := lt_trans hLA hAH
  have hdiff :=
    twoPointWeight_diff_le_near_gap L (nearGapH A r) q A r τ hL hLH hq
      hr.le hτ hτr hA hAH.le
  simpa [nearGapH_sub_A A r hr.ne'] using hdiff

/-- Diameter bound: `|φ(t₁)−φ(t₂)| ≤ H−L`. -/
theorem twoPointWeight_diff_le_gap
    (L H q t1 t2 : ℝ) (hL : 0 < L) (hLH : L ≤ H) (hq : 0 < q) :
    |twoPointWeight L H q t1 - twoPointWeight L H q t2| ≤ H - L := by
  have h1 := twoPointWeight_le_max L H q t1 hL hLH hq
  have h2 := twoPointWeight_ge_min L H q t1 hL hLH hq
  have h3 := twoPointWeight_le_max L H q t2 hL hLH hq
  have h4 := twoPointWeight_ge_min L H q t2 hL hLH hq
  exact abs_sub_le_iff.mpr ⟨by linarith, by linarith⟩

/-! ## Near-gap constructive feasibility (`H = A + 1/r`) -/

/-- Explicit near-gap odds ratio with `L = B/2`, `d = 2 r`. -/
theorem nearGap_qLo_div_qHi
    (A B r : ℝ) (hB : 0 < B) (hBA : B < A) (hr : 0 < r) :
    qLo (B / 2) (nearGapH A r) A r / qHi (B / 2) (nearGapH A r) B (2 * r) =
      (2 * (A / B) - 1) * ((A / B - 1) * (B * r) + 1) *
        Real.exp (-(1 + (A / B - 1 / 2) * (B * r))) := by
  set L := B / 2
  set H := nearGapH A r
  set d := (2 : ℝ) * r
  have hL : 0 < L := half_pos hB
  have hLB : L < B := half_lt_self hB
  have hAL : L < A := lt_trans hLB hBA
  have hAH : A < H := nearGapH_gt_A A r hr
  have hBH : B < H := lt_trans hBA hAH
  have hH : 0 < H := lt_trans (lt_trans hL hAL) hAH
  have hBne : (B : ℝ) ≠ 0 := hB.ne'
  have hrne : r ≠ 0 := hr.ne'
  have h1 : (A - B / 2) / (B / 2) = 2 * (A / B) - 1 := by
    field_simp [hBne]
  have h2 : (A - B + 1 / r) / (1 / r) = (A / B - 1) * (B * r) + 1 := by
    field_simp [hBne, hrne]
  have h3 :
      exp ((A - B / 2 + 1 / r) * (-r)) =
        Real.exp (-(1 + (A / B - 1 / 2) * (B * r))) := by
    have : (A - B / 2 + 1 / r) * r = 1 + (A / B - 1 / 2) * (B * r) := by
      field_simp [hBne, hrne]; ring
    rw [show (A - B / 2 + 1 / r) * (-r) = -((A - B / 2 + 1 / r) * r) by ring,
      this, exp_neg]
  calc
    qLo L H A r / qHi L H B d
        = ((A - L) / (B - L)) * ((H - B) / (H - A)) *
            exp ((H - L) * (r - d)) :=
          oddsRatio_eq L H A B r d hH hAH hBH hL hAL hLB
    _ = ((A - B / 2) / (B / 2)) * ((A - B + 1 / r) / (1 / r)) *
            exp ((A - B / 2 + 1 / r) * (-r)) := by
          simp [L, H, d, nearGapH]
          ring_nf
    _ = (2 * (A / B) - 1) * ((A / B - 1) * (B * r) + 1) *
            Real.exp (-(1 + (A / B - 1 / 2) * (B * r))) := by
          rw [h1, h2, h3]

/-- Corner value of the near-gap odds ratio is `< 1`. -/
theorem nearGap_corner_ratio_lt_one :
    (3 : ℝ) * (2 * Real.log 2 + 1) *
      Real.exp (-(1 + (3 / 2) * (2 * Real.log 2))) < 1 := by
  have he : (2 : ℝ) < Real.exp 1 := Real.exp_one_gt_two
  have hlog : Real.log 2 < 1 :=
    (Real.log_lt_iff_lt_exp (by norm_num : (0 : ℝ) < 2)).mpr he
  have hsimp :
      (3 : ℝ) * (2 * Real.log 2 + 1) *
          Real.exp (-(1 + (3 / 2) * (2 * Real.log 2))) =
        (3 * (2 * Real.log 2 + 1)) / (Real.exp 1 * 8) := by
    have htriple : (3 / 2 : ℝ) * (2 * Real.log 2) = 3 * Real.log 2 := by ring
    rw [htriple]
    have h8 : Real.exp (-(3 * Real.log 2)) = (1 : ℝ) / 8 := by
      have hpos8 : Real.exp (3 * Real.log 2) = (8 : ℝ) := by
        calc
          Real.exp (3 * Real.log 2)
              = Real.exp (Real.log ((2 : ℝ) ^ (3 : ℕ))) := by
                rw [Real.log_pow]; norm_num
          _ = (2 : ℝ) ^ (3 : ℕ) := Real.exp_log (by norm_num)
          _ = 8 := by norm_num
      rw [Real.exp_neg, hpos8]; norm_num
    have : Real.exp (-(1 + 3 * Real.log 2)) =
        (Real.exp 1)⁻¹ * (1 / 8) := by
      rw [show -(1 + 3 * Real.log 2) = -1 + -(3 * Real.log 2) by ring,
        exp_add, Real.exp_neg, h8]
    rw [this]
    field_simp
  rw [hsimp]
  have hpos : 0 < Real.exp 1 * 8 := by positivity
  have : 3 * (2 * Real.log 2 + 1) / (Real.exp 1 * 8) < (9 : ℝ) / 16 := by
    rw [div_lt_div_iff₀ hpos (by norm_num)]
    nlinarith [hlog, he]
  exact lt_trans this (by norm_num)

/-- For `u ≥ 2 log 2`, `u²/(u+1) ≥ 2/3`. -/
theorem nearGap_u_sq_div_ge
    (u : ℝ) (hu : 2 * Real.log 2 ≤ u) :
    (2 : ℝ) / 3 ≤ u ^ 2 / (u + 1) := by
  have hu0 : 0 < u :=
    lt_of_lt_of_le
      (mul_pos (by norm_num) (Real.log_pos (by norm_num : (1 : ℝ) < 2))) hu
  have hden : 0 < u + 1 := by linarith
  rw [le_div_iff₀ hden]
  have hlo : (69 / 100 : ℝ) < Real.log 2 :=
    lt_trans (by norm_num) Real.log_two_gt_d9
  have hcorner :
      (2 / 3 : ℝ) * (2 * Real.log 2 + 1) ≤ (2 * Real.log 2) ^ 2 := by
    nlinarith [hlo]
  have hΔ : 0 ≤ u - 2 * Real.log 2 := sub_nonneg.mpr hu
  have hfac : (2 / 3 : ℝ) ≤ u + 2 * Real.log 2 := by
    nlinarith [hu0, Real.log_pos (by norm_num : (1 : ℝ) < 2)]
  -- `(u-u₀)(u+u₀) ≥ (u-u₀)(2/3)` and corner nonneg ⇒ claim
  have :
      (2 / 3) * (u + 1) - (2 / 3) * (2 * Real.log 2 + 1) ≤
        u ^ 2 - (2 * Real.log 2) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hfac hΔ
    nlinarith [this, sq_nonneg (u - 2 * Real.log 2)]
  nlinarith [hcorner, this]

/-- Log-κ derivative of the near-gap odds ratio is ≤ 0 for `κ≥2`, `u≥2 log 2`. -/
theorem nearGap_odds_ratio_dlog_nonpos
    (κ u : ℝ) (hκ : 2 ≤ κ) (hu : 2 * Real.log 2 ≤ u) :
    (2 : ℝ) / (2 * κ - 1) - (κ - 1) * u ^ 2 / ((κ - 1) * u + 1) ≤ 0 := by
  have hκ1 : 1 ≤ κ - 1 := by linarith
  have hu0 : 0 ≤ u :=
    le_trans (mul_nonneg (by norm_num) (Real.log_nonneg (by norm_num))) hu
  have hden1 : 0 < 2 * κ - 1 := by linarith
  have hden2 : 0 < (κ - 1) * u + 1 := by nlinarith
  have hleft : (2 : ℝ) / (2 * κ - 1) ≤ 2 / 3 := by
    rw [div_le_div_iff₀ hden1 (by norm_num : (0 : ℝ) < 3)]
    nlinarith [hκ]
  have hmid : (2 : ℝ) / 3 ≤ u ^ 2 / (u + 1) := nearGap_u_sq_div_ge u hu
  have hright : u ^ 2 / (u + 1) ≤ (κ - 1) * u ^ 2 / ((κ - 1) * u + 1) := by
    have hden' : 0 < u + 1 := by linarith [hu0]
    rw [div_le_div_iff₀ hden' hden2]
    nlinarith [hκ1, hu0, sq_nonneg u]
  linarith

/-- The near-gap odds-ratio map is ≤ its `κ=2` specialization. -/
theorem nearGap_odds_ratio_le_kappa_two
    (κ u : ℝ) (hκ : 2 ≤ κ) (hu : 2 * Real.log 2 ≤ u) :
    (2 * κ - 1) * ((κ - 1) * u + 1) * Real.exp (-(1 + (κ - 1 / 2) * u)) ≤
      (3 : ℝ) * (u + 1) * Real.exp (-(1 + (3 / 2) * u)) := by
  set a := κ - 2
  have ha : 0 ≤ a := by dsimp [a]; linarith
  have hu0 : 0 ≤ u :=
    le_trans (mul_nonneg (by norm_num) (Real.log_nonneg (by norm_num))) hu
  have hden : 0 < u + 1 := by linarith
  set v := u / (u + 1)
  have hv : 0 ≤ v := div_nonneg hu0 hden.le
  have hκa : κ = a + 2 := by dsimp [a]; ring
  have hexp :
      Real.exp (-(1 + (κ - 1 / 2) * u)) =
        Real.exp (-(1 + (3 / 2) * u)) * Real.exp (-a * u) := by
    rw [← exp_add]
    congr 1
    rw [hκa]; ring
  have h1 : (2 * κ - 1) / 3 = 1 + (2 * a) / 3 := by rw [hκa]; ring
  have h2 : ((κ - 1) * u + 1) / (u + 1) = 1 + a * v := by
    rw [hκa]
    dsimp [v]
    field_simp [hden.ne']; ring
  have hrew :
      (2 * κ - 1) * ((κ - 1) * u + 1) * Real.exp (-(1 + (κ - 1 / 2) * u)) /
          ((3 : ℝ) * (u + 1) * Real.exp (-(1 + (3 / 2) * u))) =
        (1 + (2 * a) / 3) * (1 + a * v) * Real.exp (-a * u) := by
    rw [hexp]
    have h3ne : (3 : ℝ) ≠ 0 := by norm_num
    have hexpne : Real.exp (-(1 + (3 / 2) * u)) ≠ 0 := (exp_pos _).ne'
    calc
      (2 * κ - 1) * ((κ - 1) * u + 1) *
            (Real.exp (-(1 + (3 / 2) * u)) * Real.exp (-a * u)) /
          ((3 : ℝ) * (u + 1) * Real.exp (-(1 + (3 / 2) * u)))
          = ((2 * κ - 1) / 3) * (((κ - 1) * u + 1) / (u + 1)) *
              Real.exp (-a * u) := by
            field_simp [hden.ne', h3ne, hexpne]
      _ = (1 + (2 * a) / 3) * (1 + a * v) * Real.exp (-a * u) := by
            rw [h1, h2]
  have hbound :
      (1 + (2 * a) / 3) * (1 + a * v) * Real.exp (-a * u) ≤ 1 := by
    have h1e : 1 + (2 * a) / 3 ≤ Real.exp ((2 * a) / 3) := by
      simpa [add_comm] using Real.add_one_le_exp ((2 * a) / 3)
    have h2e : 1 + a * v ≤ Real.exp (a * v) := by
      simpa [add_comm] using Real.add_one_le_exp (a * v)
    have hmul :
        (1 + (2 * a) / 3) * (1 + a * v) ≤
          Real.exp ((2 * a) / 3) * Real.exp (a * v) :=
      mul_le_mul h1e h2e (by nlinarith [ha, hv]) (exp_pos _).le
    have hle :
        (1 + (2 * a) / 3) * (1 + a * v) * Real.exp (-a * u) ≤
          Real.exp ((2 * a) / 3 + a * v - a * u) := by
      calc
        _ ≤ Real.exp ((2 * a) / 3) * Real.exp (a * v) * Real.exp (-a * u) :=
          mul_le_mul_of_nonneg_right hmul (exp_pos _).le
        _ = Real.exp ((2 * a) / 3 + a * v + (-a * u)) := by
            rw [← exp_add, ← exp_add]
        _ = Real.exp ((2 * a) / 3 + a * v - a * u) := by ring_nf
    refine le_trans hle ?_
    have huv : (2 : ℝ) / 3 ≤ u - v := by
      have h := nearGap_u_sq_div_ge u hu
      have hid : u - u / (u + 1) = u ^ 2 / (u + 1) := by
        field_simp [hden.ne']; ring
      dsimp [v]
      nlinarith [h, hid]
    have harg : (2 * a) / 3 + a * v - a * u ≤ 0 := by nlinarith [ha, huv]
    exact exp_le_one_iff.mpr harg
  have hpos : 0 < (3 : ℝ) * (u + 1) * Real.exp (-(1 + (3 / 2) * u)) := by
    positivity
  have hdiv :
      (2 * κ - 1) * ((κ - 1) * u + 1) * Real.exp (-(1 + (κ - 1 / 2) * u)) /
        ((3 : ℝ) * (u + 1) * Real.exp (-(1 + (3 / 2) * u))) ≤ 1 := by
    rw [hrew]; exact hbound
  exact (div_le_one hpos).mp hdiv

/-- `κ=2` near-gap odds ratio is antitone in `u ≥ 0`. -/
theorem nearGap_odds_ratio_kappa_two_antitone
    (u₁ u₂ : ℝ) (hu1 : 0 ≤ u₁) (hu : u₁ ≤ u₂) :
    (3 : ℝ) * (u₂ + 1) * Real.exp (-(1 + (3 / 2) * u₂)) ≤
      (3 : ℝ) * (u₁ + 1) * Real.exp (-(1 + (3 / 2) * u₁)) := by
  have hden : 0 < u₁ + 1 := by linarith
  have hfac :
      (u₂ + 1) * Real.exp (-(3 / 2) * u₂) ≤
        (u₁ + 1) * Real.exp (-(3 / 2) * u₁) := by
    have hratio : (u₂ + 1) / (u₁ + 1) ≤ Real.exp ((3 / 2) * (u₂ - u₁)) := by
      have hsplit : (u₂ + 1) / (u₁ + 1) = 1 + (u₂ - u₁) / (u₁ + 1) := by
        field_simp [hden.ne']; ring
      rw [hsplit]
      have hstep1 : 1 + (u₂ - u₁) / (u₁ + 1) ≤ 1 + (u₂ - u₁) := by
        have : (u₂ - u₁) / (u₁ + 1) ≤ u₂ - u₁ := by
          rw [div_le_iff₀ hden]
          nlinarith [hu, hu1]
        linarith
      have hstep2 : 1 + (u₂ - u₁) ≤ Real.exp (u₂ - u₁) := by
        simpa [add_comm] using Real.add_one_le_exp (u₂ - u₁)
      have hstep3 : Real.exp (u₂ - u₁) ≤ Real.exp ((3 / 2) * (u₂ - u₁)) :=
        exp_le_exp.mpr (by nlinarith [hu])
      exact le_trans (le_trans hstep1 hstep2) hstep3
    calc
      (u₂ + 1) * Real.exp (-(3 / 2) * u₂)
          = ((u₂ + 1) / (u₁ + 1)) * (u₁ + 1) * Real.exp (-(3 / 2) * u₂) := by
            field_simp [hden.ne']
      _ ≤ Real.exp ((3 / 2) * (u₂ - u₁)) * (u₁ + 1) *
            Real.exp (-(3 / 2) * u₂) := by
          refine mul_le_mul_of_nonneg_right ?_ (exp_pos _).le
          exact mul_le_mul_of_nonneg_right hratio hden.le
      _ = (u₁ + 1) * Real.exp ((3 / 2) * (u₂ - u₁) - (3 / 2) * u₂) := by
          rw [mul_comm (Real.exp _), mul_assoc, ← exp_add]; ring_nf
      _ = (u₁ + 1) * Real.exp (-(3 / 2) * u₁) := by
          congr 1; ring
  have hrew2 : (3 : ℝ) * (u₂ + 1) * Real.exp (-(1 + (3 / 2) * u₂)) =
      (3 : ℝ) * Real.exp (-1) *
        ((u₂ + 1) * Real.exp (-(3 / 2) * u₂)) := by
    rw [show Real.exp (-(1 + (3 / 2) * u₂)) =
        Real.exp (-1) * Real.exp (-(3 / 2) * u₂) by rw [← exp_add]; ring]
    ring
  have hrew1 : (3 : ℝ) * (u₁ + 1) * Real.exp (-(1 + (3 / 2) * u₁)) =
      (3 : ℝ) * Real.exp (-1) *
        ((u₁ + 1) * Real.exp (-(3 / 2) * u₁)) := by
    rw [show Real.exp (-(1 + (3 / 2) * u₁)) =
        Real.exp (-1) * Real.exp (-(3 / 2) * u₁) by rw [← exp_add]; ring]
    ring
  rw [hrew2, hrew1]
  exact mul_le_mul_of_nonneg_left hfac (by positivity)

/-- Near-gap odds thresholds are compatible for `A/B ≥ 2` and `B r ≥ 2 log 2`. -/
theorem qLo_le_qHi_nearGap
    (A B r : ℝ) (hB : 0 < B) (hκ : 2 * B ≤ A) (hr : 0 < r)
    (hu : 2 * Real.log 2 ≤ B * r) :
    qLo (B / 2) (nearGapH A r) A r ≤
      qHi (B / 2) (nearGapH A r) B (2 * r) := by
  have hBA : B < A := lt_of_lt_of_le (by nlinarith [hB] : B < 2 * B) hκ
  have hratio := nearGap_qLo_div_qHi A B r hB hBA hr
  set κ := A / B
  set u := B * r
  have hκ' : 2 ≤ κ := by
    dsimp [κ]
    rw [le_div_iff₀ hB]
    simpa [mul_comm] using hκ
  have hu' : 2 * Real.log 2 ≤ u := hu
  have hHiPos :
      0 < qHi (B / 2) (nearGapH A r) B (2 * r) := by
    have hL : 0 < B / 2 := half_pos hB
    have hLB : B / 2 < B := half_lt_self hB
    have hAH := nearGapH_gt_A A r hr
    exact qHi_pos (B / 2) (nearGapH A r) B (2 * r) hL hLB
      (lt_trans hBA hAH)
  have hval :
      (2 * κ - 1) * ((κ - 1) * u + 1) * Real.exp (-(1 + (κ - 1 / 2) * u)) ≤
        (3 : ℝ) * (2 * Real.log 2 + 1) *
          Real.exp (-(1 + (3 / 2) * (2 * Real.log 2))) := by
    have h1 := nearGap_odds_ratio_le_kappa_two κ u hκ' hu'
    have h2 :=
      nearGap_odds_ratio_kappa_two_antitone (2 * Real.log 2) u
        (mul_nonneg (by norm_num) (Real.log_nonneg (by norm_num))) hu'
    exact le_trans h1 h2
  have hlt := nearGap_corner_ratio_lt_one
  have hle1 :
      (2 * κ - 1) * ((κ - 1) * u + 1) * Real.exp (-(1 + (κ - 1 / 2) * u)) <
        1 :=
    lt_of_le_of_lt hval hlt
  have : qLo (B / 2) (nearGapH A r) A r /
      qHi (B / 2) (nearGapH A r) B (2 * r) < 1 := by
    rw [hratio]
    dsimp [κ, u] at hle1 ⊢
    simpa [κ, u] using hle1
  exact (div_lt_one hHiPos).mp this |>.le

/-- Constructive near-gap two-point certificate. -/
noncomputable def mkNearGapCertificate
    (r A B : ℝ) (hr : 0 < r) (hB : 0 < B) (hκ : 2 * B ≤ A)
    (hu : 2 * Real.log 2 ≤ B * r) :
    TwoPointCertificate r (2 * r) A B := by
  let L := B / 2
  let H := nearGapH A r
  let d := (2 : ℝ) * r
  have hL : 0 < L := half_pos hB
  have hLB : L < B := half_lt_self hB
  have hBA : B < A := lt_of_lt_of_le (by nlinarith [hB] : B < 2 * B) hκ
  have hAH : A < H := nearGapH_gt_A A r hr
  have hrd : r < d := by dsimp [d]; linarith
  have hcompat := qLo_le_qHi_nearGap A B r hB hκ hr hu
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
  exact
    { L := L, H := H, q := q
      hL := hL, hLB := hLB, hBA := hBA, hAH := hAH
      hq := hq, hLo := hLo, hHi := hHi }

/-- Near-gap certificates meet the EmWeight structural hypotheses. -/
theorem mkNearGapCertificate_emWeightHyps
    (r A B : ℝ) (hr : 0 < r) (hB : 0 < B) (hκ : 2 * B ≤ A)
    (hu : 2 * Real.log 2 ≤ B * r) :
    let c := mkNearGapCertificate r A B hr hB hκ hu
    A ≤ twoPointWeight c.L c.H c.q r ∧
      A ≤ twoPointWeight c.L c.H c.q 0 ∧
        c.H ≤ A + 1 / r := by
  intro c
  change
      A ≤ twoPointWeight c.L c.H c.q r ∧
        A ≤ twoPointWeight c.L c.H c.q 0 ∧ c.H ≤ A + 1 / r
  have hinact := certificate_satisfies_inactive c
  have hanti :=
    twoPointWeight_anti c.L c.H c.q c.hL (lt_trans c.hLB (lt_trans c.hBA c.hAH)) c.hq
  refine ⟨hinact, le_trans hinact (hanti hr.le), ?_⟩
  -- `c.H = nearGapH A r = A + 1/r`
  show c.H ≤ A + 1 / r
  simp [c, mkNearGapCertificate, nearGapH]

end GlmOracle.PriorFeasibility
