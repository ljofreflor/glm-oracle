# References

## Ingested into LeanWiki

| Cite | Role for this project | LeanWiki entry |
| --- | --- | --- |
| Armagan, Dunson, Lee (2013). Generalized double Pareto shrinkage. *Statistica Sinica* 23:119–143. DOI [10.5705/ss.2011.048](https://doi.org/10.5705/ss.2011.048); arXiv [1104.0861](https://arxiv.org/abs/1104.0861) | Concrete Gamma mixer on Laplace rates; EM / one-step weighted LASSO; Gaussian-model oracle theorems | [src:armagan2013gdp](../../lean-wiki/wiki/sources/armagan2013gdp.md) |
| Polson, Scott (2015). Mixtures, envelopes, and hierarchical duality. arXiv [1406.0177](https://arxiv.org/abs/1406.0177) | Shows $\mathbb{E}[\lambda\mid t]=\phi'(t)$ for Exp mixtures; soft-threshold M-step; log-penalty / double-Pareto envelope dual to Gamma–Laplace | [src:polson2015hierduals](../../lean-wiki/wiki/sources/polson2015hierduals.md) |
| Huang & Zhang (2012). Absolute penalized convex minimization. *JMLR* 13:1839–1864; arXiv [1112.6363](https://arxiv.org/abs/1112.6363) | Weighted $\ell_1$ for general convex losses / GLM; KKT, Bregman $\Delta$, GIF oracle inequalities, multistage adaptive Lasso | [src:huangzhang2012apcm](../../lean-wiki/wiki/sources/huangzhang2012apcm.md) |
| Fan, Xue & Zou (2014). Strong oracle optimality of folded concave penalized estimation. arXiv [1210.5992](https://arxiv.org/abs/1210.5992) | LLA one-step ⇒ oracle local solution; algorithmic exact recovery | [frontier:literature-batch-2026-12](../../lean-wiki/wiki/frontiers/literature-batch-2026-12.md) |
| Hjort & Pollard (2011). Asymptotics for minimisers of convex processes. arXiv [1107.3806](https://arxiv.org/abs/1107.3806) | Convex argmin nearness / asymptotics template | same frontier (`ConvexArgmin`) |
| van de Geer & Bühlmann (2009). On the conditions used to prove oracle results for the Lasso. arXiv [0910.0722](https://arxiv.org/abs/0910.0722) | Compatibility / RE / irrepresentable hierarchy | same frontier (`DesignConditions`) |
| Pötscher & Schneider (2009). On the distribution of the adaptive LASSO estimator. arXiv [0801.4627](https://arxiv.org/abs/0801.4627) | Finite-sample / limiting distribution; necessary caveats for adaptive Lasso | same frontier |
| Wainwright & Jordan (2008). Graphical models, exponential families, and variational inference. DOI [10.1561/2200000001](https://doi.org/10.1561/2200000001) | Cumulant / exponential tilting identities for GLM | same frontier (`ExpFamilyCumulant`) |
| Wu (1983). On the convergence properties of the EM algorithm. DOI [10.1214/aos/1176346060](https://doi.org/10.1214/aos/1176346060) | EM monotonicity / stationary points | same frontier (`ExpectationMaximization`); IMS PDF pending |

## Pending acquisition (LeanWiki `sources/pending.jsonl`)

- Knight & Fu (2000). Asymptotics for lasso-type estimators. DOI 10.1214/aos/1015957397
- Geyer (1994). On the asymptotics of constrained $M$-estimation. DOI 10.1214/aos/1176325768
- Wu (1983) IMS PDF (finite EM core already formalized from ELBO)

## Acquired in LeanWiki (PDF; earlier)

- Zou (2006). Adaptive lasso / oracle properties.
- Zou & Li (2008). One-step LLA.
- Fan & Li (2001). SCAD / Fan–Li criteria.
- Park & Casella (2008). Bayesian lasso.
- West (1987). Scale mixtures of normals.

## Provenance note

Prefer Armagan et al. native arXiv LaTeX over PMC HTML: PMC mangled thresholding constants ($\sqrt{\alpha+1}$) and oracle rates ($\sqrt n$).
