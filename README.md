# GLM Oracle

Mathematical research on oracle properties of GLM-LASSO with coefficient-specific regularization and data-driven prior hyperparameter estimation.

The central question is whether a hierarchical prior family with unknown shared hyperparameters can yield oracle-compatible individual penalty weights through automatic estimation, without cross-validation or externally prescribed sample-size-dependent hyperparameter sequences. We investigate the learning rule, design regularity, initialization, support recovery and efficient asymptotic normality. We distinguish one-step estimation, global and local optima, and EM limit points.

See [research/QUESTION.md](research/QUESTION.md) for the mathematical specification and [research/FRONTIER.md](research/FRONTIER.md) for current proof obligations.

Shared mathematical infrastructure: [LeanWiki](https://github.com/ljofreflor/lean-wiki).

## Status

Research specification and literature dependencies are being developed. No oracle theorem for learned hyperparameters, verified implementation of the proposed estimator, or originality claim is established by this specification.
