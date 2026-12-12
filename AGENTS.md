# GLM Oracle — research instructions

glm-oracle is a **scientific research repository**. It exists to produce papers: LaTeX manuscripts, analytical proofs, research questions, conjectures, counterexamples, bibliography, literature reviews, Python/R experiments, figures, tables and research documentation. LeanWiki is the shared, domain-independent mathematical knowledge base and the only repository that contains Lean code. Do not duplicate LeanWiki's acquisition, digestion or verification tools here.

## Repository architecture (permanent)

These rules apply to every session, agent, branch and pull request and take precedence over any older instruction.

There are three kinds of repositories:

- **LeanWiki** (`lean-wiki`): the only repository authorized to contain Lean code. It holds definitions, lemmas, theorems, formal proofs, paper formalizations, reusable libraries, axiom audits, Lean tests, the Lean toolchain, Lake configuration, Lean CI/CD, dependency graphs and the documentation linking formal results to sources. Formalizations are organized by mathematical content, not by the research project that motivated them.
- **Scientific research repositories** (this repository and other research projects).
- **Software repositories**: dedicated Python or R packages (algorithms, APIs, tests, benchmarks, tutorials, packaging). They contain no Lean code. Extract one only when an algorithm is mature; do not create repositories prematurely.

This repository **must not contain**: Lean source files, Lean theorem wrappers, project-specific Lean namespaces, Lean code embedded in documentation, Lean axiom-audit files, Lean toolchain configuration, Lake configuration, Lean compilation scripts, vendored Lean libraries, LeanWiki Git submodules, or Lean-specific CI/CD. It never imports LeanWiki as a compiled dependency.

Mathematical guarantees cite the corresponding LeanWiki declarations: module, exact declaration name and immutable LeanWiki commit SHA, recorded in `research/THEOREMS.md`. CI here may check, through GitHub metadata, that referenced declarations exist at the recorded revision; it never compiles Lean.

Never delete a unique mathematical result before its migrated LeanWiki version has compiled, passed the transitive axiom audit, and been merged.

## Primary scientific objective

Read `research/QUESTION.md` as the authoritative research specification.

The primary objective is to **derive** the distribution of the individual LASSO regularization rates from mathematical and statistical requirements, not to choose a named distribution in advance. The target is a hierarchical prior on coefficient-specific Laplace rates, together with an EM/ECM estimator for regularized (generalized) linear models, such that the estimator:

- learns its regularization parameters from the observed data, without cross-validation and without arbitrarily fixed numerical hyperparameters;
- performs exact variable selection and is selection consistent;
- has efficient asymptotic normality on the active coefficients;
- works in genuinely high-dimensional and non-orthogonal designs and approaches optimal beta-min conditions;
- is coordinatewise affine invariant.

Determine whether such a prior exists, characterize it where possible, and otherwise prove the strongest impossibility theorem or counterexample. Do not presume the conjecture is true.

The Gamma–Exponential rate hierarchy (and its improper `a = 0` limit) is a **benchmark and an existence witness**, not the final prior family. Hard-coded values of its hyperparameters `a` and `c` are used only to reproduce established results and are never presented as the solution of the research problem.

RQ1 (inverse characterization of admissible rate laws), RQ8 (EM/ECM realization of the selection operator), RQ9 (emergence of spike-and-slab or `L0` structure) and RQ10 (coordinatewise affine invariance) are interconnected parts of one inverse problem. Do not pursue them as independent tracks. Do not introduce Dirichlet processes or open unrelated Bayesian nonparametric research tracks.

Distinguish a fixed prior family with learned hyperparameters from a prior with fixed numerical hyperparameters and from a prescribed sequence of priors. The asymptotic behavior of the learned hyperparameters and resulting weights is a central proof obligation, not an assumption. Externally specified oracle rates are benchmarks and conditional lemmas only. Do not hide an externally selected regularization parameter inside an initialization constant; distinguish deterministic dimension-calibrated rules from genuinely data-adaptive rules.

Specify the actual model, likelihood normalization, dispersion, prior parameterization (proper or improper, with the full joint measure written explicitly), objective, initialization and EM/ECM updates. Distinguish joint marginal MAP, empirical Bayes marginal likelihood integrating out coefficients, nonparametric mixture likelihood, and hierarchical estimation with hyperpriors. Establish existence and well-posedness (including posterior propriety for improper measures), boundary degeneracy and identifiability, and account for the finite number of coefficient-level observations at fixed `p` or fixed support size.

## Inverse prior research (permanent rules)

- **Derive, do not assume, singular structure.** A spike-and-slab prior, an `L0` penalty, the number of mixture components, the slab distribution, and the location and mass of any singular component must follow from the optimization or learning problem. Never define an admissible class that already contains the desired conclusion. A counterexample showing that oracle requirements do not force a singular component is a valid result.
- **Three different objects.** Keep separate: the rate law `π`, its size-biased law `ν(dλ) = λπ(dλ)/E_π[λ]`, and the induced law of the coefficients. Limits of one do not determine limits of the others without proof.
- **Regularity at the origin.** Do not require differentiability or continuity of the limiting penalty at `t = 0`. Work with complete monotonicity on the open half-line `(0, ∞)`, state the boundary convention at `t = 0` explicitly, and represent boundary atoms (rates at `λ = ∞`, coefficients at `β = 0`) as explicit masses, not as infinite numerical weights. Treat the boundary `λ = 0` separately; do not impose an arbitrary positive lower bound on rates for compactness.
- **Mixed reference measures.** When a model contains an atom at zero, fix the coefficient units and the mixed reference measure before writing densities, penalties or MAP estimators. Do not apply Lebesgue-density MAP formulas to mixed discrete–continuous models.
- **One estimator per risk.** A risk functional or variational problem refers to one precisely defined estimator: exact marginal penalized minimizer, one-step weighted LASSO, finite EM iterates, EM fixed points, or posterior inclusion / model-probability estimators. Do not transfer optimality between them without proof.
- **Benchmark, learning rule, transfer.** Separate (i) an oracle variational benchmark that may use unknown population quantities, (ii) a feasible data-driven learning rule that never receives the true support, sparsity or beta-min, and (iii) the proof transferring optimality or adaptivity from (i) to (ii). An existence theorem for an admissible measure is not a learning theorem.
- **Affine invariance.** Coordinatewise affine invariance (one column `X'_j = A X_j + B 1`, `A ≠ 0`, with an unpenalized intercept, extended by composition) is an admissibility requirement for priors, learning rules, initialization, stopping, selection and certificates. Express beta-min in standardized units. Transformations mixing columns are out of scope.
- **Sufficient versus necessary.** Do not assume every decreasing weight function or every concave penalty comes from a positive Laplace-rate mixture. Distinguish sufficient (Bernstein-function) conditions from necessary and sufficient (complete-monotonicity) conditions. Do not treat conservative sufficient rate conditions as necessary.

## Research workflow

Begin with scalar and orthogonal Gaussian regression, then non-orthogonal and high-dimensional Gaussian designs, then GLMs under justified regularity conditions. State additional assumptions for high-dimensional extensions explicitly. Investigate impossibility results and counterexamples. Review Adaptive LASSO, generalized double Pareto, Bayesian Hyper-Lassos, Bayesian Adaptive Lasso, reweighted ℓ1, LLA, spike-and-slab LASSO, Gap Safe screening and related literature before claiming novelty.

Distinguish deterministic and data-dependent weights, one-step weighted LASSO, finite EM iterations, stationary points, local and global optima and EM limit points; deterministic and random stopping indices. Keep selection consistency, efficient asymptotic normality, oracle inequalities, exact oracle recovery and algorithmic convergence separate. Do not infer convergence of iterates from monotonicity of the objective. Separate numerical optimizer comparisons from comparisons between statistical estimators.

Experiments are Python or R code in `experiments/`, with paired datasets, fixed seeds and reported unfavorable results. Do not claim that simulations establish a theorem.

Track unresolved lemmas and unsuccessful strategies. Maintain the LaTeX manuscript with verified citations and an explicit status for every claim (previously known, original, formally verified in LeanWiki, analytical, numerical, conjectural). Protect local source documents and credentials. Do not publish unpublished findings beyond the already-authorized public repository without considering the researcher's preferences.

## Theorem registry

`research/THEOREMS.md` records, for every result: stable identifier, statement, assumptions, limitations, LeanWiki module, exact declaration, immutable LeanWiki SHA, PR URL, CI URL, transitive axiom-audit status, manuscript section, dependencies and status. Status is one of `CONJECTURED`, `HEURISTIC`, `ANALYTICALLY_PROVED`, `FORMALLY_VERIFIED`, `NUMERICALLY_SUPPORTED`, `REFUTED`, `SUPERSEDED`. A result is `FORMALLY_VERIFIED` only when its LeanWiki declaration has passed compilation and the transitive axiom audit in CI, and its statement matches the analytical claim without unformalized hypotheses that carry the conclusion. Do not confuse an analytically proved theorem with its partially formalized components.

## Permanent research workflow

For every substantive mathematical result:

1. Create a GitHub issue here describing the research objective.
2. Develop the analytical proof in this repository.
3. Create a linked formalization issue in LeanWiki.
4. Create a dedicated LeanWiki branch.
5. Implement the formal proof exclusively in LeanWiki.
6. Run local verification and the axiom audit there.
7. Create the LeanWiki pull request.
8. Verify remote CI.
9. Merge the verified LeanWiki result.
10. Update `research/THEOREMS.md` here with the immutable SHA, PR and CI references.
11. Update the manuscript and the numerical implementation when appropriate.
12. Submit the pull request in this repository.

Use separate issues and pull requests for logically independent results. Do not develop on `main`; use a branch or worktree. Do not force-push `main`, and do not use `git reset --hard` or `git clean` without explicit authorization. Do not mix unrelated changes. Branch names: `research/<issue>-<topic>`, `proof/<issue>-<topic>`, `infra/<issue>-<topic>`. Use `Closes #<n>` only when the PR fully satisfies the issue.

Each pull request here states: summary; LeanWiki declarations referenced (module, name, SHA); analytical status; numerical evidence; CI result; remaining limitations.

Do not mark a result verified while CI is pending, failed or unavailable. If GitHub permissions block an operation, report the exact blocker and keep the prepared changes without claiming delivery. Do not leave unique mathematical results in unmerged or undocumented branches.

## Research records

Update `research/FRONTIER.md`, `research/WORKLOG.md`, `research/SESSION_REPORT.md`, `research/CONJECTURES.md`, `research/FAILED_ATTEMPTS.md`, `research/REFERENCES.md` and `research/THEOREMS.md` when meaningful progress occurs. Classify results as formally verified (LeanWiki), analytical pending formalization, numerical, conjecture, refuted, or blocked (mathematical vs infrastructure). Keep the manuscript aligned with verified progress. Do not add unnecessary infrastructure; research productivity and mathematical correctness come first.
