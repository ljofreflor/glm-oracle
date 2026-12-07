# Research question

Which prior distributions over individual LASSO penalty rates produce estimators with oracle properties in regular GLMs, and under what conditions do EM iterations achieve them?

## Candidate model, not yet confirmed as the intended implementation
For fixed p and total log likelihood, consider independent positive rates lambda_j with common prior pi_n and conditional Laplace coefficients beta_j | lambda_j ~ Laplace(0, rate=lambda_j). With lambda latent in a marginal MAP EM formulation (unit dispersion), the one-step weight at t=|beta_j| is

w_n(t) = integral lambda^2 exp(-t lambda) d pi_n / integral lambda exp(-t lambda) d pi_n.

For a root-n consistent initializer, investigate conditions ensuring w_n(t)/sqrt(n) vanishes at fixed positive t and diverges at t=c/sqrt(n) for every c>0. Monotonicity can connect deterministic bounds to stochastic pilot rates. Establish weighted LASSO selection and asymptotic normality separately under explicit assumptions. Treat t=0 moment finiteness and existence of exact M-steps explicitly.

## Research frontier
- Verify exact intended EM objective and updates.
- Verify literature antecedents and novelty (especially generalized double Pareto).
- Prove scalar/orthogonal cases and seek counterexamples.
- Characterize prior classes, including fixed-prior limitations and Laplace-transform inverse design.
- Distinguish one-step oracle results from EM convergence and global optimality.

All mathematical claims above are research targets or candidate definitions, not formally verified theorems.
