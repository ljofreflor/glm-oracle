# Inverse prior design: singular Laplace transforms, boundary atoms and emergent spike-and-slab

Issue: glm-oracle #22. LeanWiki: #23 (`Analysis.LaplaceTransform.InverseWeight`, merged `2239c30`), #24 (`Analysis.LaplaceTransform.SingularPenalty`, merged `427c2cf`). Research question: `QUESTION.md`, RQ1, RQ8, RQ9 and RQ10, read as one inverse problem.

Status labels follow `research/THEOREMS.md`:
- **[F]** formally verified (LeanWiki PR merged; cited by SHA in `THEOREMS.md`);
- **[A]** analytic proof given here;
- **[C]** classical result, cited;
- **[H]** heuristic;
- **[N]** numerical.

The document does not assume that the target prior is spike-and-slab. It asks which structure follows from the requirements, and it separates three objects that earlier notes sometimes conflated:

1. the **rate law** `π` on `[0, ∞]`;
2. its **size-biased** version `ν(dλ) = λ π(dλ)` on `(0, ∞)`, whose Laplace transform is the marginal density of `|β|`;
3. the **coefficient law**: the law of `β` itself.

## 0. Setting and notation

- `β | λ ~ Laplace(λ)`, with density `(λ/2) e^{−λ|β|}`.
- `λ ~ π`, a finite measure on `[0, ∞)`. Section 3 adds the boundary point `λ = ∞`, with `Laplace(∞) := δ₀`.
- `t = |β| ≥ 0`.

**Laplace moments.**
- `m_k(t) = ∫ λ^k e^{−λt} π(dλ)` and `L(t) = m₀(t)`, the Laplace transform of `π`.
- On the continuous part, the marginal density of `β` is `f(β) = m₁(|β|)/2`.
- `m₁` is the Laplace transform of the size-biased measure `ν(dλ) = λπ(dλ)`.

**Penalty and EM weight.**
- `ρ(t) = −log m₁(t)`, up to an additive constant. When `m₁(0+) = E_π λ < ∞` we normalize so that `ρ(0) = 0`.
- `w(t) = E[λ | |β| = t] = m₂(t)/m₁(t) = −L″(t)/L′(t) = ρ′(t)`.
- `w` is the weight of the exact EM (or MM) step for the penalty `ρ`.

**Sequence model.** The working model for risk and oracle statements is `z_j = β_j + ε_j/√n`, with `ε_j ~ N(0,1)`, `j = 1, …, p`, `S = supp β`, `s = |S|`, `b₀ = min_S |β_j|` and `τ = √(2 log p/n)`.

**Oracle constraints.** A weighted soft-threshold step with weight `w(|z_j|)` kills coordinate `j` iff `n|z_j| ≤ w(|z_j|)`. Its bias on a kept coordinate is `w(|z_j|)/n`. Hence:
- exact selection of the null coordinates needs `w(r) ≥ A := nτ` for `r ≤ τ`;
- efficiency on `S` (bias `o(n^{−1/2})`) needs `w(d) ≤ B` with `B = o(√n)` for `d ≥ b₀ − τ`.

## 1. The inverse Laplace characterization

### 1.1 Uniqueness up to scale [F]

**Theorem I1.** Let `π, π'` be finite measures on `[0, ∞)` that charge `(0, ∞)`. If `w_π = w_{π'}` on `(0, ∞)`, then there is a constant `C > 0` with:
- `m₁^π = C m₁^{π'}` on `(0, ∞)`;
- `π|_{(0,∞)} = C π'|_{(0,∞)}`.

*Proof.*
1. Differentiation under the integral is justified for `t > 0` by the exponential moment bound. It gives `m_k′ = −m_{k+1}`, hence `m₁′ = −w m₁`.
2. The ratio `m₁^π/m₁^{π'}` therefore has zero derivative on `(0, ∞)`, so it is a constant `C` by the mean-value theorem.
3. `m₁` is the Laplace transform of `ν = λπ`. Evaluated at `t = n+1`, it is the Laplace transform at integers `n` of the finite measure `λe^{−λ}π(dλ)`. A finite measure on `[0,∞)` is determined by its Laplace transform at the integers.
4. Hence `λe^{−λ}π = C λe^{−λ}π'`. Dividing by the density `λe^{−λ}`, which is positive on `(0, ∞)`, gives the claim. ∎

Lean: `exists_lapMom_one_eq_mul_of_emWeight_eq` and `restrict_Ioi_eq_smul_of_emWeight_eq` in `LeanWikiLib.Analysis.LaplaceTransform.InverseWeight` (via Tau Ceti `Measure.ext_of_forall_laplaceTransform_natCast_eq`).

**Consequence.** The EM weight determines the rate law on `(0, ∞)` up to one positive scalar, and nothing else.

### 1.2 The free parameter is a boundary atom [F]

`w` cannot see two masses:
- the mass at `λ = 0`, because the factor `λ` kills it in `ν`;
- the mass at `λ = ∞`, because `e^{−∞·t} = 0` for `t > 0`.

The mass at `λ = 0` corresponds to an improper flat component of `β`. It is excluded below (`π{0} = 0`).

The mass at `λ = ∞` is a point mass of `β` at `0`. Compactify the rate space to `(0, ∞]` and put
`L̄(t) = ∫_{(0,∞)} e^{−λt}π(dλ) + ω 1{t = 0}`, where `ω = π({∞})`.

**Proposition I2.**
- `L̄(0+) = L̄(0) − ω`: the boundary atom is exactly the jump of the extended Laplace transform at `0`.
- For `t > 0`, `−L̄″/L̄′ = w`.
- Two probability laws `π = π_c + ωδ_∞` and `π' = π'_c + ω'δ_∞` with `π_c{0} = π'_c{0} = 0` have the same `w` on `(0, ∞)` iff `π_c = Cπ'_c` for some `C > 0`. In that case `ω = 1 − C π'_c(0,∞)`.

*Proof.* `L̄ = L` on `(0,∞)`, and `L` is continuous on `[0,∞)`. Theorem I1 gives `π_c = Cπ'_c`, and the total mass is 1. ∎

Lean: `tendsto_extLaplace_nhdsGT_zero`, `extWeight_eq_emWeight` and `extLaw_classification`.

**Normalization.** Let `I = ∫₀^∞ E(t) dt`, where `E` is any positive solution of `E′ = −wE`. By Tonelli and `∫₀^∞ λe^{−λt}dt = 1`,

`π((0, ∞)) = ∫₀^∞ m₁(t) dt` (Lean: `integral_Ioi_zero_lapMom_one`).

So the set of probability rate laws with EM weight `w` is the one-parameter family

  `π_C = C π₁ + (1 − C I) δ_∞`, with `0 < C ≤ 1/I`,

where `π₁` is the law with `m₁ = E`. It is a segment, from the pure slab (`C = 1/I`) to spike-and-slab laws with any spike weight `ω = 1 − CI ∈ [0, 1)`.

**Reading.** The weight `w` and every estimator built from `w` alone are blind to the spike weight. Section 3 develops the consequences.

### 1.3 Admissibility: necessary and sufficient [F]

**Theorem I3.** A function `w : (0, ∞) → ℝ` is the EM weight of a finite law charging `(0, ∞)` iff there is a function `E` on `(0, ∞)` that is:
- positive;
- completely monotone (`(−1)^k E^{(k)} ≥ 0` for all `k`);
- integrable on `(0, ∞)`;
- a solution of `E′ = −wE`.

*Proof.*

(⇒)
1. Take `E = m₁`. It is the Laplace transform of `λπ(dλ)`, hence completely monotone; this is the representation direction, packaged in Tau Ceti `RepresentsLaplaceOnIoi.isCompletelyMonotoneOnIoi`.
2. It is positive because `π` charges `(0, ∞)`.
3. Its integral is `π((0, ∞)) < ∞`.

(⇐)
1. Bernstein's theorem on the open half-line (Tau Ceti `exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`) gives a measure `σ` on `[0,∞)` with `E(t) = ∫ e^{−λt}σ(dλ)` for `t > 0`.
2. Integrability of `E` forces `σ{0} = 0`, since otherwise `E ≥ σ{0} > 0` on `(0,∞)`.
3. Put `π = λ⁻¹σ`. By Tonelli, `π([0,∞)) = ∫ λ⁻¹ σ(dλ) = ∫₀^∞ E < ∞`, and `m₁^π = E`.
4. `w = −E′/E = m₂/m₁` by uniqueness of derivatives. ∎

Lean: `isCompletelyMonotoneOnIoi_lapMom_one`, `integrableOn_lapMom_one`, `exists_lapMom_one_eq_of_completelyMonotone` and `emWeight_admissible_iff`. Merged at LeanWiki `2239c30` (PR #25).

**Regularity: necessary vs removable (answer to §16).**

Necessary:
- `E = exp(−∫ w)` must be completely monotone on `(0, ∞)`. In particular `w` is nonincreasing; that is the first level of the hierarchy, `w′ = −Var ≤ 0`, proved in Lean as `emWeight_deriv_nonpos`.
- `∫₀^∞ E < ∞` must hold, i.e. `π((0,∞)) < ∞`.

Removable:
- Finiteness of `w(0+)`, i.e. `E_π λ < ∞`. Not needed: `w(0+) = ∞` is allowed (heavy-tailed `ν`, e.g. horseshoe-type rate laws).
- Continuity of `L` at `0`. Not needed: the jump is the spike atom (§1.2).
- Differentiability at `0`, and any growth condition on `w` at `∞`. Not needed.
- Integrability of `ν` at infinity. Not needed.

`w(∞) := lim w(t)` exists, because `w` is nonincreasing and `w ≥ 0`. It equals `inf supp ν`.

### 1.4 The differential hierarchy and exponential tilting [A]

For `t > 0` let `ν_t(dλ) ∝ e^{−λt} ν(dλ)` be the tilted size-biased law. Its cumulants are `κ_j(t)`. Then

  `w(t) = E_{ν_t}[λ]`, `w′(t) = −Var_{ν_t}(λ)`, and `w^{(k)}(t) = (−1)^k κ_{k+1}(t)`.

*Proof.* `log m₁(t) = log ∫ e^{−λt} ν(dλ)` is the cumulant generating function of `ν_{t₀}`, evaluated at `−(t − t₀)` and shifted by a constant. ∎

The tilts form a semigroup: `(ν_s)_t = ν_{s+t}`.

The **Bernstein condition** (`w` completely monotone, i.e. `(−1)^k w^{(k)} ≥ 0`) says that every tilt has cumulants alternating in the stated sign pattern.

**Proposition I4 [C].** `w` is completely monotone on `(t₀, ∞)` iff the probability law `ν_{t₀}` is infinitely divisible.

This is the classical characterization of infinitely divisible laws on `ℝ₊`:
- `ω(s) = e^{−φ(s)}` with `φ(0) = 0` is the Laplace transform of an infinitely divisible law iff `φ′` is completely monotone (Feller, Vol. II, §XIII.7; Steutel & van Harn 2004, Ch. III);
- here `φ(s) = ρ(t₀ + s) − ρ(t₀)` and `φ′ = w(t₀ + ·)`.

**Counterexample I5 [A]: Bernstein is sufficient, not necessary.**
1. Take `ν = (1−q)δ_L + qδ_M` with `0 < L < M`. It is admissible: `E = m₁` is a positive combination of exponentials.
2. Every tilt `ν_t` is a non-degenerate two-point law.
3. A non-degenerate law with bounded support is never infinitely divisible.
4. Hence `w` is not completely monotone on any `(t₀, ∞)`.

Explicitly, `w″(t) = κ₃(t) = (M−L)³ q_t(1−q_t)(1 − 2q_t)`, where `q_t` is the tilted weight of `M`. It is negative whenever `q_t > 1/2`.

The two-point law is the prototype oracle-feasible law (§5), so restricting to the Bernstein class would exclude the relevant extreme points.

## 2. Three objects, and what each can see

| Object | Determined by `w`? | Sees a spike `ω δ_∞`? |
|---|---|---|
| `w`, `ρ` on `(0,∞)`; one-step, Lebesgue-MAP and Lebesgue-EM estimators | — | no |
| Size-biased `ν` | up to scale | no |
| Rate law `π` on `(0,∞]` | up to the segment `π_C` | yes, via `ω = 1 − CI` |
| Coefficient law of `β` | no | yes |
| Marginal law of `z` (sequence model) | no | yes (§6, identifiable) |

**Spike invisibility (S1) [A].** Under `β ~ ωδ₀ + (1−ω)∫ Laplace(λ) G(dλ)`:
1. For `t > 0`, `E[λ | |β| = t] = w_G(t)` does not depend on `ω`.
2. The Lebesgue density of the absolutely continuous part is `(1−ω) m₁^G/2`. Hence `−log` of it is `ρ_G − log(1−ω)`, so every Lebesgue-penalized estimator (MAP, LLA, one-step, EM in `β` with Lebesgue `β`-density) is independent of `ω`.

**Absorbing zeros (S2) [A].** In the latent-rate EM on `(0,∞]`, a coordinate with `β_j = 0` has posterior `P(λ_j = ∞ | β_j = 0) = 1`, because the slab gives `{0}` probability zero. So `E[λ_j | β_j = 0] = ∞` and the next weighted-LASSO step keeps `β_j = 0` forever.

The latent-rate EM therefore cannot reactivate a coordinate. A reactivating algorithm must leave the latent-rate formulation:
- either an ECME step that maximizes the actual marginal likelihood in `β_j` (comparing `ω φ_n(z_j)` with `(1−ω) f_slab(z_j)`);
- or a Lebesgue-density step, where `w(0+) < ∞` (Gamma: `w(0) = (a+1)H`).

## 3. Jumps, L0 + L1 limits and the inverse-size-weighting obstruction

Normalize size-biased laws to probabilities, so that `ρ(0) = 0` and `e^{−ρ(t)} = ∫ e^{−λt} ν(dλ)`.

### 3.1 The L0 + L1 limit (J1) [A]

Let `ν_M = (1−ω)δ_L + ωδ_M` with `0 < ω < 1` fixed. Then:
- `ρ_M(t) = −log((1−ω)e^{−Lt} + ωe^{−Mt})`;
- as `M → ∞`, `ρ_M(t) → κ·1{t>0} + Lt` for every `t ≥ 0`, with `κ = −log(1−ω)`.

The convergence is monotone in `M`, so it is also a Γ-limit: for penalized objectives `F_M(β) = ½n(z−β)² + ρ_M(|β|)`, minimizers of `F_M` accumulate at minimizers of the L0 + L1 objective.

The proof is pointwise convergence plus monotonicity in `M`. Lean (`SingularPenalty` @ `427c2cf`): `tendsto_tpPenalty`, `isMin_of_monotone_tendsto` and `isMin_L0L1_of_tendsto`.

### 3.2 General representation and converse (J2) [A]

**Representation.** If `ν_c` is any normalized size-biased law, then `ν_M = (1−ω)ν_c + ωδ_M` gives `ρ_M → κ 1{t>0} + ρ_c(t)` with `κ = −log(1−ω)`.

**Converse.** Suppose normalized `ν_n` have penalties `ρ_n → ρ` pointwise on `(0,∞)` and `ρ(0+) = κ > 0`. Then:
1. A vague limit `ν` (a sub-probability on `[0,∞)`) satisfies `∫ e^{−λt}ν(dλ) = e^{−ρ(t)}`.
2. Letting `t ↓ 0`, `ν([0,∞)) = e^{−κ}`.
3. Mass `ω = 1 − e^{−κ}` of `ν_n` escapes to `λ = ∞`.

So an activation jump in the penalty is equivalent to the escape of size-biased mass to infinite rate.

### 3.3 The inverse-size-weighting obstruction (J3) [A]

The rate laws of J1 are `π_M ∝ λ⁻¹ ν_M`. Hence

  `π_M({M}) = (ω/M) / ((1−ω)/L + ω/M) → 0`, so `π_M ⇒ δ_L`.

More generally, if `π_n = λ⁻¹ν_n / Z_n` with `Z_n = ∫ λ⁻¹ ν_n` bounded below, then `π_n(λ > R) ≤ ν_n(λ > R)/(R Z_n)` (Lean: `invSize_tail_le` @ `427c2cf`). The rate laws are tight.

**The L0 jump emerges without any probabilistic spike.** The limiting rate law is a pure Laplace law, yet the limiting penalty is L0 + L1. The limit of the penalties is not the penalty of the limiting prior. Mass escaping in `ν` is invisible in `π` after inverse size weighting.

### 3.4 Dichotomy (J4) [A]

Let `π_n` be rate laws with penalties `ρ_n` normalized at `0`.

**(a) Finite jump.** If `ρ_n(t) → ρ(t)` on `(0,∞)` with `0 < ρ(0+) < ∞`, and the non-escaping part of `ν_n` has `∫ λ⁻¹ ν_n` bounded below, then `π_n` is tight (Lean (`SingularPenalty` @ `427c2cf`): `invSize_tail_le`). The limit coefficient law has no atom at `0`.

**(b) Genuine spike.** Conversely, suppose rate laws `π_n` of mass `≤ 1` put mass `≥ ω > 0` at rates `> M_n → ∞`. Since `λe^{−tλ} ≤ e^{−1}/t` and `∫ λ dπ_n ≥ M_n ω`,

  `e^{−ρ_n(t)} = ∫ λ e^{−tλ} dπ_n / ∫ λ dπ_n ≤ e^{−1}/(t M_n ω) → 0`,

so `ρ_n(t) → ∞` for every `t > 0`. No condition on the rest of `π_n` is needed. Lean (`SingularPenalty` @ `427c2cf`): `sizeBiased_laplace_le`, `tendsto_penalty_atTop_of_escape`.

Under the Lebesgue reference measure, a genuine spike is an infinite activation cost.

### 3.5 Mixed reference measure (J5) [A]

For `β ~ ωδ₀ + (1−ω)∫ Laplace(λ)G(dλ)`, the density with respect to `ζ_h = δ₀ + h⁻¹ Leb` is:
- `ω` at `0`;
- `h(1−ω) m₁^G(|β|)/2` off `0`.

The activation jump of `−log density` is

  `κ_h = log( 2ω / (h(1−ω) E_G λ) )`.

It depends on the unit `h` and can have either sign. The spike weight `ω` produces a finite, interpretable L0 cost only relative to an externally chosen length scale. The natural affine-invariant choice of `h` is the noise scale `1/√n`.

### 3.6 Answer: can L0 emerge without a probabilistic spike?

Yes, as a limit of penalties (J1–J3). The limit is not the penalty of any prior with respect to Lebesgue measure: by monotone convergence `m₁(0+) = ∫ λ π(dλ) = m₁(0)` in `[0, ∞]`, so the Lebesgue-density penalty of a single prior never jumps at `0` (and when `E_πλ < ∞` it is Lipschitz near `0` with constant `w(0+)`).

## 4. The Gamma–Exponential benchmark

`π = Gamma(a, rate 1/H)`, with `a ≥ 0` (`a = 0` improper):
- `m₁(t) ∝ (t + 1/H)^{−(a+1)}`;
- `w(t) = (a+1)/(t + 1/H)`;
- `ρ(t) = (a+1) log(1 + Ht)`.

| ID | Statement | Status |
|---|---|---|
| G1 | `w(r)/w(d) < d/r` for `0 < r < d`, since `(d+u)/(r+u) < d/r` iff `r < d` | [A]; Lean `gammaWeight_ratio_lt` |
| G2 | `w(0)/w(d) = 1 + Hd`: at exact zeros the ratio is unbounded in `H` | [A]; `gammaWeight_zero_div` |
| G3 | No jump in any limit: for `0 < t ≤ t₀` and `a ≥ 0`, `ρ(t) ≤ (t/t₀) ρ(t₀) e^{ρ(t₀)}`. So if `ρ_n(t₀)` is bounded, every pointwise limit is continuous at `0`. | [A]; `gamma_limit_no_jump` |
| G4 | Rescaled L0: `ρ(t)/((a+1) log H) → 1{t>0}` as `H → ∞` | [A]; `tendsto_gammaPenalty_rescaled` |
| G5 | One-step from a dense pilot: kill (`w(τ) ≥ nτ`) and G1 force `w(d) > nτ²/d`. Bias `o(n^{−1/2})` then needs `d ≫ √n τ² = 2 log p/√n`. | [A]; `gamma_oneStep_gap` |

Proof of G3: `log(1+x) ≤ x` and `e^y − 1 ≤ y e^y` give `ρ(t) ≤ (a+1)Ht = (t/t₀)(a+1)(e^{ρ(t₀)/(a+1)} − 1) ≤ (t/t₀) ρ(t₀) e^{ρ(t₀)}`.

**Comparison with general laws.**
- Two-point laws satisfy both constraints with `d = (1+δ)r` for every `δ > 0` (formal: `OracleLasso.PriorFeasibility.admissible_nonempty` @ `fa890bf`). So one-step selection plus efficiency is achievable with `b₀ ≥ (2+δ)τ`, i.e. order `√(log p/n)`, instead of the Gamma `log p/√n`.
- This is a **benchmark**: the two-point law is calibrated to `(n, p)`, not learned.
- The iterated Gamma EM escapes G5 through G2, because noise coordinates are exactly zero after the first step. That is why H4 (`b₀ ≫ √(log p/n)`) holds for the iterated algorithm.

**Gamma region.** By H3 (`p − (a+1)s ≤ cH ≤ p`), the oracle window is set by `c` and `a` jointly. Estimating both by joint MAP is ill-posed (T7: unbounded in `c`, and in `a` for free `a`). Gamma therefore has one externally specified scale (`c`, or the window), and G4 shows that its L0 behaviour lives only at scale `(a+1) log H ≈ log p`.

## 5. The variational problem

### 5.1 The oracle-feasible set is convex and finite-dimensional (V1, V2) [A]

`w(r) ≥ A` iff `∫ (λ − A) λ e^{−λr} π(dλ) ≥ 0`. This is linear in `π`, and similarly for `w(d) ≤ B`.

Because `w` is nonincreasing (§1.3), the infinitely many constraints `w(r) ≥ A` for all `r ≤ τ`, and `w(d) ≤ B` for all `d ≥ D`, reduce to the two linear moment constraints

  `∫ (λ − A) λ e^{−λτ} dπ ≥ 0` and `∫ (B − λ) λ e^{−λD} dπ ≥ 0`.

The feasible set `𝓕(A, B, τ, D)` of probability laws on `[0,∞]` is convex. It is closed under mixtures and invariant under adding or removing the boundary atom, since the atom at `∞` contributes `0` to both integrals.

### 5.2 Extreme points have at most three atoms (V3) [A]

Extreme points of the set of probability measures satisfying two linear moment inequalities are supported on at most three points. This is Winkler's theorem (Winkler 1988, *Math. Oper. Res.* 13:581–587, DOI 10.1287/moor.13.4.581): extreme points of a moment set with `k` constraints have at most `k + 1` support points.

Consequences:
- A linear objective (Bayes risk of a fixed estimator; posterior-probability losses) attains its optimum on `𝓕` at a law with at most three atoms. Finite-support optimal measures are justified for linear objectives.
- For the concave log-marginal-likelihood (NPMLE), Lindsay's theorem gives at most `p` atoms (§6).
- The two-point law of `PriorFeasibility` is such an extreme point.

### 5.3 Is a singular component necessary? (V4, V5) [A]

**V4.** For every estimator that depends on the prior only through `w` or through the Lebesgue density (one-step, Lebesgue-MAP, Lebesgue-EM, the weighted-LASSO EM of this project), the spike is never necessary:
- `π_C` gives the same estimator for every `C` (§1.2);
- every oracle property achieved with a spike is achieved by its slab alone.

**V5.** For estimators that are posterior-probability rules, the spike is necessary for exact zeros:
- the Bayes rule for Hamming loss on the support (`include j` iff `P(β_j ≠ 0 | z) > 1/2`);
- the posterior median.

With an absolutely continuous prior, `P(β_j = 0 | z) = 0`. The posterior median vanishes only on a Lebesgue-null set of data. A positive `ω` turns both into thresholding rules (Johnstone & Silverman 2004).

**Answer.** "Is spike-and-slab optimal?" has no estimator-free answer: **one estimator per risk**.
- For the penalized, EM-based estimators studied here, the optimizer over `𝓕` can always be taken spike-free.
- For selection by posterior probabilities, the singular component is forced by the loss, not by the prior class.

### 5.4 Activation cost scale [H]

Write a penalized rule with jump `κ` as L0 + L1. In the sequence model it kills `|z| ≤ √(2κ/n)` approximately, which matches the universal threshold when `κ = log p`. This is the risk-inflation calibration (Foster & George 1994).

So an oracle-optimal jump must diverge like `log p`, which by J2 means escaping size-biased mass `ω_n = 1 − p^{−1}` in the penalty representation. In the mixed-reference representation J5 with `h = n^{−1/2}`, it means a spike weight with `ω/(1−ω) ≍ p · E_G λ /(2√n)`, up to constants. That is the familiar `ω ≈ 1 − s/p` order only when the slab scale is calibrated jointly.

This is heuristic: it identifies the scale, not a theorem.

## 6. NPMLE on the compactified rate space

The kernel of the sequence model, with `σ = n^{−1/2}`, is

  `K(z, λ) = ∫ φ_σ(z − β) (λ/2) e^{−λ|β|} dβ = (λ/2) e^{λ²σ²/2} [e^{−λz} Φ(z/σ − λσ) + e^{λz} Φ(−z/σ − λσ)]`,

with `K(z, ∞) = φ_σ(z)` and `K(z, 0) = 0`.

**N1 (existence, support) [A].**
- `λ ↦ K(z, λ)` is continuous on the compact space `[0, ∞]`: as `λ → ∞`, `Laplace(λ) ⇒ δ₀`; as `λ → 0`, `K → 0` uniformly in `z`.
- By Lindsay (1983), the NPMLE `π̂ = argmax Σ_j log ∫ K(z_j, λ) π(dλ)` exists, is supported on at most `p` points, and never charges `λ = 0`.
- The boundary atom `π̂({∞})` is part of the estimate.

**N2 (identifiability) [A].**
- The Fourier transform of the `z`-marginal is `φ̂_σ(ξ) ∫_{(0,∞]} λ²/(λ² + ξ²) π(dλ)`, with value `1` at `λ = ∞`.
- `φ̂_σ` never vanishes, so the marginal determines `g(s) = ∫ (1 + s u)⁻¹ π̃(du)` for `s = ξ² ≥ 0`, where `π̃` is the image of `π` under `u = λ^{−2} ∈ [0, ∞)` and `λ = ∞ ↦ u = 0`.
- `g` extends analytically off `(−∞, 0]`, and the Stieltjes inversion formula (Widder 1941, Ch. VIII) recovers `π̃`.
- Hence `π` on `(0,∞]`, including `ω`, is identifiable from the marginal of `z` when `σ` is known. This contrasts with §1.2: the spike weight is invisible to `w` but visible to the marginal likelihood.

**N3 (boundary test) [A].** Lindsay's gradient characterization says `π̂` is the NPMLE iff `D(λ) = p⁻¹ Σ_j K(z_j, λ)/f_π̂(z_j) ≤ 1` on `[0,∞]`, with equality on `supp π̂`. Therefore:
- a spike-free candidate is optimal only if `D(∞) = p⁻¹ Σ_j φ_σ(z_j)/f_π̂(z_j) ≤ 1`;
- `D(∞) > 1` certifies that the NPMLE charges `λ = ∞`.

**Learning to oracle [N, open].** Whether `π̂` lands in `𝓕(nτ, o(√n), τ, D)` is not proved. See §8 and `experiments/sim_npmle_boundary.py`.

## 7. Affine invariance

Under `β ↦ sβ` the rates transform as `λ ↦ λ/s`. Then `w ↦ w(·/s)/s`, `ρ ↦ ρ(·/s)` up to constants, and the oracle constraints transform covariantly (`A, B ↦ A/s, B/s`; `τ, D ↦ sτ, sD`).

The boundary atom is invariant: `∞/s = ∞`. The jump `κ` of J1–J3 is scale-free. The jump `κ_h` of J5 is not, unless `h` scales with `s`.

Per-coordinate standardization (`λ_j = s_j r_j`, RQ10) is therefore compatible with every result above, provided the reference length is the noise scale of each coordinate.

## 8. Numerics [N]

`experiments/sim_npmle_boundary.py` (seed `20261212`) fits the NPMLE of §6 by fixed-grid EM on the mixing weights. The grid is `K` geometric rates on `[0.1, 100/σ]` plus the atom `λ = ∞`. Every fit reaches a Lindsay gradient `max D ≤ 1 + 10⁻⁴`.

Setting: `n = 400`, `p ∈ {500, 2000}`, `s ∈ {5, 25}`, signals `±b₀` with `b₀ = cτ`, `c ∈ {2, 3, 4}`, and 10 replicates per cell. The kernel formula was checked against numerical quadrature to 12 digits. Raw output: `experiments/results_npmle_boundary.json`.

Three rules are compared:
- **PIP**: include `j` iff `P(λ_j < ∞ | z_j) > 1/2`. It uses the exact spike.
- **ePIP**: count rates `≥ 10/σ` as null.
- **LMAP**: Lebesgue-MAP with the learned finite-rate penalty `−log m₁`. It is blind to the spike (S1).

| Quantity (range over the 12 main cells) | Value |
|---|---|
| Boundary mass `π̂({∞})` | 0.08–0.13 (true null fraction 0.95–0.998) |
| Near-boundary mass `π̂(λ ≥ 10/σ)` | 0.71–0.83 |
| Log-likelihood gain of the atom at `∞` over the same grid without it | 0.002–0.010 nats (total, not per observation) |
| Hamming errors, PIP | `p − s` in every cell (selects everything) |
| Hamming errors, ePIP | 0.9–200.7 (unstable) |
| Hamming errors, LMAP | 0.0–0.1 (exact selection) |
| `w_π̂(0+)/(nτ)` | 15–19 |
| `w_π̂(τ)/(nτ)` | 0.02–0.08 |
| `w_π̂(b₀ − τ)/√n` | 0.08–0.28, decreasing in `c` |

Grid refinement (`K = 20, 40, 80`) moves the boundary mass from `0.19 → 0.10 → 0.06` (`p = 2000, s = 25, c = 3`) and from `0.16 → 0.10 → 0.05` (`p = 2000, s = 5, c = 2`). The mass goes to large finite rates, and LMAP is unchanged.

**Findings.**
1. **The spike weight is weakly identified in finite samples (N4).** N2 identifies `ω` only in the limit. At `n = 400` the likelihood cannot tell `δ_∞` from `Laplace(λ)` with `λσ ≫ 1`. The fitted `π̂({∞})` is an artifact of the grid and is not an estimate of `1 − s/p`.
2. **Rules that depend on `ω` inherit this instability.** PIP and ePIP do; the spike-blind LMAP rule does not. This is the empirical face of V4/V5: the learned prior supports exact selection through its penalty, not through its spike.
3. **The learned weight kills through `w(0+)`, not through `w(τ)`.** The one-step constraint from a dense pilot (`w(τ) ≥ nτ`, §0) fails by a factor of 12–50. The constraint at exact zeros (`w(0+) ≥ nτ`) holds with a margin of 15–19. This is the G2 mechanism, `w(0)/w(d) = 1 + Hd`, for a nonparametric prior. The oracle constraints relevant to MAP or EM from exact zeros are therefore `w(0+) ≥ nτ` and `w(b₀ − τ) = o(√n)`, not the dense-pilot pair.
4. **Efficiency is not yet visible at `n = 400`.** The bias is 0.08–0.28 standard errors and shrinks with `c`.

## 9. Answers to the §16 questions (current state)

1. **Necessary regularity.** `exp(−∫w)` must be completely monotone and integrable on `(0,∞)` (Theorem I3).
2. **Removable regularity.** Removable: finiteness of `w(0+)`, continuity of `L` at `0` (the jump is the spike), differentiability at `0`, and growth conditions at `∞`.
3. **Inverse theorem.** Theorem I3, plus the segment `π_C` of §1.2.
4. **Singular component necessary?** Not for `w`-based or Lebesgue-penalized estimators (V4). Necessary for posterior-probability rules (V5).
5. **L0 without a probabilistic spike?** Yes, as a limit of penalties (J1, J3). It is not the penalty of a Lebesgue-density prior.
6. **Atom at infinity.** The rate law develops an atom at `∞` exactly when rate mass of `π`, not just of `ν`, escapes. In the penalty this appears as `ρ → ∞` on `(0,∞)` under Lebesgue reference (J4b), or as the finite jump `κ_h` under a mixed reference (J5).
7. **Variational functional.** For the oracle problem: the risk of the chosen estimator, linear in `π` for Bayes risks, over the convex set `𝓕` of two linear moment constraints (V1–V2). For learning: the marginal log-likelihood over `(0,∞]` (§6).
8. **Does the optimum exist?** Yes, for the NPMLE (N1). For linear risks it exists on a compactified `𝓕` if the risk is lower semicontinuous. This is not checked for every risk.
9. **Finite-support optimal measures?** Yes, at most three atoms for linear objectives (V3) and at most `p` for the NPMLE (N1).
10. **Can the optimal prior be estimated?** The NPMLE is identifiable in the limit (N2), but its spike weight is weakly identified at realistic `n` (§8, N4). The learned finite-rate penalty gives exact selection numerically. Whether it satisfies the oracle constraints is open.
11. **External hyperparameters.**
    - Gamma: one window scale (`c`).
    - Oracle-feasible laws: `(A, B, τ, D)` are dimension-calibrated.
    - NPMLE: none, beyond the grid, which is a numerical device, and the known noise level `σ`.
12. **Comparison with Gamma.** Gamma has no jump in any limit (G3), L0 only after rescaling by `log H` (G4), and a one-step beta-min gap (G5), which the iterated EM avoids through exact zeros (G2).
13. **Beta-min.** One-step selection plus efficiency improves from `log p/√n` (Gamma, dense pilot) to `√(log p/n)` (two-point benchmark), for a calibrated, not learned, law.
14. **Affine invariance.** Yes, with the noise-scale reference length (§7).
15. **Does the actual EM achieve the oracle?** For Gamma, under H3–H5 (formal). For the latent-rate EM with a spike, zeros are absorbing (S2), so ECME is needed. For NPMLE-driven EM, open.
16. **Formally verified.** I1–I3, `w′ ≤ 0`, J1, J3, J4 and G1–G5 at LeanWiki `2239c30` (`InverseWeight`) and `427c2cf` (`SingularPenalty`); see `THEOREMS.md`. Everything else here is analytic, classical or numerical.
17. **Smallest unresolved obstacle.** A learning-to-feasibility theorem in the exact-zero form suggested by §8: with probability → 1, the NPMLE satisfies `w_π̂(0+) ≥ (1+δ)nτ` and `w_π̂(b₀ − τ) = o(√n)`. Equivalently: a lower bound on the size-biased tilted mean `E_{ν̂_0}[λ]` and an upper bound on `E_{ν̂_t}[λ]` at `t = b₀ − τ`. The dense-pilot form `w_π̂(τ) ≥ nτ` is numerically false (§8, finding 3).
