# glm-oracle research frontier

Updated after LeanWiki ingestion of Griffin–Brown NEG, Leng–Tran–Nott BaLasso, and Johnson–Lin–Zeng PEF (2026-12-07).

## Current research priority

The authoritative problem in QUESTION.md concerns **data-driven estimation of shared prior hyperparameters** for coefficient-specific LASSO rates. Previously studied sample-size-dependent hyperparameter sequences are oracle benchmarks, not a solution to automatic learning. Derive the needed rates from a specified estimation procedure or establish why that procedure cannot achieve them.

### Primary proof obligations (not yet formally established)

1. Derive sufficient oracle conditions from the weighted-LASSO theorem under explicit design and likelihood regularity.
2. Translate those conditions into an inverse problem for positive-rate mixing measures via $w=-(\log m)'$, Laplace representations and complete monotonicity; establish properness and moment conditions for candidate priors.
3. Investigate existence and construct at least one admissible prior family and a well-posed data-driven hyperparameter learning rule, or prove an impossibility result. Distinguish joint marginal MAP, empirical Bayes and hyperprior-based estimation, and fixed-$p$ from increasing-$p$ information about hyperparameters.
4. Derive stochastic oracle weight rates from that learning rule and prove one-step support recovery and efficient asymptotic normality under stated design assumptions. Do not impose the desired rates as the final solution.
5. Study full EM iterations separately. Fixed-prior impossibility and the unbounded joint Gamma objective are useful supporting counterexamples, not mandatory starting points.
6. Review Griffin–Brown, Leng–Tran–Nott and Johnson–Lin–Zeng for overlap before claiming novelty.


## Claim taxonomy (do not conflate)

| Type | Target for this project | LeanWiki / project status |
| --- | --- | --- |
| **Oracle inequality** | Weighted-LASSO error bounds under design regularity for GLM losses | RE⇒compatibility (`DesignConditions`); Huang–Zhang GIF scalar; vector GLM still open |
| **Selection consistency** | Exact support recovery for EM / one-step weights | General/high-dimensional case blocked: irrepresentable events and concentration; fixed-$p$ KKT strategy is an alternative to investigate |
| **Asymptotic normality** | $\sqrt n$ limits for active coefficients after selection | Knight–Fu / Geyer / Hjort–Pollard probabilistic halves pending |
| **Exact oracle recovery** | Computed estimator equals the oracle estimator | Fan–Xue–Zou digested; Lean has LLA fixed-point only |
| **Algorithmic convergence** | EM / LLA monotone or stationary | EM monotonicity for finite latents proved; LLA self-KKT fixed-point proved |
| **Hyperparameter learning** | Existence and oracle-compatible rates derived from the learning rule | Open; no verified oracle claim for estimated hyperparameters |

## Available LeanWiki lemmas

Recorded from the preceding literature batch; inspect the current declarations and verify the pinned dependency before relying on them:

* `LeanWikiLib.Statistics.DesignConditions.compatibility_of_restrictedEigenvalue`
* `LeanWikiLib.Analysis.ConvexArgmin.isMinOn_mem_closedBall_of_convex_approx_real`
* `LeanWikiLib.Probability.ExpectationMaximization.observedLogLik_mono_of_emStep`
* `LeanWikiLib.Probability.ExpFamilyCumulant` (Bernoulli/Poisson cumulants)
* `LeanWikiLib.Optimization.isMinOn_multistage_of_selfKKT`
* Prior: Huang–Zhang Bregman/KKT/Lemma1/GIF; GDP density/normalization; soft-threshold

## Verified project Lean (recorded status)

Lake package `GlmOracle` pins `../lean-wiki/LeanWikiLib`; recheck the pin and declarations before relying on this status.

| Declaration | Meaning |
| --- | --- |
| `gammaOracleWeight_eq` | Gamma mixer ⇒ $w(t)=(\alpha+1)/(\eta+t)$ |
| `gammaOracleWeight_eq_logPenalty` | Matches GDP / log-penalty derivative |
| `gammaOracleWeight_lt_of_large` | Fan–Li unbiasedness form |
| `gammaPenalty_oracleSparse_of_rates` | Johnson C.2(b) via log-penalty lower bound |
| `neg_emWeight_eq_gammaOracleWeight` | Griffin NEG shares the same Laplace-rate weight |

## Originality reassessment

**Not novel as a prior family:** Griffin NEG and Armagan GDP are the same marginal hierarchy (Normal–Exp–Gamma ↔ Laplace–Gamma). Closed-form weights and Gaussian MAP/one-step oracle theorems are antecedents.

**Related but distinct:** BaLasso uses Gamma-on-$\lambda_j^2$ + EB/Gibbs + LSA→GLM, not a characterization of Laplace-rate mixers $\pi_n$ for GLM EM oracle weights.

**Reusable target conditions:** Johnson C.2 is the right abstract Fan–Li-type criterion for penalized estimating functions (including GLM scores).

**Still open for this project:** which $\pi_n$ make $w_n$ satisfy C.2 for regular GLM scores; fixed-prior limitations; EM iteration vs one-step; inverse Laplace design of $\pi_n$; and whether a well-posed learning rule achieves the required rates.

## Continuing mathematical tasks

1. Map GDP / Exp-mixture weights onto Huang–Zhang weighted-LASSO KKT and identify design assumptions for oracle inequalities versus selection consistency.
2. For fixed-$p$ regular models, investigate a constructive restricted-estimator KKT witness and asymptotic score expansion before requiring high-dimensional machinery.
3. Separate necessary selection conditions (Pötscher–Schneider / weak irrepresentable) from sufficient RE/compatibility bounds; analyze the role of residual information.
4. Lift Hjort–Pollard deterministic nearness to probabilistic argmin asymptotics where required, with Knight–Fu / Geyer literature as relevant.
5. Prove C.2(a) for $\gamma_n=\alpha_n+1$ under $\sqrt n(\alpha_n+1)\to0$; specialize C.1 to logistic/Poisson scores using `ExpFamilyCumulant`; prove scalar/orthogonal GLM cases and seek fixed-$(\alpha,\eta)$ counterexamples.
6. Treat EM convergence (monotonicity in the finite-latent case) as distinct from oracle selection and hyperparameter consistency. Distinguish finite iterations, stationary points, global optima and one-step results.

Prioritize actual Lean proofs within glm-oracle, promoting general mathematical dependencies to LeanWiki. This frontier does not assert that the research obligations have been formally verified.

## Open blockers

* No selected, verified well-posed hyperparameter learning rule with proved oracle-compatible asymptotics.
* IMS PDFs: Knight–Fu 2000, Geyer 1994, Wu 1983 (previously registered in LeanWiki sources/pending.jsonl; check current acquisition status).
* Non-separable GLM Hessians $X^\top W(\beta)X$.
* Probability / selection consistency infrastructure, especially for increasing dimension.
* Measure-theoretic $E[\lambda\mid t]=w(t)$ for general $\pi$ beyond Gamma.

