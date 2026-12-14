# Dual surrogates under rescaling and selection invariance over bounded scale classes

Issue #35 (C16c of RQ10b, #32). Lean: LeanWiki issue #37, PR #38 (`LeanWikiLib.Optimization.DualRescaling`, `LeanWikiLib.Statistics.BoundedScaleSelection`; 19 audited declarations). **Status:** analytic proof complete. Lean merged in LeanWiki as `29bfeaa` (main CI run 49299733755 passed); formal scope per `THEOREMS.md`. See `THEOREMS.md`, rows BS1–BS9.

## 0. Setting and question

- **Penalty.** `ρ : [0,∞) → ℝ`, a penalty of the magnitude, with `ρ(0) = 0`.
- **Rescaling.** Multiplying predictor `j` by `d_j > 0` turns the penalty, in original units, into `ρ_d(t) = ρ(t/d)` (DI15).
- **Coordinate problem.** In the orthogonal (sequence-model) form, coordinate `j` solves
  `b ↦ n/2 (b − z_j)² + ρ(|b|/d_j)`.
  It is *excluded* when `0` is a global minimizer and *selected* otherwise.

DI10 shows that exact invariance over all `d > 0` forces `L0`. C16c asks the weaker question: over a bounded class `d ∈ [d₋, d₊]^p`, can a design-free penalty select the true support simultaneously for every scale vector, with probability tending to one?

**Dual objects.**
- An affine majorant `(λ, b)` of `ρ` satisfies `λ ≥ 0` and `ρ(t) ≤ λt + b` for every `t ≥ 0`.
- This majorant is the surrogate used by MM, LLA and EM steps. Its slope `λ` is the weight of the surrogate weighted-LASSO step.
- For a concave `ρ`, the tangent at `t` has `λ = ρ'(t)`. For Laplace scale mixtures this is the EM weight `E[λ | β]`.
- The concave conjugate is `ρ⋆(λ) = inf_{t≥0} (λt − ρ(t))`.

## 1. Rescaling dilates the dual variable (BS1–BS2)

**BS1.** `(λ, b)` is a majorant of `ρ_d` iff `(dλ, b)` is a majorant of `ρ`. Moreover `(ρ_d)⋆(λ) = ρ⋆(dλ)`.

*Proof.* Substitute `t = ds`. Then `ρ(t/d) ≤ λt + b` for all `t ≥ 0` reads `ρ(s) ≤ (dλ)s + b` for all `s ≥ 0`. The two sets `{λt − ρ(t/d) : t ≥ 0}` and `{(dλ)s − ρ(s) : s ≥ 0}` coincide, so their infima agree. ∎

**BS2 (invariant penalties).** Suppose `ρ(t/d) = ρ(t)` for all `d > 0` and `t ≥ 0`. Then:
- (a) `ρ⋆(dλ) = ρ⋆(λ)`;
- (b) `(λ, b)` is a majorant iff `λ ≥ 0` and `b ≥ sup_{t≥0} ρ(t)`;
- (c) a majorant that touches `ρ` at some `t > 0` has `λ = 0`.

*Proof.*
- (a) Combine BS1 with `ρ_d = ρ` on the ray.
- (b) Let `(λ, b)` be a majorant and suppose `ρ(t) > b` for some `t ≥ 0`. Set `g = ρ(t) − b > 0` and `d = λt/g + 1`. Then `ρ(t) = ρ(t/d) ≤ λt/d + b`. But `λt/d < g` because `λt < g d = λt + g`. Hence `ρ(t) < g + b = ρ(t)`, a contradiction. The converse is immediate, since `λt ≥ 0`.
- (c) From `λt + b = ρ(t) ≤ b` we get `λt ≤ 0`, and `t > 0` forces `λ = 0`. ∎

**Reading.**
- For an invariant penalty such as `L0`, every affine surrogate forgets the scale.
- The surrogate that is tangent at an active coordinate puts weight zero on it, so the surrogate step is unpenalized there.
- An MM, LLA or EM algorithm whose steps are built from such tangent surrogates therefore cannot select under an invariant penalty. This is the dual counterpart of DI10 and DI12–DI13.
- Under rescaling, only the dilation `λ ↦ dλ` matters. Approximate invariance over a bounded class therefore asks the dual to be insensitive to dilations by factors in `[d₋, d₊]`. §2–§4 make this precise in the primal.

## 2. The window (BS3–BS6)

**BS3 (monotonicity in the scale).** If `ρ` is nondecreasing on `[0, ∞)` and `0 < d₁ ≤ d₂`, then exclusion at `d₂` implies exclusion at `d₁`.

*Proof.* The value at `b = 0` is the same for both scales. For every `b`, `|b|/d₂ ≤ |b|/d₁`, so `ρ(|b|/d₂) ≤ ρ(|b|/d₁)`. ∎

**BS4 (null side: the ramp).** Suppose `min(nτds, nτ²/2) ≤ ρ(s)` for every `s > 0`. Then every `|z| ≤ τ` is excluded at scale `d`.

*Proof.* By the exclusion criterion DI8 it suffices to show `τ ≤ t/2 + ρ(t/d)/(nt)` for every `t > 0`. Taking `s = t/d` gives `ρ(t/d) ≥ min(nτt, nτ²/2)`.
- If `ρ(t/d) ≥ nτt`, the right-hand side is at least `t/2 + τ ≥ τ`.
- If `ρ(t/d) ≥ nτ²/2`, it is at least `t/2 + τ²/(2t) ≥ τ`, by AM–GM. ∎

The ramp has two parts:
- the **slope** of `ρ(·/d)` at `0`, `ρ'(0)/d`, is at least `nτ`, the universal LASSO level;
- the **level** of `ρ` is at least `nτ²/2`, the universal `L0` level.

**BS5 (signal side).** If `0 < m ≤ |z|` and `ρ(m/d) < nm²/2`, then `z` is selected at scale `d`.

*Proof.* Take `b = m·sign(z)`. Then
`n/2 (b − z)² + ρ(m/d) = n/2 z² + n/2 (m² − 2m|z|) + ρ(m/d) ≤ n/2 z² − nm²/2 + ρ(m/d) < n/2 z²`,
which is the value at `0`. ∎

**BS6 (deterministic invariance over the class).** Let `ρ` be nondecreasing with `ρ(0) = 0`, and assume:
- the ramp of BS4 holds at `d₊`;
- `ρ(m/d₋) < nm²/2`;
- `|z_j| ≤ τ` for `j ∉ S`;
- `|z_j| ≥ m` for `j ∈ S`.

Then the selected set equals `S` for every `d ∈ [d₋, d₊]^p`.

*Proof.*
- Nulls: excluded at `d₊` by BS4, hence at every `d_j ≤ d₊` by BS3.
- Signals: `m/d_j ≤ m/d₋` and `ρ` is monotone, so `ρ(m/d_j) ≤ ρ(m/d₋) < nm²/2`. BS5 then applies. ∎

## 3. Gaussian sequence model (BS7)

**BS7.** Model and parameters:
- `z = β* + ω`, with `ω_j` iid `N(0, 1/n)`;
- `τ = √(2(1+δ) log p / n)`, `m = (1+ε)τ`, beta-min `|β*_j| ≥ (2+ε)τ` on `S`, `p → ∞`.

If the window of BS6 holds eventually, with `ρ` and the class allowed to depend on `k`, then `P(∀ d ∈ [d₋, d₊]^p : Ŝ_d = S) → 1`.

*Proof.* On `{max_j |ω_j| ≤ τ}`:
- nulls satisfy `|z_j| ≤ τ`;
- signals satisfy `|z_j| ≥ (2+ε)τ − τ = m`.

BS6 applies on this event, and its probability tends to one (the Gaussian max lemma used for SF9). ∎

The event is simultaneous: the quantifier over scale vectors sits inside the probability, so `P(∀ d …)` is controlled, not `sup_d P(…)`.

## 4. The log / GDP penalty satisfies the window (BS8–BS9)

**Penalty.** Let `ρ(s) = A log(1 + s/η)`.
- For `A = a + 1` this is the normalized penalty of the Gamma(`a`, rate `η`) rate mixture. Indeed `m₁(t) = a η^a / (η + t)^{a+1}`, so `log(m₁(0)/m₁(t)) = (a+1) log(1 + t/η)`. This identification is analytic and is not formalized in PR #38.
- The penalty does not depend on the design.

**BS8 (chord lemma).** If `ρ` is concave and nondecreasing, `ρ(0) = 0` and `ρ(s₁) ≥ L`, then `ρ(s) ≥ min(Ls/s₁, L)` for `s > 0`.

*Proof.*
- For `s ≤ s₁`, concavity between `0` and `s₁` gives `ρ(s) ≥ (s/s₁) ρ(s₁) ≥ Ls/s₁`.
- For `s > s₁`, monotonicity gives `ρ(s) ≥ ρ(s₁) ≥ L`. ∎

**BS9 (window for the log penalty).** Set:
- `L = nτ²/2`, `E = exp(L/A)`, `s₁ = τ/(2d₊)`;
- `η = s₁/(E − 1)`, `m = (1+ε)τ`, `r = d₊/d₋`.

Then:
- (i) the ramp holds at `d₊`;
- (ii) if `A log(2(1+ε)r + 1) < (2ε + ε²)L`, then `ρ(m/d₋) < nm²/2`.

Consequently, with `L = (1+δ) log p`, fixed `A` and fixed `r`, the design-free log penalty selects `S` simultaneously over the whole class with probability tending to one. The same holds whenever `log r = o(log p)`.

*Proof.*
- (i) `s₁/η = E − 1`, so `ρ(s₁) = A log E = L`. The ramp slope `L/s₁ = nτd₊` is exactly the one BS4 requires. Apply BS8.
- (ii) `m/(d₋η) = 2(1+ε) r (E − 1)`. Since `E ≥ 1`,
  `1 + 2(1+ε)r(E − 1) ≤ (2(1+ε)r + 1)E`,
  so `ρ(m/d₋) ≤ A log(2(1+ε)r + 1) + L < (2ε+ε²)L + L = (1+ε)²L = nm²/2`.
- For the asymptotic claim, `(2ε+ε²)(1+δ) log p → ∞` while `A log(2(1+ε)r + 1)` stays bounded. ∎

**Reading.**
- Over the range of scales that matters, the log penalty is an `L0` penalty whose level moves by `A log(d₊/d₋)` when the scale changes by `d₊/d₋`.
- Bounded-class invariance survives because the gap between the null level `nτ²/2 = (1+δ) log p` and the signal level `(1+ε)² nτ²/2` grows like `log p`.
- This is consistent with DI10: as `d₊/d₋ → ∞` at fixed `p`, the window closes.

## 5. Scope and what this does not settle

- Selection is by the **global minimizer** of each coordinate problem, not by an EM trajectory. The design is orthogonal.
- The level `η` is **fixed externally**: it depends on `(n, p, δ, d₊)` and on the known noise level, through the universal threshold. This answers C16c for a fixed design-free prior. It does **not** solve the endogenous learning of the level, which RQ10b requires.
- DI16 shows that the design-free Gamma EM started at `(0, p/c)` fails for unbounded scales. Whether an EM learning `η` (equivalently `H`) stays inside the BS9 window over bounded classes is open (C16e below).
- C16c is therefore split:
  - C16c-fixed: proved here (BS7, BS9);
  - C16c-learned: open.

## 6. Literature

- The universal threshold and the Gaussian max event are those of SF9 (Donoho–Johnstone type).
- The `L0`-type level `√(2nσ² log(1/p*(0)))` of the spike-and-slab LASSO global mode (Moran–Ročková–George 2019, Prop. 4–5, via the Bai–Ročková–George review) plays the same role as the level `nτ²/2` here.
- Not found in the sources reviewed:
  - the dual statement BS2(c), zero tangent weight for invariant penalties;
  - the bounded-class window BS6–BS9 for design-free penalties.
- The literature search for this note was limited to the sources registered for #32, so this is a candidate contribution, not an established novelty.

## 7. Numerical illustration

Script: `experiments/sim_bounded_scale_selection.py`; output: `experiments/results_bounded_scale_selection.json`.

**Setup.**
- Seed 20261216, R = 300.
- `n = 200`, `|S| = 5`, `δ = 0.1`, `ε = 0.5`, `A = 2`.
- Signals at `1.05·(2+ε)τ`.
- Class `[1, r]`.

**Exact test.** For a nondecreasing `ρ`, the selected set equals `S` for every scale vector of the class iff every null satisfies `|z_j| ≤ T(ρ_{d₊})` and every signal satisfies `|z_j| > T(ρ_{d₋})` (by BS3). The thresholds `T` are computed numerically.

**Frequency of simultaneous correct selection over the class:**

| p | r = 1 | r = 10 | r = 100 | r = 10⁴ | window (BS9) holds for r ≤ |
|---|---|---|---|---|---|
| log, class-tuned η: 100 | 0.963 | 0.963 | 0.950 | 0.467 | 1 |
| 1000 | 0.980 | 0.980 | 0.980 | 0.960 | 10 |
| 10000 | 0.970 | 0.970 | 0.970 | 0.967 | 100 |
| 30000 | 0.987 | 0.987 | 0.987 | 0.987 | 100 |

**Comparators (every p).**
- LASSO at level `nτ`: 0.86–0.96 at `r = 1` and 0 for `r ≥ 10`.
- Log penalty tuned at `d₊ = 1`: at most 0.05 for `r ≥ 10`.
- `L0` at level `n((1+ε/2)τ)²/2`: 1.

**Remarks.**
- Most failures of the class-tuned log penalty are null false positives, explained by the noise event `max |ω_j| > τ`. That event has frequency 0.04–0.14 at these `p`. Its probability tends to 0 only slowly, at rate `p^{-δ}` up to logarithmic factors.
- The window of BS9 is sufficient, not necessary. Success also occurs in cells where it fails (for example `p = 1000`, `r = 10⁴`).
- Finite simulations do not establish consistency.
