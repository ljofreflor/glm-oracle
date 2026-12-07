# glm-oracle research frontier

Updated after LeanWiki ingestion of Griffin–Brown NEG, Leng–Tran–Nott BaLasso, and Johnson–Lin–Zeng PEF (2026-12-07).

## Claim taxonomy (do not conflate)

| Type | Target for this project | LeanWiki / project status |
| --- | --- | --- |
| **Oracle inequality** | Weighted-LASSO error bounds under design regularity for GLM losses | RE⇒compatibility (`DesignConditions`); Huang–Zhang GIF scalar; vector GLM still open |
| **Selection consistency** | Exact support recovery for EM / one-step weights | Johnson C.2 predicates formalized; HD concentration still blocked |
| **Asymptotic normality** | √n limits for active coefficients after selection | Johnson Thm.1 digested (HTML); Knight–Fu / Geyer PDFs pending |
| **Exact oracle recovery** | Computed estimator equals the oracle estimator | Fan–Xue–Zou digested; Lean has LLA fixed-point only |
| **Algorithmic convergence** | EM / LLA monotone or stationary | EM mono finite latents proved; ≠ oracle support |

## Verified project Lean (this session)

Lake package `GlmOracle` pins `../lean-wiki/LeanWikiLib`.

| Declaration | Meaning |
| --- | --- |
| `gammaOracleWeight_eq` | Gamma mixer ⇒ `w(t)=(α+1)/(η+t)` |
| `gammaOracleWeight_eq_logPenalty` | Matches GDP / log-penalty derivative |
| `gammaOracleWeight_lt_of_large` | Fan–Li unbiasedness form |
| `gammaPenalty_oracleSparse_of_rates` | Johnson C.2(b) via log-penalty lower bound |
| `neg_emWeight_eq_gammaOracleWeight` | Griffin NEG shares the same Laplace-rate weight |

## Originality reassessment

**Not novel as a prior family:** Griffin NEG and Armagan GDP are the same marginal hierarchy (Normal–Exp–Gamma ↔ Laplace–Gamma). Closed-form weights and Gaussian MAP/one-step oracle theorems are antecedents.

**Related but distinct:** BaLasso uses Gamma-on-`λ_j²` + EB/Gibbs + LSA→GLM, not a characterization of Laplace-rate mixers `π_n` for GLM EM oracle weights.

**Reusable target conditions:** Johnson C.2 is the right abstract Fan–Li-type criterion for penalized estimating functions (including GLM scores).

**Still open for this project:** which `π_n` make `w_n` satisfy C.2 for regular GLM scores; fixed-prior limitations; EM iteration vs one-step; inverse Laplace design of `π_n`.

## Next mathematical tasks

1. Prove C.2(a) for `γ_n=α_n+1` under `√n(α_n+1)→0` (topology/ContinuousInv plumbing in LeanWiki).
2. Specialize C.1 to logistic/Poisson scores using `ExpFamilyCumulant`.
3. Scalar/orthogonal GLM case: soft-threshold with `gammaOracleWeight` and check selection.
4. Seek counterexamples for fixed `(α,η)` (no `n`-dependence).
5. When Johnson PDF arrives, formalize Thm.1 proof skeleton.

## Open blockers

* Johnson PDF (PMC placeholder); Knight–Fu / Geyer / Wu IMS PDFs.
* Non-separable GLM Hessians `Xᵀ W(β) X`.
* HD probability / selection consistency infrastructure.
* Measure-theoretic `E[λ|t]=w(t)` for general `π` beyond Gamma.
