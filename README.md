# GLM Oracle

Mathematical research on oracle properties of GLM-LASSO with coefficient-specific regularization and data-driven prior hyperparameter estimation.

The central question is to find and characterize proper hierarchical prior families and well-posed data-driven hyperparameter learning rules that yield oracle-compatible individual penalty weights, without cross-validation or externally prescribed sample-size-dependent hyperparameter sequences. No named prior family is assumed; inverse prior design and existence or impossibility results are central objectives. We investigate the learning rule, design regularity, initialization, support recovery and efficient asymptotic normality. We distinguish one-step estimation, global and local optima, and EM limit points.

See [research/QUESTION.md](research/QUESTION.md) for the mathematical specification and [research/FRONTIER.md](research/FRONTIER.md) for current proof obligations.

Shared mathematical infrastructure: [LeanWiki](https://github.com/ljofreflor/lean-wiki).

This repository contains no Lean. Formal proofs live in LeanWiki (the former `GlmOracle` library is `LeanWikiLib.OracleLasso` there) and are cited by module, declaration name and immutable commit SHA in [research/THEOREMS.md](research/THEOREMS.md). `scripts/check-architecture.sh` enforces this in CI.

## Status

Research specification and literature dependencies are being developed. No oracle theorem for learned hyperparameters, verified implementation of the proposed estimator, or originality claim is established by this specification.
