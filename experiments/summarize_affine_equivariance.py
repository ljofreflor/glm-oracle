"""Summary of experiments/results_affine_equivariance.json (issue #30).

Prints a markdown table per design and writes experiments/figures/affine_equivariance_dS.png
(support discrepancy along the EM for each method).
"""
import json
import os

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))


def main():
    with open(os.path.join(HERE, "results_affine_equivariance.json")) as f:
        D = json.load(f)
    res = D["results"]
    kinds = []
    for r in res:
        if r["kind"] not in kinds:
            kinds.append(r["kind"])
    print("## Single-fit LASSO variants (X versus X')\n")
    print("| design | method | mean dS | max eth | max eeta | FP (X) | FP (X') | FN (X) | FN (X') |")
    print("|---|---|---|---|---|---|---|---|---|")
    for kind in kinds:
        R = [r for r in res if r["kind"] == kind]
        for m in ["lasso_raw", "lasso_std", "alasso_std"]:
            v = [r["single"][m] for r in R]
            print(f"| {kind} | {m} | {np.mean([x['dS'] for x in v]):.1f} | "
                  f"{max(x['eth'] for x in v):.1e} | {max(x['eeta'] for x in v):.1e} | "
                  f"{np.mean([x['FP'] for x in v]):.1f} | {np.mean([x['FP_t'] for x in v]):.1f} | "
                  f"{np.mean([x['FN'] for x in v]):.1f} | {np.mean([x['FN_t'] for x in v]):.1f} |")
    print("\n## EM methods, maximum over replications and all 30 iterations\n")
    print("| design | method | reps with dS>0 | max eth | max eH (rel) | max eeta | max ew (rel) |"
          " max egap | FP final (X / X') | FN final (X / X') | sqrt(n) bias final |")
    print("|---|---|---|---|---|---|---|---|---|---|---|")
    for kind in kinds:
        R = [r for r in res if r["kind"] == kind]
        for m in ["pc_free", "gamma_intr", "hn_intr"]:
            per = [r["em"][m] for r in R]
            anyd = sum(1 for q in per if max(it["dS"] for it in q) > 0)
            mx = lambda key: max(it[key] for q in per for it in q)
            fpx = np.mean([q[-1]["FP"] for q in per])
            fpt = np.mean([q[-1]["FP_t"] for q in per])
            fnx = np.mean([q[-1]["FN"] for q in per])
            fnt = np.mean([q[-1]["FN_t"] for q in per])
            b = [q[-1]["bias"] for q in per if "bias" in q[-1]]
            bs = f"{np.median(b):.3f}" if b else "-"
            print(f"| {kind} | {m} | {anyd}/{len(per)} | {mx('eth'):.1e} | {mx('eH'):.1e} | "
                  f"{mx('eeta'):.1e} | {mx('ew'):.1e} | {mx('egap'):.1e} | {fpx:.1f} / {fpt:.1f} | "
                  f"{fnx:.1f} / {fnt:.1f} | {bs} |")
    print("\n## Stopping rules (Gamma intrinsic EM; threshold 1e-4)\n")
    print("| design | rule | reps with K(X) != K(X') | example (K(X), K(X')) |")
    print("|---|---|---|---|")
    for kind in kinds:
        R = [r for r in res if r["kind"] == kind]
        for rule in ["original", "intrinsic"]:
            diff = [r["stop"][rule] for r in R if r["stop"][rule][0] != r["stop"][rule][1]]
            ex = diff[0] if diff else R[0]["stop"][rule]
            print(f"| {kind} | {rule} | {len(diff)}/{len(R)} | {tuple(ex)} |")
    print("\n## Inner solver stopping rule (one standardized LASSO, tol 1e-6)\n")
    print("| design | max eth, original-unit rule | max eth, intrinsic rule |")
    print("|---|---|---|")
    for kind in kinds:
        R = [r for r in res if r["kind"] == kind]
        print(f"| {kind} | {max(r['inner_stop']['original_eth'] for r in R):.1e} | "
              f"{max(r['inner_stop']['intrinsic_eth'] for r in R):.1e} |")
    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt
        os.makedirs(os.path.join(HERE, "figures"), exist_ok=True)
        fig, axes = plt.subplots(1, len(kinds), figsize=(4 * len(kinds), 3.2), sharey=True)
        for ax, kind in zip(axes, kinds):
            R = [r for r in res if r["kind"] == kind]
            for m, lab in [("pc_free", "free rates (original units)"),
                           ("gamma_intr", "Gamma, intrinsic"), ("hn_intr", "half-normal, intrinsic")]:
                M = np.array([[it["dS"] for it in r["em"][m]] for r in R], dtype=float)
                ax.plot(np.arange(1, M.shape[1] + 1), M.mean(axis=0), label=lab)
            ax.set_title(kind)
            ax.set_xlabel("EM iteration k")
        axes[0].set_ylabel("mean |S(X) Δ S(X')|")
        axes[0].legend(fontsize=7)
        fig.tight_layout()
        out = os.path.join(HERE, "figures", "affine_equivariance_dS.png")
        fig.savefig(out, dpi=130)
        print("\nwrote", out)
    except ImportError:
        pass


if __name__ == "__main__":
    main()
