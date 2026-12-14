"""Selection invariance over bounded scale classes (issue #35, C16c).

Gaussian sequence model z = beta* + omega, omega_j iid N(0, 1/n). Coordinate problem
    b -> n/2 (b - z)^2 + rho(|b|/d).
Coordinate j is excluded iff |z_j| <= T(rho_d), T(rho_d) = inf_{t>0} t/2 + rho(t/d)/(n t)
(exclusion criterion DI8). For nondecreasing rho, exclusion is antitone in d (BS3), so the
selected set equals S for every d in [d_lo, d_hi]^p iff
    all nulls are excluded at d_hi  and  all signals are selected at d_lo.
This is an exact test of the event of BS6/BS7 (not only of its sufficient window).

Penalties (all design-free):
  * logpen_class: A log(1 + s/eta), eta = (tau/(2 d_hi)) / (exp(n tau^2/(2A)) - 1)  (BS9);
  * logpen_unit:  same with d_hi = 1 (tuned ignoring the class);
  * l0:           c 1{s != 0}, c = n ((1 + eps/2) tau)^2 / 2 (exactly invariant benchmark);
  * lasso:        n tau s (soft threshold tau/d).
Finite simulations illustrate BS7/BS9; they do not establish consistency.
"""
import json
import math
import sys

import numpy as np
from scipy.optimize import minimize_scalar

SEED = 20261216
R = 300
N = 200
DELTA = 0.1
EPS = 0.5
A = 2.0
S_SIZE = 5
P_LIST = [100, 1000, 10000, 30000]
R_LIST = [1.0, 10.0, 100.0, 1e4]


def tau_univ(n, p, delta):
    return math.sqrt(2 * (1 + delta) * math.log(max(p, 2)) / n)


def threshold(rho, n, d):
    """T = inf_{t>0} t/2 + rho(t/d)/(n t), by log-grid search and bounded refinement."""
    f = lambda lt: math.exp(lt) / 2 + rho(math.exp(lt) / d) / (n * math.exp(lt))
    grid = np.linspace(-25, 5, 6001)
    vals = np.array([f(x) for x in grid])
    i = int(np.argmin(vals))
    lo, hi = grid[max(i - 1, 0)], grid[min(i + 1, len(grid) - 1)]
    res = minimize_scalar(f, bounds=(lo, hi), method="bounded", options={"xatol": 1e-12})
    return min(vals[i], res.fun)


def penalties(n, tau, d_hi):
    L = n * tau ** 2 / 2
    E1 = math.expm1(L / A)
    eta_c = (tau / (2 * d_hi)) / E1
    eta_u = (tau / 2) / E1
    c = n * ((1 + EPS / 2) * tau) ** 2 / 2
    return {
        "logpen_class": lambda s: A * math.log1p(s / eta_c),
        "logpen_unit": lambda s: A * math.log1p(s / eta_u),
        "l0": lambda s: 0.0 if s == 0 else c,
        "lasso": lambda s: n * tau * s,
    }


def main():
    rng = np.random.default_rng(SEED)
    out = {"seed": SEED, "R": R, "n": N, "delta": DELTA, "eps": EPS, "A": A, "s": S_SIZE,
           "cells": []}
    for p in P_LIST:
        tau = tau_univ(N, p, DELTA)
        m = (1 + EPS) * tau
        beta = np.zeros(p)
        beta[:S_SIZE] = (2 + EPS) * tau * 1.05
        omega = rng.standard_normal((R, p)) / math.sqrt(N)
        z = np.abs(beta + omega)
        max_noise_ok = float(np.mean(np.max(np.abs(omega), axis=1) <= tau))
        for r in R_LIST:
            d_lo, d_hi = 1.0, r
            gap_lhs = A * math.log(2 * (1 + EPS) * r + 1)
            gap_rhs = (2 * EPS + EPS ** 2) * N * tau ** 2 / 2
            cell = {"p": p, "r": r, "tau": tau, "window_condition": gap_lhs < gap_rhs,
                    "gap_lhs": gap_lhs, "gap_rhs": gap_rhs, "noise_event": max_noise_ok,
                    "methods": {}}
            for name, rho in penalties(N, tau, d_hi).items():
                T_hi = threshold(rho, N, d_hi)
                T_lo = threshold(rho, N, d_lo)
                nulls_ok = np.all(z[:, S_SIZE:] <= T_hi, axis=1)
                sig_ok = np.all(z[:, :S_SIZE] > T_lo, axis=1)
                cell["methods"][name] = {
                    "T_dlo": T_lo, "T_dhi": T_hi,
                    "class_selected": float(np.mean(nulls_ok & sig_ok)),
                    "mean_FP_at_dhi": float(np.mean(np.sum(z[:, S_SIZE:] > T_hi, axis=1))),
                    "mean_FN_at_dlo": float(np.mean(np.sum(z[:, :S_SIZE] <= T_lo, axis=1))),
                }
            out["cells"].append(cell)
            print(p, r, cell["window_condition"],
                  {k: round(v["class_selected"], 3) for k, v in cell["methods"].items()},
                  file=sys.stderr)
    with open("results_bounded_scale_selection.json", "w") as f:
        json.dump(out, f, indent=1)


if __name__ == "__main__":
    main()
