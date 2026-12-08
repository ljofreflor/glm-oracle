#!/usr/bin/env python3
"""Orthogonal Gaussian two-Laplace mixture: one-step vs EM exploration.

Simulates from LS sufficient statistics (no design matrix):
  beta_tilde_j ~ N(beta0_j, 1/n).

Records support recovery and w(T)/(n T) for p = floor(n^alpha).
"""
from __future__ import annotations

import json
import math
from dataclasses import asdict, dataclass
from pathlib import Path

import numpy as np

ALPHAS = [0.25, 0.45, 0.50, 0.55, 0.75, 0.90]
N_GRID = [200, 400, 800]
S = 3
BETA_ACTIVE = 1.0
SEED = 20261208
N_REPS = 40
OMEGA = 0.5
LAM_L = 1.0


@dataclass
class Row:
    alpha: float
    n: int
    p: int
    rep: int
    T: float
    nT: float
    nT2_over_2logp: float
    H: float
    w_T: float
    w_over_nT: float
    one_step_exact: int
    em_exact: int
    fp_one: int
    fn_one: int


def responsibility(omega: float, lam_l: float, lam_h: float, t: float) -> float:
    num = omega * lam_h * math.exp(-lam_h * t)
    den = (1 - omega) * lam_l * math.exp(-lam_l * t) + num
    return num / den


def mixture_weight(omega: float, lam_l: float, lam_h: float, t: float) -> float:
    r = responsibility(omega, lam_l, lam_h, t)
    return lam_l + (lam_h - lam_l) * r


def soft_threshold(y: float, lam: float) -> float:
    if y > lam:
        return y - lam
    if y < -lam:
        return y + lam
    return 0.0


def ecm_H(rs: np.ndarray, abs_b: np.ndarray, a: float = 2.0, b: float = 1.0) -> float:
    # Gamma(a,b) shape-rate ECM for high component (interior form)
    num = a - 1.0 + rs.sum()
    den = b + (rs * abs_b).sum()
    return max(lam_l_safe(num / den), LAM_L + 1e-6)


def lam_l_safe(x: float) -> float:
    return max(x, 1e-8)


def run_rep(rng: np.random.Generator, n: int, p: int, alpha: float, rep: int) -> Row:
    beta0 = np.zeros(p)
    beta0[:S] = BETA_ACTIVE
    beta_tilde = rng.normal(beta0, 1.0 / math.sqrt(n))
    inactive = np.arange(S, p)
    T = float(np.max(np.abs(beta_tilde[inactive])))
    nT = n * T
    logp = math.log(max(p, 2))
    ev = (n * T * T) / (2.0 * logp)

    # Proxy learned high rate: Θ(p) scale with bounded L and odds ~ p
    H = float(p)
    omega = min(0.9, OMEGA)
    # odds ω/(1-ω) ~ O(p): set ω = p/(p+1) style clipped
    omega = p / (p + 1.0)
    wT = mixture_weight(omega, LAM_L, H, T)
    w_over = wT / nT if nT > 0 else float("inf")

    # One-step
    w_js = np.array([mixture_weight(omega, LAM_L, H, abs(bj)) for bj in beta_tilde])
    beta_one = np.array([soft_threshold(bj, w / n) for bj, w in zip(beta_tilde, w_js)])
    supp_one = set(np.where(np.abs(beta_one) > 1e-12)[0].tolist())
    true = set(range(S))
    fp_one = len(supp_one - true)
    fn_one = len(true - supp_one)
    exact_one = int(supp_one == true)

    # Simple EM-like iterations on orthogonal model (fixed omega schedule)
    beta = beta_tilde.copy()
    H_cur = H
    for _ in range(20):
        abs_b = np.abs(beta)
        rs = np.array([responsibility(omega, LAM_L, H_cur, t) for t in abs_b])
        H_cur = ecm_H(rs, abs_b)
        w_js = np.array([mixture_weight(omega, LAM_L, H_cur, t) for t in abs_b])
        beta = np.array([soft_threshold(bj, w / n) for bj, w in zip(beta_tilde, w_js)])
    supp_em = set(np.where(np.abs(beta) > 1e-12)[0].tolist())
    exact_em = int(supp_em == true)

    return Row(
        alpha=alpha,
        n=n,
        p=p,
        rep=rep,
        T=T,
        nT=nT,
        nT2_over_2logp=ev,
        H=H_cur,
        w_T=wT,
        w_over_nT=w_over,
        one_step_exact=exact_one,
        em_exact=exact_em,
        fp_one=fp_one,
        fn_one=fn_one,
    )


def main() -> None:
    rng = np.random.default_rng(SEED)
    rows: list[Row] = []
    for alpha in ALPHAS:
        for n in N_GRID:
            p = max(S + 1, int(math.floor(n**alpha)))
            p = min(p, n)  # orthogonal LS requires p ≤ n in this experiment
            for rep in range(N_REPS):
                rows.append(run_rep(rng, n, p, alpha, rep))

    out_dir = Path(__file__).resolve().parent / "results"
    out_dir.mkdir(parents=True, exist_ok=True)
    out_path = out_dir / "orthogonal_mixture_summary.json"

    # Aggregate by (alpha, n)
    summary = []
    for alpha in ALPHAS:
        for n in N_GRID:
            block = [r for r in rows if r.alpha == alpha and r.n == n]
            if not block:
                continue
            summary.append(
                {
                    "alpha": alpha,
                    "n": n,
                    "p": block[0].p,
                    "exact_one_step_rate": float(np.mean([r.one_step_exact for r in block])),
                    "exact_em_rate": float(np.mean([r.em_exact for r in block])),
                    "mean_w_over_nT": float(np.mean([r.w_over_nT for r in block])),
                    "mean_nT2_over_2logp": float(np.mean([r.nT2_over_2logp for r in block])),
                    "mean_fp_one": float(np.mean([r.fp_one for r in block])),
                    "mean_fn_one": float(np.mean([r.fn_one for r in block])),
                }
            )

    payload = {
        "seed": SEED,
        "reps": N_REPS,
        "config": {"S": S, "beta_active": BETA_ACTIVE, "lam_L": LAM_L},
        "summary": summary,
        "rows": [asdict(r) for r in rows],
    }
    out_path.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    print(f"wrote {out_path}")
    for s in summary:
        print(
            f"α={s['alpha']:.2f} n={s['n']} p={s['p']}: "
            f"exact1={s['exact_one_step_rate']:.2f} "
            f"exactEM={s['exact_em_rate']:.2f} "
            f"w/(nT)={s['mean_w_over_nT']:.3g} "
            f"EV={s['mean_nT2_over_2logp']:.3f}"
        )


if __name__ == "__main__":
    main()
