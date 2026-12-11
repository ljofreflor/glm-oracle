# Joint EM for the Gamma–Exponential witness: existence, monotonicity, oracle property

Analytical proofs, 2026-12-11. Lean status of each statement is recorded in §11; a statement is
called *formalized* only when the named Lean declaration compiles with the standard axioms.

## 0. Estimators (do not conflate)

Orthogonal Gaussian regression, `XᵀX = nI_p`, sufficient statistic
`Z_j = β⁰_j + ε_j/√n`, `ε_j iid N(0,1)`, `β⁰` deterministic. Hierarchy (Park–Casella with
individual rates, local scales integrated out):

```
β_j | λ_j ~ Laplace(λ_j)          (density (λ_j/2) e^{-λ_j|β_j|})
λ_j | H  iid ~ Gamma(a, rate 1/H)  (a > 0 fixed)
H        ~ Exp(c)                  (c > 0 fixed, independent of n)
```

* **Joint MAP / joint EM (this document).** Maximize `J_n(β,H)` below over `(β,H)`, with the
  rates `λ_j` as latent variables. The EM uses `λ` (not the normal scales `τ²`), so its
  β-step is a weighted LASSO, not a weighted ridge.
* **Marginal learning integrating β** (issue #5, `authentic-marginal-map-proof.md`) maximizes
  the likelihood of `Z` with β integrated out. It is a different estimator.

## 1. Marginal prior and posterior of the rate

With `u = 1/H + t`, `t = |b| ≥ 0`, and `∫₀^∞ λ^{k-1} e^{-uλ} dλ = Γ(k) u^{-k}`:

```
m_H(t) := ∫ λ e^{-tλ} π_H(dλ) = a H^{-a} u^{-(a+1)} = a H (1 + H t)^{-(a+1)},
p(b | H) = m_H(|b|)/2 = (aH/2)(1 + H|b|)^{-(a+1)}            (generalized double Pareto),
λ | b, H ~ Gamma(a+1, rate u),     w_H(t) := E[λ | b, H] = (a+1)/(1/H + t).
```

`w_H(0) = (a+1)H`, `w_H(t) ≤ (a+1)/t`, and `w_H = -(d/dt) log m_H`.

## 2. Joint objective and existence of a global maximizer

Up to an additive constant,

```
J(β,H) = -(n/2)‖Z-β‖² + p log H - cH - (a+1) Σ_j log(1 + H|β_j|)
       = -(n/2)‖Z-β‖² - a p log H - (a+1) Σ_j log(1/H + |β_j|) - cH.
```

**Proposition 2.1.** `J` attains its supremum on `ℝ^p × (0,∞)`.

*Proof.* `J` is continuous. The penalty `-(a+1)Σ log(1+H|β_j|)` is `≤ 0`, so
`J(β,H) ≤ -(n/2)‖Z-β‖² + p log H - cH`. Since `p log H - cH → -∞` as `H → 0⁺` and as
`H → ∞`, and `-(n/2)‖Z-β‖² → -∞` as `‖β‖ → ∞`, every superlevel set
`{J ≥ J(0, p/c)}` is closed in `ℝ^p × (0,∞)`, bounded, and bounded away from `H = 0`;
hence compact, and the maximum is attained. ∎

`J` is not concave (the GDP penalty is concave in `|β_j|`), so maximizers need not be unique.

**Proposition 2.2 (hyperparameter of any maximizer).** For every `β`, `H ↦ J(β,H)` is strictly
decreasing on `(p/c, ∞)`. Hence every global maximizer has `Ĥ ≤ p/c`.

*Proof.* `∂_H J = p/H - c - (a+1)Σ_j |β_j|/(1+H|β_j|) ≤ p/H - c < 0` for `H > p/c`. ∎

**Proposition 2.3 (KKT at zero).** If `(β̂,Ĥ)` is a global maximizer and `β̂_j = 0`, then
`n|Z_j| ≤ (a+1)Ĥ ≤ (a+1)p/c`.

*Proof.* `b ↦ n Z_j b - n b²/2 - (a+1) log(1 + Ĥ|b|)` is maximized at `0`; its one-sided
derivatives at `0` are `±n Z_j - (a+1)Ĥ`, which must be `≤ 0`. ∎

## 3. The EM algorithm, its monotonicity, and the exact H-step

E-step at `(β^k, H^k)`: `q_j = Gamma(a+1, rate 1/H^k + |β_j^k|)`, `w_j^k = w_{H^k}(|β_j^k|)`,
`W^k = Σ_j w_j^k`. Up to terms free of the candidate parameters,

```
Q(β,H) = -(n/2)‖Z-β‖² - Σ_j w_j^k |β_j| - a p log H - W^k/H - cH.
```

M-step (both blocks use the same weights):

```
β_j^{k+1} = sign(Z_j)(|Z_j| - w_j^k/n)_+ ,
H^{k+1}   = ( √(a²p² + 4cW^k) - a p ) / (2c).
```

**Lemma 3.1 (exact H-step).** For `W > 0`, `f(H) = -ap log H - W/H - cH` has the unique global
maximizer `H* = (√(a²p²+4cW) - ap)/(2c)` on `(0,∞)`, the positive root of `cH² + apH - W = 0`.

*Proof.* With `x = H/H*` and `W = cH*² + apH*`,
`f(H) - f(H*) = ap(1 - 1/x - log x) + cH*(2 - x - 1/x)`. Both brackets are `≤ 0`
(`log x ≥ 1 - 1/x`, `x + 1/x ≥ 2`) and the second is `< 0` for `x ≠ 1`. ∎

**Lemma 3.2 (minorization).** For `u, u₀ > 0`, `-(a+1) log u ≥ -(a+1) log u₀ + (a+1) - (a+1)u/u₀`
(concavity of `log`: `log y ≤ y - 1`). With `u_j = 1/H + |β_j|`, `u₀_j = 1/H^k + |β_j^k|` this gives
`J(β,H) ≥ Q(β,H) + C_k` with equality at `(β^k,H^k)`.

**Theorem 3.3 (monotonicity).** `J(β^{k+1},H^{k+1}) ≥ J(β^k,H^k)`.

*Proof.* `J(new) ≥ Q(new) + C_k ≥ Q(old) + C_k = J(old)`; the middle inequality holds because the
β-step minimizes `½(Z_j-b)² + (w_j/n)|b|` coordinatewise (soft-thresholding) and the H-step is
Lemma 3.1. ∎

Monotonicity alone does not give convergence of the parameters; see §9.

## 4. Initialization: what fails and what works

**Lemma 4.1 (least-squares start is not repaired by iteration).** If `β_j^k = t > 0` and
`t ≥ |Z_j|/2`, then for every `H > 0`, `|β_j^{k+1}| ≥ |Z_j| - (a+1)/(n t)`. If
`n Z_j² ≥ 4(a+1)`, the map `t ↦ |Z_j| - (a+1)/(n t)` keeps `[t₊, |Z_j|]` invariant, where
`t₊ = (|Z_j| + √(Z_j² - 4(a+1)/n))/2 > |Z_j|/2 > 0`; with `w_H(t) ≤ (a+1)/t` the EM coordinate
started at `|Z_j|` never reaches `0`, whatever `H^k` is.
Under `β⁰_j = 0` this happens whenever `|ε_j| ≥ 2√(a+1)`, i.e. for a positive fraction
of the `p - s` null coordinates: the LS start yields `Θ_p(p)` false positives
(simulation: `results_gamma_exp_em.json`, `init = ls`).

**Null start.** `β⁰ = 0`, `H⁰ = argmax_H J(0,H) = p/c`. It uses neither the support nor any
tuning sequence: it is the maximizer of the original objective on the null model.

**Coordinatewise start (directive §7).** `H₀ = p/c`, `β_j⁰ ∈ {0, Z_j}` maximizing
`-(n/2)(Z_j-b)² - (a+1)log(1+H₀|b|)`. Since `β^{or}_j := Z_j 1{j∈S} ∈ {0,Z_j}`,
`J(β⁰,H₀) ≥ J(β^{or},H₀)` holds pathwise.

## 5. Theorem A — null start, `√(n log p) ≪ p ≪ n`, every `a > 0`

**Deterministic core (Proposition 5.1).** Let `n, a, c, b > 0`, `S ⊆ [p]`, `p ≥ 2(a+1)|S|`, and

```
(i)   |Z_j| ≤ (a+1)p/(2cn)                      for j ∉ S,
(ii)  |Z_j| ≥ b + (a+1)p/(cn)                    for j ∈ S,
(iii) |Z_j| ≥ b + (a+1)/(bn)                     for j ∈ S.
```

Then the null-start EM satisfies, for every `k ≥ 1`:
`β_j^k = 0` (`j ∉ S`), `|β_j^k| ≥ b` (`j ∈ S`), `H^k ≥ p/(2c)`; and for every `k ≥ 2`,
`|β_j^k - Z_j| ≤ (a+1)/(bn)` (`j ∈ S`).

*Proof.* `k = 1`: `w_j⁰ = (a+1)p/c` for all `j`; (i) kills `j ∉ S`, (ii) keeps `j ∈ S` with
`|β_j¹| = |Z_j| - (a+1)p/(cn) ≥ b`; `W⁰ = (a+1)p²/c` gives `H¹ = p/c`.
Step `k → k+1`, `k ≥ 1`: for `j ∉ S`, `w_j^k = (a+1)H^k ≥ (a+1)p/(2c)`, so (i) keeps
`β_j^{k+1} = 0`. For `j ∈ S`, `w_j^k ≤ (a+1)/|β_j^k| ≤ (a+1)/b`, so by (iii)
`|β_j^{k+1}| = |Z_j| - w_j^k/n ≥ b` and `|β_j^{k+1} - Z_j| = w_j^k/n ≤ (a+1)/(bn)`.
Finally `W^k ≥ (p-|S|)(a+1)H^k ≥ (p-|S|)(a+1)p/(2c) ≥ c(p/2c)² + ap(p/2c)` by
`p ≥ 2(a+1)|S|`, and `H^{k+1} ≥ y` iff `cy² + apy ≤ W^k`. ∎

**Theorem A.** Let `p_n → ∞`, `p_n/n → 0`, `n log p_n / p_n² → 0`, `|S_n| ≤ s`,
`min_{j∈S_n}|β⁰_j| ≥ b₀ > 0`, and fix `a, c > 0`. Then with probability tending to one,
simultaneously for all `k ≥ 1`, `supp β^k = S_n`, and for all `k ≥ 2`,
`max_{j∈S_n} |β_j^k - Z_j| ≤ 2(a+1)/(b₀ n)` and `H^k ≥ p_n/(2c)`.

*Proof.* Let `t_n = √(4 log p_n / n)`; `P(max_j |ε_j|/√n ≤ t_n) → 1` (Gaussian union bound).
`t_n ≤ (a+1)p_n/(2cn)` eventually because `n log p_n/p_n² → 0`; `t_n → 0` and
`(a+1)p_n/(cn) → 0`, `(a+1)·2/(b₀n) → 0`, `p_n ≥ 2(a+1)s` eventually. On the event, with
`b = b₀/2`, (i)–(iii) hold for large `n`; apply Proposition 5.1. ∎

In particular `p_n ≍ n^α` with `1/2 < α < 1` is covered for every `a > 0`. No condition links
`a` to `α`. The learned hyperparameter satisfies `H^k ≥ p/(2c)`, and
`H^k ≤ p/c` (Proposition 8.1), so `H^k = Θ(p_n)` is a consequence, not an assumption.

## 6. Theorem B — coordinatewise start, including `p ≍ n`

**Lemma 6.1 (concavity).** For `K > 0`, `g(e) = (a+1)log(1+Ke) - e²/2` is concave on
`[0,∞)` with `g(0) = 0`; hence `g(e₁) ≥ 0` implies `g ≥ 0` on `[0,e₁]`.

With `K = H₀/√n = p/(c√n)`, a null coordinate is initialized at `0` iff `g(|ε_j|) ≥ 0`.
Take `e₁ = √(2(1+δ) log p)`. If `n^{α} ≲ p ≲ n^{α}` and
`(1+δ)α < (a+1)(α - 1/2)`, then `g(e₁) ≥ 0` eventually, while `max_{j∉S}|ε_j| ≤ e₁` w.p. → 1.
Active coordinates are initialized at `Z_j` because `n Z_j²/2 ≍ n` and
`(a+1)log(1+H₀|Z_j|) = O(log n)`.

**Theorem B.** Under `p_n ≍ n^α`, `1/2 < α ≤ 1`, `p_n ≤ n`, fixed `s`, `b₀`, and
`(a+1)(α - 1/2) > α` (equivalently `a > 1/(2α-1)`), the coordinatewise start equals the oracle
pattern w.p. → 1, and the conclusions of Theorem A hold for all `k ≥ 0` (with `H⁰ = p/c`).
For a class `α ≥ α₀ > 1/2`, one fixed `a > 1/(2α₀ - 1)` works uniformly.

*Proof.* On the initialization event the deterministic induction of Proposition 5.1 runs from
`k = 0` (now `w_j⁰ ≤ (a+1)/|Z_j|` on `S`). The kill condition for `j ∉ S` needs
`|ε_j| ≤ (a+1)p/(2c√n)`, which holds since `p/√(n log p) → ∞`. ∎

The condition `a > 1/(2α - 1)` is a property of the *start* (and of the global MAP, §8), not of
the EM: Theorem A needs no such condition for `α < 1`. For `α = 1`, Theorem A requires
`(a+1)p/(cn) < b₀/2` eventually, which may fail (simulation, `p = n/2`); Theorem B does not.

## 7. Oracle asymptotic normality, uniformly in the iteration

On the event of Theorem A or B, for every `k ≥ 2` and every `j ∈ S`,
`√n(β_j^k - β⁰_j) = ε_j + r_j^k`, `|r_j^k| ≤ 2(a+1)/(b₀√n)`. Since `(ε_j)_{j∈S} ~ N_s(0,I_s)`
exactly for each `n` (enumerate `S_n` by `Fin s`), Slutsky gives
`√n(β̂_S - β⁰_S) ⇒ N_s(0, I_s) = N_s(0, I_SS^{-1})` (orthogonal design, unit dispersion), for
`β̂ = β^{K_n}` with any iteration index `K_n ≥ 2`. Together with `P(Ŝ = S) → 1` this is the
oracle property of the finite EM iterates.

*Status by index type (correction 2026-12-11).* For a **deterministic** index `M_n ≥ 2` the
statement is formalized (`tendsto_law_scaledActiveError`). For a **random** index `K_n(ε) ≥ 2`
it is analytic only: the remainder bound holds for all `k ≥ 2` simultaneously on the event, so
it holds at `K_n`, provided `ε ↦ β^{K_n(ε)}` is measurable. Limit points of the trajectory are
covered by the same bound, but their existence is the analytic contraction of §9.

## 8. Global maximizers versus EM solutions; the dimensional regime

**Proposition 8.1.** Along the null-start EM, `H^k ≤ p/c` for all `k`: `W^k ≤ p(a+1)H^k`
because `w_H(t) ≤ (a+1)H`, and `cy² + apy ≤ (a+1)p·(p/c)` forces `y ≤ p/c`.

**Theorem C (low dimension: persistent false positives).** If `p_n/√n → 0` and `p_n - s ≥ 1`,
then with probability tending to one **there exists** a null coordinate `j ∉ S` with
`β_j^k ≠ 0` **for every** `k ≥ 1` (the same `j` for all `k`), for the null-start EM; and
`P(Ŝ = S) → 0` for every global maximizer and, more generally, for every local maximizer.
The theorem is about false positives; it says nothing about the removal of active coefficients.
*Proof.* `β_j^k = 0` iff `n|Z_j| ≤ w_j^{k-1} ≤ (a+1)H^{k-1} ≤ (a+1)p/c` (Prop. 8.1), i.e. only if
`|ε_j| ≤ (a+1)p/(c√n) → 0` for null `j`, and `P(|N(0,1)| ≤ κ) ≤ 2κ/√(2π)`. For a local
maximizer, Prop. 2.3 uses only local optimality in `β_j`, and `∂_H J = 0` at an interior `Ĥ`
gives `p/Ĥ - c ≥ 0`, i.e. `Ĥ ≤ p/c`, as in Prop. 2.2. ∎

So information about `H` comes from the number of coordinates: the witness is oracle for
`p_n/√(n log p_n) → ∞` (Theorem A) and fails for `p_n/√n → 0` (Theorem C). The window
`√n ≲ p_n ≲ √(n log p_n)` is open. In particular the witness is **not** a fixed-`p` oracle
procedure; this is a precise limitation of the Gamma–Exponential family with a fixed
`Exp(c)` hyperprior, not of the hierarchical EM in general.

**Theorem D (global MAP needs `a > 1/(2α-1)`).** If `p_n ≍ n^α`, `1/2 < α`, and
`α > (a+1)(α - 1/2)`, then `P(Ŝ_MAP = S) → 0`.
*Proof.* For a global maximizer, each `β̂_j` maximizes `b ↦ -(n/2)(Z_j-b)² - (a+1)log(1+Ĥ|b|)`.
If `n Z_j²/2 > (a+1)log(1+Ĥ|Z_j|)`, the value at `b = Z_j` beats `b = 0`, so `β̂_j ≠ 0`.
By Prop. 2.2 `Ĥ ≤ p/c`, so it suffices that `ε_j²/2 > (a+1)log(1 + p|ε_j|/(c√n))` for some
null `j`; the Gaussian maximum gives `max ε_j² ≥ 2(1-δ)log p` w.p. → 1 while the right side is
`(a+1)(α - 1/2 + o(1)) log n`. ∎

The hypothesis `α > (a+1)(α - 1/2)` is equivalent to the **strict** inequality `a < 1/(2α-1)`.
At the boundary `a = 1/(2α-1)` both sides of the comparison are `α log n (1 + o(1))` and the
argument is inconclusive; the boundary case is open.

Consequently, for `1/2 < α < 1` and `a < 1/(2α-1)`, the global joint MAP is not selection
consistent, while the finite null-start EM iterates are oracle (Theorem A, formalized). The
stronger statement that the null-start trajectory **converges** to an oracle **local maximizer**
that is not global combines three facts of different status: (i) the iterates stay in the oracle
region [formalized]; (ii) the trajectory converges to a fixed point of the EM map, i.e. a
stationary point of `J` (contraction of §9, analytic); (iii) that stationary point is a strict local
maximizer (second-order check: strict KKT off `S`, and on `(β_S, H)` the Hessian
`diag(-n + (a+1)/(1/H+|β_k|)², …)` with `∂²_H J ≈ -(p - (a+1)s)/H²` is negative definite for
large `n`; analytic sketch). Simulation (`a = c = 1`): whenever the coordinatewise start ends with false
positives, its final `J` exceeds that of the null-start EM (14/30, 23/30 runs at
`(n,p) = (10⁴, 251), (10⁵, 1000)`).

## 9. Convergence of the whole trajectory (analytical)

On the event of Theorem A, for `k ≥ 1` the support is frozen and the EM reduces to the map
`T(t_S, H)` with `t_j' = |Z_j| - (a+1)/(n(1/H + t_j))`, `H' = g((p-s)(a+1)H + Σ_S w_j)`,
`g(W) = (√(a²p²+4cW) - ap)/(2c)`, `g'(W) = 1/(2cH' + ap)`. On
`K = {t_j ∈ [b, |Z_j|], H ∈ [(1-η)p/c, p/c]}` (invariant for large `n`, since `H¹ = p/c` and the
fixed point is `H* = (p - (a+1)s)/c + O(1/p)`):

```
|∂t'/∂t| ≤ (a+1)/(n b²),   |∂t'/∂H| ≤ (a+1)/(n b² H²),
|∂H'/∂t_j| ≤ (a+1)/(b²(1+a)p),   0 < ∂H'/∂H ≤ (a+1)/(2(1-η) + a) + O(1/p²).
```

In the norm `max(max_j |Δt_j|, |ΔH|/p)` the Jacobian has norm `< 1` for `η < 1/2` and large `n`,
so `T` is a contraction of `K`: the trajectory converges geometrically to the unique fixed point
in `K`, which is an oracle stationary point of `J`. Not yet formalized; the oracle statements
of §5–7 do not need it (they hold uniformly in `k`).

## 10. Scope and open points

* Orthogonal Gaussian design, unit dispersion, fixed `s`. GLMs and correlated designs: P1.
* `a` and `c` are fixed constants of the family; `H` is learned. `H ≈ (p - (a+1)s)/c` is driven
  by the number of coordinates; the window `√n ≲ p ≲ √(n log p)` and fixed `p` (Theorem C) show
  that this family needs growing dimension.
* Open: global-MAP selection consistency when `a > 1/(2α-1)`; the boundary case
  `a = 1/(2α-1)` of Theorem D; the window of Theorem C; P1 characterization of admissible
  families through `m_θ`.
* General designs: see `joint-em-nonorthogonal-proof.md` (issue #9).

## 11. Formalization map

See `research/FRONTIER.md` (section *Joint EM, Gamma–Exponential witness*) for the Lean
declarations and their verification status.
