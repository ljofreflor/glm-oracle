"""Joint Gamma-Exponential EM with correlated Gaussian designs (issue #9).

Model: y = X beta* + eps, eps ~ N(0, I_n), columns scaled to ||X_j||^2 = n.
Hierarchy: beta_j | lambda_j ~ Laplace(lambda_j), lambda_j | H ~ Gamma(a, rate 1/H),
H ~ Exp(c), with a = c = 1 fixed.

EM (latent lambda_j), one step from (beta, H):
  w_j  = (a+1) / (1/H + |beta_j|)
  beta <- argmin 1/2 ||y - X beta||^2 + sum_j w_j |beta_j|   (exact weighted LASSO)
  H    <- (sqrt(a^2 p^2 + 4 c sum_j w_j) - a p) / (2 c)

The weighted LASSO is solved by FISTA on the Gram form, then polished: the support and signs
found by FISTA define a candidate by the restricted normal equations, which is accepted only if
the KKT conditions hold (sign agreement and dual feasibility). Accepted candidates are exact
minimizers; the rate of accepted (certified) solves is reported.

Methods, all on the same simulated (X, y) in each replication:
  em_null : EM from beta = 0, H = p/c
  em_ls   : EM from beta = OLS, H = p/c
  lasso_cv: LASSO, lambda by 5-fold CV (40-point grid)
  alasso  : adaptive LASSO, weights 1/|OLS_j| (OLS refit on each training fold), lambda by
            5-fold CV
  oracle  : least squares restricted to the true support

Designs: orthogonal (X^T X = n I), AR(1) rho in {0.3, 0.6, 0.9}, equicorrelated rho in
{0.3, 0.6}, and an irrepresentable-violating design whose decoy column has
|X_j^T X_S (X_S^T X_S)^{-1} sign(beta*_S)| > 1.

Simulation results illustrate the theorems; they do not prove them.
"""
import json
import sys
import time
from multiprocessing import Pool

import numpy as np

A, C = 1.0, 1.0


def soft(z, t):
    return np.sign(z) * np.maximum(np.abs(z) - t, 0.0)


def wlasso(G, xty, w, beta0=None, L=None, tol=1e-10, max_iter=20000):
    """Exact weighted LASSO min 1/2 b'Gb - xty'b + sum w|b| (Gram form). Returns (beta, exact)."""
    p = xty.size
    if L is None:
        L = np.linalg.eigvalsh(G)[-1]
    b = np.zeros(p) if beta0 is None else beta0.copy()
    z, t = b.copy(), 1.0
    for it in range(max_iter):
        bn = soft(z + (xty - G @ z) / L, w / L)
        tn = (1 + np.sqrt(1 + 4 * t * t)) / 2
        if np.dot(bn - b, z - bn) > 0:  # adaptive restart
            tn = 1.0
            z = bn.copy()
        else:
            z = bn + ((t - 1) / tn) * (bn - b)
        b, t = bn, tn
        if it % 25 == 24:
            cand, ok = polish(G, xty, w, b)
            if ok:
                return cand, True
            g = xty - G @ b
            act = b != 0
            viol = max(np.max(np.abs(g[act] - w[act] * np.sign(b[act])), initial=0.0),
                       np.max(np.abs(g[~act]) - w[~act], initial=0.0))
            if viol < tol * max(1.0, np.max(w)):
                return b, False
    return b, False


def polish(G, xty, w, b, thr=1e-12):
    act = np.abs(b) > thr
    s = np.sign(b[act])
    cand = np.zeros_like(b)
    if act.any():
        try:
            cand[act] = np.linalg.solve(G[np.ix_(act, act)], xty[act] - w[act] * s)
        except np.linalg.LinAlgError:
            return b, False
        if np.any(np.sign(cand[act]) != s):
            return b, False
    g = xty - G @ cand
    ok = np.all(np.abs(g[~act]) <= w[~act] * (1 + 1e-9))
    return cand, bool(ok)


def joint_obj(yy, G, xty, beta, H, p):
    rss = yy - 2 * beta @ xty + beta @ G @ beta
    return (-0.5 * rss + p * np.log(H) - C * H
            - (A + 1) * np.sum(np.log1p(H * np.abs(beta))))


def em(G, xty, yy, beta, H, L, iters=60):
    p = xty.size
    traj, objs, exact = [beta.copy()], [joint_obj(yy, G, xty, beta, H, p)], True
    Hs, ws = [H], []
    for _ in range(iters):
        w = (A + 1) / (1.0 / H + np.abs(beta))
        ws.append(w)
        bn, ok = wlasso(G, xty, w, beta0=beta, L=L)
        exact &= ok
        Hn = (np.sqrt(A * A * p * p + 4 * C * w.sum()) - A * p) / (2 * C)
        done = np.max(np.abs(bn - beta)) < 1e-12 and abs(Hn - H) < 1e-12 * H
        beta, H = bn, Hn
        traj.append(beta.copy())
        Hs.append(H)
        objs.append(joint_obj(yy, G, xty, beta, H, p))
        if done:
            break
    return traj, Hs, np.array(objs), ws, exact


def lasso_path(G, xty, lams, L, wscale=None):
    p = xty.size
    ws = np.ones(p) if wscale is None else wscale
    b, out = np.zeros(p), []
    for lam in lams:
        b, _ = wlasso(G, xty, lam * ws, beta0=b, L=L, tol=1e-8, max_iter=5000)
        out.append(b.copy())
    return out


def cv_lasso(X, y, adaptive, rng, nfold=5, nlam=40):
    n, p = X.shape
    folds = rng.permutation(n) % nfold
    G, xty = X.T @ X, X.T @ y

    def weights(Gt, xtyt):
        if not adaptive:
            return np.ones(p)
        bols = np.linalg.solve(Gt, xtyt)
        return 1.0 / np.maximum(np.abs(bols), 1e-12)

    wfull = weights(G, xty)
    lmax = np.max(np.abs(xty) / wfull)
    lams = lmax * np.logspace(0, -3, nlam)
    err = np.zeros(nlam)
    for f in range(nfold):
        tr, te = folds != f, folds == f
        Gt, xtyt = X[tr].T @ X[tr], X[tr].T @ y[tr]
        Lt = np.linalg.eigvalsh(Gt)[-1]
        path = lasso_path(Gt, xtyt, lams, Lt, weights(Gt, xtyt))
        for i, b in enumerate(path):
            err[i] += np.sum((y[te] - X[te] @ b) ** 2)
    lam = lams[int(np.argmin(err))]
    L = np.linalg.eigvalsh(G)[-1]
    b, _ = wlasso(G, xty, lam * wfull, L=L, tol=1e-10)
    return b


def make_design(kind, n, p, s, rng):
    if kind == "orth":
        Q, _ = np.linalg.qr(rng.standard_normal((n, p)))
        X = np.sqrt(n) * Q
        S = np.sort(rng.choice(p, s, replace=False))
        signs = rng.choice([-1.0, 1.0], s)
        return X, S, signs
    if kind.startswith("ar"):
        rho = float(kind[2:])
        Z = rng.standard_normal((n, p))
        X = np.empty((n, p))
        X[:, 0] = Z[:, 0]
        for j in range(1, p):
            X[:, j] = rho * X[:, j - 1] + np.sqrt(1 - rho * rho) * Z[:, j]
        S = np.sort(rng.choice(p, s, replace=False))
        signs = rng.choice([-1.0, 1.0], s)
    elif kind.startswith("eq"):
        rho = float(kind[2:])
        X = np.sqrt(1 - rho) * rng.standard_normal((n, p)) + np.sqrt(rho) * rng.standard_normal((n, 1))
        S = np.sort(rng.choice(p, s, replace=False))
        signs = rng.choice([-1.0, 1.0], s)
    elif kind == "irrep":
        # decoy column p-1 = (2/3)(x_0 + x_1) + small noise: sign-irrepresentable constant 4/3
        X = rng.standard_normal((n, p))
        S = np.arange(s)
        signs = np.ones(s)
        X[:, p - 1] = (2.0 / 3.0) * (X[:, 0] + X[:, 1]) + 0.2 * rng.standard_normal(n)
    else:
        raise ValueError(kind)
    X *= np.sqrt(n) / np.linalg.norm(X, axis=0)
    return X, S, signs


def irrep_constant(G, S, signs):
    p = G.shape[0]
    Sc = np.setdiff1d(np.arange(p), S)
    theta = np.linalg.solve(G[np.ix_(S, S)], G[np.ix_(S, Sc)])
    return float(np.max(np.abs(signs @ theta)))


def metrics(beta, bstar, X, S_mask):
    Sh = beta != 0
    tp = int(np.sum(Sh & S_mask))
    fp = int(np.sum(Sh & ~S_mask))
    fn = int(np.sum(~Sh & S_mask))
    return dict(exact=bool(np.array_equal(Sh, S_mask)),
                fdr=fp / max(1, tp + fp), fnr=fn / max(1, int(S_mask.sum())),
                l2=float(np.linalg.norm(beta - bstar)),
                pred=float(np.sum((X @ (beta - bstar)) ** 2) / X.shape[0]))


def one_rep(args):
    kind, n, p, s, b0, rep, seed = args
    rng = np.random.default_rng([seed, rep, sum(map(ord, kind))])
    X, S, signs = make_design(kind, n, p, s, rng)
    bstar = np.zeros(p)
    bstar[S] = b0 * signs
    y = X @ bstar + rng.standard_normal(n)
    G, xty, yy = X.T @ X, X.T @ y, float(y @ y)
    L = np.linalg.eigvalsh(G)[-1]
    S_mask = bstar != 0
    out = dict(design=kind, rep=rep, irrep=irrep_constant(G, S, signs),
               min_eig_SS_over_n=float(np.linalg.eigvalsh(G[np.ix_(S, S)] / n)[0]))
    # oracle
    t0 = time.perf_counter()
    bor = np.zeros(p)
    bor[S] = np.linalg.solve(G[np.ix_(S, S)], xty[S])
    out["oracle"] = metrics(bor, bstar, X, S_mask) | dict(time=time.perf_counter() - t0)
    # EM from the null start and from OLS
    for name, b_init in (("em_null", np.zeros(p)), ("em_ls", np.linalg.solve(G, xty))):
        t0 = time.perf_counter()
        traj, Hs, objs, ws, exact = em(G, xty, yy, b_init, p / C, L)
        el = time.perf_counter() - t0
        beta = traj[-1]
        mono = bool(np.all(np.diff(objs) >= -1e-8 * np.maximum(1.0, np.abs(objs[:-1]))))
        w = ws[-1]
        sep = float(np.min(w[~S_mask]) / np.max(w[S_mask]))
        step = {}
        for m in (1, 2, 3):
            if m < len(traj):
                bm = traj[m]
                step[f"exact_m{m}"] = bool(np.array_equal(bm != 0, S_mask))
                step[f"n_dist_oracle_m{m}"] = float(n * np.max(np.abs(bm - bor)))
        out[name] = metrics(beta, bstar, X, S_mask) | dict(
            time=el, iters=len(traj) - 1, monotone=mono, certified=bool(exact),
            H_over_p=float(Hs[-1] / p), weight_separation=sep,
            n_dist_oracle=float(n * np.max(np.abs(beta - bor))), **step)
    # LASSO-CV and adaptive LASSO
    for name, adaptive in (("lasso_cv", False), ("alasso", True)):
        t0 = time.perf_counter()
        b = cv_lasso(X, y, adaptive, rng)
        out[name] = metrics(b, bstar, X, S_mask) | dict(time=time.perf_counter() - t0)
    return out


def summarize(rows):
    by = {}
    for r in rows:
        by.setdefault(r["design"], []).append(r)
    summary = []
    for d, rs in by.items():
        ent = dict(design=d, reps=len(rs),
                   irrep_mean=float(np.mean([r["irrep"] for r in rs])),
                   min_eig_SS_over_n_mean=float(np.mean([r["min_eig_SS_over_n"] for r in rs])))
        for meth in ("em_null", "em_ls", "lasso_cv", "alasso", "oracle"):
            ms = [r[meth] for r in rs]
            e = {k: float(np.mean([m[k] for m in ms])) for k in ("exact", "fdr", "fnr", "l2", "pred",
                                                                "time")}
            if meth.startswith("em"):
                for k in ("iters", "H_over_p", "weight_separation", "n_dist_oracle",
                          "exact_m1", "exact_m2", "exact_m3", "n_dist_oracle_m2"):
                    vals = [m[k] for m in ms if k in m]
                    if vals:
                        e[k] = float(np.mean(vals)) if k != "n_dist_oracle_m2" else float(np.max(vals))
                e["all_monotone"] = all(m["monotone"] for m in ms)
                e["all_certified"] = all(m["certified"] for m in ms)
                e["min_weight_separation"] = float(np.min([m["weight_separation"] for m in ms]))
            ent[meth] = e
        summary.append(ent)
    return summary


def main():
    n, p, s, b0 = 4000, 400, 5, 0.5
    reps = int(sys.argv[1]) if len(sys.argv) > 1 else 30
    seed = 20261211
    designs = ["orth", "ar0.3", "ar0.6", "ar0.9", "eq0.3", "eq0.6", "irrep"]
    tasks = [(d, n, p, s, b0, r, seed) for d in designs for r in range(reps)]
    with Pool(12) as pool:
        rows = pool.map(one_rep, tasks)
    json.dump(dict(setting=dict(n=n, p=p, s=s, b0=b0, a=A, c=C, reps=reps, seed=seed,
                                sqrt_n_log_p=float(np.sqrt(n * np.log(p)))),
                   summary=summarize(rows), rows=rows), sys.stdout, indent=1)


if __name__ == "__main__":
    main()
