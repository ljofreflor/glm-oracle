# glm-oracle research frontier

Updated from LeanWiki literature batch (Huang–Zhang and related oracle / EM / design sources).

## Claim taxonomy (do not conflate)

| Type | Target for this project | LeanWiki status |
| --- | --- | --- |
| **Oracle inequality** | Weighted-LASSO error bounds under design regularity for GLM losses | RE⇒compatibility (`DesignConditions`); Huang–Zhang GIF scalar; vector GLM still open |
| **Selection consistency** | Exact support recovery for EM / one-step weights | Blocked: irrepresentable + HD concentration; van de Geer–Bühlmann digested |
| **Asymptotic normality** | $\sqrt n$ limits for active coefficients after selection | Blocked: Knight–Fu / Geyer / Hjort–Pollard probabilistic halves pending |
| **Exact oracle recovery** | Computed estimator equals the oracle estimator | Fan–Xue–Zou digested; Lean has LLA fixed-point only |
| **Algorithmic convergence** | EM / LLA monotone or stationary | **EM mono** finite latents proved; LLA self-KKT fixed-point proved |

## Newly available LeanWiki lemmas (use these)

* `LeanWikiLib.Statistics.DesignConditions.compatibility_of_restrictedEigenvalue`
* `LeanWikiLib.Analysis.ConvexArgmin.isMinOn_mem_closedBall_of_convex_approx_real`
* `LeanWikiLib.Probability.ExpectationMaximization.observedLogLik_mono_of_emStep`
* `LeanWikiLib.Probability.ExpFamilyCumulant` (Bernoulli/Poisson cumulants)
* `LeanWikiLib.Optimization.isMinOn_multistage_of_selfKKT`
* Prior: Huang–Zhang Bregman/KKT/Lemma1/GIF; GDP density/∫=1; soft-threshold

## Next mathematical tasks for glm-oracle

1. Map GDP / Exp-mixture weights $w_n(t)$ onto Huang–Zhang weighted Lasso KKT and ask which design condition is needed for an **oracle inequality** (not selection).
2. Separate **necessary** conditions for selection (Pötscher–Schneider / weak irrepresentable) from **sufficient** RE/compatibility.
3. Once Knight–Fu / Geyer PDFs arrive in LeanWiki inbox, lift Hjort–Pollard deterministic nearness to $\sqrt n$ argmin asymptotics for penalized GLM criteria.
4. Treat EM convergence (proved mono) as distinct from oracle selection: mono does not imply oracle support.

## Open blockers

* IMS PDFs: Knight–Fu 2000, Geyer 1994, Wu 1983 (registered in LeanWiki `sources/pending.jsonl`).
* Non-separable GLM Hessians $X^\top W(\beta)X`.
* HD probability / selection consistency infrastructure.
