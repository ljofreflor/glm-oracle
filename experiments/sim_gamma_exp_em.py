"""Joint EM for the Gamma–Exponential (GDP) witness, orthogonal Gaussian design.

Model: Z_j = beta0_j + eps_j / sqrt(n), lambda_j | H ~ Gamma(a, rate 1/H),
beta_j | lambda_j ~ Laplace(lambda_j), H ~ Exp(c).

EM (latent lambda_j):
  w_j = (a+1) / (1/H + |beta_j|)
  beta_j <- soft(Z_j, w_j / n)
  H <- (sqrt(a^2 p^2 + 4 c sum_j w_j) - a p) / (2 c)

Initialisations compared:
  null  : beta = 0, H = p/c  (argmax_H J(0, H))
  coord : H0 = p/c, beta_j in {0, Z_j} maximising -n/2 (Z_j-b)^2 - (a+1) log(1+H0|b|)
  ls    : beta = Z, H = p/c  (least squares)

Reports support recovery, false positives/negatives, H/p, max active bias * n,
and monotonicity of the joint objective J along the trajectory.
"""
import json
import sys

import numpy as np


def soft(z, t):
    return np.sign(z) * np.maximum(np.abs(z) - t, 0.0)


def joint_obj(Z, beta, H, n, a, c):
    p = Z.size
    return (-0.5 * n * np.sum((Z - beta) ** 2) + p * np.log(H) - c * H
            - (a + 1) * np.sum(np.log1p(H * np.abs(beta))))


def em(Z, n, a, c, beta, H, iters):
    p = Z.size
    objs = [joint_obj(Z, beta, H, n, a, c)]
    for _ in range(iters):
        w = (a + 1) / (1.0 / H + np.abs(beta))
        beta = soft(Z, w / n)
        H = (np.sqrt(a * a * p * p + 4 * c * w.sum()) - a * p) / (2 * c)
        objs.append(joint_obj(Z, beta, H, n, a, c))
    return beta, H, np.array(objs)


def init(kind, Z, n, a, c):
    p = Z.size
    H0 = p / c
    if kind == "null":
        return np.zeros(p), H0
    if kind == "ls":
        return Z.copy(), H0
    keep = 0.5 * n * Z ** 2 > (a + 1) * np.log1p(H0 * np.abs(Z))
    return np.where(keep, Z, 0.0), H0


def run(n, p, s, b0, a, c, kind, reps, iters, rng):
    out = {"n": n, "p": p, "s": s, "b0": b0, "a": a, "c": c, "init": kind}
    exact = fp = fn = 0
    hratio, bias, mono = [], [], True
    for _ in range(reps):
        beta0 = np.zeros(p)
        beta0[:s] = b0 * rng.choice([-1.0, 1.0], size=s)
        Z = beta0 + rng.standard_normal(p) / np.sqrt(n)
        b, H = init(kind, Z, n, a, c)
        beta, H, objs = em(Z, n, a, c, b, H, iters)
        mono &= bool(np.all(np.diff(objs) >= -1e-7 * np.maximum(1, np.abs(objs[:-1]))))
        S = beta0 != 0
        Sh = beta != 0
        exact += int(np.array_equal(S, Sh))
        fp += int(np.sum(Sh & ~S))
        fn += int(np.sum(~Sh & S))
        hratio.append(H / p)
        bias.append(n * np.max(np.abs(beta[S] - Z[S])) if s else 0.0)
    out.update(exact_support_rate=exact / reps, mean_false_pos=fp / reps,
               mean_false_neg=fn / reps, mean_H_over_p=float(np.mean(hratio)),
               c_times_mean_H_over_p=float(c * np.mean(hratio)),
               max_n_times_active_bias=float(np.max(bias)),
               bias_bound_2_aplus1_over_b0=2 * (a + 1) / b0,
               objective_monotone=mono)
    return out


def main():
    rng = np.random.default_rng(20261211)
    reps, iters = 50, 200
    cases = []
    for n in (10_000, 100_000):
        for alpha in (0.6, 0.75, 0.9):
            p = int(round(n ** alpha))
            for kind in ("null", "coord", "ls"):
                cases.append(run(n, p, 5, 1.0, 1.0, 1.0, kind, reps, iters, rng))
    # p proportional to n (alpha = 1): null init needs (a+1)p/(cn) < b0/2
    for kind in ("null", "coord"):
        cases.append(run(10_000, 5_000, 5, 1.0, 1.0, 1.0, kind, reps, iters, rng))
        cases.append(run(10_000, 5_000, 5, 1.0, 2.0, 1.0, kind, reps, iters, rng))
    # fixed p: predicted failure of the witness
    for n in (1_000, 100_000):
        cases.append(run(n, 20, 5, 1.0, 1.0, 1.0, "null", reps, iters, rng))
    json.dump(cases, sys.stdout, indent=1)


if __name__ == "__main__":
    main()
