# Scale-family rate hierarchies and the oracle EM-LASSO (issue #28)

Research question (directive of 2026-12-13): which laws `G` of the scale factor make the EM that jointly estimates `β` and the global scale `H` reach the true support, stay on it, and estimate the active coefficients efficiently along its whole trajectory?

The Gamma law is a benchmark, not a restriction.

Status labels follow `THEOREMS.md`. Rows SF1–SF17 there point to the sections below. LeanWiki declarations come from PR #32 (issue #31), squash-merged into LeanWiki `main` as `c7ca66a44a7ccaee2a08b7a12909bca2d6339d40`. The PR CI passed (runs 49138937243 and 49138979172), and so did the main CI run 49168706067. A statement is `FORMALLY_VERIFIED` only where `THEOREMS.md` says so.

## 0. Model, estimator and what is fixed

Sequence model with known unit noise (orthogonal design, `XᵀX = nI`):

`Z_j = β*_j + ε_j/√n`, `ε_j` iid `N(0,1)`, `j = 1,…,p`, `S* = supp β*`, `s = |S*|`.

Hierarchy:

- `λ_j = H U_j`;
- `U_j` iid with law `G`, with density `g(u) = C u^{a−1} e^{−V(u)}` on `(0,∞)`;
- `H ~ Exp(c)`;
- `β_j | λ_j ~ Laplace(λ_j)`, with density `(λ_j/2) e^{−λ_j|β_j|}`.

The representation `g = C u^{a−1}e^{−V}` is not a restriction: every positive density can be written this way for any `a`. The hypotheses are put on `V`. Write `ψ(u) := u V′(u)`.

EM with latent `U` and parameters `(β, H)`, step `m → m+1`:

| Step | Update |
|---|---|
| E | posterior of `U_j` given `|β_j| = t`, `H`: `q_x(du) ∝ u^a e^{−V(u)−xu} du` with `x = Ht` |
| weight | `w_H(t) := E[λ_j | t, H] = H·mom1(x)/mom0(x)`, where `mom_k(x) = ∫ u^k q_x(u) du` |
| β | `β_j ← soft(Z_j, w_H(|β_j|)/n)` |
| H | `H′` maximizes `Σ_j E[log g(H U_j/H′)] − p log H′ − cH′` (exact M-step) |

Classification of every quantity (directive §12):

| Kind | Quantities |
|---|---|
| Estimated by the EM | `β`, `H` |
| Fixed hyperparameters of the prior | the law `G` (its shape parameters `a`, `r`, `b`, …) and the hyperprior rate `c` |
| Deterministic, `(n, p)`-dependent | `τ_n = √(2(1+δ) log p / n)`, the start `H⁰ = nτ_n/R` |
| External constant | `δ > 0` (the multiplier of the universal threshold) |
| Data-dependent initialization | none for the universal start; `β⁰ = Z` for the least-squares (LS) start of §6.3 |
| Analysis constants only | `ε` (beta-min margin), `η` |

**Transparency flag.** The start `H⁰ = nτ_n/R` makes the first β-step soft-threshold at `τ_n`. It is the universal threshold of Donoho–Johnstone, chosen from `(n, p, δ)`, not learned from the data. It is the regularization choice of this estimator, stated here openly. §8 shows that `c` acts as a second hidden scale.

## 1. E-step: the general weight and its identity

Here `R := nullRatio = mom1(0)/mom0(0) = E_G[U²]/E_G[U]`, so `w_H(0) = RH`. `R` is finite iff `E_G U² < ∞`.

The posterior `q_x` is the size-biased law `u g(u) du`, exponentially tilted by `e^{−xu}`. Hence `mom0` is the Laplace transform of the measure `u g(u) du`, and `mom1 = −mom0′`.

**Proposition 1.1 (identity).** Assume:

- `V` is continuous at `0` and differentiable on `(0,∞)`;
- `V′ ≥ 0`;
- `u^a e^{−V}` and `u^{a+1}e^{−V}` are integrable;
- `a > 0`.

Then for every `x ≥ 0`:

`x·mom1(x) + ∫ψ(u) q_x(u) du = (a+1)·mom0(x)`.

*Proof.* Integrate `d/du[u^{a+1}e^{−V(u)−xu}] = [(a+1) − xu − ψ(u)] u^a e^{−V−xu}` over `(0,∞)`. Both boundary terms vanish: at `0` because `a+1 > 0` and `V` is continuous there; at `∞` because `u^{a+1}e^{−V} ≤ 2^{a+1}∫_{u/2}^u v^a e^{−V(v)}dv → 0` (`V` is nondecreasing).

The integrability of `ψ q_x` is part of the conclusion: `ψ ≥ 0` and the identity bounds its integral.

∎ Status: FORMALLY_VERIFIED; Lean `ScaleFamilyEM.tilt_identity`, `BaseLaw.identity` @ `c7ca66a`.

**Corollary 1.2.** Under the hypotheses of Proposition 1.1, for every `t ≥ 0`, writing `x = Ht`:

1. `t·w_H(t) ≤ a+1` (only `V′ ≥ 0` is used);
2. `E[ψ(U) | t, H] = (a+1) − t·w_H(t)`.

So every law of this class gives an active coefficient a weight of at most `(a+1)/|β_j|`, uniformly in `H`. That is the LLA weight of a log-type penalty.

Lean: `BaseLaw.mul_scaleWeight_le`, `BaseLaw.psiMom_div` @ `c7ca66a`.

**Definition 1.3 (tail index of `G`).** `L_G(x) := x·mom1(x)/mom0(x) = x E_x[U]`. Then `t·w_H(t) = L_G(Ht)`.

The trajectory theorem uses only `A := sup_x L_G(x) < ∞`. Corollary 1.2 gives `A ≤ a+1` on the constructive class.

## 2. Regular variation: the behavior of `L_G` (directive §5)

**Proposition 2.1.** For `κ ∈ [0,∞)`, the following are equivalent:

1. `L_G(x) → κ` as `x → ∞`;
2. `mom0` is regularly varying at `∞` with index `−κ`;
3. `F₁(y) := ∫_0^y u g(u) du` is regularly varying at `0` with index `κ`.

*Proof.*

- (1)⇒(2): `log mom0(x) = log mom0(1) − ∫_1^x L_G(y) dy/y`. This is Karamata's representation with `L_G → κ`.
- (2)⇒(1): `−mom0′ = mom1` is monotone, so the monotone density theorem (BGT Thm 1.7.2) gives `mom1(x) ~ κ mom0(x)/x`.
- (2)⇔(3): Karamata's Tauberian theorem for Laplace–Stieltjes transforms (BGT Thm 1.7.1), applied to the measure `u g(u) du`.

∎

Status: ANALYTICALLY_PROVED **modulo two cited classical theorems** (BGT 1.7.1 and 1.7.2), which are not reproved here. The BGT monograph is registered as pending in LeanWiki `sources/pending.jsonl` (`bgt1987regvar-book`). Both directions are proved, each with its own cited ingredient.

**Consequences.**

- If `g(u) = u^{a−1}ℓ(u)` with `ℓ` slowly varying at `0`, then `F₁ ∈ RV_{a+1}` at `0`, so `L_G(x) → a+1`. On the constructive class with `ψ(0+) = 0` this agrees with Corollary 1.2, because `E_x[ψ] → ψ(0+)`.
- If `L_G(x) → κ < ∞`, then `L_G` is bounded on `[x₀, ∞)`. It is also bounded on `[0, x₀]`, because `L_G(x) ≤ x E_0[U]·mom0(0)/mom0(x₀)`. So `A < ∞`.
- If `inf supp G = u₀ > 0`, then `L_G(x) ≥ u₀x → ∞`.

**Null/active separation.** A null coordinate at `0` receives `w_H(0) = RH`. An active coordinate with `|β_j| = t` receives `L_G(Ht)/t`.

With `H` of order `nτ_n` or larger and `t` of order `τ_n`, the active weight is `O(1/τ_n)` when `A < ∞`. The null weight is `≥ RH⁰ = nτ_n`.

Hence the ratio of active to null threshold is `A/(n τ_n t) → 0`. This is the separation behind the oracle property.

## 3. M-step for `H` (directive §7)

Write `h = log H′`. The M-step objective is:

`Q(h) = −a p h − Σ_j E[V(H U_j e^{−h})] − c e^h + const`.

Its derivative is `Q′(h) = −ap + Σ_j E[ψ(H U_j e^{−h})] − c e^h`.

So the score equation is `Σ_j E_j[ψ(λ_j/H′)] = ap + cH′`, with `λ_j = HU_j` under the current posterior.

**Proposition 3.1.** Let `ψ` be nondecreasing and let the expectations be finite.

1. *(Concavity.)* `Q″(h) = −Σ_j E[ψ′(·)·(·)] − c e^h < 0`, so `Q` is strictly concave in `log H′` and the root is unique.
   Lean: `mStep_unique`, through the antitonicity `mTerm_anti`.
2. *(Existence.)* As `H′ → ∞` the score tends to `Σ E ψ(0+) − ap − ∞ < 0`. As `H′ → 0` it tends to `p(ψ(∞) − a) − 0`.
   - On the constructive class, properness of `g` forces `ψ(∞) > a`. If `ψ ≤ a` eventually, then `V(u) ≤ a log u + C`, so `u^{a−1}e^{−V} ≥ C′/u` is not integrable.
   - So a root exists by the intermediate value theorem.
   - Status: ANALYTICALLY_PROVED. Existence is formalized for Gamma only (`isMStep_gamma_iff`); the general existence is not formalized (frontier).
3. *(Monotonicity, bracket.)* Suppose `cL ≤ p − (a+1)|supp β|`. Then:
   - `min(H, L) ≤ H′ ≤ max(H, p/c)`;
   - in particular `H′ ≥ H` whenever `cH ≤ p − Σ_j t_j w_H(t_j)`.

   *Proof.* At `H′ = H`, Corollary 1.2 gives `Σ_j E[ψ(U_j)] = (a+1)p − Σ_j t_j w_H(t_j)`. The left side of the score equation is antitone in `H′`, while the right side `ap + cH′` is increasing. Use `0 ≤ Σ t w ≤ (a+1)|supp β|`. ∎
   Lean: `mTerm_anti`, `mStep_lower`, `mStep_upper` @ `c7ca66a`.
4. *(Gamma.)* `ψ(u) = u`, `E_x[U] = (a+1)/(1+x)`. The score equation is `cH′² + apH′ = H Σ_j E_j[U]`, the positive root of a quadratic.
   Lean: `isMStep_gamma_iff`, `isMStep_gamma_hStep` @ `c7ca66a`. This recovers the GDP/Gamma–Exp M-step of the earlier work.
5. *(Generalized Gamma `V = u^r`.)* `ψ = r u^r`. The score equation is `cH′^{r+1} + apH′^r = r Σ_j E_j[λ_j^r]`. Its left side is increasing in `H′`, so the root is explicit up to a one-dimensional monotone inversion.

**Proposition 3.2 (fixed-point identity).** At a fixed point `(β̂, Ĥ)`:

`cĤ = p − Σ_j |β̂_j| w_Ĥ(|β̂_j|)`.

Hence `(p − (a+1)|supp β̂|)/c ≤ Ĥ ≤ p/c`.

*Proof.* This is the score equation at `H′ = H`, together with Corollary 1.2. ∎ Lean: `fixedPoint_identity`, `fixedPoint_bracket`.

**Reading.** At equilibrium `H` is pinned by the hyperprior to `p/c`, up to an `O(s)` correction. The data enter only through `Σ t w ≤ (a+1)s`. `H` is not learned from the data in any statistically meaningful sense: it tracks `p/c`.

## 4. The oracle trajectory theorem (directive §8–§9)

Deterministic part. Let `A ≥ sup_x L_G(x)`, `R` as above, and start at `(β⁰, H⁰) = (0, H⁰)`. Fix a set `S` and floors `f_k > 0` for `k ∈ S`. Assume:

- **(cap)** `cH⁰ ≤ p − A|S|`;
- **(null)** `|Z_j| ≤ RH⁰/n` for every `j ∉ S`;
- **(first)** `f_k + RH⁰/n ≤ |Z_k|` for every `k ∈ S`;
- **(inv)** `A ≤ n f_k (|Z_k| − f_k)` for every `k ∈ S`.

**Theorem 4.1.** For every `m ≥ 1`:

1. `supp β^m = S`, `sign β^m_k = sign Z_k` and `|β^m_k| ≥ f_k`;
2. `H^m ≥ H⁰`;
3. for `m ≥ 2`: `|β^m_k − Z_k| ≤ A/(n f_k)`.

*Proof.* Induction on the invariant {support ⊆ S, `H ≥ H⁰`, `|β_k| ≥ f_k` on `S` after step 1}.

- **Nulls.** A null coordinate at `0` gets threshold `RH^m/n ≥ RH⁰/n ≥ |Z_j|`, so it stays at `0` (zero is absorbing).
- **H.** `H^{m+1} ≥ min(H^m, H⁰) = H⁰`, by Proposition 3.1(3) with `L = H⁰` and (cap).
- **Actives, first step.** The first step thresholds at `RH⁰/n`, so `|β¹_k| = |Z_k| − RH⁰/n ≥ f_k` by (first).
- **Actives, later steps.** Afterwards `|β^{m+1}_k| ≥ |Z_k| − A/(n|β^m_k|) ≥ |Z_k| − A/(n f_k) ≥ f_k` by (inv). The floor is invariant under `b ↦ |Z| − A/(nb)`.
- **Bias.** It is the threshold itself: `|β^{m+1}_k − Z_k| = w/n ≤ A/(n|β^m_k|)`.

∎

Lean: `ScaleFamilyEMInvariant.trajectory_inv`, `trajectory_oracle`, `trajectory_bias`. The specialization to the constructive class with `A = a+1` is `scaleEM_trajectory_oracle`. A trajectory exists for Gamma: `exists_gammaTrajectory`. All are verified @ `c7ca66a`.

The theorem does not assume that `H^m` or `β^m` converge. It holds along the whole trajectory, which is what the directive asks.

**Theorem 4.2 (oracle property, universal start).** Let `R < ∞`, `A < ∞`, `s` fixed, `δ > 0`, and `H⁰ = nτ_n/R`. Assume:

- `p → ∞`;
- `log p = o(n)`;
- `√(n log p) = o(p)`;
- `min_{k∈S*} |β*_k| ≥ (2+ε)τ_n`.

Then with probability → 1:

1. `supp β^m = S*` for every `m ≥ 1`;
2. `sup_{m≥2} √n ‖β^m_{S*} − β̂^{or}_{S*}‖_∞ ≤ A/(ε √(2(1+δ) log p)) → 0`, where `β̂^{or}_{S*} = Z_{S*}` is the oracle least-squares estimator.

*Proof.* Take `f_k = ετ_n`. On the event `max_j |ε_j| ≤ √(2(1+δ) log p)`, whose probability tends to 1 (Gaussian maximum), we have:

- (null) holds, because `RH⁰/n = τ_n`;
- (first) holds, because `|Z_k| ≥ (2+ε)τ_n − τ_n`;
- (inv) holds as soon as `A ≤ ε·2(1+δ) log p`.

(cap) reads `c n τ_n / R ≤ p − As`. It holds eventually because `nτ_n = √(2(1+δ) n log p) = o(p)`. Then apply Theorem 4.1, with `√n · A/(n ετ_n) = A/(ε√(2(1+δ) log p))`. ∎

Lean: `ScaleFamilyOracle.oracleEvent_superset`, `tendsto_prob_oracleEvent`, `tendsto_sqrt_n_bias`. These cover the constructive class with `A = a+1`, through `GaussianMax.tendsto_prob_forall_abs_le_universal_iid`. All are verified @ `c7ca66a`.

### 4.3 Sharpness of the beta-min constant

**(a) `(1+ε)τ_n` suffices** (ANALYTICALLY_PROVED, not formalized). The constant `2` above comes from controlling all `p` noise variables, actives included, by `τ_n`. For fixed `s`, the active noises satisfy `max_{k∈S*} |ε_k|/√n = O_P(1/√n) = o_P(τ_n)`, because `√n τ_n = √(2(1+δ) log p) → ∞`.

Use the null event for `j ∉ S*` only, plus this separate active event. Then `|Z_k| ≥ (1+ε)τ_n − o(τ_n) ≥ τ_n + (ε/2)τ_n` eventually. Take `f_k = ετ_n/2`; (inv) holds as before.

**(b) `(1−ε)τ_n` fails** (ANALYTICALLY_PROVED). Suppose `|β*_k| ≤ (1−ε)τ_n`. Then `|Z_k| < τ_n` with probability → 1, so `β¹_k = 0`.

The coordinate then stays at `0` as long as `H ≥ H⁰` and the support stays in `S*`. That is the absorbing argument above, applied with `S* \ {k}`. So the trajectory never reaches `S*`.

The constant `1` in units of `τ_n` is therefore sharp for this start. As `δ ↓ 0` it reaches the universal level `√(2 log p/n)`.

## 5. Which laws `G` qualify: classification (directive §10)

The theorem needs `R < ∞` (i.e. `E_G U² < ∞`) and `A = sup L_G < ∞`. The constructive class (`V′ ≥ 0`) gives `A ≤ a+1`.

| Family | `g(u) ∝` | `a`, `V`, `ψ` | `R` | `L_G` | Verdict for Theorem 4.2 |
|---|---|---|---|---|---|
| Gamma | `u^{a−1}e^{−u}` | `V = u`, `ψ = u` | `a+1` | `x(a+1)/(1+x) ↑ a+1` | oracle (PROVED; Lean @ `c7ca66a`) |
| Generalized Gamma | `u^{a−1}e^{−u^r}` | `V = u^r`, `ψ = r u^r` | `Γ((a+2)/r)/Γ((a+1)/r)` | `→ a+1` | oracle (PROVED, through Cor. 1.2) |
| Weibull (`k`) | `u^{k−1}e^{−u^k}` | gen. Gamma `a = r = k` | as above | `→ k+1` | oracle (PROVED) |
| Half-normal | `e^{−u²/2}` | `a = 1`, `V = u²/2`, `ψ = u²` | `√(π/2)` | `→ 2` | oracle (PROVED) |
| Beta prime | `u^{a−1}(1+u)^{−a−b}` | `V = (a+b)log(1+u)`, `ψ = (a+b)u/(1+u)` | `(a+1)/(b−2)` for `b > 2`; `∞` for `b ≤ 2` | `→ a+1` | oracle iff `b > 2` (PROVED: `b > 2` is in the class; for `b ≤ 2`, §6.1) |
| Lognormal (`σ`) | `u^{−1}e^{−(log u)²/(2σ²)}` | `a = 0`, `V = (log u)²/(2σ²)`, `ψ = log u/σ²` (not `≥ 0`) | `e^{3σ²/2}` | `~ log x/σ²` (unbounded) | not covered; heuristically oracle only when `β_min ≫ log p/√n` (§6.2) |
| Pareto (`α > 2`) | `u^{−α−1}` on `[u₀,∞)` | support bounded away from `0` | `u₀(α−1)/(α−2)` | `≥ u₀x` | not oracle: efficiency fails (§6.1) |
| Degenerate | `U ≡ 1` (shared rate) | no density | `1` | `= x` | not oracle (§6.1) |

**Necessity of heavy tails is not the criterion.** Beta prime with `b ≤ 2` has the heaviest tail in the table and fails (`R = ∞`). Gamma has an exponential tail and succeeds.

What matters is the behavior of `G` **at 0**, through `L_G`, together with a finite second moment, which makes the null weight `RH` finite. Tail heaviness of the induced penalty is not what decides it.

## 6. Necessity and failure modes

### 6.1 Rigorous necessary conditions (ANALYTICALLY_PROVED)

**(N1) Finite second moment.** If `E_G U² = ∞`, then `w_H(0) = ∞` for every `H > 0`. From `β⁰ = 0` the trajectory is identically `0`.

From any other start, every coordinate that reaches `0` stays there, since zero becomes absorbing for all `H`.

**(N2) Support reaching 0.** If `inf supp G = u₀ > 0`, then `w_H(t) ≥ u₀H` for every `t`.

Along any trajectory with `H^m ≥ H⁰ = nτ_n/R`, every nonzero active coordinate has bias `|β_k − Z_k| = w/n ≥ u₀τ_n/R`. Hence:

`√n·bias ≥ u₀√(2(1+δ) log p)/R → ∞`.

Selection may still hold. Efficiency fails.

**(N3) Degenerate `G`.** All weights equal `H`. The β-step is the LASSO at level `H/n`. Whenever `H ≥ H⁰ = nτ_n`, the active bias is `H/n ≥ τ_n` and `√n·bias ≥ √(2 log p) → ∞`. The degenerate `H`-step `H′ = p/(Σ|β_j| + c)` does not fall under Proposition 3.1. This is the classical failure of the single-λ LASSO; no novelty is claimed.

Numerically (§9), `H` jumps to `p/(Σ|β| + c) ≈ p/c` and kills all actives whenever `p/(cn) > β_min`.

**(N4) Equilibrium necessity of the regime** (deterministic part formalized @ `c7ca66a`). At any fixed point with `β̂_j = 0`:

`|Z_j| ≤ R Ĥ/n ≤ R p/(c n)`.

Lean: `fixedPoint_zero_le`, `fixedPoint_falsePositive`.

For independent nulls, `max_{j∉S*} |Z_j| ≥ (1−η)√(2 log(p−s)/n)` with probability → 1. This is classical and not formalized: the lower tail of the Gaussian maximum.

So if `Rp/c ≤ (1−η)√(2 n log p)` eventually, **every** fixed point has a false positive with probability → 1.

Up to constants, this is the same scale as the sufficient condition `√(n log p) = o(p)` of Theorem 4.2. The regime is therefore essentially necessary for an EM limit to be oracle. Between `p ≍ √(n log p)·c/R` and `p ≫ √(n log p)` the constants are not resolved (frontier).

### 6.2 Lognormal: unbounded `L_G` (HEURISTIC + NUMERICAL)

For `q_x(u) ∝ exp(−xu − (log u)²/(2σ²))`, Laplace's method at the mode gives `x u* ≈ (log x − log log x)/σ²`, so `L_G(x) ≈ log x/σ²`. Numerically, `L_G(10⁶) = 12.3` for `σ = 1`.

Along the trajectory `H` rises toward `p/c` (§9: `H/(p/c) ≈ 0.99`). So the active bias is about `log(p|β|/c)/(σ² n|β|)`, and:

`√n·bias ≈ log p/(σ² √n β_min)`.

This tends to `0` iff `β_min ≫ log p/√n`, which is a factor `√log p` above the universal threshold.

Proposition 3.1(3) still holds for this family, because `ψ` is nondecreasing. Theorem 4.1 applies with `A = A_{n,p} := sup_{x ≤ x_max} L_G(x) ≍ log p`, where `x_max = max(H⁰, p/c)·max_k|Z_k|`. Then (inv) needs `log p ≲ ε n τ_n β` and the bias bound is `A/(√n β)`.

This is a sufficient argument for the stronger beta-min. The upper bound on `L_G` along the trajectory is only sketched, so the row is labeled HEURISTIC.

### 6.3 The least-squares start fails (ANALYTICALLY_PROVED)

Start from `β⁰ = Z` with any `H⁰`. A null coordinate has `t = |ε_j|/√n`. Its threshold is at most `A/(n t)`, and the map `b ↦ |Z_j| − A/(nb)` keeps the floor `b₊ > 0` invariant when `|Z_j|² ≥ 4A/n`.

So every null with `|ε_j| ≥ 2√A` survives forever. For Gamma with `A = a+1` this is `|ε_j| ≥ 2√(a+1)`, the analogue of the fold at `z = 2` in the Park–Casella dynamics (THEOREMS E2).

With `p − s → ∞` nulls, some null survives with probability → 1, so selection consistency fails. Numerics: Gamma `a = 1`, `p = 5000`, about 22 false positives at the end.

### 6.4 The role of the learned `H`

Theorem 4.1 also holds with `H` frozen at `H⁰` (no M-step): its hypothesis on the `H`-update is only `H′ ≥ min(H, L)`, which `H′ = H` satisfies.

So the oracle property along the trajectory is produced by:

- the start `H⁰`, which encodes the universal threshold;
- the bounded tail index `A`, which protects the actives.

It is not produced by the hyperprior on `H`.

The learned `H` does two things:

1. it rises toward `p/c`, raising the null threshold from `τ_n` to `Rp/(cn)`, a margin against late false positives;
2. it removes transient first-step false positives: with large `H`, a null with `|β¹_j| = |Z_j| − τ_n` gets weight `≈ A/|β¹_j|`, which kills it when `n|β¹_j||Z_j| < A`.

Observation 2 is NUMERICALLY_SUPPORTED (§9): exact support at the final iterate is more frequent than exact support at every iterate. It is not proved as a probability statement.

## 7. Dependence between rates (directive §11)

For `i ≠ j`, with `U` independent of `H`:

- `Cov(λ_i, λ_j) = E[H²]E[U]² − E[H]²E[U]² = Var(H)·E[U]²`;
- `Var(λ_i) = E[H²]E[U²] − E[H]²E[U]²`.

For Gamma–Exp (`U ~ Gamma(a,1)`, `H ~ Exp(c)`): `Cov = a²/c²` and `Var = a(a+2)/c²`, so `Corr = a/(a+2)`.

**Counterexamples to "positive dependence ⇒ oracle"** (ANALYTICALLY_PROVED):

- the degenerate `G` has `Corr = 1` and is not oracle (N3);
- Pareto with `H ~ Exp(c)` has `Corr > 0` and is not oracle (N2).

**Dependence is not necessary.** With `H` frozen (`Var H = 0`, independent rates), Theorem 4.1 still applies (§6.4).

So the sign or strength of the induced dependence is neither necessary nor sufficient. The decisive quantities are `R`, `A`, and the start.

## 8. Answer to the main question

In the orthogonal Gaussian sequence model, start the EM jointly estimating `(β, H)` at `β⁰ = 0` and `H⁰ = nτ_n/R`. The start is a deterministic, `(n, p)`-calibrated universal threshold, **not** a data-adaptive choice.

**Sufficient.** The EM reaches `S*` at the first step, keeps it at every later step, and is `√n`-equivalent to the oracle least-squares estimator uniformly over the trajectory, under:

- `p → ∞`, `log p = o(n)`, `√(n log p) = o(p)`, `s` fixed, `β_min ≥ (1+ε)τ_n` (analytic) or `(2+ε)τ_n` (Lean @ `c7ca66a`);

**whenever `G` satisfies both**:

- (i) `E_G U² < ∞` (finite null weight `RH`);
- (ii) `A = sup_x x E_x[U] < ∞` (actives get `w ≤ A/|β|`).

Condition (ii) holds on the class `g = C u^{a−1}e^{−V}` with `V′ ≥ 0`, with `A = a+1`. It holds whenever the size-biased mass `F₁` is regularly varying at `0`.

**Necessary**, rigorous for this start:

- `E_G U² < ∞` (N1);
- `inf supp G = 0` (N2);
- non-degenerate `G` (N3);
- at EM fixed points, `Rp/c ≳ √(2 n log p)` (N4).

**Gap.** Laws with `R < ∞`, `inf supp G = 0` and unbounded `L_G` (the lognormal type) are neither covered nor excluded at the minimal beta-min. Conjecture C14 states the conjectured boundary: `L_G(x) = o(√log x)`.

**What the hierarchy does not do.**

- `H` is pinned to `≈ p/c` (Proposition 3.2), so `c` sets the equilibrium null threshold `Rp/(cn)`. `c` is effectively a hidden scale hyperparameter.
- The oracle property along the trajectory is produced by `H⁰` and `A`, not by learning `H` (§6.4).
- The estimator therefore does not learn its regularization from the data. It uses the universal threshold and a fixed-hyperparameter prior with a bounded tail index.

## 9. Numerical evidence

Script: `experiments/sim_scale_family_em.py`; results: `experiments/results_scale_family_em.json`; figures `experiments/figures/scale_family_*.png`. Summary tables are in §9.1, filled from the JSON by `experiments/summarize_scale_family_em.py`.

Setup:

- sequence model, `n = 200`, `s = 10`, `c = 1`, `δ = 0.1`;
- `p ∈ {500, 5000, 50000}`;
- `β_min ∈ {0.8, 1.5, 2.3, 4.0}·τ_n`;
- 40 paired replications, 40 EM iterations;
- exact M-step by scalar maximization in `log H′`.

The generic M-step matches the Gamma closed form to relative error `3·10⁻⁸`. The numerical `R` matches its closed form for every family. Simulations are evidence, not proofs.

### 9.1 Findings

The full table is printed by `summarize_scale_family_em.py`. Figures:

- `scale_family_tail_index.png`: `L_G`;
- `scale_family_bias.png`: `√n` bias versus `p`;
- `scale_family_H_paths.png`: `H^m/(p/c)`.

Rates below are over 40 replications. "Exact" means `supp β^m = S*`.

1. **Bounded tail index** (Gamma `a = 1`, gen. Gamma `(1, 2)` and `(1.5, 1.5)`, beta prime `(1, 3)`).
   - **Exact support.** At `β_min = 2.3τ_n` and `4τ_n` the support is exact at every iterate in 90–97% of runs and at the final iterate in 95–100%. The residual failures are nulls with `|ε_j| > √(2(1+δ) log p)`, which happen with `δ = 0.1`.
   - **Largest weight product.** The largest observed `t·w` on actives equals `a+1` (2.00, 2.50), so the bound of Corollary 1.2 is attained in the limit.
   - **Bias decreases in `p`.** Median `sup_{m≥2} √n‖β_S − Z_S‖∞` on exact runs, Gamma:

     | `β_min` | `p = 500` | `p = 5000` | `p = 50000` |
     |---|---|---|---|
     | `2.3τ_n` | 0.53 | 0.46 | 0.42 |
     | `4τ_n` | 0.20 | 0.17 | 0.15 |

     The predicted factor from `1/√log p` is `√(log 500/log 50000) = 0.76`; the observed factors are 0.79 and 0.75.
2. **Sharpness of the constant** (§4.3).
   - At `0.8τ_n` no run reaches `S*` (8.5–8.7 false negatives out of 10).
   - At `1.5τ_n` the bounded-`A` laws are exact in 62–65% (`p = 500`), 72–75% (`p = 5000`) and 88% (`p = 50000`). The rate increases with `p`, as predicted by the `(1+ε)τ_n` sufficiency, which is asymptotic.
3. **`H` pinned to `p/c`.** For every law except Pareto, the median of `H^{40}/(p/c)` is 0.89–1.00 (Proposition 3.2). Pareto keeps `H = H⁰` (closed-form M-step `min(H, αp/c)`).
4. **Lognormal** (§6.2, unfavorable to bounded-`A` reasoning, favorable to the heuristic).
   - The largest `t·w` grows with `p`: 5.0, 7.1, 9.2 at `1.5τ_n`.
   - The `√n` bias **increases** with `p` (opposite to the bounded-`A` laws):

     | `β_min` | `p = 500` | `p = 5000` | `p = 50000` |
     |---|---|---|---|
     | `2.3τ_n` | 0.75 | 0.94 | 1.10 |
     | `4τ_n` | 0.42 | 0.50 | 0.57 |

   - Exact recovery at `1.5τ_n` drops to 47–53% for `p ≥ 5000`.
5. **Pareto** (N2). Selection is comparable to the other laws, but the bias does not vanish: 2.06, 2.35, 2.62 at `2.3τ_n`, increasing in `p`, of order `u₀√(2 log p)/R`.
6. **Degenerate `G`** (N3). After the first step, `H` jumps to `p/(Σ|β| + c)` and every active is killed (10 false negatives), except at `p = 500` and `4τ_n`. There `Σ|β| ≈ 10`, so `H ≈ 0.12·p/c ≈ 59` and the LASSO threshold `H/n ≈ 0.29` stays below `β_min ≈ 1.05`. The actives survive with `√n` bias `≈ √n·H/n = 4.18`, the LASSO bias.
7. **LS start** (§6.3; `p = 5000`, `2.3τ_n`). Final false positives versus the prediction `(p−s)·P(|ε| ≥ 2√A)`:

   | Law | `A` | Observed | Predicted |
   |---|---|---|---|
   | Gamma `a = 1` | 2 | 23.8 | 23.3 |
   | beta prime `(1, 3)` | 2 | 24.5 | 23.3 |
   | gen. Gamma `(1.5, 1.5)` | 2.5 | 8.1 | 7.9 |

   **Unfavorable to a general LS-failure claim.** The lognormal LS start ends exact in 40/40 runs. Its unbounded `L_G` makes large weights kill the nulls, so §6.3 does not apply to it.
8. **Transient false positives** (SF17). For the bounded-`A` laws, exact-at-final exceeds exact-at-every-iterate: for example 1.00 versus 0.93 (`p = 500`, `2.3τ_n`). First-step false positives are removed once `H` rises. Pareto, with `H` frozen, shows no such gap.

## 10. Literature boundary (directive §3; no novelty claimed for prior results)

| Source | What it proves | Difference here |
|---|---|---|
| Armagan, Dunson & Lee (2013), GDP, Thm 1–2 | Oracle property of the GDP-weighted estimator with hyperparameters `α′_n → ∞`, `η′_n√n → c₀` chosen exogenously; fixed `p`; LS pilot | Fixed `a`; `H` estimated jointly by EM; `p → ∞` with `p ≫ √(n log p)`; null start instead of LS pilot (the LS start fails here, §6.3); result along the whole trajectory |
| Zou & Li (2008); Fan, Xue & Zou (2014) | LLA from a zero (LASSO) start reaches the oracle estimator; strong oracle optimality | The mechanism of Theorem 4.1 (first-step thresholding, then LLA protection of actives) is of the same type. **No novelty is claimed for the mechanism.** New: the endogenous `H`-step, its bracket and the family characterization |
| Polson & Scott (2016, arXiv 1406.0177) | `E[λ | β] = φ′(|β|)` for exponential scale mixtures | Proposition 1.1 is a quantitative version for scale families with the size-biased tilt, plus the bound `t w ≤ a+1` |
| Ghosh & Chakrabarti (2017) | Global–local priors with `π(λ²) ∝ (λ²)^{−a−1}L(λ²)`: posterior contraction and minimax rates (Thm 3.1–3.4), Bayes-risk optimality for multiple testing (ABOS, Thm 4.1–4.6) | Their tail index acts on `λ²` at `∞`; ours on `G` at `0` (dictionary `a_GC = a/2` for the local tail). They prove posterior properties, not the Fan–Li oracle property of an EM trajectory |
| Polson & Scott (2012), Lévy processes | Thm 1: Bernstein-function penalties; Thm 2: Masreliez | Regular-variation results attributed to them are in Polson & Scott (2011), pending acquisition |
| Bingham, Goldie & Teugels (1987) | Karamata representation, monotone density and Tauberian theorems | Used as cited tools in Proposition 2.1; monograph pending acquisition |

**Original contributions** (subject to the review above):

1. The identity of Proposition 1.1 with the bound `t w ≤ a+1` for scale families.
2. The bracket and fixed-point pinning of the `H`-step (Propositions 3.1–3.2).
3. The trajectory theorem for general `G` (Theorem 4.1, with explicit hypotheses (cap), (null), (first), (inv)).
4. The two-sided characterization (§8) with its gap.
5. The equilibrium necessity N4 and the sharpness of the constant (§4.3).
6. The dependence counterexamples (§7).
