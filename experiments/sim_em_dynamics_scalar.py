"""Universal scalar dynamics of Park--Casella EM with an individual rate (issue #26).

Orthogonal design, known dispersion. In the dimensionless variables
z = sqrt(n)|Z_j|/sigma, b = sqrt(n)|beta_j|/sigma, h = lambda_j/sqrt(n) the exact EM
map is

    F_z(b, h) = ( z b / (b + h),  h sqrt(2 / (1 + h b)) ).

It is iterated in log coordinates (log b, log h), which are exact algebraic
rewrites; no value is clamped, so no exact zero is produced by underflow.

Checks (each reported, none assumed):
  1. fixed points b_pm and Jacobian eigenvalues versus the closed forms;
  2. global theorem from b0 = z, h0 <= 1/z: monotone orbits, collapse iff z < 2;
  3. collapse time T(z) versus the saddle-node prediction 6 pi / sqrt(2 - z);
  4. slow convergence rate on the upper branch versus the closed-form eigenvalue;
  5. basins of attraction on a grid, against the order-cone predictions;
  6. order preservation of F_z (competitive order) and monotonicity in z;
  7. the observed-data objective l(b,h) = -(z-b)^2/2 + log h - h b along orbits;
  8. the lambda-representation (LLA) map b -> (z - 1/b)_+, same fixed points.
"""
import json
import math
import sys

import numpy as np

SEED = 20261214


def step(lb, lh, lz):
    """One exact EM step in log coordinates (vectorized)."""
    lb_new = lz + lb - np.logaddexp(lb, lh)
    lh_new = lh + 0.5 * (math.log(2.0) - np.logaddexp(0.0, lh + lb))
    return lb_new, lh_new


def orbit(z, b0, h0, k):
    lb, lh, lz = math.log(b0), math.log(h0), math.log(z)
    out = np.empty((k + 1, 2))
    out[0] = lb, lh
    for i in range(k):
        lb, lh = step(lb, lh, lz)
        out[i + 1] = lb, lh
    return out


def branches(z):
    r = math.sqrt(z * z - 4.0)
    return (z + r) / 2, (z - r) / 2


def eig_closed(b):
    """Eigenvalues of DF at the fixed point (b, 1/b): u = 1/(1+b^2)."""
    u = 1.0 / (1.0 + b * b)
    t, d = u + 0.75, u / 2
    disc = math.sqrt(t * t - 4 * d)
    return (t - disc) / 2, (t + disc) / 2


def eig_numeric(z, b):
    h = 1.0 / b
    jac = np.array([[h / z, -b / z], [-h * h / 4, 0.75]])
    return np.sort(np.linalg.eigvals(jac).real)


def objective(z, lb, lh):
    b, h = np.exp(lb), np.exp(lh)
    return -0.5 * (z - b) ** 2 + lh - h * b


def check_fixed_points():
    rows = []
    for z in (2.0001, 2.01, 2.1, 2.5, 3.0, 5.0, 10.0):
        bp, bm = branches(z)
        rows.append({"z": z, "b_plus": bp, "b_minus": bm,
                     "eig_plus_closed": eig_closed(bp), "eig_plus_numeric": list(eig_numeric(z, bp)),
                     "eig_minus_closed": eig_closed(bm), "eig_minus_numeric": list(eig_numeric(z, bm)),
                     "b_plus_minus_expansion": bp - (z - 1 / z)})
    return rows


def global_theorem(k=200000):
    """b0 = z, h0 in {1/z, 0.1/z}: monotone orbits, limits by z."""
    rows = []
    zs = [0.5, 1.0, 1.5, 1.9, 1.99, 1.999, 2.0, 2.001, 2.01, 2.1, 3.0, 6.0]
    for z in zs:
        for frac in (1.0, 0.1):
            o = orbit(z, z, frac / z, k)
            lb, lh = o[:, 0], o[:, 1]
            # stop at the first non-finite or after collapse is evident
            fin = np.isfinite(lb) & np.isfinite(lh)
            lbf, lhf = lb[fin], lh[fin]
            mono = bool(np.all(np.diff(lbf) <= 1e-15) and np.all(np.diff(lhf) >= -1e-15))
            row = {"z": z, "h0_times_z": frac, "monotone": mono,
                   "b_last": float(math.exp(lbf[-1])) if lbf[-1] > -700 else 0.0,
                   "log_b_last": float(lbf[-1]), "log_h_last": float(lhf[-1]),
                   "iters_finite": int(fin.sum()) - 1}
            if z > 2:
                row["b_plus"] = branches(z)[0]
            rows.append(row)
    return rows


def collapse_time(z, frac=1.0, kmax=10_000_000):
    """First k with h_k b_k < 0.1 (product is 1 at any interior fixed point)."""
    lb, lh, lz = math.log(z), math.log(frac / z), math.log(z)
    thr = math.log(0.1)
    for k in range(1, kmax + 1):
        lb, lh = step(lb, lh, lz)
        if lb + lh < thr:
            return k
    return None


def collapse_times():
    rows = []
    for eps in (0.5, 0.2, 0.1, 0.05, 0.02, 0.01, 1e-3, 1e-4, 1e-5, 1e-6):
        z = 2.0 - eps
        t = collapse_time(z)
        pred = 6 * math.pi / math.sqrt(eps)
        rows.append({"eps": eps, "z": z, "T": t, "pred_6pi_over_sqrt_eps": pred,
                     "ratio": t / pred})
    return rows


def upper_rate():
    rows = []
    for z in (2.001, 2.01, 2.1, 2.5, 3.0, 5.0, 10.0):
        bp, _ = branches(z)
        o = orbit(z, z, 1.0 / z, 4000)
        err = np.abs(np.exp(o[:, 0]) - bp) + np.abs(np.exp(o[:, 1]) - 1 / bp)
        # empirical asymptotic ratio on a window where err is in (1e-12, 1e-4)
        win = np.where((err > 1e-12) & (err < 1e-4))[0]
        emp = float(np.exp(np.mean(np.diff(np.log(err[win]))))) if win.size > 5 else None
        rows.append({"z": z, "rate_closed": eig_closed(bp)[1], "rate_empirical": emp,
                     "iters_to_1e-8": int(np.argmax(err < 1e-8)) if np.any(err < 1e-8) else None})
    return rows


def classify(z, lb0, lh0, k=20000):
    lb, lh, lz = lb0.copy(), lh0.copy(), math.log(z)
    for _ in range(k):
        lb, lh = step(lb, lh, lz)
    bp, _ = branches(z) if z >= 2 else (None, None)
    to_plus = (np.abs(np.exp(lb) - bp) < 1e-3) if bp else np.zeros_like(lb, bool)
    collapsed = lh > math.log(1e6)
    return to_plus, collapsed


def basins():
    """Grid over (b0, h0); check the order-cone predictions."""
    rows = []
    for z in (1.5, 1.99, 2.05, 2.5, 4.0):
        bg = np.geomspace(1e-3, 4 * max(z, 2), 241)
        hg = np.geomspace(1e-3, 1e3, 241)
        B, Hh = np.meshgrid(bg, hg, indexing="ij")
        to_plus, coll = classify(z, np.log(B), np.log(Hh))
        row = {"z": z, "grid": int(B.size), "frac_to_plus": float(to_plus.mean()),
               "frac_collapse": float(coll.mean()),
               "frac_unclassified": float((~to_plus & ~coll).mean())}
        if z > 2:
            bp, bm = branches(z)
            hp, hm = 1 / bp, 1 / bm
            cone_plus = (B >= bp) & (Hh <= hp)
            cone_mid = (B > bm) & (Hh < hm)
            cone_low = (B < bm) & (Hh > hm)
            row.update({
                "violations_cone_above_x_plus": int(np.sum(cone_plus & ~to_plus)),
                "violations_strict_cone_above_x_minus": int(np.sum(cone_mid & ~to_plus)),
                "violations_strict_cone_below_x_minus": int(np.sum(cone_low & ~coll)),
            })
            # stable manifold of x_minus: along each b-row, the largest h converging to x_plus
            edge = []
            for i in range(bg.size):
                good = np.where(to_plus[i])[0]
                edge.append(float(hg[good.max()]) if good.size else None)
            ed = [e for e in edge if e is not None]
            row["separatrix_h_nondecreasing_in_b"] = bool(np.all(np.diff(ed) >= 0))
            # threshold on h0 at b0 = z
            iz = int(np.argmin(np.abs(bg - z)))
            row["h0_threshold_at_b0_eq_z"] = edge[iz]
            row["one_over_z"] = 1 / z
        else:
            row["violations_collapse_everywhere"] = int(np.sum(~coll))
        rows.append(row)
    return rows


def order_checks(rng, trials=20000, k=60):
    """F_z preserves (b,h) <= (b',h') iff b<=b', h>=h'; orbits ordered in z."""
    bad_order = bad_z = 0
    for _ in range(trials):
        z = float(rng.uniform(0.2, 6))
        lb = float(rng.uniform(-4, 3))
        lh = float(rng.uniform(-4, 3))
        dlb, dlh = rng.uniform(0, 1.0, 2)
        a = (np.array(lb), np.array(lh))
        c = (np.array(lb + dlb), np.array(lh - dlh))
        lz = math.log(z)
        for _ in range(k):
            a = step(*a, lz)
            c = step(*c, lz)
            if not (a[0] <= c[0] + 1e-12 and a[1] >= c[1] - 1e-12):
                bad_order += 1
                break
        # monotonicity in z with common (b0, h0)
        z2 = z * float(rng.uniform(1.0, 1.5))
        a = (np.array(lb), np.array(lh))
        c = (np.array(lb), np.array(lh))
        for _ in range(k):
            a = step(*a, lz)
            c = step(*c, math.log(z2))
            if not (a[0] <= c[0] + 1e-12 and a[1] >= c[1] - 1e-12):
                bad_z += 1
                break
    return {"trials": trials, "steps": k, "order_violations": bad_order, "z_monotonicity_violations": bad_z}


def objective_checks():
    rows = []
    for z in (1.5, 1.99, 2.5):
        o = orbit(z, z, 1 / z, 3000)
        fin = np.isfinite(o[:, 0]) & (o[:, 0] > -600)
        ell = objective(z, o[fin, 0], o[fin, 1])
        d = np.diff(ell)
        rows.append({"z": z, "min_increment": float(d.min()), "max_increment": float(d.max()),
                     "last_increment": float(d[-1]), "half_log2": 0.5 * math.log(2),
                     "ell_last": float(ell[-1])})
    return rows


def lla_map():
    rows = []
    for z in (1.5, 1.99, 2.0, 2.01, 3.0):
        b, k = z, 0
        while k < 10_000_000:
            nb = max(z - 1 / b, 0.0)
            k += 1
            if nb == 0.0 or abs(nb - b) < 1e-14:
                b = nb
                break
            b = nb
        rows.append({"z": z, "iters": k, "b_final": b,
                     "b_plus": branches(z)[0] if z >= 2 else None})
    return rows


def main():
    rng = np.random.default_rng(SEED)
    out = {
        "seed": SEED,
        "fixed_points": check_fixed_points(),
        "global_theorem": global_theorem(),
        "collapse_times": collapse_times(),
        "upper_rate": upper_rate(),
        "basins": basins(),
        "order_checks": order_checks(rng),
        "objective": objective_checks(),
        "lla_map": lla_map(),
    }
    json.dump(out, sys.stdout, indent=1)


if __name__ == "__main__":
    main()
