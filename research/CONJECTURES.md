# Conjectures

## C1. Existence of a proper hierarchical prior–learning pair (distribution-agnostic)

There exist a proper family $\mathcal P=\{\pi_\theta\}$ on positive Laplace rates and a well-posed data-driven rule $T$ such that, under explicit design and GLM regularity, the induced total-likelihood weights satisfy selection consistency and active-coefficient oracle normality without CV or externally prescribed $n$-dependent hyperparameters.

Status: **open**. Inverse design track; Gamma is benchmark only.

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
