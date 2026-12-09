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

end GlmOracle.EmpiricalBayesLearning
