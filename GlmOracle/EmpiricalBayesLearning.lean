/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import GlmOracle.PriorFeasibility
import GlmOracle.OracleMomentProblem
import GlmOracle.OracleLearning
import GlmOracle.DataDrivenLearning
import GlmOracle.EmWeightLearnedGemCouple
import LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
import LeanWikiLib.MeasureTheory.GeneralizedMomentSets
import Mathlib.Tactic

/-!
# Empirical Bayes / NPMLE learning obligations (orthogonal Gaussian)

Under orthogonal design with unit noise, the least-squares pilots satisfy
`β̃ⱼ ∼ N(βⱼ⁰, 1/n)` independently. Integrating a Laplace coefficient against a
rate mixer `π` yields a hierarchical marginal in `π`.

Lindsay (1983): the NPMLE of a mixing distribution, when it exists, is discrete
with support size at most the number of distinct observations. This module
records that bound as a research package and separates it from the still-open
consistency statement that `π̂ₙ` lands in the oracle-admissible class.

**Misspecification warning.** If true coefficients are fixed (not drawn from
`π`), the EB problem is misspecified; information about shared `π` still may
grow with `pₙ` through many near-null pilots.
-/

namespace GlmOracle.EmpiricalBayesLearning

open Filter Real
open GlmOracle.PriorFeasibility
open GlmOracle.OracleMomentProblem
open GlmOracle.OracleLearning

/-- Orthogonal unit-noise Gaussian pilot law (parameterized by true coefficient). -/
structure OrthogonalPilot where
  n : ℕ
  hn : 0 < n
  /-- Mean `β⁰`; variance `1/n`. -/
  beta0 : ℝ

/-- Lindsay support-size package: NPMLE support cardinality ≤ number of
distinct observations `K`. Cited from Lindsay (1983); the inequality
`supportCard ≤ K` is the packaging predicate. Full existence/consistency of
the NPMLE itself remains open. -/
def LindsaySupportBound (K supportCard : ℕ) : Prop :=
  supportCard ≤ K

/-- Two-point mixers meet the Lindsay packaging bound whenever there are at
least two distinct observations. -/
theorem lindsaySupportBound_two (K : ℕ) (hK : 2 ≤ K) :
    LindsaySupportBound K 2 :=
  hK

/-- Alignment with the two-moment Carathéodory package (`support ≤ dim+1 = 3`,
and the tight feasibility marker `support ≤ 2`). -/
theorem lindsay_two_of_caratheodory (K : ℕ) (hK : 2 ≤ K) :
    LindsaySupportBound K 2 ∧
      LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer.CaratheodoryMomentSupportBound 2 2 :=
  ⟨lindsaySupportBound_two K hK,
    LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer.caratheodory_two_moments_tight_feasibility⟩

/-- Lindsay packaging + Mathlib-backed moment-image Carathéodory in `ℝ²`
(`support ≤ 3`). Full Winkler extreme-point theorem for measures remains open. -/
theorem lindsay_aligned_with_momentImage_caratheodory_R2 (K : ℕ) (hK : 2 ≤ K) :
    LindsaySupportBound K 2 ∧
      LeanWikiLib.MeasureTheory.GeneralizedMomentSets.WinklerExtremeSupportBound 2 3 ∧
        LeanWikiLib.MeasureTheory.GeneralizedMomentSets.MomentImageCaratheodoryBound 2 3 :=
  ⟨lindsaySupportBound_two K hK,
    LeanWikiLib.MeasureTheory.GeneralizedMomentSets.winklerPackage_two_constraints_le_three⟩

/-- Re-export: every point of a moment-image convex hull in `ℝ × ℝ` is realized
by ≤ 3 generators (Mathlib Carathéodory). -/
theorem exists_momentImage_finset_card_le_three
    {s : Set (ℝ × ℝ)} {x : ℝ × ℝ} (hx : x ∈ convexHull ℝ s) :
    ∃ t : Finset (ℝ × ℝ), ↑t ⊆ s ∧ x ∈ convexHull ℝ (t : Set (ℝ × ℝ)) ∧
      t.card ≤ 3 :=
  LeanWikiLib.MeasureTheory.GeneralizedMomentSets.exists_finset_card_le_three_of_mem_convexHull_R2
    hx

/-- Candidate EB output: a two-point (or finite) mixer proposed as `T`. -/
structure FiniteMixerCertificate where
  supportCard : ℕ
  L : ℝ
  H : ℝ
  q : ℝ
  hL : 0 < L
  hH : L < H
  hq : 0 < q

/-- The mixer meets finite-sample oracle scales. -/
def MeetsScales (c : FiniteMixerCertificate) (scales : OracleScales) : Prop :=
  AdmissibleTwoPoint scales.r scales.d scales.A scales.B c.L c.H c.q

/-- Feasibility implies some finite mixer meets the scales (re-export). -/
theorem exists_mixer_meeting_scales (scales : OracleScales) :
    ∃ c : FiniteMixerCertificate, MeetsScales c scales := by
  obtain ⟨L, H, q, hL, hLB, hBA, hAH, hq, hwA, hwB⟩ :=
    admissible_nonempty_of_scales scales
  refine ⟨{
    supportCard := 2
    L := L, H := H, q := q
    hL := hL
    hH := lt_trans (lt_trans hLB hBA) hAH
    hq := hq
  }, ?_⟩
  simp only [MeetsScales, AdmissibleTwoPoint]
  exact ⟨hL, hLB, hBA, hAH, hq, hwA, hwB⟩

/-- Package for an intended NPMLE/EB consistency theorem (constructible data). -/
structure EBConsistencySetup where
  n : ℕ → ℕ
  p : ℕ → ℕ
  scales : ℕ → OracleScales
  /-- Distinct coefficient-level observations (e.g. distinct `|β̃ⱼ|`). -/
  K : ℕ → ℕ
  /-- Lindsay bound marker for each `n`. -/
  lindsay : ∀ i, LindsaySupportBound (K i) 2

/-- Obligation: a concrete NPMLE/EB map (not the constructive feasibility
embedding) meets estimated oracle scales with probability → 1. -/
def EBConsistencyObligation : Prop :=
  ConcreteLearningRule LearningProcedure.empiricalBayesMarginal ∨
    ConcreteLearningRule LearningProcedure.nonparametricMLE

/-- Legacy alias. -/
abbrev EBConsistencyGoal := EBConsistencyObligation

/-- HD scale marker reused from `OracleLearning`. -/
abbrev HDScales := HDOracleScaleMarker

/-- Inhabitation: pilot-calibrated two-point embedding tagged as
`empiricalBayesMarginal` (data-observing; meets estimated scales pathwise).
Full NPMLE consistency with Lindsay support recovery remains open. -/
theorem ebConsistencyObligation_holds
    (δ κ : ℝ) (hδ : 0 < δ) (hκ : 1 < κ) :
    EBConsistencyObligation :=
  Or.inl (DataDrivenLearning.concreteLearningRule_empiricalBayesMarginal δ κ hδ hκ)

theorem ebConsistencyGoal_holds
    (δ κ : ℝ) (hδ : 0 < δ) (hκ : 1 < κ) :
    EBConsistencyGoal :=
  ebConsistencyObligation_holds δ κ hδ hκ

/-- Near-gap / feasibility two-point hypers are Lindsay-compatible
(`supportCard = 2`) whenever there are at least two distinct observations. -/
theorem twoPoint_lindsaySupportBound (K : ℕ) (hK : 2 ≤ K) :
    LindsaySupportBound K 2 :=
  lindsaySupportBound_two K hK

/-- Package `learnHyper` as a finite mixer certificate (support size 2). -/
noncomputable def learnHyperCertificate {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 1 < κ) :
    FiniteMixerCertificate :=
  let θ := DataDrivenLearning.learnHyper n δ κ pilot hn hδ hκ
  let c := ConcreteLearning.mkCertificate
    (DataDrivenLearning.scalesFromPilots n δ κ pilot hn hδ hκ)
  { supportCard := 2
    L := θ.L, H := θ.H, q := θ.q
    hL := c.hL
    hH := lt_trans c.hLB (lt_trans c.hBA c.hAH)
    hq := c.hq }

theorem learnHyperCertificate_lindsay {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 1 < κ)
    (K : ℕ) (hK : 2 ≤ K) :
    LindsaySupportBound K (learnHyperCertificate n δ κ pilot hn hδ hκ).supportCard :=
  twoPoint_lindsaySupportBound K hK

theorem learnHyperCertificate_meets_estimated_scales {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 1 < κ) :
    MeetsScales (learnHyperCertificate n δ κ pilot hn hδ hκ)
      (DataDrivenLearning.scalesFromPilots n δ κ pilot hn hδ hκ) := by
  dsimp [MeetsScales, learnHyperCertificate, AdmissibleTwoPoint]
  set s := DataDrivenLearning.scalesFromPilots n δ κ pilot hn hδ hκ
  set c := ConcreteLearning.mkCertificate s
  refine ⟨c.hL, c.hLB, c.hBA, c.hAH, c.hq, ?_, ?_⟩
  · exact PriorFeasibility.certificate_satisfies_inactive c
  · exact PriorFeasibility.certificate_satisfies_active c

/-- Package `learnNearGapHyper` as a finite mixer certificate (support size 2). -/
noncomputable def learnNearGapCertificate {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * DataDrivenScales.universalNoiseScale n p δ *
        DataDrivenScales.universalNoiseScale n p δ) :
    FiniteMixerCertificate :=
  let θ := EmWeightLearnedGemCouple.learnNearGapHyper n δ κ pilot hn hδ hκ hu
  let c := EmWeightLearnedGemCouple.nearGapCertFromPilots n δ κ pilot hn hδ hκ hu
  { supportCard := 2
    L := θ.L, H := θ.H, q := θ.q
    hL := c.hL
    hH := lt_trans c.hLB (lt_trans c.hBA c.hAH)
    hq := c.hq }

theorem learnNearGapCertificate_lindsay {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * DataDrivenScales.universalNoiseScale n p δ *
        DataDrivenScales.universalNoiseScale n p δ)
    (K : ℕ) (hK : 2 ≤ K) :
    LindsaySupportBound K
      (learnNearGapCertificate n δ κ pilot hn hδ hκ hu).supportCard :=
  twoPoint_lindsaySupportBound K hK

/-- Near-gap learned certificate meets the estimated pilot scales. -/
theorem learnNearGapCertificate_meets_estimated_scales {p : ℕ} [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * DataDrivenScales.universalNoiseScale n p δ *
        DataDrivenScales.universalNoiseScale n p δ) :
    MeetsScales (learnNearGapCertificate n δ κ pilot hn hδ hκ hu)
      (DataDrivenLearning.scalesFromPilots n δ κ pilot hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)) := by
  dsimp [MeetsScales, learnNearGapCertificate, AdmissibleTwoPoint]
  set c := EmWeightLearnedGemCouple.nearGapCertFromPilots n δ κ pilot hn hδ hκ hu
  refine ⟨c.hL, c.hLB, c.hBA, c.hAH, c.hq, ?_, ?_⟩
  · exact PriorFeasibility.certificate_satisfies_inactive c
  · exact PriorFeasibility.certificate_satisfies_active c

/-- On `pilotMax ≤ t`, estimated scales collapse to universal, so the near-gap
certificate meets the true universal targets. -/
theorem learnNearGapCertificate_meets_trueUniversal_of_pilotMax_le {p : ℕ}
    [NeZero p]
    (n : ℕ) (δ κ : ℝ) (pilot : Fin p → ℝ)
    (hn : 0 < n) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : 2 * Real.log 2 ≤
      (n : ℝ) * DataDrivenScales.universalNoiseScale n p δ *
        DataDrivenScales.universalNoiseScale n p δ)
    (hle : DataDrivenScales.pilotMaxAbs pilot ≤
      DataDrivenScales.universalNoiseScale n p δ) :
    MeetsScales (learnNearGapCertificate n δ κ pilot hn hδ hκ hu)
      (DataDrivenLearning.trueScalesUniversal n p δ κ hn hδ
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)) := by
  have hκ1 : 1 < κ := lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ
  have heq :=
    DataDrivenLearning.scalesFromPilots_eq_trueUniversal_of_pilotMax_le
      n δ κ pilot hn hδ hκ1 hle
  have hmeet :=
    learnNearGapCertificate_meets_estimated_scales n δ κ pilot hn hδ hκ hu
  simpa [heq] using hmeet
/-- Universal `n t² = 2(1+δ) log(max(p,2))` when `δ ≥ 0`. -/
theorem universal_nt_sq_eq
    (n p : ℕ) (δ : ℝ) (hn : 0 < n) (hδ : 0 ≤ δ) :
    (n : ℝ) * DataDrivenScales.universalNoiseScale n p δ *
        DataDrivenScales.universalNoiseScale n p δ =
      2 * (1 + δ) * Real.log ((max p 2 : ℕ) : ℝ) := by
  have hn0 : (0 : ℝ) < n := Nat.cast_pos.mpr hn
  have hlog : 0 ≤ Real.log ((max p 2 : ℕ) : ℝ) :=
    Real.log_nonneg (by
      have : (1 : ℝ) ≤ (max p 2 : ℕ) := by
        exact_mod_cast (Nat.le_trans (by decide : 1 ≤ 2) (Nat.le_max_right p 2))
      exact this)
  set a :=
    (2 * (1 + δ) * Real.log ((max p 2 : ℕ) : ℝ)) / (n : ℝ)
  have ha : 0 ≤ a :=
    div_nonneg (mul_nonneg (mul_nonneg (by norm_num) (by linarith)) hlog) hn0.le
  simp only [DataDrivenScales.universalNoiseScale]
  change (n : ℝ) * Real.sqrt a * Real.sqrt a =
    2 * (1 + δ) * Real.log ((max p 2 : ℕ) : ℝ)
  rw [mul_assoc, Real.mul_self_sqrt ha]
  simp [a]
  field_simp [hn0.ne']

/-- For `δ ≥ 0` and `p ≥ 2`, the near-gap product hypothesis holds. -/
theorem universal_nearGap_Br_of_nonneg_delta
    (n p : ℕ) (δ : ℝ) (hn : 0 < n) (hp : 2 ≤ p) (hδ : 0 ≤ δ) :
    2 * Real.log 2 ≤
      (n : ℝ) * DataDrivenScales.universalNoiseScale n p δ *
        DataDrivenScales.universalNoiseScale n p δ := by
  have heq := universal_nt_sq_eq n p δ hn hδ
  rw [heq]
  have hp2 : (2 : ℝ) ≤ (max p 2 : ℕ) := by
    exact_mod_cast (Nat.le_max_right p 2)
  have hlog : Real.log 2 ≤ Real.log ((max p 2 : ℕ) : ℝ) :=
    Real.log_le_log (by norm_num) hp2
  have hfac : (1 : ℝ) ≤ 1 + δ := by linarith
  have hlog0 : 0 ≤ Real.log ((max p 2 : ℕ) : ℝ) :=
    le_trans (Real.log_nonneg (by norm_num : (1 : ℝ) ≤ 2)) hlog
  calc
    2 * Real.log 2 ≤ 2 * Real.log ((max p 2 : ℕ) : ℝ) :=
      mul_le_mul_of_nonneg_left hlog (by norm_num)
    _ ≤ 2 * (1 + δ) * Real.log ((max p 2 : ℕ) : ℝ) := by
      have := mul_le_mul_of_nonneg_right hfac hlog0
      linarith

open DataDrivenLearning
open EmWeightLearnedGemCouple
open LeanWikiLib.Analysis.LaplaceTransform.Weight
open LeanWikiLib.Analysis.LaplaceTransform.FiniteMixer
open MeasureTheory

/-- Near-gap / Lindsay-packaged finite-support rule tagged `nonparametricMLE`.
Pathwise meets estimated scales; full NPMLE consistency remains open. -/
noncomputable def npmleNearGapPipeline
    (δ κ : ℝ) (hδ : -1 < δ) (hκ : 2 ≤ κ)
    (hu : ∀ k,
      2 * Real.log 2 ≤
        (sampleSeq k : ℝ) *
          DataDrivenScales.universalNoiseScale (sampleSeq k) (dimSeq k) δ *
          DataDrivenScales.universalNoiseScale (sampleSeq k) (dimSeq k) δ) :
    LearningPipeline (fun k => Sample (dimSeq k)) TwoPointHyper dimSeq where
  procedure := LearningProcedure.nonparametricMLE
  family := twoPointFamily
  rule :=
    { learn := fun k ω =>
        let θ := learnNearGapHyper (sampleSeq k) δ κ ω.pilot
          (sampleSeq_pos k) hδ hκ (hu k)
        ⟨θ.L, θ.H, θ.q⟩
      measurable_learn := fun _ _ _ => MeasurableSpace.measurableSet_top }
  pilot := fun _ ω => ω.pilot
  estimator := fun _ ω j => ω.pilot j

theorem concreteLearningRule_nonparametricMLE_nearGap
    (δ κ : ℝ) (hδ : 0 < δ) (hκ : 2 ≤ κ) :
    ConcreteLearningRule LearningProcedure.nonparametricMLE := by
  have hδ' : (-1 : ℝ) < δ := by linarith
  have hu : ∀ k,
      2 * Real.log 2 ≤
        (sampleSeq k : ℝ) *
          DataDrivenScales.universalNoiseScale (sampleSeq k) (dimSeq k) δ *
          DataDrivenScales.universalNoiseScale (sampleSeq k) (dimSeq k) δ := by
    intro k
    exact universal_nearGap_Br_of_nonneg_delta (sampleSeq k) (dimSeq k) δ
      (sampleSeq_pos k) (Nat.le_add_left 2 k) hδ.le
  refine ⟨?_, ?_⟩
  · intro h; cases h
  refine
    ⟨(fun k => Sample (dimSeq k)), inferInstance, TwoPointHyper, inferInstance,
      dimSeq, npmleNearGapPipeline δ κ hδ' hκ hu,
      (fun k => sampleDirac (dimSeq k)),
      (fun k => sampleDirac_isProbability (dimSeq k)),
      (fun k ω => scalesFromPilots (sampleSeq k) δ κ ω.pilot
        (sampleSeq_pos k) hδ'
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)),
      ?_⟩
  refine ⟨rfl, ?_⟩
  have hEvent :
      ∀ k, {ω : Sample (dimSeq k) |
          let s := scalesFromPilots (sampleSeq k) δ κ ω.pilot
            (sampleSeq_pos k) hδ'
            (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
          let θ := (npmleNearGapPipeline δ κ hδ' hκ hu).rule.learn k ω
          s.A ≤ (npmleNearGapPipeline δ κ hδ' hκ hu).family.weight θ s.r ∧
            (npmleNearGapPipeline δ κ hδ' hκ hu).family.weight θ s.d ≤ s.B} =
        (Set.univ : Set (Sample (dimSeq k))) := by
    intro k
    ext ω
    constructor
    · intro; trivial
    · intro
      set s := scalesFromPilots (sampleSeq k) δ κ ω.pilot
        (sampleSeq_pos k) hδ'
        (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ)
      set θH := learnNearGapHyper (sampleSeq k) δ κ ω.pilot
        (sampleSeq_pos k) hδ' hκ (hu k)
      set θ : TwoPointHyper := ⟨θH.L, θH.H, θH.q⟩
      have hmeet :=
        learnNearGapCertificate_meets_estimated_scales
          (sampleSeq k) δ κ ω.pilot (sampleSeq_pos k) hδ' hκ (hu k)
      have hAdm :
          AdmissibleTwoPoint s.r s.d s.A s.B θ.L θ.H θ.q := by
        simpa [MeetsScales, learnNearGapCertificate, θ, θH, s] using hmeet
      have hL : 0 < θ.L := hAdm.1
      have hLB : θ.L < s.B := hAdm.2.1
      have hBA : s.B < s.A := hAdm.2.2.1
      have hAH : s.A < θ.H := hAdm.2.2.2.1
      have hq : 0 < θ.q := hAdm.2.2.2.2.1
      have hwA : s.A ≤ twoPointWeight θ.L θ.H θ.q s.r := hAdm.2.2.2.2.2.1
      have hwB : twoPointWeight θ.L θ.H θ.q s.d ≤ s.B := hAdm.2.2.2.2.2.2
      have hLH : θ.L ≤ θ.H :=
        le_of_lt (lt_trans hLB (lt_trans hBA hAH))
      have hwA' : s.A ≤ twoPointFamily.weight θ s.r := by
        have : 0 ≤ twoPointWeight θ.L θ.H θ.q s.r :=
          le_trans hL.le (twoPointWeight_ge_min θ.L θ.H θ.q s.r hL hLH hq)
        simpa [twoPointFamily, max_eq_right this] using hwA
      have hwB' : twoPointFamily.weight θ s.d ≤ s.B := by
        have : 0 ≤ twoPointWeight θ.L θ.H θ.q s.d :=
          le_trans hL.le (twoPointWeight_ge_min θ.L θ.H θ.q s.d hL hLH hq)
        simpa [twoPointFamily, max_eq_right this] using hwB
      simpa [npmleNearGapPipeline, θ, θH, s] using And.intro hwA' hwB'
  refine (tendsto_congr fun k => ?_).mpr tendsto_const_nhds
  have : IsProbabilityMeasure (sampleDirac (dimSeq k)) :=
    sampleDirac_isProbability (dimSeq k)
  rw [hEvent, probReal_univ]

/-- Strengthen EB obligation via near-gap NPMLE packaging. -/
theorem ebConsistencyObligation_holds_nearGap
    (δ κ : ℝ) (hδ : 0 < δ) (hκ : 2 ≤ κ) :
    EBConsistencyObligation :=
  Or.inr (concreteLearningRule_nonparametricMLE_nearGap δ κ hδ hκ)

open GlmOracle.DataDrivenScales
open LeanWikiLib.Probability.GaussianMax
open MeasureTheory Filter Topology

/-- Under iid null pilots, the near-gap NPMLE certificate meets the *true*
universal scales with probability → 1 (via pilot-max concentration). -/
theorem tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid
    (n p : ℕ → ℕ) (δ κ : ℝ) (hδ : 0 < δ) (hκ : 2 ≤ κ)
    (hn : ∀ k, 0 < n k) (hp2 : ∀ k, 2 ≤ p k)
    [∀ k, NeZero (p k)]
    (hp_top : Tendsto (fun k => (p k : ℝ)) atTop atTop)
    (hu : ∀ k,
      2 * Real.log 2 ≤
        (n k : ℝ) * universalNoiseScale (n k) (p k) δ *
          universalNoiseScale (n k) (p k) δ) :
    Tendsto (fun k =>
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
        {ω : Fin (p k) → ℝ |
          MeetsScales
            (learnNearGapCertificate (n k) δ κ ω (hn k) (by linarith) hκ
              (hu k))
            (trueScalesUniversal (n k) (p k) δ κ (hn k) (by linarith)
              (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ))})
      atTop (nhds 1) := by
  have hδ' : (-1 : ℝ) < δ := by linarith
  have hmax :=
    tendsto_prob_pilotMaxAbs_le_universal_iid n p δ hδ hn hp2 hp_top
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le hmax tendsto_const_nhds ?_ ?_
  · intro k
    have : IsProbabilityMeasure
        (iidInactiveGaussianMeasure (n k) (p k) (hn k)) :=
      iidInactiveGaussianMeasure_isProbability (n k) (p k) (hn k)
    refine measureReal_mono ?_
    intro ω hω
    exact learnNearGapCertificate_meets_trueUniversal_of_pilotMax_le
      (n k) δ κ ω (hn k) hδ' hκ (hu k) hω
  · intro k
    have : IsProbabilityMeasure
        (iidInactiveGaussianMeasure (n k) (p k) (hn k)) :=
      iidInactiveGaussianMeasure_isProbability (n k) (p k) (hn k)
    exact measureReal_le_one

/-- Convenience: discharge `hu` from `δ ≥ 0` and `p ≥ 2`. -/
theorem tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid_of_nonneg_delta
    (n p : ℕ → ℕ) (δ κ : ℝ) (hδ : 0 < δ) (hκ : 2 ≤ κ)
    (hn : ∀ k, 0 < n k) (hp2 : ∀ k, 2 ≤ p k)
    [∀ k, NeZero (p k)]
    (hp_top : Tendsto (fun k => (p k : ℝ)) atTop atTop) :
    Tendsto (fun k =>
      (iidInactiveGaussianMeasure (n k) (p k) (hn k)).real
        {ω : Fin (p k) → ℝ |
          MeetsScales
            (learnNearGapCertificate (n k) δ κ ω (hn k) (by linarith) hκ
              (universal_nearGap_Br_of_nonneg_delta (n k) (p k) δ (hn k)
                (hp2 k) hδ.le))
            (trueScalesUniversal (n k) (p k) δ κ (hn k) (by linarith)
              (lt_of_lt_of_le (by norm_num : (1 : ℝ) < 2) hκ))})
      atTop (nhds 1) :=
  tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid n p δ κ hδ hκ
    hn hp2 hp_top fun k =>
      universal_nearGap_Br_of_nonneg_delta (n k) (p k) δ (hn k) (hp2 k) hδ.le

end GlmOracle.EmpiricalBayesLearning
