# glm-oracle research frontier

Updated after diverging-$p$ literature ingest (2026-12-08).

## Corrected interfaces (fixed $p$)

| Object | Meaning |
| --- | --- |
| Total-likelihood EM weight `w_n` | Coefficient of `\|β\|` in `-ℓ_n + ∑ w\|β\|` |
| Johnson normalized penalty `q_n` | `q_n = w_n / n` in `U_P = U − n q sgn` |
| C.2(a₁) | `√n q → 0` at fixed nonzero signals (`w/√n → 0`) |
| C.2(a₂) | `q' → 0` at fixed nonzero signals |
| C.2(b) | `√n · inf_{t≤M/√n} q → ∞` (**not** `n · inf`) |

## Hierarchy audit

* **GDP**: Gamma on Laplace rate `λ` → closed form `w=(α+1)/(η+t)`
* **NEG**: Gamma on `λ²` → distinct; no GDP identification
* Gamma closed form remains a **benchmark only** for inverse design
* Two-Laplace mixture ECM is an **optional** diverging-$p$ benchmark

## Verified project Lean

| Declaration | Status |
| --- | --- |
| `gammaOracleWeight_eq` | proved (benchmark) |
| `gammaJohnson_oracleSparse_of_rates` | proved with corrected √n / `q=w/n` |
| `gamma_weight_implies_johnson_unbiased` | proved |
| `InverseDesign.exists_laplace_measure_of_bernstein` | proved |
| `InverseDesign.one_step_quadratic_isMinOn` | proved (KKT half) |
| `SatisfiesWeightOracle` / `InverseDesignGoal` | defined |
| `Dimensionality.fanPeng_of_exactPower_lt_quarter` | proved |
| `Dimensionality.o_n_of_exactPower_lt_one` | proved |
| `MixtureRates.ecm_ge_card` / `resp_rewrite` | re-export proved LeanWiki algebra |

## Diverging-$p$ dependencies (LeanWiki)

| Source | Role | LeanWiki status |
| --- | --- | --- |
| Fan–Peng (2004) | $p_n^4/n\to0$; classical diverging oracle | scale marker + $o(n^{1/4})$ implication proved |
| Zou–Zhang (2009) | $p_n=O(n^\nu)$, $\nu<1$ | regime def |
| Fan–Lv (2011) | $\log p_n=O(n^\alpha)$; weak/strong oracle; GLM | regime + HD weight defs |
| Huang–Ma–Zhang (2008) | partial orth.; zero-consistent pilots; adaptive oracle | design markers + adaptive-weight lemmas |

## Primary open problems

1. **Inverse prior design (fixed $p$):** nonempty $(\mathcal P,T)$ with oracle weights; non-Gamma construction or impossibility.
2. **Learning window (diverging $p$):** is $\sqrt{n\log p_n}\ll p_n\ll n$ admissible for hierarchical rate learning? Prove / refute / counterexample.
3. **Information decomposition:** what grows with $p_n$ — shared $\theta$, mixing law, assignments — without treating $\widehat\beta_j$ as i.i.d. prior draws.
4. **Mixture ECM:** verify denominator boundedness; responsibility obstruction; do not assume support recovery.
5. Full source oracle theorems (HMZ/ZZ/FL/FP) beyond regime markers.

## Next tasks

1. Prove or refute `MatchingScaleDiverges` under `ExactPowerInLearningWindow`.
2. Sparse-rate bridge `WeightOracleSparseHD ↔` Johnson HD form under `q=w/n`.
3. One non-Gamma Bernstein penalty with estimated hyperparameters, or obstruction.
4. Scalar/orthogonal GLM: learned weights ⇒ selection under corrected C.2, then HD extension.
5. Optional simulations for $\alpha\in(0,2)$ — discovery only, not proof substitutes.
