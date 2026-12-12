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

Read `research/QUESTION.md` as the authoritative research specification. Determine whether coefficient-specific LASSO regularization in GLMs, with latent individual penalty rates and shared unknown prior hyperparameters estimated from the data, satisfies oracle properties without cross-validation or externally prescribed sample-size-dependent hyperparameter sequences. Characterize conditions on the prior family, the hyperparameter learning procedure, the design, and initialization. Do not presume the conjecture is true.

The methodological target is a hierarchical EM algorithm for LASSO-regularized GLMs that learns its regularization parameters from the data, performs automatic variable selection, achieves the oracle property in non-orthogonal and genuinely high-dimensional designs, avoids cross-validation, is computationally efficient, and yields a publishable statistical methodology. The main deliverable is a scientific paper supported by analytical proofs, LeanWiki formal verification and reproducible experiments. Lean formalization is a research tool, not a substitute for scientific results; do not accumulate auxiliary theorems to increase declaration counts.

Distinguish a fixed prior family with learned hyperparameters from a prior with fixed numerical hyperparameters and from a prescribed sequence of priors. The asymptotic behavior of the learned hyperparameters and resulting weights is a central proof obligation, not an assumption that resolves the research problem. Externally specified oracle rates may be used as benchmarks and conditional lemmas only. Do not hide an externally selected regularization parameter inside an initialization constant; distinguish deterministic dimension-calibrated rules from genuinely data-adaptive rules.

Specify the actual model, likelihood normalization, dispersion, prior parameterization (proper or improper, with the full joint measure written explicitly), objective, initialization and EM/ECM updates. Distinguish joint marginal MAP, empirical Bayes marginal likelihood integrating out coefficients, and hierarchical estimation with hyperpriors. Establish existence and well-posedness of the estimator (including posterior propriety for improper measures), investigate boundary degeneracy and identifiability, and account for the finite number of coefficient-level observations at fixed p. Do not silently introduce tuning sequences or claim that estimating hyperparameters automatically ensures oracle properties.

## Distribution-agnostic inverse research

Characterize prior families and well-posed hyperparameter learning rules whose induced penalty meets the regularity and asymptotic conditions for oracle properties under explicit design assumptions. Derive admissibility criteria from the oracle theorem, use Laplace representations and complete monotonicity where appropriate, and prove that estimated hyperparameters achieve the required rates. Include nonexistence results if justified. The Gamma–Exponential rate hierarchy and its improper `a = 0` limit are the current working construction; they remain to be compared against alternatives, and named families are not assumed optimal. Separate assumptions on the design/likelihood from conditions the prior can actually satisfy.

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
