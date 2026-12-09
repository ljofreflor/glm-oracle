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

end GlmOracle.EmCoupleLearned
