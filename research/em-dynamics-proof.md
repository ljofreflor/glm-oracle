# Dynamics of the endogenous coordinatewise EM-LASSO (issue #26)

Analytical proofs and audit, 2026-12-13. LeanWiki formalization: lean-wiki #29 (PR #30):
- modules `LeanWikiLib.Optimization.NormalExpEMDynamics` and `LeanWikiLib.Optimization.NormalExpEMSharedRate`;
- status of each statement in `research/THEOREMS.md` (rows E1–E9).

Experiments:
- `experiments/sim_em_dynamics_scalar.py` → `results_em_dynamics_scalar.json`;
- `experiments/sim_em_dynamics_vector.py` → `results_em_dynamics_vector.json`.

**Question.** Why can a joint EM reach a statistically good estimate along its trajectory and then abandon it? This document describes the phenomenon. It does not correct it: no new priors, oracle constraints, grids, external penalties or stopping rules are introduced.

## 0. Objects (not to be conflated)

**Hierarchy** (Park–Casella with coordinate-specific rates; `τ_j²` latent; `β, σ², λ_1..λ_p` estimated jointly):

```
y | β, σ² ~ N(Xβ, σ² I_n),   β_j | τ_j², σ² ~ N(0, σ² τ_j²),   τ_j² | λ_j ~ Exp(λ_j²/2).
```

**Estimators** (kept apart throughout):
- **PCi**: the EM with individual rates. **PCs**: the EM with one shared rate `λ`.
- **GE**: the Gamma–Exponential joint EM, a benchmark (`joint-em-gamma-exp-proof.md`).
- **NPMLE + MAP**: diagnostic only (`inverse-laplace-singular-proof.md` §6.1).

**Four notions of support** (the experiments report each separately):
1. the *exact* support of an iterate, `{j : β_j^{(k)} ≠ 0}`;
2. the support of the *limit*;
3. a *tolerance* support, `{j : |β_j^{(k)}| > tol·σ/√n}`;
4. an externally *thresholded* support.

## 1. Audit of the historical derivations

Sources: `ljofreflor/glmNetAutoLambda` at `80d4e9a`. Files:
- `paper/math_notes/em_algorithm_single_lambda/em_algorithm_single_lambda.tex`;
- `paper/math_notes/oracle_free_lambda_i/{oracle_free_lambda_i.tex, toy_lambda_j_map.R}`;
- `R/em_lasso_glm.R`;
- `wiki/learned/09-automatic-lambda-and-benchmark.md`;
- `problems/tex/O-TM-lambda-i.tex`.

**A1 (E-step, correct).** The full conditional of `τ_j²` is `GIG(1/2, β_j²/σ², λ_j²)`. With `K_{-1/2} = K_{1/2}` and `K_{3/2}(x) = K_{1/2}(x)(1+1/x)`:

```
ω_j = E[1/τ_j²] = λ_j σ / |β_j|,      m_j = E[τ_j²] = |β_j|/(λ_j σ) + 1/λ_j²      (β_j ≠ 0).
```

`E[log τ_j²]` is finite for `β_j ≠ 0` and enters `Q` only as a constant.

**A2 (Q and the β, λ steps, correct).**

```
Q = −((n+p)/2) log σ² − (‖y − Xβ‖² + Σ_j ω_j β_j²)/(2σ²) + Σ_j [log(λ_j²/2) − λ_j² m_j/2] + C.
```

- **β-step.** The weighted ridge `(XᵀX + Ω)⁻¹Xᵀy` does not depend on `σ²`, so the joint `(β, σ²)` maximization is exact.
- **Rate step.** `∂/∂λ_j: 2/λ_j − λ_j m_j = 0` gives `λ_j² = 2/m_j`. With a shared rate, `λ² = 2p/Σ_j m_j`, which matches the single-λ note and `em_lasso_glm.R`.
- **Constant.** The oracle-free note hedges ("exact constant depends on the Exp parameterization"). For the stated parameterization `Exp(λ²/2)` the constant is exactly 2.

**A3 (σ-step: the historical formula is not the M-step).** The exact maximizer of `Q` in `σ²` is

```
σ²_{k+1} = (‖y − Xβ^{(k+1)}‖² + Σ_j ω_j^{(k)} (β_j^{(k+1)})²) / (n + p),
ω_j^{(k)} (β_j^{(k+1)})² = λ_j^{(k)} σ^{(k)} (β_j^{(k+1)})² / |β_j^{(k)}|.
```

The single-λ note (eq. `sigma_update_final`, Algorithm 1, "Asymptotic cancellation; no Ω") replaces the quadratic term by `λ^{(k)} σ^{(k)} ‖β^{(k+1)}‖₁`. The two expressions agree only when `|β_j^{(k+1)}| = |β_j^{(k)}|` for all `j`, that is, at a fixed point. Away from fixed points the implemented σ-step is therefore not an M-step, and EM monotonicity is not guaranteed for that iteration. The fixed points are the same. All experiments here use the exact quadratic term.

**A4 (`β_j = 0` and infinite moments).** At `β_j = 0` the conditional is `Gamma(1/2, rate λ_j²/2)`, so `m_j = 1/λ_j²` is finite but `ω_j = +∞`. Hence:
- the ridge step returns `β_j = 0` again, so an exact zero is **absorbing**;
- the rate step gives `λ_j ← √2 λ_j`, so `λ_j → ∞` geometrically;
- the observed log posterior contains `log λ_j − λ_j|β_j|/σ = log λ_j → +∞` along this path.

The "stable form" of the single-λ note (`Ω⁻¹_jj = 0`) is the correct limiting β-step. `E[τ²]` is always finite for `λ > 0`; only `E[1/τ²]` is infinite, and only at `β_j = 0`.

**A5 (`em_lasso_glm.R`).** Four points:
- **No dispersion.** The implemented hierarchy is `β_j | τ_j ~ N(0, τ_j)`. For the Gaussian family the deviance is halved, so `σ ≡ 1`: dispersion is not estimated and `λ` is in units of `1/σ`.
- **β-step.** For non-Gaussian families it is a single IRLS step. That is a generalized EM only when the step happens to increase `Q`, which is not guaranteed. The code therefore monitors three consecutive decreases.
- **Plateau warning.** The Aitken-type stopping rule carries the comment "a plain one-step change is fooled where EM crawls through a near-fixed point (a_t → 1) and later collapses". §4 (fold delay) and §7 (shared-rate sweep) explain this observation.
- **Collapse diagnostic.** The diagnostic `αλ ≥ λ_max` is consistent with §7.

**A6 (the toy `toy_lambda_j_map.R` was run at the fold point).** With `x2 = 1`, `σ = 1` (so `n = 1`), the toy is exactly the map of §2 with `z = |xy|`. Its "signal" case is `xy = 2`, i.e. `z = 2`, which is the bifurcation value. Its start is `(b₀, h₀) = (0.5, 1)`, which lies strictly below the fold point `(1, 1)` in the competitive order. Collapse is then what §4–§5 predict.

| case | result |
|---|---|
| toy case: `z = 2`, 40 steps | `log b = −43.9`, `log h = 6.2` (collapse) |
| same start, `z = 2.5` | converges to `b₊ = 2`; `log b = 0.6931` after 400 steps |
| same start, `z = 3` | converges to `b₊ = 2.618` |

The remark "attracted to `(0, ∞)` even when `xy` is moderately large" is therefore a fold-point artifact and is withdrawn here.

**A7 (O-TM-lambda-i).** §9 refutes the selection half of the free-λ_j oracle conjecture for the unrestricted EM in the orthogonal Gaussian model with known σ: selection consistency fails for every `p > s`. The normality half holds for fixed nonzero `β_j`.

## 2. Reduction to a universal planar map (P0)

Let `XᵀX = nI_p` (so `p ≤ n`) and `Z = Xᵀy/n`, and let σ be known. The β-step is `β_j ← nZ_j/(n + ω_j)`, so after one step `sign β_j = sign Z_j` and only magnitudes evolve. With

```
z = √n|Z_j|/σ,   b_k = √n|β_j^{(k)}|/σ,   h_k = λ_j^{(k)}/√n,
```

the E- and M-steps reduce to

```
b_{k+1} = z b_k / (b_k + h_k),     h_{k+1} = h_k √(2/(1 + h_k b_k)).                 (2.1)
```

*Check.*
- `n|Z|/(n + λσ/|β|) = σ z b/(√n(b + h))`.
- `m = |β|/(λσ) + 1/λ² = (1 + hb)/(nh²)`, hence `λ'²/n = 2h²/(1 + hb)`.

The same map arises in the Gaussian sequence model `Z ~ N(β, σ²/n)` for any `p`. In that model the dispersion is known by assumption; exact orthogonal regression requires `p ≤ n`.

With a shared rate, `λ² = 2p/Σ m_j` gives `h' = h√(2/(1 + h b̄))`, `b̄ = p⁻¹Σ_j b_j`.

**Objective.** The observed-data log posterior (τ integrated out, flat in λ) is, per coordinate and up to constants,

```
ℓ(b, h) = −(z − b)²/2 + log h − h b.                                                (2.2)
```

**Profile.** Profiling over `h` gives `h = 1/b` and `ℓ_prof(b) = −(z−b)²/2 − log b − 1` [`profile_rate`]. The joint MAP over `(β_j, λ_j)` is therefore the **logarithmic penalty** `log|β_j|`, which is unbounded at `0`: `sup ℓ = +∞` for every `z`. Consequences:
- the global joint MAP does not exist;
- the interior critical points are those of `½(z−b)² + log b`, namely `b² − zb + 1 = 0`;
- the same stationarity equation is the `a = 0`, `H = ∞` limit of the Gamma–Exponential (generalized double Pareto) joint MAP, whose LS-start threshold is `z ≥ 2√(a+1)` (`joint-em-gamma-exp-proof.md`, Lemma 4.1).

**Literature (novelty boundary).**
- **Figueiredo.** The penalty `log|β_j|` is the marginal of the normal–Jeffreys hierarchy (`p(τ²) ∝ 1/τ²`) of Figueiredo, "Adaptive Sparseness Using Jeffreys Prior", NIPS 14 (2001/2002), pp. 697–704; journal version *IEEE TPAMI* 25(9):1150–1159 (2003), DOI 10.1109/TPAMI.2003.1227989. Its EM uses weights `diag(|β_i|⁻²)`. In the orthogonal case this is the one-dimensional map `b ↦ zb²/(b² + 1)`, which has the same fixed-point equation `b² − zb + 1 = 0`.
  - **Not claimed:** the threshold `2` and the formula for `b₊`. I did not verify whether the explicit `2σ` rule is printed in Figueiredo's papers (the PDF text extraction garbled the formulas).
  - **Contribution here:** the two-dimensional Park–Casella dynamics with free `λ_j`, meaning the fold, the delay, the order-theoretic global theorem, the basins and the shared-rate collapse criterion.
- **Candès–Wakin–Boyd (2008).** Reweighted ℓ1 is the majorization–minimization scheme for a log penalty.
- **Hirsch & Smith.** The order method is standard for monotone maps: Hirsch & Smith, "Monotone maps: a review", *J. Difference Equ. Appl.* 11(4–5):379–398 (2005).
- **Bottleneck time.** The passage time `π/√(aμ)` is the standard saddle–node bottleneck estimate.

**Two EM schemes with the same stationary set.**
- The τ-representation EM (2.1) is a two-dimensional map.
- The λ-representation (LLA) EM for the same profile is one-dimensional: `b ↦ (z − 1/b)₊`. It produces exact zeros in finite time when `z < 2` (3 iterations at `z = 1.5`, 30 at `z = 1.99`).

## 3. Fixed points and local type [formal]

- **Fixed points** [`isFixed_iff`]. In `(0, ∞)²`, `F_z(b,h) = (b,h)` iff `b + h = z` and `hb = 1`.
  - `z < 2`: there is none [`no_fixed_of_lt_two`].
  - `z ≥ 2`: they are `(b_±, 1/b_±)`, `b_± = (z ± √(z²−4))/2` [`fixed_eq_bPlus_or_bMinus`, `bPlus_fixed`].
- **Jacobian.** At `(b, 1/b)` the partial derivatives are

```
DF = [[h/z, −b/z], [−h²/4, 3/4]],   tr = u + 3/4,   det = u/2,   u = 1/(1 + b²)
```

[`jacobian_at_fixed`, `jacobian_trace_det`]. The characteristic polynomial `P(μ) = μ² − (u + 3/4)μ + u/2` satisfies `P(1) = 1/4 − u/2`.

- **Upper branch** `b₊ > 1` (`u < 1/2`): both eigenvalues lie in `(0, 1)`. It is a stable node [`upper_branch_node`]. The rate is `μ_max(z) → 3/4` as `z → ∞`; for `z ↓ 2`, `μ_max ≈ 1 − √(z−2)/3`.
- **Lower branch** `b₋ < 1`: one eigenvalue exceeds `1`. It is a saddle [`lower_branch_saddle`].
- **At `z = 2`:** the eigenvalues are `{1, 1/4}` [`fold_eigen`]. This is a fold (saddle–node) bifurcation.

**Numerical checks.** The numerical eigenvalues match the closed forms to `1e-15`. The empirical convergence ratios on the upper branch match `μ_max` to 4–6 digits (`results_em_dynamics_scalar.json`, `fixed_points`, `upper_rate`).

**Objective at the fixed points.** The Hessian of (2.2) is `[[−1, −1], [−1, −1/h²]]`, with determinant `1/h² − 1`. The upper branch is therefore a strict local maximum of `ℓ` and the lower branch a saddle of `ℓ`.

**Expansion.** `b₊(z) = z − 1/z − 1/z³ − 2/z⁵ − …`. At `z = 10`, `b₊ − (z − 1/z) = −1.02·10⁻³`.

## 4. The fold and the delayed collapse

**Center direction at `(1, 1)`, `z = 2`.**
- right eigenvector `v = (1, −1)`;
- left eigenvector `w = (1, −2)`, with `wᵀv = 3`;
- second derivatives: `D²F₁[v,v] = 0` and `D²F₂[v,v] = 1/2`;
- `∂F/∂z = (1/2, 0)`.

**Normal form.** Writing `x = (1,1) + c v` and `z = 2 − ε`:

```
c_{k+1} = c_k − c_k²/6 − ε/6 + O(c³, εc).
```

**Consequences.**
1. **Collapse delay.** For `z = 2 − ε` the passage through the bottleneck takes

   ```
   T(z) ≈ π/√(a μ) = 6π/√(2 − z)      (a = 1/6, μ = ε/6).
   ```

   The table gives the measured collapse time (first `k` with `h_k b_k < 0.1`, from `b₀ = z, h₀ = 1/z`):

   | `ε` | 0.5 | 0.1 | 0.01 | 1e-3 | 1e-4 | 1e-6 |
   |---|---|---|---|---|---|---|
   | `T` | 16 | 52 | 182 | 590 | 1879 | 18844 |
   | `T / (6π/√ε)` | 0.60 | 0.87 | 0.966 | 0.990 | 0.997 | 0.9997 |

   During the passage the iterate stays near `(1, 1)`, i.e. `|β_j| ≈ σ/√n` and `λ_j ≈ √n`. Both the per-coordinate objective increments (minimum `1.7·10⁻⁵` at `z = 1.99`) and the parameter changes are tiny. A *per-coordinate* relative-change rule on the objective, or any rule on parameter changes, therefore declares convergence falsely. This is the false plateau.

   Correction from the vector experiments (§10): the *total* objective does not plateau when other coordinates are collapsing, because each collapsing coordinate adds `½ log 2` per iteration. The objective rule `|Δℓ| < 10⁻⁶|ℓ|` never fired in any run. False plateaus are therefore a property of the iterates (parameters and supports), not of the total objective.
2. **At `z = 2`:** `c_k ≈ 6/k`, i.e. sublinear convergence. Measured: `b_k − 1 = 3.0·10⁻⁵` at `k = 2·10⁵`, against the prediction `3·10⁻⁵`.
3. **For `z ↓ 2`:** the convergence factor on the upper branch is `1 − √(z−2)/3 → 1`, critical slowing down. To reach `1e-8`, it takes 1548 iterations at `z = 2.001` and 45 at `z = 10`.
4. **After collapse:** `h_{k+1}/h_k → √2` and `b_{k+1} ≈ z b_k/h_k`, so `log b_k ≈ −(log 2/4) k²`. The tolerance-crossing time is `T(z) + O(√(log(1/tol)))`, while the exact support never changes (Prop. 5.4).

**Multiplicity.** With `p` coordinates there is always some `z_j` near `2`. For nulls `z_j ~ |N(0,1)|`, the density at `2` is `2φ(2) ≈ 0.108`, so the closest gap is `≈ 1/(0.216 p)` and the stabilization time of the support is of order `6π√(0.216 p)`: about 280 iterations for `p = 1000`. Plateaus followed by late support changes are therefore generic for large `p`. They are not numerical noise.

## 5. Global theory by the competitive order [formal]

**Order.** `(b,h) ⪯ (b',h') ⇔ b ≤ b' ∧ h' ≤ h`.
- `F_z` preserves `⪯` [`emMap_mono`];
- `F_z` is monotone in `z` [`emMap_mono_z`];
- orbits are ordered by their starts and by `z` [`orbit_below`, `orbit_mono_z`].

**Super-solutions.** A point with `z ≤ b + h` and `hb ≤ 1` satisfies `F(x) ⪯ x` [`emMap_below_self`]. Its orbit is monotone: `b` decreases and `h` increases [`orbit_step_below`].

**Proposition 5.1 (limits)** [`limit_fixed`]. Any limit `(B, H)` with `0 < H < ∞` is an interior fixed point. In particular, `(0, H)` with `H` finite is never a limit. *Proof:* `h_{k+1} = h_k√(2/(1 + h_k b_k))` forces `HB = 1`.

**Theorem 5.2 (dichotomy from the least-squares start)** [`dichotomy_ls_start`]. Let `b₀ = z` and `0 < h₀ ≤ 1/z`. Then `b_k ↓` and `h_k ↑`, and:
- if `z < 2`, then `b_k → 0` and `h_k → ∞`;
- if `z ≥ 2`, then `(b_k, h_k) → (b₊, 1/b₊)`; for `z = 2` the limit is `(1, 1)`.

*Proof.* `(z, h₀)` is a super-solution, so the orbit is monotone.
- If `h` stays bounded, the limit is a fixed point (Prop. 5.1). That is impossible for `z < 2`. For `z ≥ 2`, `(b₊, 1/b₊) ⪯ (z, h₀)` because `b₊ ≤ z` and `h₀ ≤ 1/z ≤ 1/b₊`. The orbit then stays above `(b₊, 1/b₊)`, so its limit is a fixed point `⪰ (b₊, 1/b₊)`, which can only be `(b₊, 1/b₊)`.
- If `h` is unbounded, then `b_{k+1} ≤ z b₀/h_k → 0`. ∎

**Theorem 5.3 (other starts)** [`collapse_all`, `basin_cone`].
- For `z < 2`, every orbit in `(0,∞)²` collapses. *Proof:* compare with the super-solution `(max(b₀, z), min(h₀, 1/max(b₀, z)))`, which lies above `(b₀, h₀)`.
- For `z ≥ 2`, the closed cone `{b ≥ b₊, h ≤ 1/b₊}` converges to the upper branch.

**Numerical basins** (241² grid, 20000 steps). There are no violations of the cone predictions. Additionally, all points strictly above `x₋` converge to `x₊` and all points strictly below `x₋` collapse (Perron–Frobenius argument, analytic only). The separatrix (the stable manifold of the saddle `x₋`) is an increasing curve `h = φ(b)`. On the line `b₀ = z` the critical `h₀` is far above `1/z`: `φ(z) ≈ 2.2` at `z = 2.05`, `7.1` at `z = 2.5`, `40` at `z = 4` (grid resolution). Any start `h₀ ≤ 1/z` is therefore deep inside the basin. **Initialization of the rate is not the issue for `z > 2`.**

**Proposition 5.4 (no exact zeros).** From `b₀ > 0`, `b_k > 0` for every `k` (`z > 0`). The exact support of every iterate is full. Statements about selection concern the limit or a tolerance support, never finite-`k` exact zeros. The log-coordinate implementation never produces a zero, so underflow cannot create one.

**Proposition 5.5 (ordered, nested tolerance supports).** Let the starts be `b₀ = z_j` with a common `h₀ ≤ 1/max_j z_j`, or with `h₀ = 1/z_j`. Then:
- `b_k(z)` is nondecreasing in `z` [`orbit_mono_z`; for the individual start `h₀ = 1/z_j`, compare with the common start];
- `b_k(z)` is nonincreasing in `k` [Thm 5.2].

Hence the tolerance support at iteration `k` is an upper set `{j : z_j > c_k(tol)}`, nested decreasing in `k`, with `c_k ↑ 2` (and `c_k ≤ 2` once `tol < 1`). **The trajectory performs a threshold sweep on `z` from `c₀` up to `2`, and never beyond `2`.**

## 6. Objective, parameter and statistical convergence

1. **The objective along EM.** EM increases `ℓ`; the minimum increment observed is `≥ 0`.
   - Upper branch: `ℓ` converges.
   - Collapsing coordinate: `ℓ → +∞`, with increments `→ ½ log 2` per coordinate per iteration (measured `0.3466` against `0.34657`).
   - The "objective" therefore has no finite supremum. Its convergence is never a certificate.
2. **Parameter convergence.** Collapsed coordinates converge to the boundary point `(0, ∞)`, which is not a critical point. Their tolerance supports stabilize at a time controlled by `T(z)`.
3. **Statistical stability.** This is a property of the selected set over time, not of `ℓ` (§8).

## 7. Shared rate: the trajectory sweeps the regularization path [formal + analytic]

**Formal results.**
- Same order, monotone orbits from a super-solution (`z_j ≤ b_j + h`, `h b̄ ≤ 1`) [`shared_monotone_orbit`].
- Finite limits satisfy `H B̄ = 1` and `B_j ∈ {0, z_j − H}` [`shared_limit`].
- If `G(H) := H·p⁻¹Σ_j (z_j − H)₊ < 1` for every `H > 0`, then `h → ∞` and every `b_j → 0` [`shared_collapse`].
- **Energy criterion.** `p⁻¹ Σ_j z_j² < 4` implies collapse [`shared_collapse_of_meanSq`], since `H(z − H)₊ ≤ z²/4`.

**Analytic results.**
- **Comparison.** When `G(H) = 1` has roots, the limit is the soft threshold `B_j = (z_j − H*)₊` at the smallest root `H* ≥ h₀`. Compare each coordinate with the one-dimensional map `b ↦ zb/(b + H*)`, whose fixed point `z − H*` is attracting when `z > H*` and whose fixed point `0` is attracting when `z < H*`.
- **Monotone selection.** Along the orbit, `b_j^{(k)}` is increasing in `z_j` (common `h`). The tolerance support is `{z_j > c_k}` with `c_k ↑ H*`, or `c_k ↑ ∞` under collapse.

**Theorem 7.1 (mechanism of abandonment for the shared rate).** The PCs trajectory traverses the soft-thresholding path from its initial level up to `H*`, and to `+∞` when no root exists. Let `H(c) = FP(c) + FN(c)` be the Hamming distance of the threshold-`c` rule, evaluated on the data. Then:
- the minimal Hamming distance along the trajectory is `min_{c ∈ [c₀, H*)} H(c)`, up to the discreteness of `(c_k)`;
- if the Hamming-optimal threshold lies below `H*`, the trajectory reaches it and abandons it;
- under collapse every threshold is visited and the final support is empty, so a near-oracle intermediate estimate is always abandoned.

The energy criterion makes collapse generic in sparse problems:

```
E p⁻¹Σ z_j² = 1 + p⁻¹ Σ_{j∈S} nβ_j²/σ²,
```

which stays below `4` unless the total signal energy exceeds `≈ 3pσ²/n`.

## 8. Hamming dynamics for individual rates (σ known)

By Prop. 5.5 the trajectory is a sweep `c_k ↑ 2`, and the support at `k` is `{z_j > c_k}`.

**Corollary 8.1 (oracle window).** There is an iteration `k` with tolerance support exactly `S*` iff `max_{j∉S*} z_j ≤ c_k < min_{j∈S*} z_j` for some `k`. The window then has two ends:
- **Entry:** the last null with `z_j < c` falls below `tol`.
- **Exit:** the first signal with `z_j < 2` falls below `tol`. Its timing is `≈ 6π/√(2 − z_j)` (§4).

The window is
- **transient** (entered and abandoned) iff `max_null z < min_signal z < 2`;
- **permanent** iff `max_null z < 2 < min_signal z`.

When `max_null z > 2`, exact recovery is never attained in the limit. That has probability `1 − (1 − 0.0455)^{p−s}`.

## 9. Statistical consequences of the intrinsic threshold (P1)

Orthogonal design, σ known, starts as in Thm 5.2.

**Proposition 9.1 (limit selector).** The limit support is `{j : |Z_j| > 2σ/√n}`. The event `|Z_j| = 2σ/√n` has probability zero; at it, the coordinate converges sublinearly to `b = 1`. *Proof:* Thm 5.2, coordinatewise.

**Proposition 9.2 (null inclusion; no selection consistency).**
- For `β_j = 0`: `P(j selected) = P(|N(0,1)| > 2) = 0.0455`, for every `n` and `p`.
- With independent noise, `P(Ŝ ⊇ S* and Ŝ ∖ S* = ∅) ≤ (0.9545)^{p−s}`.
- `E|Ŝ ∖ S*| = 0.0455(p − s) → ∞` as `p → ∞`.

Selection consistency fails for every `p > s`, fixed or growing. This refutes item 1 of the free-λ_j oracle conjecture (O-TM-lambda-i) for the unrestricted EM with least-squares start.

**Proposition 9.3 (active block).** For fixed `β_j ≠ 0`, `z_j → ∞` and `β̂_j = sign(Z_j)(σ/√n) b₊(z_j)`. The shrinkage bias is

```
|Z_j| − |β̂_j| = (σ/√n)(z_j − b₊(z_j)) = σ²/(n|Z_j|) + O(n^{-2}),
```

so `√n(β̂_j − β_j) → N(0, σ²)`: oracle normality of the active block holds. The same is true whenever `√n|β_j|/σ → ∞`. Under local alternatives `√n β_j/σ = μ`, the inclusion probability is `P(|N(μ, 1)| > 2) < 1`.

**Why `2`, and why no `√(2 log p)`.**
- **The threshold is scale-free.** The joint MAP over `(β_j, λ_j)` is the log penalty (§2). Its interior critical points exist iff `z ≥ 2`, a scale-free condition in which neither `n` nor `p` appears.
- **One observation per rate.** Each `λ_j` is learned from a single observation `Z_j`. No hyperparameter pools information across coordinates, so the selection level cannot adapt to multiplicity.
- **The capacity limit.** The individual-rate hierarchy implements a fixed-level test at `α = 4.55%`. This is a structural limitation of the model, not of the algorithm: any convergent algorithm for the same objective has the same interior critical points.

**Proposition 9.4 (estimated dispersion lowers the threshold; analytic and numerical).** Two hypotheses:
- **Regime.** `p/n → γ ∈ (0, 1)`, sparse signals, and the iteration converges.
- **Limit equation.** At the limit, `σ̂ = rσ`, where `r` solves

  ```
  (1+γ) r² = (1−γ) + γ E[x² 1{x < 2r}] + γ r² E[(1 + b₊(x/r)⁻²) 1{x > 2r}],   x ~ |N(0,1)|.
  ```

  It comes from the exact σ-step at a fixed point:
  - collapsed coordinates contribute `nZ_j²`;
  - active coordinates contribute `σ̂²(1 + 1/b₊²)`.

The solutions, with the resulting effective threshold in true units `2r` and null inclusion `P(|N| > 2r)`:

| `γ` | `r` | null inclusion |
|---|---|---|
| 0.01 | 0.994 | 4.7% |
| 0.1 | 0.942 | 6.0% |
| 0.2 | 0.886 | 7.6% |
| 0.5 | 0.717 | 15.2% |
| 0.9 | 0.351 | 48% |

Near `p = n` the solution degenerates: `r(0.95) = 0.246`, `r(0.98) = 0.151`, `r(0.99) = 0.105`. At `γ = 1` (where `RSS₀ = 0`) the equation has no positive solution, and `σ̂ → 0`: the dispersion itself collapses.

The `(n + p)` degrees-of-freedom count of the joint MAP biases `σ̂` downward. This is a third mechanism (M3), and it works in the direction of more false positives.

## 10. Experiments (P1)

Script `sim_em_dynamics_vector.py`, seed 20261214. Summary: `summarize_em_dynamics.py`; figures in `experiments/figures/`.

**Setup.**
- `K = 20000` EM iterations with no stopping rule. Checkpoints: every iteration up to 300, then 400 log-spaced.
- Supports are tolerance supports `|β_j| > 10⁻³σ/√n`. Since every iterate is computed in log coordinates, no exact zeros occur (Prop. 5.4).
- All estimators run on paired data sets.
- Regression configurations R1–R4 use an exact orthogonal design with `n = 2000`, 50 replications each. Signals are either `μ = √nβ/σ` fixed or `μ ~ U[1.5, 4.5]` (mixed).
- Sequence-model configurations S1–S2 use `n = 400`, `p = 2000`, `s = 25`, 20 replications each, σ known. S1 has `μ = 3√(2 log p) = 11.7`.

**Initializations.**
- Individual rates: `λ_j⁰ = σ₀/|Z_j|` (ind) or `σ₀/max|Z|` (common).
- Shared rate: `λ⁰ = pσ₀/‖Z‖₁` (fp) or `σ₀/max|Z|` (max).
- GE: null start or least-squares start, with `a = c = 1` (benchmark values).

**Results.** Means over replications; "aband." is the fraction of runs whose final Hamming distance exceeds the minimum along the trajectory.

| config | estimator | exact ever | aband. | H min | H final | FP / FN final | σ̂ final | median k* |
|---|---|---|---|---|---|---|---|---|
| R1 (p=200, μ=3) | PCi, σ known | 0 | 0.06 | 9.9 | 9.9 | 8.3 / 1.7 | 1 | 84 |
| | PCi, σ estimated | 0 | 0.10 | 12.1 | 12.2 | 10.8 / 1.4 | 0.943 | 107 |
| | PCs, σ known | 0 | **1.00** | 4.6 | 10.0 | 0 / 10 | 1 | 14 |
| | GE, LS start | 0.02 | 0.38 | 4.4 | 4.8 | 1.5 / 3.3 | – | 10 |
| R3 (p=1000, μ=4) | PCi, σ known | 0 | 0.02 | 45.0 | 45.1 | 44.6 / 0.4 | 1 | 248 |
| | PCi, σ estimated | 0 | 0 | 151.3 | 151.3 | 151.2 / 0.2 | **0.716** | 471 |
| | PCs, σ known | 0 | **1.00** | 5.7 | 20.0 | 0 / 20 | 1 | 14 |
| | GE, LS start | 0 | 0.20 | 7.0 | 7.2 | 5.1 / 2.1 | – | 17 |
| R4 (p=1000, mixed) | PCi, σ known | 0 | 0.04 | 48.1 | 48.2 | 44.0 / 4.2 | 1 | 252 |
| | PCi, σ estimated | 0 | 0 | 149.1 | 149.1 | 146.8 / 2.2 | 0.718 | 426 |
| | PCs, σ known | 0 | **1.00** | 11.9 | 20.0 | 0 / 20 | 1 | 14 |
| S1 (p=2000, strong) | PCi, σ known | 0 | 0 | 93.2 | 93.2 | 93.2 / 0 | 1 | 354 |
| | PCs, σ known | **1.00** | **1.00** | **0** | 25.0 | 0 / 25 | 1 | 20 |
| | GE, LS start | 0 | 0 | 10.3 | 10.3 | 10.3 / 0 | – | 23 |
| S2 (p=2000, mixed) | PCi, σ known | 0 | 0 | 93.9 | 93.9 | 89.0 / 4.9 | 1 | 345 |
| | PCs, σ known | 0 | **1.00** | 15.7 | 25.0 | 0 / 25 | 1 | 13 |

R2 behaves like R1. GE with the null start kills every coordinate in all configurations: these regimes lie outside its theorem's window `√(n log p) ≪ p ≪ n`.

**NPMLE + MAP (diagnostic, final state only).**
- S1: LMAP has 710 FP and is exact in 55% of data sets; cPIP has 0.8 FP, 0 FN and is exact in 50%.
- S2: LMAP has 679 FP; cPIP has 2.8 FP and 13.3 FN.

**Checks of the theory.**
1. For PCi with σ known, the final support equals the predicted limit `{z_j > 2}` in **100%** of replications, in all six configurations (E9).
2. For PCi, the window criterion of Cor. 8.1 agrees with "exact ever" in 100% of replications. With `p ≥ 200` the event `max_null z < 2` almost never happens, so no oracle window exists for individual rates.
3. For PCs, `E p⁻¹Σz_j² ∈ [1.12, 2.71] < 4` in every configuration, so collapse is guaranteed by `shared_collapse_of_meanSq`. Collapse is observed in 100% of runs. In S1 the trajectory **passes through exact support recovery in every replication** (`k* ≈ 20`, median) and then abandons it, ending with the empty support. This is Theorem 7.1 in pure form.
4. With σ estimated, `σ̂/σ = 0.943` at `p/n = 0.1` (predicted `0.942`) and `0.716` at `p/n = 0.5` (predicted `0.717`). The resulting false positives are 10.8 and 151, against 8.3 and 44.6 with σ known (M3).
5. **Unfavorable result for the objective-based stopping hypothesis.** In no run did the total-objective rule fire (see the correction in §4).
6. The last support change for PCi occurs at a median of 105–362 iterations, consistent with the `√p` scaling of the fold delay (§4).

## 11. GLM (P2): deferred

Not started, by design (directive §10). Four distinctions are recorded for the next step:
- **Exact M-step:** a penalized GLM fit to convergence with fixed weights.
- **ECM:** conditional maximizations in `β`, then `λ`.
- **Generalized EM:** any `β`-step that increases `Q`.
- **One IRLS step:** what `em_lasso_glm.R` does; no ascent guarantee.

With a coefficient-dependent Fisher information, the scalar reduction (2.1) holds only locally: `z` is replaced by a working statistic that changes with the iterate. The Gaussian theorems do not transfer without proof.

## 12. Answer to the question

**Under which conditions does the joint EM separate signal from noise?** It never separates them consistently.
- **Individual rates** (σ known): the EM converges to the fixed-level selector `|Z_j| > 2σ/√n`. The threshold `2` is the fold bifurcation of the per-coordinate EM map (Thm 5.2, §3) and equals the existence threshold of interior critical points of the profile log penalty. It cannot depend on `p`, because each rate sees one observation.
- **Shared rate:** the EM converges to soft-thresholding at the smallest root of `G(H) = 1`, or collapses when no root exists. Collapse is guaranteed when `p⁻¹Σ z_j² < 4`.

**When does it reach its best estimate?**
- Individual rates: at the moment the sweep `c_k ↑ 2` crosses the gap between nulls and signals (Cor. 8.1).
- Shared rate: when the path level `h_k` crosses the Hamming-optimal threshold (Thm 7.1).

**What makes it stable, or makes it abandon the estimate?** Three mechanisms:
- **M1, fold delay** (individual rates). Coordinates with `z_j` slightly below `2` sit near `(1, 1)` for `≈ 6π/√(2 − z_j)` iterations, then collapse. A correct-looking support is abandoned when a weak signal (`z_j < 2`) collapses late. Parameter changes and per-coordinate objective increments are tiny during the plateau, so rules based on them fire falsely. The total objective keeps growing while other coordinates collapse (§10).
- **M2, path sweep** (shared rate). The single rate increases monotonically. The trajectory traverses the soft-thresholding path, and abandons any good intermediate threshold whenever the limiting level is higher, in particular under collapse.
- **M3, dispersion bias.** The `(n + p)` normalization lowers `σ̂` and hence the effective threshold, adding false positives when `p/n` is not small.

**Stability.** The estimate is stable exactly when it is the limit itself:
- individual rates, when `max_null z < 2 < min_signal z`;
- shared rate, when the optimal threshold equals `H*`.

The smallest obstacle to a consistent learned selector is §9: **no rate in this hierarchy aggregates information across coordinates**.
