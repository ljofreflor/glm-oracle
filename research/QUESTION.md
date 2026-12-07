# Research question

Which prior distributions over individual LASSO penalty rates produce estimators with oracle properties in regular GLMs, and under what conditions do EM iterations achieve them?

## Candidate model, not yet confirmed as the intended implementation

For fixed $p$ and total log likelihood, consider independent positive rates $\lambda_j$ with common prior $\pi_n$ and conditional Laplace coefficients $\beta_j \mid \lambda_j \sim \mathrm{Laplace}(0,\mathrm{rate}=\lambda_j)$. With $\lambda$ latent in a marginal MAP EM formulation (unit dispersion), the one-step weight at $t=\lvert\beta_j\rvert$ is

$$
w_n(t)
=
\frac{\int \lambda^{2}\exp(-t\lambda)\,d\pi_n(\lambda)}{\int \lambda\exp(-t\lambda)\,d\pi_n(\lambda)}.
$$

For a root-$n$ consistent initializer, investigate conditions ensuring $w_n(t)/\sqrt{n}$ vanishes at fixed positive $t$ and diverges at $t=c/\sqrt{n}$ for every $c>0$. Monotonicity can connect deterministic bounds to stochastic pilot rates. Establish weighted LASSO selection and asymptotic normality separately under explicit assumptions. Treat $t=0$ moment finiteness and existence of exact M-steps explicitly.

## Research frontier

- Verify exact intended EM objective and updates.
- Literature antecedent **generalized double Pareto** (Armagan–Dunson–Lee 2013) is now digested in LeanWiki (`src:armagan2013gdp`): $\mathrm{Gamma}(\alpha,\eta)$ mixer yields EM weights $(\alpha+1)/(\lvert\beta_j\rvert/\sigma+\eta)$ and Gaussian one-step / MAP oracle theorems under $n$-dependent hyperparameters. Remaining: map those rates onto $w_n(t)$, check fixed-$(\alpha,\eta)$ limitations, and extend beyond least squares.
- Prove scalar/orthogonal cases and seek counterexamples.
- Characterize prior classes, including fixed-prior limitations and Laplace-transform inverse design.
- Distinguish one-step oracle results from EM convergence and global optimality.

All mathematical claims above are research targets or candidate definitions, not formally verified theorems.
