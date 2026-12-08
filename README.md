# GLM Oracle

Mathematical research on oracle properties of GLM-LASSO with coefficient-specific regularization and data-driven prior hyperparameter estimation.

The central question is to find and characterize proper hierarchical prior families and well-posed data-driven hyperparameter learning rules that yield oracle-compatible individual penalty weights, without cross-validation or externally prescribed sample-size-dependent hyperparameter sequences. No named prior family is assumed; inverse prior design and existence or impossibility results are central objectives. We investigate the learning rule, design regularity, initialization, support recovery and efficient asymptotic normality. We distinguish one-step estimation, global and local optima, and EM limit points.

See [research/QUESTION.md](research/QUESTION.md) for the mathematical specification and [research/FRONTIER.md](research/FRONTIER.md) for current proof obligations.

Shared mathematical infrastructure: [LeanWiki](https://github.com/ljofreflor/lean-wiki).

## Lean verification before a pull request

The `Lean verification` workflow runs on branch pushes and pull requests, using the toolchain in `lean-toolchain`, the locked Lake manifest, and the exact LeanWiki commit in `ci/lean-wiki-revision`. The two repositories remain siblings; no local dependency path is changed.

From a workspace containing `glm-oracle/` and `lean-wiki/`, run:

```bash
cd glm-oracle
bash scripts/verify-lean.sh
```

The LeanWiki checkout must match the pinned SHA and its `LeanWikiLib/` directory must be clean. To intentionally advance that dependency, first verify and commit LeanWiki, update `ci/lean-wiki-revision` to its full SHA, and review any required lockfile/toolchain changes. Never silently resolve to a moving branch.

The script builds every Lean module under both libraries (including files not yet imported by their umbrella modules), checks build diagnostics for unfinished proofs, and audits transitive axioms of imported declarations by originating module. Only `propext`, `Classical.choice`, and `Quot.sound` are allowed. Any failure exits nonzero. Unfinished conjectures can be stated as precise unproved propositions, not as accepted proofs or custom axioms. A passing check does not establish semantic equivalence to a paper or a statistical theorem's intended meaning; review those separately.

Before opening a PR: run the local script, push the feature branch, and confirm that **Lean proof verification** succeeded on the exact commit to be reviewed. Do not open the PR on a failing or pending check. After opening the PR, the workflow runs again against the PR merge revision. To enforce the merge gate on GitHub, a repository administrator must configure the `main` branch rules to require pull requests and the `Lean proof verification` status check (prefer GitHub Actions as the expected source). The workflow alone does not enable branch protection.

## Status

Research specification and literature dependencies are being developed. No oracle theorem for learned hyperparameters, verified implementation of the proposed estimator, or originality claim is established by this specification.
