# References

## Ingested into LeanWiki

| Cite | Role for this project | LeanWiki entry |
| --- | --- | --- |
| Armagan, Dunson, Lee (2013). Generalized double Pareto shrinkage. *Statistica Sinica* 23:119–143. DOI [10.5705/ss.2011.048](https://doi.org/10.5705/ss.2011.048); arXiv [1104.0861](https://arxiv.org/abs/1104.0861) | Concrete Gamma mixer on Laplace rates; EM / one-step weighted LASSO; Gaussian-model oracle theorems | [src:armagan2013gdp](../../lean-wiki/wiki/sources/armagan2013gdp.md) |
| Polson, Scott (2015). Mixtures, envelopes, and hierarchical duality. arXiv [1406.0177](https://arxiv.org/abs/1406.0177) | Shows $\mathbb{E}[\lambda\mid t]=\phi'(t)$ for Exp mixtures; soft-threshold M-step; log-penalty / double-Pareto envelope dual to Gamma–Laplace | [src:polson2015hierduals](../../lean-wiki/wiki/sources/polson2015hierduals.md) |
| Huang & Zhang (2012). Absolute penalized convex minimization. *JMLR* 13:1839–1864; arXiv [1112.6363](https://arxiv.org/abs/1112.6363) | Weighted $\ell_1$ for general convex losses / GLM; KKT, Bregman $\Delta$, GIF oracle inequalities, multistage adaptive Lasso | [src:huangzhang2012apcm](../../lean-wiki/wiki/sources/huangzhang2012apcm.md) |

## Acquired in LeanWiki (PDF; not yet digested)

- Zou (2006). Adaptive lasso / oracle properties.
- Zou & Li (2008). One-step LLA (arXiv source not public; author PDF).
- Fan & Li (2001). SCAD / Fan–Li criteria.
- Park & Casella (2008). Bayesian lasso.
- West (1987). Scale mixtures of normals.

## Still pending acquisition

- Widder (1946) / Feller (1966 Vol. II) — optional semantic audit (Bernstein–Widder now via Tau Ceti in LeanWiki).
- Bochner (1960) book — optional; Tau Ceti has a Bochner formalization to match against Polson’s citation.

## Provenance note

Prefer Armagan et al. native arXiv LaTeX over PMC HTML: PMC mangled thresholding constants ($\sqrt{\alpha+1}$) and oracle rates ($\sqrt n$).
