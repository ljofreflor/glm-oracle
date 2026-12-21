# Endogenous deletion threshold: budget window and pilot-start phase transition (Theorem IX)

Analytic proofs for the endogenous beta-min item IX of the monotone-threshold programme
(QUESTION.md RQ4, CONJECTURES.md C7b, C7d, C8, C9a). The rule never sees the true support:
the threshold is computed from the auxiliary objective alone. The question is whether the
available budget makes that rule select the true support. **Answer: only inside a budget
window, and from the pilot start the budget leaves the window once
`n β_min² ≲ p √(log p)`.**

## 0. Setting

Orthogonal design, frozen weights `w ≥ 0`, auxiliary objective

```
q(β) = (n/2) ‖β − Z‖² + Σ_j w_j |β_j|,      u = soft(Z, w/n)  (exact minimizer),
G = q(β^k) − q(u)  (improvement budget),    c(x) = (n/2) x²  (deletion cost of one coordinate).
```

By the orthogonal deletion identity (C7a), zeroing a set `J` of coordinates of `u` costs
`Σ_{j∈J} c(u_j)`, and the hard-thresholded update is accepted (GEM-monotone) iff that cost
is at most `G`.

**Endogenous rule.** Sort `u` by `|u_j|` ascending, `|u_(1)| ≤ … ≤ |u_(p)|`, and let
`k̂ = max{k : Σ_{i≤k} c(u_(i)) ≤ G}` (greedy maximum cardinality, C7b). The endogenous
threshold is `b̂ = |u_(k̂)|` (`b̂ = 0` if `k̂ = 0`).

`S` is the true support and `I = Sᶜ`. *Separation at level `M`*: `|u_j| ≤ M < |u_i|` for all
`j ∈ I`, `i ∈ S`. `C_I = Σ_{j∈I} c(u_j)`.

## 1. Greedy count characterization

**Lemma 1.** For nonnegative costs `c_1, …, c_m`, `G ≥ 0` and `k ≤ m`,
`k̂ = k ⇔ Σ_{i≤k} c_i ≤ G` and (`k < m ⇒ G < Σ_{i≤k+1} c_i`).

*Proof.* Prefix sums of nonnegative costs are monotone, so the feasible set is an initial
segment `{0, …, k̂}`; `k̂` is its maximum. ∎

**Lemma 2 (sorted split).** If a list sorted by `|·|` is a permutation of `I ++ A` with
`|x| ≤ M < |y|` for `x ∈ I`, `y ∈ A`, then its first `|I|` entries are a permutation of `I`
and the rest a permutation of `A`.

*Proof.* Sortedness makes `{|x| ≤ M}` a prefix (takeWhile = filter); its length is `|I|`. ∎

## 2. Window theorem (deterministic)

**Theorem IX-a.** Assume separation at some level `M` and `G ≥ 0`.

1. (*window*) `k̂ = |I|` ⇔ `C_I ≤ G < C_I + c(u_i)` for every `i ∈ S`.
2. (*separation*) In that case `b̂` separates: `|u_j| ≤ b̂ < |u_i|` for `j ∈ I`, `i ∈ S`, so
   hard thresholding at `b̂` returns exactly `S`.
3. (*over-deletion*) If `C_I + c(u_i) ≤ G` for some `i ∈ S`, then some active `|u_{i'}| ≤ b̂`:
   thresholding at `b̂` deletes a true signal.
4. (*under-deletion*) If `G < C_I`, then `k̂ < |I|`.

*Proof.* By Lemma 2, the sorted costs are `I`'s costs followed by `A`'s, the first active
cost being the smallest `c(u_i)`, `i ∈ S`. Apply Lemma 1 with `k = |I|`. For (2), `b̂` is the
`|I|`-th sorted magnitude, an inactive one, and every active magnitude exceeds `M ≥ b̂`.
For (3), `k̂ ≥ |I| + 1`, so the `(|I|+1)`-st sorted magnitude, an active one, is `≤ b̂`. ∎

**Corollary IX-b (vanishing budget).** Always `c(b̂) ≤ G`. Hence if `G_k → 0`, then
`b̂_k → 0`: with summable improvements (C7c), the endogenous threshold degenerates and stops
deleting nonzero coordinates. Deletion has to happen while the budget is still large.

## 3. The pilot budget

Take `β^k = Z` (the pilot). Write `λ_j = w_j/n`.

**Lemma IX-c (exact pilot budget).**

```
G_0 = Σ_{|Z_j| ≤ λ_j} (w_j |Z_j| − (n/2) Z_j²) + Σ_{|Z_j| > λ_j} w_j²/(2n)
    ≥ Σ_{|Z_j| ≤ λ_j} (n/2) Z_j² + Σ_{|Z_j| > λ_j} w_j²/(2n).
```

*Proof.* `q` separates over coordinates; `n·[obj(Z_j) − obj(u_j)]` is the scalar
soft-threshold pilot gap. If `|Z_j| ≤ λ_j`, then `u_j = 0` and the gap is
`w_j|Z_j| − (n/2)Z_j²`, which is `≥ (n/2) Z_j²` because `n Z_j² ≤ w_j |Z_j|`. If
`|Z_j| > λ_j`, then `u_j = Z_j − λ_j sign Z_j` and the gap is `n λ_j²/2 = w_j²/(2n)`. ∎

**Lemma IX-e (lower window edge at the pilot).** If every inactive coordinate satisfies
`|Z_j| ≤ 2 λ_j`, then `C_I ≤ G_0`.

*Proof.* Coordinatewise: if `|Z_j| ≤ λ_j`, then `c(u_j) = 0 ≤` gap. Otherwise
`c(u_j) = (n/2)(|Z_j| − λ_j)² ≤ (n/2) λ_j²` = gap, since `0 ≤ |Z_j| − λ_j ≤ λ_j`. Sum over `I`
and add the nonnegative active gaps. ∎

*Consequence for C9a.* With an **exogenous** separating threshold (`t_n`-thresholding on the
uniform pilot-error event `max_j |Z_j − β_j^0| ≤ t_n`), acceptance of the full inactive
deletion at the pilot step requires only `w_j ≥ n t_n / 2` on `I`. The pathwise budget
hypothesis `G ≥ (n/2) p t_n²` used in `tendsto_prob_monotoneDeletion_iid_of_betaMin_budget`
is then a consequence rather than an assumption, at this step.

**Theorem IX-d (pilot over-deletion).** Suppose `u_j = 0` for every `j ∈ I` and `u_i ≠ 0`
for every `i ∈ S` (so separation holds at `M = 0` and `C_I = 0`). If, for some `i₀ ∈ S`,

```
(n/2) u_{i₀}² ≤ Σ_{j∈I} (n/2) Z_j² + Σ_{i∈S} w_i²/(2n),
```

then `b̂` does not separate: the endogenous rule deletes a true signal.

*Proof.* Lemma IX-c bounds the right-hand side by `G_0`. Apply IX-a(3) with `C_I = 0`. ∎

## 4. Phase transition in probability (analytic; not formalized)

Model `Z_j = β_j^0 + ε_j/√n`, `ε_j` iid `N(0,1)`, universal weights `w_j = n t_n`,
`t_n = √(2 log p_n / n)`, `a_n = √n t_n = √(2 log p_n) → ∞`, `s_n = |S| = o(p_n)`.

**Upper regime (over-deletion).** For `j ∈ I`, the pilot-gap contribution is
`g(ε_j) = a|ε_j| − ε_j²/2` if `|ε_j| ≤ a`, and `a²/2` otherwise. The `g(ε_j)` are iid,
`0 ≤ g ≤ a²/2`, `E g = a√(2/π) − 1/2 + o(1)`, and `Var g ≤ E g² ≤ a² E ε² = a²`. Chebyshev
gives `Σ_{j∈I} g(ε_j) = (p − s)(a√(2/π) − 1/2)(1 + o_P(1))`. For the weakest active `i₀`,
`|u_{i₀}| ≤ |Z_{i₀}| ≤ β_min + |ε_{i₀}|/√n`. Also `C_I → 0` in probability:
`E C_I = (p − s) E(|ε| − a)_+²/2 = O(p φ(a)/a³) = O(a^{-3})`. By IX-a(3):

> If `(p_n − s_n) √(log p_n) / (n β_{min,n}²) → ∞`, then
> `P(greedy max-cardinality deletion from the pilot removes a true signal) → 1`.

**Lower regime (window).** If `n (β_min − 2t_n)² ≥ (1 + δ)[2 (p − s)(a√(2/π)) + s a²]`
eventually, then with probability tending to one: all inactive `|ε_j| ≤ 2a` (Gaussian
maximum), so IX-e gives the lower edge; the upper edge holds by the same Chebyshev bound,
since `G_0 ≤ Σ_I g + s a²/2`. IX-a(2) then gives exact support.

So the pilot-start endogenous rule is support-consistent essentially iff
`n β_min² ≫ p √(log p) + s log p`. This is far stronger than the exogenous-threshold
condition `β_min > 2 t_n ≍ √(log p / n)` (C9a). **Greedy maximum-cardinality deletion is
not an oracle-compatible selection rule in high dimension.** The deletion count has to be
capped by a statistical threshold, with the GEM budget used only as an acceptance test
(IX-e shows that test passes at the pilot). The sharp `p √(log p)` statements above are proved
here analytically and are not formalized. The weaker rate of §4.1 is formalized.

### 4.1 Over-deletion at the rate `n β_min² ≲ p − s` (formalized)

**Theorem IX-f.** Let `ω_j` be iid `N(0, 1/n)`, `Z = β⁰ + ω`, `supp β⁰ ⊆ S`, `m = |Sᶜ|`,
`t` the universal threshold `√(2(1+δ) log p / n)` (`δ > 0`), weights `w_j = κ n t` with
`κ ≥ 1`, and `c₀ = P(|N(0,1)| ≥ 1) > 0`. Assume that eventually `(κ+1) t < β_min` and
`n β_min² ≤ c₀ m / 2`, and that `m → ∞`. Then
`P(the pilot endogenous threshold b̂ fails exact support separation) → 1`.

*Proof.* Let `A = {max_j |ω_j| ≤ t}` (`P(A) → 1`, the Gaussian maximum bound) and
`N = #{j ∉ S : n ω_j² ≥ 1}`. The indicators are independent, take values in `[0,1]`, and
`E N = m c₀`. So `Var N ≤ m/4`, and Chebyshev gives `P(N ≤ m c₀/2) ≤ (m/4)/(m c₀/2)² = 1/(c₀² m)`.
The formal bound `m/(m c₀)²` is the cruder one, `Var ≤ Σ b_i²/4` with `b_i = 1`.
On `A ∩ {N > m c₀/2}`:
* inactive `|Z_j| = |ω_j| ≤ t ≤ κ t`, so `u_j = 0`;
* active `|Z_j| ≥ β_min − t > κ t`, so `u_j ≠ 0`;
* for `j₀` attaining `β_min`, `|u_{j₀}| = |Z_{j₀}| − κ t ≤ β_min + t − κ t ≤ β_min`.

Then
`(n/2) u_{j₀}² ≤ (n/2) β_min² ≤ N/2 ≤ Σ_{j∉S} (n/2) Z_j²`,
and IX-d applies. Finally, `P(A ∩ {N > m c₀/2}) ≥ P(A) − 1/(c₀² m) → 1`. ∎

The condition is weaker than the sharp `p √(log p)` rate, which needs the `a√(2/π)` mean of
the pilot gap. It already shows that with `s` fixed and `β_min` fixed, over-deletion occurs
w.p. → 1 as soon as `p − s ≳ n`, a regime where the exogenous rule (C9a) is exact.

## 5. Numerical validation

`experiments/sim_pilot_budget_window.py` → `experiments/results_pilot_budget_window.json`
(seed 20261221, `s = 5`, 200 replications per cell).

| `n`, `β_min` | weights | `p` with exact support ≥ 99% | `p` with over-deletion = 100% | median `G_0 / p` |
|---|---|---|---|---|
| 2000, 0.5 | universal | 10, 20, 50 | ≥ 200 (99% at 100) | 1.8–2.6 |
| 2000, 0.5 | adaptive `w_j = n t²/\|Z_j\|` | 10, 20 | ≥ 50 | 2.1–14 |
| 200, 0.6 | universal | none (12.5% at `p = 10`) | ≥ 20 | 1.8–2.6 |
| 200, 0.6 | adaptive | none (62.5% at `p = 10`) | ≥ 20 | 2.1–14 |

* The deterministic lower bound of Lemma IX-c was never violated (0 / 6400 draws).
* The window was never missed from below: the budget is too large, not too small.
* With universal weights and `p ≥ 400`, the hypotheses of Theorem IX-d hold in 77–85% of draws.
  In the remaining draws an inactive coordinate survives soft thresholding; IX-a(3) still
  applies, with `C_I > 0`. With adaptive weights the bound `(n/2) Z_j²` on zeroed coordinates
  is loose: the exact gap is `≈ n t² = 2 log p` per zeroed coordinate. So IX-d certifies only
  for `p ≥ 800` at `n = 2000`, although over-deletion is universal from `p = 50`.
* Universal weights at `n = 2000`: the crossover between `p = 50` and `p = 100` matches
  `(p − s)(a√(2/π) − 1/2) + s a²/2 ≈ (n/2)(β_min − t)²` (≈ 130 + 21 vs 188 at `p = 75`,
  ≈ 183 + 23 vs 165 at `p = 100`).

This explains the over-deletion seen in the 2026-12-08 comparison
(`sim_monotone_threshold_em.py`, `n = 80`, `p = 30`).

## 6. Formal status (LeanWiki PR #56, branch `proof/IX-endogenous-budget-window`)

Push CI is green at `4ace6fd` (run 50873824932). Axiom audits report only
`[propext, Classical.choice, Quot.sound]`. The PR is not yet merged.

| Result | LeanWiki declaration | Status |
|---|---|---|
| Lemma 1 | `LeanWikiLib.Optimization.GreedyCardinality.greedyCard_eq_iff` | compiled locally; CI green |
| Lemma 2 | `…GreedyCardinality.sorted_split_of_perm` | compiled locally; CI green |
| IX-a(1) | `OracleLasso.EndogenousBudgetWindow.endogenousCount_eq_length_iff` | CI green |
| IX-a(2) | `…EndogenousBudgetWindow.exactSupportSeparation_endogenous_of_window` | CI green |
| IX-a(3) | `…EndogenousBudgetWindow.not_exactSupportSeparation_endogenous_of_budget` | CI green |
| IX-a(4) | `…EndogenousBudgetWindow.endogenousCount_lt_length_of_lt` | CI green |
| IX-a in probability | `…EndogenousBudgetWindow.endogenousSeparationGoal_of_window` | CI green |
| IX-b | `…EndogenousBudgetWindow.dcost_endogenousThreshold_le`, `eventually_endogenousThreshold_lt` | CI green |
| IX-c | `OracleLasso.PilotBudgetWindow.improvementBudget_pilot_eq_sum`, `improvementBudget_pilot_ge` | CI green |
| IX-e | `…PilotBudgetWindow.inactiveCost_le_improvementBudget_pilot` | CI green |
| IX-e, C9a acceptance | `…PilotBudgetWindow.monotoneDeletionCertificate_pilot` (any threshold `b`, eligible inactive set) | CI green |
| IX-d | `…PilotBudgetWindow.pilot_overdeletion` | CI green |
| §4 sharp phase transition (`p √log p`) | — | analytic only |
| §4.1 Chebyshev count bound | `LeanWikiLib.Probability.PiCountConcentration.measureReal_sum_le_half_mean_le`; `OracleLasso.PilotOverdeletionGaussian.measureReal_count_le_half_le` | CI green at `b1a13a0` (run 50883124984) |
| §4.1 good-event over-deletion | `…PilotOverdeletionGaussian.not_pilotSeparates_of_events` | CI green at `b1a13a0` (run 50883124984) |
| IX-f (over-deletion in probability) | `…PilotOverdeletionGaussian.tendsto_prob_not_pilotSeparates_iid` | CI green at `b1a13a0` (run 50883124984) |

Immutable SHAs and CI run IDs go into `research/THEOREMS.md` after the LeanWiki merge.
