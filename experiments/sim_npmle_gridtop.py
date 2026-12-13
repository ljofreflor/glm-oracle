#!/usr/bin/env python3
"""Sensitivity of NPMLE plug-in selection to the far end of the rate grid.

Companion to sim_npmle_boundary.py (research/inverse-laplace-singular-proof.md,
sections 6 and 8, result N5). Same sequence model and kernel:

  z_j = beta_j + sigma eps_j,  sigma = n^{-1/2},  beta | lam ~ Laplace(lam),
  lam ~ pi on (0, inf],  Laplace(inf) := delta_0.

The kernel is evaluated through the Mills ratio R(x) = Phi(-x)/phi(x):

  K(z, lam) = (lam sigma / 2) phi_sigma(z) [R(lam sigma - |z|/sigma) + R(lam sigma + |z|/sigma)],

which is exact and stays accurate for lam sigma up to 1e8 (the form used in
sim_npmle_boundary.py cancels two terms of size (lam sigma)^2 / 2).

For each data set the NPMLE is fitted on grids lam in [0.1, T/sigma] (plus the
atom at inf) for several grid tops T and from three initializations:
  uniform : equal weights (as in sim_npmle_boundary.py);
  spike   : 99% of the mass on the atom at inf;
  top     : 99% of the mass on the largest finite rate.
Each fit: EM warm start from the initialization, then L-BFGS-B and active-set Newton
on the Kim-Carbonetto-Stephens reformulation (the reported max_k D_k certifies optimality).

Reported per fit:
  * log-likelihood (relative to the best fit on the same data);
  * boundary mass pi({inf}) and mass at lam sigma >= 10;
  * w(0+) / (n tau), where w(0+) = m2(0)/m1(0) of the finite-rate part;
  * the Lebesgue-MAP kill threshold (largest |z| set to zero), in units of tau;
    exact selection needs it in (max null |z|, b0 - max noise), about (1, c - 1) tau;
  * false positives and false negatives of Lebesgue-MAP (LMAP).
Two posterior-probability rules from the same fit:
  PIP  : include j iff P(lam_j = inf | z_j) < 1/2 (uses the exact spike);
  cPIP : include j iff P(lam_j >= n tau | z_j) < 1/2, counting the atom at inf and every
         rate whose Laplace scale is below tau / sqrt(2 log p) as null. This is a weakly
         continuous functional of the fit on [0, inf] (result N5, section 6).
Also reported: Q = mean_j phi''_sigma(z_j) / f(z_j) * sigma^4 at the fit.
D(lam) = D(inf) + Q sigma^{-4} lam^{-2} + O(lam^{-4}), so the sign of Q decides
whether the exact NPMLE prefers the atom at inf (Q < 0) or large finite rates
(Q > 0) for the null mass.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np
from scipy.optimize import minimize
from scipy.special import erfcx, log_ndtr

SEED = 20261213
N = 400
CONFIGS = [(2000, 25, 3.0), (500, 5, 2.0), (10000, 10, 3.0)]
REPS = 20
TOPS = (10.0, 100.0, 1e3, 1e4, 1e6)
PER_DECADE = 8
INITS = ("uniform", "spike", "top")
EM_WARM = 1000
NEWTON_MAX = 500


def log_mills(x: np.ndarray) -> np.ndarray:
    """log R(x), R(x) = Phi(-x)/phi(x), stable for all real x."""
    out = np.empty_like(x)
    pos = x >= 0
    out[pos] = np.log(math.sqrt(math.pi / 2) * erfcx(x[pos] / math.sqrt(2)))
    xn = x[~pos]
    out[~pos] = log_ndtr(-xn) + 0.5 * xn**2 + 0.5 * math.log(2 * math.pi)
    return out


def log_phi(z: np.ndarray, sigma: float) -> np.ndarray:
    return -0.5 * (z / sigma) ** 2 - math.log(sigma * math.sqrt(2 * math.pi))


def log_kernel(z: np.ndarray, lam: np.ndarray, sigma: float) -> np.ndarray:
    """log K(z_j, lam_k), shape p x K, finite lam."""
    a = (np.abs(z) / sigma)[:, None]
    ls = (lam * sigma)[None, :]
    lr = np.logaddexp(log_mills(ls - a), log_mills(ls + a))
    return np.log(ls / 2) + log_phi(z, sigma)[:, None] + lr


def fit(logk: np.ndarray, w0: np.ndarray):
    """NPMLE of the mixing weights on a fixed grid.

    EM warm start (EM_WARM iterations from w0), then the unconstrained
    reformulation F(x) = -(1/p) sum_j log (K x)_j + sum_k x_k, x >= 0, whose
    minimizer lies on the simplex (Kim, Carbonetto, Stephens and Anitescu 2020, JCGS 29:261-273), solved by
    L-BFGS-B and refined by active-set Newton steps. Returns the weights, the
    log-likelihood, max_k D_k (Lindsay gradient) and the number of Newton steps.
    """
    shift = logk.max(axis=1, keepdims=True)
    kmat = np.exp(logk - shift)
    p = kmat.shape[0]
    w = w0.copy()
    for _ in range(EM_WARM):
        f = kmat @ w
        w = w * (kmat / f[:, None]).mean(axis=0)
        w /= w.sum()

    def obj(x):
        f = kmat @ x
        return -np.mean(np.log(f)) + x.sum(), -(kmat / f[:, None]).mean(axis=0) + 1.0

    res = minimize(obj, w, jac=True, method="L-BFGS-B", bounds=[(0, None)] * w.size,
                   options={"maxiter": 20000, "ftol": 1e-15, "gtol": 1e-12})
    x = np.maximum(res.x, 0.0)
    steps = 0
    for steps in range(1, NEWTON_MAX + 1):
        f = kmat @ x
        g = -(kmat / f[:, None]).mean(axis=0) + 1.0
        act = (x > 1e-14) | (g < -1e-12)
        if np.all(np.abs(g[act]) < 1e-12) and np.all(g[~act] >= -1e-12):
            break
        a = kmat[:, act] / f[:, None]
        h = a.T @ a / p + 1e-14 * np.eye(int(act.sum()))
        d = np.zeros_like(x)
        d[act] = -np.linalg.solve(h, g[act])
        f0 = obj(x)[0]
        t = 1.0
        while t > 1e-12:
            xn = np.maximum(x + t * d, 0.0)
            if obj(xn)[0] <= f0 + 1e-4 * t * float(g @ (xn - x) / t if t > 0 else 0):
                break
            t *= 0.5
        if t <= 1e-12:
            break
        x = xn
    w = x / x.sum()
    f = kmat @ w
    d = (kmat / f[:, None]).mean(axis=0)
    return w, float(np.sum(np.log(f) + shift[:, 0])), float(d.max()), steps, f, shift[:, 0]


def lmap(z, lam, wfin, n, tau):
    """Lebesgue-MAP with rho = -log m1 (finite-rate part).

    Returns (selected, threshold / tau), where the threshold is the largest |z|
    that the rule sets to zero (MAP from an exact zero; the rule is monotone in |z|).
    """
    amax = max(float(np.abs(z).max()), 8 * tau)
    bgrid = np.linspace(0.0, amax, 8001)
    expo = -np.outer(bgrid, lam)
    m = expo.max(axis=1, keepdims=True)
    rho = -(np.log((np.exp(expo - m) * (wfin * lam)[None, :]).sum(axis=1)) + m[:, 0])
    rho -= rho[0]

    def keep(a):
        obj = 0.5 * n * (a - bgrid) ** 2 + rho
        obj[bgrid > a + 1e-12] = np.inf
        return int(np.argmin(obj)) > 0

    sel = np.array([keep(a) for a in np.abs(z)])
    lo, hi = 0.0, amax
    if keep(hi):
        for _ in range(40):
            mid = 0.5 * (lo + hi)
            lo, hi = (lo, mid) if keep(mid) else (mid, hi)
        thr = lo / tau
    else:
        thr = float("inf")
    return sel, thr


def one(rng, p, s, c, n=N):
    sigma = 1 / math.sqrt(n)
    tau = math.sqrt(2 * math.log(p) / n)
    b0 = c * tau
    beta = np.zeros(p)
    supp = rng.choice(p, s, replace=False)
    beta[supp] = b0 * rng.choice([-1.0, 1.0], s)
    z = beta + sigma * rng.standard_normal(p)
    truth = beta != 0
    rows = []
    for top in TOPS:
        k = int(round(PER_DECADE * math.log10(top / sigma / 0.1))) + 1
        lam = np.geomspace(0.1, top / sigma, k)
        logk = np.column_stack([log_kernel(z, lam, sigma), log_phi(z, sigma)])
        for init in INITS:
            w0 = np.full(k + 1, 1.0 / (k + 1))
            if init == "spike":
                w0 = np.full(k + 1, 0.01 / k)
                w0[-1] = 0.99
            elif init == "top":
                w0 = np.full(k + 1, 0.01 / k)
                w0[-2] = 0.99
            w, ll, dmax, it, f, shift = fit(logk, w0)
            wfin = w[:-1]
            sel, thr = lmap(z, lam, wfin, n, tau)
            m1 = np.sum(wfin * lam)
            m2 = np.sum(wfin * lam**2)
            # Q = mean phi''/f * sigma^4 = mean (x^2 - 1) phi_sigma / f
            x2 = (z / sigma) ** 2
            q = float(np.mean((x2 - 1) * np.exp(log_phi(z, sigma) - shift) / f))
            kfull = np.exp(logk - shift[:, None])
            post_inf = w[-1] * kfull[:, -1] / f
            nullset = np.append(lam >= n * tau, True)
            post_null = (kfull[:, nullset] @ w[nullset]) / f
            sel_pip = post_inf < 0.5
            sel_cpip = post_null < 0.5
            rows.append({
                "top": top, "init": init, "loglik": ll, "lindsay_max": dmax, "em_iters": it,
                "spike_mass": float(w[-1]),
                "far_mass": float(wfin[lam * sigma >= 10].sum()),
                "w0_over_ntau": float(m2 / m1 / (n * tau)),
                "thr_over_tau": thr, "b0_over_tau": c,
                "fp": int(np.sum(sel & ~truth)), "fn": int(np.sum(~sel & truth)),
                "Q": q,
                "pip_fp": int(np.sum(sel_pip & ~truth)), "pip_fn": int(np.sum(~sel_pip & truth)),
                "cpip_fp": int(np.sum(sel_cpip & ~truth)), "cpip_fn": int(np.sum(~sel_cpip & truth)),
            })
    best = max(r["loglik"] for r in rows)
    for r in rows:
        r["loglik_deficit"] = best - r["loglik"]
    return rows


def em_artifact(rng, p=2000, s=25, c=3.0, reps=12, n=N):
    """Fit of sim_npmle_boundary.py (K = 40, top 100/sigma, uniform start, EM stopped at
    max D <= 1 + 1e-5) against the converged fit on the same grid and data."""
    import sim_npmle_boundary as old
    sigma = 1 / math.sqrt(n)
    tau = math.sqrt(2 * math.log(p) / n)
    out = []
    for _ in range(reps):
        beta = np.zeros(p)
        supp = rng.choice(p, s, replace=False)
        beta[supp] = c * tau * rng.choice([-1.0, 1.0], s)
        z = beta + sigma * rng.standard_normal(p)
        truth = beta != 0
        lam = np.geomspace(0.1, 100.0 / sigma, 40)
        w_em, d_em, _, ll_em, _, _ = old.fit_npmle(z, lam, sigma)
        sel_em = old.lmap_select(z, lam, w_em[:-1], n)
        logk = np.column_stack([log_kernel(z, lam, sigma), log_phi(z, sigma)])
        w_cv, ll_cv, d_cv, _, f_cv, shift = fit(logk, np.full(41, 1 / 41))
        sel_cv, _ = lmap(z, lam, w_cv[:-1], n, tau)
        q = float(np.mean(((z / sigma) ** 2 - 1) * np.exp(log_phi(z, sigma) - shift) / f_cv))
        out.append({
            "loglik_gap_em": ll_cv - ll_em, "lindsay_em": d_em, "lindsay_conv": d_cv,
            "spike_em": float(w_em[-1]), "spike_conv": float(w_cv[-1]),
            "far_em": float(w_em[:-1][lam * sigma >= 10].sum()),
            "far_conv": float(w_cv[:-1][lam * sigma >= 10].sum()),
            "ham_lmap_em": int(np.sum(sel_em != truth)), "ham_lmap_conv": int(np.sum(sel_cv != truth)),
            "Q": q,
        })
        print("em_artifact", json.dumps(out[-1]), flush=True)
    return out


def main():
    rng = np.random.default_rng(SEED)
    out = {"n": N, "seed": SEED, "tops": TOPS, "inits": INITS, "runs": []}
    out["em_artifact"] = em_artifact(rng)
    for p, s, c in CONFIGS:
        for rep in range(REPS):
            rows = one(rng, p, s, c)
            out["runs"].append({"p": p, "s": s, "c": c, "rep": rep, "fits": rows})
            for r in rows:
                print(p, s, c, rep, r["top"], r["init"],
                      f"def={r['loglik_deficit']:.4f} spike={r['spike_mass']:.3f} far={r['far_mass']:.3f} "
                      f"w0/nt={r['w0_over_ntau']:.2f} thr/tau={r['thr_over_tau']:.2f} fp={r['fp']} fn={r['fn']} "
                      f"pip={r['pip_fp']}/{r['pip_fn']} cpip={r['cpip_fp']}/{r['cpip_fn']} Q={r['Q']:+.4f} D={r['lindsay_max']:.2e} it={r['em_iters']}", flush=True)
    Path(__file__).with_name("results_npmle_gridtop.json").write_text(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
