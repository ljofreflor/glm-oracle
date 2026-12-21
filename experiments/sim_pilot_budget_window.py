#!/usr/bin/env python3
"""Pilot-start GEM budget against the endogenous deletion window (Theorem IX).

Orthogonal model Z_j = beta0_j + eps_j / sqrt(n), frozen weights w, pilot beta = Z,
exact M-step u = soft(Z, w/n), budget G0 = q(Z) - q(u). With S the true support and
C_I = sum_{j notin S} (n/2) u_j^2, greedy max-cardinality deletion in ascending |u|
recovers S exactly iff

    C_I <= G0 < C_I + (n/2) min_{j in S} u_j^2        (window)

whenever |u| separates S. Checks:
1. Deterministic lower bound G0 >= sum_{|Z_j| <= w_j/n} (n/2) Z_j^2.
2. Frequency of below / inside / above the window as p grows (n, beta_min fixed).
3. Prediction: over-deletion once (p - s)/2 exceeds (n/2) min_S u^2.

LeanWiki: OracleLasso.PilotBudgetWindow, OracleLasso.EndogenousBudgetWindow.
"""

from __future__ import annotations

import json
from pathlib import Path

import numpy as np

OUT = Path(__file__).resolve().parent / "results_pilot_budget_window.json"


def soft_threshold(z: np.ndarray, thr: np.ndarray) -> np.ndarray:
    return np.sign(z) * np.maximum(np.abs(z) - thr, 0.0)


def orthogonal_q(n: float, Z: np.ndarray, w: np.ndarray, beta: np.ndarray) -> float:
    return 0.5 * n * np.sum((beta - Z) ** 2) + np.sum(w * np.abs(beta))


def greedy_count(n: float, G: float, u: np.ndarray) -> tuple[int, np.ndarray]:
    """Largest k with the k smallest |u| deletion costs summing to at most G."""
    order = np.argsort(np.abs(u), kind="stable")
    csum = np.cumsum(0.5 * n * u[order] ** 2)
    k = int(np.searchsorted(csum, G, side="right"))
    return k, order


def weights(kind: str, Z: np.ndarray, n: float, p: int) -> np.ndarray:
    t = np.sqrt(2.0 * np.log(p) / n)
    if kind == "universal":
        return np.full(p, n * t)
    # Adaptive-LASSO-type EM weights from the pilot: w_j = n t^2 / |Z_j|.
    return n * t**2 / np.maximum(np.abs(Z), 1e-12)


def run(rng: np.random.Generator, n: int, s: int, beta_min: float, p_grid: list[int],
        kind: str, reps: int) -> list[dict]:
    rows = []
    for p in p_grid:
        beta0 = np.zeros(p)
        beta0[:s] = beta_min * np.where(np.arange(s) % 2 == 0, 1.0, -1.0)
        counts = {"no_separation": 0, "below": 0, "inside": 0, "above": 0}
        exact = overdel = 0
        lb_viol = 0
        G_list, upper_list, pred_list = [], [], []
        for _ in range(reps):
            Z = beta0 + rng.normal(size=p) / np.sqrt(n)
            w = weights(kind, Z, float(n), p)
            u = soft_threshold(Z, w / n)
            G = orthogonal_q(n, Z, w, Z) - orthogonal_q(n, Z, w, u)
            zeroed = np.abs(Z) <= w / n
            lb = float(np.sum(np.where(zeroed, 0.5 * n * Z**2, w**2 / (2 * n))))
            lb_viol += int(G < lb - 1e-9 * max(1.0, abs(G)))
            inact = np.arange(s, p)
            C_I = float(np.sum(0.5 * n * u[inact] ** 2))
            m_act = float(np.min(np.abs(u[:s])))
            upper = C_I + 0.5 * n * m_act**2
            G_list.append(G)
            upper_list.append(upper)
            # Hypotheses of LeanWiki `pilot_overdeletion`.
            certified = (np.all(zeroed[inact]) and not np.any(zeroed[:s])
                         and 0.5 * n * m_act**2 <= float(np.sum(0.5 * n * Z[inact] ** 2))
                         + float(np.sum(w[:s] ** 2 / (2 * n))))
            pred_list.append(certified)
            k, order = greedy_count(float(n), G, u)
            deleted = set(order[:k].tolist())
            exact += int(deleted == set(inact.tolist()))
            overdel += int(any(j < s for j in deleted))
            if np.max(np.abs(u[inact])) >= m_act:
                counts["no_separation"] += 1
            elif G < C_I:
                counts["below"] += 1
            elif G < upper:
                counts["inside"] += 1
            else:
                counts["above"] += 1
        rows.append({
            "p": p,
            "weights": kind,
            "freq": {k: v / reps for k, v in counts.items()},
            "exact_support_after_greedy": exact / reps,
            "overdeletion_of_true_signal": overdel / reps,
            "certified_by_pilot_overdeletion": float(np.mean(pred_list)),
            "median_G0": float(np.median(G_list)),
            "median_window_upper": float(np.median(upper_list)),
            "lower_bound_violations": lb_viol,
        })
    return rows


def main() -> None:
    rng = np.random.default_rng(20261221)
    s, reps = 5, 200
    p_grid = [10, 20, 50, 100, 200, 400, 800, 1600]
    payload = {"common": {"s": s, "reps": reps,
                          "noise": "Z_j = beta0_j + N(0,1)/sqrt(n)",
                          "start": "pilot beta = Z, u = soft(Z, w/n)",
                          "threshold_t": "sqrt(2 log p / n)",
                          "weights": {"universal": "w_j = n t",
                                      "adaptive": "w_j = n t^2 / |Z_j|"}}}
    for n, beta_min in [(200, 0.6), (2000, 0.5)]:
        key = f"n{n}_bmin{beta_min}"
        payload[key] = {
            "universal": run(rng, n, s, beta_min, p_grid, "universal", reps),
            "adaptive": run(rng, n, s, beta_min, p_grid, "adaptive", reps),
        }
    OUT.write_text(json.dumps(payload, indent=2))
    print(json.dumps(payload, indent=2))


if __name__ == "__main__":
    main()
