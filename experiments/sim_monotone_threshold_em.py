#!/usr/bin/env python3
"""Numerical checks for monotone thresholded EM / Bregman deletion.

Executed artifact for the 2026-12-08 research iteration. Verifies:
1. Orthogonal deletion-cost identity q(P_J(u))-q(u) = (n/2) sum_{j in J} u_j^2
2. General-design Bregman identity q(v)-q(u) = D_f(v,u) under KKT
3. Small orthogonal Gaussian comparison of EM vs monotone/sufficient GEM
"""

from __future__ import annotations

import json
from dataclasses import asdict, dataclass
from pathlib import Path

import numpy as np

OUT = Path(__file__).resolve().parent / "results_monotone_threshold_em.json"


def soft_threshold(z: np.ndarray, thr: np.ndarray) -> np.ndarray:
    return np.sign(z) * np.maximum(np.abs(z) - thr, 0.0)


def orthogonal_q(n: float, Z: np.ndarray, w: np.ndarray, beta: np.ndarray) -> float:
    return 0.5 * n * np.sum((beta - Z) ** 2) + np.sum(w * np.abs(beta))


def bregman_quad(n: float, v: np.ndarray, u: np.ndarray) -> float:
    return 0.5 * n * np.sum((v - u) ** 2)


def verify_orthogonal_deletion(rng: np.random.Generator, trials: int = 50) -> dict:
    errs = []
    for _ in range(trials):
        p = 12
        n = 40.0
        Z = rng.normal(size=p)
        w = rng.uniform(0.1, 2.0, size=p)
        u = soft_threshold(Z, w / n)
        nz = np.flatnonzero(np.abs(u) > 1e-12)
        if len(nz) < 2:
            continue
        J = rng.choice(nz, size=max(1, len(nz) // 2), replace=False)
        v = u.copy()
        v[J] = 0.0
        lhs = orthogonal_q(n, Z, w, v) - orthogonal_q(n, Z, w, u)
        rhs = 0.5 * n * np.sum(u[J] ** 2)
        errs.append(abs(lhs - rhs))
    return {
        "n_checks": len(errs),
        "max_abs_err": float(np.max(errs)) if errs else None,
        "median_abs_err": float(np.median(errs)) if errs else None,
    }


def verify_bregman_general_design(rng: np.random.Generator, trials: int = 40) -> dict:
    """Gaussian least squares with general Gram: f(β)=||Xβ-y||^2/2."""
    errs = []
    for _ in range(trials):
        n_obs, p = 30, 8
        X = rng.normal(size=(n_obs, p))
        y = rng.normal(size=n_obs)
        w = rng.uniform(0.2, 1.5, size=p)
        # Coordinate descent to approximate KKT minimizer of f+∑w|β|
        beta = np.zeros(p)
        for _it in range(400):
            for j in range(p):
                r = y - X @ beta + X[:, j] * beta[j]
                z = float(X[:, j] @ r)
                a = float(X[:, j] @ X[:, j])
                beta[j] = soft_threshold(np.array([z / a]), np.array([w[j] / a]))[0]
        u = beta
        grad = X.T @ (X @ u - y)
        # Check approximate KKT
        kkt_ok = True
        for j in range(p):
            if abs(u[j]) > 1e-8:
                if abs(grad[j] + w[j] * np.sign(u[j])) > 1e-4:
                    kkt_ok = False
            elif abs(grad[j]) > w[j] + 1e-4:
                kkt_ok = False
        if not kkt_ok:
            continue
        nz = np.flatnonzero(np.abs(u) > 1e-8)
        if len(nz) == 0:
            continue
        J = rng.choice(nz, size=max(1, len(nz) // 2), replace=False)
        v = u.copy()
        v[J] = 0.0

        def f(b: np.ndarray) -> float:
            r = X @ b - y
            return 0.5 * float(r @ r)

        def q(b: np.ndarray) -> float:
            return f(b) + float(np.sum(w * np.abs(b)))

        Df = f(v) - f(u) - float(grad @ (v - u))
        lhs = q(v) - q(u)
        errs.append(abs(lhs - Df))
    return {
        "n_checks": len(errs),
        "max_abs_err": float(np.max(errs)) if errs else None,
        "median_abs_err": float(np.median(errs)) if errs else None,
    }


@dataclass
class RunStats:
    method: str
    support_eq: float
    final_fp: float
    final_fn: float
    mean_obj_improve: float
    mean_dist_oracle: float
    mean_endogenous_b: float
    mean_deleted: float


def adaptive_lasso_step(Z: np.ndarray, n: float, gamma: float = 1.0) -> np.ndarray:
    """One-step adaptive LASSO from ridge/OLS pilots (orthogonal design)."""
    ridge = Z  # orthogonal OLS pilots
    eps = 1e-8
    w = (np.abs(ridge) + eps) ** (-gamma)
    lam = np.sqrt(2.0 * np.log(len(Z)) / n)
    return soft_threshold(Z, (lam * w))


def greedy_delete(
    n: float, Z: np.ndarray, w: np.ndarray, beta: np.ndarray, u: np.ndarray, eta: float
) -> tuple[np.ndarray, float, float, int]:
    """Endogenous magnitude-ordered deletion with budget (1-eta)*G."""
    q_old = orthogonal_q(n, Z, w, beta)
    q_u = orthogonal_q(n, Z, w, u)
    G = max(q_old - q_u, 0.0)
    budget = (1.0 - eta) * G
    order = np.argsort(np.abs(u))
    cost = 0.0
    v = u.copy()
    deleted = 0
    b_hat = 0.0
    for j in order:
        if abs(u[j]) < 1e-12:
            continue
        c = 0.5 * n * u[j] ** 2
        if cost + c <= budget + 1e-15:
            v[j] = 0.0
            cost += c
            deleted += 1
            b_hat = abs(u[j])
        else:
            break
    q_new = orthogonal_q(n, Z, w, v)
    if q_new <= q_old + 1e-12:
        return v, max(q_old - q_new, 0.0), b_hat, deleted
    return u.copy(), 0.0, 0.0, 0


def compare_methods(rng: np.random.Generator, reps: int = 40) -> list[dict]:
    n, p, s = 80, 30, 5
    beta0 = np.zeros(p)
    beta0[:s] = np.array([1.2, -1.0, 0.9, -0.8, 1.1])
    methods = [
        "em_lasso",
        "monotone_threshold_gem",
        "sufficient_improvement_gem",
        "post_convergence_threshold",
        "adaptive_lasso",
        "oracle_unpenalized",
    ]
    rows = []
    for method in methods:
        eq = fp = fn = imp = dist = bsum = dsum = 0.0
        for _ in range(reps):
            X = rng.normal(size=(n, p)) / np.sqrt(n)
            qmat, _ = np.linalg.qr(X)
            X = qmat[:, :p] * np.sqrt(n) if qmat.shape[1] >= p else X
            y = X @ beta0 + rng.normal(size=n)
            Z = X.T @ y / n
            # Homogeneous EM weights (not oracle-informed) so deletion budget is nontrivial
            w = np.full(p, np.sqrt(n * np.log(p)))
            u = soft_threshold(Z, w / n)
            # Start one step before the exact M-step: use unthresholded pilots
            beta_init = Z.copy()
            oracle = soft_threshold(Z, np.zeros(p))
            oracle[s:] = 0.0
            oracle[:s] = Z[:s]  # unpenalized on true support (orthogonal)

            b_hat = 0.0
            deleted = 0
            if method == "em_lasso":
                beta = u.copy()
                imp_step = 0.0
            elif method == "monotone_threshold_gem":
                beta, imp_step, b_hat, deleted = greedy_delete(
                    float(n), Z, w, beta_init, u, eta=0.0
                )
            elif method == "sufficient_improvement_gem":
                beta, imp_step, b_hat, deleted = greedy_delete(
                    float(n), Z, w, beta_init, u, eta=0.5
                )
            elif method == "post_convergence_threshold":
                beta = u.copy()
                b = np.sqrt(2 * np.log(p) / n)
                b_hat = float(b)
                mask = np.abs(beta) <= b
                deleted = int(np.sum(mask & (np.abs(u) > 1e-12)))
                beta[mask] = 0.0
                imp_step = 0.0
            elif method == "adaptive_lasso":
                beta = adaptive_lasso_step(Z, float(n))
                imp_step = 0.0
            else:  # oracle_unpenalized benchmark only
                beta = oracle.copy()
                imp_step = 0.0

            shat = set(np.flatnonzero(np.abs(beta) > 1e-10).tolist())
            strue = set(range(s))
            eq += float(shat == strue)
            fp += len(shat - strue)
            fn += len(strue - shat)
            imp += imp_step
            dist += float(np.linalg.norm(beta - oracle))
            bsum += b_hat
            dsum += deleted
        rows.append(
            asdict(
                RunStats(
                    method=method,
                    support_eq=eq / reps,
                    final_fp=fp / reps,
                    final_fn=fn / reps,
                    mean_obj_improve=imp / reps,
                    mean_dist_oracle=dist / reps,
                    mean_endogenous_b=bsum / reps,
                    mean_deleted=dsum / reps,
                )
            )
        )
    return rows


def main() -> None:
    rng = np.random.default_rng(20261208)
    payload = {
        "orthogonal_deletion_identity": verify_orthogonal_deletion(rng),
        "bregman_general_design": verify_bregman_general_design(rng),
        "method_comparison": compare_methods(rng),
        "notes": {
            "design": "orthogonalized Gaussian, n=80, p=30, s=5, reps=40",
            "weights": "homogeneous w=sqrt(n log p) (not oracle-informed)",
            "GEM_start": "beta_init=Z (pilots); u=exact soft-threshold M-step",
            "oracle_unpenalized": "benchmark only: OLS on true support",
        },
    }
    OUT.write_text(json.dumps(payload, indent=2))
    print(json.dumps(payload, indent=2))


if __name__ == "__main__":
    main()
