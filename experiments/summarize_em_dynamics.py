"""Summary tables for results_em_dynamics_vector.json (issue #26). Prints Markdown."""
import json
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))


def fmt(x, d=2):
    return "-" if x is None or (isinstance(x, float) and np.isnan(x)) else f"{x:.{d}f}"


def main(tol="0.001"):
    with open(os.path.join(HERE, "results_em_dynamics_vector.json")) as f:
        res = json.load(f)
    print(f"K = {res['K']} iterations, tolerance support |beta| > {tol} sigma/sqrt(n)\n")
    for c in res["configs"]:
        pred = c["predictions"]
        reps = c["reps"]
        print(f"### {c['name']}  (n={c['n']}, p={c['p']}, s={c['s']}, mu={c['mu']}, reps={reps})\n")
        sep = np.mean([q["separable"] for q in pred])
        lim_exact = np.mean([q["separable"] and q["max_null_z"] < 2 < q["min_signal_z"] for q in pred])
        trans = np.mean([q["separable"] and q["max_null_z"] < q["min_signal_z"] < 2 for q in pred])
        print(f"theory (sigma known, individual rates): separable {sep:.2f}; "
              f"exact limit predicted {lim_exact:.2f}; transient window predicted {trans:.2f}; "
              f"mean limit FP {np.mean([q['limit_fp'] for q in pred]):.1f}, "
              f"FN {np.mean([q['limit_fn'] for q in pred]):.1f}\n")
        print("| estimator | exact ever | exact final | abandoned | H min | H final | k* (median) | "
              "FP final | FN final | sigma final | err min / final | false conv. (frac, median k) | "
              "last support change (median k) |")
        print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
        for est, rows in c["summaries"].items():
            if est == "NPMLE":
                continue
            w = [r[f"tol_{tol}"] if f"tol_{tol}" in r else r for r in rows]
            fc = [r.get("false_convergence_k") for r in rows]
            fcv = [x for x in fc if x is not None]
            sig = [r.get("sigma_final") for r in rows if r.get("sigma_final") is not None]
            emin = [r.get("err_true_min") for r in rows if r.get("err_true_min") is not None]
            efin = [r.get("err_true_final") for r in rows if r.get("err_true_final") is not None]
            lc = [x["last_change"] for x in w if "last_change" in x]
            print("| " + " | ".join([
                est,
                fmt(np.mean([x["exact_ever"] for x in w])),
                fmt(np.mean([x["exact_final"] for x in w])),
                fmt(np.mean([x["abandoned"] for x in w])),
                fmt(np.mean([x["Hmin"] for x in w]), 1),
                fmt(np.mean([x["Hfinal"] for x in w]), 1),
                str(int(np.median([x["kstar"] for x in w]))),
                fmt(np.mean([x["fp_final"] for x in w]), 1),
                fmt(np.mean([x["fn_final"] for x in w]), 1),
                fmt(np.mean(sig), 3) if sig else "-",
                (fmt(np.mean(emin), 3) + " / " + fmt(np.mean(efin), 3)) if emin else "-",
                (fmt(len(fcv) / len(fc)) + ", " + str(int(np.median(fcv)))) if fcv else
                ("0.00" if est.startswith("PC") else "-"),
                str(int(np.median(lc))) if lc else "-",
            ]) + " |")
        if "PCi_sk_ind" in c["summaries"]:
            rows = c["summaries"]["PCi_sk_ind"]
            agree = np.mean([r[f"tol_{tol}"]["fp_final"] == q["limit_fp"] and
                             r[f"tol_{tol}"]["fn_final"] == q["limit_fn"] for r, q in zip(rows, pred)])
            win = np.mean([r[f"tol_{tol}"]["exact_ever"] ==
                           (q["separable"] and q["max_null_z"] < 2) for r, q in zip(rows, pred)])
            print(f"\nPCi_sk_ind final support equals the predicted limit {{z_j > 2}} in "
                  f"{agree:.2f} of replications; 'exact ever' agrees with the window criterion "
                  f"(separable and max null z < 2) in {win:.2f}.")
        if "NPMLE" in c["summaries"]:
            rows = c["summaries"]["NPMLE"]
            print(f"\nNPMLE diagnostic: LMAP FP {np.mean([r['lmap_fp'] for r in rows]):.1f}, "
                  f"FN {np.mean([r['lmap_fn'] for r in rows]):.1f}, exact "
                  f"{np.mean([r['lmap_fp'] + r['lmap_fn'] == 0 for r in rows]):.2f}; cPIP FP "
                  f"{np.mean([r['cpip_fp'] for r in rows]):.1f}, FN "
                  f"{np.mean([r['cpip_fn'] for r in rows]):.1f}, exact "
                  f"{np.mean([r['cpip_fp'] + r['cpip_fn'] == 0 for r in rows]):.2f}")
        print()


if __name__ == "__main__":
    main(*sys.argv[1:])
