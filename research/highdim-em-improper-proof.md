# Hierarchical EM-LASSO when p ≫ n, the improper a = 0 prior, and posterior propriety

Issues: glm-oracle #14 (high-dimensional EM), #15 (posterior propriety). LeanWiki: #15 (PR #16), #17 (PR #18).

Status labels follow `research/THEOREMS.md`:
- **[F]** formally verified in LeanWiki;
- **[A]** analytic proof given here;
- **[H]** heuristic;
- **[N]** numerical.

A result is upgraded from [A] to [F] only after the LeanWiki PR is merged, at its immutable SHA.

## 0. Model and EM

The model is `y = Xβ* + ε`, with `ε ~ N(0, I_n)`, `S = supp β*`, `s = |S|` and `b₀ = min_{k∈S} |β*_k|`. The hierarchy is:

- `β_j | λ_j ~ Laplace(λ_j)`;
- `λ_j | H ~ Gamma(a, rate 1/H)`, with `a ≥ 0`; the case `a = 0` means `π(dλ|H) = λ⁻¹e^{−λ/H}dλ`;
- `H ~ Exp(c)`.

One exact EM step from `(β, H)`:

1. `w_j = (a+1)/(1/H + |β_j|)`.
2. `β⁺ ∈ argmin ½‖y − Xβ‖² + Σ_j w_j|β_j|`.
3. `H⁺ = (√(a²p² + 4cΣ_j w_j) − ap)/(2c)`.

For `a = 0` the update is `w_j = 1/(1/H + |β_j|)` and `H⁺ = √(Σ_j w_j / c)`.

**Monotonicity [F].** The joint objective `J = ℓ + p log H − cH − (a+1)Σ log(1 + H|β_j|)` is nondecreasing along exact steps for every `a ≥ 0` (`jointObjGen_le_designEMStep_nonneg`). The case `a = 0` is included.

**Design quantities.**

- `κ = φn` is the restricted eigenvalue on `S`.
- `N = n` bounds the column norms.
- `actC = √s/κ` and `crossC = √(Ns/κ)`.
- `T = √(4n log p)` is the noise level. On the event `max_j |X_jᵀε| ≤ T`, of probability `≥ 1 − 2/p`, all results below are deterministic.

## 1. The null start is absorbing when p ≫ n [F]

**Proposition 1.** If `‖Xᵀy‖∞ < (a+1)p/c`, every exact EM step from `(0, p/c)` returns `(0, p/c)`.

*Proof.* At `β = 0` and `H = p/c`, every weight equals `(a+1)p/c`. When `|X_jᵀy| < w_j` for all `j`, `β = 0` satisfies the KKT conditions with strict dual feasibility, so it is the unique minimizer. The H-step at `Σw = (a+1)p²/c` returns `p/c`. ∎ (`designEMStep_nullStart_absorbing`)

**Corollary 1.** Assume `‖X_j‖² ≤ n` and `‖β*‖₁ ≤ B`. Then `‖Xᵀy‖∞ ≤ n‖β*‖₁ + T`. Hence, if `n/p → 0` (so that `T/p → 0`), the null start is absorbing with probability → 1, whatever the signal (`tendsto_prob_nullAbsorbed`).

*Consequence.* The initialization `(0, p/c)` used in the design theorem (`joint-em-nonorthogonal-proof.md`) requires `p ≪ n`. It is **not** a valid automatic initialization when `p ≫ n`.

This is a negative result about an initialization, not about the estimator. The global null `β* = 0` is the only case in which absorption is correct.

## 2. Generalized region and entry from (0, L) [F]

Define the region `R(b, L) = {supp β ⊆ S, |β_k| ≥ b on S, L ≤ H ≤ p/c}`.

**Proposition 2 (invariance).** Assume:

- `cL ≤ p − (a+1)s`;
- `actC(T + (a+1)/b) ≤ b₀ − b`;
- `T + crossC·T + crossC(a+1)/b < (a+1)L`.

Then one exact step maps `R(b, L)` into itself, and `|β⁺_k − β^{or}_k| ≤ actC(a+1)/b` (`genEMStep_region`). No irrepresentable condition is needed.

*Proof sketch.*

1. *Off-support weights.* The weights off `S` are `(a+1)H ≥ (a+1)L`, which dominates the noise and the correction cross term. This gives strict dual feasibility, and the primal–dual witness of the design page then applies.
2. *Upper bound on H.* `Σw ≤ (a+1)(s/b + (p−s)H)`. A direct computation shows `hStep ≤ p/c` when `cL ≤ p − (a+1)s`. The original region is the case `L = p/(2c)`.
3. *Lower bound on H.* `Σw ≥ (a+1)(p−s)L`, which forces `H⁺ ≥ L` under the same condition (`lower_le_hStep`). ∎

**Proposition 3 (entry).** Assume strict sign-irrepresentability with margin `γ`, together with:

- `T + crossC·T < γ(a+1)L`;
- `actC(T + (a+1)L) ≤ b₀ − b`.

Then one step from `(0, L)` enters `R(b, L)` (`genEMStep_entry`). The first step is a LASSO with uniform penalty `(a+1)L`, so `L` plays the role of the LASSO level.

**Theorem 1 (high-dimensional oracle property from (0, L)).** Take `κ = φn`, `s` bounded and `b = b₀/2`. Assume the rates:

- `√(n log p) ≪ L ≪ min(n b₀, p)`;
- `log p/(n b₀²) → 0`, `n b₀² → ∞` and `L b₀ → ∞`.

Then, with probability → 1, every exact trajectory has support `S` at every `m ≥ 1`, and for `m ≥ 2`

`‖β^m − β^{or}‖∞ ≤ 2√s (a+1)/(φ n b₀)`.

(`tendsto_prob_lowStartOracleEvent`) [F]. **No relation between `p` and `n` is assumed:** `p/n → ∞` is allowed, and `b₀` may vanish. In both cases the EM must be started at a scale `L` that is admissible in this window.

## 3. Vanishing beta-min (§5 of the directive) [F]

Theorem 1 already gives the requested bound:

`‖β_{EM,S} − β^{or}_S‖∞ ≤ 2√s(a+1)/(φ n b₀) = O_p(1/(n b₀))`,

uniformly in the iteration index `m ≥ 2`, under `b₀ ≫ √(log p / n)`. Since `√n‖β^{or}_S − β*_S‖` is tight, the EM estimator inherits the oracle law whenever `√n/(n b₀) = 1/(√n b₀) → 0`. This is weaker than `b₀ ≫ √(log p/n)`, so the condition is automatically satisfied.

The deterministic bound and the probability statement are formal. The transfer of the limit law is formal in `tendsto_law_designEM_of_oracle`, which takes the classical oracle law `hlaw` as a hypothesis (§9 of the directive).

## 4. Intrinsic initialization [F / A]

The scale `L` in Theorem 1 is an externally chosen tuning constant. The intrinsic start replaces it with a data-driven scale built from the score at zero:

`H₀ = min(√(T₀ ‖Xᵀy‖∞)/(a+1), p/(2c))`, with `T₀ = T = √(4n log p)`.

Here `T₀` is the noise threshold. It is fixed by the noise level and the dimension and is not a tuning constant. No external regularization parameter is hidden in `H₀`.

On the noise event, `κb₀ − T ≤ ‖Xᵀy‖∞ ≤ n‖β*‖₁ + T` (`scoreMax_ge`, `scoreMax_le`). Hence `(a+1)H₀` is the geometric mean of the noise level and the signal level of the score. It lies in the window of Theorem 1 when:

- **lower end:** `√(T·κb₀) ≫ T`, i.e. `b₀ ≫ √(log p/n)`;
- **upper end:** `actC·√(T(n‖β*‖₁ + T)) ≪ b₀`, i.e. `b₀ ≫ (log p/n)^{1/4} √‖β*‖₁`;
- `√(T n‖β*‖₁) ≪ p`.

**Theorem 2 (intrinsic start, fixed beta-min) [F].** Assume `b₀` fixed, `‖β*‖₁` bounded, `S ≠ ∅` of bounded size, `log p/n → 0` and `n log p/p² → 0`. Then the oracle event of Theorem 1 started from `(0, H₀)` has probability → 1 (`tendsto_prob_intrinsicOracleEvent`). `p/n → ∞` is allowed.

**Extension to vanishing beta-min [A].** With `κ = φn` and `b = b₀/2`, the conditions above give the same conclusion whenever `b₀ ≫ (log p/n)^{1/4}√‖β*‖₁`. This costs a fourth root compared with Theorem 1. The cost comes from the upper end: the geometric mean overshoots `L` when the score is dominated by large coefficients. Formalizing the vanishing case is a mechanical extension of `tendsto_prob_intrinsicOracleEvent`; it is not done yet.

**Global null [F].** If `0 < ‖Xᵀy‖∞ < T₀` and the cap is inactive, the first β-step is exactly `0` (`intrinsic_first_step_zero`). The intrinsic start therefore detects the global null at the noise level.

**Irrepresentability.** Entry still requires strict sign-irrepresentability. The first step is a LASSO, and LASSO sign consistency needs this condition (Zhao–Yu 2006; Wainwright 2009). Removing it would need a different first step (e.g. a screening step plus restricted least squares); this is open (FRONTIER).

## 5. Posterior propriety of the improper a = 0 hierarchy [F]

The λ-marginal of `β_j` given `H` is (`integral_laplace_improper`):

`∫_0^∞ (λ/2)e^{−λ|t|} λ⁻¹e^{−λ/H} dλ = H/(2(1 + H|t|))`.

This marginal is not integrable in `t`, so each coefficient has an improper marginal prior.

**Theorem 3.** Assume `H ~ Exp(c)` and unit-variance Gaussian noise. For any `n`, `p` and `X`, the posterior of `(β, H)` is proper iff every column of `X` is nonzero (`evidence_lt_top_iff`, `evidence_pos`).

*Proof.*

1. *Separation.* Use `H/(1+H|t|) ≤ (1+H)/(1+|t|)`. The evidence is at most `∫_0^∞ (1+H)^p c e^{−cH} dH · ∫ e^{−‖y−Xβ‖²/2} ∏_j(1+|β_j|)⁻¹ dβ`. The first factor is finite.
2. *AM-GM.* For `u ∈ (0,1]^p`, `∏u_j ≤ Σ_j ∏_{k≠j} u_k^q`, with `q = p/(p−1)`.
3. *Integrating each term.* In term `j`, integrate `β_j` first. By Cauchy–Schwarz, `‖r − X_j t‖² ≥ ‖X_j‖²(t − t₀)²`, so this line integral is at most `√(2π)/‖X_j‖` uniformly in the other coordinates. The remaining factor `∏_{k≠j} ∫(1+|t|)^{−q} dt` is finite because `q > 1`.
4. *Necessity.* If `X_j = 0`, the integrand is constant in `β_j`, and `∫ H/(2(1+H|t|)) dt = ∞`. ∎

*Remarks.*

1. Rank is irrelevant. Directions in `ker X` are controlled by the product of the coordinate marginals, which decay like `1/|t|` each. The AM-GM step distributes one spare power of decay across the other coordinates.
2. **The hyperprior cannot be dropped [F].** `m(y | H)` is nondecreasing in `H` and `m(y | 1) > 0`. Hence any hyperprior with infinite mass on `(1, ∞)`, including `dH` and `dH/H`, gives infinite evidence for every `X` and `y` (`lintegral_margLik_mul_eq_top`).
3. **Sharp tail [A].** For `p ≥ 2`, the exact integral `∫(H/(1+H|t|))^q dt = 2H^{q−1}/(q−1)` gives `m(y | H) ≤ C·H`. Restricting to the box `[−1,1]^p` gives `m(y | H) ≥ C'(log(1+H))^p`.
   - So a hyperprior `π_H` with `∫ H π_H(dH) < ∞` suffices.
   - `∫ (log(1+H))^p π_H(dH) < ∞` is necessary.
   - The exponential prior `Exp(c)` is one admissible choice. Whether `c` can be learned is addressed by the non-identifiability result in `joint-em-nonorthogonal-proof.md` (TV ≤ 1/4).
4. **The a = 0 EM is the EM of this proper posterior's MAP problem.** The joint objective `J` with `a = 0` is the log of the λ-marginalized posterior kernel. Its E-step uses `E[λ_j | β_j, H] = 1/(1/H + |β_j|)`, and Theorem 3 guarantees that this is a mode of a proper posterior.

## 6. Scope

- **Gaussian linear model with unit dispersion.** For GLMs, the monotonicity of §0 holds (`jointObjGen_le_of_surrogate`), but the PDW and propriety arguments are open.
- **Entry under irrepresentability.** Invariance does not need it; entry does.
- **Vanishing beta-min with the intrinsic start.** Analytic only (§4).
