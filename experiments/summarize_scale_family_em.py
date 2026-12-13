"""Summary tables and figures for experiments/results_scale_family_em.json (issue #28)."""
import collections
import json
import os
import sys

import numpy as np
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

HERE = os.path.dirname(os.path.abspath(__file__))


def main(path=None):
    path = path or os.path.join(HERE, "results_scale_family_em.json")
    d = json.load(open(path))
    g = collections.defaultdict(list)
    for r in d["runs"]:
        g[(r["start"], r["p"], r["mult"], r["family"])].append(r)
    fams = list(d["families"])
    lines = ["| start | p | β_min/τ | family | exact ∀m≥1 | exact final | FP final | FN final | med √n bias (exact runs) | med H/(p/c) | max t·w |",
             "|---|---|---|---|---|---|---|---|---|---|---|"]
    for key in sorted(g, key=lambda k: (k[0] != "univ", k[1], k[2], fams.index(k[3]))):
        rs = g[key]
        ex = [r for r in rs if r["exact_all_k"]]
        bias = f"{np.median([r['sqrt_n_bias_sup_k_ge2'] for r in ex]):.2f}" if ex else "—"
        lines.append("| {} | {} | {} | {} | {:.2f} | {:.2f} | {:.2f} | {:.2f} | {} | {:.3f} | {:.2f} |".format(
            key[0], key[1], key[2], key[3],
            np.mean([r["exact_all_k"] for r in rs]), np.mean([r["exact_final"] for r in rs]),
            np.mean([r["fp_final"] for r in rs]), np.mean([r["fn_final"] for r in rs]), bias,
            np.median([r["H_over_p_c"] for r in rs]), np.max([r["max_tw_active"] for r in rs])))
    print("\n".join(lines))

    figdir = os.path.join(HERE, "figures")
    os.makedirs(figdir, exist_ok=True)
    # tail index L_G(x)
    fig, ax = plt.subplots(figsize=(6, 4))
    for lab, info in d["families"].items():
        if "L" in info:
            ax.loglog(info["L_x"], info["L"], label=lab)
    ax.set_xlabel("x = H t")
    ax.set_ylabel("L_G(x) = t w_H(t)")
    ax.set_title("Tail index of the scale law")
    ax.legend(fontsize=7)
    fig.tight_layout()
    fig.savefig(os.path.join(figdir, "scale_family_tail_index.png"), dpi=130)
    # sqrt(n) bias vs p at the largest beta-min, universal start
    mult = max(r["mult"] for r in d["runs"])
    ps = sorted({r["p"] for r in d["runs"]})
    fig, ax = plt.subplots(figsize=(6, 4))
    for lab in fams:
        y = []
        for p in ps:
            rs = [r for r in g[("univ", p, mult, lab)] if r["exact_all_k"]]
            y.append(np.median([r["sqrt_n_bias_sup_k_ge2"] for r in rs]) if rs else np.nan)
        ax.semilogx(ps, y, "o-", label=lab)
    ax.set_xlabel("p")
    ax.set_ylabel("median sup_{m≥2} √n ‖β_S − Z_S‖∞")
    ax.set_title(f"Active bias, universal start, β_min = {mult}τ")
    ax.legend(fontsize=7)
    fig.tight_layout()
    fig.savefig(os.path.join(figdir, "scale_family_bias.png"), dpi=130)
    # H paths (first replication), p = middle value, mult = 2.3
    pm = ps[len(ps) // 2]
    fig, ax = plt.subplots(figsize=(6, 4))
    for r in d["runs"]:
        if r["start"] == "univ" and r["p"] == pm and r["mult"] == 2.3 and r["H_path"]:
            ax.semilogy(range(1, len(r["H_path"]) + 1), np.array(r["H_path"]) * d["c"] / pm, label=r["family"])
    ax.axhline(1.0, color="k", lw=0.8, ls="--")
    ax.set_xlabel("EM iteration m")
    ax.set_ylabel("H^m / (p/c)")
    ax.set_title(f"Global scale trajectory, p = {pm}")
    ax.legend(fontsize=7)
    fig.tight_layout()
    fig.savefig(os.path.join(figdir, "scale_family_H_paths.png"), dpi=130)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else None)
