# Research question

## Primary research problem (revised 2026-12-12)

Can we **derive** a statistically optimal, coordinatewise affine-invariant hierarchical prior on individual LASSO rates such that an associated EM/ECM estimator

- learns its regularization parameters from the observed data,
- performs exact variable selection and is selection consistent,
- has efficient asymptotic normality on the active coefficients,
- works in genuinely high-dimensional designs,
- approaches optimal beta-min conditions,
- needs no cross-validation, and
- contains no arbitrarily fixed numerical hyperparameters?

Such a prior might develop a spike-and-slab structure as a consequence of the optimization. That structure must be **derived, not assumed**. The same holds for an $L_0$ penalty, the number of mixture components, the slab distribution, and the location and mass of any singular component. A spike-and-slab prior is not presumed optimal. A rigorous counterexample or impossibility theorem is a valid answer.

The Gamma–Exponential hierarchy is a benchmark and an existence witness (see the benchmark section below). It is not the final assumed prior family. No Dirichlet-process or unrelated Bayesian nonparametric track is part of this question.

## Structure of the inverse problem

The primary problem has four interconnected parts. They are not independent tracks.

| Part | Question | Section |
|---|---|---|
| RQ1 | Which rate laws are admissible? Inverse Laplace characterization of the EM weight, including singular boundary behavior, and the variational problem that selects among admissible laws | RQ1 and "Variational problem" |
| RQ8 | Which hierarchical representation and EM/ECM augmentation realize the selection operator, with exact zeros and reactivation? | RQ8 |
| RQ9 | When does spike-and-slab or $L_0$ structure emerge from the optimization or learning problem? | RQ9 |
| RQ10 | How is coordinatewise affine invariance preserved by the prior, the learning rule and the algorithm? (design-dependent rates allowed) | RQ10 |
| RQ10b | Is there a design-independent hierarchical family of rates that, learned by EM, gives both oracle properties and affine-invariant selection? | RQ10b |

RQ2–RQ7 are supporting tracks (dimension, oracle transfer, monotone deletion, convergence, finite-sample evidence, noise calibration).

Throughout, keep three mathematical objects separate:

1. the rate law $\pi$ on the rate space;
2. its size-biased law $\nu(d\lambda)=\lambda\,\pi(d\lambda)/\mathbb E_\pi[\lambda]$, whose Laplace transform is $e^{-\rho}$ for the normalized marginal penalty $\rho$;
3. the induced law of the coefficients.

## RQ1. Inverse prior characterization and statistical learning

### Inverse Laplace characterization

For a positive rate measure $\pi$ and $\beta\mid\lambda\sim\mathrm{Laplace}(\lambda)$, let, for $t>0$,
$$
L_\pi(t)=\int e^{-t\lambda}\pi(d\lambda),\qquad
m_\pi(t)=\int\lambda e^{-t\lambda}\pi(d\lambda)=-L_\pi'(t),\qquad
w_\pi(t)=\frac{\int\lambda^2e^{-t\lambda}\pi(d\lambda)}{m_\pi(t)}=-\frac{L_\pi''(t)}{L_\pi'(t)}.
$$
The weight is the EM conditional mean of the latent rate. It is an output of the inverse problem, not an independently chosen penalty. The inverse problem is governed by $L''+wL'=0$, equivalently $m'+wm=0$. In the regular case $m(t)=C\exp(-\int_{t_0}^tw)$, and $L(t)=\int_t^\infty m(u)\,du$.

Establish a precise inverse representation theorem:

- Which candidate weights $w$ induce a positive completely monotone $m$?
- Which induce a representing measure $\mu=\lambda\pi$?
- Which induce a proper law $\pi$ on finite rates, or a possibly improper but posterior-admissible rate measure?
- Which give a finite EM conditional expectation where it is needed?

Use Bernstein–Widder and recover $\pi$ from $\mu$ by inverse size weighting. For proper priors, characterize the role of $0<\int\lambda^{-1}\mu(d\lambda)<\infty$. Distinguish sufficient conditions based on Bernstein functions from necessary and sufficient conditions based on complete monotonicity. Derive the hierarchy of differential inequalities implied by complete monotonicity ($m'=-wm$, $m''=(w^2-w')m$, …), and investigate characterizations through moment positivity and through the exponential-tilting semigroup $T_t(\nu)(d\lambda)\propto e^{-t\lambda}\nu(d\lambda)$, under which $w(t)=\mathbb E_t[\lambda]$ and $w'(t)=-\mathrm{Var}_t(\lambda)$.

### Singular boundary behavior

Do not require differentiability or continuity of the limiting penalty at $t=0$. Allow penalties $\rho(t)=\kappa\,1\{t>0\}+\rho_{ac}(t)$ with $\kappa\ge0$, $\rho(0)=0$, lower semicontinuous and nondecreasing, with $e^{-\rho}$ completely monotone on $(0,\infty)$. Describe the measure-valued derivative $D\rho=\kappa\delta_0+w_{ac}\,dt$ with an explicit boundary convention. Work on the compactified rate space $(0,\infty]$ with $e^{-t\infty}=0$ for $t>0$. The boundary mass is $\pi(\{\infty\})=L_\pi(0)-L_\pi(0+)$. Treat the boundary $\lambda=0$ separately, and do not impose an arbitrary positive lower bound on rates. Study tightness, nonattainment and escape of mass.

### Oracle-compatible constraints

For $0\le r<d$ and $0<B<A$, the admissible set
$$
\mathcal A(r,d,A,B)=
\left\{\pi:\int\lambda(\lambda-A)e^{-r\lambda}\,d\pi\ge0,\ 
\int\lambda(\lambda-B)e^{-d\lambda}\,d\pi\le0\right\}
$$
encodes $w_\pi(r)\ge A$ and $w_\pi(d)\le B$. Study convexity, extreme points, weak closure, compactness and asymptotic constraints, using complete monotonicity, generalized moment geometry, Carathéodory-type bounds and convex duality. Two inequality constraints do not by themselves imply that two components are optimal. Investigate sharper conditions than $A_n/\sqrt{n\log p}\to\infty$ and $B_n/\sqrt n\to0$, based on Gaussian maximum quantiles, beta-min separation, strict dual feasibility, design geometry and minimax support-recovery boundaries.

**Current formalized core:** the two-point feasibility witness `PriorFeasibility.admissible_nonempty` shows that these finite-sample weight inequalities are simultaneously attainable for any such scales. It does not establish that a data-driven rule learns the scales or the measure, that extrema are attained in general, or that the full EM is oracle.

### Actual learning

The main open question is whether a measurable learning rule, defined on the observed data and linked to a proper prior family and its objective, reaches the oracle-compatible region with probability tending to one. Compare joint marginal MAP, empirical Bayes marginal likelihood, nonparametric mixture maximum likelihood on the compactified rate space, and hierarchical learning. Address boundary degeneracy, normalizing constants, misspecification under fixed sparse true coefficients, and identifiability of the mixing law and of its boundary mass. With a fixed number of active coefficients there may not be enough information to learn an unrestricted slab consistently. Distinguish consistent estimation of a population hyperparameter from learning an effective regularization parameter that adapts to the problem. A large learned rate atom does not by itself imply a large effective EM weight.

## Variational problem (part of RQ1 and RQ9)

The inverse equation reconstructs a prior from an admissible weight; it does not say which weight is statistically optimal. Define and solve a variational problem.

1. **Benchmark model.** The orthogonal Gaussian sequence model $Z_j=\beta^*_j+\varepsilon_j/\sqrt n$, in standardized coefficient units.
2. **One estimator per risk.** The exact marginal penalized minimizer, the one-step weighted LASSO, finite EM iterates, EM fixed points, or posterior inclusion / model-probability estimators. A risk functional refers to one of them; optimality is not transferred between them without proof.
3. **Objectives.** Probability of incorrect support recovery, false-positive and false-negative risks, active estimation risk, excess risk relative to the restricted oracle, prediction risk, and the minimum detectable signal. A concrete starting point is a constrained minimax problem over sparse classes with explicit signal bounds, together with the Pareto frontier between selection and estimation risk. Avoid arbitrary numerical weights combining these risks unless they have a statistical interpretation.
4. **Separation.** Distinguish the oracle variational benchmark, which may use the unknown sparsity and beta-min, from the feasible learning criterion, which may not, and from the transfer proof.
5. **Optimality conditions.** First variations in measure space, KKT conditions and complementary slackness, convex dual certificates, and boundary optimality at $\lambda=\infty$. Determine whether singular components are necessary at an optimum, merely admissible, optimal only for particular risks, artifacts of a non-attained infimum, or excluded.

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

## RQ2. Diverging dimensionality and hyperparameter information

Let $p_n$ be the number of predictors, $n$ the sample size, and $s_n$ the true support size. Initially take fixed $s_n=s$ with $p_n\to\infty$. Study separately: fixed $p$; $p_n=o(\sqrt n)$; $p_n$ comparable to $\sqrt n$; $\sqrt{n\log p_n}\ll p_n\ll n$; $p_n$ comparable to $n$; $p_n\gg n$; non-polynomial growth. Distinguish upper bounds $p_n=o(n^\alpha)$ from exact rates $p_n\asymp n^\alpha$.

**Candidate learning window (hypothesis, not theorem):** $\sqrt{n\log p_n}\ll p_n\ll n$, i.e. $\tfrac12<\alpha<1$ under $p_n\asymp n^\alpha$. Determine whether lower/upper dimensionality bounds arise from the actual hyperparameter learning procedure. A growing dimension can supply more coefficient-level information but also creates a larger maximal noise score. In particular, a large learned component rate does not guarantee large effective weights when mixture responsibilities vanish. Distinguish a diverging upper support endpoint from divergence of moments or actual escape of probability mass.

For total log-likelihood normalization, investigate candidate sufficient weight conditions
$$
\max_{j\in S_n}\widehat\lambda_{n,j}/\sqrt n\to_p 0,\qquad
\min_{j\notin S_n}\widehat\lambda_{n,j}/\sqrt{n\log p_n}\to_p\infty,
$$
derived from $(\mathcal P,T)$, not imposed externally. Do not assume these rates are universally necessary.

Investigate whether increasing $p_n$ supplies information about shared hyperparameters / the mixing distribution, distinguishing information about individual $\beta_j$, individual $\lambda_j$, shared $\theta$, mixture assignments, and the mixing law. Do not treat estimated coefficients as i.i.d. draws from the prior.

## RQ3. Endogenous weights, beta-min and oracle transfer

Can the weighted-LASSO theory be transferred to the actual endogenous weights of a convergent EM without assuming that they are independent of the data or converge to deterministic constants?

Let $B_n(w)$ be the set of minimizers of the total negative log-likelihood plus $\sum_jw_j|\beta_j|$. Under finite limiting weights, continuity and exact M-steps, a convergent EM has a frozen-weight representation at its limit; the currently verified result is scalar/separable. Establish the multivariate version and its approximate-M-step extension. Distinguish pathwise freezing from statistical concentration and exogeneity.

Study the true minimum signal $\beta_{\min,n}=\min_{j\in S_n}|\beta^0_{n,j}|$ and strict active/inactive KKT margins. In the orthogonal Gaussian case with unit variance, $B_n(w)_j=\operatorname{SoftThreshold}(Z_{n,j},w_j/n)$, and absence of false negatives follows if $\beta_{\min,n}>\max_{j\in S_n}(w_j/n+|Z_{n,j}-\beta^0_{n,j}|)$. This deterministic implication does not require independence.

For random pilots, random weights and possibly growing dimension, prove uniform support stability and asymptotic normality on simultaneous high-probability events. Connect the reference support explicitly to $S_n$ and the weights to the actual EM/EB algorithm. A region around an arbitrary reference weight is not itself an oracle certificate. The statistical index $n$ and iteration index $k$ must remain separate.

For a common decreasing weight function and least-squares initialization, investigate the sharp beta-min boundary using the maximum inactive Gaussian pilot, whose proposed scale for fixed support and $p_n\to\infty$ is $\sqrt{2\log p_n/n}$. Derive necessary and sufficient conditions, including the effects of initialization, correlation and support growth. Do not assume the Gaussian extreme-value limit before proving or citing it with its hypotheses.

## RQ4. Monotone endogenous sparsification within EM

Can small coefficients be set exactly to zero during selected EM iterations without changing the original marginal objective or introducing an additional sparsity penalty?

Use the same E-step reference distribution throughout the acceptance comparison. For the coefficient block with other parameters held fixed, write the negative auxiliary objective as

$
q_k(\beta)=f_n(\beta)+\sum_j w_j^{(k)}|\beta_j|,\qquad
u_k\in\arg\min_\beta q_k(\beta),\qquad
G_k=q_k(\beta^{(k)})-q_k(u_k).
$

For a candidate deletion set $J$, let $P_Ju_k$ be obtained by setting its coordinates to zero. Accept deletion only if

$
q_k(P_Ju_k)-q_k(u_k)\le G_k.
$

Otherwise use an admissible smaller deletion set or the ordinary M-step. This sufficient GEM acceptance test preserves the original marginal objective under the usual EM inequality; it is not a claim that every marginal-objective-increasing deletion must pass the test. Allow all coordinates to reactivate in future M-steps. In a joint ECM update, check the relevant improvements against the same E-step auxiliary function.

For an exact weighted-LASSO minimizer and a differentiable convex loss, the candidate general deletion-cost identity is

$
q_k(P_Ju_k)-q_k(u_k)=D_{f_n}(P_Ju_k,u_k),
\quad
D_f(v,u)=f(v)-f(u)-\langle\nabla f(u),v-u\rangle.
$

In orthogonal unit-variance Gaussian regression the cost reduces to $n\sum_{j\in J}|u_{k,j}|^2/2$; for a general Gaussian design it is $\|X_Ju_{k,J}\|^2/2$. Prove these identities from KKT, extend to convex GLM losses, and derive computationally tractable deletion certificates.

In the equal-norm orthogonal case, derive an endogenous magnitude cutoff by maximizing the number of nonzero candidate coordinates removed subject to the available budget. Study ties, empty sets, unequal column norms and nonorthogonal designs. The deletion cutoff is not the true unknown beta-min: prove a statistical separation property instead of identifying the two by definition. The rule must not use the true support or coefficients.

**Open algorithmic questions:** Does monotonicity-only acceptance stagnate? Does the trajectory reach a better basin, improve support recovery or reduce iterations? Is a positive sufficient-improvement fraction $\eta\in(0,1]$ needed? Analyze the stronger budget $(1-\eta)G_k$ as a convergence safeguard, not a new statistical penalty, alongside the original monotonicity-only choice $\eta=0$.

## RQ5. Convergence, local dynamics and inherited obstructions

For a bounded-above marginal objective and a positive uniform sufficient-improvement fraction, investigate summability of the M-step gains and deletion costs, vanishing optimization error, stationarity of accumulation points and convergence of iterates. These are distinct conclusions. With local curvature, vanishing Bregman deletion cost may imply vanishing distance from an exact M-step; in rank-deficient designs it need not control coefficient distance.

Derive local contraction of the orthogonal magnitude map $t\mapsto[|Z|-w_\pi(t)/n]_+$ from the tilted variance identity $w_\pi'(t)=-\operatorname{Var}_t(\lambda)$ on positive differentiable branches, and strict inactive KKT slack near zero. The finite-mixer Popoviciu rate-gap bound is only a sufficient global certificate. It can be too restrictive for oracle-scale penalties. Analyze local neighborhoods and the full coupled learned-hyperparameter map separately; the existing fixed-mixer contractions do not prove joint EM convergence.

Determine whether the monotone thresholded algorithm can converge to a stationary point with true support. A stationary weighted-LASSO limit with finite weights still obeys the original KKT conditions. If all weights are bounded by $M_n$, then exact support recovery in the orthogonal Gaussian setting requires $\max_{j\notin S_n}n|Z_{n,j}|\le M_n$. A modified trajectory alone cannot bypass that stationary-point obstruction. Analyze intermediate iterates, data-driven stopping rules, final post-processing and full convergence as distinct outputs. A positive result for a stopped or thresholded estimator must not be attributed to the original converged EM.

## RQ6. Finite-sample recovery regions and reproducible evidence

Characterize the probability of exact support recovery jointly in sample size, dimension, sparsity, beta-min, design, noise, prior, learning rule and stopping criterion. Investigate why the recovery region may expand and then deteriorate as $n$ increases (e.g. bounded effective weights versus the score scale), and whether a different learned prior extends the favorable region indefinitely.

Compare ordinary EM, monotonicity-only thresholded GEM, sufficient-improvement GEM, final thresholding and adaptive LASSO on identical datasets. Include true oracle fits only as simulation benchmarks. Record objective and auxiliary gains, deletion costs, reactivation, KKT residuals, learned weights, active bias and exact support recovery. Treat empirical results as evidence, not asymptotic proofs; do not report unexecuted experiments.

## RQ7. Noise-calibrated monotone deletion and strong support consistency

Can Donoho–Johnstone noise thresholds, Bickel–Ritov–Tsybakov restricted-design error bounds, and adaptive iterative selection be combined with the original EM monotonicity budget to obtain eventual recovery of the true support in probability or almost surely?

Start with Gaussian orthogonal design, $X_n^\top X_n=nI$, known error variance $\sigma^2$, and $Z_{n,j}=\beta^0_{n,j}+\sigma\varepsilon_{n,j}/\sqrt n$. For a deterministic failure level $0<\delta_n<1$, the Gaussian union bound suggests the finite-sample noise envelope

$
t_n(\delta_n)=\sigma\sqrt{\frac{2\log(2p_n/\delta_n)}{n}},\qquad
P\left(\max_j|Z_{n,j}-\beta^0_{n,j}|>t_n(\delta_n)\right)\le\delta_n.
$

Study the sharper Donoho universal threshold $\sigma\sqrt{2\log p_n/n}$ for $p_n\to\infty$, using Gaussian tail bounds. For fixed $p$, the universal threshold alone does not make the failure probability vanish. If $\sigma$ is unknown, justify a data-driven upper confidence envelope or consistent calibration rather than substituting a residual estimate without proof. Extend to correlated designs via coordinate scales, RE/sparse eigenvalues, score concentration, suitable pilot error bounds and GLM information geometry. RE alone is not a support-recovery theorem.

For each coefficient M-step $u_{n,k}$, use a statistically calibrated candidate set, e.g. $C_{n,k}=\{j:0<|u_{n,k,j}|\le t_n\}$ in the orthogonal benchmark. Then select a deletion subset $J_{n,k}\subseteq C_{n,k}$ only when its actual Bregman deletion cost satisfies the common-E-step budget $D_{f_n}(P_Ju,u)\le G_{n,k}$ (or $(1-\eta)G_{n,k}$ when sufficient improvement is desired). Allow reactivation. Noise calibration and monotone optimization acceptance are two separate requirements; neither guarantees the other. In general designs calibrate the candidate threshold to the actual coefficient error, including shrinkage bias. Do not equate a confidence interval containing zero with proof that a coefficient is zero.

In the orthogonal model with known variance, the weighted M-step is $u_{n,k,j}=\operatorname{SoftThreshold}(Z_{n,j},\sigma^2 w_{n,j}^{(k)}/n)$. On the simultaneous noise event, a sufficient no-false-negative condition for the additional threshold $t_n$ is

$
\beta_{\min,n}>2t_n+\frac{\sigma^2}{n}\max_{j\in S_n}w_{n,j}^{(k)}.
$

All nonzero inactive M-step coordinates are then eligible for deletion; exact recovery additionally requires acceptance of their full deletion cost. Seek sharper bounds separating active and inactive maxima, and compare with minimax exact-recovery boundaries (Butucea et al.). Derive high-probability error and budget bounds for the actual iterative rule, not an oracle using $S_n$. In an orthogonal model a single simultaneous event on $Z$ can control many iterations despite endogenous weights; in general designs adaptive residuals need a uniform or otherwise justified argument.

Distinguish algorithmic finite identification for fixed $n$ from statistical consistency as $n\to\infty$. For a measurable data-driven stopping index $K_n$ or a well-defined algorithm limit, prove $P(\widehat S_{n,K_n}=S_n)\to1$ under explicit beta-min, design, weight-learning and budget conditions. For almost-sure eventual exact selection, put all datasets/estimators on a common probability space and seek a summable bound on the **total** failure probabilities,

$
\sum_n P(\widehat S_{n,K_n}\ne S_n)<\infty.
$

Borel–Cantelli then implies eventual equality almost surely; no independence across sample sizes is required. A possible calibration is $\delta_n=n^{-1-\epsilon}$ with $\epsilon>0$, but summability must also cover signal, weight, budget, and stopping failures. Study sharper pathwise bounds based on the law of the iterated logarithm under nested sampling and appropriate fixed-dimensional design assumptions; do not apply such rates to arbitrary growing-dimensional triangular arrays. Almost-sure selection and efficient active-coefficient asymptotic normality remain separate targets.

Investigate whether accepted deletions become stable and whether the actual EM path reaches the statistically admissible region. Convergence of a monotone GEM to a stationary solution of the original objective still inherits its KKT obstructions; a stopped or post-processed estimator is a distinct estimator. Compare with TISP, iterative hard thresholding, thresholded LASSO and adaptive exact-recovery algorithms before claiming novelty.

## RQ8. Intrinsic adaptive thresholding from hierarchical representation (priority track)

Can the sparsification rule be derived from a proper hierarchical probabilistic model and an appropriate latent-variable augmentation, so that exact zero selection and reactivation occur inside a genuine EM/ECM M-step rather than through a post-M-step patch? Characterize the admissible representations before choosing a named prior. The original monotone-deletion GEM (RQ4–RQ7) remains a separate benchmark for the original objective.

**Structural obstruction in the original augmentation:** for conditionally Laplace coefficients with positive finite latent rate means, the coefficient-block auxiliary objective is exactly weighted L1. Under orthogonal Gaussian design its exact M-step is soft-thresholding, not a positive-gap hard/soft threshold. Changing the rate mixing distribution alone does not change this form. This statement is specific to that augmentation, not to all continuous priors or all possible EM representations.

Work backward from a selection operator with exact zeros, reactivation, weak bias on active coordinates and an endogenous threshold. Investigate which complete-data log-density structures induce it, how proper normalization restricts them, and how the relevant hyperparameters are learned. Do not assume a spike-and-slab or an L0 penalty as the unique solution.

**Constructive benchmark (analytical, not yet formalized).** Fix a common mixed dominating measure $\nu=\delta_0+db$ in standardized coefficient units (or $\delta_0+db/h$ with explicitly fixed scale $h>0$). For latent $\lambda>0,c\ge0$, a normalized conditional density relative to $\nu$ is

$
p_\nu(b\mid\lambda,c)=\frac{\exp[-\lambda|b|-c\,1_{\{b\ne0\}}]}{1+2e^{-c}/\lambda}.
$

For the scaled measure the denominator is $1+2e^{-c}/(h\lambda)$. This is a proper point-mass-plus-Laplace law. Put an unknown proper joint mixing law on $(\lambda,c)$ (possibly with shared hyperparameters). Its form is a consequence of testing the proposed auxiliary structure, not a restriction on the eventual inverse solution. With a fixed reference measure, finite conditional moments, and the other parameters held fixed, integrating only the common-support latent $(\lambda_j,c_j)$ in the E-step yields a coefficient M-step

$
\arg\min_b\left\{f_n(b)+\sum_j w_j^{(k)}|b_j|+\sum_j g_j^{(k)}1_{\{b_j\ne0\}}\right\},\qquad
w_j^{(k)}=E_k[\lambda_j],\quad g_j^{(k)}=E_k[c_j].
$

For $X^\top X=nI$, known $\sigma^2$, and $a=n/\sigma^2$, set $u_j=\operatorname{SoftThreshold}(Z_j,w_j^{(k)}/a)$. Exact minimization chooses zero if $a u_j^2/2\le g_j^{(k)}$ (at equality zero is an admissible minimizer) and $u_j$ otherwise. Equivalently, the threshold on $|Z_j|$ is $w_j^{(k)}/a+\sqrt{2g_j^{(k)}/a}$. Verify this from the normalized model and the EM inequality. This is a new objective derived from a hierarchy, not a claim that hard deletion improves the old weighted-L1 objective. All coordinates must remain eligible to reactivate. A deterministic latent inclusion label whose conditional support changes at zero can invalidate naive EM transitions; prove common support/integrability for the chosen augmentation.

Investigate the implications of the mixed reference measure for posterior mode comparison across dimensions; explicitly fix coefficient units and the reference measure, and distinguish density MAP from posterior model probabilities or marginal likelihood integrating coefficients. Do not discard hyperparameter-dependent normalizers. Show existence of finite optima and well-posed learning of the joint latent law; do not simply prescribe $g_n\sim\log p_n$ or an externally chosen threshold. Compare model-size calibration, empirical Bayes and hierarchical learning. Study when the learned intrinsic threshold dominates the Donoho noise scale and remains below the beta-min separation bound, while $w_j^{(k)}/\sqrt n$ is negligible on the active support. Establish in-probability and, under summable failure events, almost-sure selection, plus active oracle normality, for the actual algorithm/output rule.

**Continuous alternative:** retain a proper continuous Laplace-mixture marginal prior $p_\pi(b)$ with finite positive density at zero and define $\phi_\pi(t)=-\log p_\pi(t)$. The global scalar penalized minimizer for orthogonal Gaussian loss has a zero-selection threshold

$
\tau_\pi=\inf_{t>0}\left\{\frac t2+\frac{\phi_\pi(t)-\phi_\pi(0)}{a t}\right\}.
$

Derive this by comparing objective values with zero; distinguish strict inequalities and boundary ties, and characterize when the infimum is attained at positive $t$ (a nonzero jump). Investigate exact marginal coordinate maximization (ECME/coordinate ascent with justified monotonicity), versus the standard latent-rate EM M-step which is only soft-thresholding. This route may produce intrinsic hard/soft behavior without a literal point mass. Do not confuse a global marginal mode with the ordinary EM update.

Audit prior art: Ročková–George EMVS (2014), Negotiating Multicollinearity with Spike-and-Slab Priors (2014), The Spike-and-Slab LASSO (2018), and EM-coordinate descent for spike-and-slab LASSO GLMs. Distinguish continuous and point-mass spikes, exact and approximate E-steps, and automatically learned thresholds versus externally chosen tuning. Establish novelty only after auditing these closely related methods.

## RQ9. Derive spike-and-slab rather than specify it

**Representation (proposed theorem; not yet formalized).** Let \(\pi_k\) be any proper law on finite positive rates with a finite first moment. For the size-biased probability \(\nu_k(d\lambda)=\lambda\,\pi_k(d\lambda)/\mathbb E_{\pi_k}[\lambda]\), define \(P_k(t)=-\log\int e^{-t\lambda}\nu_k(d\lambda)\), \(t=|\beta|\). If \(P_k(t)\to c+\lambda_0t\) for every \(t>0\), with \(c\ge0\) and \(\lambda_0>0\), show that on the one-point compactification \([0,\infty]\),
\[
\nu_k\Rightarrow e^{-c}\delta_{\lambda_0}+(1-e^{-c})\delta_\infty.
\]
For \(t>0\), \(e^{-t\lambda}\) extends continuously by zero at infinity; uniqueness of the Laplace transform identifies the finite part of each subsequential limit, and total probability identifies its mass at infinity. Generalize the finite part to \(e^{-c}H\) for an arbitrary probability \(H\) on finite rates: the limiting penalty is zero at zero and \(c-\log\int e^{-t\lambda}H(d\lambda)\) for \(t>0\). Check properness when lifting admissible finite laws back to rate priors. This identifies a split in the **size-biased rate law**; it does not imply a point mass at \(\beta=0\) in the original prior.

**Statistical emergence (open; first experiment).** In the Gaussian sequence model, learn the unrestricted common mixing law from the observed noisy coordinates by marginal likelihood. A compactified rate space \([\lambda_{\min},\infty]\), \(\lambda_{\min}>0\), admits the boundary as a candidate but does not force positive mass there: \(\lambda=\infty\) corresponds to \(\beta=0\), and its marginal kernel is the Gaussian noise density. Use mixture likelihood directional scores (Lindsay) to characterize when a boundary atom is required, merely compatible with the optimum, or ruled out, and whether the finite-rate part is nontrivial and identifiable. Distinguish finite-sample selection of a boundary atom, large-sample learning under an identified model, and behavior under fixed sparse coefficients or misspecification. Compare against the best finite-rate mixtures, not only a single-rate null. Do not treat estimated coefficients as noiseless i.i.d. draws from the prior.

**Verification.** Formalize the representation and its converse under stated conditions in Lean; test the marginal-likelihood criterion in small Gaussian sequence problems; then address transfer to the learned GLM/EM estimator. Keep these claims separate: (i) a limiting penalty, (ii) a learned spike, (iii) optimization and support recovery, and (iv) active-coefficient oracle normality. For rate continuation, first compare with exact \(L_0+L_1\) solutions in small models; an EM warm start can lock a coordinate at zero and is not a certificate of global convergence. Brownian first-passage rates and prescribed spike-and-slab LASSO are benchmarks, not assumptions or originality claims.

**Emergence of an $L_0+L_1$ penalty and the inverse-size-weighting obstruction.** For $\nu_M=(1-\omega)\delta_L+\omega\delta_M$, the penalty $\rho_M(t)=-\log[(1-\omega)e^{-Lt}+\omega e^{-Mt}]$ converges pointwise to $\kappa1\{t>0\}+Lt$ with $\kappa=-\log(1-\omega)$. Prove this convergence, the corresponding measure convergence of $\rho_M'\,dt$, the general representation with an arbitrary finite-rate part $G$, and its converse. Pointwise convergence of penalties does not give convergence of minimizers, so investigate epi- or $\Gamma$-convergence of the penalized objectives. The rate laws behind $\nu_M$ are $\pi_M\propto\lambda^{-1}\nu_M$, and $\pi_M(\{M\})\to0$. A boundary atom of the size-biased limit therefore does not imply a boundary atom of the rate law. Prove the general obstruction: if the size-biased laws keep positive mass on a compact set of finite positive rates, the rate laws cannot retain escaping mass at infinity. Conversely, determine what a genuine positive mass of $\pi$ at infinity does to the size-biased laws and to the normalized penalty. A finite activation cost and a genuine probabilistic spike may need different limiting regimes or different normalizations.

**Genuine probabilistic spike-and-slab.** For $\pi=\omega\delta_\infty+(1-\omega)G$, the coefficient law is $\omega\delta_0+(1-\omega)\int\mathrm{Laplace}(\lambda)\,G(d\lambda)$. Do not impose a positive spike probability, two components, a fixed slab rate or law, an external activation cost or a prescribed asymptotic spike mass. Determine when this structure follows from the learning criterion. Distinguish a posterior model probability from a density MAP, and fix the mixed reference measure in standardized units before writing a penalty.

**Marginal likelihood on the compactified rate space.** In the Gaussian sequence model, let $K_n(z,\lambda)=\int\varphi_n(z-b)\,\mathrm{Laplace}(b;\lambda)\,db$ and $K_n(z,\infty)=\varphi_n(z)$. Study $\ell_n(\pi)=\sum_j\log\int K_n(Z_j,\lambda)\,\pi(d\lambda)$ over probability measures on $(0,\infty]$: existence of maximizers; the directional score $S_\pi(\lambda)=\sum_jK_n(Z_j,\lambda)/\int K_n(Z_j,r)\,\pi(dr)$ with $S_\pi\le p$ and equality on the support; and whether a boundary atom is required, compatible or excluded. Equality of the score at infinity alone does not establish a positive spike. Compare against all finite-rate mixtures. Study identifiability of the mixing law and of its boundary mass, estimability of the slab with fixed or growing support, and transfer to the oracle weights and estimator.

## RQ10. Coordinatewise affine invariance as a prior-design requirement

**Research question (open; [issue #18](https://github.com/ljofreflor/glm-oracle/issues/18)).** Which families of distributions over coefficient-specific regularization rates, together with data-driven learning rules, yield a well-posed, affine-invariant variable-selection estimator with the oracle property and regularization learned by EM/ECM, without cross-validation or externally prescribed sample-size-dependent tuning?

Treat invariance as a design requirement of the estimator, not merely a preprocessing convention. It suffices to study a single nonconstant predictor column $j$ transformed as
$
X'_j=A X_j+B\mathbf 1,\qquad A\ne0,
$
with all other columns unchanged and an unpenalized intercept. Under the parameter bijection $\beta'_j=\beta_j/A$, $\beta'_0=\beta_0-B\beta_j/A$, and $\beta'_i=\beta_i$ for $i\notin\{0,j\}$, the linear predictor and coefficient support are preserved. Prove selection invariance under this elementary transformation first; obtain invariance under independent affine transformations of all columns by composition. Arbitrary transformations mixing columns are not required.

### Proof obligations

1. **Inverse prior design.** Characterize admissible priors and learning rules consistent with $\lambda'_j=|A|\lambda_j$, which preserves $\lambda_j|\beta_j|$. A sufficient candidate is $\lambda_j=s_j r_j$, with a positive column scale satisfying $s'_j=|A|s_j$ (e.g. centered empirical standard deviation) and an invariant latent rate $r_j$. Do not assume this is the only admissible construction. Handle proper and explicitly specified improper measures, Jacobians, and parameter-dependent normalizers. For the Gamma–Exponential hierarchy and its improper $a=0$ variant, derive the E-step and global-scale update using intrinsic rates $r_j$, not their rescaled penalty weights.
2. **EM equivariance.** Prove that the elementary parameter bijection maps the EM/ECM step relation to the transformed step relation. Establish equivariance of the actual trajectory under an equivariant initialization, hyperparameter learning rule and stopping rule. In the absence of uniqueness, prove correspondence of minimizer sets and justify an equivariant choice rule before claiming support invariance of a single-valued estimator.
3. **Invariant oracle theory.** Express beta-min in standardized units, $\min_{j\in S}s_j|\beta_j^*|$. State compatible design, likelihood, dispersion and noise assumptions; investigate transfer of support recovery and active-block oracle normality, including high-dimensional designs. Invariance alone does not imply oracle properties.
4. **Dual certificates.** With an unpenalized intercept, account for the dual constraint $\mathbf 1^\top u=0$. Investigate invariance of weighted-LASSO dual feasibility and safe-screening certificates, including the effect of translation on norm bounds (use centered column norms on the intercept-orthogonal dual subspace where justified).
5. **Validation.** Address constant columns separately, rank deficiency and ties explicitly. Prove the elementary theorem analytically, formalize exclusively in LeanWiki, and test paired affine transformations (including negative rescaling and shifts) in Python/R. Register verified declarations and immutable CI references in the theorem registry.

6. **Standardized formulation.** Formulate the inverse Laplace and variational problems in standardized magnitudes $t_j=s_j|\beta_j|$, and prove invariance of the prior representation, of its singular boundary component, of hyperparameter learning and of stopping rules.

This is an open research requirement, not a claim that the current estimator already satisfies it. Keep the scope on hierarchical EM-LASSO with proper or improper individual rate priors.

**Status (2026-12-13, issue #30; `affine-equivariance-proof.md`, THEOREMS rows AF1–AF16; Lean in LeanWiki PR #34, merged as `9db2f15`).**
- **Obligation 1.**
  - Equivariant rate priors are characterized: the law of `λ/s(X)` must be constant on orbits.
  - Jacobians and improper mixtures are handled.
  - The E-step and H-step are derived in intrinsic units. An H-step fed with original-unit weights is not equivariant.
- **Obligation 2.** The whole selected trajectory is equivariant at every iteration (AF9). This covers minimizer-set correspondence for any loss of the linear predictor, an equivariant tie-break, and intrinsic start and stopping rules.
- **Obligation 3.** Proved only for orthogonally standardizable designs with Gaussian errors (AF11–AF13). Non-orthogonal designs and GLMs remain open (C15c).
- **Obligation 4.** Dual feasibility and the screening-test outcome are invariant on `1ᵀu = 0` (AF14).
- **Obligation 5.** Constant columns, rank deficiency and ties are treated. The paired simulations are in §13.1.
- **Obligation 6.** Done only for the intrinsic magnitudes in the E- and H-steps. The singular boundary of the inverse Laplace representation is analytic only (proof note §11).
- **Not resolved.** Endogenous learning of the regularization level: the C14 caveats on `H⁰` and `c` apply unchanged.

## RQ10b. Design-independent priors for affine-invariant oracle selection

**Research question (issue #32, 2026-12-14).** Is there a hierarchical family of regularization rates, independent of the design, that, learned by EM, gives both oracle properties and selection invariant under affine transformations of the predictors?

**Hierarchy.**
- `H ~ Π`;
- `λ_j | H ~iid G_H`;
- `β_j | λ_j ~ Laplace(λ_j)`;
- `Y | X, β ~ GLM`.
- Neither `G_H` nor `Π` may depend on `X`.
- No standardization or design-dependent scale may enter the prior.

**Relation to RQ10.**
- RQ10 (resolved for orthogonal designs, AF1–AF16) allows design-indexed rates `λ_j = s_j(X) H U_j`. Its invariance comes from the reparametrization together with the design scale `s_j(X)`.
- AF1–AF16 remain valid for that model and serve as the benchmark.
- They are not a solution of RQ10b. RQ10b forbids `s_j(X)`.

**Status (2026-12-14; `design-independent-invariance-proof.md`, THEOREMS rows DI1–DI16; Lean in LeanWiki PR #36, merged as `6b5c3f7`).**
- **Exact answer, within the class studied** (separable design-independent mixtures, global MAP or monotone EM, coordinatewise rescaling): **negative**.
  - Exact E-step equivariance forces the improper power law, which has no MAP.
  - Nontrivial exact selection invariance forces L0. No finite-mean mixture and no reachable proper L0 limit gives it.
  - Large scales force selection in the design-free Gamma EM.
- **Bounded scale classes (issue #35, BS1–BS9).**
  - A fixed design-free log/GDP penalty is asymptotically invariant over `[d₋,d₊]^p` for bounded `d₊/d₋` (C16c-fixed; Lean merged in LeanWiki as `29bfeaa`).
  - Learning the level remains open.
- **Open:**
  - asymptotic invariance with an EM-learned level (C16c-learned);
  - exactly equivariant non-MAP algorithms (Haar EM: a fixed-level test, not selection consistent);
  - non-separable (spike-and-slab LASSO type) priors.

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
5. Establish whether oracle behavior extends beyond one step to finite iterations, stationary points, and global optima. Derive local stability and sufficient-improvement results for monotone adaptive deletion; monotonicity alone does not establish stationarity or convergence.
6. Investigate impossibility results for fixed proper priors, bounded weights, mixture responsibilities and particular hyperparameter estimation procedures, and seek counterexamples. Keep known sufficient rates for externally specified priors as benchmarks, not as the solution to automatic estimation.
7. Replace vacuous learning markers with explicit estimator/model interfaces and measurable events, including random pilots and growing dimensions; prove the actual learning and oracle guarantees rather than existential statements disconnected from the data.
8. Verify the orthogonal and general Bregman deletion identities, endogenous threshold selection, GEM monotonicity, summability and approximate fixed-point equivalence. Determine which conclusions remain valid for the original monotonicity-only algorithm.

## Gamma–Exponential benchmark (not a preferred family)

The benchmark hierarchy is $\beta_j\mid\lambda_j\sim\mathrm{Laplace}(\lambda_j)$, $\lambda_j\mid H\sim\mathrm{Gamma}(a,\ \mathrm{rate}=1/H)$, $H\mid c\sim\mathrm{Exp}(c)$. Its weight and penalty are $w(t)=(a+1)/(1/H+t)$ and $\rho(t)=(a+1)\log(1+Ht)$. Compare three versions:

1. fixed $a$ and $c$, only to reproduce established results;
2. the improper $a=0$ version, only as a mathematical and numerical benchmark;
3. the proper hierarchy with $a$ and $c$ genuinely estimated from the data.

Hard-coded $a$ or $c$ are not a solution of the research problem.

**Limitations to characterize.**

- For $0<r<d$, $w(r)/w(d)=(1/H+d)/(1/H+r)<d/r$. So the constraints $w(r)\ge A$ and $w(d)\le B$ require $A/B<d/r$. Determine when the desired oracle separation cannot be reached within the family, and for which estimators (weights evaluated at noisy pilots or at exact zeros).
- Determine whether a sequence of plug-in Gamma penalties with $a\ge0$ can converge pointwise to a finite penalty with a positive jump at zero, distinguishing unscaled and rescaled limits. Use the existing Gamma oracle theorem as evidence that oracle properties alone need neither a finite $L_0$ activation cost nor a nondegenerate spike.
- Estimation of $a$ and $c$: finite conditional moments, existence of marginal maximizers, identifiability, consistency where possible, boundary degeneracy, and oracle-compatible learned rates. Account for the single-realization information obstruction for $c$ and the joint-MAP nonexistence results. The fixed-point identity $cH=p-(a+1)\sum_jH|\beta_j|/(1+H|\beta_j|)$ gives $p-(a+1)s\le cH\le p$ on the oracle support. Distinguish a characterization of admissible parameter sequences from an estimator of them.

### Earlier Gamma-mixing notes (shape–rate parameterization)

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

## Joint EM versus marginal learning (clarification, 2026-12-11)

Two hyperparameter-learning procedures are kept distinct.

1. **Joint EM / joint MAP** in `(β, θ)` with the rates latent. It maximizes `log p(Y | β) + log p(β | θ) + log π(θ)`, and `β` is *not* integrated out. Example: the Gamma–Exponential witness (issue #6, `research/joint-em-gamma-exp-proof.md`). There the proper hyperprior `H = 1/b ~ Exp(c)` removes the `b ↓ 0` divergence of the unrestricted Gamma joint objective recorded above. Its oracle object is the EM local maximizer reached from the null start.
2. **Marginal learning** of `θ` integrating out `β` (and the rates), then plugging it in (issue #5).

Results for one estimator are not transferred to the other without proof.

## Literature and research frontier

- Armagan–Dunson–Lee (2013), generalized double Pareto: Gamma mixing and Gaussian oracle benchmarks under sample-size-dependent hyperparameters.
- Polson–Scott, hierarchical duality: prior/penalty representations and Laplace transforms.
- Zou (2006), Zou–Li (2008), Huang–Zhang (2012): adaptive penalization, one-step oracles and convex-loss/design theory.
- Griffin–Brown, Bayesian Hyper-Lassos; Leng–Tran–Nott, Bayesian Adaptive Lasso; Johnson–Lin–Zeng, penalized estimating functions: assess overlap with automatic hyperparameter learning and oracle theory before claiming novelty.
- Current project Lean records `GlmOracle.gammaOracleWeight_eq` for $w(t)=(\alpha+1)/(\eta+t)$, its log-penalty correspondence, and related Gamma/NEG oracle lemmas; audit the pinned LeanWiki dependency and declarations before relying on them. See research/FRONTIER.md for the recorded status.
- Huang–Ma–Zhang (2008), Zou–Zhang (2009), Fan–Lv (2011), Fan–Peng (2004): diverging-$p$ adaptive / nonconcave oracle templates, partial orthogonality, NP-dimensionality — regime markers in LeanWiki; full source theorems pending.
- Zhang (2015), Zhang–Li, Winkler, Bertsimas–Popescu and Lindsay: Bernstein/tauberian tools, generalized moment geometry and mixture likelihood learning. Distinguish source theorems from formalized fragments and prescribed rates from learned rates.
- Fan–Xue–Zou, Hjort–Pollard, Bickel–Ritov–Tsybakov, Dempster–Laird–Rubin, Wu, Zhou and van de Geer–Bühlmann–Zhou: support stability, beta-min, GEM and thresholded LASSO. Audit whether monotone sparsification is already known before making originality claims.
- Donoho–Johnstone, Donoho, Butucea–Ndaoud–Stepanova–Tsybakov, She (TISP and GLM extensions), Blumensath–Davies, Ndaoud–Tsybakov and Qian–Field: noise thresholds, beta-min phase transitions, iterative identification and strong consistency. See the priority bibliography in `REFERENCES.md`.
- Inverse-problem literature to audit before claiming novelty: Bernstein–Widder and Bernstein functions (Schilling–Song–Vondraček), infinite divisibility on the half-line (Steutel–van Harn), generalized moment problems and extreme measures, Lindsay mixture-likelihood geometry, Johnstone–Silverman empirical Bayes thresholding, Polson–Scott hierarchical duality, generalized double Pareto, spike-and-slab LASSO, $L_0+L_1$ penalties, variational convergence of sparse penalties, minimax support recovery, and boundary estimation in mixtures.
- Use LeanWiki for verified dependencies; see research/FRONTIER.md and research/REFERENCES.md. Inverse prior design and existence/characterization of admissible prior–learning-rule pairs are primary research directions. Fixed-prior impossibility and named-family examples provide supporting results. Diverging dimensionality is a separate extension track.

## Deliverables

Produce precise mathematical statements, reusable Lean proofs, verified counterexamples, reproducible experiments and a manuscript. Document the exact estimator, hyperparameter learning rule, assumptions, and unresolved proof obligations.

This specification distinguishes the formalized cores recorded in `FRONTIER.md` from analytical candidate results and open research questions. It does not assert that a learned-prior oracle theorem or novelty has been established.
