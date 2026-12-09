/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.EmCouple
import GlmOracle.EmWeightLearnedGemCouple
import Mathlib.Tactic

/-!
# ECM couple at data-learned near-gap hypers

Specialize the fixed-shape `EmCouple` Lipschitz / contraction package to
mixer hyperparameters produced by `learnNearGapHyper` (and, pathwise on
`pilotMax ≤ t`, by the collapse of `learnHyper` to universal scales).

This is still a frozen-θ ECM lag couple: `(β,t)` updates under a
pilot-learned but then held-fixed `(L,H,q)`. Fully joint `(β,θ)` adaptation
remains open.
-/

namespace GlmOracle.EmCoupleLearned

open GlmOracle.EmCouple
open GlmOracle.EmWeightLearnedGemCouple
open GlmOracle.DataDrivenLearning
open GlmOracle.DataDrivenScales
open GlmOracle.PriorFeasibility
open GlmOracle.ConcreteLearning
open LeanWikiLib.Analysis.LaplaceTransform.Weight
open LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
open Real

/-- Near-gap certificate gap identity: `H − L = A − B/2 + 1/r`. -/
theorem mkNearGapCertificate_gap_eq
    (r A B : ℝ) (hr : 0 < r) (hB : 0 < B) (hκ : 2 * B ≤ A)
    (hu : 2 * Real.log 2 ≤ B * r) :
    let c := mkNearGapCertificate r A B hr hB hκ hu
    c.H - c.L = A - B / 2 + 1 / r := by
  intro c
  simp [c, mkNearGapCertificate, nearGapH]
  ring

/-- Gap of the pilot near-gap certificate equals
`A − B/2 + 1/r` for estimated scales. -/
theorem nearGapCertFromPilots_gap_eq {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    let c := nearGapCertFromPilots n δ κ pilot hn hδ hκ hu
    let s := scalesFromPilots n δ κ pilot hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    c.H - c.L = s.A - s.B / 2 + 1 / s.r := by
  intro c s
  -- `nearGapCertFromPilots` is `mkNearGapCertificate` at those scales.
  have hAB := scalesFromPilots_nearGap_AB n δ κ pilot hn hδ hκ
  have hBr := scalesFromPilots_nearGap_Br n δ κ pilot hn hδ hκ hu
  -- Unfold both sides through the same certificate construction.
  change
      (mkNearGapCertificate s.r s.A s.B s.hr s.hB hAB hBr).H -
          (mkNearGapCertificate s.r s.A s.B s.hr s.hB hAB hBr).L =
        s.A - s.B / 2 + 1 / s.r
  simpa using mkNearGapCertificate_gap_eq s.r s.A s.B s.hr s.hB hAB hBr

/-- ECM couple Lipschitz at `learnNearGapHyper`. -/
theorem emCoupleTwoPoint_learnNearGap_lipschitz {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (s s' : ℝ × ℝ) :
    let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
    prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
        (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' := by
  intro θ
  have hL := learnNearGapHyper_L_pos n δ κ pilot hn hδ hκ hu
  have hLH := learnNearGapHyper_L_lt_H n δ κ pilot hn hδ hκ hu
  have hq := learnNearGapHyper_q_pos n δ κ pilot hn hδ hκ hu
  simpa [θ] using
    emCoupleTwoPoint_lipschitz (n : ℝ) θ.L θ.H θ.q Z
      (Nat.cast_pos.mpr hn) hL hLH hq s s'

/-- Contraction when the near-gap learned gap is small enough relative to `n`. -/
theorem emCoupleTwoPoint_learnNearGap_is_contraction {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hcontr :
      let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
      (θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) < 1) :
    let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
    ∃ K, 0 ≤ K ∧ K < 1 ∧
      ∀ s s',
        prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
            (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s') ≤
          K * prodAbs s s' := by
  intro θ
  have hL := learnNearGapHyper_L_pos n δ κ pilot hn hδ hκ hu
  have hLH := learnNearGapHyper_L_lt_H n δ κ pilot hn hδ hκ hu
  have hq := learnNearGapHyper_q_pos n δ κ pilot hn hδ hκ hu
  exact emCoupleTwoPoint_is_contraction (n : ℝ) θ.L θ.H θ.q Z
    (Nat.cast_pos.mpr hn) hL hLH hq hcontr

/-- On the pilot-max event, `learnHyper` collapses to universal scales, so the
ECM couple at learned hypers equals the universal-scale couple. -/
theorem emCoupleTwoPoint_learnHyper_eq_univ_of_pilotMax_le {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 1 < κ)
    (hle : pilotMaxAbs pilot ≤ universalNoiseScale n p δ)
    (s : ℝ × ℝ) :
    let θ := learnHyper n δ κ pilot hn hδ hκ
    let c := mkCertificate (trueScalesUniversal n p δ κ hn hδ hκ)
    emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s =
      emCoupleTwoPoint (n : ℝ) c.L c.H c.q Z s := by
  intro θ c
  have heq := learnHyper_eq_univ_of_pilotMax_le n δ κ pilot hn hδ hκ hle
  -- `learnHyper = ⟨c.L, c.H, c.q⟩` on the pilot-max event.
  have hθ : θ = ⟨c.L, c.H, c.q⟩ := by
    simpa [θ, c] using heq
  simp [emCoupleTwoPoint, hθ]

/-- ECM couple Lipschitz at `learnHyper` (large-H path). -/
theorem emCoupleTwoPoint_learnHyper_lipschitz {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 1 < κ)
    (s s' : ℝ × ℝ) :
    let θ := learnHyper n δ κ pilot hn hδ hκ
    prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
        (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' := by
  intro θ
  have hL := learnHyper_L_pos n δ κ pilot hn hδ hκ
  have hLH := learnHyper_L_lt_H n δ κ pilot hn hδ hκ
  have hq := learnHyper_q_pos n δ κ pilot hn hδ hκ
  simpa [θ] using
    emCoupleTwoPoint_lipschitz (n : ℝ) θ.L θ.H θ.q Z
      (Nat.cast_pos.mpr hn) hL hLH hq s s'

/-- Learned near-gap hypers inherit the scale gap identity. -/
theorem learnNearGapHyper_gap_eq {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
    let s := scalesFromPilots n δ κ pilot hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    θ.H - θ.L = s.A - s.B / 2 + 1 / s.r := by
  intro θ s
  simpa [θ, learnNearGapHyper] using
    nearGapCertFromPilots_gap_eq n δ κ pilot hn hδ hκ hu

/-- Frozen-θ ECM map at pilot-learned near-gap hypers. -/
noncomputable def emCoupleLearnNearGapMap {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (s : ℝ × ℝ) : ℝ × ℝ :=
  let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
  emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s

/-- Explicit scale-gap contraction criterion:
`(A − B/2 + 1/r)² < 2 n` ⇒ frozen near-gap ECM map is a contraction. -/
theorem emCoupleLearnNearGapMap_is_contraction_of_scaleGap {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hgap :
      let s := scalesFromPilots n δ κ pilot hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      (s.A - s.B / 2 + 1 / s.r) ^ 2 / (2 * (n : ℝ)) < 1) :
    ∃ K, 0 ≤ K ∧ K < 1 ∧
      ∀ s s',
        prodAbs (emCoupleLearnNearGapMap n δ κ Z pilot hn hδ hκ hu s)
            (emCoupleLearnNearGapMap n δ κ Z pilot hn hδ hκ hu s') ≤
          K * prodAbs s s' := by
  have hθgap := learnNearGapHyper_gap_eq n δ κ pilot hn hδ hκ hu
  have hcontr :
      let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
      (θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) < 1 := by
    intro θ
    simpa [θ, hθgap] using hgap
  obtain ⟨K, hK0, hK1, hLip⟩ :=
    emCoupleTwoPoint_learnNearGap_is_contraction n δ κ Z pilot hn hδ hκ hu
      hcontr
  refine ⟨K, hK0, hK1, fun s s' => ?_⟩
  simpa [emCoupleLearnNearGapMap] using hLip s s'

/-! ## Pilot Lipschitz of learned near-gap hypers

`L = B/2` is pilot-independent (universal active scale). The high rate
`H = A + 1/r` moves exactly with the inactive target `A`, hence inherits the
`scalesFromPilots_A` Lipschitz bound in `pilotMax`. This is the local
ingredient for joint adaptive `(β,θ)` Lip control off the pilot-max event.
-/

/-- Near-gap low rate depends only on the universal active scale. -/
theorem learnNearGapHyper_L_eq {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    (learnNearGapHyper n δ κ pilot hn hδ hκ hu).L =
      (n : ℝ) * universalNoiseScale n p δ / 2 := by
  simp [learnNearGapHyper, nearGapCertFromPilots, mkNearGapCertificate,
    scalesFromPilots]

theorem learnNearGapHyper_L_eq_of_pilots {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    (learnNearGapHyper n δ κ pilot hn hδ hκ hu).L =
      (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).L := by
  rw [learnNearGapHyper_L_eq, learnNearGapHyper_L_eq]

/-- Near-gap high rate is the inactive target plus `1/r`. -/
theorem learnNearGapHyper_H_eq {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    (learnNearGapHyper n δ κ pilot hn hδ hκ hu).H =
      (scalesFromPilots n δ κ pilot hn hδ
          (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)).A +
        1 / (scalesFromPilots n δ κ pilot hn hδ
          (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)).r := by
  simp [learnNearGapHyper, nearGapCertFromPilots, mkNearGapCertificate, nearGapH,
    scalesFromPilots]

/-- `|H − H'|` is controlled by the inactive-target Lipschitz bound. -/
theorem learnNearGapHyper_H_lipschitz {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    |(learnNearGapHyper n δ κ pilot hn hδ hκ hu).H -
        (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).H| ≤
      κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'| := by
  have hκ1 : 1 < κ := lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ
  set s := scalesFromPilots n δ κ pilot hn hδ hκ1
  set s' := scalesFromPilots n δ κ pilot' hn hδ hκ1
  have hA : |s.A - s'.A| ≤
      κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'| :=
    GlmOracle.DataDrivenLearning.scalesFromPilots_A_lipschitz
      n δ κ pilot pilot' hn hδ hκ1
  have hH : (learnNearGapHyper n δ κ pilot hn hδ hκ hu).H = s.A + 1 / s.r :=
    learnNearGapHyper_H_eq n δ κ pilot hn hδ hκ hu
  have hH' : (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).H = s'.A + 1 / s'.r :=
    learnNearGapHyper_H_eq n δ κ pilot' hn hδ hκ hu
  have hr : s.r = s'.r := by simp [s, s', scalesFromPilots]
  calc
    |(learnNearGapHyper n δ κ pilot hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).H|
        = |s.A + 1 / s.r - (s'.A + 1 / s'.r)| := by rw [hH, hH']
    _ = |s.A - s'.A| := by simp [hr]
    _ ≤ κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'| := hA

/-- Near-gap learned odds equal the constructive certificate odds. -/
theorem learnNearGapHyper_q_eq_cert {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    (learnNearGapHyper n δ κ pilot hn hδ hκ hu).q =
      (nearGapCertFromPilots n δ κ pilot hn hδ hκ hu).q := by
  simp [learnNearGapHyper]

/-- Local Lip of learned near-gap odds in the estimated inactive target. -/
theorem learnNearGapHyper_q_abs_sub_le_of_A_bound {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ) (A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    let s := scalesFromPilots n δ κ pilot hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let s' := scalesFromPilots n δ κ pilot' hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    2 * s.B ≤ A₀ →
      A₀ ≤ s.A → A₀ ≤ s'.A → s.A ≤ Amax → s'.A ≤ Amax →
        let L := s.B / 2
        let Klo :=
          (L * s.r * Real.exp 1) *
            (((1 + L * s.r) / (s.r * (A₀ + 1 / s.r) ^ 2)) *
                Real.exp ((Amax - L) * s.r) +
              s.r * Real.exp ((Amax - L) * s.r))
        let Khi :=
          (L * (s.B - L)) *
            ((1 / (nearGapH A₀ s.r * (nearGapH A₀ s.r - s.B))) *
                ((2 * s.r) *
                  Real.exp ((nearGapH Amax s.r - L) * (2 * s.r))) +
              Real.exp ((nearGapH Amax s.r - L) * (2 * s.r)) *
                ((nearGapH s.A s.r + nearGapH s'.A s.r - s.B) /
                  (nearGapH A₀ s.r * (nearGapH A₀ s.r - s.B)) ^ 2))
        |(learnNearGapHyper n δ κ pilot hn hδ hκ hu).q -
            (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).q| ≤
          ((Klo + Khi) / 2) * |s.A - s'.A| := by
  intro s s' hA₀ hAlo hA'lo hAhi hA'hi L Klo Khi
  have hBeq : s.B = s'.B := by simp [s, s', scalesFromPilots]
  have hreq : s.r = s'.r := by simp [s, s', scalesFromPilots]
  have hAB : 2 * s.B ≤ s.A := by
    simpa [s] using scalesFromPilots_nearGap_AB n δ κ pilot hn hδ hκ
  have hAB' : 2 * s.B ≤ s'.A := by
    have h := scalesFromPilots_nearGap_AB n δ κ pilot' hn hδ hκ
    simpa [s', hBeq] using h
  have hBr : 2 * Real.log 2 ≤ s.B * s.r := by
    simpa [s] using scalesFromPilots_nearGap_Br n δ κ pilot hn hδ hκ hu
  have hmain :=
    mkNearGapCertificate_q_abs_sub_le_of_A_bound
      s.r s.A s'.A s.B A₀ Amax s.hr s.hB hAB hAB' hBr
      hA₀ hAlo hA'lo hAhi hA'hi
  -- Learned odds agree with the certificate odds used above (q ignores proofs).
  have hq1 :
      (learnNearGapHyper n δ κ pilot hn hδ hκ hu).q =
        (mkNearGapCertificate s.r s.A s.B s.hr s.hB hAB hBr).q := by
    simp [learnNearGapHyper, nearGapCertFromPilots, s, mkNearGapCertificate]
  have hq2 :
      (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).q =
        (mkNearGapCertificate s.r s'.A s.B s.hr s.hB hAB' hBr).q := by
    simp [learnNearGapHyper, nearGapCertFromPilots, s', mkNearGapCertificate,
      hBeq, hreq]
  simpa [hq1, hq2, L, Klo, Khi] using hmain

/-- Local odds Lip through the inactive-target Lip in pilot max. -/
theorem learnNearGapHyper_q_abs_sub_le_of_pilotMax
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ) (A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    let s := scalesFromPilots n δ κ pilot hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let s' := scalesFromPilots n δ κ pilot' hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    2 * s.B ≤ A₀ →
      A₀ ≤ s.A → A₀ ≤ s'.A → s.A ≤ Amax → s'.A ≤ Amax →
        let L := s.B / 2
        let Klo :=
          (L * s.r * Real.exp 1) *
            (((1 + L * s.r) / (s.r * (A₀ + 1 / s.r) ^ 2)) *
                Real.exp ((Amax - L) * s.r) +
              s.r * Real.exp ((Amax - L) * s.r))
        let Khi :=
          (L * (s.B - L)) *
            ((1 / (nearGapH A₀ s.r * (nearGapH A₀ s.r - s.B))) *
                ((2 * s.r) *
                  Real.exp ((nearGapH Amax s.r - L) * (2 * s.r))) +
              Real.exp ((nearGapH Amax s.r - L) * (2 * s.r)) *
                ((nearGapH s.A s.r + nearGapH s'.A s.r - s.B) /
                  (nearGapH A₀ s.r * (nearGapH A₀ s.r - s.B)) ^ 2))
        |(learnNearGapHyper n δ κ pilot hn hδ hκ hu).q -
            (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).q| ≤
          ((Klo + Khi) / 2) * κ * (n : ℝ) *
            |pilotMaxAbs pilot - pilotMaxAbs pilot'| := by
  intro s s' hA₀ hAlo hA'lo hAhi hA'hi L Klo Khi
  have hκ1 : 1 < κ := lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ
  have hqA :
      |(learnNearGapHyper n δ κ pilot hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).q| ≤
        ((Klo + Khi) / 2) * |s.A - s'.A| := by
    simpa [s, s', L, Klo, Khi] using
      learnNearGapHyper_q_abs_sub_le_of_A_bound n δ κ pilot pilot' A₀ Amax
        hn hδ hκ hu hA₀ hAlo hA'lo hAhi hA'hi
  have hA :
      |s.A - s'.A| ≤
        κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'| :=
    GlmOracle.DataDrivenLearning.scalesFromPilots_A_lipschitz
      n δ κ pilot pilot' hn hδ hκ1
  -- Local odds factors are nonnegative on the near-gap window.
  have hL0 : 0 ≤ L := by
    dsimp [L]; exact (half_pos s.hB).le
  have hLB : L ≤ s.B := by
    dsimp [L]; linarith [s.hB]
  have hr0 : 0 < s.r := s.hr
  have hB0 : 0 < s.B := s.hB
  have hA₀B : s.B < A₀ :=
    lt_of_lt_of_le (by nlinarith [hB0] : s.B < 2 * s.B) hA₀
  have hA₀pos : 0 < A₀ := lt_trans hB0 hA₀B
  have hnear0 : 0 < nearGapH A₀ s.r :=
    lt_trans hA₀pos (nearGapH_gt_A A₀ s.r hr0)
  have hnearB : s.B < nearGapH A₀ s.r :=
    lt_trans hA₀B (nearGapH_gt_A A₀ s.r hr0)
  have hKlo : 0 ≤ Klo := by
    dsimp [Klo]
    have h1 : 0 ≤ L * s.r * Real.exp 1 :=
      mul_nonneg (mul_nonneg hL0 hr0.le) (Real.exp_pos _).le
    have hden : 0 < s.r * (A₀ + 1 / s.r) ^ 2 := by
      have : 0 < A₀ + 1 / s.r :=
        add_pos_of_pos_of_nonneg hA₀pos (one_div_nonneg.mpr hr0.le)
      exact mul_pos hr0 (pow_pos this 2)
    have hfrac :
        0 ≤ (1 + L * s.r) / (s.r * (A₀ + 1 / s.r) ^ 2) :=
      div_nonneg (add_nonneg zero_le_one (mul_nonneg hL0 hr0.le)) hden.le
    have hexp : 0 ≤ Real.exp ((Amax - L) * s.r) := (Real.exp_pos _).le
    exact mul_nonneg h1
      (add_nonneg (mul_nonneg hfrac hexp) (mul_nonneg hr0.le hexp))
  have hKhi : 0 ≤ Khi := by
    dsimp [Khi]
    have hLB' : 0 ≤ L * (s.B - L) :=
      mul_nonneg hL0 (sub_nonneg.mpr hLB)
    have hden : 0 < nearGapH A₀ s.r * (nearGapH A₀ s.r - s.B) :=
      mul_pos hnear0 (sub_pos.mpr hnearB)
    have hexp :
        0 ≤ Real.exp ((nearGapH Amax s.r - L) * (2 * s.r)) :=
      (Real.exp_pos _).le
    have hsum :
        0 ≤ nearGapH s.A s.r + nearGapH s'.A s.r - s.B := by
      have h1 : s.B < nearGapH s.A s.r :=
        lt_trans (lt_of_lt_of_le hA₀B hAlo) (nearGapH_gt_A s.A s.r hr0)
      have hA'pos : 0 < s'.A := lt_of_lt_of_le hA₀pos hA'lo
      have h2 : 0 < nearGapH s'.A s.r :=
        lt_trans hA'pos (nearGapH_gt_A s'.A s.r hr0)
      linarith [h1, h2]
    exact mul_nonneg hLB'
      (add_nonneg
        (mul_nonneg (one_div_nonneg.mpr hden.le)
          (mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hr0.le) hexp))
        (mul_nonneg hexp
          (div_nonneg hsum (pow_nonneg hden.le 2))))
  have hK : 0 ≤ (Klo + Khi) / 2 :=
    div_nonneg (add_nonneg hKlo hKhi) (by norm_num)
  calc
    |(learnNearGapHyper n δ κ pilot hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).q|
        ≤ ((Klo + Khi) / 2) * |s.A - s'.A| := hqA
    _ ≤ ((Klo + Khi) / 2) *
          (κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'|) :=
          mul_le_mul_of_nonneg_left hA hK
    _ = ((Klo + Khi) / 2) * κ * (n : ℝ) *
          |pilotMaxAbs pilot - pilotMaxAbs pilot'| := by ring

/-- Odds Lip in state under pilot-max Lip and a uniform inactive-target window. -/
theorem learnNearGapHyper_q_lipschitz_of_pilotMax_lip
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (_hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hWin : ∀ s,
      let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      2 * sc.B ≤ A₀ ∧ A₀ ≤ sc.A ∧ sc.A ≤ Amax)
    (s s' : ℝ × ℝ) :
    let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let sc' := scalesFromPilots n δ κ (pilotOf s') hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let L := sc.B / 2
    let Klo :=
      (L * sc.r * Real.exp 1) *
        (((1 + L * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2)) *
            Real.exp ((Amax - L) * sc.r) +
          sc.r * Real.exp ((Amax - L) * sc.r))
    let Khi :=
      (L * (sc.B - L)) *
        ((1 / (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B))) *
            ((2 * sc.r) *
              Real.exp ((nearGapH Amax sc.r - L) * (2 * sc.r))) +
          Real.exp ((nearGapH Amax sc.r - L) * (2 * sc.r)) *
            ((nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
              (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2))
    |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
        (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
      ((Klo + Khi) / 2) * κ * (n : ℝ) * C * prodAbs s s' := by
  intro sc sc' L Klo Khi
  have hws := hWin s
  have hws' := hWin s'
  -- Shared active/noise scales make `2 * sc.B ≤ A₀` the same window hypothesis.
  have hBeq : sc.B = sc'.B := by simp [sc, sc', scalesFromPilots]
  have hA₀ : 2 * sc.B ≤ A₀ := hws.1
  have hAlo : A₀ ≤ sc.A := hws.2.1
  have hA'lo : A₀ ≤ sc'.A := hws'.2.1
  have hAhi : sc.A ≤ Amax := hws.2.2
  have hA'hi : sc'.A ≤ Amax := hws'.2.2
  have hq :=
    learnNearGapHyper_q_abs_sub_le_of_pilotMax n δ κ (pilotOf s) (pilotOf s')
      A₀ Amax hn hδ hκ hu hA₀ hAlo hA'lo hAhi hA'hi
  have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
  have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
  have hK :
      0 ≤ ((Klo + Khi) / 2) * κ * (n : ℝ) := by
    -- Nonnegativity already established inside the pilotMax transfer; recover by
    -- comparing `|Δq| ≤ K |ΔpilotMax|` with `|Δq| ≥ 0` on equal pilots when needed.
    -- Directly: reuse the factor nonneg proof pattern via the closed bound.
    have hq0 :
        |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
            (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
          ((Klo + Khi) / 2) * κ * (n : ℝ) *
            |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| := by
      simpa [sc, sc', L, Klo, Khi] using hq
    -- Extract nonneg of the coefficient from nonneg of an instance of the RHS
    -- with positive absolute pilot gap, else fall back to the zero-gap case.
    exact mul_nonneg (mul_nonneg (by
      -- `(Klo+Khi)/2 ≥ 0` from the same window as `learnNearGapHyper_q_abs_sub_le_of_pilotMax`.
      have hL0 : 0 ≤ L := by
        dsimp [L]; exact (half_pos sc.hB).le
      have hLB : L ≤ sc.B := by
        dsimp [L]; linarith [sc.hB]
      have hr0 : 0 < sc.r := sc.hr
      have hB0 : 0 < sc.B := sc.hB
      have hA₀B : sc.B < A₀ :=
        lt_of_lt_of_le (by nlinarith [hB0] : sc.B < 2 * sc.B) hA₀
      have hA₀pos : 0 < A₀ := lt_trans hB0 hA₀B
      have hnear0 : 0 < nearGapH A₀ sc.r :=
        lt_trans hA₀pos (nearGapH_gt_A A₀ sc.r hr0)
      have hnearB : sc.B < nearGapH A₀ sc.r :=
        lt_trans hA₀B (nearGapH_gt_A A₀ sc.r hr0)
      have hKlo : 0 ≤ Klo := by
        dsimp [Klo]
        have h1 : 0 ≤ L * sc.r * Real.exp 1 :=
          mul_nonneg (mul_nonneg hL0 hr0.le) (Real.exp_pos _).le
        have hden : 0 < sc.r * (A₀ + 1 / sc.r) ^ 2 := by
          have : 0 < A₀ + 1 / sc.r :=
            add_pos_of_pos_of_nonneg hA₀pos (one_div_nonneg.mpr hr0.le)
          exact mul_pos hr0 (pow_pos this 2)
        have hfrac :
            0 ≤ (1 + L * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2) :=
          div_nonneg (add_nonneg zero_le_one (mul_nonneg hL0 hr0.le)) hden.le
        have hexp : 0 ≤ Real.exp ((Amax - L) * sc.r) := (Real.exp_pos _).le
        exact mul_nonneg h1
          (add_nonneg (mul_nonneg hfrac hexp) (mul_nonneg hr0.le hexp))
      have hKhi : 0 ≤ Khi := by
        dsimp [Khi]
        have hLB' : 0 ≤ L * (sc.B - L) :=
          mul_nonneg hL0 (sub_nonneg.mpr hLB)
        have hden : 0 < nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B) :=
          mul_pos hnear0 (sub_pos.mpr hnearB)
        have hexp :
            0 ≤ Real.exp ((nearGapH Amax sc.r - L) * (2 * sc.r)) :=
          (Real.exp_pos _).le
        have hsum :
            0 ≤ nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B := by
          have h1 : sc.B < nearGapH sc.A sc.r :=
            lt_trans (lt_of_lt_of_le hA₀B hAlo)
              (nearGapH_gt_A sc.A sc.r hr0)
          have hA'pos : 0 < sc'.A := lt_of_lt_of_le hA₀pos hA'lo
          have h2 : 0 < nearGapH sc'.A sc.r :=
            lt_trans hA'pos (nearGapH_gt_A sc'.A sc.r hr0)
          linarith [h1, h2]
        exact mul_nonneg hLB'
          (add_nonneg
            (mul_nonneg (one_div_nonneg.mpr hden.le)
              (mul_nonneg
                (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hr0.le) hexp))
            (mul_nonneg hexp
              (div_nonneg hsum (pow_nonneg hden.le 2))))
      exact div_nonneg (add_nonneg hKlo hKhi) (by norm_num)) hκ0) hn0
  have hq' :
      |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
        ((Klo + Khi) / 2) * κ * (n : ℝ) *
          |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| := by
    simpa [sc, sc', L, Klo, Khi] using hq
  calc
    |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q|
        ≤ ((Klo + Khi) / 2) * κ * (n : ℝ) *
            |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| := hq'
    _ ≤ ((Klo + Khi) / 2) * κ * (n : ℝ) * (C * prodAbs s s') :=
          mul_le_mul_of_nonneg_left (hP s s') hK
    _ = ((Klo + Khi) / 2) * κ * (n : ℝ) * C * prodAbs s s' := by ring

/-- Uniform odds Lip on an A-window: `B,r` are pilot-invariant, so enlarge
`Khi` by `2·nearGapH Amax − B`. -/
theorem learnNearGapHyper_q_lipschitz_of_pilotMax_lip_uniform
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hWin : ∀ s,
      let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      2 * sc.B ≤ A₀ ∧ A₀ ≤ sc.A ∧ sc.A ≤ Amax) :
    let sc0 := scalesFromPilots n δ κ (pilotOf 0) hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let L := sc0.B / 2
    let Klo :=
      (L * sc0.r * Real.exp 1) *
        (((1 + L * sc0.r) / (sc0.r * (A₀ + 1 / sc0.r) ^ 2)) *
            Real.exp ((Amax - L) * sc0.r) +
          sc0.r * Real.exp ((Amax - L) * sc0.r))
    let KhiU :=
      (L * (sc0.B - L)) *
        ((1 / (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B))) *
            ((2 * sc0.r) *
              Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r))) +
          Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) *
            ((2 * nearGapH Amax sc0.r - sc0.B) /
              (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2))
    let Cq := ((Klo + KhiU) / 2) * κ * (n : ℝ) * C
    (∀ s s',
      |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
        Cq * prodAbs s s') ∧ 0 ≤ Cq := by
  intro sc0 L Klo KhiU Cq
  have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
  have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
  have hL0 : 0 ≤ L := by
    dsimp [L]; exact (half_pos sc0.hB).le
  have hLB : L ≤ sc0.B := by
    dsimp [L]; linarith [sc0.hB]
  have hr0 : 0 < sc0.r := sc0.hr
  have hB0 : 0 < sc0.B := sc0.hB
  have hA₀ : 2 * sc0.B ≤ A₀ := (hWin 0).1
  have hA₀B : sc0.B < A₀ :=
    lt_of_lt_of_le (by nlinarith [hB0] : sc0.B < 2 * sc0.B) hA₀
  have hA₀pos : 0 < A₀ := lt_trans hB0 hA₀B
  have hnear0 : 0 < nearGapH A₀ sc0.r :=
    lt_trans hA₀pos (nearGapH_gt_A A₀ sc0.r hr0)
  have hnearB : sc0.B < nearGapH A₀ sc0.r :=
    lt_trans hA₀B (nearGapH_gt_A A₀ sc0.r hr0)
  have hKlo : 0 ≤ Klo := by
    dsimp [Klo]
    have h1 : 0 ≤ L * sc0.r * Real.exp 1 :=
      mul_nonneg (mul_nonneg hL0 hr0.le) (Real.exp_pos _).le
    have hden : 0 < sc0.r * (A₀ + 1 / sc0.r) ^ 2 := by
      have : 0 < A₀ + 1 / sc0.r :=
        add_pos_of_pos_of_nonneg hA₀pos (one_div_nonneg.mpr hr0.le)
      exact mul_pos hr0 (pow_pos this 2)
    have hfrac :
        0 ≤ (1 + L * sc0.r) / (sc0.r * (A₀ + 1 / sc0.r) ^ 2) :=
      div_nonneg (add_nonneg zero_le_one (mul_nonneg hL0 hr0.le)) hden.le
    have hexp : 0 ≤ Real.exp ((Amax - L) * sc0.r) := (Real.exp_pos _).le
    exact mul_nonneg h1
      (add_nonneg (mul_nonneg hfrac hexp) (mul_nonneg hr0.le hexp))
  have hKhiU : 0 ≤ KhiU := by
    dsimp [KhiU]
    have hLB' : 0 ≤ L * (sc0.B - L) :=
      mul_nonneg hL0 (sub_nonneg.mpr hLB)
    have hden : 0 < nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B) :=
      mul_pos hnear0 (sub_pos.mpr hnearB)
    have hexp :
        0 ≤ Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) :=
      (Real.exp_pos _).le
    have hsum : 0 ≤ 2 * nearGapH Amax sc0.r - sc0.B := by
      have : sc0.B < nearGapH Amax sc0.r :=
        lt_trans
          (lt_of_lt_of_le hA₀B (le_trans (hWin 0).2.1 (hWin 0).2.2))
          (nearGapH_gt_A Amax sc0.r hr0)
      linarith
    exact mul_nonneg hLB'
      (add_nonneg
        (mul_nonneg (one_div_nonneg.mpr hden.le)
          (mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hr0.le) hexp))
        (mul_nonneg hexp
          (div_nonneg hsum (pow_nonneg hden.le 2))))
  have hCq : 0 ≤ Cq := by
    dsimp [Cq]
    exact mul_nonneg
      (mul_nonneg
        (mul_nonneg (div_nonneg (add_nonneg hKlo hKhiU) (by norm_num)) hκ0)
        hn0)
      hC
  refine ⟨?_, hCq⟩
  intro s s'
  have hpair :=
    learnNearGapHyper_q_lipschitz_of_pilotMax_lip n δ κ pilotOf C A₀ Amax
      hn hδ hκ hu hC hP hWin s s'
  set sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
    (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
  set sc' := scalesFromPilots n δ κ (pilotOf s') hn hδ
    (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
  have hBr : sc.B = sc0.B := by simp [sc, sc0, scalesFromPilots]
  have hrr : sc.r = sc0.r := by simp [sc, sc0, scalesFromPilots]
  have hsum_le :
      nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B ≤
        2 * nearGapH Amax sc0.r - sc0.B := by
    have h1 : nearGapH sc.A sc.r ≤ nearGapH Amax sc.r := by
      simp [nearGapH]; linarith [(hWin s).2.2]
    have h2 : nearGapH sc'.A sc.r ≤ nearGapH Amax sc.r := by
      simp [nearGapH]; linarith [(hWin s').2.2]
    simpa [hrr, hBr] using (by linarith : 
      nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B ≤
        2 * nearGapH Amax sc.r - sc.B)
  -- Pair factor ≤ uniform factor.
  have hfac_le :
      ((sc.B / 2 * sc.r * Real.exp 1) *
            (((1 + sc.B / 2 * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2)) *
                Real.exp ((Amax - sc.B / 2) * sc.r) +
              sc.r * Real.exp ((Amax - sc.B / 2) * sc.r)) +
          (sc.B / 2 * (sc.B - sc.B / 2)) *
            ((1 / (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B))) *
                ((2 * sc.r) *
                  Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r))) +
              Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r)) *
                ((nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
                  (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2))) /
          2 ≤
        (Klo + KhiU) / 2 := by
    have hKloEq :
        (sc.B / 2 * sc.r * Real.exp 1) *
            (((1 + sc.B / 2 * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2)) *
                Real.exp ((Amax - sc.B / 2) * sc.r) +
              sc.r * Real.exp ((Amax - sc.B / 2) * sc.r)) =
          Klo := by
      simp [Klo, L, hBr, hrr]
    have hpre : 0 ≤ sc.B / 2 * (sc.B - sc.B / 2) := by
      have : 0 ≤ sc0.B / 2 * (sc0.B - sc0.B / 2) :=
        mul_nonneg hL0 (sub_nonneg.mpr hLB)
      simpa [hBr, L] using this
    have hdenpos :
        0 < nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B) :=
      mul_pos hnear0 (sub_pos.mpr hnearB)
    have hexpnn :
        0 ≤ Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) :=
      (Real.exp_pos _).le
    have hKhi_le :
        (sc.B / 2 * (sc.B - sc.B / 2)) *
            ((1 / (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B))) *
                ((2 * sc.r) *
                  Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r))) +
              Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r)) *
                ((nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
                  (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2)) ≤
          KhiU := by
      dsimp [KhiU]
      have hcoef : sc.B / 2 * (sc.B - sc.B / 2) = L * (sc0.B - L) := by
        simp [L, hBr]
      have hfrac_le :
          (nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
              (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2 ≤
            (2 * nearGapH Amax sc0.r - sc0.B) /
              (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2 := by
        have hdenEq :
            (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2 =
              (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2 := by
          simp [hrr, hBr]
        rw [hdenEq]
        exact div_le_div_of_nonneg_right hsum_le (pow_nonneg hdenpos.le 2)
      simp [hcoef, L, hrr, hBr]
      refine mul_le_mul_of_nonneg_left ?_ (by simpa [L, hBr] using hpre)
      refine add_le_add (le_of_eq (by simp [hrr, hBr])) ?_
      exact mul_le_mul_of_nonneg_left hfrac_le hexpnn
    have : _ + _ ≤ Klo + KhiU :=
      add_le_add (le_of_eq hKloEq) hKhi_le
    exact div_le_div_of_nonneg_right this (by norm_num)
  have hmul0 : 0 ≤ κ * (n : ℝ) * C := mul_nonneg (mul_nonneg hκ0 hn0) hC
  have hqpair :
      |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
        (((sc.B / 2 * sc.r * Real.exp 1) *
              (((1 + sc.B / 2 * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2)) *
                  Real.exp ((Amax - sc.B / 2) * sc.r) +
                sc.r * Real.exp ((Amax - sc.B / 2) * sc.r)) +
            (sc.B / 2 * (sc.B - sc.B / 2)) *
              ((1 / (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B))) *
                  ((2 * sc.r) *
                    Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r))) +
                Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r)) *
                  ((nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
                    (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2))) /
            2 * κ * (n : ℝ) * C) *
          prodAbs s s' := by
    simpa [sc, sc'] using hpair
  calc
    |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q|
        ≤ (((sc.B / 2 * sc.r * Real.exp 1) *
              (((1 + sc.B / 2 * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2)) *
                  Real.exp ((Amax - sc.B / 2) * sc.r) +
                sc.r * Real.exp ((Amax - sc.B / 2) * sc.r)) +
            (sc.B / 2 * (sc.B - sc.B / 2)) *
              ((1 / (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B))) *
                  ((2 * sc.r) *
                    Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r))) +
                Real.exp ((nearGapH Amax sc.r - sc.B / 2) * (2 * sc.r)) *
                  ((nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
                    (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2))) /
            2 * κ * (n : ℝ) * C) *
          prodAbs s s' := hqpair
    _ ≤ (((Klo + KhiU) / 2) * κ * (n : ℝ) * C) * prodAbs s s' := by
          refine mul_le_mul_of_nonneg_right ?_ (by
            simp [prodAbs]; exact add_nonneg (abs_nonneg _) (abs_nonneg _))
          have h := mul_le_mul_of_nonneg_right hfac_le hmul0
          convert h using 1 <;> ring
    _ = Cq * prodAbs s s' := by simp [Cq]

/-- Rate-gap Lipschitz in pilots: `|Δ(H−L)| ≤ κ n |Δ pilotMax|`. -/
theorem learnNearGapHyper_gap_lipschitz {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ) :
    |((learnNearGapHyper n δ κ pilot hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ pilot hn hδ hκ hu).L) -
        ((learnNearGapHyper n δ κ pilot' hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ pilot' hn hδ hκ hu).L)| ≤
      κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'| := by
  set θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
  set θ' := learnNearGapHyper n δ κ pilot' hn hδ hκ hu
  have hL : θ.L = θ'.L :=
    learnNearGapHyper_L_eq_of_pilots n δ κ pilot pilot' hn hδ hκ hu
  have hH := learnNearGapHyper_H_lipschitz n δ κ pilot pilot' hn hδ hκ hu
  have hgap : (θ.H - θ.L) - (θ'.H - θ'.L) = θ.H - θ'.H := by
    simp [hL]
  calc
    |(θ.H - θ.L) - (θ'.H - θ'.L)| = |θ.H - θ'.H| := by rw [hgap]
    _ ≤ κ * (n : ℝ) * |pilotMaxAbs pilot - pilotMaxAbs pilot'| := hH

/-! ## State-dependent (adaptive) near-gap ECM couple

Refresh mixer hypers from a state-dependent pilot readout, then apply the
ECM lag map. On the event that every readout has `pilotMax ≤ t`, the learned
hypers collapse to universal near-gap scales and the adaptive map reduces to
a frozen contraction. Fully multi-step joint `(β,θ)` trajectories remain open;
the pilot Lipschitz bounds above are the quantitative seed for that extension.
-/

/-- Adaptive near-gap ECM couple: learn `(L,H,q)` from `pilotOf s`, then update
`(β,t)`. -/
noncomputable def emCoupleAdaptiveNearGapMap {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (s : ℝ × ℝ) : ℝ × ℝ :=
  let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
  emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s

/-- Constant pilot readout recovers the frozen learned ECM map. -/
theorem emCoupleAdaptiveNearGapMap_eq_frozen_of_constPilot {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (s : ℝ × ℝ) :
    emCoupleAdaptiveNearGapMap n δ κ Z (fun _ => pilot) hn hδ hκ hu s =
      emCoupleLearnNearGapMap n δ κ Z pilot hn hδ hκ hu s := rfl

/-- On `pilotMax ≤ t`, near-gap hypers depend only on universal scales. -/
theorem learnNearGapHyper_eq_of_pilotMax_le {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hle : pilotMaxAbs pilot ≤ universalNoiseScale n p δ)
    (hle' : pilotMaxAbs pilot' ≤ universalNoiseScale n p δ) :
    learnNearGapHyper n δ κ pilot hn hδ hκ hu =
      learnNearGapHyper n δ κ pilot' hn hδ hκ hu := by
  have hκ1 : 1 < κ := lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ
  have hfloor := inactivePilotFloor_eq_universal_of_pilotMax_le n δ pilot hle
  have hfloor' := inactivePilotFloor_eq_universal_of_pilotMax_le n δ pilot' hle'
  -- `L = B/2`, `H = A + 1/r`, `q = (qLo + qHi)/2` are scale-field functions.
  simp [learnNearGapHyper, nearGapCertFromPilots, mkNearGapCertificate, nearGapH,
    scalesFromPilots, hfloor, hfloor']

/-- Adaptive near-gap ECM map is a contraction whenever every state readout
obeys `pilotMax ≤ t` and the universal near-gap scale-gap criterion holds. -/
theorem emCoupleAdaptiveNearGapMap_is_contraction_of_pilotMax_bound
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hbound : ∀ s, pilotMaxAbs (pilotOf s) ≤ universalNoiseScale n p δ)
    (hgap :
      let sU := trueScalesUniversal n p δ κ hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      (sU.A - sU.B / 2 + 1 / sU.r) ^ 2 / (2 * (n : ℝ)) < 1) :
    ∃ K, 0 ≤ K ∧ K < 1 ∧
      ∀ s s',
        prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
            (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
          K * prodAbs s s' := by
  let pilot0 : Fin p → ℝ := pilotOf 0
  have hle0 : pilotMaxAbs pilot0 ≤ universalNoiseScale n p δ := hbound 0
  have hκ1 : 1 < κ := lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ
  have hgap0 :
      let s := scalesFromPilots n δ κ pilot0 hn hδ hκ1
      (s.A - s.B / 2 + 1 / s.r) ^ 2 / (2 * (n : ℝ)) < 1 := by
    intro s
    have heq :=
      scalesFromPilots_eq_trueUniversal_of_pilotMax_le n δ κ pilot0 hn hδ hκ1 hle0
    simpa [s, heq] using hgap
  obtain ⟨K, hK0, hK1, hLip⟩ :=
    emCoupleLearnNearGapMap_is_contraction_of_scaleGap n δ κ Z pilot0
      hn hδ hκ hu hgap0
  refine ⟨K, hK0, hK1, fun s s' => ?_⟩
  have hθs :=
    learnNearGapHyper_eq_of_pilotMax_le n δ κ (pilotOf s) pilot0 hn hδ hκ hu
      (hbound s) hle0
  have hθs' :=
    learnNearGapHyper_eq_of_pilotMax_le n δ κ (pilotOf s') pilot0 hn hδ hκ hu
      (hbound s') hle0
  have hs_eq :
      emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s =
        emCoupleLearnNearGapMap n δ κ Z pilot0 hn hδ hκ hu s := by
    simp [emCoupleAdaptiveNearGapMap, emCoupleLearnNearGapMap, hθs]
  have hs'_eq :
      emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s' =
        emCoupleLearnNearGapMap n δ κ Z pilot0 hn hδ hκ hu s' := by
    simp [emCoupleAdaptiveNearGapMap, emCoupleLearnNearGapMap, hθs']
  simpa [hs_eq, hs'_eq] using hLip s s'

/-- Gap of learned near-gap hypers is Lipschitz in state whenever the pilot-max
readout is. -/
theorem learnNearGapHyper_gap_lipschitz_of_pilotMax_lip
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (_hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (s s' : ℝ × ℝ) :
    |((learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).L) -
        ((learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).L)| ≤
      κ * (n : ℝ) * C * prodAbs s s' := by
  have hgap :=
    learnNearGapHyper_gap_lipschitz n δ κ (pilotOf s) (pilotOf s') hn hδ hκ hu
  have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
  have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
  have hmul : 0 ≤ κ * (n : ℝ) := mul_nonneg hκ0 hn0
  calc
    |((learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).L) -
        ((learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).L)|
        ≤ κ * (n : ℝ) *
            |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| := hgap
    _ ≤ κ * (n : ℝ) * (C * prodAbs s s') :=
          mul_le_mul_of_nonneg_left (hP s s') hmul
    _ = κ * (n : ℝ) * C * prodAbs s s' := by ring

/-- Triangle seed for joint adaptive Lip: same-θ ECM Lip plus fixed-state
hypersensitivity. -/
theorem emCoupleAdaptiveNearGapMap_prodAbs_triangle
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (s s' : ℝ × ℝ) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
        (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' +
        (2 / (n : ℝ)) *
          |twoPointWeight θ.L θ.H θ.q s'.2 -
            twoPointWeight θ'.L θ'.H θ'.q s'.2| := by
  intro θ θ'
  have hL := learnNearGapHyper_L_pos n δ κ (pilotOf s) hn hδ hκ hu
  have hLH := learnNearGapHyper_L_lt_H n δ κ (pilotOf s) hn hδ hκ hu
  have hq := learnNearGapHyper_q_pos n δ κ (pilotOf s) hn hδ hκ hu
  have hL' := learnNearGapHyper_L_pos n δ κ (pilotOf s') hn hδ hκ hu
  have hLH' := learnNearGapHyper_L_lt_H n δ κ (pilotOf s') hn hδ hκ hu
  have hq' := learnNearGapHyper_q_pos n δ κ (pilotOf s') hn hδ hκ hu
  have hw : 0 ≤ twoPointWeight θ.L θ.H θ.q s'.2 :=
    le_trans hL.le (twoPointWeight_ge_min θ.L θ.H θ.q s'.2 hL hLH.le hq)
  have hw' : 0 ≤ twoPointWeight θ'.L θ'.H θ'.q s'.2 :=
    le_trans hL'.le (twoPointWeight_ge_min θ'.L θ'.H θ'.q s'.2 hL' hLH'.le hq')
  have hsame :
      prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
          (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s') ≤
        ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' :=
    emCoupleTwoPoint_lipschitz (n : ℝ) θ.L θ.H θ.q Z
      (Nat.cast_pos.mpr hn) hL hLH hq s s'
  have hfix :
      prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s')
          (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s') ≤
        (2 / (n : ℝ)) *
          |twoPointWeight θ.L θ.H θ.q s'.2 -
            twoPointWeight θ'.L θ'.H θ'.q s'.2| :=
    emCoupleTwoPoint_fixedState_prodAbs_le (n : ℝ) θ.L θ.H θ.q θ'.L θ'.H θ'.q Z
      (Nat.cast_pos.mpr hn) s' hw hw'
  have hF :
      emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s =
        emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s := by
    simp [emCoupleAdaptiveNearGapMap, θ]
  have hF' :
      emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s' =
        emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s' := by
    simp [emCoupleAdaptiveNearGapMap, θ']
  -- Triangle in the product metric.
  have htri :
      prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
          (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s') ≤
        prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
            (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s') +
          prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s')
            (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s') := by
    -- `|a-c| ≤ |a-b| + |b-c|` coordinatewise on the product metric.
    simp only [prodAbs]
    have h1 : |(emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s).1 -
          (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s').1| ≤
        |(emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s).1 -
            (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s').1| +
          |(emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s').1 -
            (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s').1| :=
      abs_sub_le _ _ _
    have h2 : |(emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s).2 -
          (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s').2| ≤
        |(emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s).2 -
            (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s').2| +
          |(emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s').2 -
            (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s').2| :=
      abs_sub_le _ _ _
    linarith
  calc
    prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
        (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s')
        = prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
            (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s') := by
          simp [hF, hF']
    _ ≤ prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s)
            (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s') +
          prodAbs (emCoupleTwoPoint (n : ℝ) θ.L θ.H θ.q Z s')
            (emCoupleTwoPoint (n : ℝ) θ'.L θ'.H θ'.q Z s') := htri
    _ ≤ ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' +
          (2 / (n : ℝ)) *
            |twoPointWeight θ.L θ.H θ.q s'.2 -
              twoPointWeight θ'.L θ'.H θ'.q s'.2| :=
          add_le_add hsame hfix

/-- High rate of learned near-gap hypers is Lipschitz in state whenever the
pilot-max readout is. -/
theorem learnNearGapHyper_H_lipschitz_of_pilotMax_lip
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (_hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (s s' : ℝ × ℝ) :
    |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).H -
        (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).H| ≤
      κ * (n : ℝ) * C * prodAbs s s' := by
  have hH :=
    learnNearGapHyper_H_lipschitz n δ κ (pilotOf s) (pilotOf s') hn hδ hκ hu
  have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
  have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
  have hmul : 0 ≤ κ * (n : ℝ) := mul_nonneg hκ0 hn0
  calc
    |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).H -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).H|
        ≤ κ * (n : ℝ) *
            |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| := hH
    _ ≤ κ * (n : ℝ) * (C * prodAbs s s') :=
          mul_le_mul_of_nonneg_left (hP s s') hmul
    _ = κ * (n : ℝ) * C * prodAbs s s' := by ring

set_option maxHeartbeats 800000 in
/-- Near-gap weight hypersensitivity at fixed lag `t ≥ 0` (`L` is
pilot-invariant). -/
theorem learnNearGapHyper_weight_abs_sub_le
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot pilot' : Fin p → ℝ) (t : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (ht : 0 ≤ t) :
    let θ := learnNearGapHyper n δ κ pilot hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ pilot' hn hδ hκ hu
    |twoPointWeight θ.L θ.H θ.q t - twoPointWeight θ'.L θ'.H θ'.q t| ≤
      |θ.H - θ'.H| *
          (1 +
            (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
              (1 + (max θ.H θ'.H) * t) *
              Real.exp (((max θ.H θ'.H) - θ.L) * t)) +
        (θ'.H - θ'.L) *
          (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * t))) *
          |θ.q - θ'.q| := by
  intro θ θ'
  have hL := learnNearGapHyper_L_pos n δ κ pilot hn hδ hκ hu
  have hLH := learnNearGapHyper_L_lt_H n δ κ pilot hn hδ hκ hu
  have hq := learnNearGapHyper_q_pos n δ κ pilot hn hδ hκ hu
  have hLH' := learnNearGapHyper_L_lt_H n δ κ pilot' hn hδ hκ hu
  have hq' := learnNearGapHyper_q_pos n δ κ pilot' hn hδ hκ hu
  have hLeq : θ.L = θ'.L :=
    learnNearGapHyper_L_eq_of_pilots n δ κ pilot pilot' hn hδ hκ hu
  have hLHθ' : θ.L < θ'.H := by simpa [hLeq] using hLH'
  have hmain :=
    twoPointWeight_abs_sub_le_of_H_q θ.L θ.H θ.q θ'.H θ'.q t
      hL hLH hLHθ' hq hq' ht
  -- Align the right-hand weight to the shared low rate.
  have hw' :
      twoPointWeight θ'.L θ'.H θ'.q t = twoPointWeight θ.L θ'.H θ'.q t := by
    rw [hLeq]
  rw [hw']
  exact hmain

set_option maxHeartbeats 800000 in
/-- Fold a fixed-state weight Lip bound into the adaptive ECM triangle. -/
theorem emCoupleAdaptiveNearGapMap_prodAbs_le_of_weightBound
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (s s' : ℝ × ℝ) (M : ℝ) (_hM : 0 ≤ M) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    |twoPointWeight θ.L θ.H θ.q s'.2 -
        twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤ M * prodAbs s s' →
      prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
          (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
        ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) + (2 / (n : ℝ)) * M) *
          prodAbs s s' := by
  intro θ θ' hw
  have hn2 : 0 ≤ (2 : ℝ) / n :=
    div_nonneg (by norm_num) (Nat.cast_nonneg _)
  have htri :
      prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
          (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
        ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' +
          (2 / (n : ℝ)) *
            |twoPointWeight θ.L θ.H θ.q s'.2 -
              twoPointWeight θ'.L θ'.H θ'.q s'.2| :=
    emCoupleAdaptiveNearGapMap_prodAbs_triangle n δ κ Z pilotOf hn hδ hκ hu
      s s'
  refine le_trans htri ?_
  have hstep :
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' +
          (2 / (n : ℝ)) *
            |twoPointWeight θ.L θ.H θ.q s'.2 -
              twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤
        ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ))) * prodAbs s s' +
          (2 / (n : ℝ)) * (M * prodAbs s s') :=
    add_le_add (le_refl _) (mul_le_mul_of_nonneg_left hw hn2)
  refine le_trans hstep (le_of_eq ?_)
  ring


/-- Near-gap `|Δw|` under pilot-max Lip, `|Δq|` Lip, and lag `t ≥ 0`. -/
theorem learnNearGapHyper_weight_abs_sub_le_of_pilotLip
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C Cq : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C) (_hCq : 0 ≤ Cq)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hqLip : ∀ s s',
      |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
        Cq * prodAbs s s')
    (s s' : ℝ × ℝ) (ht : 0 ≤ s'.2) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    let KH :=
      1 +
        (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
          (1 + (max θ.H θ'.H) * s'.2) *
          Real.exp (((max θ.H θ'.H) - θ.L) * s'.2)
    let KqFac :=
      (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s'.2)))
    |twoPointWeight θ.L θ.H θ.q s'.2 -
        twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤
      (κ * (n : ℝ) * C * KH + KqFac * Cq) * prodAbs s s' := by
  intro θ θ' KH KqFac
  have hL := learnNearGapHyper_L_pos n δ κ (pilotOf s) hn hδ hκ hu
  have hL' := learnNearGapHyper_L_pos n δ κ (pilotOf s') hn hδ hκ hu
  have hLH := learnNearGapHyper_L_lt_H n δ κ (pilotOf s) hn hδ hκ hu
  have hLH' := learnNearGapHyper_L_lt_H n δ κ (pilotOf s') hn hδ hκ hu
  have hq := learnNearGapHyper_q_pos n δ κ (pilotOf s) hn hδ hκ hu
  have hKHnn : 0 ≤ KH := by
    dsimp [KH]
    have hgap0 : 0 ≤ max (θ.H - θ.L) (θ'.H - θ'.L) :=
      le_trans (sub_nonneg.mpr hLH.le) (le_max_left _ _)
    have hqL : 0 ≤ θ.q / θ.L := div_nonneg hq.le hL.le
    have h1t : 0 ≤ 1 + max θ.H θ'.H * s'.2 :=
      add_nonneg zero_le_one
        (mul_nonneg (le_trans (lt_trans hL hLH).le (le_max_left _ _)) ht)
    exact add_nonneg zero_le_one
      (mul_nonneg (mul_nonneg (mul_nonneg hgap0 hqL) h1t)
        (Real.exp_pos _).le)
  have hKqnn : 0 ≤ KqFac := by
    dsimp [KqFac]
    exact mul_nonneg (sub_nonneg.mpr hLH'.le)
      (div_nonneg (lt_trans hL' hLH').le
        (mul_nonneg hL.le (Real.exp_pos _).le))
  have hHbound :
      |θ.H - θ'.H| ≤ κ * (n : ℝ) * C * prodAbs s s' :=
    learnNearGapHyper_H_lipschitz_of_pilotMax_lip n δ κ pilotOf C hn hδ hκ hu
      hC hP s s'
  have hqbound : |θ.q - θ'.q| ≤ Cq * prodAbs s s' := hqLip s s'
  have hw0 :=
    learnNearGapHyper_weight_abs_sub_le n δ κ (pilotOf s) (pilotOf s') s'.2
      hn hδ hκ hu ht
  have hw :
      |twoPointWeight θ.L θ.H θ.q s'.2 -
          twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤
        |θ.H - θ'.H| * KH + KqFac * |θ.q - θ'.q| := by
    simpa [θ, θ', KH, KqFac] using hw0
  have h1 : |θ.H - θ'.H| * KH ≤
      κ * (n : ℝ) * C * prodAbs s s' * KH :=
    mul_le_mul_of_nonneg_right hHbound hKHnn
  have h2 : KqFac * |θ.q - θ'.q| ≤ KqFac * (Cq * prodAbs s s') :=
    mul_le_mul_of_nonneg_left hqbound hKqnn
  calc
    |twoPointWeight θ.L θ.H θ.q s'.2 -
          twoPointWeight θ'.L θ'.H θ'.q s'.2|
        ≤ |θ.H - θ'.H| * KH + KqFac * |θ.q - θ'.q| := hw
    _ ≤ κ * (n : ℝ) * C * prodAbs s s' * KH +
          KqFac * (Cq * prodAbs s s') := add_le_add h1 h2
    _ = (κ * (n : ℝ) * C * KH + KqFac * Cq) * prodAbs s s' := by ring

/-- Joint adaptive Lip packaging off pilot-max under `|Δq|` Lip and `t ≥ 0`. -/
theorem emCoupleAdaptiveNearGapMap_prodAbs_le_of_Hq_pilotLip
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C Cq : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C) (hCq : 0 ≤ Cq)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hqLip : ∀ s s',
      |(learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q| ≤
        Cq * prodAbs s s')
    (s s' : ℝ × ℝ) (ht : 0 ≤ s'.2) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    let KH :=
      1 +
        (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
          (1 + (max θ.H θ'.H) * s'.2) *
          Real.exp (((max θ.H θ'.H) - θ.L) * s'.2)
    let KqFac :=
      (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s'.2)))
    prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
        (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
          (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq)) *
        prodAbs s s' := by
  intro θ θ' KH KqFac
  have hw :=
    learnNearGapHyper_weight_abs_sub_le_of_pilotLip n δ κ pilotOf C Cq
      hn hδ hκ hu hC hCq hP hqLip s s' ht
  have hM :
      0 ≤ κ * (n : ℝ) * C * KH + KqFac * Cq := by
    have hL := learnNearGapHyper_L_pos n δ κ (pilotOf s) hn hδ hκ hu
    have hL' := learnNearGapHyper_L_pos n δ κ (pilotOf s') hn hδ hκ hu
    have hLH := learnNearGapHyper_L_lt_H n δ κ (pilotOf s) hn hδ hκ hu
    have hLH' := learnNearGapHyper_L_lt_H n δ κ (pilotOf s') hn hδ hκ hu
    have hq := learnNearGapHyper_q_pos n δ κ (pilotOf s) hn hδ hκ hu
    have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
    have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
    have hKHnn : 0 ≤ KH := by
      dsimp [KH]
      have hgap0 : 0 ≤ max (θ.H - θ.L) (θ'.H - θ'.L) :=
        le_trans (sub_nonneg.mpr hLH.le) (le_max_left _ _)
      have hqL : 0 ≤ θ.q / θ.L := div_nonneg hq.le hL.le
      have h1t : 0 ≤ 1 + max θ.H θ'.H * s'.2 :=
        add_nonneg zero_le_one
          (mul_nonneg (le_trans (lt_trans hL hLH).le (le_max_left _ _)) ht)
      exact add_nonneg zero_le_one
        (mul_nonneg (mul_nonneg (mul_nonneg hgap0 hqL) h1t)
          (Real.exp_pos _).le)
    have hKqnn : 0 ≤ KqFac := by
      dsimp [KqFac]
      exact mul_nonneg (sub_nonneg.mpr hLH'.le)
        (div_nonneg (lt_trans hL' hLH').le
          (mul_nonneg hL.le (Real.exp_pos _).le))
    exact add_nonneg (mul_nonneg (mul_nonneg (mul_nonneg hκ0 hn0) hC) hKHnn)
      (mul_nonneg hKqnn hCq)
  have hw' :
      |twoPointWeight θ.L θ.H θ.q s'.2 -
          twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤
        (κ * (n : ℝ) * C * KH + KqFac * Cq) * prodAbs s s' := by
    simpa [θ, θ', KH, KqFac] using hw
  exact
    emCoupleAdaptiveNearGapMap_prodAbs_le_of_weightBound n δ κ Z pilotOf
      hn hδ hκ hu s s' (κ * (n : ℝ) * C * KH + KqFac * Cq) hM hw'

/-- Same-odds specialization (`Cq = 0`). -/
theorem emCoupleAdaptiveNearGapMap_prodAbs_le_of_same_q_pilotLip
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hqeq : ∀ s s',
      (learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu).q =
        (learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu).q)
    (s s' : ℝ × ℝ) (ht : 0 ≤ s'.2) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    let KH :=
      1 +
        (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
          (1 + (max θ.H θ'.H) * s'.2) *
          Real.exp (((max θ.H θ'.H) - θ.L) * s'.2)
    prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
        (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
          (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH)) *
        prodAbs s s' := by
  intro θ θ' KH
  have hqLip : ∀ u v,
      |(learnNearGapHyper n δ κ (pilotOf u) hn hδ hκ hu).q -
          (learnNearGapHyper n δ κ (pilotOf v) hn hδ hκ hu).q| ≤
        (0 : ℝ) * prodAbs u v := by
    intro u v
    simp [hqeq u v]
  have hmain :=
    emCoupleAdaptiveNearGapMap_prodAbs_le_of_Hq_pilotLip n δ κ Z pilotOf C 0
      hn hδ hκ hu hC le_rfl hP hqLip s s' ht
  simpa [θ, θ', KH, mul_zero, add_zero] using hmain

/-- Adaptive ECM Lip with uniform A-window odds constant (pair-free `Cq`). -/
theorem emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window_uniform
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hWin : ∀ s,
      let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      2 * sc.B ≤ A₀ ∧ A₀ ≤ sc.A ∧ sc.A ≤ Amax)
    (s s' : ℝ × ℝ) (ht : 0 ≤ s'.2) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    let sc0 := scalesFromPilots n δ κ (pilotOf 0) hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let L := sc0.B / 2
    let Klo :=
      (L * sc0.r * Real.exp 1) *
        (((1 + L * sc0.r) / (sc0.r * (A₀ + 1 / sc0.r) ^ 2)) *
            Real.exp ((Amax - L) * sc0.r) +
          sc0.r * Real.exp ((Amax - L) * sc0.r))
    let KhiU :=
      (L * (sc0.B - L)) *
        ((1 / (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B))) *
            ((2 * sc0.r) *
              Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r))) +
          Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) *
            ((2 * nearGapH Amax sc0.r - sc0.B) /
              (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2))
    let Cq := ((Klo + KhiU) / 2) * κ * (n : ℝ) * C
    let KH :=
      1 +
        (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
          (1 + (max θ.H θ'.H) * s'.2) *
          Real.exp (((max θ.H θ'.H) - θ.L) * s'.2)
    let KqFac :=
      (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s'.2)))
    prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
        (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
          (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq)) *
        prodAbs s s' := by
  intro θ θ' sc0 L Klo KhiU Cq KH KqFac
  obtain ⟨hqLip, hCq⟩ :=
    learnNearGapHyper_q_lipschitz_of_pilotMax_lip_uniform n δ κ pilotOf C A₀
      Amax hn hδ hκ hu hC hP hWin
  have hmain :=
    emCoupleAdaptiveNearGapMap_prodAbs_le_of_Hq_pilotLip n δ κ Z pilotOf C Cq
      hn hδ hκ hu hC (by simpa [sc0, L, Klo, KhiU, Cq] using hCq)
      hP (by simpa [sc0, L, Klo, KhiU, Cq] using hqLip) s s' ht
  simpa [θ, θ', sc0, L, Klo, KhiU, Cq, KH, KqFac] using hmain

/-- Adaptive ECM Lip on an inactive-target window: discharge `|Δq|` via pilotMax. -/
theorem emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hWin : ∀ s,
      let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      2 * sc.B ≤ A₀ ∧ A₀ ≤ sc.A ∧ sc.A ≤ Amax)
    (s s' : ℝ × ℝ) (ht : 0 ≤ s'.2) :
    let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
    let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
    let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let sc' := scalesFromPilots n δ κ (pilotOf s') hn hδ
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
    let L := sc.B / 2
    let Klo :=
      (L * sc.r * Real.exp 1) *
        (((1 + L * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2)) *
            Real.exp ((Amax - L) * sc.r) +
          sc.r * Real.exp ((Amax - L) * sc.r))
    let Khi :=
      (L * (sc.B - L)) *
        ((1 / (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B))) *
            ((2 * sc.r) *
              Real.exp ((nearGapH Amax sc.r - L) * (2 * sc.r))) +
          Real.exp ((nearGapH Amax sc.r - L) * (2 * sc.r)) *
            ((nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B) /
              (nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B)) ^ 2))
    let Cq := ((Klo + Khi) / 2) * κ * (n : ℝ) * C
    let KH :=
      1 +
        (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
          (1 + (max θ.H θ'.H) * s'.2) *
          Real.exp (((max θ.H θ'.H) - θ.L) * s'.2)
    let KqFac :=
      (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s'.2)))
    prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
        (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
      ((θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
          (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq)) *
        prodAbs s s' := by
  intro θ θ' sc sc' L Klo Khi Cq KH KqFac
  have hqbound :
      |θ.q - θ'.q| ≤ Cq * prodAbs s s' := by
    simpa [θ, θ', sc, sc', L, Klo, Khi, Cq] using
      learnNearGapHyper_q_lipschitz_of_pilotMax_lip n δ κ pilotOf C A₀ Amax
        hn hδ hκ hu hC hP hWin s s'
  have hHbound :
      |θ.H - θ'.H| ≤ κ * (n : ℝ) * C * prodAbs s s' :=
    learnNearGapHyper_H_lipschitz_of_pilotMax_lip n δ κ pilotOf C hn hδ hκ hu
      hC hP s s'
  have hL := learnNearGapHyper_L_pos n δ κ (pilotOf s) hn hδ hκ hu
  have hL' := learnNearGapHyper_L_pos n δ κ (pilotOf s') hn hδ hκ hu
  have hLH := learnNearGapHyper_L_lt_H n δ κ (pilotOf s) hn hδ hκ hu
  have hLH' := learnNearGapHyper_L_lt_H n δ κ (pilotOf s') hn hδ hκ hu
  have hq := learnNearGapHyper_q_pos n δ κ (pilotOf s) hn hδ hκ hu
  have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
  have hn0 : 0 ≤ (n : ℝ) := Nat.cast_nonneg _
  have hKHnn : 0 ≤ KH := by
    dsimp [KH]
    have hgap0 : 0 ≤ max (θ.H - θ.L) (θ'.H - θ'.L) :=
      le_trans (sub_nonneg.mpr hLH.le) (le_max_left _ _)
    have hqL : 0 ≤ θ.q / θ.L := div_nonneg hq.le hL.le
    have h1t : 0 ≤ 1 + max θ.H θ'.H * s'.2 :=
      add_nonneg zero_le_one
        (mul_nonneg (le_trans (lt_trans hL hLH).le (le_max_left _ _)) ht)
    exact add_nonneg zero_le_one
      (mul_nonneg (mul_nonneg (mul_nonneg hgap0 hqL) h1t)
        (Real.exp_pos _).le)
  have hKqnn : 0 ≤ KqFac := by
    dsimp [KqFac]
    exact mul_nonneg (sub_nonneg.mpr hLH'.le)
      (div_nonneg (lt_trans hL' hLH').le
        (mul_nonneg hL.le (Real.exp_pos _).le))
  -- Nonnegativity of the local odds Lip constant on the window.
  have hCq : 0 ≤ Cq := by
    dsimp [Cq]
    have hL0 : 0 ≤ L := by
      dsimp [L]; exact (half_pos sc.hB).le
    have hLB : L ≤ sc.B := by
      dsimp [L]; linarith [sc.hB]
    have hr0 : 0 < sc.r := sc.hr
    have hB0 : 0 < sc.B := sc.hB
    have hA₀ : 2 * sc.B ≤ A₀ := (hWin s).1
    have hA₀B : sc.B < A₀ :=
      lt_of_lt_of_le (by nlinarith [hB0] : sc.B < 2 * sc.B) hA₀
    have hA₀pos : 0 < A₀ := lt_trans hB0 hA₀B
    have hnear0 : 0 < nearGapH A₀ sc.r :=
      lt_trans hA₀pos (nearGapH_gt_A A₀ sc.r hr0)
    have hnearB : sc.B < nearGapH A₀ sc.r :=
      lt_trans hA₀B (nearGapH_gt_A A₀ sc.r hr0)
    have hKlo : 0 ≤ Klo := by
      dsimp [Klo]
      have h1 : 0 ≤ L * sc.r * Real.exp 1 :=
        mul_nonneg (mul_nonneg hL0 hr0.le) (Real.exp_pos _).le
      have hden : 0 < sc.r * (A₀ + 1 / sc.r) ^ 2 := by
        have : 0 < A₀ + 1 / sc.r :=
          add_pos_of_pos_of_nonneg hA₀pos (one_div_nonneg.mpr hr0.le)
        exact mul_pos hr0 (pow_pos this 2)
      have hfrac :
          0 ≤ (1 + L * sc.r) / (sc.r * (A₀ + 1 / sc.r) ^ 2) :=
        div_nonneg (add_nonneg zero_le_one (mul_nonneg hL0 hr0.le)) hden.le
      have hexp : 0 ≤ Real.exp ((Amax - L) * sc.r) := (Real.exp_pos _).le
      exact mul_nonneg h1
        (add_nonneg (mul_nonneg hfrac hexp) (mul_nonneg hr0.le hexp))
    have hKhi : 0 ≤ Khi := by
      dsimp [Khi]
      have hLB' : 0 ≤ L * (sc.B - L) :=
        mul_nonneg hL0 (sub_nonneg.mpr hLB)
      have hden : 0 < nearGapH A₀ sc.r * (nearGapH A₀ sc.r - sc.B) :=
        mul_pos hnear0 (sub_pos.mpr hnearB)
      have hexp :
          0 ≤ Real.exp ((nearGapH Amax sc.r - L) * (2 * sc.r)) :=
        (Real.exp_pos _).le
      have hAlo : A₀ ≤ sc.A := (hWin s).2.1
      have hA'lo : A₀ ≤ sc'.A := (hWin s').2.1
      have hsum :
          0 ≤ nearGapH sc.A sc.r + nearGapH sc'.A sc.r - sc.B := by
        have h1 : sc.B < nearGapH sc.A sc.r :=
          lt_trans (lt_of_lt_of_le hA₀B hAlo) (nearGapH_gt_A sc.A sc.r hr0)
        have hA'pos : 0 < sc'.A := lt_of_lt_of_le hA₀pos hA'lo
        have h2 : 0 < nearGapH sc'.A sc.r :=
          lt_trans hA'pos (nearGapH_gt_A sc'.A sc.r hr0)
        linarith [h1, h2]
      exact mul_nonneg hLB'
        (add_nonneg
          (mul_nonneg (one_div_nonneg.mpr hden.le)
            (mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hr0.le) hexp))
          (mul_nonneg hexp
            (div_nonneg hsum (pow_nonneg hden.le 2))))
    exact mul_nonneg
      (mul_nonneg
        (mul_nonneg (div_nonneg (add_nonneg hKlo hKhi) (by norm_num)) hκ0) hn0)
      hC
  have hw0 :=
    learnNearGapHyper_weight_abs_sub_le n δ κ (pilotOf s) (pilotOf s') s'.2
      hn hδ hκ hu ht
  have hw :
      |twoPointWeight θ.L θ.H θ.q s'.2 -
          twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤
        |θ.H - θ'.H| * KH + KqFac * |θ.q - θ'.q| := by
    simpa [θ, θ', KH, KqFac] using hw0
  have h1 : |θ.H - θ'.H| * KH ≤
      κ * (n : ℝ) * C * prodAbs s s' * KH :=
    mul_le_mul_of_nonneg_right hHbound hKHnn
  have h2 : KqFac * |θ.q - θ'.q| ≤ KqFac * (Cq * prodAbs s s') :=
    mul_le_mul_of_nonneg_left hqbound hKqnn
  have hwM :
      |twoPointWeight θ.L θ.H θ.q s'.2 -
          twoPointWeight θ'.L θ'.H θ'.q s'.2| ≤
        (κ * (n : ℝ) * C * KH + KqFac * Cq) * prodAbs s s' := by
    calc
      |twoPointWeight θ.L θ.H θ.q s'.2 -
            twoPointWeight θ'.L θ'.H θ'.q s'.2|
          ≤ |θ.H - θ'.H| * KH + KqFac * |θ.q - θ'.q| := hw
      _ ≤ κ * (n : ℝ) * C * prodAbs s s' * KH +
            KqFac * (Cq * prodAbs s s') := add_le_add h1 h2
      _ = (κ * (n : ℝ) * C * KH + KqFac * Cq) * prodAbs s s' := by ring
  have hM : 0 ≤ κ * (n : ℝ) * C * KH + KqFac * Cq :=
    add_nonneg (mul_nonneg (mul_nonneg (mul_nonneg hκ0 hn0) hC) hKHnn)
      (mul_nonneg hKqnn hCq)
  exact
    emCoupleAdaptiveNearGapMap_prodAbs_le_of_weightBound n δ κ Z pilotOf
      hn hδ hκ hu s s' (κ * (n : ℝ) * C * KH + KqFac * Cq) hM hwM

/-- Uniform A-window adaptive ECM is a strict contraction in `prodAbs` when the
Lipschitz coefficient is `< 1` (large `n` / small pilot–state coupling `C`). -/
theorem emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C A₀ Amax : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hWin : ∀ s,
      let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      2 * sc.B ≤ A₀ ∧ A₀ ≤ sc.A ∧ sc.A ≤ Amax)
    (s₀ s₁ : ℝ × ℝ) (_ht0 : 0 ≤ s₀.2) (ht1 : 0 ≤ s₁.2)
    (hcontr :
      let θ := learnNearGapHyper n δ κ (pilotOf s₀) hn hδ hκ hu
      let θ' := learnNearGapHyper n δ κ (pilotOf s₁) hn hδ hκ hu
      let sc0 := scalesFromPilots n δ κ (pilotOf 0) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      let L := sc0.B / 2
      let Klo :=
        (L * sc0.r * Real.exp 1) *
          (((1 + L * sc0.r) / (sc0.r * (A₀ + 1 / sc0.r) ^ 2)) *
              Real.exp ((Amax - L) * sc0.r) +
            sc0.r * Real.exp ((Amax - L) * sc0.r))
      let KhiU :=
        (L * (sc0.B - L)) *
          ((1 / (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B))) *
              ((2 * sc0.r) *
                Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r))) +
            Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) *
              ((2 * nearGapH Amax sc0.r - sc0.B) /
                (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2))
      let Cq := ((Klo + KhiU) / 2) * κ * (n : ℝ) * C
      let KH :=
        1 +
          (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
            (1 + (max θ.H θ'.H) * s₁.2) *
            Real.exp (((max θ.H θ'.H) - θ.L) * s₁.2)
      let KqFac :=
        (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s₁.2)))
      (θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
          (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq) <
        1) :
    ∃ K, 0 ≤ K ∧ K < 1 ∧
      prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s₀)
          (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s₁) ≤
        K * prodAbs s₀ s₁ := by
  set θ := learnNearGapHyper n δ κ (pilotOf s₀) hn hδ hκ hu
  set θ' := learnNearGapHyper n δ κ (pilotOf s₁) hn hδ hκ hu
  set sc0 := scalesFromPilots n δ κ (pilotOf 0) hn hδ
    (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
  set L := sc0.B / 2
  set Klo :=
    (L * sc0.r * Real.exp 1) *
      (((1 + L * sc0.r) / (sc0.r * (A₀ + 1 / sc0.r) ^ 2)) *
          Real.exp ((Amax - L) * sc0.r) +
        sc0.r * Real.exp ((Amax - L) * sc0.r))
  set KhiU :=
    (L * (sc0.B - L)) *
      ((1 / (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B))) *
          ((2 * sc0.r) *
            Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r))) +
        Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) *
          ((2 * nearGapH Amax sc0.r - sc0.B) /
            (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2))
  set Cq := ((Klo + KhiU) / 2) * κ * (n : ℝ) * C
  set KH :=
    1 +
      (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
        (1 + (max θ.H θ'.H) * s₁.2) *
        Real.exp (((max θ.H θ'.H) - θ.L) * s₁.2)
  set KqFac :=
    (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s₁.2)))
  set K : ℝ :=
    (θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
      (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq)
  have hKlt : K < 1 := by
    simpa [K, θ, θ', sc0, L, Klo, KhiU, Cq, KH, KqFac] using hcontr
  have hlip :=
    emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window_uniform n δ κ Z pilotOf
      C A₀ Amax hn hδ hκ hu hC hP hWin s₀ s₁ ht1
  have hKnn : 0 ≤ K := by
    -- Nonnegativity follows from the Lip bound at `s₀ = s₁` after clearing
    -- the zero product distance, or directly from summands; use the Lip
    -- inequality with `s₀` vs itself to get `0 ≤ K * 0`, then argue via
    -- representation. Prefer: extract nonneg from known pieces.
    have hmain := hlip
    -- Use that Lip RHS coefficient matches `K` and the left side is ≥ 0.
    have h0 :
        0 ≤
          prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s₀)
            (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s₁) := by
      simp [prodAbs]; exact add_nonneg (abs_nonneg _) (abs_nonneg _)
    -- If `prodAbs s₀ s₁ = 0` then any K works for nonneg via positivity of
    -- squared gap / n terms; otherwise divide. Safer: prove piece-wise.
    have hn0 : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
    have hκ0 : 0 ≤ κ := le_trans (by norm_num : (0 : ℝ) ≤ 2) hκ
    have hLpos := learnNearGapHyper_L_pos n δ κ (pilotOf s₀) hn hδ hκ hu
    have hLH := learnNearGapHyper_L_lt_H n δ κ (pilotOf s₀) hn hδ hκ hu
    have hq := learnNearGapHyper_q_pos n δ κ (pilotOf s₀) hn hδ hκ hu
    have hL' := learnNearGapHyper_L_pos n δ κ (pilotOf s₁) hn hδ hκ hu
    have hLH' := learnNearGapHyper_L_lt_H n δ κ (pilotOf s₁) hn hδ hκ hu
    have hgap0 : 0 ≤ (θ.H - θ.L) ^ 2 := sq_nonneg _
    have hden : 0 ≤ 2 * (n : ℝ) := mul_nonneg (by norm_num) hn0.le
    have h1 : 0 ≤ (θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) :=
      div_nonneg hgap0 hden
    have hKHnn : 0 ≤ KH := by
      dsimp [KH]
      have hg : 0 ≤ max (θ.H - θ.L) (θ'.H - θ'.L) :=
        le_trans (sub_nonneg.mpr hLH.le) (le_max_left _ _)
      have hqL : 0 ≤ θ.q / θ.L := div_nonneg hq.le hLpos.le
      have h1t : 0 ≤ 1 + max θ.H θ'.H * s₁.2 :=
        add_nonneg zero_le_one
          (mul_nonneg (le_trans (lt_trans hLpos hLH).le (le_max_left _ _)) ht1)
      exact add_nonneg zero_le_one
        (mul_nonneg (mul_nonneg (mul_nonneg hg hqL) h1t) (Real.exp_pos _).le)
    have hKqnn : 0 ≤ KqFac := by
      dsimp [KqFac]
      exact mul_nonneg (sub_nonneg.mpr hLH'.le)
        (div_nonneg (lt_trans hL' hLH').le
          (mul_nonneg hLpos.le (Real.exp_pos _).le))
    -- Cq ≥ 0 follows from the uniform Lip packaging (same as window proof).
    have hCq : 0 ≤ Cq := by
      -- Reuse nonnegativity implicit in uniform theorem via `|Δq| ≤ Cq·d`
      -- at equal arguments: take `s₀` vs itself after setting Cq definition.
      have hqpair :=
        (learnNearGapHyper_q_lipschitz_of_pilotMax_lip_uniform n δ κ pilotOf
          C A₀ Amax hn hδ hκ hu hC hP hWin).2
      -- hqpair is `0 ≤ Cq` in the uniform theorem's local Cq; align names.
      simpa [sc0, L, Klo, KhiU, Cq] using hqpair
    have h2 :
        0 ≤ (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq) :=
      mul_nonneg (div_nonneg (by norm_num) hn0.le)
        (add_nonneg
          (mul_nonneg (mul_nonneg (mul_nonneg hκ0 hn0.le) hC) hKHnn)
          (mul_nonneg hKqnn hCq))
    exact add_nonneg h1 h2
  refine ⟨K, hKnn, hKlt, ?_⟩
  simpa [K, θ, θ', sc0, L, Klo, KhiU, Cq, KH, KqFac] using hlip

/-- Uniform A-window contraction for *all* pairs with `0 ≤ t ≤ T`, given a
uniform Lip majorant `K₀ < 1` dominating the pair-dependent coefficient. -/
theorem emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform_forall
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ) (C A₀ Amax T K₀ : ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (hC : 0 ≤ C) (hT : 0 ≤ T) (hK0 : 0 ≤ K₀) (hK1 : K₀ < 1)
    (hP : ∀ s s',
      |pilotMaxAbs (pilotOf s) - pilotMaxAbs (pilotOf s')| ≤ C * prodAbs s s')
    (hWin : ∀ s,
      let sc := scalesFromPilots n δ κ (pilotOf s) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      2 * sc.B ≤ A₀ ∧ A₀ ≤ sc.A ∧ sc.A ≤ Amax)
    (hmaj : ∀ s s', 0 ≤ s.2 → s.2 ≤ T → 0 ≤ s'.2 → s'.2 ≤ T →
      let θ := learnNearGapHyper n δ κ (pilotOf s) hn hδ hκ hu
      let θ' := learnNearGapHyper n δ κ (pilotOf s') hn hδ hκ hu
      let sc0 := scalesFromPilots n δ κ (pilotOf 0) hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      let L := sc0.B / 2
      let Klo :=
        (L * sc0.r * Real.exp 1) *
          (((1 + L * sc0.r) / (sc0.r * (A₀ + 1 / sc0.r) ^ 2)) *
              Real.exp ((Amax - L) * sc0.r) +
            sc0.r * Real.exp ((Amax - L) * sc0.r))
      let KhiU :=
        (L * (sc0.B - L)) *
          ((1 / (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B))) *
              ((2 * sc0.r) *
                Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r))) +
            Real.exp ((nearGapH Amax sc0.r - L) * (2 * sc0.r)) *
              ((2 * nearGapH Amax sc0.r - sc0.B) /
                (nearGapH A₀ sc0.r * (nearGapH A₀ sc0.r - sc0.B)) ^ 2))
      let Cq := ((Klo + KhiU) / 2) * κ * (n : ℝ) * C
      let KH :=
        1 +
          (max (θ.H - θ.L) (θ'.H - θ'.L)) * (θ.q / θ.L) *
            (1 + (max θ.H θ'.H) * s'.2) *
            Real.exp (((max θ.H θ'.H) - θ.L) * s'.2)
      let KqFac :=
        (θ'.H - θ'.L) * (θ'.H / (θ.L * Real.exp ((θ'.H - θ'.L) * s'.2)))
      (θ.H - θ.L) ^ 2 / (2 * (n : ℝ)) +
          (2 / (n : ℝ)) * (κ * (n : ℝ) * C * KH + KqFac * Cq) ≤
        K₀) :
    ∃ K, 0 ≤ K ∧ K < 1 ∧
      ∀ s s', 0 ≤ s.2 → s.2 ≤ T → 0 ≤ s'.2 → s'.2 ≤ T →
        prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
            (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
          K * prodAbs s s' := by
  refine ⟨K₀, hK0, hK1, fun s s' hs0 hsT hs'0 hs'T => ?_⟩
  have hlip :=
    emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window_uniform n δ κ Z pilotOf
      C A₀ Amax hn hδ hκ hu hC hP hWin s s' hs'0
  have hmaj' := hmaj s s' hs0 hsT hs'0 hs'T
  refine le_trans hlip ?_
  exact mul_le_mul_of_nonneg_right hmaj' (prodAbs_nonneg s s')

/-- Geometric decay of adaptive near-gap iterates under a global Lip bound. -/
theorem emCoupleAdaptiveNearGapMap_iterate_prodAbs_le
    {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ Z : ℝ) (pilotOf : ℝ × ℝ → Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * universalNoiseScale n p δ * universalNoiseScale n p δ)
    (K : ℝ) (hK : 0 ≤ K)
    (hLip : ∀ s s',
      prodAbs (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s)
          (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu s') ≤
        K * prodAbs s s')
    (s s' : ℝ × ℝ) (k : ℕ) :
    prodAbs
        ((emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu)^[k] s)
        ((emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu)^[k] s') ≤
      K ^ k * prodAbs s s' :=
  prodAbs_iterate_le
    (emCoupleAdaptiveNearGapMap n δ κ Z pilotOf hn hδ hκ hu) K hK hLip s s' k

end GlmOracle.EmCoupleLearned
