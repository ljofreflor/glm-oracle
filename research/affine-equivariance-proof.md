# Affine-equivariant hierarchical EM-LASSO: whole-trajectory equivariance and oracle transfer

Issue: glm-oracle #30 (RQ10, #18). LeanWiki: issue #33, PR #34, merged as `9db2f15`. Builds on issue #28 (`scale-family-oracle-proof.md`; LeanWiki `c7ca66a`).

Status labels follow `THEOREMS.md` (rows AF1–AF16). Lean names refer to the modules
- `Statistics.AffinePredictorTransform` (**APT**),
- `Optimization.WeightedLassoEquivariance` (**WLE**),
- `Shrinkage.ScaleFamilyEMEquivariance` (**SFE**),
- `Statistics.AffineOracleTransfer` (**AOT**).

PR #34 is merged as `9db2f15` (main CI run 49176410034 passed). The formal scope of each statement is listed in `THEOREMS.md`, rows AF1–AF16; statements described below as analytic or not formalized remain so.

## 0. Setting and what is proved

- **Data and loss.**
  - Data `(X, y)` with `X ∈ ℝ^{n×p}` and an unpenalized intercept.
  - Linear predictor `η = β₀1 + Xβ`.
  - The negative log-likelihood is `L(η)`, a function of the linear predictor only: Gaussian with known σ, logistic, Poisson, or any GLM with known dispersion.
- **Group.** `G = {(d, b) : d ∈ (ℝ∖{0})^p, b ∈ ℝ^p}` acts on designs by `X' = XD + 1bᵀ`, with `D = diag(d)`.
- **Hierarchy (intrinsic rates).**
  - `β_j | r_j, X ~ Laplace(s_j(X) r_j)`;
  - `r_j = H U_j`, with `U_j` iid of density `g(u) = Cu^{a−1}e^{−V(u)}`;
  - `H ~ Exp(c)`, and a flat prior on `β₀`;
  - `s_j(X) > 0` is an equivariant scale: `s_j(XD + 1bᵀ) = |d_j| s_j(X)`.
- **Notation.**
  - Intrinsic coefficients `θ_j = s_jβ_j`.
  - Intrinsic magnitudes `t_j = |θ_j|`.
  - `ψ(u) = uV'(u)`.
  - `M_k(x) = ∫u^k e^{−xu} G(du)`.
- **Main result (AF9, Lean `SFE.selTraj_equivariant`).** Assume a convex loss, positive scales, `ψ` nondecreasing and `c > 0`, and use the intrinsic tie-break β-step. Start from related states, `x'^{(0)} = T x^{(0)}`. Then for **every** `k ≥ 0`:

  `Ŝ^{(k)}(X', y) = Ŝ^{(k)}(X, y)`,  `β̂'^{(k)} = D⁻¹β̂^{(k)}`,  `Ĥ'^{(k)} = Ĥ^{(k)}`.

  This holds for finite samples. Convergence, the true support and uniqueness of the LASSO step are not assumed.
- **Oracle guarantees.** They transfer through the standardized design (AF12–AF13).

## 1. The group (P0 §3)

**Proposition 1.1** (APT `linPred_affParam`, `affParam_ne_zero_iff`, `affParamEquiv`, `affParam_comp`).
- **Statement.**
  - Put `T_{d,b}(β₀, β) = (β₀ − bᵀD⁻¹β, D⁻¹β)`.
  - Then `η(X', T(β₀,β)) = η(X, β₀, β)` and `supp(D⁻¹β) = supp(β)`.
  - `T` is a bijection with inverse `(β₀', β') ↦ (β₀' + bᵀβ', Dβ')`.
  - Composition: `(d, b)` followed by `(d', b')` is the design map `(d'd, d'b + b')`, and `T_{d',b'} ∘ T_{d,b} = T_{d'd, d'b+b'}`.
- **Proof.** `(XD + 1bᵀ)D⁻¹β + (β₀ − bᵀD⁻¹β)1 = Xβ + β₀1`. Since `d_j ≠ 0`, `β_j/d_j = 0` iff `β_j = 0`. The rest is algebra. ∎

The elementary map of RQ10 is the case `d = (1,…,A,…,1)`, `b = (0,…,B,…,0)`, which gives `β'_j = β_j/A` and `β₀' = β₀ − Bβ_j/A` (`affParam_elementary`). Negative `A` is allowed throughout.

**Out of scope: mixing columns** (APT `mixing_changes_support`). Take `X` with rows `(1,0),(0,1),(0,0)` and `X' = XM`, `M = [[1,1],[0,1]]`. The predictor `X(0,1)ᵀ` has support `{1}` in `X`. Its unique representation in `X'`, with an intercept, is `β₀' = 0`, `β' = (−1, 1)`, with support `{0, 1}`.

## 2. Equivariant scales, invariants, constant columns

**Proposition 2.1** (APT `colMean_affDesign`, `colSd_affDesign`, `colCNorm_affDesign`, `cInt_affParam`, `mul_affParam`, `abs_mul_affParam`).
- **Statement.**
  - `x̄'_j = d_j x̄_j + b_j`.
  - The empirical standard deviation (1/n convention) and the centered norm `‖X_j − x̄_j1‖` are multiplied by `|d_j|`.
  - The centered intercept `γ = β₀ + x̄ᵀβ` is invariant.
  - `θ'_j = sign(d_j)θ_j`, so `t'_j = t_j`.
- **Proof.** The centered column is `d_j(X_j − x̄_j1)`. Then `β₀' + x̄'ᵀβ' = β₀ − bᵀD⁻¹β + Σ_j(d_jx̄_j + b_j)β_j/d_j = β₀ + x̄ᵀβ`, and `|d_j|s_j · β_j/d_j = sign(d_j)s_jβ_j`. ∎

**Robust scales.** The median absolute deviation about the median is equivariant when the median is defined symmetrically (the midpoint of the two central order statistics for even `n`): `med(aX + b) = a·med(X) + b`, and `MAD(aX + b) = |a|·MAD(X)`. It is strictly positive iff more than half of the entries differ from the median. Quantile-based scales are equivariant only for symmetric quantile definitions (`Q_p(−X) = −Q_{1−p}(X)`). These are analytic remarks and are not formalized.

**Constant columns** (APT `colSd_eq_zero_iff`, `colSd_affDesign_pos_iff`).
- `sd_j = 0` iff column `j` is constant. Since `d_j ≠ 0`, constancy is preserved by the group.
- A constant column is collinear with the intercept, so `β_j` is not identifiable and the prior `Laplace(0·r_j)` is the improper flat law.
- **Convention:** constant columns are removed, i.e. `β_j ≡ 0` for them. The removed set is the same for `X` and `X'`, so the convention is equivariant. It fixes the identifiability problem without changing the linear predictor class, because the intercept absorbs the column.
- All results below assume `s_j > 0` for the remaining columns.

## 3. Priors compatible with affine invariance (P0 §4)

- **Natural transformation.** If `β_j | λ_j ~ Laplace(λ_j)` and `β'_j = β_j/d_j`, then `β'_j | λ_j ~ Laplace(|d_j|λ_j)`, so the natural transformation is `λ'_j = |d_j|λ_j`. Moreover `λ'_j|β'_j| = λ_j|β_j|`.
- **Intrinsic rates.** With `λ_j = s_j(X) r_j`, the intrinsic rates `r_j = λ_j/s_j` are invariant.

**Theorem 3.1 (characterization; SFE `prior_equivariant_iff`, both directions proved).**
- **Setting.** Let `𝒟` be a class of designs closed under the group, and let `s` be an equivariant scale with `s_j(X) ≠ 0` on `𝒟`.
- **Statement.** A family `X ↦ P_X` of laws of `λ ∈ ℝ^p` is equivariant, i.e. `P_{XD+1bᵀ} = (λ ↦ |d|⊙λ)_# P_X`, **iff** the intrinsic law `Q_X = (λ ↦ λ/s(X))_# P_X` is constant on orbits: `Q_{XD+1bᵀ} = Q_X`.
- **Proof.**
  - (⇒) `(λ ↦ λ/(|d|s))∘(λ ↦ |d|λ) = (λ ↦ λ/s)`.
  - (⇐) `P_X = (r ↦ s⊙r)_# Q_X` because `s ≠ 0`. Then `P_{X'} = (r ↦ |d|s⊙r)_# Q_X = (|d|⊙)_# P_X`. ∎

**Consequences.**
- **Sufficiency.** Every equivariant prior is of the form `λ = s(X) ⊙ r` with `r ~ Q_X`. Here `Q_X` may depend on the design, but only through a maximal invariant of the group action; for example, the standardized centered design up to column sign changes.
- **Design-free law.** The construction of this iteration, `r_j = HU_j` iid with a law that does not depend on `X`, is the special case `Q_X ≡ Q` (`prior_equivariant_of_intrinsic`).
- **Necessity.** No equivariant prior with a design-free intrinsic law escapes the representation. A prior whose intrinsic law depends on, say, `‖X_j‖` in original units is not equivariant.

What Theorem 3.1 does **not** say: that `s` must be the standard deviation. Any equivariant positive scale works. Two such scales differ by an invariant factor `s̃_j/s_j`, which can be absorbed into `Q_X`.

## 4. The objective (P0 §5)

**Proposition 4.1** (SFE `laplaceDens_affine`, `laplaceMix_affine`, `laplaceMix_intrinsic`, `logPost_stateMap`).
- **Statement.**
  - The conditional density is `p(β_j | r_j, X) = (s_jr_j/2)e^{−r_js_j|β_j|}`, and `p(β'_j | r_j, X') = |d_j|·p(β_j | r_j, X)`.
  - For every mixing measure `G_H` (proper or improper), the marginal `p(β_j | H, X) = ∫p(β_j|r,X)G_H(dr) = s_j·m_H(t_j)/2`, with `m_H(t) = ∫re^{−rt}G_H(dr)`, inherits the same factor.
  - Hence `J_{X'}(T(β₀,β), H) = J_X(β₀, β, H) + Σ_j log|d_j|`, where `J_X = −L(η) + Σ_j[log s_j + log(m_H(t_j)/2)] + log π(H)`.
- **Proof.** `|d|s·r·|β/d| = s·r·|β|`, and the Jacobian of `β ↦ β/d` is `1/|d|`. The intercept carries a flat prior. The map `β₀ ↦ β₀ − bᵀD⁻¹β` is a shear with unit Jacobian, so the flat prior is invariant. ∎

**Remarks.**
- **Jacobians.** The full Jacobian of `T` on `(β₀, β)` is `∏|d_j|⁻¹`. The density identity above is exactly its reciprocal, so `J` changes by a constant.
- **Normalizers.**
  - Normalizers that depend on hyperparameters, such as `C(a)` in `g`, `c` in `π(H)` and the factor `1/H` in `g_H(r) = g(r/H)/H`, are kept. They do not depend on `X` and do not change.
  - For the improper `a = 0` variant, `m_H(t) < ∞` for `t > 0`, and the identity holds wherever `J` is finite.
- **Objective versus MAP.** The constant `Σ log|d_j|` does not depend on `(β₀, β, H, a, c)`, so the sets of maximizers correspond: `argmax J_{X'} = T(argmax J_X)`. Existence for one design is equivalent to existence for the other. The same holds for the nonexistence results for the joint MAP in `(β, H, a, c)`, which therefore transfer unchanged. A single-valued MAP *estimator* is equivariant only after an equivariant selection (§6).

## 5. The E-step (P0 §6)

- **Latent variables.** The latent variables are the intrinsic rates `r_j`, as in `ScaleFamilyEM`: the complete-data log density contains `log g_H(r_j) = log g(r_j/H) − log H`. The posterior of `r_j` given `(β, H, X)` is `∝ r e^{−rt_j}G_H(dr)`. It depends on `(t_j, H)` only, so it is **identical** for `(X', Tx)`.
- **Weights.**
  - The intrinsic weight is `ω_H(t) = E[r | t, H] = H M_2(Ht)/M_1(Ht)` (`scaleWeight`, `scaleWeight_eq_posteriorMean`).
  - The original-unit weight is `w_j = s_jω_H(t_j)`, so `w'_j = |d_j|w_j` and `w'_j|β'_j| = w_j|β_j|` (SFE `emW_stateMap`).
  - Gamma (`emW_gamma`): `w_j = s_j(a+1)/(1/H + s_j|β_j|)`.
- **Why `r` and not `U`.** Replacing `r_j` by `U_j = r_j/H` as the latent variable changes the complete-data likelihood: `H` then enters through `Laplace(s_jHU_j)` rather than through `g_H`. The H-step becomes `p/H' = Σ_j t_jE[U_j | t_j, H] + c`. This is also an invariant rule, since it depends only on `t_j`, but it is a **different EM**. This document and `ScaleFamilyEM` use `r`.

## 6. The β-step (P0 §7)

**Theorem 6.1** (WLE `wlIntObj_affParam`, `isWLIntMin_affParam_iff`, `wlIntMinSet_affDesign`).
- **Statement.** For every loss `L` of the linear predictor, `F_{X'}(T x; |d|w) = F_X(x; w)` with `F_X(x; w) = L(η) + Σ w_j|β_j|`. Hence `𝓑_{X'}(|d|⊙w) = T(𝓑_X(w))`.
- **Hypotheses.** No convexity, uniqueness or `p ≤ n` is needed.

Three different statements are kept apart:

1. **Equivariance of the minimizer set.** This is Theorem 6.1.
2. **Equivariance of a selection.** Consider the tie-break `σ_X(𝓑)`, defined as the minimizer over `𝓑` of `q_X(β₀, β) = (β₀ + x̄ᵀβ)² + Σ_j(s_jβ_j)²` (squared centered intercept plus squared intrinsic coefficients).
   - It is equivariant: `q_{X'}∘T = q_X` (`qForm_affParam`, `isTieBreak_affParam_iff`).
   - It is **unique** when `L` is convex, `w ≥ 0` and `s_j ≠ 0`. The minimizer set is then convex, and the parallelogram identity `4q(mid) + q(x − y) = 2q(x) + 2q(y)` forces `q(x − y) ≤ 0`, so `x = y` (`isTieBreak_unique`).
   - It **exists** when `L` is continuous and `𝓑 ≠ ∅`. The minimizer set is closed, `q` has bounded sublevel sets, and a continuous function attains its minimum on a compact set (`exists_isTieBreak`).
3. **Support invariance of the selected estimator.** This follows from 2 and Proposition 1.1.

**A non-equivariant tie-break.**
- Take two collinear columns `X_2 = 2X_1` (after centering) with equivariant weights. The minimizer set is a segment of `{β : β_1 + 2β_2 = γ*}` with `β_1, β_2` of the same sign. On that segment the intrinsic ℓ1 norm is constant, which is why a strictly convex `q` is needed.
- The **original-unit ℓ1** tie-break picks `β = (0, γ*/2)`, with support `{2}`.
- After rescaling column 2 by `1/4`, the same rule picks `(γ*, 0)`, with support `{1}`.
- The original-unit Euclidean tie-break keeps the support here, but its estimate `β'_2 = 2dγ*/(1+4d²)` is not `β_2/d`. Selecting by a norm of the original coefficients is therefore not equivariant.

**Coordinate descent.**
- Cyclic coordinate descent on the centered design, with the intercept profiled out, is itself equivariant in exact arithmetic. The update `soft(β_j + X_{cj}ᵀr/‖X_{cj}‖², w_j/‖X_{cj}‖²)` maps to `soft(…)/d_j` under the action.
- Its limit point is an equivariant selection when the start is equivariant. It is not the `q`-selection.
- Proximal gradient with a fixed step in original units is not equivariant. Its step size has units.

## 7. The H-step (P0 §8)

**Proposition 7.1** (SFE `isMStep_congr_abs`, `isMStep_intrinsic_affParam`).
- **Statement.** The exact H-step solves `Σ_j E_k[ψ(r_j/H⁺)] = ap + cH⁺`, where the expectations are under the posterior of `r_j` given `(t_j^{(k)}, H^{(k)})`. Both sides are invariant, so `H'^{(k+1)} = H^{(k+1)}`.
- **Uniqueness.** For nondecreasing `ψ`, the root is unique (`mStep_unique`).

**Gamma** (SFE `isMStep_intrinsic_gamma_iff`).
- `ψ(u) = u`, so the score is `Σ_jE[r_j]/H⁺ = ap + cH⁺`.
- This gives `H⁺ = hStep(a, c, p, Σ_j ω_H(t_j))`. It uses the **intrinsic** moments `Σω_j`, not the original-unit weights `Σw_j = Σs_jω_j`.
- The latter is not invariant (`originalUnits_hStep_not_invariant`): `hStep` is injective in its last argument, and `Σ|d_j|w_j ≠ Σw_j` in general. The earlier design-level algorithm `GammaExpEMDesign` uses `Σw_j` with `s ≡ 1` and is therefore not affine-equivariant.

**Learning `a`, `c` and shape parameters.**
- Any update that depends on the data only through the posterior laws of the intrinsic rates, the linear predictor and invariant quantities is invariant. This covers, for example, M-steps for `a` that maximize `Σ_jE[log g_{a,H}(r_j)]`.
- This is a compatibility statement only. The joint-MAP nonexistence theorems for `(β, H, a, c)` still apply, and fully endogenous learning of the hyperparameters is **not** resolved here.

## 8. The whole trajectory (P0 §9; main theorem)

- **State and step relation.** The state is `𝒳 = ((β₀, β), H)` and `T` acts as `(β₀, β, H) ↦ (T(β₀,β), H)`. The step relation `F_X(𝒳, 𝒳')` holds iff `(β₀', β') ∈ 𝓑_X(w(𝒳))` and `H'` is an exact H-step root.
- **Theorem 8.1 (conjugation; SFE `isAffEMStep_conj`).** `F_{X'}(T𝒳, T𝒳') ⇔ F_X(𝒳, 𝒳')`, i.e. `F_{X'}∘T = T∘F_X` as relations. Consequently trajectories correspond one-to-one (`isAffTraj_stateMap_iff`, `affTraj_eq_stateMap`).
- **Theorem 8.2 (equivariance of the selected trajectory; SFE `selTraj_equivariant`, `selTraj_support`).**
  - **Hypotheses.** Convex `L`, `s_j > 0`, `ψ` nondecreasing, `c > 0`, and `H^{(0)} > 0`. Both trajectories use the intrinsic tie-break β-step and the exact H-step, with `𝒳'^{(0)} = T𝒳^{(0)}`.
  - **Conclusion.** `𝒳'^{(k)} = T𝒳^{(k)}` for all `k`.
  - **Proof.** By induction. Both `𝒳'^{(k+1)}` and `T𝒳^{(k+1)}` solve the selected step from `T𝒳^{(k)}`, by Theorem 8.1 and equivariance of the tie-break. The tie-break is unique, since the weights are `≥ 0` because `H^{(k)} > 0`. The H-root is unique. ∎
- **Corollary 8.3.** `Ŝ^{(k)}(X', y) = Ŝ^{(k)}(X, y)`, `β̂'^{(k)} = D⁻¹β̂^{(k)}` and `Ĥ'^{(k)} = Ĥ^{(k)}` for all `k ≥ 0`, for finite samples. Convergence and the true support are not used.
- **Equivariant initializations.**
  - The null start `((β₀, 0), H₀)` is fixed by `T` (`stateMap_nullStart`). This includes the universal start `H₀ = nτ/R`, which does not depend on `X`.
  - The OLS start, when it is unique, is equivariant.
  - A start such as `β^{(0)} = 1` in original units is not equivariant.
- **Stopping rules.** A rule based on `|J^{(k+1)} − J^{(k)}|`, `‖η^{(k+1)} − η^{(k)}‖`, `‖|θ^{(k+1)}| − |θ^{(k)}|‖`, `|H^{(k+1)} − H^{(k)}|` or the duality gap gives the same stopping index for `X` and `X'`. A rule based on `‖β^{(k+1)} − β^{(k)}‖` in original units does not; see §11 for numerical counterexamples.
- **Non-vacuity.**
  - For the Gamma base law and orthogonally standardizable designs, exact trajectories exist (AOT `exists_affTraj_gamma`), and every exact trajectory is a selected one (`isSelTraj_of_isAffTraj_stdOrth`).
  - Existence of a selected trajectory for a general design and a general base law needs two inputs: existence of a minimizer, for which the Gaussian loss with `w > 0` is coercive (analytic); and existence of the H-root, which follows from the IVT (analytic, issue #28). Neither is formalized in general.

## 9. Oracle transfer (P0 §10)

- **Intrinsic beta-min.** `θ_{min,n} = min_{j∈S*} s_{n,j}|β*_{n,j}|`.
- **Standardization.**
  - Let `Z = XD + 1bᵀ` with `d_j = 1/s_j > 0` and `b_j = −x̄_j/s_j`. This is the standardized centered design, so `s_j(Z) = 1`.
  - By Corollary 8.3, the EM on `X` is the EM on `Z`, read in coordinates `θ = Sβ`. Every oracle statement about the EM on `Z` is therefore a statement about the EM on `X` in intrinsic units.

**Theorem 9.1 (deterministic transfer; AOT `isWLIntMin_stdOrth_iff`, `isAffTraj_stdOrth`, `affEM_oracle_transfer`).**
- **Setting.** Suppose the centered standardized columns are orthogonal: `1ᵀZ = 0`, `ZᵀZ = nI`.
- **Unique β-step.** The β-step has the unique minimizer `(ȳ, soft(w_j/n, ζ_j))`, with `ζ = Zᵀy/n`.
- **Reduction to the sequence model.** Every EM trajectory on `X` is, in `θ`-coordinates, a trajectory of the sequence-model scale-family EM with data `ζ`. The whole-trajectory theorem SF8 then gives: support `S` for all `m ≥ 1`, and `|θ_k^{(m)} − ζ_k| ≤ (a+1)/(nf_k)` for `m ≥ 2`.

**Theorem 9.2 (probability; AOT `zeta_model`, `tendsto_prob_affOracleEvent`).**
- **The data.** `ζ = D⁻¹β* + Zᵀε/n = θ* + Zᵀε/n`.
- **Conclusion.** Assume `Zᵀε/n` has the iid `N(0, 1/n)` law. Then, under the hypotheses of SF9 stated for `θ*` (beta-min `(2+ε)τ_n` in intrinsic units, `√(n log p) = o(p)`, `s` fixed), we have `P(Ŝ^{(k)}(X, y) = S* for all k ≥ 1) → 1` and `sup_{k≥2}√n‖θ̂_S^{(k)} − θ̂_S^{or}‖_∞ → 0`, where `θ̂^{or}_S = ζ_S`.
- **The law of `Zᵀε/n`.** For iid `N(0,1)` errors it is iid `N(0, 1/n)`, since the rows of `A = Zᵀ/n` are orthogonal with squared norm `1/n`. Proof by characteristic functions: for a functional `ℓ`, `E exp(iℓ(Aε)) = Π_i exp(−(Aᵀℓ)_i²/2) = exp(−‖ℓ‖²/(2n))`.
  - Lean: `GaussianOrthogonalImage.map_pi_gaussianReal_of_orthogonal_rows`, `map_noiseMap_gaussian`.
  - The conclusion is `tendsto_prob_affOracleEvent_gaussian`, with no law hypothesis. The general `tendsto_prob_affOracleEvent` keeps the law as a hypothesis, so it covers any noise with that image law.
  - The noise variance is normalized to `σ² = 1`, as in SF9.
- **The same conclusion for `X'`.** Combined with Corollary 8.3, every design `X'` in the orbit has the same selection event.

**Invariant functionals.**
- `R_G = E[U²]/E[U]` and `A_G = sup_x x M_2(x)/M_1(x)` are functionals of `G` alone. They do not depend on `X`, so they are invariant trivially.
- The design enters only through `s_j`, which is absorbed into `θ`.

**Original units.**
- `β̂_S − β̂^{or}_S = S_S⁻¹(θ̂_S − θ̂^{or}_S)`. If `√n(θ̂^{or}_S − θ*_S) → N(0, Σ_S)`, then `√n(β̂^{or}_S − β*_S) → N(0, D_SΣ_SD_S)` with `D = S⁻¹`.
- In the notation of the directive, where `D` is the design scaling `X' = XD`, this is `Σ'_S = D_S⁻¹Σ_SD_S⁻¹`.
- If the scales depend on `n`, a nondegenerate limit in original units requires `s_{n,j} → s_j ∈ (0, ∞)` on `S`. Otherwise each coordinate converges at its own rate `√n·s_{n,j}`.

**Four distinct notions.**
1. Exact support invariance (Corollary 8.3) is deterministic and holds for every `n`.
2. Selection consistency (Theorem 9.2) is asymptotic.
3. Equivariance of the estimate (`β̂' = D⁻¹β̂`) is exact.
4. Oracle normality concerns the active block and needs `p`-fixed or an `s`-fixed CLT on `ζ_S`; it is not formalized here.

Invariance alone does not imply any oracle property, and the oracle property is not used to derive invariance.

## 10. Non-orthogonal designs and GLM (P1 §11)

**Algorithmic equivariance, without asymptotics.**
- **Setting.** `L(η) = Σ_i[b(η_i) − y_iη_i]/φ` with fixed `φ`.
- **Score.** `X'_jᵀ(y − μ) = d_jX_jᵀ(y − μ) + b_j1ᵀ(y − μ)`. At any point where the intercept is optimal, `1ᵀ(y − μ) = 0`, so the score of column `j` scales by `d_j`. This is APT `corr_affDesign`; the score is the correlation with `u = y − μ`.
- **Fisher information.** The Fisher information of `(β₀, β)` transforms as `I' = J_T^{−ᵀ} I J_T^{−1}`, with `J_T = [[1, −bᵀD⁻¹], [0, D⁻¹]]`.
- **KKT conditions.**
  - The conditions are `1ᵀ(y − μ) = 0`, `X_jᵀ(y − μ) = w_j sign(β_j)` on the support, and `|X_jᵀ(y − μ)| ≤ w_j` off it.
  - They correspond under `w' = |d|w`, because `μ` depends on `η` only.
  - Dual feasibility on `{1ᵀu = 0}` is APT `dualFeasible_affDesign_iff`.
- **IRLS.**
  - The penalized IRLS subproblem at `η^{(k)}` minimizes `½(z − η)ᵀW(z − η) + Σ w_j|β_j|`, where the working response `z` and the weights `W` are functions of `η^{(k)}`.
  - Its quadratic term is a loss of the linear predictor, so Theorem 6.1 (WLE `isWLIntMin_affParam_iff`, stated for an arbitrary `L(η)`) gives equivariance of the IRLS subproblem.
  - Newton/IRLS without a penalty is affine-invariant (Boyd–Vandenberghe 2004, §9.5).
- **GEM steps.** The set of admissible GEM steps, i.e. steps that do not decrease `Q`, is equivariant as a relation. A specific GEM implementation is equivariant iff its inner algorithm is; cyclic coordinate descent on the centered design is.
- **Dispersion.** A dispersion update `φ̂ = Σ_i(y_i − μ_i)²/V(μ_i)/(n − df)` depends on `η` and on the support size only, so it is invariant. This includes the Gaussian `σ̂²` update.

**Statistical transfer.**
- Oracle results for non-orthogonal designs are stated on the standardized design. The existing primal-dual witness results (`GammaExpEMDesign`) use:
  - a restricted eigenvalue of `Z_S`;
  - column norms;
  - for entry from the null start, a sign-irrepresentable condition `‖Z_{S^c}ᵀZ_S(Z_SᵀZ_S)⁻¹ sign(θ_S)‖_∞ ≤ 1 − γ`.
- **Which conditions are invariant.** The raw-unit conditions are not. Their weighted versions on centered columns are: `|X_{cj}ᵀX_{cS}(X_{cS}ᵀX_{cS})⁻¹W_S sign(β_S)| ≤ (1 − γ)w_j` with `w ∝ s`.
- **Where irrepresentability is needed.** It is not needed for invariance (§8). In the existing results it is needed only for one-step entry from the null start; region invariance does not need it (`designEMStep_region`).
- **What is not done.** Transferring the design-level oracle theorem (`GammaExpEMDesignOracle`) to the intrinsic-rate H-step requires redoing its H-step bracket with intrinsic weights. That is left open (C15c).

## 11. Certificates (P1 §12) and the inverse Laplace problem (P1 §13)

**Certificates.**
- With an unpenalized intercept the dual feasible set is `{u : 1ᵀu = 0, |X_jᵀu| ≤ w_j}`. On it, `|X'_jᵀu| = |d_j||X_jᵀu|`, so feasibility is invariant (`dualFeasible_affDesign_iff`). Off it, translations matter (`corr_translation_ne`).
- The primal objective is invariant (Theorem 6.1), and the dual `½‖y_c‖² − ½‖y_c − u‖²` does not involve `X`. Hence the duality gap is invariant.
- **Gap Safe screening.** The test `|X_jᵀu| + r‖X_j − x̄_j1‖ < w_j` uses centered norms. Its outcome is invariant (`screenTest_affDesign_iff`). Its *validity* with an intercept follows from the Gap Safe argument on the subspace `1ᵀu = 0`, where `X_jᵀu = X_{cj}ᵀu`; this step is analytic and not formalized.
- **Stopping rules.** A stopping rule based on the gap is invariant; one based on `‖Δβ‖` in original units is not. Approximate β-steps with an invariant gap tolerance give equivariant *sets* of admissible approximate solutions.

**Inverse Laplace problem.**
- **Penalty and weight.** In intrinsic magnitudes the marginal penalty is `ρ(t) = −log(m_H(t)/m_H(0))`, so the coordinate penalty is `ρ(s_j|β_j|)`. The weight in original units is `w_j(β) = s_jω(s_j|β|)`.
- **Laplace transforms.** The rate measure in original units is `(s·)_#π_r`, with Laplace transform `L_{π_X}(t) = L_{π_r}(st)`.
- **Boundary atoms.**
  - An atom at `r = ∞` (the singular part of `InverseWeight`/`SingularPenalty`) has the same mass after scaling, since `s·∞ = ∞`.
  - The jump at zero `κ1{t > 0}` equals `κ1{β_j ≠ 0}`, which is invariant.
- **Conclusion.** The inverse Laplace characterization and its singular boundary component are therefore stated once, on intrinsic magnitudes, and hold for every design in the orbit. No new singular prior is introduced.

## 12. Counterexamples (P0 §14)

| Mechanism | Counterexample | Status |
|---|---|---|
| LASSO without standardization | Column `(1, −1)`, `y = (1, −1)`, weight 1. The coefficient is selected; after rescaling the column by 1/4 every minimizer sets it to 0 | Lean `unstandardized_lasso_not_invariant`; numerical (§13) |
| Free rates in original units (Park–Casella type, `GammaExpEMDesign`) | H-step `hStep(Σw_j)` changes under rescaling | Lean `originalUnits_hStep_not_invariant(_example)`; numerical |
| Penalized intercept | Penalty `w_0|β₀|`: `T` changes `β₀` by `−bᵀD⁻¹β`, so the penalty changes and the minimizers no longer correspond | analytic |
| Incompatible start | `β^{(0)} = 1` in original units maps to `D⁻¹1 ≠ 1` | analytic |
| Non-equivariant tie-break | ℓ1-minimal original coefficients on a collinear pair select different supports | analytic (§6) |
| Stopping rule in original units | EM stopped by `max|Δβ| < 10⁻⁴` stops at different iterations for `X` and `X'` | numerical (§13) |
| Mixing columns | Support `{1}` becomes `{0, 1}` | Lean `mixing_changes_support` |
| Translation without `1ᵀu = 0` | Correlations shift by `b_jΣu_i` | Lean `corr_translation_ne` |

None of these properties is attributed to the hierarchy. Support invariance is a property of the reparametrization together with design-equivariant rates and an exact, invariant H-step. The hierarchy contributes the learned weights and the H-learning, and this section shows that they are compatible with the reparametrization.

## 13. Numerical experiments

Script: `experiments/sim_affine_equivariance.py`; results: `experiments/results_affine_equivariance.json`; summary: `experiments/summarize_affine_equivariance.py`. Findings are in §13.1.

**Setup.**
- Seed 20261214. Gamma hierarchy with `a = c = 1`; half-normal hierarchy `hn_intr`. EM with `K = 30` iterations and `δ = 0.1`.
- Four designs:

  | design | n × p | replications |
  |---|---|---|
  | `orth` | 200 × 50 | 20 |
  | `corr` (AR(0.6)) | 200 × 50 | 20 |
  | `rankdef` (last column `3·x₀ + 5`) | 100 × 60 | 20 |
  | `highdim` | 100 × 300 | 10 |

- Transform: `|d_j| = 10^{U(−3,3)}` with random signs, `b_j = 10^{U(0,2)}·N(0,1)`. The same `y` is used for `X` and `X'`.
- Inner solver: coordinate descent with an unpenalized intercept and the intrinsic stopping rule. The tie-break is not exercised numerically, because the solver returns one minimizer.

### 13.1 Findings

**Single-fit LASSO variants.** Mean support difference `dS`; `eth` is the intrinsic-coefficient error.

| design | `lasso_raw` dS | `lasso_std` dS | `lasso_std` eth | `alasso_std` dS |
|---|---|---|---|---|
| orth | 18.2 | 0 | ≤ 7.4e−14 | 0 |
| corr | 20.0 | 0 | ≤ 1.2e−13 | 0 |
| rankdef | 24.2 | 0 | ≤ 5.6e−13 | 0 |
| highdim | 91.7 | 0 | ≤ 9.6e−14 | 0 |

- The unstandardized LASSO changes support in every replication.
- `lasso_raw` on `X'` adds 16–88 false positives and about 2–3 false negatives, against 0.2–2.0 false positives on `X`.

**EM methods, maximum over replications and all 30 iterations.**

| design | `gamma_intr`: reps with dS>0 | max eth | max rel. eH | `hn_intr`: reps with dS>0 | max eth | max rel. eH |
|---|---|---|---|---|---|---|
| orth | 0/20 | 1.3e−13 | 1.1e−15 | 0/20 | 1.1e−7 | 1.5e−7 |
| corr | 0/20 | 2.5e−13 | 6.3e−14 | 0/20 | 4.4e−9 | 1.3e−7 |
| rankdef | 0/20 | 6.4e−12 | 1.1e−12 | 0/20 | 2.6e−9 | 1.3e−7 |
| highdim | 0/10 | 4.9e−13 | 1.7e−14 | 0/10 | 5.9e−13 | 1.1e−10 |

- `gamma_intr` (closed-form H-step) and `hn_intr` (numerical H-step) keep the same support at every iteration of every replication.
- `gamma_intr` errors are at machine precision.
- `hn_intr` errors are about 1e−7. They come from the tolerance of the scalar numerical optimizer in the H-step and propagate to `β` through the weights; they are not a failure of equivariance.
- The EM method with an original-unit H-step and original-unit moments (`pc_free`) changes support in every replication (20/20, 20/20, 20/20, 10/10). Its relative weight error is about 1, and on `X'` it reaches 14–59 false positives at iteration 30.
- In `highdim`, the duality gaps of `pc_free` differ by up to 21, because it solves different LASSO problems on `X` and `X'`. For the equivariant methods the gap difference stays at or below 2e−10.
- Distance to the oracle at iteration 30, `√n·max_{j∈S}|θ̂_j − θ̂^{or}_j|` in intrinsic units, where `θ̂^{or}` is the least-squares fit on the true support `S` (computed on `X`; not defined for `highdim`): 0.20–0.28. Because `eth` is at most 1.1e−7, the same value holds for `X'` to that tolerance.

**Stopping rules.**
- The Gamma intrinsic EM was stopped at `max|Δ·| < 10⁻⁴`.
- With differences measured in original units, the stopping iterations on `X` and `X'` differ in 17/20, 18/20, 19/20 and 10/10 replications; examples are `(3, 17)` and `(4, 19)`.
- With differences measured in intrinsic units, they never differ.

**Inner-solver stopping rule.** Standardized LASSO with tolerance 1e−6; max eth by rule:

| design | original-unit rule | intrinsic rule |
|---|---|---|
| orth | 7.4e−14 | 7.4e−14 |
| corr | 1.9e−6 | 1.2e−13 |
| rankdef | 3.6e−7 | 5.6e−13 |
| highdim | 1.7e−7 | 9.6e−14 |

- In the orthogonal design both rules stop at the same pass.
- Elsewhere the original-unit rule breaks exact equivariance, at the level of the solver tolerance.

**Conclusion.**
- The numbers match Theorem 8.2: with intrinsic rates, the intrinsic H-step and intrinsic stopping, the computed trajectories agree up to floating-point and optimizer tolerance.
- They also match the counterexamples of §12: unstandardized penalties, original-unit H-moments and original-unit stopping rules all break the invariance, by large margins in the first two cases.
- These are numerical observations for the stated designs, not a proof. The proof is §8, with Lean declarations listed in `THEOREMS.md`, rows AF1–AF16.

Figure: `experiments/figures/affine_equivariance_dS.png`, support difference by iteration for `pc_free` versus the intrinsic methods.

## 14. Literature and originality (§16)

**Known results:**
- **The LASSO is not scale-equivariant, and standardization is the convention.** Tibshirani (1996) assumes standardized predictors; Hastie–Tibshirani–Friedman, *ESL* §3.4.1, say so explicitly; glmnet (Friedman–Hastie–Tibshirani 2010) standardizes by default.
- **The standardized LASSO is scale-invariant**, with penalty `λΣσ̂_j|θ_j|`; so is the adaptive LASSO with an OLS pilot and `γ = 1` (Lee–Shi–Gao 2022).
- **Scaling local shrinkage scales by `s_j` is equivalent to standardizing** (Piironen–Vehtari 2017, §2.1).
- **g-priors are invariant under linear reparametrization**, including column mixing (Zellner 1986; Liang et al. 2008).
- **Exact EM is invariant under bijective reparametrization** (Kunstner–Kumar–Schmidt 2021, citing Varadhan–Roland 2004).
- **Newton's method is affine-invariant** (Boyd–Vandenberghe 2004).

**Not found in the literature** (search of 2026-12-13, see `REFERENCES.md`):
- a statement and proof that the EM trajectory of a *hierarchical* Laplace-rate model with *learned* global scale and an unpenalized intercept is exactly equivariant at every iteration, including the H-step with intrinsic rather than original-unit moments and an equivariant tie-break for non-unique LASSO steps;
- the characterization of equivariant rate priors (Theorem 3.1);
- the transfer of a whole-trajectory oracle theorem through the standardized design.

We present the support invariance itself as a consequence of known principles: reparametrization invariance of EM, and the standardized LASSO. The contribution is:
- the verification that every component of this estimator (prior, E-step, H-learning, tie-break, initialization, stopping) is compatible with the group;
- the counterexamples showing that natural alternatives are not compatible (H-step in original units, original-unit tie-break and stopping rules);
- the oracle transfer;
- formal verification of all of the above in Lean.
