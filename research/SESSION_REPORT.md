# Session report — Hierarchical iid rate learning (constructive oracle track)

## Session 2026-12-11 (b) — Beyond orthogonality (issue #9)

Heads:
- LeanWiki PR #10, branch `research/8-weighted-lasso-design-em` (P0; issue #8); squash-merged as `a40ec39`.
- LeanWiki PR #11, branch `research/9-gamma-exp-hyperparameter-nonexistence` (P1; issue #9); squash-merged as `d28e597`.
- glm-oracle branch `research/9-beyond-orthogonality`, pin LeanWiki main `d28e597`.

| Item | Status |
| --- | --- |
| GLM / generalized-EM monotonicity (any log-likelihood) | **formalized** (PR #10) |
| Weighted-LASSO optimality and uniqueness (`p > n` allowed) | **formalized** (PR #10) |
| Oracle-region invariance under a restricted eigenvalue only | **formalized** (PR #10) |
| Null-start entry under strict sign-irrepresentability | **formalized** (PR #10) |
| Oracle event: probability → 1, `O(1/n)` to the restricted LS oracle uniformly in `m ≥ 2` | **formalized** (PR #10) |
| Law transfer for deterministic indices | **formalized**; the oracle Gaussian limit is a hypothesis (analytic) |
| Random indices; measurable selection; trajectory convergence; relaxed entry | analytic / open |
| Joint MAP nonexistence for free `c` and free `a`; hyperprior results | **formalized** (PR #11) |
| Non-identifiability of `c` | analytic |
| P2 corrections (Theorems C, D; indices; estimator types) | applied |
| Simulations, 7 designs | executed; not used as proof |

Axiom audit: 23/23 (PR #10) and 10/10 (PR #11), standard axioms only, local. Remote CI: LeanWiki PR #10 passed (run 48873681805); LeanWiki PR #11 passed (run 48875874913); glm-oracle PR #10 passed (run 48877322976).

## Session 2026-12-11 — Gamma–Exponential joint EM witness (directive P0)

Heads:
- LeanWiki `17bfb65a3d531faf5563985a742c4a66a10602dc` (main; squash merge of PR #7, branch `research/6-gamma-exp-joint-em` at `4d718c6`; same Lean sources as the earlier branch pin `a1d2a159`).
- glm-oracle branch `research/6-gamma-exp-joint-em` (issue #6).

| Item | Status |
| --- | --- |
| EM monotonicity, exact H-step, LS obstruction, null-start oracle region | **formalized** (LeanWiki); **remotely verified** |
| Theorem A (selection consistency, every iterate `m ≥ 1`) | **formalized**; **remotely verified** |
| Active-block CLT `N_s(0, I)` for any `M_k ≥ 2` | **formalized**; **remotely verified** |
| Weight = posterior mean of `λ` (semantic anchor) | **formalized** |
| Theorems B, C, D; trajectory contraction; existence of the global maximizer | **analytic only** (`research/joint-em-gamma-exp-proof.md`) |
| Simulation checks | executed (`experiments/results_gamma_exp_em.json`) |
| P1 (admissible `m_θ` families, GLMs) | pending |

Axiom audit: 18/18 standard locally. Remote CI: lean-wiki run 48831925248 passed ("Axiom audit passed: 2274 LeanWikiLib declarations"); glm-oracle run 48832672391 passed ("1653 GlmOracle and 2274 LeanWikiLib declarations"). Local compile: `lake env lean` EXIT=0 on all three modules. Local `lake build` is blocked by the proofwidgets JS issue.

Date: 2026-12-09 (continuation)

Audited baseline HEADs at session brief:
- LeanWiki: `152b915050749e674c66cbce440f8dc53716d432`
- GLM Oracle: `707dadeae81db030f45538f2e9be5cfb7f25bf5d`

Session-end LeanWiki HEAD: `c7d9b1e7c5813753f2deacab610287c7b51b5ef7` (plus subsequent CF commit if present — see Commits).

## Scientific invariant

Central hierarchy: `Y|β ∼ GLM`, `β_j|λ_j ∼ Laplace(λ_j)`, `λ_j|π iid ∼ π`, with unknown common `π` learned from data. No spike-and-slab, inclusion indicators, prescribed component count, external L0, or oracle hyperparameter sequences as hypotheses of the general problem. Families are allowed only as constructive witnesses. Distinguish ordinary EM, refined MM, authentic marginal learning, and joint MAP.

## Results this session

### 1. Two-point activation cost = Bernoulli KL (P0) — **verified in Lean**

Module: `lean-wiki/.../ActivationCostTwoPoint.lean`  
Commit: `d6490278f1afbf92e50db9c0e4aeb1f01d310002`

| Declaration | Status |
| --- | --- |
| `0 < h(t) < 1`, `1-h = L e^{-Lt}/m` | verified |
| `log(h(t)/h(0)) = ρ(t)-H t` | verified |
| `log((1-h(t))/(1-h(0))) = ρ(t)-L t` | verified |
| `g(t) = KL(q_t‖q_0)` | verified |
| Bregman `KL(q_s‖q_t) = ρ(s)+(t-s)w(s)-ρ(t)` | verified |
| `HasDerivAt ρ' = w`, `g' = t Var` | verified |
| `g ≥ 0`; `g(t)>0` for `t>0`, `L≠H` (MVT + disc.) | verified |
| Refined majorant `M(t\|s)=w(s)t+g(s)1_{t>0}`: `ρ≤M`, contact, `M(0)=\ρ(0)` | verified |

Compile: `lake build …ActivationCostTwoPoint` + `AxiomAuditActivationCostTwoPoint` EXIT=0.  
Axioms: `{propext, Classical.choice, Quot.sound}` only. No `sorry`/`admit`.

### 2. Intrinsic threshold bridge (P0, partial) — **verified in Lean**

Module: `…/Optimization/RefinedMajorantThreshold.lean`  
Commit: `dd07643`

| Declaration | Status |
| --- | --- |
| `twoPointAbsThreshold = w/a + √(2g/a)` | verified |
| Positive update ⇒ soft candidate, strict beat of zero | verified |
| Active branch = `|Z|-w/a` = frozen `magnitudeStep` | verified |
| Two-update lock under **recalibrated** contact | **open** (soft-threshold is not idempotent; requires antitone `w` + monotone `g`) |
| Inf representation `𝒯_a(π)=inf_s[…]=inf_{t>0}[t/2+ρ(t)/(a t)]` | **open** (analytic; exchange of infima pending) |

Axioms audited: std only.

### 3. Joint-norm deterministic bridge — **verified in Lean**

Module: `…/Analysis/Normed/FinMaxToEuclidean.lean`  
Commit: `c7d9b1e`

`‖v‖₂ ≤ √s · ε` whenever `|v_j|≤ε` for all `j : Fin s`.  
Statistical packaging `√n‖β̂_S^{(k)}-Z_S‖₂ →ₚ 0` and multivariate Slutsky / random stopping still **open** in glm-oracle (coordinate CLT already verified).

### 4. Authentic marginal CF algebra (P0 witness engine) — **verified in Lean**

Module: `…/Probability/LaplaceGaussianCF.lean`

Algebraic identity
`twoPointHierarchicalNullCF n L H η √n = e^{-1/2}[η L²/(L²+n)+(1-η)H²/(H²+n)]`
under the Laplace CF factor. This is **not** yet the full authentic `J_n` maximizer theorem.

### 5. Joint `ℓ²` lift (P0 partial) — **verified in Lean**

Module: `glm-oracle/GlmOracle/JointActiveL2.lean`  
Commit: (see glm HEAD)

| Declaration | Status |
| --- | --- |
| `euclideanNorm_le_of_max_le_div_sqrt` | verified |
| `sqrt_n_euclidean_le_of_forall_sqrt_n_abs_le` | verified |
| In-prob packaging on LearnOracleSupport events | **open** |
| Multivariate Slutsky + random stopping `K_n` | **open** |

### 6. Calibrated oracle / authentic learning — status

| Target | Status |
| --- | --- |
| Frozen/adaptive calibrated active-`B̂`: support, rates, univariate CLT | **verified** (prior sessions; classify as **calibrated-prior oracle**, not NPMLE) |
| Joint `N_s(0,I_s)` + measurable stopping `K_n` | deterministic `ℓ²` bridge **verified**; Slutsky/stopping **open** |
| Authentic `J_n(η,H)` maximizer rates | **open** (CF engine started; full Hellinger/grid argument in progress) |
| Prior-family-free entropic transfer | **open** |
| Regularized nonparametric existence / Carathéodory | **open** |

## Obstacles (precise)

1. Soft-threshold is **not** a projection: for `thr < Z ≤ 2 thr`, `soft(soft(Z)) = 0 ≠ soft(Z)`. Support lock under recalibrated contacts needs the antitone-`w`/increasing-`g` argument, not idempotence.
2. Authentic marginal rates proof subagent (GPT-5.5) blocked by weekly usage; Grok follow-up launched.
3. Host disk/RAM: keep `LEAN_NUM_THREADS=1`; do not redirect large lake logs to Temp.
4. glm-oracle push previously 403 (auth); LeanWiki ahead of origin by several commits — push when authorized.

## Commits (LeanWiki, this session)

1. `d649027` — Prove two-point activation cost equals Bernoulli KL with refined majorant.
2. `dd07643` — Bridge two-point activation cost to intrinsic hard/soft threshold.
3. `c7d9b1e` — Add Euclidean-vs-max-norm comparison on Fin s.
4. (LaplaceGaussianCF commit immediately following).

GLM Oracle: documentation updates this session; no new verified glm Lean decls yet beyond prior calibrated path.

## Next obligations (dependency order)

1. Package joint `Fin s` CLT + stopping rule in glm-oracle using `FinMaxToEuclidean` + existing uniform max gap.
2. Close authentic `J_n` rates (Hellinger + grid) analytically, then formalize.
3. Entropic binary-reduction oracle transfer; specialize to learned two-point rates.
4. Regularized nonparametric existence (`𝒫_L`, directional condition, ≤ p+2 atoms).
5. Infimum representation of `𝒯_a` and recalibrated two-step support lock.
