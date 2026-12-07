/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/
import LeanWikiLib.Shrinkage.EmWeight
import LeanWikiLib.Shrinkage.NormalExpGamma
import LeanWikiLib.Statistics.OraclePenaltyConditions
import Mathlib.Tactic

/-!
# Project-specific EM oracle weights

Candidate one-step / EM weight from a Laplace-rate mixer `π_n`:
```
w_n(t) = (∫ λ² e^{-t λ} dπ_n) / (∫ λ e^{-t λ} dπ_n).
```

For `π = Gamma(α,η)` this equals `(α+1)/(η+t)` (LeanWiki `gammaEmWeight_eq`),
which is the GDP / Griffin–NEG (Laplace-rate view) log-penalty derivative.

This file records the Gamma closed form as the project's first verified weight
identity and links it to Johnson–Lin–Zeng C.2 predicates.
-/

namespace GlmOracle

open LeanWikiLib.Shrinkage
open LeanWikiLib.Statistics
open Filter

/-- Project EM weight for a Gamma mixer on Laplace rates. -/
noncomputable abbrev gammaOracleWeight (α η t : ℝ) : ℝ :=
  gammaEmWeight α η t

/-- Verified closed form: Gamma mixer ⇒ GDP / log-penalty weight. -/
theorem gammaOracleWeight_eq
    (α η t : ℝ) (hα : 0 < α) (hη : 0 < η) (ht : 0 ≤ t) :
    gammaOracleWeight α η t = (α + 1) / (η + t) :=
  gammaEmWeight_eq α η t hα hη ht

/-- Same weight as the log-penalty / double-Pareto derivative factor. -/
theorem gammaOracleWeight_eq_logPenalty
    (α η t : ℝ) (hα : 0 < α) (hη : 0 < η) (ht : 0 ≤ t) :
    gammaOracleWeight α η t = logPenaltyWeight (α + 1) η t :=
  gammaEmWeight_eq_logPenaltyWeight α η t hα hη ht

/-- Fan–Li / Johnson unbiasedness form at large signals. -/
theorem gammaOracleWeight_lt_of_large
    (α η t ε : ℝ) (hα : 0 < α) (hη : 0 < η) (hε : 0 < ε)
    (ht : (α + 1) / ε - η < t) (ht0 : 0 ≤ t) :
    gammaOracleWeight α η t < ε :=
  gammaEmWeight_lt_of_large α η t ε hα hη hε ht ht0

/-- Hyperparameter sequences inducing `q_n(t) = (α_n+1)/(η_n+t)`. -/
noncomputable def gammaPenaltySeq
    (α η : ℕ → ℝ) (hα1 : ∀ n, 0 ≤ α n + 1) (hη : ∀ n, 0 < η n) :
    PenaltyDerivSeq :=
  logPenaltyDerivSeq_of_pos (fun n => α n + 1) η hα1 hη

/-- If `n (α_n+1)/(η_n + M/√n) → ∞`, then Johnson C.2(b) holds for the Gamma
weight sequence (via the LeanWiki log-penalty lower bound). -/
theorem gammaPenalty_oracleSparse_of_rates
    (α η : ℕ → ℝ) (hα1 : ∀ n, 0 ≤ α n + 1) (hη : ∀ n, 0 < η n)
    (hdiv : ∀ M : ℝ, 0 < M →
      Tendsto (fun n : ℕ =>
        (n : ℝ) * ((α n + 1) / (η n + M / (n : ℝ).sqrt))) atTop atTop)
    (M : ℝ) (hM : 0 < M) :
    Tendsto (fun n : ℕ =>
      (n : ℝ) * sInf ((fun t : ℝ =>
        (gammaPenaltySeq α η hα1 hη).q n t) '' Set.Icc 0 (M / (n : ℝ).sqrt)))
      atTop atTop :=
  logPenalty_oracleSparse_of_lower (fun n => α n + 1) η hα1 hη hdiv M hM

/-- Griffin–Brown NEG shares the same Laplace-rate EM weight as GDP / Gamma. -/
theorem neg_emWeight_eq_gammaOracleWeight
    (α η t : ℝ) (hα : 0 < α) (hη : 0 < η) (ht : 0 ≤ t) :
    gammaEmWeight α η t = logPenaltyWeight (α + 1) η t :=
  LeanWikiLib.Shrinkage.NEG.neg_emWeight_eq_logPenalty α η t hα hη ht

end GlmOracle
