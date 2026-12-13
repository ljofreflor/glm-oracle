"""Paired simulations: affine equivariance of the hierarchical EM-LASSO (issue #30, RQ10).

Gaussian linear model with an unpenalized intercept, sigma = 1 known:
    y = beta0* 1 + X beta* + eps.
Each replication fits every method twice, on the same y and two designs:
    X  (original)   and   X' = X D + 1 b^T,   D = diag(d),
with |d_j| spread over six orders of magnitude, signs mixed, and large shifts b_j.

Methods (all with an unpenalized intercept):
  lasso_raw     plain LASSO, weight n*tau on every |beta_j| (units ignored)
  lasso_std     standardized LASSO, weight n*tau*s_j, with s_j the column sd (1/n convention)
  alasso_std    adaptive LASSO, weight n*tau^2 * s_j / |s_j b_j| with b from lasso_std
  pc_free       EM with free individual rates in original units (Park--Casella type,
                Gamma(a=1) rates):
                  w_j = (a+1)/(1/H + |beta_j|),  H' = hStep(a, c, p, sum_j w_j)
  gamma_intr    intrinsic-rate EM, Gamma(a=1):
                  w_j = s_j (a+1)/(1/H + s_j|beta_j|),  H' = hStep(a, c, p, sum_j gdp(s_j|beta_j|))
  hn_intr       intrinsic-rate EM, half-normal base law (gen. Gamma a=1, r=2); E-step and exact
                M-step by quadrature (reused from sim_scale_family_em.py)
EM start: beta = 0, H0 = n tau / R (universal threshold), K = 30 iterations.

The beta-step is an exact weighted LASSO with an intercept, solved by our own coordinate
descent on the raw design (never on a rescaled copy). Inner stopping rule: intrinsic
(max_j s_j |change in beta_j| < 1e-12) unless noted.

Recorded per EM iteration k (X versus X'):
  dS   = |S^(k) symmetric-difference S'^(k)|
  eth  = max_j |theta'_j - sign(d_j) theta_j|,  theta_j = s_j beta_j
  eH   = |H' - H|  (relative)
  eeta = max_i |eta'_i - eta_i|
  ew   = max_j |w'_j - |d_j| w_j| / max_j |d_j| w_j
  egap = |gap' - gap|, duality gaps of the beta-step (intercept dual, sum u = 0)
Also FP, FN against the truth, and sqrt(n) * max_{j in S} |theta_j - theta^oracle_j| (p < n).

Stopping-rule experiment: the EM stopped at the first k with max |beta^(k) - beta^(k-1)| < 1e-4
(original units), versus max |theta^(k) - theta^(k-1)| < 1e-4 (intrinsic).

Outputs: experiments/results_affine_equivariance.json.
"""
import json
import math
import os
import sys
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from sim_scale_family_em import family, e_step, m_step  # noqa: E402

SEED = 20261214
A_SHAPE, C_HYP, DELTA = 1.0, 1.0, 0.1
K_EM = 30


def soft(z, t):
    return np.sign(z) * max(abs(z) - t, 0.0) if np.isscalar(z) else np.sign(z) * np.maximum(
        np.abs(z) - t, 0.0)


def col_sd(X):
    return X.std(axis=0)  # 1/n convention


def wlasso_int(X, y, w, beta_init, s, tol=1e-12, maxsweep=20000, rule="intrinsic"):
    """Exact weighted LASSO with an unpenalized intercept by coordinate descent on the raw design.
    Weights may be +inf (coordinate fixed at 0). Returns (b0, beta, sweeps)."""
    n, p = X.shape
    xm = X.mean(axis=0)
    Xc = X - xm
    yc = y - y.mean()
    col = (Xc * Xc).sum(axis=0)
    beta = beta_init.copy()
    r = yc - Xc @ beta
    sweeps = 0
    active = np.arange(p)
    full = True
    while sweeps < maxsweep:
        sweeps += 1
        maxchg = 0.0
        idx = np.arange(p) if full else active
        for j in idx:
            if col[j] == 0.0:
                continue
            bj = beta[j]
            if not np.isfinite(w[j]):
                nb = 0.0
            else:
                z = bj + (Xc[:, j] @ r) / col[j]
                nb = soft(z, w[j] / col[j])
            if nb != bj:
                r -= Xc[:, j] * (nb - bj)
                beta[j] = nb
                ch = abs(nb - bj) * (s[j] if rule == "intrinsic" else 1.0)
                if ch > maxchg:
                    maxchg = ch
        if maxchg < tol:
            if full:
                break
            full = True
        else:
            if full:
                active = np.flatnonzero(beta != 0.0)
                full = active.size == 0
    b0 = y.mean() - xm @ beta
    return b0, beta, sweeps


def dual_gap(X, y, w, b0, beta):
    """Duality gap of 1/2||y - b0 - X beta||^2 + sum w|beta| with an unpenalized intercept.
    Dual point: centered residual scaled into {sum u = 0, |X_j^T u| <= w_j}."""
    Xc = X - X.mean(axis=0)
    yc = y - y.mean()
    r = yc - Xc @ beta
    corr = np.abs(Xc.T @ r)
    fin = np.isfinite(w)
    with np.errstate(divide="ignore", invalid="ignore"):
        ratio = np.where(fin & (corr > 0), w / corr, np.inf)
    scale = min(1.0, float(ratio.min())) if ratio.size else 1.0
    u = r * scale
    resid = y - b0 - X @ beta
    pen = np.sum(np.where(beta != 0, w * np.abs(beta), 0.0))
    P = 0.5 * resid @ resid + pen
    D = 0.5 * yc @ yc - 0.5 * (yc - u) @ (yc - u)
    return P - D


def hstep(a, c, p, W):
    return (math.sqrt(a * a * p * p + 4 * c * W) - a * p) / (2 * c)


def gdp(a, H, t):
    return (a + 1) / (1 / H + t)


def run_em(method, X, y, s, n, tau, K=K_EM, stop_rule=None, F=None):
    """Returns per-iteration list of (b0, beta, H, w) and the stopping index (if stop_rule)."""
    p = X.shape[1]
    a, c = A_SHAPE, C_HYP
    R = (a + 1) if F is None else F["R"]
    H = n * tau / R
    beta = np.zeros(p)
    b0 = y.mean()
    out = []
    kstop = None
    for k in range(K):
        if method == "pc_free":
            w = gdp(a, H, np.abs(beta))
        elif method == "gamma_intr":
            w = s * gdp(a, H, s * np.abs(beta))
        elif method == "hn_intr":
            w = s * e_step(F, H, s * np.abs(beta))
        b0n, betan, _ = wlasso_int(X, y, w, beta, s)
        if method == "pc_free":
            Hn = hstep(a, c, p, np.sum(w))
        elif method == "gamma_intr":
            Hn = hstep(a, c, p, np.sum(gdp(a, H, s * np.abs(beta))))
        else:
            Hn = m_step(F, H, s * np.abs(beta), p, c)
        if stop_rule is not None and kstop is None and k > 0:
            if stop_rule == "original":
                chg = np.max(np.abs(betan - beta))
            else:
                chg = np.max(s * np.abs(betan - beta))
            if chg < 1e-4:
                kstop = k
        gap = dual_gap(X, y, w, b0n, betan)
        out.append({"b0": b0n, "beta": betan, "H": Hn, "w": w, "gap": gap})
        beta, b0, H = betan, b0n, Hn
    return out, kstop


def ar_design(rng, n, p, rho):
    Z = rng.standard_normal((n, p))
    X = np.empty((n, p))
    X[:, 0] = Z[:, 0]
    for j in range(1, p):
        X[:, j] = rho * X[:, j - 1] + math.sqrt(1 - rho * rho) * Z[:, j]
    return X


def make_design(rng, kind):
    if kind == "orth":
        n, p = 200, 50
        G = rng.standard_normal((n, p))
        G -= G.mean(axis=0)
        Q, _ = np.linalg.qr(G)
        X = Q * math.sqrt(n) + rng.normal(0, 3, size=p)  # centered columns orthogonal, sd 1
    elif kind == "corr":
        n, p = 200, 50
        X = ar_design(rng, n, p, 0.6)
    elif kind == "rankdef":
        n, p = 100, 60
        X = ar_design(rng, n, p, 0.5)
        X[:, -1] = 3.0 * X[:, 0] + 5.0  # exact collinearity with column 0 (after centering)
    elif kind == "highdim":
        n, p = 100, 300
        X = ar_design(rng, n, p, 0.5)
    return X


def transform(rng, p):
    mag = 10.0 ** rng.uniform(-3, 3, size=p)
    sgn = rng.choice([-1.0, 1.0], size=p)
    d = sgn * mag
    b = 10.0 ** rng.uniform(0, 2, size=p) * rng.standard_normal(p)
    return d, b


def one_rep(rng, kind, F_hn):
    X = make_design(rng, kind)
    n, p = X.shape
    tau = math.sqrt(2 * (1 + DELTA) * math.log(p) / n)
    s = col_sd(X)
    S = rng.choice(p - 1 if kind == "rankdef" else p, size=5, replace=False)
    if kind == "rankdef":
        S = np.where(S == 0, 1, S)  # keep the collinear pair out of the truth
        S = np.unique(S)
    theta = np.zeros(p)
    theta[S] = rng.choice([-1, 1], size=S.size) * rng.uniform(3, 5, size=S.size) * tau
    beta_star = theta / s
    y = 2.0 + X @ beta_star + rng.standard_normal(n)
    d, b = transform(rng, p)
    Xp = X * d + b
    sp = col_sd(Xp)
    truth = set(S.tolist())
    rec = {"kind": kind, "n": n, "p": p}
    # oracle (p < n): OLS on S with intercept, in intrinsic units
    if p < n:
        A = np.column_stack([np.ones(n), X[:, S]])
        coef = np.linalg.lstsq(A, y, rcond=None)[0]
        th_or = coef[1:] * s[S]
    else:
        th_or = None

    def supp(beta):
        return set(np.flatnonzero(beta != 0).tolist())

    # single-fit LASSO variants
    single = {}
    for name in ["lasso_raw", "lasso_std", "alasso_std"]:
        res = []
        pilots = []
        for Xd, sd in [(X, s), (Xp, sp)]:
            if name == "lasso_raw":
                w = np.full(p, n * tau)
            else:
                w = n * tau * sd
            b0_, be_, _ = wlasso_int(Xd, y, w, np.zeros(p), sd)
            if name == "alasso_std":
                th = sd * be_
                with np.errstate(divide="ignore"):
                    w = n * tau * tau * sd / np.abs(th)
                b0_, be_, _ = wlasso_int(Xd, y, w, np.zeros(p), sd)
            res.append((b0_, be_, sd))
        (b0a, ba, sa), (b0b, bb, sb) = res
        Sa, Sb = supp(ba), supp(bb)
        single[name] = {
            "dS": len(Sa ^ Sb),
            "eth": float(np.max(np.abs(sb * bb - np.sign(d) * sa * ba))),
            "eeta": float(np.max(np.abs((b0b + Xp @ bb) - (b0a + X @ ba)))),
            "FP": len(Sa - truth), "FN": len(truth - Sa),
            "FP_t": len(Sb - truth), "FN_t": len(truth - Sb),
        }
    rec["single"] = single
    # EM methods
    em = {}
    for name in ["pc_free", "gamma_intr", "hn_intr"]:
        F = F_hn if name == "hn_intr" else None
        o1, _ = run_em(name, X, y, s, n, tau, F=F)
        o2, _ = run_em(name, Xp, y, sp, n, tau, F=F)
        per = []
        for k in range(K_EM):
            A1, A2 = o1[k], o2[k]
            S1, S2 = supp(A1["beta"]), supp(A2["beta"])
            th1, th2 = s * A1["beta"], sp * A2["beta"]
            eta1 = A1["b0"] + X @ A1["beta"]
            eta2 = A2["b0"] + Xp @ A2["beta"]
            wfin = np.isfinite(A1["w"]) & np.isfinite(A2["w"])
            ref = np.abs(d) * A1["w"]
            ew = float(np.max(np.abs(A2["w"][wfin] - ref[wfin])) / np.max(np.abs(ref[wfin])))
            item = {
                "dS": len(S1 ^ S2),
                "eth": float(np.max(np.abs(th2 - np.sign(d) * th1))),
                "eH": float(abs(A2["H"] - A1["H"]) / A1["H"]),
                "eeta": float(np.max(np.abs(eta2 - eta1))),
                "ew": ew,
                "egap": float(abs(A2["gap"] - A1["gap"])),
                "gap": float(A1["gap"]),
                "FP": len(S1 - truth), "FN": len(truth - S1),
                "FP_t": len(S2 - truth), "FN_t": len(truth - S2),
            }
            if th_or is not None:
                item["bias"] = float(math.sqrt(n) * np.max(np.abs(th1[S] - th_or)))
            per.append(item)
        em[name] = per
    rec["em"] = em
    # stopping-rule experiment (gamma_intr)
    stops = {}
    for rule in ["original", "intrinsic"]:
        _, k1 = run_em("gamma_intr", X, y, s, n, tau, stop_rule=rule)
        _, k2 = run_em("gamma_intr", Xp, y, sp, n, tau, stop_rule=rule)
        stops[rule] = [k1, k2]
    rec["stop"] = stops
    # inner-solver stopping rule in original units (one beta-step, standardized weights)
    w1 = n * tau * s
    w2 = n * tau * sp
    _, ba, _ = wlasso_int(X, y, w1, np.zeros(p), s, tol=1e-6, rule="original")
    _, bb, _ = wlasso_int(Xp, y, w2, np.zeros(p), sp, tol=1e-6, rule="original")
    _, ca, _ = wlasso_int(X, y, w1, np.zeros(p), s, tol=1e-6, rule="intrinsic")
    _, cb, _ = wlasso_int(Xp, y, w2, np.zeros(p), sp, tol=1e-6, rule="intrinsic")
    rec["inner_stop"] = {
        "original_eth": float(np.max(np.abs(sp * bb - np.sign(d) * s * ba))),
        "intrinsic_eth": float(np.max(np.abs(sp * cb - np.sign(d) * s * ca))),
    }
    return rec


def main(quick=False):
    rng = np.random.default_rng(SEED)
    F_hn = family("gengamma", a=1.0, r=2.0)
    plan = [("orth", 20), ("corr", 20), ("rankdef", 20), ("highdim", 10)]
    if quick:
        plan = [(k, 1) for k, _ in plan]
    results = []
    t0 = time.time()
    for kind, reps in plan:
        for r in range(reps):
            results.append(one_rep(rng, kind, F_hn))
            print(f"{kind} rep {r} done ({time.time() - t0:.0f}s)", flush=True)
    meta = {"seed": SEED, "a": A_SHAPE, "c": C_HYP, "delta": DELTA, "K": K_EM,
            "plan": plan}
    path = os.path.join(HERE, "results_affine_equivariance.json" if not quick
                        else "results_affine_equivariance_quick.json")
    with open(path, "w") as f:
        json.dump({"meta": meta, "results": results}, f)
    print("wrote", path)


if __name__ == "__main__":
    main(quick="--quick" in sys.argv)
