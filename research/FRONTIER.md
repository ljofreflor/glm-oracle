# glm-oracle research frontier

## Current research priority

The authoritative problem in QUESTION.md now concerns **data-driven estimation of shared prior hyperparameters** for coefficient-specific LASSO rates. Previously studied sample-size-dependent hyperparameter sequences are oracle benchmarks, not a solution to automatic learning. The project must derive the needed rates from a specified estimation procedure or establish why that procedure cannot achieve them.

### New primary proof obligations (not yet formally established)

1. Define the candidate joint EM/ECM objective and hyperparameter updates for Gamma mixing; distinguish joint marginal MAP from empirical Bayes and hyperprior-based estimation.
2. Formalize the unboundedness counterexample for unrestricted joint Gamma mixing: at $\beta=0$, fixed $a>0$, and finite $\ell_n(0)$, the log objective diverges as $b\downarrow0$.
3. Investigate well-posed data-driven alternatives and the asymptotic behavior of their hyperparameter estimates; distinguish fixed-$p$ from increasing-$p$ information about hyperparameters.
4. Establish or refute the oracle weight rates for the learned hyperparameters and connect them to one-step support recovery and efficient asymptotic normality under explicit design assumptions.
5. Study the full EM iterations separately. Prior impossibility and inverse prior design remain supporting lines of research.
6. Review Griffin–Brown, Leng–Tran–Nott and Johnson–Lin–Zeng for overlap before claiming novelty.

## Claim taxonomy (do not conflate)

| Type | Target for this project | LeanWiki status |
| --- | --- | --- |
| **Oracle inequality** | Weighted-LASSO error bounds under design regularity for GLM losses | RE⇒compatibility (DesignConditions); Huang–Zhang GIF scalar; vector GLM still open |
| **Selection consistency** | Exact support recovery for EM / one-step weights | General/high-dimensional case blocked: irrepresentable events and concentration; fixed-$p$ KKT strategy is an alternative to investigate |
| **Asymptotic normality** | $\sqrt n$ limits for active coefficients after selection | Knight–Fu / Geyer / Hjort–Pollard probabilistic halves pending |
| **Exact oracle recovery** | Computed estimator equals the oracle estimator | Fan–Xue–Zou digested; Lean has LLA fixed-point only |
| **Algorithmic convergence** | EM / LLA monotone or stationary | EM monotonicity for finite latents proved; LLA self-KKT fixed-point proved |
| **Hyperparameter learning** | Existence and oracle-compatible rates derived from the learning rule | Open; no verified oracle claim for estimated hyperparameters |

## Available LeanWiki lemmas (recorded from the preceding literature batch)

* LeanWikiLib.Statistics.DesignConditions.compatibility_of_restrictedEigenvalue
* LeanWikiLib.Analysis.ConvexArgmin.isMinOn_mem_closedBall_of_convex_approx_real
* LeanWikiLib.Probability.ExpectationMaximization.observedLogLik_mono_of_emStep
* LeanWikiLib.Probability.ExpFamilyCumulant (Bernoulli/Poisson cumulants)
* LeanWikiLib.Optimization.isMinOn_multistage_of_selfKKT
* Prior: Huang–Zhang Bregman/KKT/Lemma1/GIF; GDP density/normalization; soft-threshold

Inspect the current LeanWiki declarations and verify the pinned dependency before relying on them.

## Continuing mathematical tasks

1. Map GDP / Exp-mixture weights onto Huang–Zhang weighted Lasso KKT and identify design assumptions for oracle inequalities versus selection consistency.
2. For fixed-p regular models, investigate a constructive restricted-estimator KKT witness and asymptotic score expansion before requiring high-dimensional machinery.
3. Separate necessary selection conditions (Pötscher–Schneider / weak irrepresentable) from sufficient RE/compatibility bounds; analyze the role of residual information.
4. Lift Hjort–Pollard deterministic nearness to probabilistic argmin asymptotics where required, with Knight–Fu / Geyer literature as relevant.
5. Treat EM convergence (monotonicity in the finite-latent case) as distinct from oracle selection and from hyperparameter consistency.

## Open blockers

* No selected, verified well-posed hyperparameter learning rule with proved oracle-compatible asymptotics.
* IMS PDFs: Knight–Fu 2000, Geyer 1994, Wu 1983 (previously registered in LeanWiki sources/pending.jsonl; check current acquisition status).
* Non-separable GLM Hessians $X^\top W(\beta)X$.
* Probability / selection consistency infrastructure, especially for increasing dimension.

Prioritize actual Lean proofs within glm-oracle, promoting general mathematical dependencies to LeanWiki. This frontier does not assert that the new research obligations have been formally verified.
