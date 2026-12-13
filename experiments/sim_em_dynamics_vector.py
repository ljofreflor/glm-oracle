"""Trajectory experiments for endogenous EM-LASSO (issue #26).

Paired data sets; every estimator runs on the same (Z, RSS0). sigma_true = 1.

Designs
  * exactly orthogonal regression, X^T X = n I_p, p <= n: the sufficient statistics are
    Z = X^T y / n ~ N(beta*, I/n) and RSS0 = ||y - X Z||^2 ~ chi^2_{n-p}, independent;
    they are sampled directly (the EM depends on the data only through them);
  * Gaussian sequence model Z ~ N(beta*, I/n), p > n allowed, dispersion known.

Estimators (not to be conflated)
  PCi    Park--Casella EM, individual rates lambda_j (tau_j^2 latent), weighted ridge step;
  PCs    Park--Casella EM, one shared rate lambda;
  GE     Gamma--Exponential joint EM (lambda_j latent, soft-thresholding), benchmark a=c=1;
  NPMLE  marginal NPMLE of the rate law followed by LMAP / cPIP (diagnostic, final only).
PCi and PCs run with sigma known (sk) and with sigma estimated by the exact M-step (se):
  sigma^2 <- (||y - X beta||^2 + sum_j omega_j beta_j^2) / (n + p),
with the quadratic term evaluated at the new beta and the old weights (no L1 substitute).

All PC iterations are done in log coordinates (log|beta_j|, log lambda), an exact rewrite:
no coordinate is ever set to zero, so supports are tolerance supports and are labelled so.
No stopping rule: K iterations, dense checkpoints.
"""
import json
import math
import sys

import numpy as np

from sim_gamma_exp_em import em as ge_em
from sim_npmle_gridtop import fit as npmle_fit, lmap, log_kernel, log_phi

SEED = 20261214
K = 20000
TOLS = (1e-3, 1e-8)  # tolerance supports: |beta_j| > tol * sigma / sqrt(n)
CHECK = np.unique(np.concatenate([np.arange(0, 300), np.geomspace(1, K, 400).astype(int), [K]]))


def pc_em(Z, n, rss0, lam0, sigma0, shared, est_sigma, k=K):
    """Park--Casella EM in log coordinates; returns checkpoint records."""
    p = Z.size
    az = np.abs(Z)
    lz = np.log(n * az)
    lb = np.log(az)                      # beta0 = Z (least squares)
    ll = np.log(np.broadcast_to(lam0, (p,)).astype(float)).copy()
    ls = math.log(sigma0)
    recs = []
    obj_prev = None
    for it in range(k + 1):
        if it in CHECK_SET:
            b = np.exp(lb)
            rss = (rss0 if rss0 is not None else 0.0) + n * np.sum((az - b) ** 2)
            obj = (-rss / (2 * math.exp(2 * ls)) - (n + p) * ls
                   + np.sum(ll - np.exp(ll + lb - ls)))
            recs.append((it, lb.copy(), ll.copy(), ls, obj))
        if it == k:
            break
        lom = ll + ls - lb                                   # log omega_j
        lm = np.logaddexp(lb - ll - ls, -2 * ll)             # log m_j
        lb_new = lz - np.logaddexp(math.log(n), lom)         # |beta| = n|Z|/(n+omega)
        if est_sigma:
            b_new = np.exp(lb_new)
            rss = rss0 + n * np.sum((az - b_new) ** 2)
            pen = np.sum(np.exp(lom + 2 * lb_new))
            ls = 0.5 * math.log((rss + pen) / (n + p))
        if shared:
            lshared = 0.5 * (math.log(2 * p) - np.logaddexp.reduce(lm))
            ll = np.full(p, lshared)
        else:
            ll = 0.5 * (math.log(2.0) - lm)
        lb = lb_new
    return recs


def summarize_path(recs, truth, beta_star, Z, n, sign):
    s_true = truth.sum()
    oracle = np.where(truth, Z, 0.0)
    rows = []
    for it, lb, ll, ls, obj in recs:
        beta = sign * np.exp(lb)
        r = {"k": int(it), "sigma": math.exp(ls), "obj": float(obj),
             "err_true": float(np.linalg.norm(beta - beta_star)),
             "err_oracle": float(np.linalg.norm(beta - oracle)),
             "loglam_med_active": float(np.median(ll[truth])) if s_true else None,
             "loglam_med_null": float(np.median(ll[~truth]))}
        for tol in TOLS:
            sel = np.abs(beta) > tol / math.sqrt(n)
            fp = int(np.sum(sel & ~truth))
            fn = int(np.sum(~sel & truth))
            r[f"fp_{tol:g}"], r[f"fn_{tol:g}"] = fp, fn
        rows.append(r)
    return rows


def window_stats(rows, tol):
    ks = np.array([r["k"] for r in rows])
    hs = np.array([r[f"fp_{tol:g}"] + r[f"fn_{tol:g}"] for r in rows])
    kstar = int(ks[int(np.argmin(hs))])
    exact = np.where(hs == 0)[0]
    out = {"H0": int(hs[0]), "Hmin": int(hs.min()), "kstar": kstar, "Hfinal": int(hs[-1]),
           "abandoned": bool(hs[-1] > hs.min()),
           "exact_ever": bool(exact.size > 0), "exact_final": bool(hs[-1] == 0),
           "fp_final": rows[-1][f"fp_{tol:g}"], "fn_final": rows[-1][f"fn_{tol:g}"]}
    if exact.size:
        out["exact_enter"] = int(ks[exact[0]])
        out["exact_exit"] = None if hs[-1] == 0 else int(ks[exact[-1] + 1])
    # last checkpoint at which the tolerance support changed
    ch = np.where(np.diff(hs) != 0)[0]
    out["last_change"] = int(ks[ch[-1] + 1]) if ch.size else 0
    # objective-based false convergence: first checkpoint after k>=5 with |d obj|/|obj| < 1e-6
    # per iteration, computed on consecutive integer checkpoints only
    return out


def false_convergence(rows, rtol=1e-6):
    for a, b in zip(rows[:-1], rows[1:]):
        if b["k"] == a["k"] + 1 and b["k"] >= 5:
            if abs(b["obj"] - a["obj"]) < rtol * abs(b["obj"]):
                return int(b["k"])
    return None


def ge_path(Z, n, a, c, beta0, H0, truth):
    """GE trajectory: exact zeros by soft-thresholding (genuine)."""
    beta, H = beta0.copy(), H0
    p = Z.size
    hs = []
    for it in range(2001):
        sel = beta != 0
        hs.append(int(np.sum(sel & ~truth) + np.sum(~sel & truth)))
        w = (a + 1) / (1.0 / H + np.abs(beta))
        beta = np.sign(Z) * np.maximum(np.abs(Z) - w / n, 0.0)
        H = (math.sqrt(a * a * p * p + 4 * c * w.sum()) - a * p) / (2 * c)
    hs = np.array(hs)
    return {"H0": int(hs[0]), "Hmin": int(hs.min()), "kstar": int(np.argmin(hs)),
            "Hfinal": int(hs[-1]), "abandoned": bool(hs[-1] > hs.min()),
            "exact_ever": bool(np.any(hs == 0)), "exact_final": bool(hs[-1] == 0),
            "fp_final": int(np.sum((beta != 0) & ~truth)), "fn_final": int(np.sum((beta == 0) & truth))}


def npmle_diag(Z, n, truth):
    sigma = 1 / math.sqrt(n)
    p = Z.size
    tau = math.sqrt(2 * math.log(p) / n)
    kk = int(round(8 * math.log10(100.0 / sigma / 0.1))) + 1
    lam = np.geomspace(0.1, 100.0 / sigma, kk)
    logk = np.column_stack([log_kernel(Z, lam, sigma), log_phi(Z, sigma)])
    w, ll, dmax, _, f, shift = npmle_fit(logk, np.full(kk + 1, 1.0 / (kk + 1)))
    sel, _ = lmap(Z, lam, w[:-1], n, tau)
    kfull = np.exp(logk - shift[:, None])
    nullset = np.append(lam >= n * tau, True)
    post_null = (kfull[:, nullset] @ w[nullset]) / f
    cp = post_null < 0.5
    return {"lmap_fp": int(np.sum(sel & ~truth)), "lmap_fn": int(np.sum(~sel & truth)),
            "cpip_fp": int(np.sum(cp & ~truth)), "cpip_fn": int(np.sum(~cp & truth)),
            "lindsay_max": dmax}


def draw(rng, n, p, s, mu):
    beta = np.zeros(p)
    supp = rng.choice(p, s, replace=False)
    if isinstance(mu, tuple):
        mags = rng.uniform(mu[0], mu[1], s)
    else:
        mags = np.full(s, float(mu))
    beta[supp] = mags / math.sqrt(n) * rng.choice([-1.0, 1.0], s)
    Z = beta + rng.standard_normal(p) / math.sqrt(n)
    return beta, Z


def run_config(rng, name, n, p, s, mu, reps, regression, keep_paths=2, do_npmle=False):
    res = {"name": name, "n": n, "p": p, "s": s, "mu": mu, "reps": reps,
           "regression": regression, "summaries": {}, "paths": {}, "predictions": []}
    for rep in range(reps):
        beta_star, Z = draw(rng, n, p, s, mu)
        truth = beta_star != 0
        rss0 = float(rng.chisquare(n - p)) if regression else None
        sign = np.sign(Z)
        z = math.sqrt(n) * np.abs(Z)                        # sigma_true = 1
        sig_ols = math.sqrt(rss0 / (n - p)) if regression else 1.0
        # theory for sigma known: limit support {z_j > 2}; transient exact window iff
        # max_null z < min_signal z; exact in the limit iff additionally min_signal z > 2
        zn = z[~truth].max()
        zs = z[truth].min() if s else np.inf
        res["predictions"].append({
            "limit_fp": int(np.sum((z > 2) & ~truth)), "limit_fn": int(np.sum((z <= 2) & truth)),
            "separable": bool(zn < zs), "min_signal_z": float(zs), "max_null_z": float(zn)})
        runs = {}
        variants = [("PCi_sk_ind", False, False, "ind"), ("PCi_sk_common", False, False, "common"),
                    ("PCs_sk_fp", True, False, "sharedfp"), ("PCs_sk_max", True, False, "common")]
        if regression:
            variants += [("PCi_se_ind", False, True, "ind"), ("PCs_se_fp", True, True, "sharedfp")]
        for vname, shared, est, init in variants:
            s0 = sig_ols if est else 1.0
            if init == "ind":
                lam0 = s0 / np.abs(Z)                        # lambda_j |beta_j| = sigma (h b = 1)
            elif init == "common":
                lam0 = s0 / np.abs(Z).max()                  # h0 = 1/max z
            else:
                lam0 = p * s0 / np.abs(Z).sum()              # shared fixed-point relation
            recs = pc_em(Z, n, rss0 if est else (rss0 if regression else 0.0), lam0, s0,
                         shared, est)
            rows = summarize_path(recs, truth, beta_star, Z, n, sign)
            summ = {f"tol_{tol:g}": window_stats(rows, tol) for tol in TOLS}
            summ["false_convergence_k"] = false_convergence(rows)
            summ["sigma_final"] = rows[-1]["sigma"]
            summ["err_true_final"] = rows[-1]["err_true"]
            summ["err_true_min"] = min(r["err_true"] for r in rows)
            summ["err_oracle_final"] = rows[-1]["err_oracle"]
            summ["err_oracle_min"] = min(r["err_oracle"] for r in rows)
            runs[vname] = summ
            if rep < keep_paths:
                res["paths"].setdefault(vname, []).append(
                    [{k2: r[k2] for k2 in ("k", "sigma", "err_true", "err_oracle", "fp_0.001",
                                           "fn_0.001", "loglam_med_active", "loglam_med_null")}
                     for r in rows if r["k"] in PATH_KS])
        H0 = p / 1.0
        runs["GE_null"] = ge_path(Z, n, 1.0, 1.0, np.zeros(p), H0, truth)
        runs["GE_ls"] = ge_path(Z, n, 1.0, 1.0, Z.copy(), H0, truth)
        if do_npmle:
            runs["NPMLE"] = npmle_diag(Z, n, truth)
        for key, val in runs.items():
            res["summaries"].setdefault(key, []).append(val)
        print(f"{name} rep {rep} done", file=sys.stderr, flush=True)
    return res


CHECK_SET = set(int(k) for k in CHECK)
PATH_KS = set(int(k) for k in np.unique(np.concatenate([np.arange(0, 50), np.geomspace(1, K, 60).astype(int), [K]])))


def main():
    rng = np.random.default_rng(SEED)
    configs = [
        ("R1_p200_mu3", 2000, 200, 10, 3.0, 50, True, False),
        ("R2_p200_mixed", 2000, 200, 10, (1.5, 4.5), 50, True, False),
        ("R3_p1000_mu4", 2000, 1000, 20, 4.0, 50, True, False),
        ("R4_p1000_mixed", 2000, 1000, 20, (1.5, 4.5), 50, True, False),
        ("S1_p2000_strong", 400, 2000, 25, 3 * math.sqrt(2 * math.log(2000)), 20, False, True),
        ("S2_p2000_mixed", 400, 2000, 25, (1.5, 4.5), 20, False, True),
    ]
    out = {"seed": SEED, "K": K, "tols": TOLS, "configs": []}
    for name, n, p, s, mu, reps, reg, npm in configs:
        out["configs"].append(run_config(rng, name, n, p, s, mu, reps, reg, do_npmle=npm))
    json.dump(out, sys.stdout)


if __name__ == "__main__":
    main()
