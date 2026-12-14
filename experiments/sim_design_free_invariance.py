"""Paired simulations: design-free rate priors under predictor rescaling (issue #32, RQ10b).

Gaussian linear model with an unpenalized intercept, sigma = 1 known:
    y = 2 + X beta* + eps,   n = 200, p = 50, |S| = 5.
Designs: 'orth' (centered columns orthogonal, sd 1) and 'corr' (AR(1), rho = 0.6).
Beta-min in original units: |beta*_j| in [3, 5] * tau, tau = sqrt(2 log p / n).

Each replication fits every method on X and on X' = X D + 1 b^T with the same y, where
d_j = 10^{U(-r, r)} (positive), b_j ~ N(0, 10^2). Scale classes r in R_LIST.

Methods. None of the design-free methods uses column scales anywhere.
  lasso_raw     LASSO, weight n tau on every |beta_j|                         (benchmark)
  lasso_std     LASSO, weight n tau s_j                                      (benchmark)
  gamma_intr    intrinsic-rate Gamma EM of issue #30 (design-dependent rates) (benchmark)
  l0_orth       exact L0 (orth design only): select j iff ||x_j^c||^2 bhat_j^2 / 2 > log p,
                bhat = OLS; invariant by construction; the level log p is external (benchmark)
  gamma_free    design-free joint Gamma-Exp EM (a = 1, c = 1), start (0, p/c) as in
                LeanWiki GammaExpEMDesign: w_j = (a+1)/(1/H + |beta_j|), H' = hStep(a,c,p,sum w)
  twopoint_free design-free two-point witness G_H = (1-q_H) delta_{1/H} + q_H delta_H, omega = 1/2,
                indicator-augmented ECM, H >= 1 learned with a flat hyperprior on [1, HMAX]:
                  pi_j = omega e^{-H t} / (omega e^{-H t} + (1-omega) e^{-t/H}),
                  w_j = pi_j H + (1 - pi_j)/H,
                  H' = argmax_{H >= 1} p log M_H - sum_j (pi_j H + (1-pi_j)/H) t_j,
                  M_H = H/(omega + (1-omega) H^2).   Start beta = 0, H = 1.
  haar_free     design-free power law kappa = 1 (Haar dlambda/lambda; marginal 1/|beta|):
                w_j = kappa/|beta_j| (infinite at 0: zeros are absorbing), start = OLS (p < n).
                No MAP exists (LeanWiki PowerLawRatePrior); this is the MM iteration only.

Recorded: dS = |S(X) symmetric-difference S(X')|, FP, FN on X, final H, monotonicity of the
two-point marginal objective J = -RSS/2 + sum_j log(m_H(|beta_j|)/2) along the ECM, and the
number of absorbed zeros for haar_free.

Experiment 'single_scale' (Section 17, LeanWiki DesignFreeRescaling.selected_of_large_scale):
orth design, one null column j0 multiplied by d in D_LIST, all others unchanged; the fraction
of replications in which j0 is selected at the last iterate.

Outputs: experiments/results_design_free_invariance.json.
"""
import json
import math
import os
import sys
import time

import numpy as np
from scipy.optimize import minimize_scalar

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from sim_affine_equivariance import wlasso_int, hstep, gdp, ar_design, col_sd  # noqa: E402

SEED = 20261215
A_SHAPE, C_HYP = 1.0, 1.0
OMEGA, HMAX = 0.5, 1e8
KAPPA = 1.0
K_EM = 25
R_LIST = [math.log10(2.0), 1.0, 2.0]
D_LIST = [1.0, 10.0, 100.0, 1000.0, 1e4]


def make_design(rng, kind, n=200, p=50):
    if kind == "orth":
        G = rng.standard_normal((n, p))
        G -= G.mean(axis=0)
        Q, _ = np.linalg.qr(G)
        return Q * math.sqrt(n) + rng.normal(0, 3, size=p)
    return ar_design(rng, n, p, 0.6)


def supp(beta):
    return set(np.flatnonzero(beta != 0).tolist())


def m_two(H, t):
    MH = H / (OMEGA + (1 - OMEGA) * H * H)
    return MH * ((1 - OMEGA) * np.exp(-t / H) + OMEGA * np.exp(-H * t))


def run_gamma_free(X, y, s, K=K_EM):
    n, p = X.shape
    a, c = A_SHAPE, C_HYP
    beta, H = np.zeros(p), p / c
    Hs = []
    for _ in range(K):
        w = gdp(a, H, np.abs(beta))
        _, betan, _ = wlasso_int(X, y, w, beta, s)
        H = hstep(a, c, p, np.sum(w))
        beta = betan
        Hs.append(H)
    return beta, Hs


def run_gamma_intr(X, y, s, n, tau, K=K_EM):
    p = X.shape[1]
    a, c = A_SHAPE, C_HYP
    beta, H = np.zeros(p), n * tau / (a + 1)
    for _ in range(K):
        w = s * gdp(a, H, s * np.abs(beta))
        _, betan, _ = wlasso_int(X, y, w, beta, s)
        H = hstep(a, c, p, np.sum(gdp(a, H, s * np.abs(beta))))
        beta = betan
    return beta


def two_point_J(X, y, b0, beta, H):
    r = y - b0 - X @ beta
    return -0.5 * r @ r + float(np.sum(np.log(m_two(H, np.abs(beta)) / 2)))


def run_twopoint(X, y, s, K=K_EM):
    n, p = X.shape
    beta, H = np.zeros(p), 1.0
    b0 = y.mean()
    Js, Hs = [two_point_J(X, y, b0, beta, H)], [H]
    for _ in range(K):
        t = np.abs(beta)
        la = np.log(OMEGA) - H * t
        lb = np.log(1 - OMEGA) - t / H
        pi = 1.0 / (1.0 + np.exp(lb - la))
        w = pi * H + (1 - pi) / H
        b0n, betan, _ = wlasso_int(X, y, w, beta, s)
        tn = np.abs(betan)
        # ECM: H-step at the new beta (conditional maximization, same pi)
        def negQ(u):
            Hh = math.exp(u)
            return -(p * math.log(Hh / (OMEGA + (1 - OMEGA) * Hh * Hh))
                     - float(np.sum((pi * Hh + (1 - pi) / Hh) * tn)))
        res = minimize_scalar(negQ, bounds=(0.0, math.log(HMAX)), method="bounded",
                              options={"xatol": 1e-10})
        Hn = math.exp(res.x)
        if negQ(0.0) <= res.fun:
            Hn = 1.0
        beta, b0, H = betan, b0n, Hn
        Js.append(two_point_J(X, y, b0, beta, H))
        Hs.append(H)
    return beta, Hs, Js


def run_haar(X, y, s, K=K_EM):
    n, p = X.shape
    A = np.column_stack([np.ones(n), X])
    beta = np.linalg.lstsq(A, y, rcond=None)[0][1:]
    for _ in range(K):
        with np.errstate(divide="ignore"):
            w = np.where(beta != 0, KAPPA / np.abs(beta), np.inf)
        _, beta, _ = wlasso_int(X, y, w, beta, s)
    return beta


def l0_orth(X, y, p):
    n = X.shape[0]
    A = np.column_stack([np.ones(n), X])
    bh = np.linalg.lstsq(A, y, rcond=None)[0][1:]
    Xc = X - X.mean(axis=0)
    gain = 0.5 * (Xc * Xc).sum(axis=0) * bh * bh
    return np.where(gain > math.log(p), bh, 0.0)


def one_rep(rng, kind, r):
    X = make_design(rng, kind)
    n, p = X.shape
    tau = math.sqrt(2 * math.log(p) / n)
    S = rng.choice(p, size=5, replace=False)
    beta_star = np.zeros(p)
    beta_star[S] = rng.choice([-1, 1], size=5) * rng.uniform(3, 5, size=5) * tau / col_sd(X)[S]
    y = 2.0 + X @ beta_star + rng.standard_normal(n)
    d = 10.0 ** rng.uniform(-r, r, size=p)
    b = 10.0 * rng.standard_normal(p)
    Xp = X * d + b
    truth = set(S.tolist())
    out = {}
    fits = {}
    for tag, Xd in [("X", X), ("Xp", Xp)]:
        s = col_sd(Xd)
        f = {}
        f["lasso_raw"] = wlasso_int(Xd, y, np.full(p, n * tau), np.zeros(p), s)[1]
        f["lasso_std"] = wlasso_int(Xd, y, n * tau * s, np.zeros(p), s)[1]
        f["gamma_intr"] = run_gamma_intr(Xd, y, s, n, tau)
        bg, Hg = run_gamma_free(Xd, y, s)
        f["gamma_free"] = bg
        btp, Htp, Jtp = run_twopoint(Xd, y, s)
        f["twopoint_free"] = btp
        f["haar_free"] = run_haar(Xd, y, s)
        if kind == "orth":
            f["l0_orth"] = l0_orth(Xd, y, p)
        fits[tag] = f
        if tag == "X":
            out["H_gamma_free"] = Hg[-1]
            out["H_twopoint"] = Htp
            out["J_twopoint_decreases"] = int(np.sum(np.diff(Jtp) < -1e-8))
    for name in fits["X"]:
        Sa, Sb = supp(fits["X"][name]), supp(fits["Xp"][name])
        out[name] = {"dS": len(Sa ^ Sb), "FP": len(Sa - truth), "FN": len(truth - Sa),
                     "FP_t": len(Sb - truth), "FN_t": len(truth - Sb)}
    return out


def single_scale(rng, R):
    """One null column rescaled by d; is it selected at the last iterate?"""
    res = {name: {str(d): 0 for d in D_LIST} for name in ["gamma_free", "twopoint_free",
                                                          "haar_free", "lasso_raw"]}
    for _ in range(R):
        X = make_design(rng, "orth")
        n, p = X.shape
        tau = math.sqrt(2 * math.log(p) / n)
        S = rng.choice(p, size=5, replace=False)
        nulls = np.setdiff1d(np.arange(p), S)
        j0 = int(rng.choice(nulls))
        beta_star = np.zeros(p)
        beta_star[S] = rng.choice([-1, 1], size=5) * rng.uniform(3, 5, size=5) * tau
        y = 2.0 + X @ beta_star + rng.standard_normal(n)
        for d in D_LIST:
            dd = np.ones(p)
            dd[j0] = d
            Xd = X * dd
            s = col_sd(Xd)
            fits = {"gamma_free": run_gamma_free(Xd, y, s)[0],
                    "twopoint_free": run_twopoint(Xd, y, s)[0],
                    "haar_free": run_haar(Xd, y, s),
                    "lasso_raw": wlasso_int(Xd, y, np.full(p, n * tau), np.zeros(p), s)[1]}
            for name, be in fits.items():
                res[name][str(d)] += int(be[j0] != 0)
    return {name: {d: v / R for d, v in dct.items()} for name, dct in res.items()}


def main(quick=False):
    rng = np.random.default_rng(SEED)
    R = 4 if quick else 30
    t0 = time.time()
    results = {"config": {"seed": SEED, "R": R, "K": K_EM, "a": A_SHAPE, "c": C_HYP,
                          "omega": OMEGA, "kappa": KAPPA, "r_list": R_LIST, "d_list": D_LIST},
               "paired": {}, "single_scale": None}
    for kind in ["orth", "corr"]:
        for r in R_LIST:
            key = f"{kind}_r{r:.2f}"
            reps = [one_rep(rng, kind, r) for _ in range(R)]
            results["paired"][key] = reps
            print(key, f"{time.time() - t0:.0f}s", flush=True)
    results["single_scale"] = single_scale(rng, R)
    print("single_scale", f"{time.time() - t0:.0f}s", flush=True)
    path = os.path.join(HERE, "results_design_free_invariance.json" if not quick
                        else "results_design_free_invariance_quick.json")
    with open(path, "w") as fh:
        json.dump(results, fh, indent=1)
    print("wrote", path)


if __name__ == "__main__":
    main(quick="--quick" in sys.argv)
