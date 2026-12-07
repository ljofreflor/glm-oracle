# glm-oracle research frontier

Updated after semantic audit of Johnson C.2 and NEG≠GDP (2026-12-07).

## Corrected interfaces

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

## Verified project Lean

| Declaration | Status |
| --- | --- |
| `gammaOracleWeight_eq` | proved (benchmark) |
| `gammaJohnson_oracleSparse_of_rates` | proved with corrected √n / `q=w/n` |
| `gamma_weight_implies_johnson_unbiased` | proved |
| `InverseDesign.exists_laplace_measure_of_bernstein` | proved |
| `InverseDesign.one_step_quadratic_isMinOn` | proved (KKT half) |
| `SatisfiesWeightOracle` / `InverseDesignGoal` | defined |

## Primary open problem (inverse prior design)

Characterize proper mixing families `π_θ` and data-driven rules `T` such that
learned weights satisfy `SatisfiesWeightOracle` for regular GLM scores.
Do not assume Gamma. Use Bernstein–Widder existence, weighted KKT, and the
corrected C.2. Concrete non-Gamma construction or impossibility is next.

## Next tasks

1. Prove sparse-rate bridge `WeightOracleSparse ↔ OracleSparse` under `q=w/n`.
2. Scalar/orthogonal GLM: show learned weights ⇒ selection via corrected C.2.
3. Construct one non-Gamma Bernstein penalty with estimated hyperparameters, or
   prove an obstruction for a natural learning rule class.
4. Specialize C.1 to logistic/Poisson (`ExpFamilyCumulant`).
