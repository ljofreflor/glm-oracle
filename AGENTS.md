# GLM Oracle — research instructions

Use LeanWiki as shared, domain-independent research infrastructure. Do not duplicate its acquisition, digestion or verification tools. Pin compatible Lean/Mathlib and LeanWiki revisions once available. Promote general reusable results upstream; keep project-specific theorems and manuscript here.

## Primary scientific objective

Read research/QUESTION.md as the authoritative research specification. Determine whether coefficient-specific LASSO regularization in GLMs, with latent individual penalty rates and shared unknown prior hyperparameters estimated from the data, satisfies oracle properties without cross-validation or externally prescribed sample-size-dependent hyperparameter sequences. Characterize conditions on the prior family, the hyperparameter learning procedure, the design, and initialization. Do not presume the conjecture is true.

Distinguish a fixed prior family with learned hyperparameters from a prior with fixed numerical hyperparameters and from a prescribed sequence of priors. The asymptotic behavior of the learned hyperparameters and resulting weights is a central proof obligation, not an assumption that resolves the research problem. Externally specified oracle rates may be used as benchmarks and conditional lemmas only.

Specify the actual model, likelihood normalization, dispersion, prior parameterization, objective, initialization and EM/ECM updates. Distinguish joint marginal MAP, empirical Bayes marginal likelihood integrating out coefficients, and hierarchical estimation with hyperpriors. Establish existence and well-posedness of the estimator, investigate boundary degeneracy and identifiability, and account for the finite number of coefficient-level observations at fixed p. Do not silently introduce tuning sequences or claim that estimating hyperparameters automatically ensures oracle properties.

## Distribution-agnostic inverse research

The primary deliverable is a construction or characterization of a proper prior family and a well-posed hyperparameter learning rule whose induced penalty meets the regularity and asymptotic conditions for oracle properties under explicit design assumptions. Do not prescribe any named family, including Gamma, as the default or mandatory first step. Derive admissibility criteria from the oracle theorem, use Laplace representations and complete monotonicity where appropriate, and prove that estimated hyperparameters achieve the required rates. Include nonexistence results if justified. Named families are optional benchmarks and counterexamples. Separate assumptions on the design/likelihood from conditions the prior can actually satisfy.

## Research workflow

Begin with scalar and orthogonal Gaussian regression. Prove soft-thresholding and weighted LASSO results, then characterize prior-induced weights using Laplace transforms. Investigate the inverse prior construction and compare admissible learning procedures; derive or disprove their asymptotic weight rates. The Gamma mixer and its joint-objective degeneracy may serve as optional examples, without priority over other constructions. Investigate impossibility results and counterexamples. Review Adaptive LASSO, generalized double Pareto, Bayesian Hyper-Lassos, Bayesian Adaptive Lasso and related literature before claiming novelty. Extend to nonorthogonal fixed-p designs and GLMs only with justified regularity conditions. Explicitly state additional assumptions for high-dimensional extensions.

Distinguish deterministic and data-dependent weights, one-step weighted LASSO, finite EM iterations, global/local optima and EM limit points. Keep selection consistency, efficient asymptotic normality, oracle inequalities, exact oracle recovery and algorithmic convergence separate.

When LeanWiki gains a relevant verified result, consume it in this repository and resume the original proof obligation. If a dependency is missing, resolve it recursively through LeanWiki, Mathlib and existing literature, then return to the project. Produce actual Lean declarations and proof attempts rather than only updating Markdown. Maintain the research frontier and manuscript.

Use verified Lean results wherever possible; compile and audit transitive axioms and semantic equivalence. No sorry/admit/unjustified axioms in verified results. Track unresolved lemmas and unsuccessful strategies. Separate theoretical proof, empirical evidence and algorithmic convergence. Maintain a LaTeX manuscript with verified citations and explicit status. Protect local source documents and credentials. Do not publish unpublished findings beyond the already-authorized public repository without considering the researcher's preferences.
