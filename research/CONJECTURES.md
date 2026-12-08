# Conjectures

## C1. Existence of a proper hierarchical prior–learning pair (distribution-agnostic)

There exist a proper family $\mathcal P=\{\pi_\theta\}$ on positive Laplace rates and a well-posed data-driven rule $T$ such that, under explicit design and GLM regularity, the induced total-likelihood weights satisfy selection consistency and active-coefficient oracle normality without CV or externally prescribed $n$-dependent hyperparameters.

Status: **partially resolved**. Finite-sample admissible weight class nonempty:
`PriorFeasibility.admissible_nonempty` proves that for every `0 < r < d` and
`0 < B < A` there is a two-point probability measure with `w(r) ≥ A` and
`w(d) ≤ B`. The learning-rule half (`T` with `π̂ₙ` oracle-compatible w.p.→1)
remains **open**. Gamma is benchmark only.

## C1a. Finite-sample inverse feasibility (proved)

For all `0 < r < d` and `0 < B < A < ∞`, the set
`{π : w_π(r) ≥ A, w_π(d) ≤ B}` is nonempty. Two-point witnesses suffice.

Status: **proved** (`GlmOracle.PriorFeasibility.admissible_nonempty`).

## C1b. Mass escape under diverging inactive targets (proved, two-point + finite)

Along any sequence of two-point certificates, `Aₙ → ∞` forces `Hₙ → ∞`.
Finite discrete mixers satisfy `w ≤ max rate` (`FiniteMixer.finiteWeight_le_max`).

Status: **proved** (`PriorAsymptotics.tendsto_highRate_of_tendsto_inactiveTarget`;
`finiteWeight_le_max`). General-measure ess-sup version open.

## C1c. Extreme points of `𝒜` (open)

Extreme measures of the two-constraint moment set are discrete with support
cardinality ≤ 3 (Winkler). Status: **open** (PDF pending).

## C1d. NPMLE learning rule (open)

Under orthogonal Gaussian–Laplace margins, Lindsay NPMLE of `π` has finite
support ≤ number of distinct coefficient-level observations and is a candidate
`T`. Consistency for oracle scales is **open**.

## C2. Candidate dimensionality learning window

For fixed support size $s$ and $p_n\asymp n^\alpha$, the regime
$$
\sqrt{n\log p_n}\ll p_n\ll n
\quad\bigl(\tfrac12<\alpha<1\bigr)
$$
is nonempty for at least one admissible $(\mathcal P,T)$ yielding oracle properties.

Status: **research hypothesis**. Not a theorem. Need sufficient conditions, necessary conditions, counterexamples.

## C3. Dimensionality as information for shared hyperparameters

As $p_n\to\infty$, information about shared $\theta$ (and/or the mixing distribution) can increase even when information about each individual $\beta_j$ does not, under models that do **not** treat $\widehat\beta_j$ as i.i.d. draws from the prior.

Status: **open**. Distinguish information about $\beta_j$, $\lambda_j$, $\theta$, assignments, and the mixing law.

## C4. Two-Laplace mixture ECM scale (optional benchmark)

For a two-component Laplace-rate mixture with Gamma hyperprior ECM on $\lambda_H$, if responsibilities on a $\Theta(p_n)$-sized inactive set stay bounded away from zero and the ECM denominator remains $O_p(1)$, then $\lambda_H=\Theta_p(p_n)$. Combined with inactive HD rates $\sqrt{n\log p_n}$, the matching condition $p_n/\sqrt{n\log p_n}\to\infty$ is then natural — **necessity and sufficiency for this learning rule are unproved**.

Status: **open**. Responsibility obstruction (large $\lambda_H$ mis-assigning small pilots to $\lambda_L$) must be analyzed; do not assume correct support to prove correct support.

## C5. HD weight rates (candidate sufficient, not universal necessary)

Under total-likelihood normalization and suitable score concentration / design:
$$
\max_{j\in S_n}\frac{\widehat\lambda_{n,j}}{\sqrt n}\to_p 0,\qquad
\min_{j\notin S_n}\frac{\widehat\lambda_{n,j}}{\sqrt{n\log p_n}}\to_p\infty.
$$
These must be derived from $(\mathcal P,T)$, not imposed externally.

Status: **open** (fixed-$p$ analogue partially bridged via Johnson C.2 in LeanWiki).

## C6. Endogenous freezing and oracle transfer

### C6a. EM fixed-point representation (proved, pathwise)

Convergent exact M-steps satisfy a weighted-abs problem at the limit weights.
Status: **proved** (`EmArgminClosed.isWeightedAbsMin_of_tendsto`).
Does **not** imply statistical exogeneity.

### C6b. Orthogonal Lipschitz / support stability (proved)

`|B(λ)−B(μ)| ≤ |λ−μ|/n`; support preserved under strict selection margins.
Status: **proved** (`WeightedLassoStability`).

### C6c. Beta-min with endogenous weights (proved, orthogonal deterministic)

`|β⁰| > λ̂/n + |Z−β⁰|` implies no false negative.
Status: **proved** (`BetaMin.no_false_neg_of_beta_min`). Probabilistic GLM version open.

### C6d. Uniform oracle over admissible weight region (partial)

Deterministic core: `AdmissibleWeightRegion` preserves support without
`λ̂→λ*`. Filter packaging: `Tendsto` ⇒ eventual membership.
**Probabilistic packaging proved:**
`P(region)→1 ⇒ P(support eq)→1`
(`OracleTransferMeasure.tendsto_prob_supportEq_of_tendsto_prob_admissible`).
Inhabiting high-prob membership for EM/EB remains **open**
(`EmWeightConcentrationGoal`). Fixed-`Z` algorithmic path closed by
`EmIterateSupport.eventually_support_eq_of_emCoord_contraction`.

### C6e. Hierarchical EM local contractivity (partial)

Fixed-pilot orthogonal coordinate map is Lipschitz with constant
`(H−L)²/(4n)`, a contraction when that constant is `<1`, and Banach
convergence of iterates (`EmContractivity.tendsto_emCoord_iterate`).
ECM lag coupling `(β,t)` (weight at pilot `t`) is Lipschitz / contractive
with constant `(H−L)²/(2n)` (`EmCouple`). Full learned `(β,θ)` with
`θ=(L,H,q)` remains **open**.

### C6f. Prior sensitivity from `w' = −Var` (proved, two-point)

`Var ≤ (H−L)²/4` ⇒ Lipschitz constant of EM weights; coefficient error `ε`
stays inside margin `Δ` when `((H−L)²/4)ε < Δ`, equivalently
`|H−L| < 2√(Δ/ε)` (`rate_gap_lt_of_stability_budget`).
Status: **proved** (two-point Lipschitz; finite-mixer
`FiniteWeightDeriv.finiteWeight_lipschitz` via Popoviciu).
General (non-finite) measure `w'=−Var` still open.
