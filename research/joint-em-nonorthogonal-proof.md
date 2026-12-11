# Joint EM for the Gamma–Exponential hierarchy beyond orthogonality

Analytical companion of glm-oracle issue #9 (lean-wiki issues #8 and #9), dated 2026-12-11. It extends `joint-em-gamma-exp-proof.md`, which treats the orthogonal design `XᵀX = nI`.

**Labels.**

- **[F]** formalized in LeanWiki. The named declaration compiles with the pinned toolchain and uses only `propext`, `Classical.choice` and `Quot.sound`.
- **[A]** analytic proof in this document, not formalized.
- **[H]** heuristic computation. It is not a proof.
- **[N]** numerical observation. It does not establish any theorem.

**Lean modules.**

- `LeanWikiLib.Optimization.WeightedLassoDesign`;
- `LeanWikiLib.Shrinkage.GammaExpEMDesign`;
- `LeanWikiLib.Statistics.GammaExpEMDesignOracle`, which together with the two modules above forms lean-wiki PR #10 (23 audited declarations);
- `LeanWikiLib.Shrinkage.GammaExpHyper`, lean-wiki PR #11 (10 audited declarations).

## 0. Objects that must not be conflated

| Object | Definition | Status here |
|---|---|---|
| global MAP | a global maximizer of the joint objective `J(β, H)` | existence is known only in the orthogonal case (orthogonal doc, Prop. 2.1); not studied for a general design |
| local maximizer | a local maximizer of `J` | §8 (Theorem C) |
| stationary point | KKT point of `J` in `β` and `∂_H J = 0` | an EM fixed point is one of these |
| EM fixed point | `x` with `x ∈ T(x)` for the exact EM relation `T` | its existence is analytic only (orthogonal doc §9) |
| finite EM iterate | `x^m` of an exact EM trajectory | **all formalized statements concern this object** |
| deterministic index | `M_k ≥ 2`, a function of `k` only | [F] |
| random index | `M_k(ε) ≥ 2` | [A], with a measurability caveat |

Monotonicity of `J` along the EM implies only that the sequence `J(x^m)` is monotone. When `J` is bounded above along the trajectory, that sequence converges. Nothing here infers convergence of the iterates `x^m` from monotonicity.

## 1. Model and EM step

The data model is `y = Xβ* + ε`, with `X ∈ ℝ^{n×p}` deterministic, `ε ~ N(0, I_n)`, `S = supp β*` and `s_k = sign β*_k`. The hierarchy is

- `β_j | λ_j ~ Laplace(λ_j)`;
- `λ_j | H ~ Gamma(a, rate 1/H)`;
- `H ~ Exp(c)`, with `a, c > 0` fixed and independent of `n` and `p`.

For a general log-likelihood `ℓ`, the joint objective is

```
J_ℓ(β, H) = ℓ(β) + p log H − cH − (a+1) Σ_j log(1 + H|β_j|)        (Lean: jointObjGen)
```

One exact EM step from `x = (β, H)` has three parts:

- **E-step.** `w_j = (a+1)/(1/H + |β_j|)` (Lean: `emWeights`).
- **β-step.** `β'` is an exact maximizer of `ℓ(b) − Σ_j w_j|b_j|`.
- **H-step.** `H' = (√(a²p² + 4cW) − ap)/(2c)` with `W = Σ_j w_j` (Lean: `hStep`).

For the Gaussian linear model, `ℓ = designLogLik X y = −½‖y − Xβ‖²` and the β-step is an exact weighted LASSO. Lean encodes the step as the relation `IsDesignEMStep`, not as a chosen minimizer. The theorems therefore hold for **every** exact trajectory, and `exists_designEM_trajectory` [F] proves that one exists.

## 2. P0-3.1: Monotonicity, including GLMs

**Theorem 2.1** [F] `jointObjGen_le_of_surrogate`. The log-likelihood `ℓ` is arbitrary. Suppose `β'` does not decrease the surrogate:

```
ℓ(β) − Σ_j w_j|β_j| ≤ ℓ(β') − Σ_j w_j|β'_j|,    w = emWeights a (β, H).
```

Then `J_ℓ(β, H) ≤ J_ℓ(β', H')`, where `H'` is the exact H-step.

*Proof.* MM minorization of `−(a+1) log(1/H + |β_j|)` via `log y ≤ y − 1`, followed by the exact H-step (orthogonal doc, Lemma 3.1–3.2). ∎

**Scope.**

- The statement covers every GLM log-likelihood: logistic, Poisson, and any other with known dispersion.
- It also covers *generalized* EM, where the β-step only improves the surrogate. This includes a finite number of proximal-gradient or coordinate-descent passes started at `β`.
- The Gaussian exact step is the special case `jointObjGen_le_designEMStep` [F].
- For a GLM, existence of an exact weighted-ℓ₁ maximizer needs coercivity of `−ℓ` on the relevant subspace. That is not formalized.

## 3. Weighted LASSO optimality

Write `g(β) = Xᵀ(y − Xβ)` (Lean: `wlScore`). The KKT conditions without a sign function are (`WLKKT`)

```
|g_j(β̂)| ≤ w_j    and    g_j(β̂) β̂_j = w_j |β̂_j|        for every j.
```

**Theorem 3.1** [F] `wlObj_gap`. If `β̂` satisfies KKT, then for every `β`

```
Φ(β) ≥ Φ(β̂) + ½‖X(β − β̂)‖² + Σ_j (w_j − |g_j(β̂)|) |β_j|,     Φ = ½‖y − Xβ‖² + Σ_j w_j|β_j|.
```

**Corollaries** [F].

- `isMin_of_wlKKT`: KKT implies global minimality.
- `eq_of_wlKKT_strict`: assume KKT with strict dual feasibility `|g_j| < w_j` off `S`, and injectivity of `X` on vectors supported in `S`. Then every minimizer equals `β̂`.
- Uniqueness therefore needs injectivity on the support only, not on all of `ℝ^p`. The case `p > n` is allowed.

## 4. P0-3.2: Invariance of the oracle region via a primal–dual witness

**Design quantities** (`DesignModel`):

- `RestrictedEig X S κ`: `κ Σ v_k² ≤ ‖Xv‖²` for every `v` supported in `S`. Typically `κ = φn`.
- `Σ_i X_ij² ≤ N` for every column. Typically `N = n`.
- `|(Xᵀε)_j| ≤ T` (the noise event).
- `min_S |β*_k| ≥ b₀`.

**Constants.** `actC = √(|S|/κ²)` and `crossC = √(N|S|/κ)`.

**Oracle region** (`DesignRegion b c S`): `supp β ⊆ S`, `|β_k| ≥ b` on `S`, and `p/(2c) ≤ H ≤ p/c`.

**Primal–dual witness** [F] (`exists_oracleError`, `pdw_step`). Let `e` be the restricted least-squares error, defined by `supp e ⊆ S` and `(XᵀXe)_S = (Xᵀε)_S`. Then `β* + e` is the restricted LS oracle. For weights `w`, let `u` solve `(XᵀXu)_S = (w ∘ s)_S` with `supp u ⊆ S`. The candidate `β̂ = β* + e − u` satisfies the KKT conditions of the weighted LASSO when two conditions hold:

- **Sign condition:** `|u_k + e_k| < |β*_k|` on `S`.
- **Strict dual feasibility:** `|(Xᵀε)_j − (XᵀXe)_j + (XᵀXu)_j| < w_j` off `S`.

**Bounds** [F] (`oracleError_bounds`, `correction_bounds`, from `normalEq_sq_bounds`). If `‖(XᵀXv)_S‖_∞ ≤ M`, then `‖v‖_∞ ≤ actC·M` and `|(XᵀXv)_j| ≤ crossC·M` for every `j`.

**Theorem 4.1** [F] `designEMStep_region`. Assume

- `2(a+1)|S| ≤ p`;
- `actC·(T + (a+1)/b) ≤ b₀ − b`;
- `T + crossC·T + crossC·(a+1)/b < (a+1)p/(2c)`.

If `x` is in the region and `x'` is any exact EM step from `x`, then `x'` is in the region and `‖β' − (β* + e)‖_∞ ≤ actC·(a+1)/b`.

*Proof idea.*

- In the region, inactive weights are `(a+1)H ≥ (a+1)p/(2c)` and active weights are `≤ (a+1)/b`.
- The witness therefore needs only the bounds above. By Theorem 3.1, every exact minimizer equals the witness.
- `hStep_le_of_weights` keeps `H' ≤ p/c`. `2(a+1)|S| ≤ p` keeps `H' ≥ p/(2c)`. ∎

**Comparison with the assumptions for LASSO support recovery.**

- With a uniform penalty `λ`, LASSO sign recovery requires an irrepresentable condition. Zhao–Yu 2006 and Wainwright 2009 show that it is essentially necessary.
- Theorem 4.1 **does not require any irrepresentable condition**. It needs only a restricted eigenvalue on the true support, bounded column norms, and the dimensional inequality above.
- The reason is the weight ratio inside the region: `inactive/active ≥ p·b/(2c)`. That ratio dominates the cross term `crossC·(a+1)/b = O(√(s/φ))` once `p` is large.
- This is the weighted ("adaptive") irrepresentable mechanism of the adaptive LASSO literature (Zou 2006; Huang–Ma–Zhang 2008). The new element here is that the weight ratio is produced by the **learned** scale `H ∈ [p/(2c), p/c]`, not by a tuning sequence.

**Asymptotic reading** [A]. Take `κ = φn`, `N = n`, `T = √(4n log p)`, `b = b₀/2`, and fixed `s, φ, a, c, b₀`.

- `hact` holds as soon as `√(s log p / n) → 0`.
- `hdual` holds as soon as `√(n log p)/p → 0`.
- Invariance therefore holds for `√(n log p) ≪ p`, with no condition on `p/n` beyond `log p = o(n)`.

## 5. P0-3.3: Entering the region versus remaining in it

**Null start.** `x⁰ = (0, p/c) = argmax_H J(0, H)`.

- Every first weight is `(a+1)p/c`, so the first β-step is a LASSO with the uniform penalty `(a+1)p/c`.
- Every first weight is equal, so `W⁰ = (a+1)p²/c` and `H¹ = p/c` **exactly** (part of the conclusion of `designEMStep_nullStart`).

**Theorem 5.1** [F] `designEMStep_nullStart`. Assume:

- **strict sign-irrepresentability:** for every `j ∉ S` there is `θ_j` supported in `S` with `(XᵀXθ_j)_S = (XᵀX_j)_S` and `|θ_jᵀ s| ≤ 1 − γ`;
- `actC·(T + (a+1)p/c) ≤ b₀ − b`;
- `T + crossC·T < γ(a+1)p/c`.

Then every exact first step lands in the region with `H¹ = p/c`.

**Theorem 5.2** [F] `designEM_trajectory_oracle`. Under Theorems 4.1 and 5.1 together, every exact null-start trajectory has two properties:

- for all `m ≥ 1` it is in the region;
- for all `m ≥ 2` it satisfies `‖β^m − (β* + e)‖_∞ ≤ actC·(a+1)/b`.

The two quantifiers are uniform in `m`.

**Entry versus invariance.**

| | Entry, `m = 0 → 1` | Remaining, `m ≥ 1` |
|---|---|---|
| Penalty | uniform `(a+1)p/c` | inactive `≥ (a+1)p/(2c)`, active `≤ (a+1)/b` |
| Cross-covariance condition | strict sign-irrepresentability with margin `γ` | none (restricted eigenvalue only) |
| Active bias | `actC·(a+1)p/c ≍ p/n` | `actC·(a+1)/b ≍ 1/n` |
| Dimensional condition | `√(n log p) ≪ p ≪ n` | `√(n log p) ≪ p` |

**Obstruction to a relaxed entry** [A]. One might try to enter under the restricted eigenvalue alone, letting the first step produce false positives and the second step remove them. The mechanism of Theorem 4.1 is not available for such false positives.

- At step 2, a coordinate with `|β¹_j| = t` gets the weight `(a+1)/(c/p + t)`.
- That weight is of order `(a+1)H` only on the GDP flat zone `t ≲ c/p`.
- The first-step LASSO ℓ∞ error is of order `λ/(φn) ≍ p/n`. In the regime `p² ≫ n log p` this is much larger than `c/p`.
- A first-step false positive of size `≍ p/n` therefore gets weight `≍ n/p`. Since `n/p ≪ √(n log p)` exactly when `p ≫ √(n/log p)`, that weight is below the noise level of the score.
- A proof of relaxed entry would need a finer control of the false positives: their magnitude, or the cancellation of their score. This is the smallest open analytic step on the initialization side.

**Alternative data-driven initializations.**

- *Least-squares start.* In the orthogonal case it provably keeps `Θ_p(p)` false positives (orthogonal doc, Lemma 4.1 [F]). In the design simulations it never recovers the support (§9, [N]).
- *Coordinatewise start.* It requires `a > 1/(2α − 1)` in the orthogonal case. It is not extended to a general design.
- *Multiple starts ranked by `J`.* Not justified: in the orthogonal case the global ordering of `J` favours false positives when `a < 1/(2α − 1)` (Theorem D).
- The null start remains the only data-driven start with a formal entry guarantee. That guarantee needs strict sign-irrepresentability.

## 6. P0-3.4: Distance to the oracle, and normality

**Theorem 6.1** [F] `prob_designEMOracleEvent_ge`. Under the assumptions of Theorems 4.1 and 5.1 with a general `T`,

```
P(DesignEMOracleEvent) ≥ 1 − 2p exp(−T²/(2N)).
```

The proof uses `HasSubgaussianMGF.sum_of_iIndepFun` from Mathlib and a union bound.

**Theorem 6.2** [F] `tendsto_prob_designEMOracleEvent`. Assume:

- `p, n → ∞`, `p/n → 0`, `n log p/p² → 0`;
- `RestrictedEig(X, S, φn)` and column norms `≤ n`;
- strict sign-irrepresentability with margin `γ`;
- `|S| ≤ s` and `min_S |β*| ≥ b₀`.

Then, with probability tending to one:

- an exact null-start trajectory exists;
- **every** exact null-start trajectory has support exactly `S` and `H^m ∈ [p/(2c), p/c]` for all `m ≥ 1`;
- for all `m ≥ 2`, `‖β^m − β^{or}‖_∞ ≤ 2(a+1)√s/(φ b₀ n)`, where `β^{or} = β* + e` is the restricted LS oracle.

So `β^m − β^{or} = O_p(1/n)` **uniformly in `m ≥ 2`**.

**Theorem 6.3** [F] `tendsto_law_designEM_of_oracle` (law transfer). The ingredients are:

- a selection `B` that returns an exact trajectory whenever one exists;
- the oracle error `E`;
- deterministic indices `M_k ≥ 2`;
- an enumeration of `S` by `Fin s`.

If `√n·E_S` converges in law to some `μ`, then `√n(β^{M_k} − β*)_S` converges in law to the same `μ`.

**Classical input** [A]. For fixed `X`, `E_S = (X_SᵀX_S)^{-1}X_Sᵀε`, so `√n E_S ~ N(0, (X_SᵀX_S/n)^{-1})` exactly. If `X_SᵀX_S/n → G` (positive definite), the limit is `N(0, G^{-1})`. This hypothesis (`hlaw`) is not yet formalized.

**Random stopping indices** [A].

- On the event of Theorem 6.2, the bound holds for every `m ≥ 2` simultaneously. It therefore also holds at any random `M(ε) ≥ 2`, and the same Slutsky argument applies.
- The only extra requirement is measurability of `ε ↦ β^{M(ε)}(ε)`. This is why the formal statement uses deterministic `M_k`.
- The same remark covers limit points of the trajectory and EM fixed points inside the region. Their existence is not formalized.

**Measurable selections** [A].

- `E` is linear in `ε`.
- On the event, the exact trajectory is unique (Theorem 3.1), so any two selections agree there.
- A globally measurable `B` exists by a measurable-argmin selection theorem. It is not formalized; the formal statement keeps it as a hypothesis.

## 7. P1: Learning `(a, c)`

**Nonexistence for the joint MAP** [F] (lean-wiki PR #11). The objective is `fullJoint`, with every normalization term in `a` and `c`.

- `freeC_noMax` (`p ≥ 2`): with `c` free there is no joint maximizer. The supremum is `+∞`, approached along `β = 0`, `H → ∞`, `c = 1/H`, using the profile `(p − 1) log H`.
- `freeA_noMax`: with `a` free there is no joint maximizer, since `p log a → ∞` at `β = 0`.
- `hyperC_unbounded`: a proper `Gamma(α, r)` hyperprior on `c` with `α < p` does not help. Only a shape `α ≥ p` cancels `(p − 1) log H`. That would be a dimension-dependent hyperprior chosen to force the conclusion, which the directive excludes.
- `hyperA_bounded`: a `Gamma(α, r)` hyperprior on `a` with `r > 0` makes the objective bounded above (Gaussian `ℓ ≤ 0`). This is boundedness only.

**Single-realization non-identifiability of `c`** [A]. Work in the Bayesian model, where `β` is drawn from the hierarchy.

- The data depend on `c` only through the single latent variable `H`: `y ⫫ c | H`.
- By data processing, `TV(P_c^y, P_{2c}^y) ≤ TV(Exp(c), Exp(2c))`.
- `TV(Exp(c), Exp(2c)) = 1/4` for every `c` (the densities cross at `log 2/c`).
- So the bound holds for all `n` and `p`. By Le Cam's two-point argument, **no estimator of `c` is consistent**, whatever its form (joint MAP, type-II, or other).
- The fixed `c` in Theorems 4.1–6.3 is therefore not a missed learning opportunity. `c` is not asymptotically learnable. The theorems hold for every fixed `c > 0`, and `c` is never tuned with `n`.

**Learning `a`.**

- In the frequentist model, `β*` is exactly sparse. That is a point mass that the continuous GDP prior does not contain, so `a` has no true value.
- `freeA_noMax` shows that the joint MAP drives `a → ∞`, which is a collapse.
- With a `Gamma(α, r)` hyperprior [H], the stationarity equation in `a` gives `â = (p + α − 1)/(r + Σ_j log(1 + H|β_j|))`.
- On the oracle region the sum is `≈ s log(p b₀/c)`, so `â ≍ p/(s log p) → ∞`.
- The active weight then becomes `≍ â/b₀`, and the active bias `≍ p/(n s b₀ log p)`.
- `√n`-normality would require `p ≪ √n log p`. Together with `p ≫ √(n log p)`, this leaves a window of relative width `√(log p)`.
- This is not presented as successful learning. It is a heuristic indicating that learning `a` trades oracle normality for nothing. **Open:** a rigorous analysis of the `a`-hyperprior EM, or a proof that its maximizer is interior.

**Conclusion of P1.** Within this family, only the global scale `H` is learnable from data, and it is learned by a closed-form H-step. The shape `a` and the rate `c` are constants of the family:

- neither depends on `n`, and neither is tuned;
- the formal results hold for every fixed pair `a, c > 0`;
- joint MAP learning of either one is degenerate [F];
- `c` cannot be learned consistently at all [A].

## 8. P2: Corrections to the orthogonal analysis

The following corrections were applied to `joint-em-gamma-exp-proof.md` and to `manuscript/inverse-prior-status.tex`.

1. **Theorem D is strict.** Its hypothesis `α > (a+1)(α − ½)` is equivalent to `a < 1/(2α − 1)`. The consequence previously written "`a ≤ 1/(2α − 1)`" now reads "`a < 1/(2α − 1)`".
   - At the boundary `a = 1/(2α − 1)`, the two sides of the proof are both `α log n (1 + o(1))`, so the argument is inconclusive.
   - The boundary case is recorded as open.
2. **Theorem C is about persistent false positives in low dimension.** The precise statement is: if `p/√n → 0` and `p − s ≥ 1`, then with probability tending to one **there exists** a null coordinate `j` with `β_j^m ≠ 0` **for all** `m ≥ 1`.
   - The same `j` serves for every `m`, because `β_j^m = 0` forces `|ε_j| ≤ (a+1)p/(c√n)` at every step.
   - It says nothing about removing active coefficients. The manuscript previously said that active coefficients are removed; that sentence was wrong and has been replaced.
   - [A] The argument of Props. 2.2–2.3 uses only local optimality in `β_j` and `∂_H J = 0`. The global-MAP part therefore extends to **every local maximizer**.
3. **Deterministic versus random stopping indices.** The orthogonal CLT is formalized for deterministic `M_n ≥ 2` (`tendsto_law_scaledActiveError`). Random `K_n` is [A] (§6).
4. **Estimator types.** The orthogonal §8 sentence "the null-start EM converges to an oracle local maximizer" now distinguishes three facts:
   - finite iterates are oracle [F];
   - convergence of the trajectory relies on the contraction of §9 [A];
   - the limit is a stationary point, and its local maximality is a second-order sketch [A].
5. **Convergence is not inferred from monotonicity anywhere** (§0).

## 9. Numerical study [N]

**Script and outputs.**

- Script: `experiments/sim_gamma_exp_em_design.py`.
- Output: `experiments/results_gamma_exp_em_design.json`.
- Settings: seed 20261211, `n = 4000`, `p = 400`, `s = 5`, `b₀ = 0.5`, `a = c = 1`, 30 replications per design.
- Pairing: every method sees the same `(X, y)` within a replication.

**Methods.**

- EM null start and EM LS start: the exact β-step is solved by FISTA with restart, followed by a KKT polish that certifies the solution to `10⁻¹⁰`. The EM stops when the update is below `10⁻¹²` or at 60 iterations. The reported "final" value is a **finite iterate**, not a limit.
- LASSO-CV and adaptive LASSO: 5-fold cross-validation over a 40-point grid.
- Restricted oracle.

**Results.** "irr" is the sample `max_{j∉S} |θ_jᵀ s|`; λmin is `λmin(X_SᵀX_S/n)`. For the EM null start, `n·dist` is `n‖β^m − β^{or}‖_∞`.

| design | irr | λmin | EM-null exact m=1/m=2/final | FDR | FNR | ℓ₂ | `n·dist` m=2/final | EM-LS exact/FDR | CV exact/FDR | aLASSO exact/FDR | oracle ℓ₂ |
|---|---|---|---|---|---|---|---|---|---|---|---|
| orth | 0.00 | 1.00 | 1.00/1.00/1.00 | 0 | 0 | .037 | 7.7/4.1 | .03/.36 | 0/.87 | .57/.17 | .037 |
| AR(.3) | 0.36 | 0.95 | 1.00/1.00/1.00 | 0 | 0 | .037 | 7.8/4.2 | 0/.34 | 0/.85 | .67/.13 | .037 |
| AR(.6) | 0.66 | 0.89 | 1.00/1.00/1.00 | 0 | 0 | .031 | 269/4.6 | .03/.34 | 0/.85 | .47/.19 | .031 |
| AR(.9) | 0.95 | 0.67 | 0.73/0.90/0.93 | .006 | .013 | .063 | 1960/87 | .20/.23 | 0/.84 | .23/.31 | .037 |
| eq(.3) | 0.36 | 0.67 | 1.00/1.00/1.00 | 0 | 0 | .036 | 44/6.9 | 0/.33 | 0/.86 | .57/.17 | .036 |
| eq(.6) | 0.41 | 0.38 | 0.00/0.90/0.93 | .011 | 0 | .054 | 1711/28 | .07/.32 | 0/.86 | .60/.15 | .050 |
| irrep-violating | 1.38 | 0.96 | 0/0/0 | .25 | .40 | .99 | 2869/2770 | 0/.36 | 0/.91 | .50/.16 | .032 |

**Additional observations.**

- Every EM run was monotone in `J`, and every β-step was KKT-certified.
- `cH/p ≈ 0.975` in every design.
- Median time: EM about 0.3 s, against 5–11 s for the cross-validated methods.
- In the orthogonal case the minimum weight separation (smallest inactive weight over largest active weight) is about 178.

**Reading.** None of these observations establishes a theorem.

- **Where irr < 1 and λmin is moderate,** the null-start EM is oracle-like from `m = 1` or `m = 2`. There `n·dist` is `O(1)`, consistent with Theorem 6.2.
- **eq(.6).** Entry at `m = 1` fails in 30/30 runs, yet the support is exact at `m = 2` in 27/30 runs.
  - The finite-sample entry condition `hact0` fails here: `(a+1)p/(cλmin n) ≈ 0.53 > b₀`.
  - The theory does not cover this recovery at `m = 2`. It is the numerical counterpart of the relaxed-entry problem of §5.
- **Irrepresentable-violating design** (decoy column `(2/3)(x₀ + x₁) + 0.2·noise`, irr = 1.38).
  - The EM converges to a wrong stationary configuration: the decoy replaces `x₀` and `x₁`.
  - This is consistent with the necessity of an entry condition. It is a persistent trap: the EM does not escape it.
- **Least-squares start** fails in every design, consistent with the orthogonal Lemma 4.1.
- **LASSO-CV** never selects the exact support (FDR ≈ 0.85).
- **Adaptive LASSO** with CV reaches 0.23–0.67.

## 10. Literature comparison: what is known and what is new

**Already in the literature (not claimed as new).**

- **Generalized double Pareto prior and its EM** (Armagan–Dunson–Lee 2013). Same marginal prior. Their oracle theorem uses **fixed `p` and hyperparameters that depend on `n`**. Here `H` is learned, `a` and `c` are fixed, and `p` must grow. A fixed-`p` oracle is impossible for this learning rule (orthogonal Theorem C).
- **Reweighted ℓ₁** (Candès–Wakin–Boyd 2008). The weight `1/(|β_j| + ε)` is the EM weight with `ε = 1/H`. Here `ε` is learned and `1/H ≈ c/p`, whereas Candès–Wakin–Boyd treat `ε` as a tuning constant.
- **LLA / one-step estimators** (Zou–Li 2008; Fan–Xue–Zou 2014). The β-step is an LLA step for the penalty `(a+1) log(1 + H|β|)`. The strong-oracle LLA theory uses a prescribed `λ_n` and a LASSO initial estimator.
- **Adaptive LASSO** (Zou 2006; Huang–Ma–Zhang 2008, which covers `p ≫ n` with a marginal-regression initial estimator). The weighted irrepresentable mechanism of §4 is of the same nature. The tuning `λ_n` is prescribed or chosen by cross-validation.
- **Nonconvex penalties** (Fan–Li 2001). Their oracle property uses `λ_n → 0` and `√n λ_n → ∞`.
- **LASSO support recovery and irrepresentability** (Zhao–Yu 2006; Wainwright 2009). These works give the entry condition used here.
- **Bayesian variable selection.**
  - Spike-and-slab LASSO (Ročková–George 2018) is a self-adaptive nonconcave penalty from a spike-and-slab Laplace mixture. A detailed comparison of its hyperparameter conditions is pending the digest of the source.
  - Castillo–Schmidt-Hieber–van der Vaart 2015 prove posterior contraction and selection with complexity priors on the model size whose decay depends on `p`.

**New, provisional pending a fuller literature audit.**

1. A joint EM with a closed-form learned global scale `H`, and constants `(a, c)` that are independent of `n` and `p`. It is proved, and formally verified in Lean, to have:
   - exact selection and an `O_p(1/n)` distance to the restricted LS oracle, uniformly in the iteration;
   - the oracle law, given the classical Gaussian input;
   - all of this under a restricted eigenvalue condition, strict sign-irrepresentability at entry, and `√(n log p) ≪ p ≪ n`.
2. The separation between **entry**, which needs irrepresentability, and **invariance**, which needs only a restricted eigenvalue, with the invariance region defined by the learned `H`.
3. The nonexistence results for joint MAP learning of `(a, c)` [F], and the single-realization non-identifiability of `c` [A].

**What is honestly not achieved.**

- The effective penalty level `(a+1)H ≍ p` is data-driven but **calibrated by the dimension**, so the guarantee holds only when `p` lies in the window above. Fixed `p` fails (orthogonal Theorem C).
- GLMs: only monotonicity is covered.
- Designs that violate irrepresentability at entry: the numerics show a persistent wrong configuration.

## 11. Frontier

**Proved [F].**

- Monotonicity for arbitrary `ℓ`.
- Weighted-LASSO optimality and uniqueness.
- Primal–dual witness bounds.
- Invariance under a restricted eigenvalue only.
- Entry from the null start under strict sign-irrepresentability.
- The non-asymptotic oracle event and its probability tending to one.
- Law transfer for deterministic indices.
- Nonexistence for joint MAP in `(a, c)`.

**Not proved, and why.**

- The `N(0, G⁻¹)` input `hlaw`: classical, but needs Gaussian linear images in Mathlib.
- Measurable selections: need a measurable argmin.
- Random indices: need measurability of the stopped iterate.
- Trajectory convergence: the contraction is [A] only.
- Relaxed entry: obstructed (§5).
- GLM oracle: needs a likelihood curvature and score concentration analogue of §4.
- Type-II learning of `a`: open.
- The boundary case of Theorem D: open.

**Smallest next steps.**

1. Formalize `hlaw` for fixed `s`: the law of `√n(X_SᵀX_S)^{-1}X_Sᵀε` under `stdNoise` is Gaussian, and it converges when `X_SᵀX_S/n → G`. This would make the design oracle theorem free of analytic inputs.
2. Prove that the first-step false positives on the eq-type designs have magnitude `O(c/p)`, or find the counterexample. This is the relaxed-entry question.
3. Prove a GLM version of Theorem 4.1: a restricted strong concavity of `ℓ` on `S` replaces `RestrictedEig`.
