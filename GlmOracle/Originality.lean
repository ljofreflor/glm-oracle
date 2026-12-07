/-
Copyright (c) 2026 glm-oracle contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: glm-oracle
-/

/-!
# Originality reassessment (literature batch Griffin / BaLasso / Johnson)

This module is documentation-only (no Lean theorems). It records the scientific
assessment after ingesting:

* Griffin–Brown (2007) NEG — WRAP CRiSM 07-2
* Leng–Tran–Nott (arXiv:1009.2300) BaLasso
* Johnson–Lin–Zeng (2008) Penalized Estimating Functions — PMC2850080

## What is already covered by antecedents

1. **NEG / GDP hierarchy.** Griffin NEG (Normal–Exp–Gamma) and Armagan GDP
   (Laplace–Gamma) are the same marginal prior family in different
   parameterizations. Closed-form EM / MAP weights `(α+1)/(η+t)` and Fan–Li
   thresholding / oracle asymptotics for **Gaussian linear models** are known.
2. **BaLasso.** Coefficient-specific `λ_j` with Gamma-on-`λ_j²` hierarchy,
   EB-EM / Gibbs, and LSA→GLM heuristics. Related motivation, different mixer
   and no proved GLM EM oracle theorem for Laplace-rate weights `w_n`.
3. **Johnson PEF.** Abstract Fan–Li-type Condition C.2 for general (possibly
   discrete) estimating functions; covers SCAD / ALASSO / log-penalty rates.
   Does not characterize which hierarchical priors induce oracle `q_n`.

## Remaining research gap (still open)

Characterize mixing measures `π_n` on Laplace rates such that the EM weight
```
w_n(t) = ∫ λ² e^{-tλ} dπ_n / ∫ λ e^{-tλ} dπ_n
```
satisfies Johnson C.2 (or Fan–Li criteria) for **regular GLM scores**, and
determine when EM iterations (not only one-step / MAP) achieve selection and
asymptotic normality. Fixed-prior limitations and inverse Laplace design of
`π_n` remain project-specific.

## Claim taxonomy reminder

Do not conflate oracle inequality, selection consistency, asymptotic normality,
exact oracle recovery, and EM monotonicity.
-/
