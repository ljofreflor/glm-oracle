#!/usr/bin/env python3
"""Numerical exploration of two-point inverse-prior feasibility.

Validates that for 0 < r < d and 0 < B < A, the odds interval
[qLo, qHi] becomes nonempty for large H, matching
GlmOracle.PriorFeasibility.admissible_nonempty.

Discovery only — not a substitute for the Lean proof.
"""
from __future__ import annotations

import math
from dataclasses import dataclass


@dataclass(frozen=True)
class FeasibilityResult:
    r: float
    d: float
    A: float
    B: float
    L: float
    H: float
    q_lo: float
    q_hi: float
    compatible: bool
    w_r: float
    w_d: float


def two_point_weight(L: float, H: float, q: float, t: float) -> float:
    m1 = L * math.exp(-L * t) + q * H * math.exp(-H * t)
    m2 = L**2 * math.exp(-L * t) + q * H**2 * math.exp(-H * t)
    return m2 / m1


def q_lo(L: float, H: float, A: float, r: float) -> float:
    return (L * (A - L) / (H * (H - A))) * math.exp((H - L) * r)


def q_hi(L: float, H: float, B: float, d: float) -> float:
    return (L * (B - L) / (H * (H - B))) * math.exp((H - L) * d)


def large_H(L: float, A: float, B: float, r: float, d: float) -> float:
    kappa = (A - L) / (B - L)
    return max(2 * A, L + math.log(max(2 * kappa, 1.0)) / (d - r) + 1.0)


def check(r: float, d: float, A: float, B: float) -> FeasibilityResult:
    L = B / 2.0
    H = large_H(L, A, B, r, d)
    lo = q_lo(L, H, A, r)
    hi = q_hi(L, H, B, d)
    compatible = lo <= hi
    q = 0.5 * (lo + hi) if compatible else float("nan")
    wr = two_point_weight(L, H, q, r) if compatible else float("nan")
    wd = two_point_weight(L, H, q, d) if compatible else float("nan")
    return FeasibilityResult(r, d, A, B, L, H, lo, hi, compatible, wr, wd)


def main() -> None:
    cases = [
        (0.1, 1.0, 10.0, 1.0),
        (0.05, 0.5, 100.0, 2.0),
        (math.sqrt(math.log(100) / 200), 0.5, math.sqrt(200 * math.log(100)) * 2, 0.1 * math.sqrt(200)),
    ]
    print("r\td\tA\tB\tH\tqLo\tqHi\tok\tw(r)\tw(d)")
    for r, d, A, B in cases:
        res = check(r, d, A, B)
        print(
            f"{res.r:.4g}\t{res.d:.4g}\t{res.A:.4g}\t{res.B:.4g}\t"
            f"{res.H:.4g}\t{res.q_lo:.4g}\t{res.q_hi:.4g}\t"
            f"{res.compatible}\t{res.w_r:.4g}\t{res.w_d:.4g}"
        )
        if res.compatible:
            assert res.w_r + 1e-9 >= res.A
            assert res.w_d <= res.B + 1e-9


if __name__ == "__main__":
    main()
