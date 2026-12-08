# References

## Ingested into LeanWiki

| Cite | Role for this project | LeanWiki entry |
| --- | --- | --- |
| Armagan, Dunson, Lee (2013). Generalized double Pareto shrinkage. *Statistica Sinica* 23:119–143. DOI [10.5705/ss.2011.048](https://doi.org/10.5705/ss.2011.048); arXiv [1104.0861](https://arxiv.org/abs/1104.0861) | Concrete Gamma mixer on Laplace rates; EM / one-step weighted LASSO; Gaussian-model oracle theorems | [src:armagan2013gdp](../../lean-wiki/wiki/sources/armagan2013gdp.md) |
| Griffin & Brown (2007). Bayesian adaptive lassos with non-convex penalization. CRiSM 07-2v2. [WRAP](https://wrap.warwick.ac.uk/id/eprint/35537/) | NEG mixes on `λ²` (**distinct** from GDP Gamma-on-`λ`); MAP/EM antecedent | [src:griffinbrown2007neg](../../lean-wiki/wiki/sources/griffinbrown2007neg.md) |
| Leng, Tran & Nott (2010). Bayesian Adaptive Lasso. arXiv [1009.2300](https://arxiv.org/abs/1009.2300) | Coefficient-specific `λ_j`; Gamma-on-`λ²`; EB-EM / HB; LSA→GLM | [src:lengtrannot2010balasso](../../lean-wiki/wiki/sources/lengtrannot2010balasso.md) |
| Johnson, Lin & Zeng (2008). Penalized Estimating Functions…. *JASA* 103:672–680. DOI [10.1198/016214508000000184](https://doi.org/10.1198/016214508000000184); PMC [2850080](https://pmc.ncbi.nlm.nih.gov/articles/PMC2850080/) | Abstract C.2 oracle conditions for penalized estimating functions | [src:johnsonlinzeng2008pef](../../lean-wiki/wiki/sources/johnsonlinzeng2008pef.md) |
| Polson, Scott (2015). Mixtures, envelopes, and hierarchical duality. arXiv [1406.0177](https://arxiv.org/abs/1406.0177) | Shows `E[λ\|t]=φ'(t)` for Exp mixtures; soft-threshold M-step; log-penalty / double-Pareto envelope dual to Gamma–Laplace | [src:polson2015hierduals](../../lean-wiki/wiki/sources/polson2015hierduals.md) |
| Huang & Zhang (2012). Absolute penalized convex minimization. *JMLR* 13:1839–1864; arXiv [1112.6363](https://arxiv.org/abs/1112.6363) | Weighted `ℓ₁` for general convex losses / GLM; KKT, Bregman `Δ`, GIF oracle inequalities, multistage adaptive Lasso | [src:huangzhang2012apcm](../../lean-wiki/wiki/sources/huangzhang2012apcm.md) |
| Fan, Xue & Zou (2014). Strong oracle optimality of folded concave penalized estimation. arXiv [1210.5992](https://arxiv.org/abs/1210.5992) | LLA one-step ⇒ oracle local solution; algorithmic exact recovery | [frontier:literature-batch-2026-12](../../lean-wiki/wiki/frontiers/literature-batch-2026-12.md) |
| Hjort & Pollard (2011). Asymptotics for minimisers of convex processes. arXiv [1107.3806](https://arxiv.org/abs/1107.3806) | Convex argmin nearness / asymptotics template | same frontier (`ConvexArgmin`) |
| van de Geer & Bühlmann (2009). On the conditions used to prove oracle results for the Lasso. arXiv [0910.0722](https://arxiv.org/abs/0910.0722) | Compatibility / RE / irrepresentable hierarchy | same frontier (`DesignConditions`) |
| Pötscher & Schneider (2009). On the distribution of the adaptive LASSO estimator. arXiv [0801.4627](https://arxiv.org/abs/0801.4627) | Finite-sample / limiting distribution; necessary caveats for adaptive Lasso | same frontier |
| Wainwright & Jordan (2008). Graphical models, exponential families, and variational inference. DOI [10.1561/2200000001](https://doi.org/10.1561/2200000001) | Cumulant / exponential tilting identities for GLM | same frontier (`ExpFamilyCumulant`) |
| Wu (1983). On the convergence properties of the EM algorithm. DOI [10.1214/aos/1176346060](https://doi.org/10.1214/aos/1176346060) | EM monotonicity / stationary points | same frontier (`ExpectationMaximization`); IMS PDF pending |

## Diverging dimensionality (ingested 2026-12-08)

| Cite | Role for this project | LeanWiki entry |
| --- | --- | --- |
| Huang, Ma & Zhang (2008). Adaptive Lasso for sparse HD regression. *Statistica Sinica* 18:1603–1618. [PDF](https://www3.stat.sinica.edu.tw/statistica/oldpdf/A18n420.pdf) | Partial orthogonality; zero-consistent pilots; adaptive oracle for $p_n\gg n$ | [src:huangmazhang2008adaptive](../../lean-wiki/wiki/sources/huangmazhang2008adaptive.md) |
| Zou & Zhang (2009). Adaptive elastic-net with diverging parameters. *Ann. Statist.* 37:1733–1751. arXiv [0908.1836](https://arxiv.org/abs/0908.1836) | $p_n=O(n^\nu)$, $\nu<1$; adaptive elastic-net oracle | [src:zouzhang2009elasticnet](../../lean-wiki/wiki/sources/zouzhang2009elasticnet.md) |
| Fan & Lv (2011). Nonconcave PMLE with NP-dimensionality. *IEEE TIT* 57:5467–5484. arXiv [0910.1119](https://arxiv.org/abs/0910.1119) | $\log p_n=O(n^\alpha)$; weak/strong oracle; GLM | [src:fanlv2011npdim](../../lean-wiki/wiki/sources/fanlv2011npdim.md) |
| Fan & Peng (2004). Nonconcave PMLE with diverging parameters. *Ann. Statist.* 32:928–961. arXiv [math/0406466](https://arxiv.org/abs/math/0406466) | $p_n^4/n\to0$; classical diverging SCAD/oracle | [src:fanpeng2004diverging](../../lean-wiki/wiki/sources/fanpeng2004diverging.md) |

Shared frontier: [frontier:diverging-p-2026-12](../../lean-wiki/wiki/frontiers/diverging-p-2026-12.md).

## Inverse prior / Bernstein / moment geometry (acquired 2026-12-08)

| Cite | Role for this project | LeanWiki entry |
| --- | --- | --- |
| Zhang (2015). Nonconvex Penalization… Bernstein Function. arXiv [1510.08633](https://arxiv.org/abs/1510.08633) | Bernstein penalties; Thm 17 oracle with **prescribed** `η_n,α_n`; Tauberian link | [src:zhang2015bernstein](../../lean-wiki/wiki/sources/zhang2015bernstein.md); source `sources/arxiv/zhang2015bernstein.tar.gz` |
| Zhang & Li (2013). Compound Poisson… Latent Shrinkage. arXiv [1308.6069](https://arxiv.org/abs/1308.6069) | Subordinators; Laplace exponents; ECME; proper vs improper priors | [src:zhangli2013compound](../../lean-wiki/wiki/sources/zhangli2013compound.md); source `sources/arxiv/zhangli2013compound.tar.gz` |
| Winkler (1988). Extreme Points of Moment Sets. DOI [10.1287/moor.13.4.581](https://doi.org/10.1287/moor.13.4.581) | Extreme measures under moment constraints | [src:winkler1988extrememoments](../../lean-wiki/wiki/sources/winkler1988extrememoments.md) (PDF pending) |
| Bertsimas & Popescu (2005). Optimal Inequalities…. DOI [10.1137/S1052623401399903](https://doi.org/10.1137/S1052623401399903) | Duality for moment problems; **polynomial** SDP kernels — do not transfer to exponential oracle kernels without proof | [src:bertsimas2005optimal](../../lean-wiki/wiki/sources/bertsimas2005optimal.md); PDF `sources/arxiv/bertsimas2005optimal.pdf` |
| Lindsay (1983). Geometry of Mixture Likelihoods. *Ann. Statist.* 11:86–94 | NPMLE support ≤ K; directional derivatives | [src:lindsay1983mixture](../../lean-wiki/wiki/sources/lindsay1983mixture.md) |

## Pending acquisition (LeanWiki `sources/pending.jsonl`)

- Knight & Fu (2000). Asymptotics for lasso-type estimators. DOI 10.1214/aos/1015957397
- Geyer (1994). On the asymptotics of constrained M-estimation. DOI 10.1214/aos/1176325768
- Wu (1983) IMS PDF (finite EM core already formalized from ELBO)
- Johnson–Lin–Zeng (2008) PDF (PMC HTML digested; PDF placeholder)

## Endogenous EM / oracle-transfer formalization (Lean dependencies)

| Ingredient | LeanWiki / project module |
| --- | --- |
| Soft-threshold / orthogonal Lipschitz | `WeightedLassoStability` |
| EM argmin closedness (Thm I) | `EmArgminClosed` / `EmFixedPoint` |
| KKT margins + score gap | `KKTMargins`, `ScoreGap` |
| Two-point / finite `w'=-Var`, Popoviciu | `FiniteMixer`, `PriorSensitivity`, `FiniteWeightDeriv` |
| Admissible region + probabilistic transfer | `OracleTransfer`, `OracleTransferMeasure`, `OracleTransferOp` |
| Fixed-`Z` / ECM `(β,t)` dynamics | `EmContractivity`, `EmCouple`, `EmIterateSupport` |

Distinguish: algorithmic EM convergence ≠ statistical weight concentration
(`EmWeightConcentrationGoal` open) ≠ independence of weights and scores.

## Provenance note

Prefer Armagan et al. native arXiv LaTeX over PMC HTML: PMC mangled thresholding constants (`√(α+1)`) and oracle rates (`√n`).
Johnson PEF: prefer PDF over PMC HTML when available for appendix proofs.
