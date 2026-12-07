# GLM Oracle — research instructions

Use LeanWiki as shared, domain-independent research infrastructure. Do not duplicate its acquisition, digestion or verification tools. Pin compatible Lean/Mathlib and LeanWiki revisions once available. Promote general reusable results upstream; keep project-specific theorems and manuscript here.

The objective is to determine whether coefficient-specific LASSO regularization estimated via EM in generalized linear models satisfies oracle properties, and characterize priors and asymptotic regimes for which it does or does not. Do not presume the conjecture is true.

Specify the actual model, likelihood normalization, dispersion, prior parameterization, objective, initialization and EM updates before proving equivalence or convergence. Distinguish deterministic and data-dependent weights, fixed and sample-size-dependent priors, one-step weighted LASSO, global/local optima and EM limit points. Study fixed-p regular models first; explicitly state additional assumptions for high-dimensional extensions.

Begin with scalar and orthogonal Gaussian regression. Prove soft-thresholding and weighted LASSO results, then characterize prior-induced weights using Laplace transforms. Investigate impossibility results and counterexamples. Review Adaptive LASSO, generalized double Pareto and spike-and-slab LASSO literature before claiming novelty. Extend to GLM only with justified regularity conditions.

Use verified Lean results wherever possible; compile and audit transitive axioms and semantic equivalence. No sorry/admit/unjustified axioms in verified results. Track unresolved lemmas and unsuccessful strategies. Separate theoretical proof, empirical evidence and algorithmic convergence. Maintain a LaTeX manuscript with verified citations and explicit status. Protect local source documents and credentials. Do not publish unpublished findings beyond the already-authorized public repository without considering the researcher's preferences.
