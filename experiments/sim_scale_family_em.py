"""Scale-family EM-LASSO in the Gaussian sequence model (issue #28).

Model (sigma = 1 known):  Z_j = beta*_j + eps_j / sqrt(n),  eps_j iid N(0, 1),
    lambda_j = H U_j,  U_j iid G (density g),  H ~ Exp(c),  beta_j | lambda_j ~ Laplace(lambda_j).

EM (joint in beta and H, U latent):
  E-step  w_H(t) = E[lambda | beta = t, H] = H E_x[U],  x = H t,
          where the posterior of U is q_x(du) ~ u g(u) e^{-x u} du;
          at t = 0 this is w_H(0) = R H with R = E_G[U^2] / E_G[U].
  beta    beta_j <- soft(Z_j, w_H(|beta_j|) / n).
  H       H' maximizes  sum_j E[log g(H U_j / H')] - p log H' - c H'
          (exact M-step; scalar maximization in log H').
Start (universal, deterministic and (n, p)-dependent, NOT data-adaptive):
          beta^0 = 0,  H^0 = n tau / R,  tau = sqrt(2 (1 + delta) log p / n),
so that the first step soft-thresholds at tau.  delta is an external constant: H^0 is the
regularization choice of this estimator and is reported as such.
A least-squares start (beta^0 = Z, same H^0) is run for comparison.

Families (scale-free parameterizations, c = 1 for all):
  gamma(a)            g ~ u^{a-1} e^{-u}
  gengamma(a, r)      g ~ u^{a-1} e^{-u^r}      (Weibull: a = r; half-normal: a = 1, r = 2)
  betaprime(a, b)     g ~ u^{a-1} (1+u)^{-a-b}  (E U^2 < inf iff b > 2)
  lognormal(s)        g ~ u^{-1} e^{-(log u)^2 / (2 s^2)}
  pareto(alpha)       g ~ u^{-alpha-1} on [1, inf)  (support bounded away from 0)
  degenerate          U = 1 (shared rate; no latent variable; H' = p / (sum|beta| + c))

Integrals over U use quadrature in v = log u on a fixed grid (log-space, logsumexp).

Outputs: experiments/results_scale_family_em.json, experiments/figures/scale_family_*.png.
Paired data: every family and start uses the same (beta*, eps) for a given replication.
"""
import json
import math
import os
import sys

import numpy as np
from scipy.optimize import minimize_scalar
from scipy.special import logsumexp

SEED = 20261213
HERE = os.path.dirname(os.path.abspath(__file__))

V = np.linspace(-32.0, 10.0, 4201)  # grid in log u
DV = V[1] - V[0]
U = np.exp(V)


def family(name, **kw):
    """Return dict with log g on the grid (unnormalized), an exact log g for the M-step,
    the lower edge of the support and a label."""
    if name == "gamma":
        a = kw["a"]
        lg = lambda u: (a - 1) * np.log(u) - u
        lab = f"Gamma a={a:g}"
    elif name == "gengamma":
        a, r = kw["a"], kw["r"]
        lg = lambda u: (a - 1) * np.log(u) - u ** r
        lab = f"gen. Gamma a={a:g}, r={r:g}"
    elif name == "betaprime":
        a, b = kw["a"], kw["b"]
        lg = lambda u: (a - 1) * np.log(u) - (a + b) * np.log1p(u)
        lab = f"beta prime a={a:g}, b={b:g}"
    elif name == "lognormal":
        s = kw["s"]
        lg = lambda u: -np.log(u) - np.log(u) ** 2 / (2 * s * s)
        lab = f"lognormal s={s:g}"
    elif name == "pareto":
        al = kw["alpha"]
        lg = lambda u: np.where(u >= 1.0, -(al + 1) * np.log(np.maximum(u, 1.0)), -np.inf)
        lab = f"Pareto alpha={al:g}"
    elif name == "degenerate":
        return {"name": name, "label": "degenerate U=1", "R": 1.0, "kw": kw}
    else:
        raise ValueError(name)
    with np.errstate(divide="ignore", invalid="ignore"):
        lgg = lg(U)
    # size-biased base on the grid, in the measure dv: u g(u) du = u^2 g(u) dv
    base = lgg + 2 * V
    m1 = logsumexp(base + V)
    m0 = logsumexp(base)
    R = float(np.exp(m1 - m0))
    return {"name": name, "label": lab, "lg": lg, "lgg": lgg, "base": base, "R": R, "kw": kw}


def post_logw(F, x):
    """log posterior weights of U on the grid for tilt x (normalized)."""
    lw = F["base"] - x * U
    return lw - logsumexp(lw)


def e_step(F, H, t):
    """w_H(t) for an array t >= 0."""
    t = np.atleast_1d(t)
    out = np.empty_like(t, dtype=float)
    for i, ti in enumerate(t):
        if ti == 0:
            out[i] = F["R"] * H
        else:
            out[i] = H * math.exp(logsumexp(post_logw(F, H * ti) + V))
    return out


def m_step(F, H, t, p, c):
    """Exact M-step for H given the current |beta| (array t) and the current H."""
    if F["name"] == "pareto":
        return min(H, F["kw"]["alpha"] * p / c)
    if F["name"] == "degenerate":
        return p / (np.sum(t) + c)
    nz = t[t > 0]
    p0 = p - nz.size
    W = [np.exp(post_logw(F, 0.0))] + [np.exp(post_logw(F, H * ti)) for ti in nz]
    mult = np.array([p0] + [1] * nz.size, dtype=float)
    W = np.array(W)
    keep = W.max(axis=0) > 1e-300
    Wk, Uk = W[:, keep], U[keep]

    def negQ(h):
        Hp = math.exp(h)
        with np.errstate(divide="ignore", invalid="ignore"):
            lg = F["lg"](H * Uk / Hp)
        val = (Wk * lg).sum(axis=1)
        return -(np.dot(mult, val) - p * h - c * Hp)

    lo, hi = math.log(H) - 25, math.log(max(H, p / c)) + 5
    r = minimize_scalar(negQ, bounds=(lo, hi), method="bounded", options={"xatol": 1e-10})
    return math.exp(r.x)


def soft(z, thr):
    return np.sign(z) * np.maximum(np.abs(z) - thr, 0.0)


def run_em(F, Z, n, p, c, H0, beta0, K):
    beta = beta0.copy()
    H = H0
    traj = []
    for k in range(1, K + 1):
        if F["name"] == "degenerate":
            w = np.full(p, H)
        else:
            t = np.abs(beta)
            w = np.full(p, F["R"] * H)
            nz = t > 0
            if nz.any():
                w[nz] = e_step(F, H, t[nz])
        tw = float(np.max(np.abs(beta) * w)) if np.any(beta != 0) else 0.0
        beta = soft(Z, w / n)
        H = m_step(F, H, np.abs(beta), p, c)
        traj.append((beta.copy(), H, tw))
    return traj


def gamma_check():
    """The generic M-step must match the closed form c H'^2 + a p H' = H sum E[U]."""
    F = family("gamma", a=1.5)
    rng = np.random.default_rng(1)
    p, c, H = 50, 1.0, 7.0
    t = np.where(rng.random(p) < 0.2, rng.random(p), 0.0)
    a = 1.5
    EU = (a + 1) / (1 + H * t)  # E_x[U] for Gamma(a,1) size-biased tilt: (a+1)/(1+x)
    S = H * EU.sum()
    closed = (-a * p + math.sqrt(a * a * p * p + 4 * c * S)) / (2 * c)
    num = m_step(F, H, t, p, c)
    w_num = e_step(F, H, np.array([0.3]))[0]
    w_cl = H * (a + 1) / (1 + H * 0.3)
    return {"Hprime_numeric": num, "Hprime_closed": closed, "w_numeric": w_num, "w_closed": w_cl,
            "R_numeric": F["R"], "R_closed": a + 1}


def L_curve(F, xs):
    return [float(x * math.exp(logsumexp(post_logw(F, x) + V))) for x in xs]


FAMILIES = [
    ("gamma", {"a": 1.0}),
    ("gengamma", {"a": 1.0, "r": 2.0}),
    ("gengamma", {"a": 1.5, "r": 1.5}),
    ("betaprime", {"a": 1.0, "b": 3.0}),
    ("lognormal", {"s": 1.0}),
    ("pareto", {"alpha": 3.0}),
    ("degenerate", {}),
]


def main(quick=False):
    rng = np.random.default_rng(SEED)
    n, s, c, delta = 200, 10, 1.0, 0.1
    ps = [500, 5000] if quick else [500, 5000, 50000]
    mults = [0.8, 1.5, 2.3, 4.0]
    reps = 10 if quick else 40
    K = 25 if quick else 40
    Fs = [family(nm, **kw) for nm, kw in FAMILIES]
    out = {"seed": SEED, "n": n, "s": s, "c": c, "delta": delta, "K": K, "reps": reps,
           "gamma_check": gamma_check(), "families": {}, "runs": []}
    xs = np.geomspace(1e-2, 1e6, 60)
    for F in Fs:
        info = {"label": F["label"], "R": F["R"]}
        if F["name"] != "degenerate":
            info["L_x"] = list(map(float, xs))
            info["L"] = L_curve(F, xs)
        out["families"][F["label"]] = info
        print(F["label"], "R =", F["R"], file=sys.stderr)
    for p in ps:
        tau = math.sqrt(2 * (1 + delta) * math.log(p) / n)
        for m in mults:
            for r in range(reps):
                eps = rng.standard_normal(p)
                bstar = np.zeros(p)
                S = rng.choice(p, s, replace=False)
                bstar[S] = m * tau * rng.choice([-1.0, 1.0], s)
                Z = bstar + eps / math.sqrt(n)
                Sset = set(S.tolist())
                for F in Fs:
                    H0 = n * tau / F["R"]
                    for start in ("univ", "ls"):
                        if start == "ls" and (m != 2.3 or p != ps[1]):
                            continue
                        b0 = np.zeros(p) if start == "univ" else Z.copy()
                        traj = run_em(F, Z, n, p, c, H0, b0, K)
                        exact = [set(np.flatnonzero(b).tolist()) == Sset for b, _, _ in traj]
                        fp = [int(np.sum((b != 0) & (bstar == 0))) for b, _, _ in traj]
                        fn = [int(np.sum((b == 0) & (bstar != 0))) for b, _, _ in traj]
                        bias = [float(math.sqrt(n) * np.max(np.abs(b[S] - Z[S]))) for b, _, _ in traj[1:]]
                        Hs = [h for _, h, _ in traj]
                        out["runs"].append({
                            "p": p, "mult": m, "rep": r, "family": F["label"], "start": start,
                            "tau": tau, "H0": H0,
                            "exact_all_k": bool(all(exact)), "exact_final": bool(exact[-1]),
                            "fp_final": fp[-1], "fn_final": fn[-1], "fp_max": max(fp),
                            "sqrt_n_bias_sup_k_ge2": max(bias), "sqrt_n_bias_final": bias[-1],
                            "H_final": Hs[-1], "H_min": min(Hs), "H_over_p_c": Hs[-1] * c / p,
                            "max_tw_active": max(tw for _, _, tw in traj),
                            "H_path": Hs if r == 0 else None,
                        })
            print(f"p={p} mult={m} done", file=sys.stderr)
    path = os.path.join(HERE, "results_scale_family_em" + ("_quick" if quick else "") + ".json")
    with open(path, "w") as f:
        json.dump(out, f)
    print(path)


if __name__ == "__main__":
    main(quick="--quick" in sys.argv)
