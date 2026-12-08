# Research question

## Primary research problem

Under what conditions on a hierarchical prior family, its data-driven hyperparameter estimation procedure, the design matrix, and the initialization does an EM-based coefficient-specific LASSO estimator in a generalized linear model satisfy the oracle properties **without cross-validation or externally prescribed sample-size-dependent hyperparameters**?

The prior family is fixed, but its shared hyperparameters are unknown and must be estimated from the data. The effective prior may therefore change with sample size through its estimated hyperparameters. Derive this behavior from the estimation procedure; do not assume the desired oracle rates as a substitute for proving them.

## Inverse prior design: primary existence and construction problem

Do not assume a Gamma or any other named family. Find a proper prior family $\mathcal P=\{\pi_\theta:\theta\in\Theta\}$ and a well-posed data-driven learning rule $T$ such that $\widehat\theta_n=T(X_n,Y_n)$ produces oracle-compatible weights under explicitly stated design and likelihood regularity. Determine whether the class of such pairs $(\mathcal P,T)$ is nonempty, characterize it where possible, and construct at least one example or establish an impossibility theorem.

Work backward from sufficient (and, when justified, necessary) statistical conditions to the induced weight functions and then to admissible probability measures. For a positive rate mixture, define $m_\theta(t)=\int\lambda e^{-t\lambda}\,d\pi_\theta(\lambda)$; when differentiable and positive, $w(t;\theta)=-(\log m_\theta)'(t)$. Investigate inverse construction via complete monotonicity and Laplace representation. A representing measure $\mu_\theta$ for a candidate function must admit recovery of a proper prior on positive rates: no mass at zero and $0<\int_{(0,\infty)}\lambda^{-1}\,d\mu_\theta<\infty$. Audit the relevant boundary and moment assumptions, including the behavior of weights at zero. Prove that the actual learning rule achieves the required stochastic conditions; do not encode desired rates into the rule and present them as learned.

Distinguish regularity of the prior-induced penalty and estimation procedure from regularity of the likelihood/design: a prior does not in general make an unidentifiable design identifiable. Study joint conditions and state which assumptions are imposed on the design versus derived from the prior and learning rule.

## Candidate hierarchical model

For fixed $p$, positive rates $\lambda_j$, unit dispersion initially, and total log-likelihood $\ell_n$, consider

$$
Y_i\mid x_i,\beta\sim \mathrm{GLM},\qquad
\beta_j\mid\lambda_j\sim\mathrm{Laplace}(0,\mathrm{rate}=\lambda_j),\qquad
\lambda_j\mid\theta\overset{\mathrm{iid}}{\sim}\pi_\theta.
$$

The common hyperparameter vector $\theta$ is unknown. The individual latent rates need not be marginally independent if a common random hyperparameter is integrated out. Let $S=\{j:\beta_j^0\ne0\}$ denote the true support.

For a plug-in hyperparameter estimate $\widehat\theta_n$ and a root-$n$ consistent pilot $\widetilde\beta_n$, define

$$
w(t;\theta)=
\frac{\int_{(0,\infty)}\lambda^2 e^{-t\lambda}\,d\pi_\theta(\lambda)}
{\int_{(0,\infty)}\lambda e^{-t\lambda}\,d\pi_\theta(\lambda)},
\qquad
\widehat w_{n,j}=w(|\widetilde\beta_{n,j}|;\widehat\theta_n).
$$

The one-step estimator is a minimizer of

$$
-\ell_n(\beta)+\sum_{j=1}^p\widehat w_{n,j}|\beta_j|.
$$

For an EM/ECM scheme with latent $\lambda$, define the actual joint objective and updates, including the treatment of $\theta$, before asserting equivalence with this one-step estimator. If dispersion is estimated or a hyperprior is integrated out, derive the appropriate weight and objective rather than reusing the unit-dispersion plug-in formula without justification.

## Target oracle properties

In the regular fixed-$p$ regime, with limiting Fisher information $I$ positive definite, establish both

$$
\mathbb P(\widehat S_n=S)\to1,\qquad
\sqrt n(\widehat\beta_{n,S}-\beta^0_S)\Rightarrow
\mathcal N(0,I_{SS}^{-1}).
$$

Study sufficient and, where possible, necessary joint conditions on the prior family, the data-driven hyperparameter estimator and the design. For nonstandard designs, explicitly define the information-dependent scaling and the corresponding oracle benchmark. Distinguish these properties from oracle inequalities, exact finite-sample oracle recovery and algorithmic convergence.

## Diverging dimensionality and hyperparameter information

Let $p_n$ be the number of predictors, $n$ the sample size, and $s_n$ the true support size. Initially take fixed $s_n=s$ with $p_n\to\infty$. Study separately: fixed $p$; $p_n=o(\sqrt n)$; $p_n$ comparable to $\sqrt n$; $\sqrt{n\log p_n}\ll p_n\ll n$; $p_n$ comparable to $n$; $p_n\gg n$; non-polynomial growth. Distinguish upper bounds $p_n=o(n^\alpha)$ from exact rates $p_n\asymp n^\alpha$.

**Candidate learning window (hypothesis, not theorem):** $\sqrt{n\log p_n}\ll p_n\ll n$, i.e. $\tfrac12<\alpha<1$ under $p_n\asymp n^\alpha$. Determine whether lower/upper dimensionality bounds arise from the actual hyperparameter learning procedure.

For total log-likelihood normalization, investigate candidate sufficient weight conditions
$$
\max_{j\in S_n}\widehat\lambda_{n,j}/\sqrt n\to_p 0,\qquad
\min_{j\notin S_n}\widehat\lambda_{n,j}/\sqrt{n\log p_n}\to_p\infty,
$$
derived from $(\mathcal P,T)$, not imposed externally. Do not assume these rates are universally necessary.

Investigate whether increasing $p_n$ supplies information about shared hyperparameters / the mixing distribution, distinguishing information about individual $\beta_j$, individual $\lambda_j$, shared $\theta$, mixture assignments, and the mixing law. Do not treat estimated coefficients as i.i.d. draws from the prior.

## Central proof obligations

1. Define a mathematically well-posed hyperparameter learning procedure. Compare joint marginal MAP in $(\beta,\theta)$, empirical Bayes based on the marginal likelihood integrating out $\beta$ (and latent rates), and hierarchical estimation with a proper hyperprior. These are distinct estimators; do not silently identify them.
2. Derive the asymptotic behavior of the estimated hyperparameters, including possible boundary limits, nonexistence of optima, and identifiability issues. In particular, fixed $p$ offers only finitely many coefficient-level observations; increasing $n$ does not automatically yield consistent estimation of population hyperparameters.
3. Prove, refute, or characterize when the learned weights satisfy
   $$
   \widehat w_{n,j}/\sqrt n\xrightarrow{p}0\quad(j\in S),
   \qquad
   \widehat w_{n,j}/\sqrt n\xrightarrow{p}+\infty\quad(j\notin S).
   $$
   These are candidate sufficient weight conditions under regular fixed-$p$ design, not a universal necessary characterization. They must be consequences of the learning rule for a positive result.
4. Prove a weighted-LASSO oracle theorem under explicit design and likelihood assumptions, using a restricted estimator and KKT witness if useful. Start with scalar and orthogonal Gaussian models, then nonorthogonal fixed-$p$ designs and regular GLMs. Address the design geometry and residual information. Increasing-$p$ regimes are separate extensions.
5. Establish whether oracle behavior extends beyond one step to finite iterations, stationary points, and global optima. Monotonicity of EM alone does not establish these results.
6. Investigate impossibility results for fixed proper priors and for particular hyperparameter estimation procedures, and seek counterexamples. Keep known sufficient rates for externally specified priors as benchmarks, not as the solution to automatic estimation.

## Gamma mixing prior: optional benchmark and counterexample (not a preferred family)

For $\pi_\theta=\mathrm{Gamma}(a,b)$ in shape-rate parameterization,

$$
w(t;a,b)=\frac{a+1}{b+t}.
$$

For the joint marginal MAP formulation with rates latent, the conditional moments are

$$
m_j=\frac{a+1}{b+|\beta_j|},\qquad
r_j=\psi(a+1)-\log(b+|\beta_j|).
$$

The unconstrained Gamma hyperparameter M-step, when an interior maximizer exists, solves

$$
b_{\mathrm{new}}=\frac{a_{\mathrm{new}}}{\bar m},
\qquad
\log a_{\mathrm{new}}-\psi(a_{\mathrm{new}})
=\log\bar m-\bar r.
$$

This is not the empirical Bayes marginal-likelihood update. Analyze its well-posedness before any convergence claims. In fact,

$$
p(\beta_j\mid a,b)=\frac{a b^a}{2(b+|\beta_j|)^{a+1}},
\qquad
p(0\mid a,b)=\frac{a}{2b}.
$$

With $a>0$ fixed and finite $\ell_n(0)$, the joint log objective at $\beta=0$ diverges as $b\downarrow0$. Unrestricted joint maximization thus has no finite global maximizer in this candidate model. Formalize this obstruction and investigate admissible remedies, without assuming they guarantee oracle properties.

Benchmark sufficient Gamma rates for a root-$n$ pilot include

$$
a_n\to\infty,\qquad
a_n/\sqrt n\to0,\qquad
\sqrt n\,b_n/a_n\to0.
$$

The scientific question is whether suitable **estimated** hyperparameters satisfy such rates in probability (or alternative sufficient conditions), not whether one can prescribe these sequences. Any restrictions, hyperprior, or design/sample-size-dependent tuning used to achieve this must be explicit and justified.

## Literature and research frontier

- Armagan–Dunson–Lee (2013), generalized double Pareto: Gamma mixing and Gaussian oracle benchmarks under sample-size-dependent hyperparameters.
- Polson–Scott, hierarchical duality: prior/penalty representations and Laplace transforms.
- Zou (2006), Zou–Li (2008), Huang–Zhang (2012): adaptive penalization, one-step oracles and convex-loss/design theory.
- Griffin–Brown, Bayesian Hyper-Lassos; Leng–Tran–Nott, Bayesian Adaptive Lasso; Johnson–Lin–Zeng, penalized estimating functions: assess overlap with automatic hyperparameter learning and oracle theory before claiming novelty.
- Current project Lean records `GlmOracle.gammaOracleWeight_eq` for $w(t)=(\alpha+1)/(\eta+t)$, its log-penalty correspondence, and related Gamma/NEG oracle lemmas; audit the pinned LeanWiki dependency and declarations before relying on them. See research/FRONTIER.md for the recorded status.
- Huang–Ma–Zhang (2008), Zou–Zhang (2009), Fan–Lv (2011), Fan–Peng (2004): diverging-$p$ adaptive / nonconcave oracle templates, partial orthogonality, NP-dimensionality — regime markers in LeanWiki; full source theorems pending.
- Use LeanWiki for verified dependencies; see research/FRONTIER.md and research/REFERENCES.md. Inverse prior design and existence/characterization of admissible prior–learning-rule pairs are primary research directions. Fixed-prior impossibility and named-family examples provide supporting results. Diverging dimensionality is a separate extension track.

## Deliverables

Produce precise mathematical statements, reusable Lean proofs, verified counterexamples, reproducible experiments and a manuscript. Document the exact estimator, hyperparameter learning rule, assumptions, and unresolved proof obligations.

This specification states research targets and analytical observations, not formally verified theorems or established novelty.
