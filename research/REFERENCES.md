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

## Noise thresholds, beta-min, iterative selection and strong consistency (priority acquisition/formalization)

These sources have been bibliographically identified; their relevant full proofs still need acquisition, digestion, semantic audit and Lean formalization unless already available in LeanWiki. Do not mark as ingested based on this bibliography alone.

| Priority | Reference | Required mathematical contribution |
| --- | --- | --- |
| P0 | Donoho & Johnstone (1994). Ideal spatial adaptation by wavelet shrinkage. *Biometrika* 81:425–455. [DOI](https://doi.org/10.1093/biomet/81.3.425) | Gaussian sequence model, universal noise threshold, Gaussian maximum control; distinguish prediction/risk oracle inequalities from support recovery. |
| P0 | Donoho (1995). De-noising by soft-thresholding. *IEEE Transactions on Information Theory* 41:613–627. [DOI](https://doi.org/10.1109/18.382009) | Noise-scale normalization and thresholding, high-probability denoising; translate to the variance of regression sufficient statistics, not directly from wavelet sample size. |
| P1 | Donoho & Johnstone (1995). Adapting to unknown smoothness via wavelet shrinkage. *JASA* 90:1200–1224. [DOI](https://doi.org/10.1080/01621459.1995.10476626) | SureShrink, Stein unbiased risk estimation and adaptive thresholds; risk-optimal thresholds need not give exact selection. |
| P0 | Bickel, Ritov & Tsybakov (2009). Simultaneous analysis of Lasso and Dantzig selector. *Ann. Statist.* 37:1705–1732. [arXiv:0801.1095](https://arxiv.org/abs/0801.1095) | RE conditions, score events, estimation error bounds; derive beta-min separation as a corollary with explicit constants and assumptions. RE alone does not imply exact support recovery. |
| P0 | Butucea, Ndaoud, Stepanova & Tsybakov (2018). Variable selection with Hamming loss. *Ann. Statist.* 46:1837–1875. [arXiv:1512.01832](https://arxiv.org/abs/1512.01832) | Nonasymptotic Hamming and exact-recovery risk, minimax phase transitions, adaptive selection. Study the Gaussian sequence beta-min boundary involving both inactive and active maxima. |
| P0 | She (2009). Thresholding-based iterative selection procedures for model selection and shrinkage. *Electronic Journal of Statistics* 3. [arXiv:0812.5061](https://arxiv.org/abs/0812.5061) | TISP, threshold-to-penalty representations, iterative selection and convergence; audit overlap with monotone thresholded EM. |
| P0 | She (2012). An iterative algorithm for fitting nonconvex penalized generalized linear models with grouped predictors. *Computational Statistics & Data Analysis* 56:2976–2990. [arXiv:0911.5460](https://arxiv.org/abs/0911.5460) | GLM thresholding iteration, objective descent, scaling and convergence; contrast a modified penalty with deletion under the original EM objective. |
| P1 | Blumensath & Davies (2009). Iterative hard thresholding for compressed sensing. *Applied and Computational Harmonic Analysis* 27:265–274. [arXiv:0805.0510](https://arxiv.org/abs/0805.0510) | Iterative error contraction to a noise floor, restricted geometry and iteration complexity; account for assumed sparsity and different objective. |
| P0 | van de Geer, Bühlmann & Zhou (2011). The adaptive and the thresholded Lasso for potentially misspecified models. [arXiv:1001.5176](https://arxiv.org/abs/1001.5176) | Thresholded LASSO, refitting, restricted/sparse eigenvalues, false-positive control and estimation error. |
| P1 | Ndaoud & Tsybakov (2020). Optimal variable selection and adaptive noisy compressed sensing. *IEEE Transactions on Information Theory* 66:2517–2532. [arXiv:1809.03145](https://arxiv.org/abs/1809.03145) | Adaptive exact support recovery under Gaussian random design; benchmark for learning noise and sparsity without knowledge of truth. |
| P1 | Qian & Field (2002). Law of iterated logarithm and consistent model selection criterion in logistic regression. *Statistics & Probability Letters* 56:101–112. [DOI](https://doi.org/10.1016/S0167-7152(01)00191-2) | Almost-sure MLE/likelihood control and strong model-selection consistency; verify fixed-design/dimension and sampling-path assumptions before transfer to EM. |

Formalization order: Gaussian tail and maximum bounds; simultaneous finite-sample confidence events; deterministic threshold separation; Borel–Cantelli upgrade under summable failure probabilities; restricted-design error bounds; iterative contraction and safe deletion; local GLM extension. Reuse the existing EM/GEM, KKT and Bregman infrastructure. A threshold determined from the data requires uniform control or an explicit calibration argument; testing the same data repeatedly must not be treated as independent observations.

## Intrinsic thresholding from hierarchical models (RQ8, priority audit)

| Reference | Required comparison |
| --- | --- |
| Ročková & George (2014). EMVS: The EM Approach to Bayesian Variable Selection. [DOI](https://doi.org/10.1080/01621459.2013.869223) | Bayesian variable selection via EM, posterior modes, regularization paths; distinguish externally controlled spike variance from learned thresholds. |
| Ročková & George (2014). Negotiating Multicollinearity with Spike-and-Slab Priors. [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC4239132/) | Continuous and point-mass spike EM variants; distinguish exact E-steps from mean-field approximations and audit support-changing latent variables. |
| Ročková & George (2018). The Spike-and-Slab LASSO. [DOI](https://doi.org/10.1080/01621459.2016.1260469) | Intrinsic soft/hard threshold blend at marginal posterior modes (Thms 2.1–2.2); positive gaps, adaptive shrinkage and threshold calibration. Not automatically the standard weighted-L1 EM M-step. |
| The Spike-and-Slab Lasso Generalized Linear Models for Prediction and Associated Genes Detection (2017). [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC5223525/) | EM coordinate descent for GLMs with conditional expected rates and learned inclusion probability. Compare actual M-step threshold and treatment of spike/slab scales. |
| Zou & Li (2008). One-step Sparse Estimates in Nonconcave Penalized Likelihood Models. [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC2759727/) | Thm 3 EM–LLA representation under Laplace-transform assumptions; structural restrictions of the ordinary latent-rate augmentation. |

Acquisition and formalization of these specific results are pending unless independently verified in LeanWiki. Audit the mixed dominating measure, normalization, latent support and objective before comparing exact threshold rules. The mixed-measure witness in RQ8 is not a novelty claim.

## Inverse Laplace characterization, singular limits and NPMLE boundary (issue #22; metadata verified 2026-12-12, not ingested into LeanWiki)

| Reference | Use |
|---|---|
| Feller (1971). *An Introduction to Probability Theory and Its Applications*, Vol. II, 2nd ed., §XIII.7 (Wiley) | Infinitely divisible laws on ℝ₊ ⇔ `e^{−ψ}` with `ψ′` completely monotone (I4). Section confirmed through secondary citations, not against the book. |
| Steutel & van Harn (2004). *Infinite Divisibility of Probability Distributions on the Real Line*, Ch. III (Marcel Dekker) | Same characterization (I4) |
| Widder (1941). *The Laplace Transform*, Ch. VIII (Princeton UP) | Stieltjes inversion (N2) |
| Winkler (1988). Extreme points of moment sets. *Math. Oper. Res.* 13(4):581–587. DOI [10.1287/moor.13.4.581](https://doi.org/10.1287/moor.13.4.581) | Extreme points with `≤ k+1` atoms (V3, C1c) |
| Johnstone & Silverman (2004). Needles and straw in haystacks. *Ann. Statist.* 32(4):1594–1649. DOI [10.1214/009053604000000030](https://doi.org/10.1214/009053604000000030) | Marginal MLE of the spike weight; posterior-median thresholding (V5) |
| Foster & George (1994). The risk inflation criterion for multiple regression. *Ann. Statist.* 22(4):1947–1975. DOI [10.1214/aos/1176325766](https://doi.org/10.1214/aos/1176325766) | `2 log p` penalty; activation-cost scale (§5.4) |
| Lindsay (1983) (already listed above) | NPMLE existence, support size and gradient characterization (N1, N3) |
| Kiefer & Wolfowitz (1956). Consistency of the maximum likelihood estimator in the presence of infinitely many incidental parameters. *Ann. Math. Statist.* 27(4):887–906. DOI [10.1214/aoms/1177728066](https://doi.org/10.1214/aoms/1177728066) (metadata verified 2026-12-12; text not read) | Consistency of the mixing-distribution MLE in a weak topology; context for N5 and N9 (issue #24) |
| Kim, Carbonetto, Stephens & Anitescu (2020). A fast algorithm for maximum likelihood estimation of mixture proportions using sequential quadratic programming. *J. Comput. Graph. Statist.* 29(2):261–273. DOI [10.1080/10618600.2019.1689985](https://doi.org/10.1080/10618600.2019.1689985); arXiv 1806.01412 (metadata verified 2026-12-12) | Unconstrained reformulation `min −mean log(Kx) + Σx`, `x ≥ 0`, used by the converged fits of `sim_npmle_gridtop.py` (issue #24) |
| Tau Ceti, `TauCeti.Analysis.CompletelyMonotone.Bernstein.OpenHalfLine` (Lake dependency of LeanWiki) | Bernstein's theorem on `(0,∞)` (I3) |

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
| Bregman / orthogonal deletion + GEM | `BregmanDeletion`, `SparsityBudget`, `MonotoneThresholding`, `MonotoneThresholdEM` |
| Greedy cardinality (partial) | `GreedyCardinality` |

Distinguish: algorithmic EM convergence ≠ statistical weight concentration
(`EmWeightConcentrationGoal` open on indexed true-support experiments) ≠
independence of weights and scores.

Targeted literature for monotone / thresholded selection (audit, not claimed novelty):
Dempster–Laird–Rubin 1977 (DOI:10.1111/j.2517-6161.1977.tb01600.x);
Wu 1983 (DOI:10.1214/aos/1176346060); Zhou 2010 (arXiv:1002.1583);
Van de Geer–Bühlmann–Zhou 2011 (arXiv:1001.5176); Huang–Zhang 2012;
Fan–Xue–Zou 2014; Bickel–Ritov–Tsybakov 2009.
No claim that monotone sparsified GEM is original pending this audit;
GEM monotonicity itself is classical (DLR/Wu).

## Joint EM Gamma–Exponential witness (LeanWiki dependencies, issue #6)

| LeanWiki declaration | Role |
| --- | --- |
| `LeanWikiLib.Shrinkage.GammaExpEM` | E/M steps, EM monotonicity, null-start oracle region, LS obstruction |
| `LeanWikiLib.Shrinkage.gammaEmWeight_eq` (`EmWeight`) | the weight `(a+1)/(1/H+t)` is the posterior mean of `λ` |
| `LeanWikiLib.Probability.GaussianMax.tendsto_prob_forall_abs_le_universal_iid` | noise event for Theorem A |
| `LeanWikiLib.Statistics.GammaExpEMOracle.tendsto_prob_nullStart_oracle` | Theorem A |
| `LeanWikiLib.Statistics.GammaExpEMOracleCLT.tendsto_law_scaledActiveError` | active-block CLT |

Literature:
- Armagan–Dunson–Lee (2013) for the GDP marginal and Gamma-mixer EM weight;
- Park–Casella (2008) for the Laplace/rate hierarchy.

Wiki page: `lean-wiki/wiki/theorems/gamma-exp-joint-em-oracle.md`.

## Joint EM beyond orthogonality (issue #9; comparison only, not digested into LeanWiki)

The metadata below was verified on 2026-12-11 against publisher or arXiv records.

- Zhao & Yu (2006). On model selection consistency of Lasso. *JMLR* 7:2541–2563. Irrepresentable condition; used for the entry condition.
- Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using ℓ1-constrained quadratic programming (Lasso). *IEEE TIT* 55(5), starting p. 2183. DOI 10.1109/TIT.2009.2016018; arXiv math/0605740. Primal–dual witness.
- Ndiaye, Fercoq, Gramfort & Salmon (2017). Gap Safe screening rules for sparsity enforcing penalties. *JMLR* 18(128):1–33; arXiv 1611.05780 (metadata checked against jmlr.org on 2026-12-12). Gap Safe rule for the unweighted Lasso and GLMs; the weighted version is proved independently in LeanWiki `WeightedLassoDuality` (PR #20). Not ingested into LeanWiki.
- Candès, Wakin & Boyd (2008). Enhancing sparsity by reweighted ℓ1 minimization. *J. Fourier Anal. Appl.* 14:877–905. DOI 10.1007/s00041-008-9045-x; arXiv 0711.1612. The weight `1/(|β|+ε)` equals the EM weight with `ε = 1/H`.
- Huang, Ma & Zhang (2008). Adaptive Lasso for sparse high-dimensional regression models. *Statistica Sinica* 18(4):1603–1618. Adaptive LASSO with `p ≫ n`.
- Ročková & George (2018). The spike-and-slab LASSO. *JASA* 113(521):431–444. DOI 10.1080/01621459.2016.1260469. Detailed comparison pending a digest.
- Castillo, Schmidt-Hieber & van der Vaart (2015). Bayesian linear regression with sparse priors. *Ann. Statist.* 43(5):1986–2018. DOI 10.1214/15-AOS1334; arXiv 1403.0735. Complexity priors on the model size.

LeanWiki dependencies (not merged yet):
- PR #10: `LeanWikiLib.Optimization.WeightedLassoDesign`, `LeanWikiLib.Shrinkage.GammaExpEMDesign`, `LeanWikiLib.Statistics.GammaExpEMDesignOracle`;
- PR #11: `LeanWikiLib.Shrinkage.GammaExpHyper`.

## Provenance note

Prefer Armagan et al. native arXiv LaTeX over PMC HTML: PMC mangled thresholding constants (`√(α+1)`) and oracle rates (`√n`).
Johnson PEF: prefer PDF over PMC HTML when available for appendix proofs.

## Endogenous EM dynamics (issue #26)

The metadata below was checked on 2026-12-13 (web search; the NIPS PDF text was extracted locally and its formulas were garbled).

- Figueiredo (2002). Adaptive sparseness using Jeffreys prior. In *Advances in Neural Information Processing Systems 14* (NIPS 2001), eds. Dietterich, Becker & Ghahramani, MIT Press, pp. 697–704.
  - Content: the normal–Jeffreys hierarchy, with an EM whose weights are `diag(|β_i|⁻²)`.
  - Relevance: its orthogonal fixed-point equation is the same as that of E2.
  - Not verified: whether the explicit `2σ` thresholding formula is printed there.
- Figueiredo (2003). Adaptive sparseness for supervised learning. *IEEE TPAMI* 25(9):1150–1159. DOI 10.1109/TPAMI.2003.1227989. Journal version.
- Hirsch & Smith (2005). Monotone maps: a review. *J. Difference Equ. Appl.* 11(4–5):379–398. Background for the order-theoretic method; every proof here is self-contained.
- Park & Casella (2008). The Bayesian Lasso. *JASA* 103(482):681–686. The hierarchy.
- Historical source: `ljofreflor/glmNetAutoLambda` @ `80d4e9a` (private). Audited files are listed in `em-dynamics-proof.md` §1.

## Scale-family rate hierarchies (issue #28)

Digested in LeanWiki PR #32 (`sources/registry/*.yaml`, `wiki/sources/*.md`). Pending acquisition: LeanWiki `sources/pending.jsonl`.

| Reference | Use here | LeanWiki status |
|---|---|---|
| Armagan, Dunson & Lee (2013), *Stat. Sinica* 23:119–143 (above) | Thm 1–2: oracle property with exogenous `α′_n`, `η′_n`, fixed `p`, LS pilot. Boundary table in `scale-family-oracle-proof.md` §10 | ingested earlier |
| Ghosh & Chakrabarti (2017). Asymptotic optimality of one-group shrinkage priors in sparse high-dimensional problems. *Bayesian Analysis* 12(4):1133–1161. arXiv 1510.01307 | Global–local priors with regularly varying `π(λ²)`; contraction (Thm 3.1–3.4), ABOS (Thm 4.1–4.6). Not the Fan–Li oracle | digested (`ghoshchakrabarti2017onegroup`) |
| Polson & Scott (2012). Local shrinkage rules, Lévy processes and regularized regression. *JRSS B* 74(2):287–311 | Thm 1 (Bernstein penalties), Thm 2 (Masreliez) | digested (`polsonscott2012levy`) |
| Polson & Scott (2011). Shrink globally, act locally. *Bayesian Statistics 9* | Regular-variation results for global–local priors | pending (`polsonscott2011shrinkglobally`) |
| Bingham, Goldie & Teugels (1987). *Regular Variation*. Cambridge UP | Thm 1.7.1 (Karamata Tauberian), Thm 1.7.2 (monotone density), cited in Prop. 2.1 | pending (`bgt1987regvar-book`) |
| Polson & Scott, Mixtures, envelopes and hierarchical duality, arXiv 1406.0177 (above) | `E[λ | β] = φ′(|β|)`; Prop. 1.1 is a quantitative scale-family version | — |
| Zou & Li (2008); Fan, Xue & Zou (2014) (above) | Mechanism of the trajectory theorem (first step, then LLA); no novelty claimed | — |

## Affine equivariance (issue #30)

Metadata verified 2026-12-13. Entries are in LeanWiki `sources/bibliography.bib` (PR #34, merged as `9db2f15`). They are cited for positioning only; they are not digested into LeanWiki and nothing formal depends on them.

| Reference | Use here |
|---|---|
| Tibshirani (1996). Regression shrinkage and selection via the lasso. *JRSS B* 58(1):267–288. DOI 10.1111/j.2517-6161.1996.tb02080.x | Standardization convention for the LASSO |
| Friedman, Hastie & Tibshirani (2010). Regularization paths for generalized linear models via coordinate descent. *J. Stat. Softw.* 33(1):1–22. DOI 10.18637/jss.v033.i01 | glmnet: `standardize` option and penalty factors |
| Lee, Shi & Gao (2022). On LASSO for predictive regression. *J. Econometrics* 229(2):322–349. DOI 10.1016/j.jeconom.2021.02.002; arXiv 1810.03140 | Plain LASSO is scale-variant. The standardized LASSO and the adaptive LASSO with OLS pilot and `γ = 1` are scale-invariant. This is the known single-fit result behind AF6 |
| Piironen & Vehtari (2017). Sparsity information and regularization in the horseshoe and other shrinkage priors. *EJS* 11(2):5018–5051. DOI 10.1214/17-EJS1337SI | §2.1: scaling local scales by `s_j` is equivalent to standardizing. Antecedent of intrinsic rates (AF3) |
| Kunstner, Kumar & Schmidt (2021). Homeomorphic-invariance of EM…. *AISTATS*, PMLR 130; arXiv 2011.01170 | Exact EM is invariant under continuous invertible reparametrizations (they attribute this to Varadhan–Roland 2004). Known principle behind AF9 |
| Liang, Paulo, Molina, Clyde & Berger (2008). Mixtures of g priors for Bayesian variable selection. *JASA* 103(481):410–423. DOI 10.1198/016214507000001337 | g-priors are invariant under linear reparametrization, including column mixing; contrast with AF15 |
| Gelman, Jakulin, Pittau & Su (2008). A weakly informative default prior distribution for logistic and other regression models. *Ann. Appl. Stat.* 2(4):1360–1383. DOI 10.1214/08-AOAS191 | Rescales inputs before placing independent priors |
| Boyd & Vandenberghe (2004). *Convex Optimization*, §9.5 | Affine invariance of Newton's method (unpenalized IRLS) |

Lean dependencies:
- The Mathlib Gaussian library `Probability/Distributions/Gaussian/` (`stdGaussian_map`, `Measure.ext_of_charFunDual`, `charFunDual_pi`, `charFun_gaussianReal`), used for AF13.
- Earlier LeanWiki modules: `ScaleFamilyEM`, `ScaleFamilyEMInvariant`, `ScaleFamilyOracle` (SF rows at `c7ca66a`), `WeightedLassoDuality`, and `GaussianMax` (`iidInactiveGaussianMeasure`).

## Design-independent priors and scale-invariant selection (issue #32)

Digests in LeanWiki `wiki/sources/` (PR #36, merged as `6b5c3f7`).

| Reference | Use here |
|---|---|
| Carter, Rossell & Smith (2024). Partial correlation graphical LASSO. *Scand. J. Statist.* 51(1); arXiv 2104.10099 (`carterrossellsmith2024pcglasso`) | Prop. 1: equivariance ⇔ L0 or log penalty (matrices); selection invariance only conjectured. DI10 is the scalar version |
| Figueiredo (2001). Adaptive sparseness using Jeffreys prior. *Advances in NIPS* 14 (`figueiredo2001jeffreys`) | Marginal `1/\|β\|` = Haar power law (DI4); no MAP (DI6) |
| Figueiredo (2003). Adaptive sparseness for supervised learning. *IEEE TPAMI* 25(9) (`figueiredo2003adaptive`) | Same hierarchy, EM equivariant |
| Bayarri, Berger, Forte & García-Donato (2012). Criteria for Bayesian model choice with application to variable selection. *Ann. Statist.* 40(3) (`bayarri2012criteria`) | Invariance via design-dependent priors, excluded in RQ10b |
| Rudy & Sapsis (2021). Sparse methods for automatic relevance determination. *Physica D* 418; arXiv 2005.08741 (`rudysapsis2021ard`) | ARD false-positive rate constant in σ, n: fixed-level test like `haar_free` |
| Bai, Ročková & George (2021). Spike-and-slab meets LASSO: a review of the spike-and-slab LASSO. In *Handbook of Bayesian Variable Selection* (`bairockovageorge2021ssl`) | Global-mode threshold Δ; C16d |
| Butucea, Ndaoud, Stepanova & Tsybakov (2018). Variable selection with Hamming loss. *Ann. Statist.* 46(5) (`butucea2018hamming`) | Thm 4.4: exact recovery needs a growing threshold; fixed-level invariant tests fail |
| Pinelis (2016). On the extreme points of moments sets. *Math. Methods Oper. Res.* 83(3); arXiv 1204.0249 (`pinelis2016extreme`) | Open-access alternative to Winkler 1988 for extremal rate laws |
| Kevei (2020). Regularly log-periodic functions and some applications. *Probab. Math. Statist.* 40(1); Meerschaert & Scheffler (2013). Tauberian theorems for matrix regular variation. *Trans. AMS* 365(4) (`kevei2020logperiodic`, `meerschaertscheffler2013tauberian`) | Tauberian theory; no self-contained scalar Karamata (C14c not advanced) |

Pending (LeanWiki `sources/pending.jsonl`): Ročková (2018) *Ann. Statist.* 46(1), DOI 10.1214/17-AOS1554; Ročková & George (2016), Abel Symposium; Bingham–Goldie–Teugels (1987); Feller vol. II.

## VF-1 · Sequential Fisher selection

[Analytical note](variational-fisher-convergence.md) · [Local BibTeX](variational-fisher.bib) · [LeanWiki registry at source revision](https://github.com/ljofreflor/lean-wiki/blob/bc5c05869d9a45fc4e31e9c79e21b7e5cac081af/sources/bibliography.bib)

| BibTeX key | Use in VF-1 |
| --- | --- |
| `dinkelbach1967fractional` | Dinkelbach, fractional residual (§3) |
| `frieden1990fisher` | Frieden, variational Fisher criterion (§1) |
| `brezis2011functional` | Brezis, local Sobolev compactness (§2) |
| `dempster1977em` | Dempster, Laird and Rubin, EM auxiliary function (§§4, 7) |
| `zouli2008onestep` | Zou and Li, one-step Oracle context (§6) |

Use the local subset or the full registry in a given bibliography to avoid duplicate keys.
