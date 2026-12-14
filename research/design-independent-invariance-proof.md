# Design-independent rate priors and affine-invariant selection (issue #32, RQ10b)

Status: analytic proofs below. Lean formalization in LeanWiki issue #35, branch
`research/35-scale-invariant-selection`: 6 modules, 46 audited declarations, standard axioms only.
It has been verified locally only; CI and merge are pending, see `THEOREMS.md` rows DI1–DI16.
Numerical results are in §12.

## 0. Question and what changed with respect to RQ10

**RQ10 (issue #30).** Rates `λ_j = s_j(X) H U_j`, with design-dependent scales `s_j`.
- AF1–AF16 prove exact whole-trajectory equivariance and oracle transfer for that model.
- They remain valid and serve as the **benchmark**. They do not answer RQ10b.

**RQ10b (this note).** The hierarchy is

```
H ~ Π,   λ_j | H ~iid G_H,   β_j | λ_j ~ Laplace(λ_j),   Y | X, β ~ GLM,
```

and neither `G_H` nor `Π` may depend on `X`. Data-dependent estimates of `H` are allowed; column scales inside the prior are not.

**Question.** Does some family of this kind, learned by EM, give at once:
- invariance of the selected support under `X → XD + 1bᵀ`;
- consistency of selection;
- oracle efficiency;
- existence of the estimator?

**Notation.**
- `m_H(t) = ∫ λ e^{-λt} G_H(dλ)`: twice the marginal density of `|β_j|`.
- `w_H(t) = -m_H'(t)/m_H(t) = E[λ | |β| = t]`: the EM weight.
- `ρ_H(t) = log(m_H(0)/m_H(t))`: the normalized marginal penalty, defined when `m_H(0) < ∞`.
- The intercept is unpenalized and absorbs the shifts `b` exactly (AF1). Only the scales `d_j` matter, and only their absolute values (`|β_j|` is sign-blind).

**Two notions** (Carter–Rossell–Smith 2024, Def. 5; see `REFERENCES.md`):
- *equivariance* of the estimator: `β̂(XD) = D⁻¹β̂(X)`;
- *selection invariance*: `supp β̂(XD) = supp β̂(X)`.

Equivariance implies selection invariance. The converse fails.

## 1. Equivariant weights force an improper power law (DI1–DI4)

**DI1 (functional equation).**
- Claim: if `w(t/d) = d·w(t)` for all `t, d > 0`, then `w(t) = κ/t` with `κ = w(1)`. No regularity is needed.
- Proof: take `t = 1` and `d = 1/t`.
- The converse is immediate.

**DI2 (inverse ODE).**
- Claim: for a finite law charging `(0, ∞)`, if `w(t) = κ/t` on `(0, ∞)` then `m(t) = m(1) t^{-κ}`.
- Proof:
  - `m' = -m₂ = -w m`, so `(m t^κ)' = -wm t^κ + κ m t^{κ-1} = 0`.
  - Then `m t^κ` is constant on `(0, ∞)`, by the mean value theorem.

**DI3 (no proper law is equivariant).**
- Claim: no finite law of rates charging `(0, ∞)` has equivariant EM weights.
- Proof: `∫₀^∞ m(t) dt = μ((0, ∞)) < ∞`, but `t^{-κ}` is integrable on `(0, ∞)` for no `κ`.
- This holds for every `H`: with `H` fixed, a proper `G_H` never gives equivariant E-steps.

**DI4 (the improper solution).**
- Claim: `G(dλ) = λ^{κ-2} dλ`, with `κ > 0`, gives `m(t) = Γ(κ) t^{-κ}`, `m₂(t) = Γ(κ+1) t^{-κ-1}` and `w = κ/t` exactly.
- It has infinite mass for every `κ`.
- **Uniqueness.** By the Laplace uniqueness theorem applied to `λ e^{-λ t₀} G(dλ)`, every σ-finite solution is a multiple of this one.
  - This is an analytic argument. The Lean uniqueness theorem `InverseWeight.restrict_Ioi_eq_smul_of_emWeight_eq` covers only finite laws.
- `κ = 1` is the multiplicative Haar measure `dλ/λ`, with marginal `1/|β|`.
  - It is the Laplace-rate form of the marginal of Figueiredo's Jeffreys hierarchy (2001, 2003).
  - It is also the penalty obtained by profiling a free individual rate (`NormalExpEMDynamics.profile_rate`).
- **Invariance of one measure versus equivariance of a family** (DI5 below):
  - `λ^{κ-2}dλ` is invariant under every dilation only for `κ = 1`;
  - for other `κ` it is relatively invariant (multiplied by `c^{1-κ}`);
  - its weights are equivariant for every `κ`.

**DI5.** No finite measure charging `(0, ∞)` is invariant under all dilations.
- Proof: `ν(Ioi c) = ν(Ioi 1)` for every `c > 0`.
  - Letting `c ↓ 0` gives `ν(Ioi 0) = ν(Ioi 1)`.
  - Letting `c ↑ ∞` gives `ν(Ioi 1) = 0`.

## 2. The power law: propriety versus existence of the MAP (DI6–DI7)

**DI6 (no MAP).**
- Claim: let `ℓ` be continuous at `0` and let the marginal density satisfy `m(t) → ∞` as `t → 0+`. Then `ℓ(β) + Σ_j log m(|β_j|)` is unbounded above on `{β_j ≠ 0 ∀ j}`.
- Proof: take `β = ε 1` with `ε → 0+`.
- Scope:
  - this holds for every `κ > 0`, any design, any link and any dimension;
  - it also holds for every proper rate law with infinite mean, since then `m(0+) = ∫ λ dG = ∞` by monotone convergence.

**DI7 (propriety, one dimension).**
- Gaussian likelihood `exp(-a(β - z)²)`, `a > 0`, `κ ≥ 0`: `∫₀^∞ β^{-κ} e^{-a(β-z)²} dβ < ∞` iff `κ < 1`.
- Flat likelihood (zero column): improper for every `κ`.
- Hence, for `0 < κ < 1`, the posterior is proper but no MAP exists. A numerical EM that converges is not evidence of a MAP.
- Multivariate propriety under a full-rank design is the same local condition in each coordinate.
  - This is an analytic remark, not formalized.

## 3. Invariance of the selection threshold (DI8–DI11)

**Setting.** Scalar penalized least squares `n/2 (b - z)² + ρ(|b|)`, with `ρ(0) = 0` (orthogonal design, one coordinate).
- Multiplying the predictor by `d > 0` turns the penalty, in original units, into `ρ(t/d)`.
- The coefficient is *excluded* when `0` is a global minimizer.
- Existence of minimizers and tie-breaking are not needed.

**DI8 (criterion).**
- `0` is a global minimizer iff `|z| ≤ t/2 + ρ(t)/(n t)` for every `t > 0`.
- So the exclusion set is `|z| ≤ T_ρ := inf_t (t/2 + ρ(t)/(nt))`, and `T(d) := T_{ρ(·/d)}`.
- `L0` (`ρ = c 1{t≠0}`) is unchanged by rescaling, with `T = √(2c/n)`.

**DI9 (limit of the threshold).**
- If `ρ(0+) = c₀` (so `ρ ≥ c₀` on `(0, ∞)` when `ρ` is nondecreasing), then:
  - `T(d) ≥ √(2c₀/n)` for every `d`;
  - every `|z| > √(2c₀/n)` is selected for `d` large;
  - hence `T(d) → √(2c₀/n)` as `d → ∞`.
- **The limit threshold is fixed by the size of the jump at `0`.**
- A penalty continuous at `0` (`c₀ = 0`) selects every `z ≠ 0` for `d` large.

**DI10 (characterization).**
- Hypotheses: `ρ ≥ 0`, nondecreasing on `(0, ∞)`.
- Claim: the exclusion set is the same for every `d > 0` **and** contains some `z ≠ 0` iff `ρ` is a positive constant on `(0, ∞)`, i.e. `ρ = c 1{t≠0}`, `c > 0`.
- Proof (⇒):
  1. Nontriviality and DI9 give `c₀ > 0`; put `s = √(2c₀/n)`.
  2. Suppose `ρ(s₀) > c₀` for some `s₀ > 0`. Take `d = (s/2)/s₀`.
  3. For `t ≥ s/2`: `ρ(t/d) ≥ ρ(s₀)`, so the threshold function is at least `√(2ρ(s₀)/n) > s`.
  4. For `t < s/2`: `t/2 + c₀/(nt) ≥ 5s/4`.
  5. So some `|z| > s` is excluded at this `d` but selected for large `d`. This contradicts invariance.
- Without nontriviality the statement is false: `ρ = c 1{t ≥ s₀}` gives `T ≡ 0`.
- **Relation to Carter–Rossell–Smith.**
  - Their Prop. 1 characterizes *equivariance* (L0 or log) for regular penalties in the precision-matrix problem.
  - For *selection* invariance they give numerical counterexamples and a conjecture ("lack of selection scale invariance holds more widely"), not a theorem.
  - DI10 proves the selection-invariance characterization for scalar separable nondecreasing penalties in penalized least squares.
  - The log penalty drops out: it is not nonnegative and has no global minimizer.
  - We found no such statement in the sources reviewed (§11). Extension to non-orthogonal designs and to non-monotone penalties is open.

**DI11 (fixed Laplace mixtures are not invariant).**
- For a rate law with finite mean, `ρ = log(m(0)/m(t))` is continuous at `0`, by dominated convergence.
- By DI9, every `z ≠ 0` is selected for `d` large. So, with fixed hyperparameters, no finite-mean Laplace mixture gives an invariant, nontrivial exclusion set.
- With infinite mean, DI6 rules out a MAP.
- **Conclusion for fixed `H`:** within design-independent Laplace-rate mixtures, exact selection invariance of the global MAP is incompatible with the existence of a nontrivial MAP selector.

## 4. Can learning `H` produce the `L0` limit? (DI12–DI14)

**DI12 (proper L0 limits vanish at zero).**
- Hypotheses:
  - `G_k` have mass at most 1 and finite mean;
  - `ρ_k(t) → c` for every `t > 0`, with `c` finite.
- Claim: `m_k(0) → 0`.
- Proof:
  - `∫₀^A m_k(t)/m_k(0) dt ≤ 1/m_k(0)`;
  - by dominated convergence (the ratio is at most 1), the left side tends to `A e^{-c}`;
  - so `limsup m_k(0) ≤ e^c/A` for every `A`.

**DI13 (learning stays bounded).**
- The joint log posterior satisfies `J(β, H) = ℓ(β) + Σ_j log m_H(|β_j|)/2 + log π(H) ≤ sup ℓ + sup log π + p log m_H(0)`, because `m_H` is nonincreasing.
- Claim: if `m_H(0) → 0` as `H → ∞`, every trajectory with `J ≥ J₀ > -∞` has bounded `H`.
- This applies to any EM or GEM, which increase `J`, started at a finite value.
  - EM monotonicity for a general augmentation is the classical Dempster–Laird–Rubin argument. It is used here as a hypothesis; in Lean it is formalized for the Gamma family only (`jointObjGen_le_of_surrogate`).
- **Consequence.**
  - When proper penalties converge to `L0` as `H → ∞`, joint learning of `H` cannot approach the `L0` limit.
  - The normalizer `m_H(0)`, i.e. the prior density at zero, enters the objective with weight `p` and collapses.
  - Reaching `L0` requires a hyperprior that grows like `m_H(0)^{-p}`. That hyperprior depends on `p` and is externally calibrated.

**DI14 (two-point witness).**
- Family: `G_H = (1-q_H)δ_{1/H} + q_H δ_H`, with `q_H = ω/(ω + (1-ω)H²)` and `H ≥ 1`.
  - Size-biased law: `(1-ω)δ_{1/H} + ωδ_H`.
  - `m_H(t) = M_H((1-ω)e^{-t/H} + ωe^{-Ht})`, with `M_H = H/(ω+(1-ω)H²) → 0`.
  - `ρ_H(t) → -log(1-ω)` for `t > 0`: pointwise convergence to `L0`.
  - Γ-convergence of minimizers is `SingularPenalty.isMin_of_monotone_tendsto` (fixed `L`), an earlier result.
- **Rate augmentation is degenerate.**
  - `{1/H₀, H₀} ∩ {1/H, H} = ∅` for `H ≠ H₀`.
  - So `E_{H₀}[log G_H(λ)] = -∞` off `H₀`, and the EM never moves `H`.
- **Indicator augmentation.** Latent `ζ_j ∈ {0, 1}`, with rate `H` if `ζ_j = 1` and `1/H` otherwise. It gives:
  - E-step: `π_j = ωe^{-Ht_j}/(ωe^{-Ht_j} + (1-ω)e^{-t_j/H})`;
  - weights: `w_j = π_j H + (1-π_j)/H`;
  - H-objective: `Q(H) = p log M_H - Σ_j (π_j H + (1-π_j)/H) t_j + log π(H) + const`.
    - The identity uses `q_H H = ω M_H` and `(1-q_H)/H = (1-ω)M_H`.
- **Behaviour of `M_H`.**
  - `M_H` decreases on `(1-ω)H² ≥ ω`.
  - At `β = 0` the H-step chooses `H = max(1, √(ω/(1-ω)))`. The algorithm prefers the far end from `L0`.
  - The simulations (§12) confirm it: `H = 1` throughout in every replication. The sampler then behaves like a LASSO with unit rate in original units and selects almost everything.

## 5. Rescaling under a design-free prior (DI15–DI16)

**DI15 (rescaling = coordinate-specific hyperparameter).**
- For every scale family: `w_H(t/d)/d = w_{H/d}(t)`.
- Multiplying predictor `j` by `d_j` is equivalent to giving coordinate `j` its own hyperparameter `H/d_j`.
- A single shared `H` cannot absorb distinct `d_j`: with `p ≥ 2` and `d₁ ≠ d₂`, no value of `H` restores both coordinates.
- This is the design-free counterpart of AF5. There the scale `s_j(X)` inside the prior performs exactly this absorption.

**DI16 (large scales force selection).**
- Setting: the design-free joint Gamma–Exp EM on `X diag(d)`, started at `(0, H₀)` with `0 < H₀ ≤ p/c`. Column `j` is orthogonal to the others.
- Claim: if `d_j |x_jᵀ y| > (a+1)p/c`, then coefficient `j` is nonzero at **every** iterate `m ≥ 1`, whatever `β*_j`.
- Proof:
  1. `H ≤ p/c` is invariant, so `w_j ≤ (a+1)p/c`.
  2. A zero coordinate of the β-step must satisfy `|x'_jᵀ(y - X'γ)| ≤ w_j` (necessary KKT, by perturbation).
  3. By orthogonality, `x'_jᵀX'γ = 0`.
- For a null coordinate, `x_jᵀ y = x_jᵀ ε ≠ 0` almost surely.
- Hence, over any scale class unbounded above, **every realization** admits a rescaling that selects a null coordinate:
  - `P(∀ D ∈ 𝒟 : Ŝ(XD) = S*) = 0`;
  - the strong uniform property of §17 of the directive fails.
- The weaker `sup_{D∈𝒟_n} P(Ŝ(XD) ≠ S*) → 0` over unbounded classes also fails. The supremum is attained along `d_j → ∞`, and there the probability of selecting `j` tends to 1.

## 6. Synthesis: answer to RQ10b within the class studied

**Class.**
- Separable design-independent Laplace-rate mixtures `G_H`.
- Selection by the global MAP (fixed `H`) or by a monotone EM learning `H`.
- Coordinatewise rescalings of the predictors.

**Theorem (incompatibility; assembled from DI3, DI6, DI10–DI13, DI16).**
1. Exact equivariance of the E-step for fixed `H` holds only for the improper power law. That law has no MAP (DI3, DI4, DI6).
2. Exact, nontrivial selection invariance of the global MAP for fixed `H` holds only for the `L0` penalty (DI10).
   - No finite-mean Laplace mixture produces it (DI11).
   - Infinite-mean mixtures have no MAP (DI6).
3. Proper families converging to `L0` cannot be reached by joint learning of `H` (DI12, DI13).
4. Over scale classes unbounded above, the design-free Gamma EM violates both the strong and the uniform invariance (DI16).

Hence, in this class, **exact invariance, existence of the estimator and nontrivial selection are incompatible**. The four requirements of RQ10b cannot hold simultaneously in the exact sense.

**What remains open.**
- **(a) Asymptotic invariance over bounded scale classes** `𝒟 = [d_-, d_+]^p` (C16c).
  - By DI15 this is the SF oracle theorem with heterogeneous `H_j ∈ [H/d_+, H/d_-]`.
  - Expected requirement: a beta-min and a null-threshold window that absorb the factor `d_+/d_-`. Not proved.
- **(b) Exactly invariant algorithms that are not MAP estimators.**
  - Example: the `κ = 1` (Haar / Jeffreys) EM from an equivariant start is exactly equivariant.
  - In the orthogonal case its nonzero fixed points exist iff `|z_j| ≥ 2√(κ/n)σ` (`κ = 1`: the fixed-level `2σ/√n` test of E9), so it is not selection consistent.
  - §12 confirms `dS = 0` and about 2 false positives among 45 nulls (4.5%).
- **(c) Non-separable priors** with shared component weights, as in the spike-and-slab LASSO.
  - The `L0` cost `log(1/p*_θ(0))` depends only on `λ₀/λ₁` and `θ`, so it is scale invariant.
  - Rescaling by `c` maps `(λ₀, λ₁)` to `(λ₀/c, λ₁/c)` (Bai–Ročková–George review; derivation by the literature agent, to be checked).
  - Its validity condition `σ(λ₀ - λ₁) > 2√n` is not invariant. This is consistent with DI9.

## 7–10. Literature comparison

| Source | What it proves | Relation |
| --- | --- | --- |
| Carter–Rossell–Smith 2024 (arXiv 2104.10099v1), Def. 5, Prop. 1–3 | Equivariance ⇔ L0 or log penalty (regular penalties, precision matrices); no existence conditions; selection invariance only conjectured | DI1 is the regression analogue of their (B1). DI10 proves the selection version for scalar separable monotone penalties. DI6 shows that their log case has no global optimizer, a gap also noted by the digest |
| Figueiredo 2001, 2003 | Jeffreys hyperprior on a normal variance; EM `β̂ = U(σ²I + UHᵀHU)⁻¹UHᵀy`; "hyperparameter-free" for sparsity | Same marginal `1/|β|` as DI4 with `κ = 1`. Our DI6/DI7 settle the MAP question the papers leave open: no MAP, posterior improper near 0 in one dimension (`κ = 1 ≥ 1`) |
| Bayarri et al. 2012, Criteria 6–7, Result 3 | Measurement and group invariance through priors scaled by `(V_iᵀV_i)⁻¹` | Their invariance requires **explicit design dependence**, which is excluded in RQ10b. Bayes-factor selection; no transfer to EM claimed |
| Rudy–Sapsis 2021 (arXiv 2005.08741v1), eqs. (15), (25), (52) | ARD false-positive rate `1 - erf(√(α/2))`, constant in σ, ρ, n | Same failure as the Haar EM and E9: a scale-invariant fixed-level test |
| Bai–Ročková–George 2021; Moran–Ročková–George 2019, Prop. 4–5 | Global-mode threshold Δ, `L0`-type term `√(2nσ² log(1/p*(0)))` | §6(c) |
| Butucea et al. 2018, Thm 4.4 | Exact recovery needs threshold `σ(√(2 log(d-s)) + √(2 log s))` | Any fixed-level (invariant) test has `E#FP = 2(d-s)Φ(-c)`: invariance through a fixed level is incompatible with exact recovery |
| Pinelis 2016 (arXiv 1204.0249v1), Thm 1, Cor 4–5, Cor 11 | Extreme points of moment sets are measures with at most `k` atoms | Open-access replacement for Winkler 1988; reduces extremal rate laws under two constraints to at most three atoms. Not used in a proof yet |
| Kevei 2020; Meerschaert–Scheffler 2013 | Log-periodic and matrix Tauberian theorems | Neither gives a self-contained scalar Karamata or monotone density proof (both cite BGT or Feller). BGT stays pending; C14c is not advanced here |

## 11. Novelty statement

- **Not original as such:**
  - DI1–DI2 (Cauchy-type functional equation and ODE);
  - DI5 (no invariant probability on a non-compact group);
  - DI8 (exclusion criterion; cf. the Δ formula of Moran–Ročková–George, Prop. 4);
  - the two-point family (the SSL two-point rate law).
- **Not found in the sources reviewed:**
  - DI3 (no proper rate law is equivariant);
  - DI10 (selection invariance ⇔ L0, the Carter et al. conjecture in the scalar setting);
  - DI11 (no finite-mean mixture is invariant);
  - DI12–DI13 (proper `L0` limits vanish at zero; monotone learning stays bounded);
  - DI16 (scale-forced selection);
  - the synthesis §6.
- The literature search covered the sources in §7–10 only, so these are candidate contributions, not established novelties.

## 12. Numerical results

Script: `experiments/sim_design_free_invariance.py`; summary: `experiments/summarize_design_free_invariance.py`; output: `experiments/results_design_free_invariance.json`.

**Setup.**
- Seed 20261215, R = 30, K = 25.
- `n = 200`, `p = 50`, `|S| = 5`, σ = 1.
- Scales `d_j = 10^{U(-r,r)}` with `r ∈ {0.30, 1, 2}`; shifts `b_j ~ N(0, 100)`.

**Mean `dS` (replications with `dS > 0`):**

| Method | orth r=0.3 | orth r=1 | orth r=2 | corr r=0.3 | corr r=1 | corr r=2 |
| --- | --- | --- | --- | --- | --- | --- |
| lasso_raw | 1.17 (21) | 9.83 (30) | 15.73 (30) | 3.97 (29) | 12.57 (30) | 17.80 (30) |
| lasso_std (benchmark, design-dependent) | 0 | 0 | 0 | 0 | 0 | 0 |
| gamma_intr (AF benchmark, design-dependent) | 0 | 0 | 0 | 0 | 0 | 0 |
| l0_orth (exact L0, level `log p`) | 0 | 0 | 0 | — | — | — |
| gamma_free | 0.63 (15) | 5.37 (30) | 12.83 (30) | 2.43 (20) | 8.37 (30) | 14.53 (30) |
| twopoint_free | 0.87 (18) | 4.17 (30) | 11.17 (30) | 1.73 (23) | 7.20 (30) | 14.73 (30) |
| haar_free (κ = 1) | 0 | 0 | 0 | 0 | 0 | 0 |

**False positives and negatives.**
- On `X`:
  - `gamma_free`: FP = 0, FN ≤ 0.37.
  - `haar_free`: FP between 1.57 and 2.40 out of 45 nulls. The predicted fixed level is `P(|Z| > 2) ≈ 4.55%`, i.e. 2.05.
  - `twopoint_free`: FP ≈ 40–43.
- On `X'`, `gamma_free` loses accuracy as `r` grows: FP_t 0.03 / 3.43 / 10.57 and FN_t 0.60 / 1.93 / 2.27 (orth).
  - The effective threshold of coordinate `j` scales like `1/d_j` (DI15).

**Hyperparameters.**
- `gamma_free`: final `H` has median 40.3, essentially constant across cells.
- `twopoint_free`: `H = 1` at every iterate of every replication (DI14), with no decrease of the marginal objective `J`.

**Single null column rescaled by `d` (DI16): fraction selected at the last iterate.**

| Method | d = 1 | d = 10 | d = 100 | d = 1000 | d = 10⁴ |
| --- | --- | --- | --- | --- | --- |
| gamma_free | 0.00 | 0.60 | 0.90 | 1.00 | 1.00 |
| lasso_raw | 0.07 | 0.80 | 0.97 | 1.00 | 1.00 |
| twopoint_free | 0.90 | 1.00 | 1.00 | 1.00 | 1.00 |
| haar_free | 0.10 | 0.10 | 0.10 | 0.10 | 0.10 |

Finite simulations do not establish consistency. They illustrate DI9, DI14, DI15 and DI16.
