"""Summary tables for sim_design_free_invariance.py (issue #32)."""
import json
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))


def main(fname="results_design_free_invariance.json"):
    with open(os.path.join(HERE, fname)) as fh:
        res = json.load(fh)
    R = res["config"]["R"]
    print(f"R = {R} replications per cell")
    methods = ["lasso_raw", "lasso_std", "gamma_intr", "l0_orth", "gamma_free",
               "twopoint_free", "haar_free"]
    print("\nPaired fits: mean dS (reps with dS>0) | mean FP | mean FN  (on X)")
    for key, reps in res["paired"].items():
        print(f"\n[{key}]")
        for m in methods:
            if m not in reps[0]:
                continue
            dS = np.array([r[m]["dS"] for r in reps])
            FP = np.array([r[m]["FP"] for r in reps])
            FN = np.array([r[m]["FN"] for r in reps])
            print(f"  {m:14s} dS {dS.mean():6.2f} ({int((dS > 0).sum()):2d}/{len(reps)})"
                  f"  FP {FP.mean():6.2f}  FN {FN.mean():5.2f}")
        Hg = np.array([r["H_gamma_free"] for r in reps])
        Ht = np.array([r["H_twopoint"][-1] for r in reps])
        Hmax = np.array([max(r["H_twopoint"]) for r in reps])
        dec = np.array([r["J_twopoint_decreases"] for r in reps])
        print(f"  final H: gamma_free median {np.median(Hg):.3g}; twopoint median "
              f"{np.median(Ht):.3g}, max over traj {Hmax.max():.3g}; "
              f"two-point J decreases (any rep): {int(dec.sum())}")
    print("\nSingle null column rescaled by d: fraction selected at the last iterate")
    for m, row in res["single_scale"].items():
        print(f"  {m:14s} " + "  ".join(f"d={d}: {v:.2f}" for d, v in row.items()))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "results_design_free_invariance.json")
