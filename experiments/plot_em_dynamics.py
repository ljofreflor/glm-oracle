"""Figures for issue #26 (endogenous EM-LASSO dynamics).

Reads results_em_dynamics_scalar.json and results_em_dynamics_vector.json and
recomputes the phase portraits from the exact map. Writes PNG files to
experiments/figures/.
"""
import json
import math
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402

from sim_em_dynamics_scalar import branches, orbit, step  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "figures")


def phase_portraits():
    fig, axes = plt.subplots(1, 3, figsize=(13, 4.2))
    for ax, z in zip(axes, (1.9, 2.0, 2.5)):
        bg = np.geomspace(1e-2, 10, 161)
        hg = np.geomspace(1e-2, 100, 161)
        B, H = np.meshgrid(bg, hg)
        lb, lh, lz = np.log(B), np.log(H), math.log(z)
        for _ in range(4000):
            lb, lh = step(lb, lh, lz)
        coll = lh > math.log(1e5)
        ax.contourf(B, H, coll.astype(float), levels=[-0.5, 0.5, 1.5],
                    colors=["#d8e8f4", "#f6dcd0"], alpha=0.9)
        for b0, h0 in [(z, 1 / z), (z, 0.05), (0.3, 0.3), (3, 3), (5, 20), (0.05, 2), (8, 0.02)]:
            o = np.exp(orbit(z, b0, h0, 300))
            o = o[(o[:, 0] > 1e-2) & (o[:, 1] < 100)]
            ax.plot(o[:, 0], o[:, 1], "-", lw=0.9, color="0.25")
            ax.plot(o[:1, 0], o[:1, 1], "o", ms=3, color="0.25")
        if z >= 2:
            bp, bm = branches(z)
            ax.plot([bp], [1 / bp], "*", ms=12, color="#1b6a3a", label=r"upper branch (node)")
            if bm != bp:
                ax.plot([bm], [1 / bm], "X", ms=9, color="#a3201f", label=r"lower branch (saddle)")
        bb = np.geomspace(1e-2, 10, 200)
        ax.plot(bb, 1 / bb, "--", lw=0.8, color="#555555", label=r"$hb=1$")
        ax.plot(bb, np.clip(z - bb, 1e-3, None), ":", lw=0.8, color="#555555", label=r"$b+h=z$")
        ax.set_xscale("log")
        ax.set_yscale("log")
        ax.set_xlim(1e-2, 10)
        ax.set_ylim(1e-2, 100)
        ax.set_xlabel(r"$b=\sqrt{n}|\beta|/\sigma$")
        ax.set_title(f"z = {z}  (blue: converges, red: collapses)", fontsize=10)
    axes[0].set_ylabel(r"$h=\lambda/\sqrt{n}$")
    axes[2].legend(fontsize=8, loc="upper right")
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, "em_phase_portraits.png"), dpi=130)
    plt.close(fig)


def collapse_times(scalar):
    rows = scalar["collapse_times"]
    eps = np.array([r["eps"] for r in rows])
    t = np.array([r["T"] for r in rows])
    fig, ax = plt.subplots(figsize=(5, 4))
    ax.loglog(eps, t, "o", label="measured collapse time")
    ee = np.geomspace(eps.min(), eps.max(), 100)
    ax.loglog(ee, 6 * math.pi / np.sqrt(ee), "-", label=r"$6\pi/\sqrt{2-z}$")
    ax.set_xlabel(r"$\varepsilon = 2 - z$")
    ax.set_ylabel("iterations until $hb<0.1$")
    ax.legend()
    ax.set_title("Fold delay (start $b_0=z$, $h_0=1/z$)", fontsize=10)
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, "em_fold_delay.png"), dpi=130)
    plt.close(fig)


def hamming_paths(vec):
    cfgs = {c["name"]: c for c in vec["configs"]}
    names = [n for n in ("R2_p200_mixed", "R4_p1000_mixed", "S1_p2000_strong") if n in cfgs]
    variants = [("PCi_sk_ind", "PC individual, $\\sigma$ known"),
                ("PCi_se_ind", "PC individual, $\\sigma$ estimated"),
                ("PCs_sk_fp", "PC shared, $\\sigma$ known")]
    fig, axes = plt.subplots(len(names), 3, figsize=(13, 3.4 * len(names)), squeeze=False)
    for i, name in enumerate(names):
        c = cfgs[name]
        for j, (v, lab) in enumerate(variants):
            ax = axes[i][j]
            if v not in c["paths"]:
                ax.axis("off")
                continue
            path = c["paths"][v][0]
            k = np.array([r["k"] for r in path]) + 1
            fp = np.array([r["fp_0.001"] for r in path])
            fn = np.array([r["fn_0.001"] for r in path])
            ax.step(k, fp, where="post", label="FP (nulls kept)", color="#a3201f")
            ax.step(k, fn, where="post", label="FN (signals lost)", color="#1f4e8c")
            ax.step(k, fp + fn, where="post", label="Hamming", color="0.2", lw=1.6)
            ax.set_xscale("log")
            ax.set_yscale("symlog", linthresh=1)
            ax.set_ylim(bottom=0)
            ax.set_title(f"{name}: {lab}", fontsize=9)
            ax.set_xlabel("iteration k + 1")
            if j == 0:
                ax.set_ylabel("count (tol = 1e-3)")
    axes[0][0].legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(os.path.join(OUT, "em_hamming_paths.png"), dpi=130)
    plt.close(fig)


def main():
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(HERE, "results_em_dynamics_scalar.json")) as f:
        scalar = json.load(f)
    phase_portraits()
    collapse_times(scalar)
    vp = os.path.join(HERE, "results_em_dynamics_vector.json")
    if os.path.getsize(vp) > 0:
        with open(vp) as f:
            hamming_paths(json.load(f))


if __name__ == "__main__":
    main()
