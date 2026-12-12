"""Joint Gamma-Exponential EM when p >> n: null start versus intrinsic start (issue #14).

Model: y = X beta* + eps, eps ~ N(0, I_n). Columns are scaled to ||X_j||^2 = n.
|S| = s, beta*_S = b0 * random signs.

Hierarchy: beta_j | lambda_j ~ Laplace(lambda_j), lambda_j | H ~ Gamma(a, rate 1/H) with
a in {1, 0} (a = 0 is the improper prior lambda^{-1} e^{-lambda/H}), and H ~ Exp(c) with c = 1.

One exact EM step from (beta, H):
  w_j  = (a+1) / (1/H + |beta_j|)
  beta <- argmin 1/2 ||y - X beta||^2 + sum_j w_j |beta_j|
  H    <- (sqrt(a^2 p^2 + 4 c sum_j w_j) - a p) / (2 c)

The weighted LASSO is solved by FISTA in the Gram-free form (cost O(np) per iteration). It is
then polished: the support and signs define a candidate through the restricted normal
equations, and the candidate is accepted only if the KKT conditions hold. Accepted solves are
exact minimizers; the certified fraction is reported.

Starts:
  null      : (0, p/c). Theory: absorbing when ||X^T y||_inf < (a+1) p / c
              (LeanWiki GammaExpEMHighDim.designEMStep_nullStart_absorbing).
  intrinsic : (0, H0) with H0 = min(sqrt(T ||X^T y||_inf)/(a+1), p/(2c)) and
              T = sqrt(4 n log p) (GammaExpEMHighDimOracle.tendsto_prob_intrinsicOracleEvent).
  noise     : (0, 2T/(a+1)), so the first-step penalty is 2T. This is a heuristic comparison:
              Theorem 1 needs L >> sqrt(n log p), and 2T is only of that order.
  oracle    : least squares restricted to the true support.

Observation the script records: after the first step, H grows towards p/c. The off-support
weights (a+1)H then exclude every coordinate missed by the first step, so the first step
determines the selected support.

These simulations illustrate the theorems; they do not prove them.
"""
import json
import sys
import time
from multiprocessing import Pool

import numpy as np

C = 1.0


def soft(z, t):
    return np.sign(z) * np.maximum(np.abs(z) - t, 0.0)


def polish(X, y, w, b, thr=1e-12):
    act = np.abs(b) > thr
    s = np.sign(b[act])
    cand = np.zeros_like(b)
    if act.any():
        XS = X[:, act]
        try:
            cand[act] = np.linalg.solve(XS.T @ XS, XS.T @ y - w[act] * s)
        except np.linalg.LinAlgError:
            return b, False
        if np.any(np.sign(cand[act]) != s):
            return b, False
    g = X.T @ (y - X @ cand)
    ok = np.all(np.abs(g[~act]) <= w[~act] * (1 + 1e-9))
    return cand, bool(ok)


def wlasso(X, y, w, beta0, L, tol=1e-10, max_iter=20000):
    b = beta0.copy()
    z, t = b.copy(), 1.0
    for it in range(max_iter):
        bn = soft(z + X.T @ (y - X @ z) / L, w / L)
        tn = (1 + np.sqrt(1 + 4 * t * t)) / 2
        if np.dot(bn - b, z - bn) > 0:
            tn = 1.0
            z = bn.copy()
        else:
            z = bn + ((t - 1) / tn) * (bn - b)
        b, t = bn, tn
        if it % 25 == 24:
            cand, ok = polish(X, y, w, b)
            if ok:
                return cand, True
    cand, ok = polish(X, y, w, b)
    return (cand, True) if ok else (b, False)


def joint_obj(X, y, beta, H, a):
    p = beta.size
    r = y - X @ beta
    return -0.5 * r @ r + p * np.log(H) - C * H - (a + 1) * np.sum(np.log1p(H * np.abs(beta)))


def em(X, y, H, a, L, iters=25):
    p = X.shape[1]
    beta = np.zeros(p)
    objs, exact, supports = [joint_obj(X, y, beta, H, a)], True, []
    for _ in range(iters):
        w = (a + 1) / (1.0 / H + np.abs(beta))
        bn, ok = wlasso(X, y, w, beta, L)
        exact &= ok
        Hn = (np.sqrt(a * a * p * p + 4 * C * w.sum()) - a * p) / (2 * C)
        done = np.max(np.abs(bn - beta)) < 1e-12 and abs(Hn - H) < 1e-12 * H
        beta, H = bn, Hn
        objs.append(joint_obj(X, y, beta, H, a))
        supports.append(np.flatnonzero(beta))
        if done:
            break
    objs = np.array(objs)
    mono = bool(np.all(np.diff(objs) >= -1e-7 * np.maximum(1.0, np.abs(objs[1:]))))
    return beta, H, supports, mono, exact


def make_design(kind, n, p, rng):
    Z = rng.standard_normal((n, p))
    if kind.startswith("ar"):
        rho = float(kind[2:])
        X = np.empty((n, p))
        X[:, 0] = Z[:, 0]
        for j in range(1, p):
            X[:, j] = rho * X[:, j - 1] + np.sqrt(1 - rho * rho) * Z[:, j]
    else:
        X = Z
    return X * np.sqrt(n) / np.linalg.norm(X, axis=0)


def one_rep(args):
    kind, n, p, s, b0, a, seed = args
    rng = np.random.default_rng(seed)
    X = make_design(kind, n, p, rng)
    S = np.sort(rng.choice(p, s, replace=False))
    bstar = np.zeros(p)
    bstar[S] = b0 * rng.choice([-1.0, 1.0], s)
    y = X @ bstar + rng.standard_normal(n)
    L = np.linalg.norm(X, 2) ** 2
    T = np.sqrt(4 * n * np.log(p))
    score = np.max(np.abs(X.T @ y))
    bor = np.zeros(p)
    bor[S] = np.linalg.lstsq(X[:, S], y, rcond=None)[0]
    out = {"kind": kind, "n": n, "p": p, "s": s, "b0": b0, "a": a, "seed": seed,
           "score": float(score), "absorb_cond": bool(score < (a + 1) * p / C)}
    starts = {"null": p / C,
              "intrinsic": min(np.sqrt(T * score) / (a + 1), p / (2 * C)),
              "noise": min(2 * T / (a + 1), p / (2 * C))}
    for name, H0 in starts.items():
        beta, H, sup, mono, exact = em(X, y, H0, a, L)
        supp = np.flatnonzero(beta)
        out[name] = {
            "H0": float(H0), "H_final": float(H),
            "exact_support": bool(np.array_equal(supp, S)),
            "support_size": int(supp.size),
            "first_step_support": int(sup[0].size) if sup else 0,
            "first_step_exact": bool(sup and np.array_equal(sup[0], S)),
            "support_frozen": bool(sup and all(np.array_equal(x, sup[0]) for x in sup)),
            "null_stuck": bool(supp.size == 0),
            "dist_oracle_inf": float(np.max(np.abs(beta - bor))),
            "monotone": mono, "certified": bool(exact), "iters": len(sup),
        }
    return out


def summarize(rows):
    keys = sorted({(r["kind"], r["n"], r["p"], r["b0"], r["a"]) for r in rows})
    summ = []
    for k in keys:
        rs = [r for r in rows if (r["kind"], r["n"], r["p"], r["b0"], r["a"]) == k]
        ent = {"kind": k[0], "n": k[1], "p": k[2], "b0": k[3], "a": k[4], "reps": len(rs),
               "absorb_cond_rate": float(np.mean([r["absorb_cond"] for r in rs]))}
        for m in ("null", "intrinsic", "noise"):
            ent[m] = {
                "exact_support_rate": float(np.mean([r[m]["exact_support"] for r in rs])),
                "null_stuck_rate": float(np.mean([r[m]["null_stuck"] for r in rs])),
                "first_step_exact_rate": float(np.mean([r[m]["first_step_exact"] for r in rs])),
                "support_frozen_rate": float(np.mean([r[m]["support_frozen"] for r in rs])),
                "median_support_size": float(np.median([r[m]["support_size"] for r in rs])),
                "median_dist_oracle_inf": float(np.median([r[m]["dist_oracle_inf"] for r in rs])),
                "monotone_rate": float(np.mean([r[m]["monotone"] for r in rs])),
                "certified_rate": float(np.mean([r[m]["certified"] for r in rs])),
                "median_H0": float(np.median([r[m]["H0"] for r in rs])),
            }
        summ.append(ent)
    return summ


def main():
    reps = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    base = 20261212
    configs = []
    for kind in ("iid", "ar0.3"):
        for (n, p) in ((200, 1000), (200, 4000), (1000, 10000)):
            for b0 in (1.0, 0.5):
                for a in (1.0, 0.0):
                    for r in range(reps):
                        configs.append((kind, n, p, 5, b0, a, base + r))
    t0 = time.time()
    rows = []
    with Pool() as pool:
        for k, r in enumerate(pool.imap_unordered(one_rep, configs, chunksize=1), 1):
            rows.append(r)
            if k % 20 == 0:
                print(f"{k}/{len(configs)} done, {time.time() - t0:.0f}s", flush=True)
    summ = summarize(rows)
    res = {"seed_base": base, "reps": reps, "c": C, "elapsed_s": time.time() - t0,
           "summary": summ}
    with open("experiments/results_gamma_exp_em_highdim.json", "w") as f:
        json.dump(res, f, indent=1)
    for e in summ:
        print(e["kind"], e["n"], e["p"], "b0=", e["b0"], "a=", e["a"],
              "absorb", e["absorb_cond_rate"],
              "| null exact", e["null"]["exact_support_rate"], "stuck", e["null"]["null_stuck_rate"],
              "| intr exact", e["intrinsic"]["exact_support_rate"],
              "size", e["intrinsic"]["median_support_size"],
              "frozen", e["intrinsic"]["support_frozen_rate"],
              "| noise exact", e["noise"]["exact_support_rate"],
              "size", e["noise"]["median_support_size"],
              "dist", round(e["intrinsic"]["median_dist_oracle_inf"], 4),
              "mono", e["intrinsic"]["monotone_rate"], "cert", e["intrinsic"]["certified_rate"])


if __name__ == "__main__":
    main()
