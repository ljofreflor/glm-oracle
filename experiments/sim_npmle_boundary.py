#!/usr/bin/env python3
"""NPMLE of the Laplace-rate mixing law on the compactified space (0, inf].

Sequence model z_j = beta_j + eps_j / sqrt(n), eps_j ~ N(0, 1), j = 1..p.
Prior: beta | lambda ~ Laplace(lambda), lambda ~ pi on (0, inf], with
Laplace(inf) := delta_0 (the boundary atom = spike).

Kernel (sigma = n^{-1/2}):
  K(z, lam) = (lam/2) e^{lam^2 sigma^2 / 2}
              [e^{-lam z} Phi(z/sigma - lam sigma) + e^{lam z} Phi(-z/sigma - lam sigma)],
  K(z, inf) = phi_sigma(z).

The NPMLE is fitted on a fixed grid (geometric on (0, inf) plus inf) by EM on the
mixing weights. The Lindsay gradient max_k D_k (= 1 at the NPMLE) is reported as
an optimality certificate.

Reported (research/inverse-laplace-singular-proof.md, sections 6 and 8):
  * boundary mass pi({inf}) and near-boundary mass pi(lam >= 10/sigma),
    against the true null fraction 1 - s/p;
  * stability under grid refinement;
  * learned EM weight w(t) = m2/m1 of the finite-rate part at t = tau and
    t = b0 - tau, against the oracle constraints w(tau) >= n tau and
    w(b0 - tau) = o(sqrt n);
  * Hamming selection errors of two rules built from the same fit:
      PIP  : include j iff P(lambda_j < inf | z_j) > 1/2 (uses the exact spike);
      ePIP : include j iff P(lambda_j < 10/sigma | z_j) > 1/2 (rates whose
             Laplace scale is below a tenth of the noise count as null);
      LMAP : Lebesgue-MAP with the slab penalty -log m1 (blind to the spike);
  * log-likelihood gain of the atom at inf over the same grid without it.

Correction (issue #24): EM here stops at max D <= 1 + 1e-5, 0.02-0.13 nats below the
optimum, with residual mass at the grid top. The LMAP and w(0+) outputs describe that
residual mass, not the NPMLE. Use sim_npmle_gridtop.py (converged fits) instead.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np
from scipy.special import log_ndtr

SEED = 20261212
N = 400
CONFIGS = [  # (p, s, c) with b0 = c * tau
    (p, s, c) for p in (500, 2000) for s in (5, 25) for c in (2.0, 3.0, 4.0)
]
REPS = 10
K_MAIN = 40
K_REFINE = (20, 40, 80)
REFINE_CONFIGS = [(2000, 25, 3.0), (2000, 5, 2.0)]
EM_ITERS = 4000
TOL = 1e-5


def log_kernel(z: np.ndarray, lam: np.ndarray, sigma: float) -> np.ndarray:
    """log K(z_j, lam_k) for finite lam (shape p x K)."""
    a = np.abs(z)[:, None]
    lam = lam[None, :]
    t1 = -lam * a + log_ndtr(a / sigma - lam * sigma)
    t2 = lam * a + log_ndtr(-a / sigma - lam * sigma)
    return np.log(lam / 2.0) + 0.5 * (lam * sigma) ** 2 + np.logaddexp(t1, t2)


def log_phi(z: np.ndarray, sigma: float) -> np.ndarray:
    return -0.5 * (z / sigma) ** 2 - math.log(sigma * math.sqrt(2 * math.pi))


def fit_npmle(z: np.ndarray, lam: np.ndarray, sigma: float, with_inf: bool = True):
    """Fixed-grid NPMLE on lam (finite) plus, if with_inf, the atom at inf (last column)."""
    logk = log_kernel(z, lam, sigma)
    if with_inf:
        logk = np.column_stack([logk, log_phi(z, sigma)])
    shift = logk.max(axis=1, keepdims=True)
    kmat = np.exp(logk - shift)  # rescaled rows; ratios K/f are unchanged
    w = np.full(kmat.shape[1], 1.0 / kmat.shape[1])
    for _ in range(EM_ITERS):
        f = kmat @ w
        d = (kmat / f[:, None]).mean(axis=0)  # Lindsay gradient
        w = w * d
        w /= w.sum()
        if d.max() - 1.0 < TOL:
            break
    f = kmat @ w
    d = (kmat / f[:, None]).mean(axis=0)
    loglik = float(np.sum(np.log(f) + shift[:, 0]))
    return w, float(d.max()), float(d[-1]), loglik, kmat, f


def em_weight(t: float, lam: np.ndarray, wfin: np.ndarray) -> float:
    """w(t) = m2(t)/m1(t) for the finite-rate part (blind to the atom at inf)."""
    e = np.exp(-lam * t - np.max(-lam * t))
    m1 = np.sum(wfin * lam * e)
    m2 = np.sum(wfin * lam**2 * e)
    return float(m2 / m1)


def lmap_select(z: np.ndarray, lam: np.ndarray, wfin: np.ndarray, n: int) -> np.ndarray:
    """Lebesgue-MAP with penalty rho = -log m1 (slab only); True = nonzero."""
    zmax = float(np.abs(z).max())
    bgrid = np.linspace(0.0, zmax, 3001)
    expo = -np.outer(bgrid, lam)
    m = expo.max(axis=1, keepdims=True)
    rho = -(np.log((np.exp(expo - m) * (wfin * lam)[None, :]).sum(axis=1)) + m[:, 0])
    rho -= rho[0]
    out = np.empty(z.size, dtype=bool)
    for j, a in enumerate(np.abs(z)):
        obj = 0.5 * n * (a - bgrid) ** 2 + rho
        obj[bgrid > a + 1e-12] = np.inf
        out[j] = int(np.argmin(obj)) > 0
    return out


def one_run(rng, p, s, c, k_grid, n=N):
    sigma = 1.0 / math.sqrt(n)
    tau = math.sqrt(2 * math.log(p) / n)
    b0 = c * tau
    beta = np.zeros(p)
    supp = rng.choice(p, s, replace=False)
    beta[supp] = b0 * rng.choice([-1.0, 1.0], s)
    z = beta + sigma * rng.standard_normal(p)
    lam = np.geomspace(0.1, 100.0 / sigma, k_grid)
    w, dmax, dinf, loglik, kmat, f = fit_npmle(z, lam, sigma)
    wfin, spike = w[:-1], float(w[-1])
    near = float(wfin[lam >= 10.0 / sigma].sum())
    pip = 1.0 - spike * kmat[:, -1] / f
    big = np.append(lam >= 10.0 / sigma, True)
    epip = 1.0 - (kmat[:, big] @ w[big]) / f
    loglik_noinf = fit_npmle(z, lam, sigma, with_inf=False)[3]
    truth = beta != 0
    sel_pip = pip > 0.5
    sel_epip = epip > 0.5
    sel_lmap = lmap_select(z, lam, wfin, n) if wfin.sum() > 0 else np.zeros(p, bool)
    ham = lambda sel: int(np.sum(sel != truth))
    w_tau = em_weight(tau, lam, wfin) if wfin.sum() > 0 else float("nan")
    w_sig = em_weight(max(b0 - tau, 1e-12), lam, wfin) if wfin.sum() > 0 else float("nan")
    return {
        "spike_mass": spike,
        "near_spike_mass": near,
        "true_null_frac": 1 - s / p,
        "lindsay_max": dmax,
        "lindsay_inf": dinf,
        "loglik": loglik,
        "loglik_gain_inf": loglik - loglik_noinf,
        "ham_pip": ham(sel_pip),
        "ham_epip": ham(sel_epip),
        "ham_lmap": ham(sel_lmap),
        "w0_over_ntau": (em_weight(0.0, lam, wfin) / (n * tau)) if wfin.sum() > 0 else float("nan"),
        "w_tau_over_ntau": w_tau / (n * tau),
        "w_signal_over_sqrtn": w_sig / math.sqrt(n),
    }


def summarize(rows):
    keys = rows[0].keys()
    return {k: float(np.nanmean([r[k] for r in rows])) for k in keys}


def main() -> None:
    rng = np.random.default_rng(SEED)
    out = {"n": N, "reps": REPS, "k_main": K_MAIN, "seed": SEED, "main": [], "refine": []}
    for p, s, c in CONFIGS:
        rows = [one_run(rng, p, s, c, K_MAIN) for _ in range(REPS)]
        rec = {"p": p, "s": s, "c": c, **summarize(rows)}
        out["main"].append(rec)
        print(json.dumps(rec))
    for p, s, c in REFINE_CONFIGS:
        for k in K_REFINE:
            rows = [one_run(rng, p, s, c, k) for _ in range(REPS)]
            rec = {"p": p, "s": s, "c": c, "K": k, **summarize(rows)}
            out["refine"].append(rec)
            print(json.dumps(rec))
    path = Path(__file__).with_name("results_npmle_boundary.json")
    path.write_text(json.dumps(out, indent=2))


if __name__ == "__main__":
    main()
