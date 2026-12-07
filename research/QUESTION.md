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
- **Gamma mixer closed form verified in Lean** (`GlmOracle.gammaOracleWeight_eq`): $w(t)=(\alpha+1)/(\eta+t)$, matching GDP / Griffin NEG (Laplace-rate view) and the log-penalty derivative. Johnson–Lin–Zeng Condition C.2 is the abstract target for oracle rates; C.2(b) linked for $n$-dependent $(\alpha_n,\eta_n)$.
- Literature antecedents: Armagan GDP, Griffin NEG (same marginal family), Leng BaLasso (related but Gamma-on-$\lambda^2$), Johnson PEF (C.2 for estimating functions). **Remaining originality:** characterize which $\pi_n$ make $w_n$ oracle for **regular GLM scores** under EM (not only Gaussian MAP/one-step); fixed-prior limitations; inverse Laplace design.
- Prove scalar/orthogonal GLM cases and seek counterexamples for fixed $(\alpha,\eta)$.
- Distinguish one-step oracle results from EM convergence and global optimality.

All mathematical claims above are research targets or candidate definitions, except the explicitly listed verified Lean identities.
