/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import LeanWikiLib.Optimization.IntrinsicThreshold
import Mathlib.Tactic

/-!
# RQ8 intrinsic hard/soft M-step (orthogonal)

Re-exports the distribution-agnostic mixed L1+L0 orthogonal M-step from
LeanWiki. The weights `w` and `g` are arbitrary nonnegative E-step means; no
prior family is prescribed.
-/

namespace GlmOracle.IntrinsicThresholdMStep

open LeanWikiLib.Optimization.IntrinsicThreshold

/-- Preferring the soft-threshold over zero is the absolute-pilot threshold
`|Z| > w/a + √(2g/a)`. -/
theorem hardSoft_threshold_characterization
    (a w g Z : ℝ) (ha : 0 < a) (hw : 0 ≤ w) (hg : 0 ≤ g)
    (hu : softCandidate a w Z ≠ 0) :
    intrinsicObj a w g Z (softCandidate a w Z) < intrinsicObj a w g Z 0 ↔
      w / a + Real.sqrt (2 * g / a) < |Z| :=
  soft_beats_zero_iff_abs_threshold a w g Z ha hw hg hu

/-- If soft-threshold vanishes, zero is a global minimizer of the mixed objective. -/
theorem zero_minimizes_when_soft_vanishes
    (a w g Z : ℝ) (ha : 0 < a) (hw : 0 ≤ w) (hg : 0 ≤ g)
    (h : softCandidate a w Z = 0) (b : ℝ) :
    intrinsicObj a w g Z 0 ≤ intrinsicObj a w g Z b :=
  isMinOn_intrinsicObj_zero_of_soft_zero a w g Z ha hw hg h b

/-- Absolute intrinsic threshold from arbitrary nonnegative E-step weights. -/
noncomputable def absThreshold (a w g : ℝ) : ℝ :=
  intrinsicAbsThreshold a w g

/-- Pilots below the intrinsic absolute threshold are hard-deleted. -/
theorem hardSoft_eq_zero_of_abs_le
    (a w g Z : ℝ) (ha : 0 < a) (hw : 0 ≤ w) (hg : 0 ≤ g)
    (hle : |Z| ≤ absThreshold a w g) :
    intrinsicHardSoft a w g Z = 0 :=
  intrinsicHardSoft_eq_zero_of_abs_le a w g Z ha hw hg
    (by simpa [absThreshold] using hle)

/-- Pilots above the intrinsic absolute threshold keep the soft candidate. -/
theorem hardSoft_eq_soft_of_abs_gt
    (a w g Z : ℝ) (ha : 0 < a) (hw : 0 ≤ w) (hg : 0 ≤ g)
    (hgt : absThreshold a w g < |Z|) :
    softCandidate a w Z ≠ 0 ∧
      intrinsicHardSoft a w g Z = softCandidate a w Z :=
  intrinsicHardSoft_eq_soft_of_abs_gt a w g Z ha hw hg
    (by simpa [absThreshold] using hgt)

end GlmOracle.IntrinsicThresholdMStep
