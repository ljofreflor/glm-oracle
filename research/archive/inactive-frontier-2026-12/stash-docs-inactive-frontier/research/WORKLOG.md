# glm-oracle worklog

## 2026-12-17 — Restore `.lake`, confirm `AxiomAuditFrozenActiveTilt`

### Gate
`LEAN_NUM_THREADS=1`, sole builder. No commit.

### Infra
Both repos had no `.lake`. `lake update` on `lean-wiki/LeanWikiLib` pulled TauCeti v4.37.0-rc1 and ran mathlib cache (8084 files). glm-oracle packages junctioned to LeanWikiLib `.lake/packages` (avoids duplicate mathlib fetch on ~8 GiB free disk). Stalled TauCeti checkout removed; `proofwidgets/widgetJsAll` fixed via `npm ci` in `widget/` and `lake build widgetJsAll` (~102 s).

### Build + audit
`lake build GlmOracle.FrozenActiveTilt` EXIT=0 (~43 s, `LAKE_LOG_LEVEL=warning`). `lake env lean GlmOracle/AxiomAuditFrozenActiveTilt.lean` EXIT=0 (~27 s). Logs: `GlmOracle/Temp/_frozen_lakebuild5.err`, `_frozen_audit2.log`. Thirty-six `#print axioms` lines: only `propext`, `Classical.choice`, `Quot.sound`. Key theorems audited: `twoPointSizeBiasedVar_lt_n_of_hiMass_le_one`, `eq_of_emCoefStep_fixed_of_hiMass_le_one`.

### Docs
`research/FRONTIER.md` top entry updated (audit green; next obligation = NPMLE readout / learning→oracle gap).

### Still open
Full default `lake build`; LeanWiki pin bump not needed (`39dbc4a`); uncommitted tree (FrozenActiveTilt + audits + NPMLE inactive paths). Primary blockers unchanged: P0 semantics, full NPMLE, Thm IX, inverse-prior learning rule, manuscript sync.

## 2026-12-14 — High-mass `≤ 1` slab uniqueness by size-biased variance

### Gate
`LEAN_NUM_THREADS=1`, sole builder. No `lake build` default target. No commit.

### Lemma extraction
Pulled the `E > n` branch of `twoPointSizeBiasedVar_lt_n_of_hiMass_le_one` into `sq_G_half_lt_two_nGE_plus_n_sqE`, `exp_neg_mul_Gsq_lt_sq_n_of_gapGeq`, and `sizeBiasedVar_expGap_lt_n_of_expTilt_gt_n` (avoid binding names `G`/`E`, which break `mul_lt_mul_of_pos_right`).

### Compile
`lake env lean GlmOracle/FrozenActiveTilt.lean` EXIT=0 (~52s) via `cmd` (PowerShell native stderr from `proofwidgets` was masking exit codes). Log: `GlmOracle/Temp/_eb_active_build_hivar4.log`, no Lean errors.

### Axiom audit
Not reconfirmed this session after partial `lake build` / `mathlib` cache runs left missing `Batteries.*.olean` under `.lake/packages`. Audit file already lists `twoPointSizeBiasedVar_lt_n_of_hiMass_le_one` and `eq_of_emCoefStep_fixed_of_hiMass_le_one` (thirty-six declarations when the package tree compiles). **Next:** restore Batteries oleans (`lake exe cache get` in batteries or full dependency build), re-run `lake env lean GlmOracle/AxiomAuditFrozenActiveTilt.lean`.

### What was proved (source)
`twoPointSizeBiasedVar_lt_n_of_hiMass_le_one`: with estimated active minimum `≥ 3t` and high-mass piece `≤ 1`, size-biased variance at `2t` is strictly below `n`, odds `< 1`, and variance decreases on `(2t, ∞)` — **without** raising cut `1 − 4/483`. `eq_of_emCoefStep_fixed_of_hiMass_le_one`: slab uniqueness for pilot-error orbits with the same high-mass hypothesis, via `eq_of_orthogonalMap_twoPoint_fixed_of_var_lt`. The thin band `1 − 4/483 <` high-mass `≤ 1` is included; tilt at `2t` may still be `> n` on some orbits, but two slab fixed points cannot occur when variance `< n` on the open slab.

### Still open
Full axiom audit pass; LeanWiki pin; disk headroom (~2.3 GiB free) after regenerable log cleanup.

## 2026-12-13 — Pilot-`3t` slab uniqueness by the size-biased variance

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The thirty-four audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
On the pilot-error orbit with `n = 1`, `p = 1`, `κ = 101/100`, `δ = 2135/5000`, `β⁰ = 4t`, and noise `-t`, the pilot is `3t` and the exponential tilt at `2t` is strictly above `n`. The size-biased variance at `2t` is strictly below `n`, and the high-rate odds `ρ = (q H / L) exp(-(H-L) 2t)` are strictly below `1` (`eq_of_emCoefStep_fixed_of_pilot_three_t`). The variance is `ρ/(1+ρ)² (H-L)²` (`twoPointSizeBiasedVar_eq_tiltOdds`), which is the endpoint tilt divided by `(1+ρ)²` (`twoPointSizeBiasedVar_eq_expTilt`). On `[0, 1)` the map `ρ ↦ ρ/(1+ρ)²` is strictly increasing (`div_sq_strictMono_of_rho_lt_one`). The odds decrease strictly as the magnitude increases (`tiltOdds_strictAnti`), so every magnitude past `2t` has variance strictly below the value at `2t` (`twoPointSizeBiasedVar_lt_of_gt`). Any two fixed points of `emCoefStep` in `[2t, |Z|]` therefore coincide. The proof calls `eq_of_orthogonalMap_twoPoint_fixed_of_var_lt`. It does not call `eq_of_emCoordTwoPoint_fixed_of_expGap`. The weight at every magnitude in the slab is strictly below `n|Z|`. The orbit already converges to one fixed point in the slab, so that fixed point is the only one.

The thin band `1 - 4/483 <` high-mass `≤ 1`, inside `99/100 < factor < 1` and with estimated active minimum at least `3t`, remains mixed for the tilt. The pilot-`4t` orbit in the band has tilt strictly below `n` and slab uniqueness by the exponential gap. The pilot-`3t` orbit has tilt strictly above `n` and slab uniqueness by the variance. The band is not a uniform uniqueness region. The cut `1 - 4/483` is unchanged.

### What is not proved
Unconditional uniqueness is not claimed. Uniqueness for every orbit in the thin band is not claimed. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified, the exp-gap hypothesis failing when `factor ≥ 1` and on the pilot-`3t` thin-band point, where slab uniqueness holds because the size-biased variance at `2t` is strictly below `n`, that hypothesis holding and the slab fixed point unique when the high-mass piece is at most `1 - 4/483` and the estimated active minimum is at least `3t`, the same conclusion holding when `factor ≤ 99/100` in that minimum regime, the same gap holding on the pilot-`4t` thin-band point by the exact split, and both tilt signs occurring on `1 - 4/483 <` high-mass `≤ 1` inside `99/100 < factor < 1`; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The next obligation is to decide whether every pilot-error orbit in the thin band `1 - 4/483 <` high-mass `≤ 1`, inside `99/100 < factor < 1` and with estimated active minimum at least `3t`, has size-biased variance strictly below `n` on `(2t, |Z|)`. That bound would give slab uniqueness without the exponential tilt at the left endpoint. An orbit in the band whose variance at `2t` is at least `n` is where two distinct slab fixed points of `emCoefStep` could still occur. Do not raise the cut `1 - 4/483` through that band. Did not pivot.

## 2026-12-13 — Slab uniqueness on high-mass at most `1 - 4/483`

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The twenty-eight audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
On every pilot-error orbit with estimated active minimum at least `3t` whose high-mass piece `factor (1 + 1/(4u(u-1)))` is at most `1 - 4/483`, the tilt at `2t` is strictly below `n` (`expTilt_lt_n_of_hiMass_le_one_sub_four_div_fourEightyThree`). Writing `u = 2A/B`, the active-minimum hypothesis gives `u > 18`, so the shape correction is strictly above `1` and the factor is at most `1`. The sandwich upper bound is then at most `n`, and the inequality is strict. The same orbit converges to a fixed point of `emCoefStep` in `[2t, |Z|]` at which the tilt is strictly below `n` (`emOrbit_fixedPoint_expTilt_lt_n_of_hiMass_le_one_sub_four_div_fourEightyThree`). Any two fixed points of that step in the slab coincide (`eq_of_emCoefStep_fixed_of_hiMass_le_one_sub_four_div_fourEightyThree`). The argument calls `eq_of_emCoordTwoPoint_fixed_of_expGap`. The weight at `2t` is at most `n t` and `|Z|` is at least `3t`, so every magnitude in the slab has two-point weight strictly below `n|Z|`. `emCoefStep` and `emCoordTwoPoint` are the same map (`emCoefStep_eq_emCoordTwoPoint`).

The thin band `1 - 4/483 <` high-mass `≤ 1`, inside `99/100 < factor < 1` and with estimated active minimum at least `3t`, remains mixed. The pilot-`3t` orbit has tilt strictly above `n`. The pilot-`4t` orbit has tilt strictly below `n`. That band is not a uniform uniqueness region.

### What is not proved
Unconditional uniqueness is not claimed. The factor-at-most-`99/100` theorem is not restated as a corollary of the new cut. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified, the exp-gap hypothesis failing when `factor ≥ 1` and on the pilot-`3t` thin-band point, that hypothesis holding and the slab fixed point unique when the high-mass piece is at most `1 - 4/483` and the estimated active minimum is at least `3t`, the same conclusion holding when `factor ≤ 99/100` in that minimum regime, the same gap holding on the pilot-`4t` thin-band point by the exact split, and both signs occurring on `1 - 4/483 <` high-mass `≤ 1` inside `99/100 < factor < 1`; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The next obligation is to decide whether the pilot-`3t` orbit, where the tilt at `2t` is strictly above `n`, has two distinct fixed points of `emCoefStep` in `[2t, |Z|]`, or whether uniqueness holds there by an argument that does not use the exponential tilt at the left endpoint. The thin band is not a uniform uniqueness region. Do not raise this cut through that band. Did not pivot.

## 2026-12-13 — The thin high-mass band is mixed, and the settled gap gives slab uniqueness

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The twenty-five audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
On the pilot-error orbit with `n = 1`, `p = 1`, `κ = 101/100`, `δ = 211/500`, `β⁰ = 5t`, and noise `-t`, the pilot is `4t`. The factor lies strictly between `99/100` and `1`. Writing `u = 2A/B`, one has `u = 808/25`, and the high-mass piece `factor (1 + 1/(4u(u-1)))` lies strictly above `1 - 4/483` and is at most `1`. The tilt at `2t` is strictly below `n` (`emOrbit_fixedPoint_expTilt_lt_n_of_thinHiMass`). The orbit converges to a fixed point of `emCoefStep` in `[2t, |Z|]`, and that fixed point is the only one in the slab. The comparison uses the exact split. The high-mass term is strictly below `n`. The low-mass term is smaller than the remaining gap: `(H-L)t > 31/2`, and `exp(-(31/2)) < 1/3068800`.

The orbit `κ = 101/100`, `δ = 2135/5000`, and pilot `3t` remains a point of the same thin band with tilt strictly above `n`. Both signs occur on `1 - 4/483 < factor (1 + 1/(4u(u-1))) ≤ 1`, inside `99/100 < factor < 1`, with estimated active minimum at least `3t`.

On every pilot-error orbit with factor at most `99/100` and estimated active minimum at least `3t`, two fixed points of `emCoefStep` in `[2t, |Z|]` coincide (`eq_of_emCoefStep_fixed_of_ratio_le_ninety_nine`). The argument calls `eq_of_emCoordTwoPoint_fixed_of_expGap`. The weight side condition holds for every magnitude in the slab, because the weight at `2t` is at most `n t` and `|Z|` is at least `3t`. `emCoefStep` and `emCoordTwoPoint` are the same map (`emCoefStep_eq_emCoordTwoPoint`).

### What is not proved
Unconditional uniqueness is not claimed. The thin band is not a uniform sign region. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified, the exp-gap hypothesis failing when `factor ≥ 1` and on the pilot-`3t` thin-band point, that hypothesis holding and the slab fixed point unique when `factor ≤ 99/100` and the estimated active minimum is at least `3t`, the same gap holding on the pilot-`4t` thin-band point, and both signs occurring on `1 - 4/483 <` high-mass `≤ 1` inside `99/100 < factor < 1`; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The next obligation is to extend slab uniqueness from `factor ≤ 99/100` to every pilot-error orbit with estimated active minimum at least `3t` whose high-mass piece is at most `1 - 4/483`. On that region the sandwich upper bound is at most `n`. The thin band strictly above that cut is mixed. Did not pivot.

## 2026-12-13 — The shell with high-mass at most `1` is mixed

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The twenty-two audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
On the pilot-error orbit with `n = 1`, `p = 1`, `κ = 101/100`, `δ = 2135/5000`, `β⁰ = 4t`, and noise `-t`, the pilot is `3t`. The factor lies strictly between `99/100` and `1`. Writing `u = 2A/B`, one has `u = 909/50`, and the high-mass piece `factor (1 + 1/(4u(u-1)))` is at most `1` and strictly above `1 - 4/483`. The tilt at `2t` is strictly above `n` (`emOrbit_fixedPoint_expTilt_gt_n_of_hiMass_le_one`). The orbit still converges to a fixed point of `emCoefStep` in `[2t, |Z|]`. The comparison uses the exact split into the high-mass term and the low-mass term. The high-mass term is at most `n`. The low-mass term is large enough that the sum exceeds `n`. The lower bound on `exp(-(H-L)t)` uses `exp(11) < 59875` and `exp(33/50) < 1935/1000`, hence `exp(583/50) < 115858125/1000`.

The orbit `κ = 143/100`, `δ = 0`, and active size `4t` remains a point of the same shell with tilt strictly below `n`. Both signs occur on `99/100 < factor < 1` with the high-mass piece at most `1` and estimated active minimum at least `3t`. `eq_of_emCoordTwoPoint_fixed_of_expGap` does not apply to the new orbit.

### What is not proved
The thinner band `1 - 4/483 < factor (1 + 1/(4u(u-1))) ≤ 1`, inside `99/100 < factor < 1` and with estimated active minimum at least `3t`, has one formalized point with tilt `> n` and no formalized point with tilt `< n`. Unconditional uniqueness is not claimed. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified, the exp-gap hypothesis failing when `factor ≥ 1` and on the new shell point, that hypothesis holding when `factor ≤ 99/100` and the estimated active minimum is at least `3t`, and both signs occurring on the shell `99/100 < factor < 1` with high-mass at most `1`; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The next obligation is to settle the tilt at `2t` on `1 - 4/483 < factor (1 + 1/(4u(u-1))) ≤ 1`, with `99/100 < factor < 1` and estimated active minimum at least `3t`. The orbit above lies in that band and has tilt `> n`. A point of that band with tilt `< n` is not formalized.

## 2026-12-13 — The open factor band at `2t` is mixed

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The twenty-one audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
On `learnHyperActiveCertificate`, with `t = universalNoiseScale`, `t < estimatedActivePilotMin`, `3t ≤ estimatedActivePilotMin`, and factor at most `1`, the high rate is `2A` and the tilt at `2t` splits into a high-mass piece and a positive low-mass piece (`expTilt_sandwich_of_activeMin_ge_three`). Write `u = 2A/B`. Then `u > 18`, and

`factor · n · (1 + 1/(4u(u-1))) < expTilt(L,H,q,2t) < factor · n · (1 + 1/(4u(u-1))) + (4/483) n`.

The low-mass bound uses `exp 8 > 2800`. If the factor is at most `99/100`, the tilt is strictly below `n` (`expTilt_lt_n_of_ratio_le_ninety_nine_hundredths`). The same orbit hypotheses give a fixed point in `[2t, |Z|]` whose tilt is strictly below `n` (`emOrbit_fixedPoint_expTilt_lt_n_of_ratio_le_ninety_nine`).

Three pilot-error orbits, all with `9/10 < factor < 1`, show that the open band is mixed. With `n = 1`, `p = 1`, `δ = 0`, `κ = 4/3`, and one active coordinate of size `4t`, the factor lies in `(9/10, 99/100]` and the tilt is strictly below `n` (`emOrbit_fixedPoint_expTilt_lt_n_of_kappa_four_thirds`). With `κ = 143/100` and the same `δ = 0` and size `4t`, the factor lies in `(99/100, 1)` and the tilt is still strictly below `n` (`emOrbit_fixedPoint_expTilt_lt_n_of_kappa_oneFortyThree`). With `κ = 101/100`, `δ = 2139/5000`, `β⁰ = 4t`, and noise `-t`, the pilot is `3t`, the factor lies in `(99/100, 1)`, and the high-mass piece alone is strictly above `n`, so the tilt is strictly above `n` (`emOrbit_fixedPoint_expTilt_gt_n_of_near_one`).

`99/100` is sufficient for tilt `< n`. It is not the crossing: the `143/100` orbit sits above it and still has tilt `< n`. The sign is not a function of the factor alone.

### What is not proved
Inside `99/100 < factor < 1`, the parameters whose high-mass piece `factor (1 + 1/(4u(u-1)))` is at most `1` are not given a uniform sign. The `143/100` orbit is one point of that shell with tilt `< n`. A point of that shell with tilt `> n` is not formalized. Unconditional uniqueness is not claimed. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified, the exp-gap hypothesis failing when `factor ≥ 1`, that hypothesis holding when `factor ≤ 99/100` and the estimated active minimum is at least `3t`, and both signs occurring in `99/100 < factor < 1`; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The next obligation is to settle the tilt at `2t` on the shell `99/100 < factor < 1` where the high-mass piece `factor (1 + 1/(4u(u-1)))` is at most `1`, including the orbit whose estimated active minimum is at least `3t`.

## 2026-12-13 — The factor-at-most-1 band for the tilt at `2t` splits

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The fifteen audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
On `learnHyperActiveCertificate`, with `t = universalNoiseScale` and `t < estimatedActivePilotMin`, the tilt at `2t` is strictly above the envelope `κ(1+δ) log(max(p,2)) n (inactivePilotFloor / estimatedActivePilotMin)` (`expTilt_activeCertificate_gt`). Write `factor` for the dimensionless product in front of `n`.

If `factor ≥ 1`, including equality, the tilt is strictly above `n` (`expTilt_gt_n_of_ratio_ge_one`). The pilot-error orbit with `|ω| ≤ t`, `3t ≤ b`, `b+t ≤ βmin`, and `factor ≥ 1` still converges to a fixed point in `[2t, |Z|]`, and the tilt there is strictly above `n` (`emOrbit_fixedPoint_not_expTilt_of_ratio_ge_one`). `eq_of_emCoordTwoPoint_fixed_of_expGap` does not apply.

If the estimated active minimum is at least `3t` and `factor ≤ 1`, the concrete high rate equals `2A` (`largeH_eq_two_mul_A_of_activeMin_ge_three`). If `factor ≤ 9/10` and that minimum is at least `3t`, the tilt at `2t` is strictly below `n` (`expTilt_lt_n_of_ratio_le_nine_tenths`). The same orbit hypotheses with `factor ≤ 9/10` give a fixed point whose tilt is strictly below `n` (`emOrbit_fixedPoint_expTilt_lt_n_of_ratio_le`). A concrete point in that regime is `n = 1`, `p = 1`, `δ = 0`, `κ = 6/5`, and one active coordinate of size `4t` (`emOrbit_fixedPoint_expTilt_lt_n_of_kappa_six_fifths`).

The closed band `factor ≤ 1` is inconclusive. `factor ≥ 1` forces the tilt above `n`. `factor ≤ 9/10` with active minimum at least `3t` forces it below `n`.

### What is not proved
The open sub-band is `9/10 < factor < 1`, including when the estimated active minimum is at least `3t`. Unconditional uniqueness is not claimed. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified, the exp-gap hypothesis failing when `factor ≥ 1`, and that hypothesis holding when `factor ≤ 9/10` and the estimated active minimum is at least `3t`; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The next obligation is to settle the tilt at `2t` on `9/10 < factor < 1`, including the orbit whose estimated active minimum is at least `3t`.

## 2026-12-13 — Exponential tilt at `2t` for the frozen active-`B̂` certificate

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `GlmOracle/FrozenActiveTilt.lean`. `lake env lean` EXIT=0 on `AxiomAuditFrozenActiveTilt.lean`. The eight audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
`expTilt(L,H,q,lo) = (q H/L) exp(-(H-L) lo) (H-L)^2` is the hypothesis of `eq_of_emCoordTwoPoint_fixed_of_expGap`. On `learnHyperActiveCertificate`, with `t = universalNoiseScale` and `t < estimatedActivePilotMin`,

`expTilt(c.L, c.H, c.q, 2t) ≥ κ(1+δ) log(max(p,2)) n (inactivePilotFloor / estimatedActivePilotMin)`

(`expTilt_activeCertificate_ge`). The right-hand side is a lower bound on that envelope. It is not a lower bound on the size-biased variance. If the factor in front of `n` exceeds `1`, then the tilt is not strictly below `n` (`not_expTilt_lt_n_of_activeCertificate`).

For `κ ≥ 2` and `δ ≥ 0`, that factor exceeds `1` whenever some pilot exceeds `t`. The comparison uses `1 < 2 log 2` (`one_lt_two_log_two`, from `log 2 > 69/100`) and `inactivePilotFloor ≥ estimatedActivePilotMin` (`kappa_log_ratio_gt_one_of_kappa_ge_two`, `not_expTilt_lt_n_of_kappa_ge_two`).

Under `|ω| ≤ t`, `3t ≤ b`, `b+t ≤ βmin`, and `κ ≥ 2`, the orbit `emCoefIter` started at the pilot converges to a fixed point of `emCoefStep` with magnitude in `[2t, |Z|]`, and the tilt at the left endpoint is not below `n` (`emOrbit_fixedPoint_not_expTilt_of_kappa_ge_two`). `eq_of_emCoordTwoPoint_fixed_of_expGap` does not apply to that orbit.

### What is not proved
This entry left the band `κ(1+δ) log(max(p,2)) (inactivePilotFloor / estimatedActivePilotMin) ≤ 1` open. The entry above splits it. Unconditional uniqueness is not claimed. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with interval uniqueness verified and the exp-gap hypothesis failing at `2t` for `κ ≥ 2`; local tilted-variance is a verified certificate, and this application of it fails; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

The obligation left by this entry was an upper bound on the tilt at `2t` when the product above is at most `1`, including the orbit regime whose active pilot minimum is at least `3t`. The entry above splits that band.

## 2026-12-13 — Frozen and monotone magnitude fixed points under a tilted-variance bound

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build` was not run. `lake env lean -o` EXIT=0 on `LeanWikiLib/Optimization/TwoPointMagnitudeUnique.lean` and on `GlmOracle/FrozenMagnitudeUnique.lean`. `lake env lean` EXIT=0 on `AxiomAuditTwoPointMagnitudeUnique.lean` and `AxiomAuditFrozenMagnitudeUnique.lean`. The audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`. No commit. The LeanWiki pin is not updated.

### What was proved
If the two-point size-biased variance is strictly below the curvature on an open interval, the residual `t ↦ t + φ(t)/n` is strictly increasing there (`strictMonoOn_twoPointResidual_of_var_lt`). For `lo > 0`, the monotone magnitude step then has at most one fixed point in `[lo, hi]` (`eq_of_magnitudeStep_twoPoint_fixed_of_var_lt`). The exponential tilt at the left endpoint gives that variance bound on the whole ray `[lo, ∞)` without `(H−L)²/(4n) < 1` (`twoPointSizeBiasedVar_lt_n_of_expGap`, `eq_of_magnitudeStep_twoPoint_fixed_of_expGap`).

The same bound makes two active fixed points of the frozen orthogonal step coincide when their magnitudes lie in the interval (`eq_of_orthogonalMap_twoPoint_fixed_of_expGap`). That step is `emCoordTwoPoint` (`emCoordTwoPoint_eq_orthogonalMap`, `eq_of_emCoordTwoPoint_fixed_of_expGap`).

If the variance stays below `n` on `(0, z)`, the least magnitude limit equals the greatest (`leastMagnitudeLimit_eq_greatest_twoPoint_of_var_lt`). The Popoviciu gap is a sufficient condition for the same comparison (`leastMagnitudeLimit_eq_greatest_twoPoint_of_gap`).

### What is not proved
Unconditional uniqueness, with no variance bound, is not claimed. For `κ ≥ 2` the exponential tilt at `2t` on this slab is not below `n`; that is the preceding entry. Adaptive re-estimation of `(L,H,q)` and the window-free joint `(β, θ)` map are not this theorem. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration stays open and is deferred.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial, with this interval uniqueness now verified; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, unconditional fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: order-sensitive keep-or-swap of one fixed pairing

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveAsym.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveAsym.lean`. Eleven declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveAsym.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveAsym.lean`. Eleven declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`ruleAsym δ` is the set of pairs that a keep-or-swap decision swaps while the swapped pair is kept. A swap-invariant decision has an empty asymmetric set (`ruleAsym_empty_of_pairSwapInvariant`). `applyRule` never lands in that set. If the set has positive product mass, the pushforward is not the product (`not_map_applyRule_prod_of_asym`).

On `evenSpike`, each selected index is one of the two predetermined odds of its pair, in either order (`oddRuleIndex_rearranges_pair`). Every selected coefficient is therefore `0` (`evenSpike_oddRule_pair_zero`). The formula does not discover unknown zeros. If the first pair's asymmetric set has positive mass under the centered convolution, the readout is nevertheless not the centered product (`oddRuleRead_ne_centered_of_asym`). The centered selector is not called.

`thresholdSwapRule` swaps only when the first coordinate exceeds `1` and the second is negative. It sees order (`thresholdSwapRule_not_invariant`). The point `(1/2, 0)` is sorted and is not threshold-swapped (`thresholdSwapRule_ne_pairSort`). The rectangle `[3/2, 2] × [-1/2, -1/4]` lies in the asymmetric set (`thresholdSwap_asym_pos`). The product is not preserved (`not_map_thresholdSwap_prod`). Agreement on the selected odds determines the indices (`thresholdSwap_selectedBlock`). On `evenSpike` the thresholded readout is not the centered product (`thresholdSwapRead_ne_centered`). Every even coefficient equals `1`, and the selected odds are still zeros. The failure is the law, at coefficient `0`.

### What is not proved
A decision whose asymmetric set is null is not this obstruction. A self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration is not this theorem. These theorems do not show that every measurable readout fails, and they do not show that `convSampleNpmle` diverges on the distorted sample. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot`. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated. Did not pivot.

The next obligation is a self-measurable readout that is not a keep-or-swap of the pairs of one fixed enumeration. A null asymmetric set on the same pairs is not that obligation.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: swap-invariant rearrangement of one fixed odd pairing

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactivePair.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactivePair.lean`. Twelve declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactivePair.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactivePair.lean`. Ten declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`oddRuleIndex` keeps or swaps the pair `(pairBase t, pairMate t) = (4t+1, 4t+3)` according to a measurable `Bool` decision. `PairSwapInvariant` says the decision does not see the order of the two values. `oddRuleRead` reads those coordinates. Both pair coordinates are always selected, so if two samples agree on the selected coordinates they select the same indices (`oddRule_selectedBlock`). The readout is not given `ι`. The selected values are the raw coordinates.

A swap-invariant decision preserves an i.i.d. pair, because the decision set is invariant under `Prod.swap` and `Prod.swap` preserves `μ ⊗ μ` (`map_applyRule_prod`). Disjoint pairs lift to the infinite product (`iidReal_map_seqPairSwap`). If every odd coefficient equals `c`, `designLaw_map_oddRule_of_const` is the i.i.d. shift by `c`. When `c = 0`, the shift is the centered convolution (`designLaw_map_oddRule`). `tendsto_measureReal_convSampleNpmle_of_oddRule` sends the probability that the `ℓ¹` distance of `convSampleNpmle` from the shared weights exceeds any fixed `ε > 0` to `0`. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after that pushforward. `activeZeroPattern_oddRule_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`sumNegRule` is true when the two values sum to a negative number. It is swap-invariant. `pairSwapRead` is the corresponding readout. The samples `swapPattern f` realize every keep/swap pattern `f : ℕ → Bool`. There is no injection from `ℕ → Bool` into `ℕ`, so `pairSwapIndex` is not `levelIndex phi ρ` for any measurable `ℕ`-valued `phi` and any countable family `ρ` (`pairSwapIndex_not_level`). On `evenSpike` every odd coefficient is `0` and every even coefficient equals `1`. `tendsto_measureReal_convSampleNpmle_of_pairSwap` and `activeZeroPattern_pairSwap_close_in_probability` are the transfer.

If the common odd coefficient is nonzero, the marginal of readout coordinate `0` is that shifted law, so the pushforward is not the centered product (`oddRuleRead_ne_centered_of_shift`). The constant coefficient `1` does this for every swap-invariant rule (`not_forall_unbounded_oddRule_eventually_centered`).

`pairSortRule` swaps a pair when the second entry is strictly smaller than the first. It is not swap-invariant. The image never lies in `{p | p.2 < p.1}`, while the product of the intervals `[1, 2]` and `[0, 1/2]` charges that set whenever both have positive mass (`not_map_pairSort_prod`). On `evenSpike` the sorted readout is not the centered product (`pairSortRead_ne_centered`).

### What is not proved
The pairing is fixed before the sample is seen. The rule chooses, for each pair, whether to exchange its two selected coordinates. It does not discover unknown zeros. A self-measurable readout that is not a swap-invariant rearrangement of the pairs of one fixed enumeration is not this class. Sorting is one obstruction inside that larger class. These theorems do not show that every order-sensitive rule fails, and they do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a self-measurable readout that is not a swap-invariant rearrangement of the pairs of one fixed enumeration. Sorting each pair is an obstruction for that rule, not a theorem that every such readout fails.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: countable level cut of the selected tuple

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveLevel.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveLevel.lean`. Nineteen declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveLevel.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveLevel.lean`. Seventeen declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`levelIndex phi ρ x i` equals `ρ k i`, where `k` is `phi` of the tuple selected by `ρ 0`. `levelRead` reads those coordinates. `phi` is an arbitrary measurable `ℕ`-valued functional of the selected tuple. `LevelInvariant` says every enumeration sees the same value of `phi`. If two samples agree on the selected coordinates, they select the same indices (`level_selectedBlock`). The readout is not given `ι`. The selected values are the raw coordinates.

If each enumeration is injective and every selected coefficient equals `c`, each level equals `zeroExtract` of that enumeration. Countable additivity glues the shifted pushforwards, so the pushforward is `iidReal` of the convolution shifted by `c` (`designLaw_map_level_of_const`). When `c = 0`, the shift is the centered convolution (`designLaw_map_level`). `tendsto_measureReal_convSampleNpmle_of_level` sends the probability that the `ℓ¹` distance of `convSampleNpmle` from the shared weights exceeds any fixed `ε > 0` to `0`. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after that pushforward. `activeZeroPattern_level_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`floorAbsFun` is `Nat.floor` of the absolute value at slot `1`. `rankEnum k` puts odd index `1` at slot `1` and odd index `2k+3` at slot `0`, and enumerates the remaining odds injectively. The floor is invariant (`floorAbs_levelInvariant`). On `evenSpike` every selected coefficient is `0`. Each value `3, 5, 7, …` of slot `0` has positive design mass (`floorSlot_level_pos`). Slot `0` is arbitrarily large (`floorSlotIndex_unbounded`) and is not almost surely any fixed index (`floorSlotIndex_not_ae_fixed`). An index with unbounded slot `0` is not a three-level cut and not a sign split (`slot0_unbounded_not_tuplePiece`, `slot0_unbounded_not_signSplit`, `floorSlotIndex_not_tuplePiece`, `floorSlotIndex_not_signSplit`). The readout is not an anchor split, not an index readout, not head-disjoint, not the `n` smallest absolute values, and not the spike-dropped block (`floorSlotRead_ne_anchorSplit`, `floorSlotRead_ne_indexRead`, `floorSlot_not_headDisjoint`, `floorSlotRead_ne_smallAbsRead`, `floorSlotRead_ne_spikeDropRead`). `tendsto_measureReal_convSampleNpmle_of_floorSlot` and `activeZeroPattern_floorSlot_close_in_probability` are the transfer. Every even coefficient equals `1`.

If the common coefficient is nonzero, the marginal of readout coordinate `0` is that shifted law, so the pushforward is not the centered product (`levelRead_ne_centered_of_shift`). The constant coefficient `1` does this for every measurable `ℕ`-valued functional and every countable family of `n`-dependent enumerations (`not_forall_unbounded_level_eventually_centered`).

### What is not proved
The countable family is fixed before the sample is seen. The functional chooses among those pools. It does not discover unknown zeros. A self-measurable readout whose index is not a level cut of one invariant `ℕ`-valued functional of a fixed countable family is not this class. These theorems do not show that class fails, and they do not show that every measurable readout fails. Dropping the invariance hypothesis is not this theorem. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a self-measurable readout whose index is not a level cut of one invariant `ℕ`-valued functional of a fixed countable family of enumerations. That class is not claimed to fail.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: three-piece functional of the selected tuple

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveTuple.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveTuple.lean`. Sixteen declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveTuple.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveTuple.lean`. Fifteen declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`tuplePieceIndex phi ρ0 ρ1 ρ2 x i` equals `ρ0 i` when `phi` of the tuple selected by `ρ0` is at most `0`, `ρ1 i` when that value is at most `1` and not at most `0`, and `ρ2 i` otherwise. `tuplePieceRead` reads those coordinates. `phi` is an arbitrary measurable real functional of the selected tuple. `TuplePieceInvariant` says the three enumerations see the same value of `phi`. If two samples agree on the selected coordinates, they select the same indices (`tuplePiece_selectedBlock`). The readout is not given `ι`. The selected values are the raw coordinates.

If each enumeration is injective and every selected coefficient equals `c`, each piece equals `zeroExtract` of that enumeration. The three shifted pushforwards glue by additivity, so the pushforward is `iidReal` of the convolution shifted by `c` (`designLaw_map_tuplePiece_of_const`). The one-enumeration step is `designLaw_map_constExtract`. When `c = 0`, the shift is the centered convolution (`designLaw_map_tuplePiece`). `tendsto_measureReal_convSampleNpmle_of_tuplePiece` sends the probability that the `ℓ¹` distance of `convSampleNpmle` from the shared weights exceeds any fixed `ε > 0` to `0`. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after that pushforward. `activeZeroPattern_tuplePiece_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`cycleSumFun` is the sum of the first three selected coordinates. `cycleEnum r` rotates those three odd slots by `r` and leaves the later odds fixed. All three maps are injective and odd, so they are zeros of `evenSpike`. The sum is invariant under the rotation (`cycleSum_invariant`). All three pieces have positive design mass (`cycleSum_piece_pos`). Slot `0` equals `1`, `3`, or `5`, so it is not almost surely any fixed index (`cycleSumIndex_not_ae_fixed`). The index is not a sign split of two fixed enumerations (`cycleSumIndex_not_signSplit`). Slot `0` is not one fixed coordinate, so the readout is not an anchor split (`cycleSumRead_ne_anchorSplit`). It differs from every index readout (`cycleSumRead_ne_indexRead`). The deciding coordinates are selected, so the head-disjoint hypotheses fail (`cycleSum_not_headDisjoint`). The readout differs from the `n` smallest absolute values and from the spike-dropped block (`cycleSumRead_ne_smallAbsRead`, `cycleSumRead_ne_spikeDropRead`). `tendsto_measureReal_convSampleNpmle_of_cycleSum` and `activeZeroPattern_cycleSum_close_in_probability` are the transfer. Every even coefficient equals `1`.

If the common coefficient is nonzero, the marginal of readout coordinate `0` is that shifted law, so the pushforward is not the centered product (`tuplePieceRead_ne_centered_of_shift`). The constant coefficient `1` does this for every measurable functional and every triple of `n`-dependent enumerations (`not_forall_unbounded_tuplePiece_eventually_centered`).

### What is not proved
The three pools are fixed before the sample is seen. The functional chooses among them. It does not discover unknown zeros. The index image has size at most three. A self-measurable readout whose index image is not a three-level cut of one invariant real functional of a fixed triple of enumerations is not this class. An index that takes unboundedly many values, as a function of the selected tuple, is in that class. These theorems do not show that class fails, and they do not show that every measurable readout fails. Dropping the invariance hypothesis is not this theorem. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a self-measurable readout whose index image is not a three-level cut of one invariant real functional of a fixed triple of enumerations. An index that takes unboundedly many values, as a function of the selected tuple, is the candidate. That class is not claimed to fail.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: anchor split measurable from the selected block

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveAnchor.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveAnchor.lean`. Twelve declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveAnchor.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveAnchor.lean`. Thirteen declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`anchorSplitIndex anchor ρLow ρHigh x i` equals `ρLow i` when `x anchor ≤ 0` and `ρHigh i` otherwise. `anchorSplitRead` reads those coordinates. Slot `0` of each enumeration is the anchor, so the deciding coordinate is emitted. If two samples agree on the selected coordinates, they select the same indices (`anchorSplit_selectedBlock`). The readout is not given `ι`. The selected values are the raw coordinates.

If both enumerations are injective and every selected coefficient is `0`, the nonpositive branch equals `zeroExtract ρLow` and the positive branch equals `zeroExtract ρHigh`. Each branch event is the corresponding constraint on readout coordinate `0` of a centered sample. The two centered pushforwards glue by additivity, so the pushforward is `iidReal` of the centered convolution (`designLaw_map_anchorSplit`). `tendsto_measureReal_convSampleNpmle_of_anchorSplit` sends the probability that the `ℓ¹` distance of `convSampleNpmle` from the shared weights exceeds any fixed `ε > 0` to `0`. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after that pushforward. `activeZeroPattern_anchorSplit_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`innerOddLow` is `1` at slot `0` and then `3, 7, 11, …`. `innerOddHigh` is `1` at slot `0` and then `5, 9, 13, …`. Both maps are injective and odd, so they are zeros of `evenSpike`. `innerOddRead` is the anchor split at coordinate `1`. Both signs of that coordinate have positive design mass (`innerOdd_branch_pos`). Slot `1` equals `3` on the nonpositive branch and `5` on the positive branch, so it is not almost surely any fixed index (`innerOddIndex_not_ae_fixed`). The readout differs from every index readout (`innerOddRead_ne_indexRead`). The deciding coordinate is selected, so the head-disjoint hypotheses fail (`innerOdd_not_headDisjoint`). The readout differs from the `n` smallest absolute values and from the spike-dropped block (`innerOddRead_ne_smallAbsRead`, `innerOddRead_ne_spikeDropRead`). `tendsto_measureReal_convSampleNpmle_of_innerOdd` and `activeZeroPattern_innerOdd_close_in_probability` are the transfer. Every even coefficient equals `1`.

If the anchor coefficient is nonzero, the marginal of readout coordinate `0` is that shifted coordinate, so the pushforward is not the centered product (`anchorSplitRead_ne_centered_of_anchor`). The constant coefficient `1` does this for every anchor and every pair of `n`-dependent pools that put the anchor at slot `0` (`not_forall_unbounded_anchorSplit_eventually_centered`).

### What is not proved
The two pools are fixed before the sample is seen. The sign chooses between them. It does not discover unknown zeros. A self-measurable readout whose index at each slot is an arbitrary function of the whole selected tuple, rather than a sign split between two fixed enumerations, is not this class. These theorems do not show that class fails, and they do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a self-measurable readout whose indices are not a sign split between two fixed enumerations that share an always-included anchor, and that is neither the `n` smallest absolute values nor the spike-dropped block.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: head-measurable index choice with a vanishing miss

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveHeadVanishing.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveHeadVanishing.lean`. Nine declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveHeadVanishing.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveHeadVanishing.lean`. Eleven declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`headBlockMiss β idx` is the set of samples for which some selected coefficient is nonzero. If the choice depends on the sample only through a finite head, lands outside that head, is injective and measurable, and the miss probability tends to `0`, then the `ℓ¹` distance of `convSampleNpmle` on `headBlockRead` from the shared weights exceeds any fixed `ε > 0` with probability tending to `0` (`tendsto_measureReal_convSampleNpmle_of_headBlock_vanishing`). When that probability is strictly less than `1`, one sample in the complement supplies indices that are zeros. Replacing the index map by those indices on the miss set produces a readout whose pushforward is the centered product (`designLaw_map_headBlockRead` at shift `0`). The original readout agrees with this repair off the miss set. `tendsto_measureReal_convSampleNpmle_of_pilot` is called only on the repaired centered law. `activeZeroPattern_headBlock_vanishing_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`rareOddIndex n x i` equals `2 i + 1` when `|x 0| ≤ n` and `2 i + 2` otherwise. The head is `{0}`. On `evenSpike` the odd branch is zero and the even branch equals `1` (`evenSpike_rareOddIndex_zero_of_le`, `evenSpike_rareOddIndex_one_of_gt`). The miss set is `{|x 0| > n}` (`rareOdd_miss_eq`), and its probability tends to `0` (`tendsto_measureReal_rareOdd_miss`). For `n ≥ 1` both branches have positive design mass (`rareOdd_branch_pos`). The readout differs from every index readout (`rareOddRead_ne_indexRead`), and coordinate `0` of the index is not almost surely any fixed natural number (`rareOddIndex_not_ae_fixed`). The constant sample of value `n + 1` takes the even branch, so the selected coefficients are not zeros for every sample at any `n` (`not_rareOdd_eventually_all_zero`). The pushforward is not `iidReal` of the centered convolution: the first coordinate is a nontrivial mixture of the centered law and the shift by `1` (`rareOddRead_ne_centered`). `tendsto_measureReal_convSampleNpmle_of_rareOdd` and `activeZeroPattern_rareOdd_close_in_probability` are the transfer. Every even coefficient equals `1`.

The constant coefficient `1` makes the miss set the whole space for every index choice, so the miss probability is `1` (`not_forall_unbounded_headBlock_miss_tendsto`). No choice has vanishing miss on every coefficient vector with infinitely many nonzeros.

### What is not proved
The head is independent of the block, so the index formula must already land in the zero set with probability tending to `1`. It does not discover unknown zeros. A choice measurable with respect to the selected block itself, other than the `n` smallest absolute values and the spike-dropped block, is not this class. These theorems do not show that every measurable readout fails, and they do not show that the selected-block class fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a choice measurable with respect to the selected block itself that is neither the `n` smallest absolute values nor the spike-dropped block.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: head-measurable index choice in a disjoint block

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveHead.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveHead.lean`. Ten declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveHead.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveHead.lean`. Nine declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`headBlockRead idx` sends index `i` to coordinate `idx x i`. The index may depend on `x`, but only through a fixed finite set `H`, and `idx x i` lies outside `H`. The map is not given `ι`. The selected values are the raw coordinates. If `β (idx x i) = c` for every sample and every `i`, and each `idx x` is injective and measurable, the coordinates outside `H` are independent of `H`, so the pushforward is `iidReal` of the convolution shifted by `c` (`designLaw_map_headBlockRead`). That product is the centered convolution if and only if `c = 0`. `tendsto_measureReal_convSampleNpmle_of_headBlock` is the centered consistency theorem when the chosen indices are eventually zeros. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after the pushforward is the centered law. `activeZeroPattern_headBlock_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`signOddIndex` equals `2 i + 1` when `0 ≤ x 0` and `2 i + 3` otherwise. The head is `{0}`. On `evenSpike` both values are odd, hence zero (`evenSpike_signOddIndex_zero`). Both signs have positive design mass (`signOdd_branch_pos`). The readout differs from every index readout (`signOddRead_ne_indexRead`), and coordinate `0` of the index is not almost surely any fixed natural number (`signOddIndex_not_ae_fixed`). `tendsto_measureReal_convSampleNpmle_of_signOdd` and `activeZeroPattern_signOdd_close_in_probability` are the transfer. Every even coefficient equals `1`.

A common nonzero coefficient keeps the pushforward off the centered product (`headBlockRead_ne_centered_of_shift`, `headBlockRead_ne_centered_of_constant`). No head-block choice is eventually centered for every coefficient vector with infinitely many nonzeros (`not_forall_unbounded_headBlock_eventually_centered`).

### What is not proved
The zero hypothesis holds for every sample, not merely off an event of probability tending to `0`. The head is independent of the block, so it cannot discover unknown zeros there. A choice measurable with respect to the selected block itself is not this class. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a head-measurable choice in a disjoint block whose selected indices are zeros except on an event of probability tending to `0`, or a choice measurable with respect to the selected block itself that is neither the `n` smallest absolute values nor the spike-dropped block.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: index readouts under infinite nonzero support

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveIndex.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveIndex.lean`. Ten declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveIndex.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveIndex.lean`. Seven declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`indexRead ρ n` sends index `i` to coordinate `ρ n i`. The map is not given `ι`, and it does not read the sample. If `β (ρ n i) = 0` for every `i` and every large `n`, and each `ρ n` is injective, the pushforward is `iidReal` of the centered convolution. `tendsto_measureReal_convSampleNpmle_of_indexRead` is the centered consistency theorem along that eventual equality. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after the pushforward is the centered law. `activeZeroPattern_indexRead_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`.

`evenSpike` equals `1` on even indices and `0` on odd indices. The nonzero set is unbounded (`evenSpike_unbounded`). `oddRead` reads `1, 3, 5, …` and differs from the tail when `n ≠ 1` (`oddRead_ne_tailRead`). `tendsto_measureReal_convSampleNpmle_of_oddRead` and `activeZeroPattern_oddRead_close_in_probability` are the transfer for that design.

One nonzero selected index keeps the pushforward off the centered product (`indexRead_ne_centered_of_hit`). If nonzero coefficients are unbounded, the tail hits one at every `n` (`tailRead_ne_centered_of_unbounded`). The constant coefficient `1` does this for every index map (`indexRead_ne_centered_of_constant`). No index map is eventually centered for every coefficient vector with infinitely many nonzeros (`not_forall_unbounded_indexRead_eventually_centered`).

### What is not proved
These theorems do not show that every measurable readout fails. A readout that chooses its indices from the sample is not this class. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a readout of `n` coordinates whose indices are chosen from the sample, not given the zero locations and without slab-conditioning the selected values. The natural class is a head-measurable choice of indices in a disjoint block.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: tail readout and n smallest absolute values

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveReadout.lean`. The olean was written with `lake env lean -o`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveReadout.lean`. Ten declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveReadout.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveReadout.lean`. Eight declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`tailRead n` sends index `i` to coordinate `n + i`. The map is not given `ι`. If `β j = 0` for every `j ≥ J`, then for `n ≥ J` the indices `n, n+1, …` are true zeros and the pushforward is `iidReal` of the centered convolution. `tendsto_measureReal_convSampleNpmle_of_tailRead` is the centered consistency theorem along that eventual equality. `activeZeroPattern_tailRead_close_in_probability` feeds those weights into the soft-threshold at a fixed pilot `Z`. The call to `tendsto_measureReal_convSampleNpmle_of_pilot` is only after the pushforward is the centered law. A fixed enumeration `ι` disagrees with the tail: for `n > ι 0` the first tail coordinate is a different index, and agreement sits in a null diagonal (`tendsto_measureReal_tailRead_fixedEnum_agrees`, `not_tendsto_measureReal_tailRead_fixedEnum_disagreement`).

`smallAbsIndex N k` is the index in `0, …, N` of `absLexLt` rank `k`. Smaller absolute value comes first, and the smaller index breaks a tie. `smallAbsRead` reads those coordinates. On the two-point windows `pairLeft` and `pairRight` the rank-`0` index is `0` and `1` respectively (`smallAbsIndex_data_dependent`). `absMaxIndex` is rank `N`. For `i < n ≤ N` the selected index is not that maximum (`spikeDropIndex_ne_absMax`), so `spikeDropRead` is the `n` lowest absolute values after the maximum is removed. If `N n` has at least `n` indices, index agreement with any injective zero enumeration forces those zeros to lie at most at `|x jStar|`, because `jStar` stays in the window and is not selected. That probability tends to `0` (`tendsto_measureReal_zeroMax_le_active`). Agreement tends to `0` (`tendsto_measureReal_smallAbsRead_agrees`, `tendsto_measureReal_spikeDropRead_agrees`). Disagreement does not (`not_tendsto_measureReal_smallAbsRead_disagreement`, `not_tendsto_measureReal_spikeDropRead_disagreement`). `tendsto_measureReal_convSampleNpmle_of_selectionAgree` does not apply to either readout.

### What is not proved
The tail theorem assumes finitely many nonzero coefficients. Infinite nonzero support is outside it. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a centered sample of `n` coordinates when infinitely many coefficients are nonzero, not given a fixed `ι`, with values unconditionally centered. The `n` smallest absolute values and the spike-dropped block are settled on any window that contains the nonzero index and has room for `n` indices.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: smallest label inside the quantile band

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean -o` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveBandMin.lean`. `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveBandMin.lean`. Eight declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean -o` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveBandMin.lean` and `lake env lean` EXIT=0 on `AxiomAuditNpmleGaussConvInactiveBandMin.lean`. Four declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`bandMinLabel N x j` is the smallest index of `0, …, N` in `quantileBand`. `bandMinPenalty` equals `1` at that index and `nScale * fastLevel A n + 1` otherwise. On the identity `0, 1, 2, 3, 4` the label is `3` and index `4` is dropped, so the rate-`1` set is not upward closed (`bandMin_not_absUpwardClosed`). On `twoPointWindow` the band is `{1, 2}` with equal absolute values, and only index `1` is kept (`bandMinLabel_ne_quantileBand`). Those two indices have the same value and different penalties (`bandMinPenalty_not_sameValue`). Swapping them does not move the penalty (`bandMinPenalty_not_swap_window`), so the penalty is not index-equivariant (`bandMinPenalty_not_indexEquivariant`).

`exists_nScale_not_tendsto_measureReal_bandMinPenalty_sep`: if `β 0 ≠ 0` and `β j = 0` for every `j ≠ 0`, some scale `nScale > 0` makes the separation probability fail to tend to `0`. The window is `0, …, n` and the zeroed coordinates are `1, …, n`. Two centered absolute quantiles give binomial counts. Chebyshev keeps those counts on the side that forces the smallest band label to be `0`, and the shifted law of index `0` puts positive mass on the corresponding interval. The full-band swap bound does not apply, and neither does `upwardClosed_zero_le_active`.

glm-oracle: `bandMinFastWeight` is the Dirac weight on `fastCapGrid` at that penalty. `exists_nScale_bandMinPosterior_sep_not_tendsto` is the same one-spike statement for the posterior mean. `bandMinPosterior_not_fixedGrid`: index `N n + 1` is the growing cap (`bandMinPenalty_outside`), which exceeds every fixed grid maximum (`exists_bandMinPenalty_outside_gt`).

### What is not proved
This does not transfer unconditionally centered `convSampleNpmle` without `ι`. The rate-`1` set is one index, and selection agreement with an injective enumeration of the true zeros is not discharged. The theorem does not say that separation stays away from `0` for every coefficient vector. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit. The LeanWiki pin is not updated.

The next obligation is a measurable readout of `n` coordinates, not given `ι`, that agrees with an injective enumeration of true zeros except on an event of probability tending to `0`. A penalty that keeps a single data-dependent index is not that readout.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: quantile-band fast-grid penalty

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveBand.lean`. The olean was written with `lake env lean -o` so the audit import resolves; `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveBand.lean`. Ten declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean` EXIT=0 on `GlmOracle/NpmleGaussConvInactiveBand.lean` and `AxiomAuditNpmleGaussConvInactiveBand.lean`. Four declarations use the same three axioms. No `sorry` or `admit`.

### What was proved
`quantileBand N x j` is `j ≤ N ∧ windowAbsMedian N x < |x j| ∧ |x j| ≤ windowAbsUpper N x`. `windowAbsUpper` is the least absolute value on `0, …, N` with `windowCardLe` strictly above `(3 N) / 4`. `quantileBandPenalty` equals `1` on that set and `nScale * fastLevel A n + 1` otherwise. On the identity `0, 1, 2, 3, 4` the median is `2` and the upper cutoff is `3` (`windowAbsMedian_id_four`, `windowAbsUpper_id_four`). The band keeps index `3` and drops index `4`, so it is not upward closed (`quantileBand_not_absUpwardClosed`). The upper median keeps index `4` (`quantileBand_ne_growingMedLarge`). The penalty is not a same-value penalty (`quantileBandPenalty_not_sameValue`): the identity sample gives rate `1` at index `3`, and the constant sample of value `3` has an empty band. It is not index-equivariant (`quantileBandPenalty_not_indexEquivariant`): `Equiv.swap 3 5` on the window `N = 4` sends the rate-`1` index outside the window. A swap of two indices that both lie in the window preserves `windowCardLe`, both cutoffs, the band, and the penalty up to the swap (`quantileBandPenalty_swap_window`).

`tendsto_measureReal_quantileBandPenalty_sep`: when `N n → ∞`, the probability that the first `n` zero coordinates are zeroed and one fixed nonzero coefficient is not tends to `0`. Fix `m` large enough that `R / m < ε`, with `R = exp(2 * s.max' * |β jStar|)`. For large `n` the window contains `jStar` and `ι '' Finset.range m`. The separation event on the first `n` zeros is contained in the separation event on those `m` zeros. Each swap of `jStar` with `ι k` pushes `designLaw` by a factor at most `R` (`designLaw_real_le_swap`) and the images are pairwise disjoint, so the probability is at most `R / m`. A zero below the median can be zeroed by the fast cap while `jStar` remains inside the band, so this event is not a subset of `{∀ i < m, |x (ι i)| ≤ |x jStar|}`. The argument does not use `upwardClosed_zero_le_active`.

glm-oracle: `quantileBandFastWeight` is the Dirac weight on `fastCapGrid` at the band penalty. `quantileBandPosterior_inactive_not_zeroExtract` is the separation theorem for that posterior mean. `quantileBandPosterior_not_fixedGrid`: index `N n + 1` is the growing cap (`quantileBandPenalty_outside`), which exceeds every fixed grid maximum (`exists_quantileBandPenalty_outside_gt`).

### What is not proved
This does not transfer unconditionally centered `convSampleNpmle` without `ι`. A keep-set that is not invariant under swaps of two window indices is not shown to fail and is not shown to transfer the centered selector. The smallest label inside the quantile band is the natural next class: it is not upward closed, and the label tie-break is not preserved by swapping two indices inside the band. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit. The LeanWiki pin is not updated.

Checklist against the goal table, statuses otherwise unchanged: P0 vacuous learning is verified as interfaces; orthogonal and Bregman deletion are verified; monotone GEM cores are verified; fixed-point and bounded-weight work is partial; local tilted-variance is a verified certificate; endogenous β-min theorems I–VIII are partial and there is no explicit Theorem IX; GaussianMax is verified; inverse-prior learning is partial; monotone-threshold EM numerics are verified and do not establish the asymptotic oracle. Primary blockers remain full NPMLE, fixed-point uniqueness, the Winkler PDF, the RQ8 half-plane, and the window-free joint `(β, θ)`.

## 2026-12-13 — Path NpmleGaussConvInactive: upward-closed fast-grid penalties

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactiveUpward.lean`. The olean was written with `lake env lean -o` so the audit import resolves; `lake build` was not run. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactiveUpward.lean`. Fourteen declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. No `sorry` or `admit`.

### What was proved
`absUpwardClosed N keep` says that if `keep x j`, `j ≤ N`, `k ≤ N`, and `|x j| < |x k|`, then `keep x k`. `upwardClosedPenalty` equals `1` on `keep` and `nScale * fastLevel A n + 1` otherwise. `upwardClosed_zero_le_active`: if that penalty excludes every covered zero, keeps `jStar`, and `jStar` lies in the window, then every covered window zero is at most `|x jStar|`. A strictly larger zero would be kept, and the two inequalities `nScale |x| ≤ 1 < nScale |x jStar|` cannot hold together. `tendsto_measureReal_upwardClosedPenalty_sep`: when `N n → ∞`, the separation probability tends to `0`. For large `n` the fixed index `jStar` lies in the window. The kept branch sits inside `{∀ i < m, |x (ι i)| ≤ |x jStar|}`; the unkept branch is `{|x jStar| > fastLevel}`. Both tend to `0` by `tendsto_measureReal_zeroMax_le_active` and `tendsto_measureReal_coord_abs_gt`.

`growingMedLarge` is upward closed (`growingMedLarge_absUpwardClosed`), and `growingMedUpperPenalty` is its fast-cap penalty, so `tendsto_measureReal_growingMedUpperPenalty_sep_of_upwardClosed` is the upper-median theorem. `windowTopKeep K` keeps every window index with fewer than `K` strictly larger absolute values. It is upward closed (`windowTopKeep_absUpwardClosed`). On `0, 1, 2, 3` the lower median is `1` (`windowAbsMedian_id_three`); the upper median keeps index `2` and top-`1` does not (`windowTopKeep_ne_growingMedLarge`); top-`1` keeps index `3` (`windowTopKeep_id_three_max`). Separation for every fixed `K` tends to `0` (`tendsto_measureReal_windowTopPenalty_sep`). Index `N + 1` carries the fast cap (`windowTopPenalty_outside`), and that value exceeds every fixed bound for a large enough `n` (`exists_windowTopPenalty_outside_gt`).

### What is not proved
This does not transfer unconditionally centered `convSampleNpmle` without `ι`. A keep-set that is not upward closed is not shown to fail and is not shown to transfer the centered selector. A quantile band, rate `1` strictly above `windowAbsMedian` and at most a higher window quantile, is the natural next class. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit. The LeanWiki pin is not updated.

## 2026-12-11 — State reconciliation and Path NpmleGaussConvInactive: growing-window upper-median fast-grid mean

### Reconciliation
The LeanWiki half of the lower-median and smallest-index sessions (`windowAbsMedian`, `growingMedSmall_*`, `growingMedFastPenalty_*`, `tendsto_measureReal_activeGapAvoid`, 2 190 lines of `LaplaceGaussMixtureInactive.lean` plus 24 audit lines) was not in the LeanWiki working tree: it sat only in `stash@{1}` (`inactive-suspend`, base `d66c623`) and identically in `stash@{0}`. It was restored with `git stash apply stash@{1}` on `research/3-laplace-gauss-split-foreign-inactive`; both stashes are kept as backup. The glm-oracle upper-median block (`growingMedUpper*`) called LeanWiki declarations that existed nowhere (`growingMedLarge`, `growingMedUpperPenalty`, `growingMedUpperPenalty_of_not_large`, `tendsto_measureReal_growingMedUpperPenalty_sep`); they are now proved in the new LeanWiki module `LeanWikiLib.Probability.LaplaceGaussMixtureInactiveUpper`, which `GlmOracle/NpmleGaussConvInactive.lean` imports.

### Gate
`LEAN_NUM_THREADS=1`, sole builder, logs outside the repositories. `lake build --old` on the LeanWiki targets replayed `LaplaceGaussMixtureInactive` from its trace (restored source hash = olean of 2026-12-10) but failed on `proofwidgets/widgetJsAll` ("failed to reuse pre-built JS code"; the proofwidgets package checkout has local changes) — infrastructure, not Lean. Therefore `lake env lean` was used: EXIT=0 on `LaplaceGaussMixtureInactive.lean` (full re-elaboration, 1 min 15 s), `LaplaceGaussMixtureInactiveUpper.lean`, `GlmOracle/NpmleGaussConvInactive.lean`, and on the three audit files. Audits: 94/94 (`AxiomAuditLaplaceGaussMixtureInactive`), 6/6 (`AxiomAuditLaplaceGaussMixtureInactiveUpper`), 72/72 (`AxiomAuditNpmleGaussConvInactive`) declarations depend only on `propext`, `Classical.choice`, `Quot.sound`. No `sorry`/`admit`.

### What was proved
`growingMedLarge N x j := j ≤ N ∧ windowAbsMedian N x < |x j|`. `growingMedUpperPenalty` is `1` on that set and the fast cap elsewhere. On a constant sample the set is empty (`growingMedLarge_const`); on a spike sample the spike is selected and a zero at most the spike is not (`growingMedLarge_misses_dominated`). Deterministic core `growingMedUpper_zero_le_active`: if every covered zero is excluded, `jStar` is kept and `jStar` is above the median, then every covered zero in the window is at most `|x jStar|` — a larger zero would itself be above the median, get rate `1`, and need `nScale|x| ≤ 1 < nScale|x jStar|`. Hence the separation event lies in `{∀ i < m, |x(ι i)| ≤ |x jStar|} ∪ {T < |x jStar|}` once the window covers the first `m` zeros and `n ≥ max(m,T)`, and `tendsto_measureReal_growingMedUpperPenalty_sep` follows from `tendsto_measureReal_zeroMax_le_active` and `tendsto_measureReal_coord_abs_gt`. glm-oracle: `growingMedUpperPosterior_inactive_not_zeroExtract`, `growingMedUpperPosterior_not_fixedGrid`.

### Remarks
The proof uses only that the selected set is upward closed in absolute value within the window; it covers any such rule (e.g. top-`k` by absolute value), not just the median. `tendsto_measureReal_growingMedFastPenalty_sep` does not use `hj : β jStar ≠ 0` (unused-variable lint), so it holds without that hypothesis.

### Not established
No route to the shared weights without `ι`. No commit; the LeanWiki pin `ci/lean-wiki-revision = d66c623` does not yet contain these modules.

## 2026-12-10 — Path NpmleGaussConvInactive: growing-window lower-median fast-grid mean

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean` and `GlmOracle/NpmleGaussConvInactive.lean`, writing both oleans. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactive.lean` and `AxiomAuditNpmleGaussConvInactive.lean`. The new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`windowAbsMedian N x` is the least absolute value on `0, …, N` that already covers more than `N/2` indices. `growingMedFastPenalty` equals `1` at every index of that window whose absolute value is at most the median, and equals `nScale * fastLevel A n + 1` elsewhere. For `N ≥ 2` the small-rate set has cardinality at least `2` on every sample (`growingMedSmall_card_ge_two`). On the zero sample it contains `labelPast W` once the window reaches that label, so it leaves every fixed finite label set (`growingMedSmall_escapes`). The penalty is not a same-value penalty (`growingMedFastPenalty_not_sameValue`). Swapping an outside index with `0` on a constant sample moves the penalty, so it is not index-equivariant (`growingMedFastPenalty_not_indexEquivariant`). Once `1 ≤ N`, `labelPast W ≤ N`, and `W.card ≤ N/2`, changing one outside coordinate changes the median and the penalty at another outside index, so it is not a window-label penalty (`growingMedFastPenalty_not_windowLabel`). The outside index carries the fast cap and exceeds every logarithmic cap (`growingMedFastPenalty_escapes_logCap`).

If `N n → ∞`, separation requires `|x jStar| > fastLevel`, or `|x jStar| > 1/nScale` together with `|x jStar| ≤ windowAbsMedian`. The first event is one tight coordinate (`tendsto_measureReal_coord_abs_gt`). In the second, every extracted zero inside the window is at most `1/nScale` or strictly larger than `|x jStar|`. For any fixed number `m` of zeros, that event is covered by a thin shell above `1/nScale`, bounded by the shell length times `(√(2πv))⁻¹`, and by the event that those zeros miss a fixed interval of positive centered mass. The miss probability is strictly less than `1`, so its `m`-th power tends to `0` (`tendsto_measureReal_activeGapAvoid`). The separation probability tends to `0` (`tendsto_measureReal_growingMedFastPenalty_sep`). The Dirac weight `growingMedFastWeight` on `fastCapGrid` has that posterior mean (`growingMedFastWeight_isProbWeight`, `growingMedFast_mixturePenalty`, `growingMedFastPosterior_inactive_not_zeroExtract`). On the zero sample the index `N n + 1` lies outside the window and receives the growing cap, so the mean is not a posterior mean on any single fixed finite grid (`growingMedFastPosterior_not_fixedGrid`). Coordinate values are not conditioned on a slab.

### What is not proved
This obstruction does not transfer unconditionally centered `convSampleNpmle` without `ι`. A fast-grid posterior mean that awards rate `1` to every index of a growing window whose absolute value is strictly above the window median is not shown to fail and is not shown to transfer the centered selector. A zero at most `|x jStar|` need not receive rate `1` under that rule, so the lower-median estimate does not apply. These theorems do not show that every measurable readout fails. Hardcoding one constant index remains the oracle fast-cap when that index is `jStar`. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: growing-window smallest-index fast-grid mean

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean` and `GlmOracle/NpmleGaussConvInactive.lean`, writing both oleans. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactive.lean` and `AxiomAuditNpmleGaussConvInactive.lean`. The new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. `lake build --quiet --old` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureInactive`, `GlmOracle.NpmleGaussConvInactive`, `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive`, and `GlmOracle.AxiomAuditNpmleGaussConvInactive` (toolchain `leanprover/lean4:v4.37.0-rc1`). `--old` accepts existing Mathlib oleans whose build traces are absent.

### What was proved
`growingMinIndex N x` is the smallest index in `0, …, N` that attains the maximum absolute value. `growingMinFastPenalty` equals `1` at that index and `nScale * fastLevel A n + 1` elsewhere. For every `N` this is not a same-value penalty (`growingMinFastPenalty_not_sameValue`). For `1 ≤ N` swapping labels `0` and `1` on a tie does not move the winner, so the penalty is not index-equivariant (`growingMinFastPenalty_not_indexEquivariant`). `labelPast W` is the least label past `W`. A spike there is selected once the window reaches it, so the index leaves every fixed finite label set (`growingMinIndex_escapes`). Once the window also contains the next label, the penalty is not a window-label penalty for that `W` (`growingMinFastPenalty_not_windowLabel`). On the zero sample the unselected index carries the fast cap, which exceeds every logarithmic cap (`growingMinFastPenalty_escapes_logCap`).

If `N n → ∞`, the event that this index equals `jStar` is contained, for every fixed `m`, in `{∀ i < m, |x (ι i)| ≤ |x jStar|}` as soon as the window covers those zeros. That probability tends to `0` (`tendsto_measureReal_zeroMax_le_active`, `tendsto_measureReal_growingMinIndex_eq`). Separation requires the active index to be the selected maximizer or to exceed `fastLevel`. The second event is one coordinate above a level that tends to infinity, hence one tight coordinate (`tendsto_measureReal_coord_abs_gt`). The separation probability tends to `0` (`tendsto_measureReal_growingMinFastPenalty_sep`). The Dirac weight `growingMinFastWeight` on `fastCapGrid` has that posterior mean (`growingMinFastWeight_isProbWeight`, `growingMinFast_mixturePenalty`, `growingMinFastPosterior_inactive_not_zeroExtract`). The unselected rate grows with `n`, so the mean is not a posterior mean on any single fixed finite grid (`growingMinFastPosterior_not_fixedGrid`). Coordinate values are not conditioned on a slab.

### What is not proved
This obstruction does not transfer unconditionally centered `convSampleNpmle` without `ι`. The lower-median fast-grid mean, which awards rate `1` to every index at most the window median, is settled by the preceding entry (`growingMedFastPosterior_inactive_not_zeroExtract`). These theorems do not show that every measurable readout fails. Hardcoding one constant index remains the oracle fast-cap when that index is `jStar`. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: fixed finite window of labels on a fast grid

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build --quiet` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureInactive`, `GlmOracle.NpmleGaussConvInactive`, `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive`, and `GlmOracle.AxiomAuditNpmleGaussConvInactive`. `lake env lean` on both audit files. The new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
A window-label penalty reads a fixed finite set `W` and is not given the active index. `WindowLabelPenalty` says that if two samples agree on `W`, the tested values agree, and the two indices are both in `W` or both outside `W`, then the penalties agree. The empty window is a same-value penalty, and conversely. Same-value penalties are window-label penalties for every `W`.

If `jStar ∉ W`, the active coordinate and every extracted zero outside `W` use the same keep-set, a function of the window and the tested value. At least `n − |W|` extracted zeros lie outside `W`. The in-window zeros are dropped from the upper bound. Freezing the window, the event is at most the shifted mass of the keep-set times the centered complement to that power. On `[-T, T]` the shifted convolved density is at most `convShiftRatio` times the centered density. The product `α(1−α)^m` is at most `1/m`. The tail of one shifted coordinate tends to `0`. The separation probability tends to `0` (`tendsto_measureReal_windowLabelPenalty_sep`). Coordinate values are not conditioned on a slab.

The hypothesis is essential. `fastCapPenalty` on `{jStar}` is a window-label penalty (`fastCapPenalty_windowLabel_singleton`), and `not_tendsto_measureReal_fastCapPenalty_sep` says its separation does not tend to `0`. If `jStar` misses `W`, the same fast-cap assigns different values to two outside indices and is not a window-label penalty (`fastCapPenalty_not_windowLabel_of_not_mem`). The global-maximum penalty reads a coordinate outside every fixed finite window (`indexEqFastPenalty_not_windowLabel`).

`windowFastPenalty` equals `1` when the index lies outside `W` and beats every absolute value on `W`, and equals `nScale * fastLevel + 1` otherwise. Indices in `W` receive the fast cap. For nonempty `W` it is not a same-value penalty (`windowFastPenalty_not_sameValue`), it is not index-equivariant (`windowFastPenalty_not_indexEquivariant`), and it exceeds every logarithmic cap (`windowFastPenalty_escapes_logCap`). Its separation probability tends to `0` when `jStar ∉ W` (`tendsto_measureReal_windowFastPenalty_sep`). The Dirac weight `windowFastWeight` on `fastCapGrid` has that posterior mean (`windowFast_mixturePenalty`, `windowFastPosterior_inactive_not_zeroExtract`). For nonempty `W` the penalty leaves every fixed finite grid (`windowFastPosterior_not_fixedGrid`).

### What is not proved
This obstruction does not transfer unconditionally centered `convSampleNpmle` without `ι`. It does not cover `jStar ∈ W`. A fast-grid posterior mean whose small rate sits at a data-dependent index not confined to any fixed finite label set, and which is not index-equivariant, is not shown to fail and is not shown to transfer the centered selector. A smallest-index tie-break on a window whose length tends to infinity is the natural next class. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: index-equivariant penalty on a fast grid

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake build --quiet` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureInactive`, `GlmOracle.NpmleGaussConvInactive`, `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive`, and `GlmOracle.AxiomAuditNpmleGaussConvInactive`. `lake env lean` on both audit files. The new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
An index-equivariant penalty may read every coordinate and is not given the active index. `IndexEquivariant` says `φ (x ∘ σ) j = φ x (σ j)`. Same-value penalties are equivariant. The oracle fast-cap is not (`fastCapPenalty_not_indexEquivariant`).

Swapping `jStar` with one extracted zero changes two coordinates of `designLaw`. Each shifted convolution density is at most `exp(λ_max |β|)` times the centered density, from the Laplace kernel bound and translation of the Gaussian integral. The product of the two ratios is at most `exp(2 λ_max |β jStar|)`. The separation event and the `n` swapped alternatives are pairwise disjoint, so for `n ≥ 1` the separation probability is at most that constant over `n`. It tends to `0` (`tendsto_measureReal_indexEquivariantPenalty_sep`). The Radon–Nikodym derivative is identified on measurable boxes. It is not Hewitt–Savage. The comparison is pointwise. Coordinate values are not conditioned on a slab.

`indexEqFastPenalty` equals `1` when its index is a global maximum of the absolute values and equals `nScale * fastLevel + 1` otherwise. It reads every coordinate. It is index-equivariant. It is not a same-value penalty (`indexEqFastPenalty_not_sameValue`) and it exceeds every logarithmic cap (`indexEqFastPenalty_escapes_logCap`). Its separation probability tends to `0` (`tendsto_measureReal_indexEqFastPenalty_sep`). The Dirac weight `indexEqFastWeight` on `fastCapGrid` has that posterior mean (`indexEqFast_mixturePenalty`, `indexEqFastPosterior_inactive_not_zeroExtract`). The penalty leaves every fixed finite grid (`indexEqFastPosterior_not_fixedGrid`).

### What is not proved
This obstruction does not transfer unconditionally centered `convSampleNpmle` without `ι`. A weight that reads other coordinates, is not index-equivariant, and is not given `jStar` is not shown to fail and is not shown to transfer the centered selector. A fixed finite window of labels is the natural next class. These theorems do not show that every non-equivariant weight fails, and they do not show that every measurable readout fails. A weight that hardcodes one constant index is the oracle fast-cap when that index is `jStar`. `LearnOracleSupport` is not imported. The argument does not recenter a nonzero coefficient and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. It does not integrate `exp((λ_max−λ_min)|x|)` and does not use `(H−L)²/(4n)<1`. The true-zero enumeration still recovers the weights. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: same-value penalty on a fast grid

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean`. `lake build --quiet` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureInactive` and `GlmOracle.NpmleGaussConvInactive`. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactive.lean` and `AxiomAuditNpmleGaussConvInactive.lean`. The new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
A penalty that is one function of the tested observation, and the same function at every index, does not recover inactive coordinates on a fast-growing grid. `SameValuePenalty` says `x j = x' k` implies `φ x j = φ x' k`. It does not read another coordinate and it does not use the index. The separation probability tends to `0` (`tendsto_measureReal_sameValuePenalty_sep`).

The keep-set is `K = {y | f y < nScale |y|}`. Independence gives the product of the shifted measure of `K` and the centered measure of `Kᶜ` to the power `n`. Split `K` into `K ∩ [-T, T]` and the rest. On the compact, `finiteLaplaceGaussMixture (z - μ) ≤ convShiftRatio * finiteLaplaceGaussMixture z`: the density is at most `(√(2πv))⁻¹` and the floor on `[-T, T]` is `convFloorConst * exp(-λ_max T)`. That comparison is an upper bound. The tail of the shifted coordinate tends to `0` (`tendsto_measureReal_coord_abs_gt`). For `α ∈ [0, 1]` and `n ≥ 1`, `α (1 - α)^n ≤ 1/n` (`mul_compl_pow_le_inv`). The limsup of the separation probability is at most the tail at every `T`, hence is `0`.

The oracle fast-cap penalty fails `SameValuePenalty` (`fastCapPenalty_not_sameValuePenalty`). The witness `fastOwnPenalty` equals `1` on `{|y| ≤ 1}` and `nScale * fastLevel + 1` outside, with `fastLevel A n = (n+1)² (A+1)`. It is not antitone (`fastOwnPenalty_not_antitone`). It exceeds every logarithmic cap (`fastOwnPenalty_escapes_logCap`). Its separation probability tends to `0` (`tendsto_measureReal_fastOwnPenalty_sep`). That penalty is the posterior mean of the Dirac weight `fastOwnWeight` on `fastCapGrid` (`fastOwn_mixturePenalty`, `fastOwnPosterior_inactive_not_zeroExtract`). The weight is a function of the tested observation. It is not given `jStar`. Separation tending to `0` does not transfer unconditionally centered `convSampleNpmle`.

### What is not proved
A weight that may read coordinates other than the tested index, and is still not given `jStar`, is not shown to fail and is not shown to transfer `convSampleNpmle`. An index-equivariant whole-sample weight is in that class. Hardcoding a constant index is the oracle fast-cap when that index is `jStar`, so the universal claim that every sample-dependent weight without a `jStar` parameter has separation tending to `0` is false. These theorems do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not condition coordinate values on a slab, does not recenter a nonzero coefficient, and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. The density comparison is the shifted convolved density against the centered convolved density on a compact. It is not `exp((λ_max−λ_min)|x|)`. `(H−L)²/(4n)<1` is not used. The true-zero enumeration still recovers the weights. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: posterior mean on a growing rate grid

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean` and `GlmOracle/NpmleGaussConvInactive.lean`. `lake build --quiet` EXIT=0 for `GlmOracle.NpmleGaussConvInactive` and `GlmOracle.AxiomAuditNpmleGaussConvInactive`. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactive.lean` and `AxiomAuditNpmleGaussConvInactive.lean`. The new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
The class of posterior means on a finite rate grid whose largest rate may depend on `n` is not one obstruction. The data-generating convolution has fastest rate `λ_max = s.max'`. Its density is at least `convFloorConst * exp(-λ_max |z|)`, so `[M+1, M+2]` has mass at least `convFloorConst * exp(-λ_max (M+2))` (`laplaceGaussMixtureLaw_tailInterval_ge`). Whenever `0 ≤ M n` and `M n + 2 ≤ log(n+1) / (2 λ_max)`, the centered slab probability to the power `n` tends to `0` (`tendsto_logSlab_pow`). Any penalty bounded by `nScale * M n` therefore covers the first `n` zero coordinates and excludes one nonzero coefficient with probability tending to `0` (`tendsto_measureReal_logCapPenalty_sep`). A posterior mean on a grid with `(grid n).max' ≤ nScale * M n` is such a penalty (`logCapPosterior_inactive_not_zeroExtract`). The bound uses `λ_max`, which is a smaller tail than the slowest rate. The slab is an upper estimate. The coordinate values are not conditioned on it. The penalty may depend on the true active index.

A penalty that is antitone at each `n`, including `mixturePenalty` of one weight vector shared by every coordinate on an `n`-dependent grid, remains the earlier magnitude comparison (`tendsto_measureReal_antitonePenalty_sep_param`, `growingSharedPosterior_inactive_not_zeroExtract`).

The opposite regime uses `fastLevel A n = (n+1)² (A+1)` with `A = ∫ |y| ∂ laplaceGaussMixtureLaw`. Markov's inequality bounds the centered tail, and Bernoulli's inequality sends the probability that all `n` zero coordinates lie in `[-fastLevel, fastLevel]` to `1`. A bounded interval does not carry the whole centered law (`laplaceGaussMixtureLaw_Icc_lt_one`), so one fixed nonzero coordinate exceeds `1/nScale` with probability `p ∈ (0,1)`. The penalty equal to `1` at that index and equal to `nScale * fastLevel + 1` elsewhere then has separation probability not tending to `0` (`not_tendsto_measureReal_fastCapPenalty_sep`). That penalty is the posterior mean of a Dirac weight on the grid `{1, nScale * fastLevel + 1}` (`fastCapGrid`, `fastCapWeight`, `fastCap_mixturePenalty`, `fastCapPosterior_inactive_not_zeroExtract`). The non-active value is unbounded in `n`, so the mean is not a posterior mean on any single fixed finite grid (`fastCapPosterior_not_fixedGrid`). The weight is given the true index `jStar`. It does not produce an `ι`-free readout and it does not discharge `selectionAgree`.

### What is not proved
No posterior mean whose weight is computed from the sample alone, without the true active index, is shown to recover inactive coordinates on a fast-growing grid, and none is shown to fail there. The range of caps between `c log n / λ_max` and `(n+1)² (E|Y|+1)` is not settled. The fast-cap escape is not a transfer of `convSampleNpmle` on an unconditionally centered sample. The theorems bound the event that the readout covers `ι '' Finset.range n` and excludes `jStar`. They do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not condition coordinate values on a slab, does not recenter a nonzero coefficient, and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. The true-zero enumeration still recovers the weights. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: growing-window leave-one-out maximum

### Gate
`LEAN_NUM_THREADS=1`, sole builder. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean` and `GlmOracle/NpmleGaussConvInactive.lean`. `lake build --quiet` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureInactive` and `GlmOracle.NpmleGaussConvInactive`. `lake env lean` EXIT=0 on `AxiomAuditLaplaceGaussMixtureInactive.lean` and `AxiomAuditNpmleGaussConvInactive.lean`. All 54 LeanWiki declarations and all 46 glm-oracle declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
No single real statistic dominates the leave-one-out maximum of `0, …, N n` at every `n` when `N n → ∞` (`growingHeadMax_not_looDominated`). The fixed-window domination hypothesis of `tendsto_measureReal_looSep_of_tight` is therefore uninhabited for this family. For each fixed length, `headMax N` changes when its spike is swapped outside the window (`headMax_not_swapInvariant_of`), and the leave-one-out values at `0` and at `N + 1` differ on the spike that is `1` at index `0` (`headMax_looThreshold_not_common_of`). A monotone swap-invariant score still fails if the score is allowed to depend on `n` (`tendsto_measureReal_looSep_param`); the window maximum is not in that class.

`LooWindowLower` says the leave-one-out score is at least every absolute coordinate in the window except the tested index. `headMax` satisfies it (`headMax_looWindowLower`). If `N n → ∞`, the initial segment eventually contains any fixed finite list of zero indices. The event that the value at `jStar` is strictly below `c` times `|x jStar|` is then contained in the event that those zeros lie strictly below the same multiple. That probability tends to `0` for every real factor `c` (`tendsto_measureReal_zeroMax_lt_scaled`, `tendsto_measureReal_growingLower_exclude`). The coordinate values are not conditioned on the slab used in the estimate.

The separation event for the score `|x j| ≤ looThreshold (headMax (N n))` is contained in that exclusion event at `c = 1` (`tendsto_measureReal_growingHeadMaxLoo_sep`). The same containment with factor `nScale` is the penalty test `nScale * |x j| ≤ looThreshold` (`tendsto_measureReal_growingHeadMaxPenalty_sep`). On a spike of height `|a| + 1`, the leave-one-out maximum exceeds `a` (`looHeadMax_gt_bound`). A posterior mean on a fixed finite rate grid never exceeds the largest rate, so this penalty is not such a mean (`headMaxLoo_not_mixturePenalty`).

glm-oracle aliases: `looSepParam_inactive_not_zeroExtract`, `growingHeadMax_not_tightDominated`, `growingHeadMax_not_swapInvariant`, `growingHeadMaxLoo_not_oneThreshold`, `growingHeadMaxLoo_inactive_not_zeroExtract`, `growingHeadMaxPenalty_inactive_not_zeroExtract`, `headMaxLoo_not_mixturePenalty`.

### What is not proved
No posterior mean on a finite rate grid whose largest rate may grow with `n` is shown to fail. That penalty is not forced to exceed the absolute values in a growing initial window, and it is not bounded by one fixed grid rate. The theorems bound the event that the readout covers `ι '' Finset.range n` and excludes `jStar`. They do not build an increasing enumeration of the inactive set, and they do not prove that an arbitrary enumeration fails `selectionAgree`. They do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not condition coordinate values on a slab, does not recenter a nonzero coefficient, and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. The true-zero enumeration still recovers the weights. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: tight-dominated leave-one-out scores and index-dependent posterior means

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean` and `GlmOracle/NpmleGaussConvInactive.lean`. `lake --quiet build` EXIT=0 for `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive` and `GlmOracle.AxiomAuditNpmleGaussConvInactive`. `lake env lean` EXIT=0 on both audit files. All 44 LeanWiki declarations and all 39 glm-oracle declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
A leave-one-out score `g` whose value at every index is at most a statistic `Φ x` (`LooDominated`) has separation probability tending to `0` whenever `Φ` is tight (`tendsto_measureReal_looSep_of_tight`). On the separation event every extracted zero satisfies `|x (ι i)| ≤ Φ x`. That event splits into `{N < Φ}` and the fixed slab `{|x (ι i)| ≤ N}`. Tightness makes the first probability small, and `measureReal_zeroCoords_in_slab_eq` makes the second a power of a slab probability strictly less than `1`. The coordinate values are not conditioned on the slab.

`headMax N` is the maximum of coordinates `0, …, N`. It is pointwise monotone. `headMax 0` is the coordinate itself, so swapping indices `0` and `1` changes it (`headMax_not_swapInvariant`). Its leave-one-out value is at most the same window of absolute coordinates, and that window is tight (`tendsto_measureReal_headMax_abs_gt`, `tendsto_measureReal_headMaxLoo_sep`). `signedGap` is the difference of the first two coordinates. It is neither monotone nor swap-invariant, and the leave-one-out difference is at most `|x 0|`, hence at most `headMax 1` of the absolute coordinates (`tendsto_measureReal_signedGap_sep`). Every score bounded by a constant is dominated by that constant, which is tight (`tendsto_measureReal_boundedLoo_sep`). `asymArctan` is `arctan(u 0) − arctan(u 1)`, at most `π`, and is neither monotone nor swap-invariant (`tendsto_measureReal_asymArctan_sep`). Each of these three scores assigns different thresholds to different indices.

A posterior mean on a fixed finite positive-rate grid never exceeds the largest rate (`mixturePenalty_le_max`): the numerator is at most `λ_max` times the denominator. If the weight may depend on the sample and on the index, `nScale |x (ι i)| ≤ mixturePenalty` still forces every covered zero into the slab of width `λ_max / nScale`, so the separation probability tends to `0` (`tendsto_measureReal_indexPenalty_sep`). `convSampleNpmle` of an arbitrary extraction is a probability weight, including a leave-one-out extraction (`looNpmlePenalty_inactive_not_zeroExtract`). `neighborSignWeight` is the point mass at `2` when the next coordinate is nonnegative and the point mass at `1` otherwise. On one sample the two indices produce posterior means `2` and `1`, so the map is not one shared penalty (`neighborSign_not_shared_penalty`, `neighborSign_inactive_not_zeroExtract`).

glm-oracle aliases: `headMaxLoo_inactive_not_zeroExtract`, `signedGap_inactive_not_zeroExtract`, `asymArctan_inactive_not_zeroExtract`, `headMaxLoo_not_oneThreshold`, `signedGapLoo_not_oneThreshold`, `asymArctanLoo_not_oneThreshold`, `mixturePenalty_le_max`, `tendsto_measureReal_indexPenalty_sep`, `looNpmlePenalty_inactive_not_zeroExtract`, `neighborSign_not_shared_penalty`, `neighborSign_inactive_not_zeroExtract`.

### What is not proved
No score whose leave-one-out value escapes every tight statistic is shown to fail. No penalty outside the posterior mean of a probability weight on a fixed finite rate grid is shown to fail. The theorems bound the event that the readout covers `ι '' Finset.range n` and excludes `jStar`. They do not build an increasing enumeration of the inactive set, and they do not prove that an arbitrary enumeration fails `selectionAgree`. They do not show that every measurable readout fails. `LearnOracleSupport` is not imported. The argument does not condition coordinate values on a slab, does not recenter a nonzero coefficient, and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. The true-zero enumeration still recovers the weights. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: shared antitone penalties and monotone leave-one-out scores

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LeanWikiLib/Probability/LaplaceGaussMixtureInactive.lean` and `GlmOracle/NpmleGaussConvInactive.lean`. `lake build` EXIT=0 for `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive` (7868 jobs) and `GlmOracle.AxiomAuditNpmleGaussConvInactive` (7878 jobs). `lake env lean` EXIT=0 on both audit files. All 25 LeanWiki declarations and all 28 glm-oracle declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
A penalty that depends on the sample but not on the coordinate, and that is antitone in the absolute value, cannot cover the first `n` zero coordinates and exclude one fixed nonzero coefficient except on an event of probability tending to `0` (`tendsto_measureReal_antitonePenalty_sep`). If `|y_active| ≤ |y_zero|`, the inactive inequality at the zero, and the active inequality at the nonzero coefficient, then antitonicity gives `n |y_zero| ≤ φ(|y_zero|) ≤ φ(|y_active|) < n |y_active| ≤ n |y_zero|`. The separation event is contained in the zero-max event. The values are not conditioned on a slab.

The posterior mean rate is such a penalty. For positive rates and a probability weight, `mixturePenalty s w` is antitone (`mixturePenalty_antitone`). The difference of the cross products is a double sum, and pairing `(λ, μ)` with `(μ, λ)` factors `(λ − μ)(exp(−λ δ) − exp(−μ δ))` with `δ ≥ 0`, which is nonpositive because `r ↦ exp(−r δ)` is antitone. Any map `x ↦ W x` from the sample to one probability weight therefore has separation probability tending to `0` (`mixturePenalty_inactive_not_zeroExtract`). A constant penalty is the common threshold already proved.

A leave-one-out score reads `g` on the absolute values with a zero written at the tested index (`LooAbsInput`). If `g` is pointwise monotone and invariant under swapping two coordinates, the same separation probability tends to `0` (`tendsto_measureReal_looSep`). The larger zero, with the active absolute value written into its slot, dominates the leave-one-out input of that zero. Swapping those two indices recovers the leave-one-out input of the active coordinate. `supArctan` is the supremum of `arctan` of the coordinates. The image lies in `(−π/2, π/2)`, so the supremum is a real number, the map is pointwise monotone, and a transposition of coordinates does not change it. On the spike that equals `1` at index `0` and `0` elsewhere, the leave-one-out score at `0` is `arctan 0` and at `1` is `arctan 1` (`supArctan_looThreshold_not_common`). This score is not one common threshold, and its separation probability tends to `0` (`tendsto_measureReal_supArctanLoo_sep`).

glm-oracle aliases: `antitonePenalty_inactive_not_zeroExtract`, `looScore_inactive_not_zeroExtract`, `supArctanLoo_inactive_not_zeroExtract`, `supArctanLoo_not_oneThreshold`, `mixturePenalty_antitone`, `mixturePenalty_inactive_not_zeroExtract`.

### What is not proved
No readout outside these two classes is shown to agree with `zeroExtract`. The theorems bound the event that the score covers `ι '' Finset.range n` and excludes `jStar`. They do not build an increasing enumeration of a leave-one-out inactive set, and they do not prove that such an enumeration fails `selectionAgree`. A single cutoff of an order statistic is already `tendsto_measureReal_thresholdSep`. A window maximum is not swap-invariant; that case, together with scores that are not monotone and a leave-one-out NPMLE weight on a fixed grid, is the next entry. `LearnOracleSupport` is not imported. The argument does not condition coordinate values on a slab, does not recenter a nonzero coefficient, and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. The true-zero enumeration still recovers the weights. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: a common threshold does not match the zero extraction

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake build` EXIT=0 for `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive` (7868 jobs) and `GlmOracle.AxiomAuditNpmleGaussConvInactive` (7878 jobs). `lake env lean` EXIT=0 on both audit files. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
Under `designLaw`, the probability that the first `n` zero coordinates all lie strictly below one fixed nonzero coordinate tends to `0` (`tendsto_measureReal_zeroMax_lt_active`). For any threshold `T` of the whole sample, the event that `thresholdInactive (T x)` contains `ι i` for every `i < n` and excludes `jStar` is contained in that comparison, so its probability tends to `0` (`tendsto_measureReal_thresholdSep`). Inactive means `|x j| ≤ T x`. That is the complement of `DataDrivenScales.putativeActiveSupport`.

The increasing enumeration `slabSel` of a slab reads only the observations and the threshold. On a strictly increasing zero list, and in the presence of one nonzero coefficient, it agrees with `zeroExtract` on the first `n` coordinates with probability tending to `0` (`tendsto_measureReal_slabSel_agrees`). Value agreement implies index agreement off the diagonal, and the diagonal of two distinct coordinates has measure `0` (`designLaw_diagonal_eq_zero`). The disagreement probability does not tend to `0` (`not_tendsto_measureReal_slabSel_disagreement`). The hypothesis of `tendsto_measureReal_convSampleNpmle_of_selectionAgree` is therefore false for `slabSel`.

The argument does not condition coordinate values on a slab, does not recenter a nonzero coefficient, and does not call `tendsto_measureReal_convSampleNpmle_of_pilot` at a nonzero coefficient. `LearnOracleSupport` is not imported. Its estimated inactive set is a common slab on a pilot whose noise is `√n ω_j` with law `gaussianReal 0 1`. That noise is not `designLaw`.

glm-oracle aliases: `zeroMax_lt_active_prob_tendsto_zero`, `commonThreshold_inactive_not_zeroExtract`, `slabEnum_agreement_prob_tendsto_zero`, `slabSel_disagreement_not_tendsto_zero`.

### What is not proved
No data-dependent rule that is not a common threshold is shown to agree with a zero enumeration. `sel = zeroExtract ι` agrees surely and uses the true support. A coordinatewise soft-threshold with one shared `(L, H, q)` is still one slab under the decision-slab bounds. The all-zero design is excluded: the identity readout is already the centered sample. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvInactive: shared weights from zero coordinates

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake build` EXIT=0 for `LeanWikiLib.AxiomAuditLaplaceGaussMixtureInactive` (7868 jobs) and `GlmOracle.AxiomAuditNpmleGaussConvInactive` (7878 jobs). `lake env lean` EXIT=0 on both audit files. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
The orthogonal design is the infinite product of `shiftedLaplaceGaussMixtureLaw (β j)`. The marginal at `j` is the centered convolution if and only if `β j = 0` (`design_marginal_eq_centered_iff`). If `ι` is injective and `β ∘ ι = 0`, the pushforward by `zeroExtract ι` is `iidReal` of the centered convolution (`designLaw_map_zeroExtract`). `tendsto_measureReal_convSampleNpmle_of_zeroCoords` is the centered consistency theorem transported along that pushforward, so `convSampleNpmle` on those coordinates converges in probability to the shared weights. The centered selector is not applied to a nonzero coefficient.

A slab is an obstruction. `thresholdCond t Q` is the conditional law of one centered observation given `{|y| ≤ t}`, and it is not `Q` (`thresholdCond_ne_centered`). The i.i.d. product of the conditional law is not the centered sample (`iidReal_thresholdCond_ne_centered`). For any fixed `t`, the probability that the first `m` extracted zero coordinates all lie in `{|y| ≤ t}` is `(Q slab)^m` and tends to `0` (`tendsto_measureReal_zeroCoords_in_slab`).

If a measurable map `sel n` agrees with `zeroExtract ι` on `Finset.range n` except on an event whose probability tends to `0`, the same selector converges (`tendsto_measureReal_convSampleNpmle_of_selectionAgree`). The empirical criterion reads only those `n` coordinates (`convSampleNpmle_congr_of_agreesOn`). The agreement hypothesis is not discharged for a threshold rule or for an estimated inactive set.

The weights enter the active soft-threshold as `mixturePenalty s w t = (∑ w_λ λ² exp(−λ t)) / (∑ w_λ λ exp(−λ t))`. On the probability simplex this map is Lipschitz in `ℓ¹` at each magnitude, with constant `mixturePenaltyLip` (`abs_mixturePenalty_sub`). The active pilot `Z` is a fixed real. `activeSoft_sub_le` bounds the soft-threshold gap by `mixturePenaltyLip * ℓ¹ / n`. `orthogonalMap_zero_iff_mixturePenalty` is `orthogonalMap = 0` if and only if `n |Z| ≤ mixturePenalty`, which is `orthogonalMap_eq_zero_iff`. `orthogonalMap_zero_iff_of_mixtureL1` is `support_stable_of_margin` for this penalty. When the true penalty's selection margin at `Z` is positive, the zero pattern of the NPMLE penalty agrees in probability (`activeZeroPattern_zeroCoord_close_in_probability`), and the soft-threshold value converges in probability (`activeSoft_zeroCoord_close_in_probability`).

glm-oracle aliases: `marginal_eq_centered_iff`, `design_eq_centered_iff`, `zeroCoord_ne_active`, `extract_blocks_centered_of_hit`, `zeroCoord_extract_is_centered`, `zeroCoord_npmle_close_in_probability`, `thresholdCond_ne_centered`, `threshold_sample_not_centered`, `zeroCoords_in_slab_prob_tendsto_zero`, `selection_agree_npmle_close_in_probability`, `mixturePenalty_eq_of_agree`, `orthogonalMap_eq_of_l1On`, `abs_mixturePenalty_sub`, `activeSoft_sub_le`, `activeSoft_zeroCoord_close_in_probability`, `orthogonalMap_zero_iff_mixturePenalty`, `orthogonalMap_zero_iff_of_mixtureL1`, `activeZeroPattern_zeroCoord_close_in_probability`.

### What is not proved
The enumeration `ι` is the true zero set. Agreement of a data-dependent inactive index set with `zeroExtract` is a hypothesis. A threshold that keeps coordinates inside a slab does not satisfy it. `LearnOracleSupport.orthogonalMap_support_iff_of_decisionSlab` accepts this penalty as its `lam` argument, but the slab inequalities `κ n t ≤ φ(t)` and `φ(2t) ≤ n t` are not proved for a general finite mixer, and that module's noise is `√n ω_j` with law `gaussianReal 0 1`, not `laplaceGaussMixtureLaw`. The active observation is not recentered. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvForeign: a wrong constant does not center one observation

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureForeign.lean`. `lake build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureForeign` and `GlmOracle.NpmleGaussConvForeign`. Axiom audits `AxiomAuditLaplaceGaussMixtureForeign` and `AxiomAuditNpmleGaussConvForeign` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
The Laplace kernel has characteristic integral `λ²/(λ²+t²)` (`integral_laplaceRateKernel_char`). A finite Laplace mixture has characteristic function the corresponding convex combination (`charFun_laplaceMixtureLaw`). The centered convolution's characteristic function is that factor times the Gaussian characteristic function, and it is never zero (`charFun_laplaceGaussMixtureLaw_ne_zero`).

Subtracting a constant `c` from the law at coefficient `μ` yields the convolution shifted by `μ − c`, which is the centered law if and only if `c = μ` (`map_sub_const_eq_centered_iff`). An independent pilot with law `R` restores the centered law of one observation if and only if `R` is the Dirac mass at `μ` (`map_sub_indepPilot_eq_centered_iff`). The forward direction cancels the nonvanishing characteristic function. The reverse direction is the known-location subtraction.

If a pilot converges in probability to `c`, possibly depending on the observation, the residual converges in distribution to the observation minus `c` (`tendstoInDistribution_sub_pilot`). The law of that limit is `shiftedLaplaceGaussMixtureLaw (μ − c)` (`map_obs_sub_const`), and it is centered if and only if `c = μ` (`map_obs_sub_const_eq_centered_iff`). When `c ≠ μ`, uniqueness of distributional limits says the residual does not converge in distribution to any random variable whose law is the centered convolution (`not_tendstoInDistribution_sub_pilot_centered`). The i.i.d. product of the wrong shift is not the i.i.d. product of the centered law (`iidReal_foreignPilot_limit_ne_centered`), so the centered selector's sampling measure is not this limit.

glm-oracle aliases: `indepPilot_restores_centered_iff`, `constPilot_eq_centered_iff`, `foreignPilot_tendstoInDistribution`, `foreignPilot_limit_law`, `foreignPilot_limit_eq_centered_iff`, `foreignPilot_not_tendstoInDistribution_centered`, `foreignPilot_blocks_centered_sample`.

### What is not proved
No construction places the single orthogonal observation on the centered law by a statistic of other coefficients, unless that statistic equals the coefficient. The theorem does not say that `convSampleNpmle` fails to converge under the wrong shift: the population maximizer of the shifted criterion is not compared. The centered consistency theorem is not instantiated at a nonzero coefficient. Inactive coordinates are replicates of coefficient `0`, not of this `β⁰_j`, and selecting them is not formalized. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path NpmleGaussConvSplit: split-sample location for one replicate

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureSplit.lean`. `lake build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureSplit` and `GlmOracle.NpmleGaussConvSplit`. Axiom audits `AxiomAuditLaplaceGaussMixtureSplit` and `AxiomAuditNpmleGaussConvSplit` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`splitPilot n` is the sample mean of coordinates `n, …, 2n−1` (`tailSample`). Changing a coordinate in `0, …, n−1` does not change it (`splitPilot_update_head`), and it is not equal to coordinate `0` (`not_splitPilot_eq_coord`). On the witness that puts `1` at coordinate `0` and `0` elsewhere, `heldOut 1` equals `1` while `centerByMean 1` equals `0` (`heldOut_ne_self_center`).

For `n > 0`, `splitPilot n x = 2 * sampleMean (2n) x − sampleMean n x`. The strong law along the subsequence `2n` gives almost-sure convergence to `0` under the centered law (`ae_tendsto_splitPilot_centered`) and to the coefficient under the shifted law (`ae_tendsto_splitPilot_shifted`). The pilot error tends to zero in probability (`tendsto_measureReal_splitPilot_away`). For `n > 0`, subtracting the coefficient first does not change the centered sample (`splitPilot_centerPilot`, `splitCenter_centerPilot`, `heldOut_centerPilot`).

One held-out residual is `(x 0 − μ) + (μ − splitPilot n x)`. Slutsky's theorem sends it in distribution to `x 0 − μ` (`tendstoInDistribution_heldOut_splitPilot`). The law of that limit is the centered convolution (`map_coord_sub_coeff`). `tendsto_measureReal_convSampleNpmle_of_splitPilot` applies the same finite-net argument as the sample-mean theorem to the held-out block after `splitCenter`. It does not call `tendsto_measureReal_convSampleNpmle_of_pilot`. The shift modulus remains `convEmp_shift_abs_sub`.

A single coordinate does not converge to the coefficient: the shifted law of the singleton `{μ}` is zero (`shiftedLaplaceGaussMixtureLaw_singleton_coeff`, `not_ae_const_coord_tendsto_coeff`). The product map that subtracts `μ′` from one coordinate of the `μ` sample is the convolution shifted by `μ − μ′` (`map_crossHeldOut_limit`). That law equals the centered law only if `μ = μ′`, so it does not when the coefficients differ (`crossHeldOut_limit_ne_centered`). The same Slutsky argument with the other sample's mean in place of `μ′` is `tendstoInDistribution_crossHeldOut`.

glm-oracle aliases: `splitPilot_ignores_heldOut`, `splitPilot_not_heldOut_coord`, `heldOut_ne_self_center`, `splitPilot_tendsto_zero`, `splitPilot_tendsto_coeff`, `splitPilot_error_in_probability`, `oneCoord_not_consistent_location`, `heldOut_limit_law_centered`, `heldOut_tendstoInDistribution_centered`, `crossHeldOut_limit_law_gap`, `crossHeldOut_limit_ne_centered`, `crossHeldOut_tendstoInDistribution_gap`, `splitCenter_npmle_close_in_probability`.

### What is not proved
The positive theorem uses two blocks of i.i.d. replicates of one coefficient. An orthogonal design with one observation per coefficient has no second block of `β⁰_j`. One coordinate of a different coefficient is not a consistent location for its own mean, and using that coefficient's sample mean shifts the residual law by the gap. A general theorem for an arbitrary pilot converging to a constant other than `μ` is not proved. The outer measure of every far maximizer is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-10 — Path infra/lean-ci-repair: delivery protocol + CI axiom audit

### Gate / permissions
GitHub CLI authenticated as Enterprise Managed User `leonardo-jofre_csld1` with scopes `repo`/`workflow`, but effective permissions on `ljofreflor/glm-oracle` and `ljofreflor/lean-wiki` are **pull-only** (`push=false`, `triage=false`). Issue creation fails with EMU unauthorized. Push/PR/label creation blocked until an account with write access to `ljofreflor/*` is authenticated (expected: personal `ljofreflor`).

### CI root cause (Actions run `48128533022`)
`lake build` succeeded. `ci/AuditAxioms.lean` failed elaborating mutable counters: unannotated `let mut … := 0` was inferred as `MessageData`, yielding `OfNat MessageData 0` / `HAdd MessageData ℕ MessageData`. Fix: explicit `Nat` annotations. Also refresh workflow/script from `origin/ci/lean-verification` onto current `main`, raise timeout to 180m, and pin `ci/lean-wiki-revision` to LeanWiki `8c757930562357eadc88327d559361d4ef72e317` (protocol + CI repair commit).

### AGENTS.md
Added permanent **Mandatory Research Delivery Protocol** (issue → branch → PR → remote CI → status update) without removing scientific objectives.

### Delivery status
Local branch `infra/lean-ci-repair` prepared. GitHub issue/PR deferred on auth blocker.

## 2026-12-10 — Path NpmleGaussConvLocation: sample-mean centering of one coefficient

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureLocation.lean`. `lake build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureLocation` and `GlmOracle.NpmleGaussConvLocation`. Axiom audits `AxiomAuditLaplaceGaussMixtureLocation` and `AxiomAuditNpmleGaussConvLocation` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
The Gaussian density `gaussianPDFReal 0 v` is Lipschitz, with constant `gaussPDFLip v = exp(-1/2) / (v √(2π))`, because `|t| exp(-t²/2)` is at most `exp(-1/2)`. The convolved mixture inherits the same constant (`finiteLaplaceGaussMixture_abs_sub`). On the slab `|z|, |z'| ≤ M`, `abs_convLog_location_le` bounds the log-density difference by `convLocConst v s hs M * |z - z'|`. The constant uses the exponential floor of the mixture, not the ratio `exp((λ_max−λ_min)|x|)`.

`sampleMean n` is the average of the first `n` coordinates. `centerByMean n` subtracts it. For `n > 0` this is unchanged by a prior subtraction of the true coefficient (`centerByMean_centerPilot`), and the first `n` residuals sum to `0` (`sum_range_centerByMean`). Under the centered law the sample mean converges almost surely to `0` (`ae_tendsto_sampleMean_centered`). Under the shifted law it converges almost surely to the coefficient (`ae_tendsto_sampleMean_shifted`).

`convEmp_shift_abs_sub` bounds the change in the empirical log-likelihood under a common shift of size at most `1`: the slab Lipschitz constant times that size, plus `(2 + 1/(M-1))` times the empirical truncated envelope at height `M-1`. On that modulus, `tendsto_measureReal_convSampleNpmle_of_sampleMean` says that i.i.d. replicates from one shifted pilot, centered by their sample mean, make `convSampleNpmle` converge in probability to the mixing weights. The centered half of the argument follows the finite-net strong law. It does not call `tendsto_measureReal_convSampleNpmle_of_pilot`. For `n > 0` the shifted probability equals the centered one because `centerByMean` absorbs the known coefficient.

One observation used as its own location sets that coordinate to `0` (`centerByMean_one_zero`). The pushforward is not the centered i.i.d. law (`not_map_centerByMean_one_eq_iid`), because the centered law is atomless. Centering a pilot at `(μ+μ')/2` restores the centered law if and only if `μ = μ'` (`center_at_pooledBarycenter_eq_centered_iff`). The average of the two sample means converges to that midpoint (`ae_tendsto_pooledSampleMean`) and, when the coefficients differ, does not converge to either one (`not_tendsto_pooledSampleMean_left`, `not_tendsto_pooledSampleMean_right`).

glm-oracle aliases: `convLog_location_lipschitz`, `empirical_shift_modulus`, `sampleMean_tendsto_zero`, `sampleMean_tendsto_coeff`, `centerByMean_sum_zero`, `one_observation_center_not_iid`, `center_at_pooled_barycenter_eq_centered_iff`, `pooled_barycenter_ne_left`, `pooled_barycenter_ne_right`, `pooledSampleMean_tendsto_barycenter`, `not_tendsto_pooledSampleMean_left`, `not_tendsto_pooledSampleMean_right`, `estimatedCenter_npmle_close_in_probability`.

### What is not proved
The positive theorem uses many replicates of one coefficient. It does not give a location for a single orthogonal coordinate. Centering that coordinate by itself is the `n = 1` obstruction above. Pooling another active coefficient is the barycenter obstruction above. A median is not formalized. The outer measure of every far maximizer of the estimated-centered criterion is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-09 — Path NpmleGaussConvShift: shifted orthogonal pilots

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureShift.lean`. `lake build` EXIT=0 for `LeanWikiLib.AxiomAuditLaplaceGaussMixtureShift` and `GlmOracle.AxiomAuditNpmleGaussConvShift` (building `NpmleGaussConvShift`). Axiom audits EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`laplaceGaussMixtureLaw` is even, so its barycenter is `0` (`integral_id_laplaceGaussMixtureLaw`). `shiftedLaplaceGaussMixtureLaw μ` is the pushforward by `y ↦ y + μ`. Its barycenter is `μ` (`integral_id_shiftedLaplaceGaussMixtureLaw`), and it equals the centered law if and only if `μ = 0` (`shiftedLaplaceGaussMixtureLaw_eq_center_iff`). It is Lebesgue measure with density `finiteLaplaceGaussMixture (· − μ)` (`shiftedLaplaceGaussMixtureLaw_eq_withDensity`). Subtracting `μ` restores the centered law (`shiftedLaplaceGaussMixtureLaw_map_sub`). Equal shifted laws therefore have the same coefficient, and the centered identification theorem gives the same weights (`shiftedLaplaceGaussMixtureLaw_injective`). A known location does not change weight identification from the translated density (`shiftedLaplaceGaussMixture_weight_unique`).

`shiftedConvPopLogLik` is the integral of `log (finiteLaplaceGaussMixture (· − μ))` against the shifted law. Translation reduces it to `convPopLogLik` (`shiftedConvPopLogLik_eq`). Gibbs' inequality and `ℓ¹` uniqueness transfer: `shiftedConvPopLogLik_le_of_wellSpecified`, `l1On_eq_zero_of_shiftedConvPopLogLik_eq`, `shiftedConvPopLogLik_eq_iff_l1On_eq_zero`.

`centerPilot μ` subtracts `μ` from each sample coordinate. The shifted empirical criterion is definitionally `convEmp` on that centered sample (`shiftedConvEmp_eq`). `convSampleNpmle` of the centered sample is an exact maximizer (`convSampleNpmle_isShiftedSampleMax`), the selected far event is measurable (`measurableSet_shiftedConvSampleNpmle_far`), and `tendsto_measureReal_convSampleNpmle_of_shift` sends its probability to `0` under i.i.d. sampling from the shifted law. The product of the translate, pushed by coordinatewise centering, is the centered product (`iidReal_map_centerPilot`). glm-oracle aliases: `centeredPilot_mean_zero`, `shiftedPilot_mean_eq_coeff`, `shiftedPilotLaw_eq_centered_iff`, `shiftedPilotLaw_eq_withDensity`, `shiftedPilot_weight_unique`, `shiftedPilotLaw_identifies`, `shiftedPopulationLogLik_le`, `shiftedPopulationMaximizer_l1_unique`, `shiftedPopLogLik_eq_iff`, `centeredNpmle_is_shifted_maximizer`, `shiftedSampleNpmle_close_in_probability`.

The unconvolved statement stays false: `popLogLik_lt_slow_of_gaussConv` still says the pure slow rate beats the true weight for `popLogLik` on `{1, 3}` with variance `100`.

### What is not proved
The centering location is the true coefficient. A sample-mean plug-in is not proved. Distinct nonzero coefficients are not one common shift, so the i.i.d. theorem does not pool them. The outer measure of every far maximizer of the shifted criterion is not transferred. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-09 — Path NpmleGaussConvGibbs: convolved Gibbs inequality and measurable selector

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussMixtureMeasurableArgmax.lean` and `GlmOracle/NpmleGaussConvGibbs.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussMixtureMeasurableArgmax` and `GlmOracle.NpmleGaussConvGibbs`. Axiom audits `AxiomAuditLaplaceGaussMixtureGibbs` and `AxiomAuditNpmleGaussConvGibbs` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`laplaceGaussMixtureLaw v s w` is the additive convolution of the finite Laplace mixture with `gaussianReal 0 v`. For `v ≠ 0` it equals Lebesgue measure with density `finiteLaplaceGaussMixture` (`laplaceGaussMixtureLaw_eq_withDensity`), that density integrates to `1`, and `|y|` is integrable. Gibbs' inequality `log t ≤ t − 1` gives `convPopLogLik_le_of_wellSpecified`. If the integrals agree, the continuous nonnegative gap vanishes, the convolved densities agree, and `finiteLaplaceGaussMixture_weight_unique` forces `l1On_eq_zero_of_convPopLogLik_eq`. The equivalence is `convPopLogLik_eq_iff_l1On_eq_zero`.

`convSampleNpmle` is the double limit used for `sampleNpmle`, with `laplaceGaussConv` in place of the Laplace kernel and `convEmp` in place of the unconvolved empirical average. `convSampleNpmle_isSampleMax` says it is an exact maximizer of the convolved empirical log-likelihood. `measurable_convSampleNpmle` and `measurableSet_convSampleNpmle_far` make the selected far event measurable. `tendsto_measureReal_convSampleNpmle_of_pilot` sends its probability to `0` under `laplaceGaussMixtureLaw`. `tendsto_measureReal_exists_farConvMax_of_pilot` is the outer measure of every far maximizer. glm-oracle aliases: `convPopulationLogLik_le`, `convPopulationMaximizer_l1_unique`, `convPopLogLik_eq_iff`, `convSampleMax_close_in_probability_of_pilot`, `convSampleNpmle_is_maximizer`, `measurable_convSampleNpmle`, `measurable_convSampleNpmle_far`, `convSampleNpmle_close_in_probability`, `convSampleNpmle_close_in_probability_of_pilot`.

The unconvolved statement stays false: `popLogLik_lt_slow_of_gaussConv` still says the pure slow rate beats the true weight for `popLogLik` on `{1, 3}` with variance `100`.

### What is not proved
The observations in this theorem are i.i.d. draws from the centered convolution. An orthogonal coefficient pilot is that law only at a zero coefficient. Active coefficients shift the convolution. The likelihood of the rate weights in those pilots is not formalized. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-09 — Path NpmleGaussConvMisspec: unconvolved criterion under Gaussian convolution

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceGaussianConvolutionMisspec.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceGaussianConvolutionMisspec` and `GlmOracle.NpmleGaussConvMisspec`. Axiom audits `AxiomAuditLaplaceGaussianConvolutionMisspec` and `AxiomAuditNpmleGaussConvMisspec` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
The population criterion maximized by `sampleNpmle` is the integral of `log` of the unconvolved Laplace mixture density. On the grid `{1, 3}`, let `w*` put mass `1/2` on each rate and let `w_slow` put mass `1` on rate `1`. Let `Q` be the additive convolution of `laplaceMixtureLaw` at `w*` with `gaussianReal 0 (100 : ℝ≥0)`. `popLogLik_lt_slow_of_gaussConv` says `popLogLik Q w* < popLogLik Q w_slow`. `not_popLogLik_unique_maximizer_of_gaussConv` adds that both weights are probability weights and `0 < l1On`. The true mixing weight is therefore not a maximizer of this criterion, and `tendsto_measureReal_sampleNpmle_far` does not apply at `w*`.

The gap is an integral of `log(2 / (1 + 3 exp(-2|y|)))`. On the product event `|x| ≤ 1` and `|z| ≥ 3` the observation satisfies `|x+z| ≥ 2`, so the log ratio is at least `3/5`. Off that event it is at least `-log 2 > -7/10`. The Laplace tail on `{|y| > 1}` is `(1/2)(exp(-1)+exp(-3)) < 8/35`, and the Gaussian center on `(-3, 3)` is strictly less than `6/25`, so the product probability is large enough that the piecewise lower bound has positive integral. glm-oracle aliases: `slowRate_beats_trueWeight_under_gaussConv`, `not_unique_popLogLik_maximizer_under_gaussConv`.

### What is not proved
Uniqueness of a maximizer of the unconvolved criterion, at some other weight, is not proved. `finiteLaplaceGaussMixture_weight_unique` is not used, because `sampleNpmle` does not maximize the convolved density. A Gibbs theorem for `∫ log(finiteLaplaceGaussMixture v s w)` under that convolved law is not proved. A measurable selector for the convolved empirical log-likelihood is not proved. Full NPMLE consistency for an arbitrary mixing measure is not proved. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-09 — Path NpmleMeasurableSelector: measurable sample NPMLE

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceMixtureMeasurableArgmax.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceMixtureMeasurableArgmax` and `GlmOracle.NpmleMeasurableSelector`. Axiom audits `AxiomAuditLaplaceMixtureMeasurableArgmax` and `AxiomAuditNpmleMeasurableSelector` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`sampleNpmle` selects one maximizer of the empirical log-likelihood on a nonempty positive-rate grid. The construction is a double limit. For each penalty level `m`, `gridG = gridL - (1/(m+1)) gridQ` with `gridQ = ∑ wᵢ²` is strictly concave on the probability simplex, so it has a unique maximizer. On the finite `ℓ¹` net of level `N+1`, the lexicographically least score-maximizer is exactly one index, and the corresponding weight is a finite sum of measurable score comparisons. As `N → ∞` that net argmax converges in `ℓ¹` to the penalized maximizer, because the criterion is Lipschitz in `ℓ¹` with constant `slabLip + 2/(m+1)` and the mesh is `2(card-1)/(N+1)`. The truncation term in the slab bound is zero: every sample coordinate is bounded by the sample absolute sum. As `m → ∞` the penalized maximizer converges to the unique minimizer of `gridQ` on the set of unpenalized maximizers. That set is convex, sequentially closed, and compact. `sampleNpmle_isSampleMax` says the limit is an exact `IsSampleMax`.

`measurable_sampleNpmle` makes each coordinate measurable. `measurableSet_sampleNpmle_far` makes `{ε ≤ ℓ¹(sampleNpmle, w*)}` measurable. That event is contained in the set of samples that admit some far maximizer, so `tendsto_measureReal_sampleNpmle_far` squeezes its probability to `0` against the existing outer-measure theorem, whenever the population maximizer is unique in `ℓ¹`. `tendsto_measureReal_sampleNpmle_far_of_wellSpecified` instantiates the marginal as `laplaceMixtureLaw s wstar` and uses the Gibbs uniqueness theorem. glm-oracle aliases: `sampleNpmle_is_maximizer`, `measurable_sampleNpmle`, `measurable_sampleNpmle_far`, `sampleNpmle_close_in_probability`, `sampleNpmle_close_in_probability_of_wellSpecified`.

### What is not proved
The set of all far maximizers is still controlled only by outer measure. Uniqueness of the population maximizer remains a hypothesis when the marginal is not the finite mixture. In particular it is not proved for the Gaussian convolution of that mixture. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-09 — Path NpmlePopulationUnique: well-specified Gibbs uniqueness

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `LaplaceMixturePopulationGibbs.lean` and `LaplaceGaussianConvolutionTail.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.LaplaceMixturePopulationGibbs`, `LaplaceGaussianConvolutionTail`, `GlmOracle.NpmlePopulationUnique`, and `GlmOracle.NpmleGaussConv`. Axiom audits `AxiomAuditLaplaceMixturePopulationGibbs`, `AxiomAuditNpmlePopulationUnique`, `AxiomAuditLaplaceGaussianConvolutionTail`, and `AxiomAuditNpmleGaussConv` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`laplaceMixtureLaw` is Lebesgue measure with density `finiteLaplaceMixtureDensity`. For `λ > 0`, `integral_laplaceRateKernel_eq_one` says the Laplace kernel integrates to `1`. A probability weight on a nonempty positive-rate grid has the same property (`integral_finiteLaplaceMixtureDensity_eq_one`), so the law is a probability measure (`isProbabilityMeasure_laplaceMixtureLaw`) and `|y|` is integrable under it (`integrable_abs_laplaceMixtureLaw`).

Gibbs' inequality `log t ≤ t − 1` gives `popLogLik_le_of_wellSpecified`: under the true mixture, every other probability weight has smaller or equal population log-likelihood. If the values are equal, the continuous nonnegative gap integrates to `0`, hence vanishes, hence the densities agree. `finiteLaplaceMixtureDensity_weight_unique` then forces the weights to agree on the grid, so `l1On_eq_zero_of_popLogLik_eq`. The converse is `popLogLik_eq_of_l1On_eq_zero`, and the two directions are `popLogLik_eq_iff_l1On_eq_zero`.

`tendsto_measureReal_exists_farSampleMax_of_wellSpecified` supplies those two facts to `tendsto_measureReal_exists_farSampleMax`. On the well-specified i.i.d. model, the outer measure of samples that admit a maximizer at `ℓ¹` distance at least `ε` tends to `0`. glm-oracle aliases: `populationLogLik_le`, `populationMaximizer_l1_unique`, `popLogLik_eq_iff`, `sampleMax_close_in_probability_of_wellSpecified`.

`tendsto_scaled_gaussMixture_above` is the mixture form of the convolved tail: above the slowest rate, a nonnegative mixer with positive mass there sends the scaled Gaussian convolution to `+∞`. The alias is `scaled_gaussMixture_diverges_above_slowest`. The comparison is the slowest atom, which diverges, against the remaining nonnegative summands.

### What is not proved
The general consistency theorem still takes uniqueness as a hypothesis when the marginal is not the finite mixture. The well-specified theorem controls an outer measure and does not build a measurable argmax. Full NPMLE consistency for an arbitrary mixing measure is not proved. Uniqueness of the EM fixed point is not claimed. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. The goal stays open. No commit.

## 2026-12-09 — Path NpmleSampleConsistency: finite-net strong law and argmax transfer

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` EXIT=0 on `SimplexL1Net.lean`, `LaplaceMixtureUniformLLN.lean`, `LaplaceGaussianConvolutionTail.lean`, `GlmOracle/NpmleSampleConsistency.lean`, and `GlmOracle/NpmleGaussConv.lean`. `lake --old build` EXIT=0 for `LeanWikiLib.Probability.SimplexL1Net`, `LaplaceMixtureUniformLLN`, `LaplaceGaussianConvolutionTail`, `GlmOracle.NpmleSampleConsistency`, and `GlmOracle.NpmleGaussConv`. Axiom audits `AxiomAuditLaplaceMixtureUniformLLN`, `AxiomAuditLaplaceGaussianConvolutionTail`, `AxiomAuditNpmleSampleConsistency`, and `AxiomAuditNpmleGaussConv` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.

### What was proved
`exists_simplexNet_l1` places every probability weight within `2 (card ι − 1) / N` in `ℓ¹` of a finite net. `ae_tendsto_iid_average` is Mathlib's strong law on `Measure.infinitePi`. Specializing it gives `ae_tendsto_empiricalLog` at each fixed weight and `ae_tendsto_empiricalTrunc` for the truncated envelope. `tendsto_popTrunc_zero` sends the population integral of that envelope to `0` by dominated convergence; the dominant is `logEnvelope`, of order `λ_max |y|`. `abs_popLogLik_sub_le` is the same modulus for the population criterion. `exists_popLogLik_gap` turns uniqueness of a population maximizer into a quantitative drop off every `ℓ¹` ball. `sampleMax_l1_lt_of_uniformDev` pulls every sample maximizer inside that ball once the empirical criterion is uniformly close to the population criterion. `tendsto_measureReal_exists_farSampleMax` packages these facts: on the canonical i.i.d. model, the outer measure of the set of samples that admit a maximizer at `ℓ¹` distance at least `ε` from the unique population maximizer tends to `0`. glm-oracle aliases are `simplex_l1_net`, `empiricalLog_slln`, `empiricalTrunc_slln`, `popLogLik_gap_of_unique`, and `sampleMax_close_in_probability`.

`tendsto_scaled_conv_above` is the single-component convolved tail above the rate. The alias is `scaled_gaussConv_diverges_above_rate`.

### What is not proved
Uniqueness of the population maximizer. The consistency theorem assumes a maximizer `w*` such that equal population log-likelihoods force `ℓ¹` distance `0`. A well-specified Gibbs or KL argument that produces that uniqueness is not formalized. The bad set is controlled by outer measure, so the theorem does not build a measurable argmax selector. The ratio `exp((λ_max−λ_min)|x|)` is not used. `(H−L)²/(4n)<1` is not used. Divergence of a convolved mixture above its slowest rate is not formalized. The goal stays open. No commit.

## 2026-12-09 — Path NpmleGaussConv: equicontinuity modulus and Gaussian-convolution identification

### Gate
`LEAN_NUM_THREADS=1`, sole builder, no Temp lake log. `lake env lean` of `LaplaceGaussianConvolution.lean` EXIT=0. `lake --old build` of `LeanWikiLib.Probability.LaplaceGaussianConvolution` and `LaplaceMixtureEquicontinuity` EXIT=0. Axiom audits `AxiomAuditLaplaceGaussianConvolution` and `AxiomAuditLaplaceMixtureEquicontinuity` EXIT=0. Every audited declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`. `lake env lean` and `lake --old build` of `GlmOracle.NpmleGaussConv` EXIT=0.

### What was proved
The non-integrable component-density ratio is not used. On a finite positive-rate grid, `empiricalLogAvg_abs_sub_le` bounds the oscillation of the empirical average log-likelihood by `equicontinuityConst(s,M) · ℓ¹(w,w')` for samples inside `|x| ≤ M`, plus the average of `logEnvelope` off that slab. The envelope is of order `λ_max |x|`.

The orthogonal pilot kernel is the Laplace density convolved with `N(0,v)`, `v ≠ 0`. `finiteLaplaceGaussMixture_weight_unique` and `finiteLaplaceGauss_weight_unique_support` recover the weights from that convolved density. `tendsto_scaled_conv_below` and `tendsto_scaled_conv_at` are the exponential-tail limits below and at a component rate. glm-oracle aliases live in `NpmleGaussConv.lean`.

### What is not proved
Convergence in probability of a sample NPMLE. The modulus above is deterministic. A uniform law still needs a finite ℓ¹ net of the probability simplex, the strong law at the net, and the strong law for the truncated envelope, then the transfer from a unique population maximizer to every sample maximizer. The ratio `exp((λ_max−λ_min)|x|)` remains unusable as a majorant once `λ_max ≥ 2 λ_min`. Divergence of the convolved tail above the component rate is not formalized. The goal stays open. No commit.

## 2026-12-09 — Authentic two-point marginal MAP rates (analytical)

Full proof in `research/authentic-marginal-map-proof.md`. Not Lean-verified.

The marginal MAP of \((\eta,H)\) for \(\pi_{\eta,H}=\eta\delta_L+(1-\eta)\delta_H\), with log-hyperprior \(\log\eta+\log(1-\eta)-2\log(1+H)\), is well posed. A polynomial grid produces a Borel 1-approximate selector. Under fixed support size \(s\), \(\beta_{\min}\ge b_0>0\), bounded signals, and \(n^\alpha\le p\le n\), every 1-approximate maximizer satisfies
\(P(\hat H>\sqrt n\, p^{1/4}(\log n)^{-1})\to 1\),
\(P(\hat\eta<C_s\sqrt{(\log n)/p})\to 1\),
\(\log(1+\hat H)=O_p(\log n)\), and \(-\log\hat\eta=O_p(\log n)\).
The requested thresholds \(\sqrt n\, p^{1/8}\) and \(p^{-7/16}\) follow. The comparison point \((1/n,n)\) is a witness, not the estimator. This is not an NPMLE and not an EM fixed point.

## 2026-12-09 — Path NpmleFiniteMixture: population identification of an arbitrary finite mixer

### Gate / RAM
`LEAN_NUM_THREADS=1` sole builder. No stdout redirected to a Temp lake log. Free disk stayed near 6.2 GB. `lake env lean` EXIT=0 on the LeanWiki module and on `GlmOracle/NpmleFiniteMixture.lean`. `lake --old build` of both `:olean` targets EXIT=0. Both axiom audits EXIT=0.

### Scientific target
Advance full NPMLE consistency for an arbitrary mixing law. Do not force `(H−L)²/(4n) < 1`. The finite-grid geometry in `MixtureNPMLE.lean` already gives a maximizer and a unique fitted mixture vector on a known grid. It does not identify the weights of an arbitrary finite Laplace-rate mixer, and it is not a consistency theorem.

### Argument
A linear combination of real exponentials `exp(-λ t)` with distinct rates that vanishes for every `t ≥ 0` has every coefficient zero: factor out the slowest decay and pass to the limit. The marginal density `∑ w_λ (λ/2) exp(-λ |y|)` is that combination on the positive ray, and `λ/2 ≠ 0` when `λ > 0`, so the weights on a fixed finite grid are unique. Extending both weights by zero off their supports puts two different finite supports on their union, so the mixers agree as functions. The same dominant-term limit reads the slowest rate: scaling by `exp(α t)` tends to `0` below it, to `w_λ λ/2` at it, and to `+∞` above it when every weight is nonnegative and that atom has positive mass.

### New declarations
LeanWiki `LaplaceMixtureIdentifiability.lean`: `expCoeff_eq_zero`, `finiteLaplaceMixtureDensity_weight_unique`, `finiteLaplaceMixture_weight_unique_support`, `tendsto_scaled_below_slowest`, `tendsto_scaled_slowest_rate`, `tendsto_scaled_above_slowest`.

glm-oracle `NpmleFiniteMixture.lean`: `arbitraryFiniteLaplaceMixer_identified`, `fixedGrid_weights_identified`, `scaled_density_vanishes_below_slowest`, `slowest_rate_mass_from_tail`, `scaled_density_diverges_above_slowest`.

### Compile / audit
- `lake env lean LeanWikiLib/Probability/LaplaceMixtureIdentifiability.lean` — **EXIT=0**
- `lake --old build LeanWikiLib.Probability.LaplaceMixtureIdentifiability:olean` — **EXIT=0**
- `lake env lean LeanWikiLib/AxiomAuditLaplaceMixtureIdentifiability.lean` — **EXIT=0**
- `lake env lean GlmOracle/NpmleFiniteMixture.lean` — **EXIT=0**
- `lake --old build GlmOracle.NpmleFiniteMixture:olean` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditNpmleFiniteMixture.lean` — **EXIT=0**

### Axioms
All six LeanWiki declarations in the audit, and all five glm-oracle aliases: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. This is population identification of the coefficient-level Laplace mixture, not convergence in probability of a sample NPMLE. The natural Lipschitz ratio of component densities is `exp((λ_max−λ_min)|x|)`, which is not integrable under a Laplace component of rate `λ_min` once `λ_max ≥ 2 λ_min`, so that majorant does not yield a uniform law of large numbers on every finite grid. The orthogonal pilot is a Gaussian convolution of this marginal and is not the kernel identified here. Uniqueness of the EM fixed point is not claimed. `(H−L)²/(4n)` still exceeds `1` for large `p`. No commit.

## 2026-12-09 — Path KL / refined majorant / joint bridge / authentic CF

### Gate / RAM
`LEAN_NUM_THREADS=1`. LeanWiki builds only this path (no large glm rebuild). Disk adequate for targeted `lake env lean`.

### Scientific target
Close two-point `g=KL` and refined majorant identities; connect to intrinsic threshold; prepare joint `Fin s` normality and authentic marginal learning (constructive, not impossibility).

### LeanWiki closures (committed)
- `ActivationCostTwoPoint`: `g=KL`, Bregman, `ρ'=w`, `g'=tVar`, `g≥0`, strict positivity (`L≠H`), refined majorant `M(t|s)=w(s)t+g(s)1_{t>0}` — commit `d649027`.
- `RefinedMajorantThreshold`: frozen-contact hard/soft map, positive-update beat-zero, `magnitudeStep` interface — commit `dd07643`.
- `FinMaxToEuclidean`: `‖v‖₂ ≤ √s·ε` under coordinate abs bounds — commit `c7d9b1e`.
- `LaplaceGaussianCF`: algebraic `√n` cosine-moment factorization for two-point hierarchical null — commit `362a900`.

### Axioms
Audited ActivationCost + RefinedMajorant: `{propext, Classical.choice, Quot.sound}` only.

### glm-oracle JointActiveL2 (committed `bd05ddf`)
Deterministic `√n ‖v‖₂ ≤ √s δ` from coordinate `√n |v_j| ≤ δ`. Ready to attach to existing uniform active gap events; multivariate Slutsky/stopping still open.

### Remaining
In-prob joint packaging + stopping; authentic `J_n` rates; recalibrated two-step support lock; entropic transfer; nonparametric existence.

### Classification
Calibrated active-`B̂` results remain **calibrated-prior oracle**, not NPMLE. Authentic marginal MAP still open.

## 2026-12-09 — Path LearnOracleAdaptiveLimit: Borel orbit and adaptive coordinate CLT

### Gate / RAM
`LEAN_NUM_THREADS=1` sole builder. No stdout redirected to a Temp lake log. `lake env lean GlmOracle/LearnOracleAdaptiveLimit.lean` EXIT=0. `lake --old --quiet --log-level=error build GlmOracle.LearnOracleAdaptiveLimit:olean --fail-fast` EXIT=0. `lake env lean GlmOracle/AxiomAuditLearnOracleAdaptiveLimit.lean` EXIT=0.

### Scientific target
Prove Borel measurability of `emAdaptiveIter` and `learnHyperActiveCertificate` along the orbit, then `√n (β^{(m)}_j − β⁰_j) →_d N(0,1)`. Reuse the frozen Slutsky pattern. Do not force `(H−L)²/(4n) < 1`. Do not put inactive `φ(0)` in the selection-margin ball of `φ(|Z|)`.

### Argument
`putativeActiveSupport` is a finite filter. On each piece the active minimum is a minimum of absolute coordinates, and `(L,H,q)` are the Borel maps `B̂/2`, `largeH`, and `defaultQ`. Rebuilding the certificate from `β^{(m)}` and soft-thresholding the original pilot preserves that Borel structure, so both the certificate and the orbit are measurable functions of the noise. `√n ω_j` is exactly `N(0,1)`. The already proved gap tends to `0` in probability. The Lipschitz-integral characterization of weak convergence is applied on the pushforwards, which live on `ℝ`. The argument does not use independence of the shrinkage and `ω_j`.

### New declarations (`GlmOracle/LearnOracleAdaptiveLimit.lean`)
- `measurable_learnHyperActiveCertificate` / `measurable_learnHyperActiveCertificate_along`
- `measurable_emAdaptiveIter` / `measurable_emAdaptiveIter_along`
- `scaledAdaptiveCoefError` / `measurable_scaledAdaptiveCoefError`
- `tendsto_measureReal_active_emAdaptive_sqrt_gap_ge_of_betaMin_floor`
- `tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_of_betaMin_floor`
- `tendstoInDistribution_active_emAdaptive_sqrt_error_stdNormal_fixedIter_of_betaMin_floor`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleAdaptiveLimit.lean` — **EXIT=0**
- `lake --old build GlmOracle.LearnOracleAdaptiveLimit:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditLearnOracleAdaptiveLimit.lean` — **EXIT=0**

### Axioms
All 9 declarations in `AxiomAuditLearnOracleAdaptiveLimit.lean`: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. Uniqueness of the fixed point is not claimed. Full NPMLE remains open. `(H−L)²/(4n)` still exceeds `1` for large `p`. `βmin ≥ 4t` alone does not send `φ/√n` to `0`. The null model does not have the inactive divergence. No commit.

## 2026-12-09 — Path LearnOracleAdaptive: relearned `(L,H,q)` without a global contraction

### Gate / RAM
`LEAN_NUM_THREADS=1` sole builder. No stdout redirected to a Temp lake log. `lake env lean GlmOracle/LearnOracleAdaptive.lean` EXIT=0. `lake --old --quiet --log-level=error build GlmOracle.LearnOracleAdaptive:olean --fail-fast` EXIT=0. `lake env lean GlmOracle/AxiomAuditLearnOracleAdaptive.lean` EXIT=0.

### Scientific target
Rebuild `learnHyperActiveCertificate` from `β^{(k)}` and soft-threshold the original pilot `Z`. Do not force `(H−L)²/(4n) < 1`. Do not put inactive `φ(0)` in the selection-margin ball of `φ(|Z|)`.

### Argument
`learnedWeight_meets_true_of_scalesFromPilotsActive` holds for every pilot, so every rebuilt mixer satisfies `κ n t ≤ φ(t)` and `φ(2t) ≤ n t`. Those bounds are the decision slab. `largeH` still forces `H − L > κ n t`, hence `(H−L)²/(4n) > κ²(1+δ) log(max(p,2))/2`. Once `p → ∞` the ratio exceeds `1` for every adaptive iterate.

Under `βmin ≥ 4t` and `|ω| ≤ t`, inactive coordinates stay at most `t` and are zero from step 1, and active magnitudes stay at least `2t`. The true support is recovered at every finite step, in probability and uniformly in the iteration. The slab alone leaves `φ/√n` of order `√(log p)`. If also `βmin ≥ b0 > 0` and `t ≤ b0/4`, a simultaneous induction keeps every active magnitude at least `b0/2`. The putative active set is then the true support, the rebuilt target is at most `2 n t²/b0`, and `φ/√n ≤ 4(1+δ) log(max(p,2))/(b0 √n)`. On the active branch, `√n |β^{(k+1)} − Z| = φ/√n`, and `|√n(β^{(k)} − β⁰) − √n ω|` equals `√n |β^{(k)} − Z|`. Both tend to `0` in probability when `n → ∞` and `log(max(p,2))/√n → 0`. Inactive coordinates stay in `[0, t]`, so antitonicity and the `b0/2` floor give `φ ≥ κ n (b0/2)`. Divided by `√(n log(max(p,2)))` this tends to infinity in probability. For `p ≥ 2` the denominator is `√(n log p)`.

### New declarations (`GlmOracle/LearnOracleAdaptive.lean`)
- `learnHyperActiveCertificate_weight_ge_univ` / `_weight_le_two_scale`
- `learnHyperActiveCertificate_gap_sq_div_four_n_gt` / `eventually_learnHyperActive_gap_gt_one` / `eventually_emAdaptive_gap_gt_one`
- `adaptiveWeight` / `emAdaptiveStep` / `emAdaptiveIter`
- `emAdaptiveIter_support_iff` / `trueSupport_betaMin_emAdaptive_of_pilotError` / `tendsto_prob_trueSupport_emAdaptive_betaMin_iid`
- `emAdaptiveIter_active_abs_ge_half` / `emAdaptiveIter_active_weight_div_sqrt_le_envelope`
- `emAdaptiveIter_abs_sub_pilot` / `emAdaptiveIter_sqrt_noise_gap_eq` / `emAdaptiveIter_active_sqrt_sub_pilot_le_envelope`
- `tendsto_prob_active_emAdaptive_weight_div_sqrt_zero_of_betaMin_floor`
- `tendsto_prob_active_emAdaptive_sqrt_sub_pilot_zero_of_betaMin_floor`
- `tendsto_prob_active_emAdaptive_sqrt_error_sub_noise_zero_of_betaMin_floor`
- `emAdaptiveIter_inactive_weight_div_inactiveRateDenom_ge`
- `tendsto_prob_inactive_emAdaptive_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleAdaptive.lean` — **EXIT=0**
- `lake --old build GlmOracle.LearnOracleAdaptive:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditLearnOracleAdaptive.lean` — **EXIT=0**

### Axioms
All 28 declarations in `AxiomAuditLearnOracleAdaptive.lean`: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. Uniqueness of the fixed point is not claimed. The adaptive orbit is not yet shown to be Borel, so the distributional limit is not claimed. Full NPMLE remains open. `βmin ≥ 4t` alone does not send `φ/√n` to `0`. The null model does not have the inactive divergence. No commit.


## 2026-12-09 — Path LearnOracleSupport: inactive rate

### Gate / RAM
`LEAN_NUM_THREADS=1` sole builder. No stdout redirected to a Temp lake log. `lake env lean GlmOracle/LearnOracleSupport.lean` EXIT=0. `lake --old --quiet --log-level=error build GlmOracle.LearnOracleSupport:olean --fail-fast` EXIT=0. `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` EXIT=0.

### Scientific target
Prove `min_{j∉S} λ̂ / √(n log p) →_p ∞` for the frozen active-`B̂` certificate already used for active support and the coordinate CLT. Do not re-estimate `(L,H,q)` from `β^{(k)}`. Do not put inactive `φ(0)` back into the selection-margin ball of `φ(|Z|)`.

### Argument
`scalesFromPilotsActive` sets `A = κ n max(t, pilotMax(Z))`. On `|ω| ≤ t` and `βmin ≥ b0 > t`, an active coordinate keeps the floor at least `b0 − t`. The certificate gives `φ(t) ≥ A`. Inactive coordinates of every frozen iterate stay in `[0, t]`: the initial pilot is at most `t`, and each later step is `0` because the weight exceeds `n|Z|`. Antitonicity yields `φ ≥ κ n (b0 − t)`. Dividing by `√(n log(max(p,2)))` produces a multiple of `√(n / log(max(p,2)))`, which tends to infinity when `n → ∞` and `log(max(p,2)) = o(√n)`. For `p ≥ 2` the denominator is `√(n log p)`. The universal slab `κ n t` is only the constant `κ √(2(1+δ))` after the same division, and the null model collapses the floor to `t`.

### New declarations (`GlmOracle/LearnOracleSupport.lean`)
- `inactiveRateDenom` / `inactiveRateDenom_pos` / `inactiveRateDenom_eq_sqrt_n_log`
- `emIterate_inactive_weight_div_inactiveRateDenom_ge`
- `tendsto_prob_inactive_emIter_weight_div_inactiveRateDenom_atTop_of_betaMin_floor`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `lake --old build GlmOracle.LearnOracleSupport:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms
All 87 declarations in `AxiomAuditLearnOracleSupport.lean`: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. Uniqueness of the monotone fixed point is not claimed. No random fixed point is defined off the pilot-error event. Re-estimating `(L,H,q)` from `β^{(k)}` and full NPMLE remain open. The null model does not have this inactive divergence. No commit.


## 2026-12-09 — Path LearnOracleSupport: active-coordinate CLT by Slutsky

### Gate / RAM
`LEAN_NUM_THREADS=1` sole builder. No stdout redirected to a Temp lake log. `lake env lean GlmOracle/LearnOracleSupport.lean` EXIT=0. `lake --old --quiet --log-level=error build GlmOracle.LearnOracleSupport:olean --fail-fast` EXIT=0. `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` EXIT=0.

### Scientific target
Package `TendstoInDistribution` of `√n (β^{(m)}_j − β⁰_j)` to `gaussianReal 0 1` from `sqrt_coord_hasLaw_stdNormal` and `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor`. Do not re-estimate hyperparameters to force `(H−L)²/(4n)<1`. Do not retry inactive `φ(0)` in the selection-margin ball of `φ(|Z|)`.

### Argument
`√n ω_j` is exactly `N(0,1)` at every sample size. The frozen active-`B̂` gap tends to `0` in probability, uniformly in the iteration and the active coordinate, so one coordinate and one schedule are included. Mathlib's `TendstoInMeasure` Slutsky lemma uses one sample space, while `Ω_k = Fin (p k) → ℝ` changes with `k`. The Lipschitz-integral characterization of weak convergence is applied on the pushforwards, which live on `ℝ`. The certificate is a finite `Finset.filter`: the powerset partition is Borel, and on each piece the active minimum is `inf'` of absolute coordinates or the threshold. `(L,H,q)` are the Borel maps `B̂/2`, `largeH`, and `defaultQ`. The bad-set measure tends to `0` because that set is the complement of a measurable sublevel of the gap. The argument does not use independence of the shrinkage and `ω_j`.

### New declarations (`GlmOracle/LearnOracleSupport.lean`)
- `measurable_estimatedActivePilotMin`
- `scaledActiveCoefError` / `measurable_scaledActiveCoefError`
- `sqrt_coord_tendstoInDistribution_stdNormal`
- `tendsto_measureReal_active_emIter_sqrt_gap_ge_of_betaMin_floor`
- `tendstoInDistribution_active_emIter_sqrt_error_stdNormal_of_betaMin_floor`
- `tendstoInDistribution_active_emIter_sqrt_error_stdNormal_fixedIter_of_betaMin_floor`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `LEAN_NUM_THREADS=1 lake --old build GlmOracle.LearnOracleSupport:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms
All 83 declarations in `AxiomAuditLearnOracleSupport.lean`: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. Uniqueness of the monotone fixed point is not claimed. No random fixed point is defined off the pilot-error event. Re-estimating `(L,H,q)` from `β^{(k)}`, the inactive rate, and full NPMLE remain open. No commit.

## 2026-12-09 — Path LearnOracleSupport: active coefficients without global contraction

### Gate / RAM
`LEAN_NUM_THREADS=1` sole builder. `lake env lean`, `:olean`, and `AxiomAuditLearnOracleSupport` each EXIT=0.

### Scientific target
For the same frozen active-`B̂` iterates, in the regime where `φ/√n →ₚ 0` is already verified, prove coefficient convergence or the CLT gap. Do not assume `(H−L)²/(4n) < 1`. Do not re-estimate `(L,H,q)` from `β^{(k)}`. Do not retry inactive `φ(0)` in the selection-margin ball.

### Argument
On `φ(|β|) < n|Z|` the frozen step is the pilot shifted by `φ(|β|)/n`, so `√n |β^{(k+1)}−Z| = φ(|β^{(k)}|)/√n` and `|√n(β^{(k)}−β⁰)−√n ω|` equals that distance. Under `|Z| ≥ 3t` and `φ(2t) ≤ n t`, every iterate stays on this branch. `φ` antitone makes the magnitudes antitone and at least `2t`, so the orbit from `Z` converges to a fixed point of `emCoefStep`. The already proved envelope on `φ/√n` transfers to both gaps, pathwise and in probability, under the same nonvanishing `βmin` and `log p = o(√n)` hypotheses. Separately, `√n ω_j` has law `gaussianReal 0 1` when `ω` is i.i.d. `N(0,1/n)`.

### New theorems (`GlmOracle/LearnOracleSupport.lean`)
- `abs_emCoefStep_sub_pilot`
- `emCoefStep_eq_pilot_sub_of_nonneg` / `emCoefStep_eq_pilot_add_of_neg`
- `emCoefIter_weight_lt_pilot` / `emCoefIter_abs_eq_sub` / `emCoefIter_abs_sub_pilot`
- `emCoefIter_sqrt_sub_pilot`
- `emCoefIter_abs_succ_le` / `emCoefIter_abs_antitone`
- `emCoefIter_nonneg` / `emCoefIter_nonpos`
- `emCoefIter_tendsto_fixedPoint`
- `emCoefIter_sqrt_noise_gap`
- `sqrt_coord_hasLaw_stdNormal`
- `emIterate_active_sqrt_sub_pilot_le_envelope`
- `emIterate_active_sqrt_error_sub_noise_le_envelope`
- `emIterate_active_tendsto_fixedPoint_sqrt_le_envelope`
- `tendsto_prob_active_emIter_sqrt_sub_pilot_zero_iid`
- `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_iid`
- `tendsto_prob_active_emIter_sqrt_sub_pilot_zero_of_betaMin_floor`
- `tendsto_prob_active_emIter_sqrt_error_sub_noise_zero_of_betaMin_floor`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `lake build GlmOracle.LearnOracleSupport:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms
All 76 declarations in `AxiomAuditLearnOracleSupport.lean`: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`. The successful audit followed one failed map of a Mathlib olean in the same session.

### Blockers
Goal **open**. `TendstoInDistribution` is not proved: the active-`B̂` certificate depends on the pilot through a finite active-set filter, and that map is not yet shown `AEMeasurable`. Uniqueness of the monotone fixed point is not claimed. Hyperparameters are not re-estimated from `β^{(k)}`. The inactive rate and full NPMLE remain open. No commit.

## 2026-12-09 — Path LearnOracleSupport: active `φ/√n`

### Gate / RAM
No stray `lean`/`lake`. `LEAN_NUM_THREADS=1` sole builder. Deps already oleans.

### Scientific target
On the recovered active set, prove `φ(|β^{(k)}|)/√n →ₚ 0` for frozen-hyperparameter EM iterates, strictly stronger than the decision slab `φ ≤ n t`. Do not put inactive `φ(0)` back into the selection-margin ball of `φ(|Z|)`.

### Argument
`slab_div_sqrt_eq` is `(n t)/√n = √(2(1+δ) log(max(p,2)))`, independent of `n`. Universal `learnHyper` sets `L = B/2` with `B = n t`, and `twoPointWeight ≥ L`, so `φ(u)/√n` is at least half that constant at every real `u`. No sequence of EM iterates from that certificate tends to `0`.

Active-`B̂` sets `L = B̂/2`. When the active pilot minimum `m` exceeds `t`, `B̂/√n = (t/m)·(n t)/√n`, strictly below the slab ratio. Under `βmin ≥ 4t` and `|ω| ≤ t`, the putative active set is the true support and `m ≥ 3t`, so every active iterate satisfies `B̂/(2√n) ≤ φ/√n ≤ B̂/√n` and `φ/√n ≤` one third of the slab ratio. That bound is still `Θ(√log p)`. The boundary `p = 2`, `β ≡ 4t`, `ω = 0` keeps `φ/√n ≥ √(2(1+δ) log 2)/8` at every iteration.

A quantitative floor `0 < b`, `3t ≤ b`, `b + t ≤ βmin` gives `φ/√n ≤ 2(1+δ) log(max(p,2))/(b √n)` on every active iterate. If that envelope tends to `0`, the pilot-max event (`P → 1` for `δ > 0` and `p → ∞`) forces the supremum over active coordinates and all iteration indices to be eventually `≤ ε`. The special case is a nonvanishing floor `βmin ≥ b0 > 0`, `n → ∞`, `p → ∞`, and `log(max(p,2))/√n → 0`: take `b = b0/2`. Then `t → 0`, the floor hypotheses hold eventually, and the envelope is `(4(1+δ)/b0)·(log/√n) → 0`.

This is the weight-side condition `√n · (φ/n) →ₚ 0`. It is not a coefficient CLT. `(H−L)²/(4n) < 1` is still false at oracle-scale `H`. `(L,H,q)` stay frozen at the initial pilot.

### New theorems (`GlmOracle/LearnOracleSupport.lean`)
- `slab_div_sqrt_eq`
- `learnHyper_L_eq_half_slab` / `learnHyper_weight_div_sqrt_ge`
- `not_tendsto_learnHyper_emIter_weight_div_sqrt_zero`
- `learnHyperActiveCertificate_L_eq_half_target`
- `estimatedActivePilotMin_ge_of_pilotError`
- `emIterate_active_weight_le_estimatedActiveTarget`
- `emIterate_active_weight_div_sqrt_sandwich`
- `estimatedActiveTarget_div_sqrt_eq_slab_mul` / `estimatedActiveTarget_div_sqrt_lt_slab`
- `emIterate_active_weight_div_sqrt_le_third_slab`
- `emIterate_active_weight_div_sqrt_le_envelope`
- `tendsto_prob_active_emIter_weight_div_sqrt_zero_iid`
- `tendsto_prob_active_emIter_weight_div_sqrt_zero_of_betaMin_floor`
- `not_tendsto_four_scale_activeBhat_emIter_weight_div_sqrt_zero`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `lake build GlmOracle.LearnOracleSupport:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms
All 55 audited decls, including the new ones: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. The coefficient CLT is not proved. Coefficient convergence is still blocked by oracle-scale `(H−L)²/(4n) < 1`. Hyperparameters are not re-estimated from `β^{(k)}`. Full NPMLE remains open. Inactive weights are large by design. No commit.

## 2026-12-09 — Path LearnOracleSupport: all frozen-hyperparameter iterates

### Gate / RAM
No stray `lean`/`lake`. FreePhysicalMemory ≈1.09–1.69 GB. `LEAN_NUM_THREADS=1` sole builder. Deps already oleans.

### Scientific target
Keep later EM weights `φ(|β^{(k)}|)` on the side of the soft-threshold that recovers support, starting from `β⁽⁰⁾ = Z` with `(L,H,q)` frozen. The one-shot ball around `φ(|Z|)` is not an invariant for inactive coordinates.

### Argument
`βmin ≥ 4t` and `|ω| ≤ t` give `|Z| ≥ 3t` on the active set. Antitonicity and `φ(2t) ≤ n t` make each active shrinkage at most `t`, so `{|β| ≥ 2t}` is forward-invariant and every active weight stays in the selection-margin ball of `φ(|Z|)`. Inactive coordinates are zero from step 1 on, and `φ(0) ≥ φ(t) ≥ n|Z|`. Those two sides are the decision slab. A numeric witness (`n = L = q = Z = 1`, `H = 3`, using `exp 2 > 7`) shows `φ(0)` can exit the ball of `φ(|Z|)` while both weights still soft-threshold to zero. `(κ+1)t < βmin` yields `βmin ≥ 4t` only for `κ ≥ 3`.

### New theorems (`GlmOracle/LearnOracleSupport.lean`)
- `betaMin_ge_four_scale_of_kappaMargin`
- `emCoefStep` / `emCoefIter` / `emCoefIter_zero` / `emCoefIter_succ`
- `emCoefStep_abs_ge_two_scale` / `emCoefIter_abs_ge_two_scale`
- `weight_mem_selectionMargin_of_active_scale` / `emIterate_active_mem_selectionMargin`
- `emCoefIter_inactive_weight_ge`
- `orthogonalMap_support_iff_of_decisionSlab`
- `emIterate_support_iff_of_weightBounds_of_pilotError_betaMin`
- `trueSupport_betaMin_emAllIter_of_learnHyper(_Active)_of_pilotError`
- `trueSupport_betaMin_emAllIter_of_learnHyper_of_pilotError_of_kappaMargin`
- `tendsto_prob_trueSupport_learnHyper(_Active)Certificate_betaMin_emAllIter_iid`
- `tendsto_prob_trueSupport_learnHyperCertificate_betaMin_emAllIter_iid_of_kappaMargin`
- `inactive_zero_weight_not_mem_selectionMargin_ball`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `lake build GlmOracle.LearnOracleSupport:olean --fail-fast` — **EXIT=0** (olean 14:08)
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms
All audited decls, including the new ones: `{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. The slab bound `φ ≤ n t` does not give active normality: `√n · t = Θ(√log p)` does not tend to 0. Coefficient convergence is still blocked by oracle-scale `(H−L)²/(4n) < 1`. Hyperparameters are frozen at the initial pilot, not re-estimated from `β^{(k)}`. Full NPMLE remains open. No commit.

## 2026-12-09 — Path LearnOracleSupport: nonempty support under βmin

### Gate / RAM
Killed lean/lake. FreePhysicalMemory ≈1.11–1.31 GB. `LEAN_NUM_THREADS=1` sole `lake env lean` (deps already oleans). No parallel lake.

### Scientific target
Lift the Lip-free MeetsScales / pilot-error argument from the null soft-threshold to nonempty `trueSupportEventRand` under βmin, reusing `EmWeightBetaMin` / near-gap margin comparisons, then a finite EM re-evaluation if the one-shot closed.

### Argument
`trueScalesUniversal` gives `κ n t ≤ φ(t)` and `φ(2t) ≤ n t`. On `|ωⱼ| ≤ t` with `Z = β⁰ + ω`:
- inactive: antitone ⇒ `n|Z| ≤ φ(|Z|)`;
- active: `βmin ≥ 3t` ⇒ `|Z| ≥ 2t` ⇒ `φ(|Z|) ≤ n t < n|Z|`.
`learnHyper` / `learnHyperActive` meet those bounds pathwise on signal pilots via stricter scales (`κ₀ = κ`), without `pilotMax ≤ t`. The `EmWeightBetaMin` hypothesis `(κ+1)t < βmin` at `κ ≥ 2` implies `βmin ≥ 3t`. The near-gap threshold is strictly larger than `(κ+1)t`, so it implies the same bound; the Lip-free proof does not need the extra `(H−L)/n` slack. `learnNearGap` true-universal meeting stays restricted to `pilotMax ≤ t` and is not used on signal pilots.

### New theorems (`GlmOracle/LearnOracleSupport.lean`)
Pathwise:
- `betaMin_ge_three_scale_of_kappaMargin`
- `orthogonalMap_support_iff_of_weightBounds_of_pilotError_betaMin`
- `trueSupport_betaMin_of_weightBounds_of_pilotError`
- `trueSupport_betaMin_of_meetsScales_of_pilotError`
- `trueSupport_betaMin_of_learnHyper_of_pilotError`
- `trueSupport_betaMin_of_learnHyperActive_of_pilotError`
- `trueSupport_betaMin_of_learnHyper_of_pilotError_of_kappaMargin`
- `trueSupport_betaMin_stable_of_margin` (weights inside the one-shot selection margin keep the support)

Two-step (init `β = Z`, weight re-evaluated at the first soft-threshold; `βmin ≥ 4t` keeps the shrunk active magnitude ≥ `2t`):
- `emTwoStep_support_iff_of_weightBounds_of_pilotError_betaMin`
- `trueSupport_betaMin_emTwoStep_of_learnHyper_of_pilotError`

In-prob:
- `tendsto_prob_trueSupport_learnHyperCertificate_betaMin_iid`
- `tendsto_prob_trueSupport_learnHyperActiveCertificate_betaMin_iid`
- `tendsto_prob_trueSupport_learnHyperCertificate_betaMin_iid_of_kappaMargin`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `lake build GlmOracle.LearnOracleSupport:olean --fail-fast` — **EXIT=0** (olean 13:47)
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms (all new decls, and the previous null decls)
`{propext, Classical.choice, Quot.sound}` only. No `sorry` / `admit`.

### Blockers
Goal **open**. Next obligation: put later EM weights `φ(|β^{(k)}|)` inside the one-shot selection-margin ball (the `3t` margin does not keep `|β¹| ≥ 2t`; the two-step uses `4t` and stops at step 2). Oracle-scale `(H−L)²/(4n) < 1` still fails, so Banach transfer does not apply. Active normality and full NPMLE remain open. No commit.

## 2026-12-09 — Path LearnOracleSupport: learning→null soft-threshold support

### Gate / RAM
Killed lean/lake. FreePhysicalMemory ≈**1.30–2.18 GB** (≥1.3). Path EB-style compile (not EmCouple window-free).

### Scientific target
Wire certificate / learned weights meeting true scales ⇒ EM/soft-threshold
support / reference recovery in probability (learning→oracle gap half-step).

### Strategy
Lip-free path: `MeetsScales` inactive bound `A ≤ φ(t)` + antitone + pilotMax
`|Zⱼ|≤t` + `κ≥1` ⇒ `n|Zⱼ| ≤ φ(|Zⱼ|)` ⇒ soft-threshold zeros under null.
Bypasses large-H Popoviciu / `AdmissibleWeightRegion` obstruction
(`EmWeightCertificateObstruction`).

### New module `GlmOracle/LearnOracleSupport.lean`
Pathwise:
- `orthogonalMap_eq_zero_of_inactiveWeightBound_of_pilotMax`
- `orthogonalMap_eq_zero_of_meetsScales_of_pilotMax`
- `trueSupport_null_of_meetsScales_of_pilotMax`
- `supportEq_univRef_of_meetsScales_of_pilotMax`
- `trueSupport_null_of_learnNearGap_of_pilotMax`
- `trueSupport_null_of_learnHyper_of_pilotMax`

In-prob (wires `tendsto_prob_pilotMaxAbs_le_universal_iid` +
`trueSupportEventRand` / `supportEqEvent`):
- `tendsto_prob_trueSupport_learnNearGapCertificate_null_iid`
- `tendsto_prob_trueSupport_learnNearGapCertificate_null_iid_of_nonneg_delta`
- `tendsto_prob_trueSupport_learnHyperCertificate_null_iid`
- `tendsto_prob_supportEq_learnNearGapCertificate_univRef_null_iid`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/LearnOracleSupport.lean` — **EXIT=0**
- `lake build GlmOracle.LearnOracleSupport:olean --fail-fast` — **green**
- `lake env lean GlmOracle/AxiomAuditLearnOracleSupport.lean` — **EXIT=0**

### Axioms (all ten decls)
`{propext, Classical.choice, Quot.sound}` only.

### Docs
`FRONTIER.md` / `CONJECTURES.md` C1/C6d updated; `GlmOracle.lean` imports new module.
Goal remains **open** (nonempty-support / βmin / active normality / EM iterates / full NPMLE).
No commit.

## 2026-12-09 — Path EmCoupleLearned: adaptive truncated-cone existence verified

### Gate / RAM
Killed lean/lake. Rebuilt missing `GlmOracle.EmCouple:olean` + `LeanWikiLib.Optimization.SparsityBudget.olean`. Gate FreePhysicalMemory ≈**1.82–1.97 GB** (≥1.8).

### Proof fixes (compile errors)
- Invalid Unicode binders `s★`/`hs★` → `sStar`/`hsStar`
- `abs_sub_le` argument order for `prodAbs` triangle inequality
- `Set.MapsTo` (bare `MapsTo` autoImplicit)
- Pilot-collapse uniqueness: `rwa [hFeq]` (not `←`)
- `Knn`/`K` coercion via `hKnn_coe` + `NNReal.coe_lt_one`

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/EmCoupleLearned.lean` — **EXIT=0**
- `lake build GlmOracle.EmCoupleLearned:olean --fail-fast` — **EXIT=0**
- `lake env lean GlmOracle/AxiomAuditEmCoupleLearned.lean` — **EXIT=0**

### Axioms (all four)
`{propext, Classical.choice, Quot.sound}` only:
- `TruncatedConeCarrier.restrictMap_val`
- `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone_of_pilotMax_bound`
- `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone`
- `adaptiveTruncatedConeFixedPointExistenceObligation_holds`

### Blockers
Full NPMLE/oracle transfer; window-free joint `(β,θ)`. No commit.

## 2026-12-09 — Path EmCouple: frozen-θ truncated-cone existence verified

### Gate / RAM
Killed lean/lake. FreePhysicalMemory initially ≈**1.74 GB** (<1.8) → polled; threshold met at ≈**1.81 GB**. Post-compile peaks ≈1.90–2.01 GB.

### Compile / audit
- `LEAN_NUM_THREADS=1 lake env lean GlmOracle/EmCouple.lean` — **EXIT=0** (≈9–12 s)
- `#print axioms` on four existence decls — **green** (std axioms only)
- `AxiomAuditEmCouple.lean` stubs updated (import needs `:olean` for standalone; axioms printed via in-file audit during typecheck)

### Axioms (all four)
`{propext, Classical.choice, Quot.sound}` only:
- `emCoupleTwoPoint_abs_eq_emCoord`
- `emCoordLip_lt_one_of_emCoupleLip_lt_one`
- `existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone`
- `truncatedConeFixedPointExistenceObligation_holds`

### Blockers
~~Adaptive `EmCoupleLearned` cone-∃~~ **verified** (same day Path EmCoupleLearned); full NPMLE/oracle. No commit.

## 2026-12-09 — Path EB: active-B̂ certificate + joint active envelope

### Gate / RAM
Killed lean/lake; polled ~15 min then again after OOM. Gate FreePhysicalMemory ≈**1.38 GB** (≥1.3, <1.8) → **Path EB** (EmCouple deferred). Build OOMs at ~0.25–1.0 GB; successful rebuild at ≈1.50–1.67 GB.

### Compile / audit
- `LEAN_NUM_THREADS=1 lake build GlmOracle.EmpiricalBayesLearning:olean --fail-fast` — **green**
- `lake env lean GlmOracle/AxiomAuditEmpiricalBayesLearning.lean` — **EXIT=0**

### New theorems (`GlmOracle/EmpiricalBayesLearning.lean`)
- `learnHyperActiveCertificate` / `_meets_estimated_scales`
- `learnHyperActiveCertificate_trueUniversal_weight_bounds` — packages `learnedWeight_meets_true_of_scalesFromPilotsActive`
- `tendsto_prob_learnHyperActiveCertificate_trueUniversal_weight_bounds_iid_of_stricter`
- `tendsto_prob_learnHyperActive_weight_bounds_and_activeEnvelope_iid` — joint weight-bounds ∧ `B̂ < B_univ` under βmin

### Axioms
All new decls: `{propext, Classical.choice, Quot.sound}` only.

### Blockers
EmCouple cone-∃ still **written-unverified** (≥2.5 GB preferred); selection consistency / active normality for EM outputs; full NPMLE. No commit.

## 2026-12-09 — Source-only: learnHyper→trueUniversal weight bridge

### Gate / RAM
Killed lean/lake. FreePhysicalMemory = 619236 KB ≈ **0.59 GB** (<1.3 GB) → **Else path** (no lake; no `#print axioms`).

### Added (written-unverified) in `GlmOracle/EmpiricalBayesLearning.lean`
- `tendsto_prob_learnNearGapCertificate_trueUniversal_weight_bounds_iid_of_nonneg_delta`
- `learnHyperCertificate_meets_trueUniversal_of_pilotMax_le` — MeetsScales trueUniversal on pilot-max
- `learnHyperCertificate_trueUniversal_weight_bounds` — packages `learnedWeight_meets_trueUniversal`
- `tendsto_prob_learnHyperCertificate_meets_trueUniversal_iid`
- `tendsto_prob_learnHyperCertificate_trueUniversal_weight_bounds_iid` — via `meetsScales_weight_bounds`
- `tendsto_prob_learnHyperCertificate_trueUniversal_weight_bounds_iid_of_stricter` — pathwise κ₀≤κ → prob 1

### Docs / audit stubs
- `AxiomAuditEmpiricalBayesLearning.lean` — `#print axioms` stubs for new decls (not executed)
- `FRONTIER.md` — marked **written-unverified**

### Blockers
RAM <1.3 GB; compile+axiom-audit of new bridge; EmCouple ≥2.5 GB; full NPMLE/oracle. No commit.

## 2026-12-09 — Path EB: EmpiricalBayesLearning rebuild + weight-bounds bridge

### Gate / RAM
Killed lean/lake (none running). Polled FreePhysicalMemory ~3 min: 0.89→0.58→1.53→1.50 GB (≥1.5 GB for 2 consecutive ~60 s checks) → **Path EB** (never sustained ≥2.5 GB for EmCouple; brief post-build peak 2.54 GB dropped to 2.49 before EmCouple start).

### Compile
- `lake` via `%USERPROFILE%\.elan\bin`.
- `LEAN_NUM_THREADS=1 lake build GlmOracle.EmpiricalBayesLearning` — **green** (deps oleans were missing; rebuild succeeded).
- Recompile after lemma edit — **green**.

### New lemmas (`GlmOracle/EmpiricalBayesLearning.lean`)
- `meetsScales_weight_bounds` — unpack `MeetsScales` → inactive/active `twoPointWeight` inequalities.
- `tendsto_prob_learnNearGapCertificate_trueUniversal_weight_bounds_iid` — learning→oracle half-step: near-gap true-universal scale meeting in prob ⇒ certificate weight bounds in prob (still short of EM support consistency / active normality).

### Axiom audit (`GlmOracle/AxiomAuditEmpiricalBayesLearning.lean`)
- `meetsScales_weight_bounds`, `…_trueUniversal_weight_bounds_iid`, `…_meets_trueUniversal_iid`, `…_of_nonneg_delta`, `ebConsistencyObligation_holds_nearGap`: `propext` / `Classical.choice` / `Quot.sound` only.
- `lindsay_aligned_with_momentImage_caratheodory_R2`: no axioms.

### Blockers
EmCouple + adaptive cone ∃! still **written-unverified** (need ≥2.5 GB); full NPMLE/oracle transfer; Winkler PDF. No commit.

## 2026-12-09 — Path B: PDF lock recheck (RAM gate)

### Gate / RAM
Killed lean/lake (none running). FreePhysicalMemory ≈0.60–0.61 GB (<2.5 GB) → **Path A skipped** (no Lean, no `#print axioms`).

### Manuscript PDF
- `inverse-prior-status.pdf` still **LOCKED** (another process); left untouched (210188 bytes, 01:32).
- `inverse-prior-status-build.pdf` **UNLOCKED** (223041 bytes, 10:38); left in place; no copy/replace attempted.
- No pdflatex, no Lean, no sims, no proof inventing. No commit.

### Blockers
Path A RAM; locked canonical PDF; dirty EmCouple existence still written-unverified.

## 2026-12-09 — Path B: manuscript PDF rebuild (RAM gate)

### Gate / RAM
Killed lean/lake (none running). FreePhysicalMemory ≈0.50–0.82 GB (<2.5 GB) → **Path A skipped** (no `LEAN_NUM_THREADS=1 lake env lean GlmOracle/EmCouple.lean`, no `#print axioms`).

### Manuscript rebuild
From `glm-oracle/manuscript/`:
- Direct `pdflatex inverse-prior-status.tex` failed: cannot write `inverse-prior-status.pdf` (file locked by another process).
- Succeeded with `-jobname=inverse-prior-status-build` (pdflatex ×2): **Output written on `inverse-prior-status-build.pdf` (8 pages, 223041 bytes)**.
- Copy → `inverse-prior-status.pdf` blocked (same lock). Canonical PDF remains older (210188 bytes, 01:32).
- No TeX content invented; built from current `inverse-prior-status.tex`. Overfull `\hbox` only; no fatal errors on build jobname.
- `.gitignore` already covers `*.pdf`, `*.aux`, `*.log`.

### Blockers
Path A RAM; locked canonical PDF; dirty EmCouple existence still written-unverified. No Winkler paywall. No commit.

## 2026-12-09 — Path B: inverse-prior docs ↔ Lean evidence (no Lean)

### Gate / RAM
After killing lean/lake: FreePhysicalMemory ≈0.24–0.72 GB (<2.5 GB) → **Path A skipped** (no `lake env lean`, no `#print axioms`).

### Documentation only (no new Lean; no fabricated theorems)
- `CONJECTURES.md`: C1 / C1d / C6d / C6e state the precise **learning→oracle gap** (true-universal near-gap meeting ≠ oracle); mark frozen+adaptive cone ∃! as **written-unverified** dirty edits.
- `FRONTIER.md`: evidence table + next obligations aligned to verified `e21c41a` near-gap trueUniversal, Lindsay/Carathéodory, compiled A-window majorant; written-unverified cone FP; Winkler PDF blocked; no axiom-clean claim for dirty EmCouple.
- `manuscript/inverse-prior-status.tex`: new Status alignment section; Open rewritten around the learning→oracle gap; cone existence not claimed verified.

### Blockers
Path A RAM; dirty EmCouple/EmCoupleLearned recompile; full NPMLE/oracle; Winkler PDF (no paywall bypass). No commit.

## 2026-12-09 — adaptive truncated-cone FP existence (Path A; no lake)

### Gate / RAM
Killed leftover `lean`/`lake`. FreePhysicalMemory ≈1.35 GB (<2.5 GB) → **did not** start `lake env lean`.

### Mathematical outputs (source only; typecheck/axiom-audit blocked)
In `GlmOracle/EmCoupleLearned.lean`:
- `TruncatedConeCarrier` — structure wrapper + `prodAbs` `MetricSpace` / coordinate-Cauchy `CompleteSpace` (avoids subtype/max-metric diamond).
- `TruncatedConeCarrier.restrictMap` — ambient MapsTo → carrier self-map.
- `emCoupleAdaptiveNearGapMap_eq_learnNearGap_of_pilotMax_bound` — collapse to frozen near-gap couple.
- `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone_of_pilotMax_bound` — ∃! via `EmCouple.existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone`.
- `existsUnique_emCoupleAdaptiveNearGapMap_fixedPoint_mem_truncatedCone` — A-window majorant `K₀<1` + `|Z|≤T` + MapsTo → Banach on carrier + uniqueness lemma.
- `adaptiveTruncatedConeFixedPointExistenceObligation_holds` — inhabits `AdaptiveTruncatedConeFixedPointExistenceObligation`.

### Blockers
RAM / Lean OOM; no `#print axioms`; EmCouple existence still uncompiled; `SparsityBudget:olean` for EmCoupleLearned rebuild.

## 2026-12-09 — goal objective evidence audit (RAM path; no lake)

### Gate / RAM
FreePhysicalMemory ≈0.82 GB after process check (no live `lean`/`lake`). Gate ≥2.5 GB **not** met → **did not** run `lake env lean GlmOracle/EmCouple.lean` or axiom audits.

### Outputs
- Concise goal-objective evidence table in `research/FRONTIER.md` (verified / partial / open / written-unverified with file·theorem paths).
- Overall goal **not** marked complete.
- Inbox scan: `lean-wiki/inbox/` empty (README only). Winkler 1988 still `pending_acquisition` in `lean-wiki/sources/pending.jsonl` (no PDF/TeX supplied).

### HEADs (beyond preserve baselines)
- lean-wiki `d6d337a` ⊃ `7b31a61`
- glm-oracle `e21c41a` ⊃ `b7255ff` (dirty: EmCouple existence source, FRONTIER/WORKLOG, manuscript, …)

### Blockers
Lean OOM / RAM; EmCouple existence typecheck+`#print axioms`; adaptive cone FP existence; full NPMLE/oracle; Winkler PDF; RQ8 unrestricted half-plane.

## 2026-12-09 — frozen-θ truncated-cone FP existence (written; compile OOM)

### Gate / RAM
Killed stray `lake`/`lean`. FreePhysicalMemory ≈1.3–1.9 GB after cleanup (WUDFHost ≈3.8 GB). **Did not** build `SparsityBudget` or import `EmCoupleLearned`.
`lake env lean GlmOracle/EmCouple.lean` (`LEAN_NUM_THREADS=1`) **OOM** loading Mathlib oleans (`failed to allocate … Mates.olean.private`). Skip retry below ≈2.5 GB free.

### Mathematical outputs (source written; typecheck/axiom-audit blocked)
- `emCoupleTwoPoint_abs_eq_emCoord` — couple on diagonal `t=|β|` equals `emCoordTwoPoint`.
- `emCoordLip_lt_one_of_emCoupleLip_lt_one` — `(H−L)²/(2n)<1` ⇒ `(H−L)²/(4n)<1`.
- `existsUnique_emCoupleTwoPoint_fixedPoint_mem_truncatedCone` — ∃! cone FP under couple Lip + `|Z|≤T`.
  Route: lift `EmContractivity.emCoordTwoPoint_contractingWith` / `ContractingWith.fixedPoint` → `(bStar,|bStar|)`; cone via `emCoupleTwoPoint_mem_truncatedCone`; uniqueness via `eq_of_isFixedPt_of_contraction_on` (no custom `prodAbs` metric).
- `truncatedConeFixedPointExistenceObligation_holds` — inhabits `TruncatedConeFixedPointExistenceObligation`.
- `truncatedCone_nonempty` retained.

### Not done
- Successful `lake env lean` / `:olean` + `#print axioms` on the new theorems.
- Adaptive existence (`EmCoupleLearned`); window-free joint Lip.

## 2026-12-09 — truncated-cone FP *existence* obligations (Path B; no lake)

### Gate
FreePhysicalMemory ≈0.4–1.2 GB (&lt;3 GB). Killed leftover `lake`/`lean`. **No lake/lean builds.**

### Mathematical outputs (statement-only; explicitly unverified)
- `EmCouple.truncatedCone_nonempty` — `(0,0) ∈ truncatedCone T` when `0 ≤ T` (written; not recompiled).
- `EmCouple.TruncatedConeFixedPointExistenceObligation` — frozen-θ unique cone FP under global Lip `(H−L)²/(2n)<1` and `|Z|≤T`. **Uninhabited.** Route: `prodAbs` metric → `ContractingWith` on `ℝ×ℝ` (mirror `EmContractivity`) → cone membership via `emCoupleTwoPoint_mem_truncatedCone`.
- `EmCoupleLearned.AdaptiveTruncatedConeFixedPointExistenceObligation` — adaptive near-gap unique cone FP under A-window majorant. **Uninhabited.** Route: complete subtype `truncatedCone T` (Lip only on cone) → restrict map → Banach FP; uniqueness/decay already written conditionally.

### Not done (blocked)
- Path A: `SparsityBudget:olean`, `EmCoupleLearned` typecheck, axiom audit.
- Inhabitation / proof of either existence obligation.
- Window-free joint Lip.

## 2026-12-09 — truncated-cone invariance + Banach packaging (status audit under RAM gate)

### Status split (do not conflate)
| Layer | Status | Evidence |
| --- | --- | --- |
| SoftThreshold / WeightedLassoStability helpers | **compiled** | prior `:olean` OK |
| `EmCouple` truncated-cone MapsTo + Banach helpers | **compiled** (olean); source ahead | `EmCouple.olean` OK for prior cone helpers; source now also has `truncatedCone_nonempty` + `TruncatedConeFixedPointExistenceObligation` (not recompiled) |
| `EmCoupleLearned` adaptive cone MapsTo / unique FP / decay-to-FP | **written-unverified** | source newer than `EmCoupleLearned.olean`; + `AdaptiveTruncatedConeFixedPointExistenceObligation`; no recompile; **no axiom audit** |
| Rebuild path | **blocked** | FreePhysicalMemory ≈0.4–1.2 GB (&lt;3 GB gate); missing `LeanWikiLib.Optimization.SparsityBudget.olean` |

### Statements
**lean-wiki (compiled)**
- `abs_softThreshold_le` (`SoftThreshold.lean`)
- `abs_orthogonalMap_le` (`WeightedLassoStability.lean`)

**glm-oracle / EmCouple (compiled)**
- `truncatedCone`, `emCoupleTwoPoint_snd_*`, `emCoupleTwoPoint_mapsTo_truncatedCone`
- `prodAbs_iterate_le_of_mapsTo`, `eq_of_isFixedPt_of_contraction_on`

**glm-oracle / EmCoupleLearned (written-unverified cone packaging)**
- `emCoupleAdaptiveNearGapMap_snd_nonneg` / `_snd_le_abs_Z`
- `emCoupleAdaptiveNearGapMap_mapsTo_truncatedCone` / `_mem_truncatedCone` /
  `_iterate_mem_truncatedCone` (under `|Z|≤T`)
- `emCoupleAdaptiveNearGapMap_iterate_prodAbs_le_of_A_window_majorant`
- `emCoupleAdaptiveNearGapMap_eq_of_isFixedPt_of_A_window_majorant`
- `emCoupleAdaptiveNearGapMap_iterate_prodAbs_fixedPoint_le`
- Inspection (no Lean): signatures/projections/`MapsTo` wiring look consistent with the
  compiled `EmCouple` helpers and the existing majorant contraction API; not a substitute
  for compile.

### Next compile (when FreePhysicalMemory ≥3 GB; sole-owner `LEAN_NUM_THREADS=1`)
1. Build `LeanWikiLib.Optimization.SparsityBudget:olean` in `lean-wiki/LeanWikiLib`.
2. `lake env lean GlmOracle/EmCoupleLearned.lean` in glm-oracle; fix; `:olean`.
3. Axiom-audit the cone theorems only after a successful typecheck.

### Still open (goal)
- Discharge cone FP *existence* obligations (statements now in Lean; uniqueness/decay written);
  window-free joint Lip; full oracle learning.

## 2026-12-09 — explicit A-window truncated-cone Lip majorant

### Verified (glm-oracle / EmCoupleLearned; `lake build GlmOracle.EmCoupleLearned:olean` OK)
- `qHi_nearGapH_le_window_majorant` (active-odds envelope on `A₀≤A≤Amax`)
- `learnNearGapHyper_q_le_qHi`
- `adaptiveNearGapAWindowMajorant` (explicit `K₀(A₀,Amax,T,C,n,κ,B,r)`)
- `emCoupleAdaptiveNearGapMap_lipCoeff_le_A_window_majorant`
  (pair Lip coeff ≤ majorant on `{0≤t≤T}`)
- `emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform_forall_of_majorant`
  (discharges opaque `hmaj`; contraction when majorant `< 1`)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound`

### Still open
- Window-free joint Lip; Banach fixed-point packaging in `prodAbs`.
  (Adaptive truncated-cone MapsTo/uniqueness/decay later **written** in
  `EmCoupleLearned`; still **unverified** — see status-audit entry above.)

## 2026-12-09 — adaptive ECM iterate decay + ∀-pairs A-window contraction

### Verified (glm-oracle / EmCouple + EmCoupleLearned; `lake build :olean` OK)
- `prodAbs_nonneg` / `prodAbs_iterate_le` / `prodAbs_succ_iterate_le`
- `emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform_forall`
  (uniform majorant `K₀<1` on `{0≤t≤T}`)
- `emCoupleAdaptiveNearGapMap_iterate_prodAbs_le`
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound`

### Still open
- Explicit majorant discharge from `(A₀,Amax,T,C,n)` (**closed** in entry above);
  window-free joint Lip; Banach fixed-point packaging in `prodAbs`.

## 2026-12-09 — half-strip Lebesgue for arbitrary finite `c`-floor

### Verified (lean-wiki / ContinuousMixedEM; `lake env lean` OK)
- `integrable_exp_moment_volume_halfStrip_ge`
- `isSigmaCompact_halfStrip_ge`
- `integrable_exp_completeLogMixedCont_volume_halfStrip_ge`
- `integrable_exp_moment_volume_halfStrip_of_ge_zero` (specialization)
- Still open: full half-plane with unrestricted `c → −∞` (moment explodes when `b ≠ 0`)

## 2026-12-09 — NPMLE true-universal meeting in prob + A-window contraction

### Verified (glm-oracle / EmpiricalBayesLearning; `lake env lean` OK)
- `tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid`
  (pilotMax event ⊆ MeetsScales(trueUniversal) + measure mono +
  `tendsto_prob_pilotMaxAbs_le_universal_iid`)
- `tendsto_prob_learnNearGapCertificate_meets_trueUniversal_iid_of_nonneg_delta`
  (discharges `hu` via `universal_nearGap_Br_of_nonneg_delta`)

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK)
- `emCoupleAdaptiveNearGapMap_is_contraction_of_A_window_uniform`
  (strict contraction packaging when uniform A-window Lip coeff `< 1`)

### Still open
- Full nonparametric NPMLE consistency beyond near-gap / universal scales;
  window-free joint Lip; Banach iterates for adaptive couple;
  Winkler PDF; full half-plane Lebesgue.

## 2026-12-09 — `b=0` finite moments + Mathlib Carathéodory moment-image

### Verified (lean-wiki / ContinuousMixedEM; `lake build` OK)
- `exp_moment_eq_one_of_b_eq_zero` / `integrable_exp_moment_of_b_eq_zero`
- `integrable_exp_completeLogMixedCont_of_b_eq_zero` /
  `_of_b_eq_zero_compact`
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound`

### Verified (lean-wiki / GeneralizedMomentSets; `lake build` OK)
- `exists_finset_card_le_finrank_succ_of_mem_convexHull` (Mathlib Carathéodory)
- `exists_finset_card_le_three_of_mem_convexHull_R2` (`finrank ℝ×ℝ = 2`)
- `winklerPackage_two_constraints_le_three`

### Verified (glm-oracle / EmpiricalBayesLearning; `lake env lean` OK)
- `lindsay_aligned_with_momentImage_caratheodory_R2`
- `exists_momentImage_finset_card_le_three`

### Still open
- Full Winkler extreme-point theorem (PDF pending);
  NPMLE consistency; window-free joint Lip; full half-plane Lebesgue.

## 2026-12-09 — uniform A-window `Cq` for adaptive ECM

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK)
- `learnNearGapHyper_q_lipschitz_of_pilotMax_lip_uniform`
  (pair-free odds Lip via `KhiU = …(2·nearGapH Amax − B)…`)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window_uniform`
  (discharges `|Δq|` into `of_Hq_pilotLip` with fixed `Cq`)

### Still open
- Window-free global joint Lip (no A₀/Amax hypothesis);
  NPMLE; Winkler; unbounded `{λ>0}` moments.

## 2026-12-09 — σ-compact continuous EM packaging (lean-wiki)

### Verified (lean-wiki / ContinuousMixedEM; `lake env lean` OK)
- `continuous_exp_moment` / `integrableOn_exp_moment_of_isCompact`
- `integrable_exp_moment_of_isCompact_support`
- `measure_lamPos_compl_eq_zero_of_subset_support`
- `integrable_exp_completeLogMixedCont_of_isSigmaCompact_support`
- `integrable_exp_completeLogMixedCont_of_isCompact_support_finite`
- `isCompact_Icc_prod_subset_lamPos` /
  `integrable_exp_completeLogMixedCont_of_rectangle`
- `isSigmaCompact_lamPos` /
  `integrable_exp_completeLogMixedCont_of_lamPos_support`
- `integrableOn_exp_neg_mul_Ici` / `isSigmaCompact_halfStrip`
- `integrable_exp_moment_volume_halfStrip` /
  `integrable_exp_completeLogMixedCont_volume_halfStrip`
  (`b ≠ 0`, Lebesgue on `[ε,∞)×[0,∞)`)

### Still open
- Full half-plane Lebesgue (unrestricted `c`); NPMLE consistency;
  full Winkler; window-free joint adaptive Lip.

## 2026-12-09 — learnNearGapHyper `q` Lip → adaptive ECM window

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK; axioms: propext/Classical.choice/Quot.sound)
- `learnNearGapHyper_q_abs_sub_le_of_A_bound` (certificate odds via pilot scales)
- `learnNearGapHyper_q_abs_sub_le_of_pilotMax` (compose with `scalesFromPilots_A_lipschitz`)
- `learnNearGapHyper_q_lipschitz_of_pilotMax_lip` (state Lip under pilot-max Lip + A-window)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_A_window` (discharges `|Δq|` into adaptive ECM Lip)

### Still open
- Global (window-free) joint Lip; NPMLE; Winkler; σ-compact EM; large-H EmWeight.

## 2026-12-09 — near-gap `q` local Lipschitz in inactive target

### Verified (glm-oracle / PriorFeasibility; `lake env lean` OK)
- `qLo_nearGapH_eq*` / `qHi_nearGapH_eq`
- `mkNearGapCertificate_q_eq` / `mkNearGapCertificate_q_abs_sub_le`
- Factor Lip: `nearGapQLoRational/Exp_abs_sub_le`, `nearGapQHiRational/Exp_*`
- Product Lip: `qLo_nearGapH_abs_sub_le`, `qHi_nearGapH_abs_sub_le`
- Certificate odds: `mkNearGapCertificate_q_abs_sub_le_of_A_bound`
  (`|Δq| ≤ ((Klo+Khi)/2)·|ΔA|` on `A₀ ≤ A,A' ≤ Amax`)

### Closed downstream
- PilotMax / state transfer and adaptive ECM window packaging (see entry above).

## 2026-12-09 — wire `|Δw|` into adaptive ECM Lip off pilot-max

### Verified (lean-wiki / Weight)
- `twoPointWeight_abs_sub_le_of_H` (fixed-`q`, `t≥0`)
- `twoPointWeight_abs_sub_le_of_q` (fixed-`H`)
- `twoPointWeight_abs_sub_le_of_H_q` (triangle in `(H,q)` at fixed `L`)
- Axiom audit (Weight): `propext` / `Classical.choice` / `Quot.sound` only.

### Verified (glm-oracle / EmCoupleLearned; `lake env lean` OK)
- `learnNearGapHyper_H_lipschitz_of_pilotMax_lip`
- `learnNearGapHyper_weight_abs_sub_le` (`L` pilot-invariant)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_weightBound`
- `learnNearGapHyper_weight_abs_sub_le_of_pilotLip`
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_Hq_pilotLip`
  (joint Lip under pilot-max Lip + `|Δq|` Lip + `t≥0`)
- `emCoupleAdaptiveNearGapMap_prodAbs_le_of_same_q_pilotLip`

### Still open
- Full `lake build` blocked by disk/OOM on this machine; use sequential
  `lake env lean` until free space recovers.
- NPMLE consistency; Winkler; σ-compact EM; large-H EmWeight;
  window-free global joint Lip.

## 2026-12-09 — goal evidence snapshot (partial audit)

### Present in tree (spot-checked)
- Thms I–VIII cores / Bregman / GEM / greedy / GaussianMax EV: Lean decls present
  (`EmArgminClosed`, `orthogonalMap_lipschitz`, `BetaMin`, `OracleTransfer*`,
  `BregmanDeletion`, `MaxCardinalityGreedyGoal_holds`,
  `GaussianMaxExtremeValueGoal_holds`, …).
- P0: no `sorry` / vacuous `True` learning predicates in GlmOracle Lean (grep).
- Sims executed: `experiments/results_monotone_threshold_em.json`; manuscript §Numerical.
- HEADs beyond baselines: lean-wiki `48d62d2`, glm-oracle `c0c9c02`
  (vs `7b31a61` / `b7255ff`).

### Not closed (blocks goal completion)
- Full inverse-prior learning ⇒ oracle properties (NPMLE consistency; Winkler PDF).
- Joint adaptive `(β,θ)` contraction off `pilotMax≤t` (ρ-in-`H` at `t>0` still open).
- Large-H EmWeight; σ-compact non-atomic continuous EM; GLM score gaps.

## 2026-12-09 — two-point ρ Lipschitz in odds q and in H

### Verified (lean-wiki / Weight)
- `abs_exp_sub_le` (`|e^x−e^y| ≤ e^{max}·|x−y|`)
- `twoPointRho_abs_sub_le_of_q` / `_of_nonneg_t`
- `twoPointRho_abs_sub_le_of_H_at_zero`
- `twoPointRho_abs_sub_le_of_H` (`t≥0`: explicit Lip constant in `H`)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Wire `|Δw|` bound into adaptive ECM contraction off pilot-max.

## 2026-12-09 — two-point weight ΔH/Δρ decomposition

### Verified (lean-wiki / Weight)
- `twoPointRho_nonneg` / `twoPointRho_le_one`
- `twoPointWeight_abs_sub_le`
  (`|Δw| ≤ |ΔH| + max(H−L,H'−L)·|Δρ|` at fixed `L`)
- Compiles; feeds EmCouple adaptive triangle `|Δw|` term.

### Still open
- Lipschitz control of `|Δρ|` in `(H,q)`; close joint adaptive contraction.

## 2026-12-09 — adaptive ECM triangle seed (joint Lip)

### Verified (glm-oracle / EmCouple + EmCoupleLearned)
- `emCoupleTwoPoint_fixedState_prodAbs_le` (`(2/n)·|Δw|` at fixed state)
- `learnNearGapHyper_gap_lipschitz_of_pilotMax_lip` (state Lip via pilotMax Lip)
- `emCoupleAdaptiveNearGapMap_prodAbs_triangle`
  (same-θ ECM Lip + fixed-state hypersensitity; weight-diff control open)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Bound `|Δ twoPointWeight|` under near-gap hypers changes; close joint
  adaptive contraction off pilot-max; NPMLE; Winkler; σ-compact mixers.

## 2026-12-09 — pilot Lipschitz of near-gap hypers + finite Dirac EM moments

### Verified (glm-oracle)
- `DataDrivenLearning.inactivePilotFloor_lipschitz`
- `DataDrivenLearning.scalesFromPilots_A_lipschitz`
- `EmCoupleLearned.learnNearGapHyper_L_eq` / `_L_eq_of_pilots`
- `EmCoupleLearned.learnNearGapHyper_H_eq` / `_H_lipschitz`
- `EmCoupleLearned.learnNearGapHyper_gap_lipschitz`
  (`|Δ(H−L)| ≤ κ n |Δ pilotMax|`; seed for joint adaptive `(β,θ)` Lip)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Verified (lean-wiki / ContinuousMixedEM)
- `finiteAtomMeasure_eq_sum_dirac`
- `integrable_exp_moment_finiteAtomMeasure`
- `integrable_exp_completeLogMixedCont_finiteAtomMeasure`
  (concrete finite-Dirac mixer exponential-moment discharge)

### Still open
- Full multi-step joint `(β,θ)` Lip/contraction off the pilot-max event;
  NPMLE consistency beyond Lindsay packaging; Winkler PDF;
  σ-compact continuous mixers beyond finite Diracs; large-H EmWeight.

## 2026-12-09 — near-gap NPMLE packaging / meets estimated scales

### Verified (glm-oracle / EmpiricalBayesLearning)
- `learnNearGapCertificate_meets_estimated_scales`
- `universal_nt_sq_eq` / `universal_nearGap_Br_of_nonneg_delta`
- `npmleNearGapPipeline` +
  `concreteLearningRule_nonparametricMLE_nearGap`
  (data-driven near-gap finite-support rule tagged `nonparametricMLE`;
  pathwise meets estimated scales; full NPMLE consistency still open)
- `ebConsistencyObligation_holds_nearGap` (`Or.inr` packaging)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.
- P0 scan: no `sorry` / vacuous `True` learning predicates in GlmOracle Lean.

### Still open
- Full NPMLE consistency / recovery of oracle-admissible class;
  Winkler; concrete continuous-EM mixer moments; joint `(β,θ)` off
  pilot-max.

## 2026-12-09 — exponential-moment continuous Laplace integrability

### Verified (lean-wiki / ContinuousMixedEM)
- `exp_completeLogMixedCont_le` / `_le_mul` (`mixedNorm ≥ 1` ⇒ kernel ≤
  pure exponential decay)
- `integrable_exp_completeLogMixedCont_of_exp_moments` (support in
  `{λ>0}` + integrable `e^{-λ|b|-c·1_{b≠0}}` ⇒ integrable Laplace kernel)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Discharge exponential moments for concrete mixers; NPMLE; Winkler;
  multi-step joint `(β,θ)` off the pilot-max event.

## 2026-12-09 — adaptive near-gap ECM couple (pilotMax event)

### Verified (glm-oracle / EmCoupleLearned)
- `emCoupleAdaptiveNearGapMap` (state-dependent pilot readout → learn θ → ECM)
- `emCoupleAdaptiveNearGapMap_eq_frozen_of_constPilot`
- `learnNearGapHyper_eq_of_pilotMax_le` (hypers collapse on `pilotMax ≤ t`)
- `emCoupleAdaptiveNearGapMap_is_contraction_of_pilotMax_bound`
  (adaptive map contracts when all readouts obey the pilot-max bound and the
  universal scale-gap criterion holds)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Multi-step joint `(β,θ)` outside the pilot-max event; full exponential-moment
  continuous EM; NPMLE; Winkler.

## 2026-12-09 — general-measure EM packaging (integrability hyps)

### Verified (lean-wiki / ContinuousMixedEM)
- `integral_posteriorDensityCont_eq_one` (from `Z>0` alone)
- `observedLogLikCont_eq_emQ_add_entropy_posterior` (integrable ρ, ρ·f)
- `observedLogLikCont_ge_emQ_add_entropy` (Gibbs/KL; no compact support)
- `meanLamCont_posterior_nonneg` / `meanCCont_posterior_nonneg` (a.e. signs)
- `observedLogLikCont_mono_of_intrinsicHardSoft` (packages ELBO + Q-mono +
  variational under Laplace positivity + integrability + a.e. signs)
- `laplaceMassCont_pos_of_pos_measure_compact` (positive-measure compact
  `K ⊆ lamPos` + integrable kernel ⇒ `Z>0`)
- Compact-support theorems now specialize the general forms.
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.

### Still open
- Full exponential-moment / σ-compact integrability discharge; NPMLE
  consistency; Winkler; joint adaptive `(β,θ)`.

## 2026-12-09 — compact-support variational `ℓ≥Q+H` + observed EM mono

### Verified (lean-wiki / ContinuousMixedEM)
- `observedLogLikCont_ge_emQ_add_entropy_of_isCompact_support`
  (Gibbs/KL via `log x ≤ x−1`; arbitrary continuous strictly positive
  probability density on compact support)
- `observedLogLikCont_mono_of_intrinsicHardSoft_of_isCompact_support`
  (ELBO equality at posterior + Q-mono + variational inequality at
  updated coefficient with frozen E-step density)
- Axiom audit: `propext` / `Classical.choice` / `Quot.sound` only.
- `lake build LeanWikiLib.Analysis.LaplaceTransform.ContinuousMixedEM` OK.

### Still open
- General-measure posterior disintegration beyond compact support;
  NPMLE consistency beyond Lindsay packaging; Winkler; joint adaptive
  `(β,θ)`.

## 2026-12-09 — continuous Q-gap / Q-mono + mean nonnegativity

### Verified (lean-wiki / ContinuousMixedEM)
- `completeLogMixedCont_sub_eq_neg_intrinsicObj_sub`
- `integral_density_mul_intrinsicObj`
- `emQCont_sub_eq_neg_intrinsic_sub`
- `emQCont_le_intrinsicHardSoft`
- `emQCont_le_intrinsicHardSoft_posterior_of_isCompact_support`
- `meanLamCont_posterior_nonneg_of_isCompact_support` /
  `meanCCont_posterior_nonneg_of_isCompact_support`
- Prior: compact-support well-definedness + posterior ELBO identity
  (axioms: propext / Classical.choice / Quot.sound).

### Still open (superseded by next entry)
- Continuous variational inequality `ℓ ≥ Q+H` (Gibbs/KL) then
  compact-support observed mono; general-measure disintegration;
  NPMLE consistency; Winkler; joint adaptive `(β,θ)`.

## 2026-12-09 — compact-support well-definedness + continuous ELBO

### Verified (lean-wiki / ContinuousMixedEM)
- `integral_exp_completeLogMixedCont_pos_of_isCompact`
- `integrable_exp_completeLogMixedCont_of_isCompact_support` /
  `integral_exp_completeLogMixedCont_pos_of_isCompact_support`
- ELBO scaffolding: `laplaceMassCont` / `posteriorDensityCont` /
  `emQCont` / `entropyCont`
- `integral_posteriorDensityCont_eq_one_of_isCompact_support` /
  `observedLogLikCont_eq_emQ_add_entropy_posterior_of_isCompact_support`
- Continuous means / gap: `meanLamCont` / `meanCCont` /
  `completeLogMixedCont_sub`
  (axioms: propext / Classical.choice / Quot.sound).

### Verified (glm-oracle)
- `EmCoupleLearned.emCoupleLearnNearGapMap_is_contraction_of_scaleGap`
- `EmpiricalBayesLearning.learnNearGapCertificate_lindsay`
  (same axiom audit).

### Still open
- Continuous `emQCont` mono under intrinsic hard/soft;
  general-measure posterior disintegration; NPMLE consistency beyond
  Lindsay packaging; Winkler extreme support; joint adaptive `(β,θ)`.

## 2026-12-09 — continuous EM analytic bridge + frozen-θ EmCouple

### Verified (lean-wiki)
- `ContinuousMixedEM.continuousOn_mixedNorm_ne_zero` /
  `continuousOn_log_mixedNorm` / `completeLogMixedCont` /
  `integrableOn_log_mixedNorm_of_isCompact` /
  `integrableOn_completeLogMixedCont_of_isCompact`
- `finiteAtomMeasure` / `observedLogLikCont` /
  `integral_exp_completeLog_finiteAtomMeasure` /
  `observedLogLikCont_mono_of_finiteAtomMeasure`
- Weighted Dirac: `weightedAtomMeasure` /
  `meanLamMixed_eq_integral_fst` / `meanCMixed_eq_integral_snd` /
  `observedLogLik_weighted_mono_of_intrinsicHardSoft` /
  `observedLogLikCont_weighted_mono_of_intrinsicHardSoft`
  (axioms: propext / Classical.choice / Quot.sound).

### Verified (glm-oracle)
- `EmCoupleLearned.mkNearGapCertificate_gap_eq` /
  `emCoupleTwoPoint_learnNearGap_lipschitz` / `_is_contraction` /
  `emCoupleTwoPoint_learnHyper_*`
  (same axiom audit).
- `EmWeightLearnedGemCouple` one-step learned GEM couple (prior turn).

### Also verified
- `EmpiricalBayesLearning.learnHyperCertificate` /
  `_lindsay` / `_meets_estimated_scales` (support-2 Lindsay package).

### Still open
- General-measure continuous EM posterior mono; NPMLE consistency
  (existence/recovery beyond Lindsay packaging); Winkler extreme support;
  joint adaptive `(β,θ)` trajectories.

## 2026-12-08 — learned `(L,H,q)` EmWeight–GEM couple

### Verified
- `EmWeightLearnedGemCouple.monotoneDeletionCertificate_learnHyper_softThreshold_couple`
- `learnNearGapHyper` / `nearGapCertFromPilots` under `κ≥2`, `n t²≥2log2`
- `monotoneDeletionCertificate_learnNearGap_softThreshold_couple`
  (axioms: propext / Classical.choice / Quot.sound).

### Still open
- Continuous EM integrability / general-measure mono; NPMLE Lindsay;
  Winkler extreme support; multi-step joint `(β,θ)` trajectories.

## 2026-12-08 — signal-dependent B̂ scales

### Verified
- `DataDrivenScales.estimatedActiveTarget` / `_pos` / `_le_universal` /
  `_lt_universal_of_separation` /
  `tendsto_prob_estimatedActiveTarget_lt_universal_iid`
  (axioms: propext / Classical.choice / Quot.sound).
- `DataDrivenLearning.scalesFromPilotsActive` /
  `scalesFromPilotsActive_stricter_than_scalesFromPilots` /
  `learnedWeight_meets_true_of_scalesFromPilotsActive`
  (same axiom audit).
- Dependent modules `EmWeightNearGapGaussian`, `EmWeightGemCouple`,
  `EmWeightScaleLearnedGaussian` rebuild clean.

## 2026-12-08 — monotone thresholding EM iteration (continued)

### Corrections
- Learning interfaces: vacuous `True` predicates removed earlier; constructive
  feasibility map excluded from `ConcreteLearningRule`.
- Popoviciu gap documented as sufficient, not necessary.
- Probabilistic transfer tied to true support `Sₙ` via
  `IndexedSoftThresholdExperiment`.
- Open goals no longer encoded as `False` /
  tautological `P ≤ α → P ≤ α`.

### Verified this session
- `EndogenousBetaMin.hardThreshold_support_eq_of_separation` (build + axioms).
- `GaussianMax`: `ExtremeValueInProbability`, `stdNormalCdf`,
  `extremeValueRatio_of_exactEV`, `extremeValueRatio_mem_Icc_of_bounds`,
  Chernoff tails `gaussianReal_ge_le_exp` /
  `gaussianReal_abs_ge_le_two_exp` /
  `gaussianReal_abs_ge_le_two_exp_of_inv_n`,
  Finset union `inactive_max_tail_le_chernoff_union` /
  `inactive_max_tail_le_two_p_exp`,
  upper envelope `two_p_exp_le_pow_of_scale` /
  `tendsto_two_p_exp_of_scale` /
  `tendsto_inactive_max_upper_envelope`,
  density lower bounds `gaussianPDFReal_antitoneOn_Ici` /
  `gaussianReal_Icc_ge_mul_pdf` / `gaussianReal_ge_ge_mul_pdf`,
  lower-scale algebra `p_exp_ge_pow_of_lower_scale`
  (axioms: propext/choice/Quot.sound only).
- `BoundedWeightImpossibility`: corrected `InactiveGaussianLawGoal` to
  include `HasLaw` + `iIndepFun` (was incorrectly ∀ arbitrary `Z`);
  `selection_prob_le_of_productBound`;
  pathwise `softThresholdSupportEq_subset_inactive_pilots`;
  independence factorization `inactive_pilots_measure_eq_prod` /
  `inactive_pilots_measure_eq_pow`; `hasLaw_inactive_abs_le`.
  Lower-EV helpers: `one_sub_pow_le_exp`, `max_cdf_le_exp_of_product`.
  CDF identities: `stdNormalCdf_neg`,
  `stdNormal_abs_le_eq_inactivePilotFactor`,
  `gaussianReal_invN_abs_le_eq_inactivePilotFactor`.
  Lower density rewrite: `invN_width_sq_expansion`,
  `invN_density_prefactor`, `gaussianReal_invN_ge_ge_density`,
  `GaussianMaxLowerDensityRewriteGoal_holds`.
  Lower asymptotics: `tendsto_half_delta_mul_sub_sqrt`,
  `tendsto_rpow_div_exp_sqrt_log`,
  `tendsto_rpow_div_exp_const_sqrt_log`.
  Lower envelope assembly: `p_mul_tail_ge_of_lower_scale`,
  `tendsto_lower_scale_density_envelope`,
  `tendsto_p_mul_tail_of_lower_scale`,
  `tendsto_p_mul_abs_tail_of_lower_scale`,
  `tendsto_exp_neg_p_mul_abs_tail_of_lower_scale`,
  `tendsto_inactive_max_lower_envelope` (under uniform `(1-α)^p` bound).
  Independent inactive-max product: `inactive_max_lt_eq_one_sub_pow`,
  `tendsto_inactive_max_lt_of_lower_scale`,
  `tendsto_inactiveMax_lt_of_lower_scale` (via `inactiveMax`),
  `tendsto_ev_ratio_le_one_sub_of_lower_scale` (ratio lower half),
  `tendsto_ev_ratio_ge_one_add_of_upper_scale` (ratio upper half).
- `PriorFeasibility.certificate_induces_normalized_prior` /
  `admissible_nonempty_normalized`.
- Numerical: orthogonal / Bregman identities to ~1e-13; expanded method
  comparison (incl. adaptive LASSO + oracle benchmark) written to
  `experiments/results_monotone_threshold_em.json`. Homogeneous-weight GEM
  over-deletes; post-convergence threshold / adaptive LASSO fare better in
  this design — confirms sparsification need not improve oracle recovery.

### Still open
- Fixed-`Ω` `EndogenousSeparationGoal` for non-product models; endogenous
  (iteration-dependent) GEM budgets beyond exogenous univ lower bounds.
- Local/tilted-variance EmWeight for data-learned mixers (global Popoviciu
  route for large-H certificates formally obstructed);
  NPMLE Lindsay consistency; general-measure `w'=−Var`.
  (EBConsistencyGoal inhabited via empiricalBayesMarginal tag; learnHyper
  collapses to univ mixer on pilotMax; EmWeight two-point + ECME + GEM closed.)

### Newly closed (scale-learned fixed-shape EmWeight)
- `EmWeightScaleLearnedGaussian.emWeightConcentrationGoalInProb_scaleLearned_iid`:
  `λ̂ = κ n · inactivePilotFloor · φ/φ(0)` with fixed `(L,H,q)`; collapses to
  two-point EmWeight on `pilotMax ≤ t`.
- Bypasses large-H certificate odds explosion while remaining data-dependent.

### Newly closed (tilted local variance / Lip infrastructure)
- LeanWiki `twoPointSizeBiasedVar_le_tiltB_mul_gap_sq` /
  `tiltB_div_sum_le_exp_gap` / `twoPointSizeBiasedVar_le_exp_gap` /
  `twoPointWeight_lipschitz_of_var_bound` /
  `twoPointWeight_diff_le_exp_gap_at_zero`.
- `EmWeightCertificateObstruction.tiltedLip` /
  `tiltedLip_le_popoviciu_of_small_odds` /
  `mkCertificate_weight_diff_le_tilted`: tilted Lip beats Popoviciu when
  `q H / L ≤ 1/4`; remaining gate is certificate odds small enough.

### Newly closed (first EM soft-threshold GEM surplus)
- LeanWiki `softThresholdObj_pilot_gap_of_le(_nonneg|_ge_half)`.
- `GemBudgetSeparation.improvementBudget_pilot_to_zero_eq` /
  `_nonneg` / `_ge_half`: when `|Zⱼ| ≤ wⱼ/n`, pilot→0 orthogonal
  improvement budget is ≥ `(1/2) Σ wⱼ|Zⱼ|`.
- `monotoneDeletionCertificate_of_pilot_to_zero`: first EM iterate on a
  fully soft-thresholded-to-zero design yields a GEM certificate (cost 0).
- `tendsto_prob_monotoneDeletion_iid_pilot_to_zero`: in-prob under iid
  inactive Gaussians with homogeneous `κ n t` weights (`1 < κ`).
- `softThresholdMStep` / `improvementBudget_pilot_to_soft_nonneg`: general
  (active+inactive) first soft-threshold EM surplus is nonnegative.
- `monotoneDeletionCertificate_of_separation_softThreshold`: under separation
  and inactive weight floor `b ≤ w/n`, the soft-threshold M-step is a GEM
  certificate (inactive coordinates already zero).
- `tendsto_prob_monotoneDeletion_iid_softThreshold`: in-prob sandwich from
  `endogenousSeparationGoalIndexed_iid_of_betaMin_margin` under homogeneous
  `κ n t` weights (`1 < κ`); axioms propext/choice/Quot.sound only.

### Newly closed (near-gap pathwise EmWeight)
- `twoPointWeight_diff_le_gap`: diameter `|φ(t₁)−φ(t₂)| ≤ H−L`.
- `weightError_le_of_pilotError_nearGap` /
  `admissible_of_pilotError_nearGap`: shape-normalized EmWeight under
  `H ≤ A+1/t`, with inactive error `≤1/t` and active diameter `H−L`
  (beta-min threshold `(κ+1)t + max(1/(nt),(H−L)/n)`).

### Newly closed (near-gap certificate + in-prob EmWeight)
- `qLo_le_qHi_nearGap` / `mkNearGapCertificate`: constructive feasibility for
  `H=A+1/r` under `A/B≥2` and `B r ≥ 2 log 2` (odds-ratio ≤ κ=2 corner `<1`).
- `mkNearGapCertificate_emWeightHyps`: certificate implies EmWeight hyps
  `A≤φ(r)`, `A≤φ(0)`, `H≤A+1/r`.
- `referenceRecovers_of_pilotError_nearGap` /
  `emWeightConcentrationGoalInProb_nearGap_iid` /
  `emWeightConcentrationGoalInProb_mkNearGap_iid`: in-prob sandwich
  (fixed shape and per-index certificates). Axioms: propext/choice/Quot.sound.

### Newly closed (tilted-odds emptiness + near-gap inactive margin)
- `tiltedOdds_gt_sep_envelope`: every two-point certificate satisfies
  `q H/L > (A−B) r e exp((A−B)r)`; controlled odds `≤1/4` is empty once the
  envelope exceeds `1/4` (`not_tiltedOdds_le_quarter_of_*`).
- `nearGapH = A+1/r`; `twoPointWeight_diff_le_nearGapH`: inactive increment
  `≤ 1/r` on `[0,r]`.
- `nearGap_scaled_error_le_inv_t` / `nearGap_inv_t_lt_inactive_slack`:
  shape-normalized inactive error `≤1/t` beats slack `(κ−1) n t` when
  `(κ−1) n t² > 1`. Active-branch near-gap EmWeight still open.

### Newly closed (frozen-weight multi-iterate GEM)
- `improvementBudget_to_soft_nonneg`: soft-threshold M-step improves
  orthogonal weighted-abs from an arbitrary previous iterate (frozen w).
- `monotoneDeletionCertificate_of_separation_softThreshold_from`: under
  separation + inactive floor, any previous vector yields a GEM certificate
  for the soft-threshold M-step.
- `inactive_weight_floor_of_le` /
  `monotoneDeletionCertificate_of_separation_softThreshold_weightRefresh`:
  inactive-monotone weight refresh preserves GEM certificates.
- `EmWeightGemCouple.monotoneDeletionCertificate_emWeight_softThreshold_couple`:
  endogenous shape-normalized EmWeight refresh after soft-threshold zeros
  inactives; next soft-threshold is a GEM certificate. Learned `(L,H,q)`
  coupling still open.
- Re-executed `experiments/sim_monotone_threshold_em.py` →
  `results_monotone_threshold_em.json` (orthogonal deletion / Bregman identities
  max abs err ~1e-13; method comparison n=80,p=30,s=5,reps=40).

### Newly closed (controlled-odds tilted EmWeight)
- LeanWiki `twoPointWeight_diff_le_tilted`: global nonnegative tilted Lip
  `|φ(t₁)−φ(t₂)| ≤ (q H/L)(H−L)² |t₁−t₂|`.
- `EmWeightTiltedOddsGaussian.admissible_of_pilotError_tiltedOdds` /
  `referenceRecovers_of_pilotError_tiltedOdds` /
  `emWeightConcentrationGoalInProb_tiltedOdds_iid`: shape-normalized
  two-point EmWeight under `noiseScaleFitsTilted` (weaker than Popoviciu
  whenever `q H/L ≤ 1/4`). Does **not** rescue `mkCertificate` odds.
  Axioms: propext/choice/Quot.sound only.

### Newly closed (large-H certificate Lip obstruction)
- `EmWeightCertificateObstruction.mkCertificate_L_le_quarter_H` /
  `twoPointLip_mkCertificate_ge_H_sq` /
  `noiseScaleFitQuantity_mkCertificate_univ_ge` (≥ `(9/32) κ² n t²`) /
  `eventually_not_noiseScaleFitsLip_mkCertificate_univ`.
- Formal negative result: global Popoviciu cannot transfer EmWeight along
  `mkCertificate ∘ trueScalesUniversal` when `n t² → ∞`.

### Newly closed (RQ8 continuous Dirac specialization)
- LeanWiki `ContinuousMixedEM.finiteAtomicContinuousSpecialization_holds` /
  `truncatedContinuousVariationalSpecialization_holds`: finite/truncated
  atomic mixers are discharged specializations of the continuous problem.
- General-measure integrability / posterior disintegration still open.

### Newly closed (RQ8 truncated E-step / Finset ELBO interface)
- LeanWiki `MixedMeasureEM.elbo₀_mono_of_intrinsicHardSoft_mstep_finset_support`
  / `observedLogLik_ge_elbo₀_after_intrinsicHardSoft_finset_support` /
  `variational_mono_of_intrinsicHardSoft_finset_support`: truncated weights
  raise the `entropy₀` ELBO under intrinsic hard/soft M-step; updated
  likelihood dominates that ELBO (exact ℓ mono still needs the posterior).
- Axiom audit: propext / Classical.choice / Quot.sound only.

### Newly closed (EB consistency + learnHyper collapse)
- `scalesFromPilots_eq_trueUniversal_of_pilotMax_le` /
  `learnHyper_eq_univ_of_pilotMax_le`.
- `concreteLearningRule_empiricalBayesMarginal` /
  `ebConsistencyObligation_holds` / `ebConsistencyGoal_holds`.

### Newly closed (spike GEM budget witness)
- `spikeBudgetQ` / `improvementBudget_spike_of_ne`.
- `tendsto_prob_monotoneDeletion_iid_spikeBudget'`: concrete exogenous
  surplus inhabiting in-prob GEM coupling under βmin.

### Newly closed (active-pilot envelope)
- `activePilotMin` / `activePilotMin_gt_of_separation`.
- `activeTarget_lt_n_mul_activePilotMin_of_separation`.
- `tendsto_prob_activePilotMin_gt_universal_iid` under eventual `βmin>2t`.
- RQ8 continuous/general-measure exact observed EM; hyperparameter learning.
  (Finite `(λ,c)` observed mono + truncated Finset ELBO variational mono
  closed; exact continuous/general-measure ℓ mono still open.)

### Newly closed (shape-normalized two-point EmWeight)
- `EmWeightTwoPointGaussian.emWeightConcentrationGoalInProb_twoPoint_iid`:
  `λ*_j=κ n t·φ(|βⱼ|)/φ(0)`, `λ̂ⱼ=κ n t·φ(|Zⱼ|)/φ(0)` with
  `φ=twoPointWeight L H q`, under `noiseScaleFitsLip` and strengthened βmin.
- `noiseScaleFitsLip_of_lt_bound` /
  `eventually_noiseScaleFitsLip_of_tendsto_zero`: `t→0` discharges the
  Lip-fit hypothesis on typical `(n,p)` regimes.
- Axiom audit: propext / Classical.choice / Quot.sound only.

### Newly closed (data-dependent EmWeight)
- `EmWeightDataDependentGaussian.emWeightConcentrationGoalInProb_dataDep_iid`:
  `λ̂ⱼ=κ n(t+α|ωⱼ|)` with `0<α<1−1/κ` under `βmin>(κ+1+κα)t`.

### Newly closed (in-prob GEM budget coupling)
- `eligibleDeletionCost_le_p_mul_sq` / `_of_separation_budget_univ`.
- `tendsto_prob_monotoneDeletion_iid_of_betaMin_budget`: under eventual
  `βmin>2t` and pathwise budget ≥ `(n/2)·p·t²`,
  `P(monotoneDeletionCertificate)→1` on iid N(0,1/n).

### Newly closed (nonempty EmWeight + GEM budget + misspec)
- `EmWeightBetaMinGaussian.emWeightConcentrationGoalInProb_betaMin_iid`:
  under eventual `βmin>(κ+1)t` and constant `λ̂=λ*=κ n t`,
  `P(admissible ∩ reference recovers S)→1` on iid N(0,1/n) noise.
- Deterministic certificates:
  `referenceRecovers_noise_of_pilotError_betaMin`,
  `admissible_of_pilotError_betaMin`.
- `GemBudgetSeparation.monotoneDeletionCertificate_of_separation_budget`:
  `ExactSupportSeparation` + budget ≥ `(n/2)·(#Sᶜ)·b²` ⇒ full inactive
  deletion is a monotone GEM certificate.
- `EmWeightMisspecGaussian.emWeightConcentrationGoalInProb_misspec_iid`:
  constant `λ̂=κ̂ n t ≠ λ*=κ n t` (`1<κ̂<κ`) under strengthened
  `βmin>(2κ−κ̂+1)t`.
- Axiom audit: propext / Classical.choice / Quot.sound only.

### Newly closed (C9a / EndogenousSeparation packaging)
- `tendsto_prob_inactive_control_of_noise_cutoff`.
- `exactSupportSeparation_of_uniform_pilot_error` (βmin > 2t certificate).
- `endogenousSeparationGoal_of_inactive_active` (assembles the Goal).
- `tendsto_prob_exactSeparation_of_pilot_error` /
  `endogenousSeparationGoal_of_pilot_error_threshold`
  (statistical C9a under pilot-error concentration + eventual βmin margin).
- LeanWiki: `tendsto_prob_forall_abs_le_universal_threshold` / `_iid`.
- glm-oracle: `tendsto_prob_centered_pilot_error_iid` and
  `endogenousSeparationGoalIndexed_iid_of_betaMin_margin`
  (indexed C9a inhabitation on iid N(0,1/n) product).

### Newly closed (C9b Borel–Cantelli packaging)
- LeanWiki `BorelCantelliSelection`: summable failures ⇒ a.e. eventual success
  (`ae_eventually_mem_success`); concrete summability open.

### Newly closed (EmWeight in-probability packaging, P0)
- `EmWeightConcentrationGoalInProb` / `IndexedSoftThresholdExperimentGrows`
  (pathwise reference recovery replaced by high-prob joint event).
- Null iid Gaussian inhabitation:
  `emWeightConcentrationGoalInProb_null_iid`,
  `tendsto_prob_trueSupport_null_iid`.

### Newly closed (ConcreteLearningRule / ECME estimated scales)
- `DataDrivenLearning.scalesFromPilots` (universal + pilot-max floor).
- `concreteLearningRule_emECME`, `learningConsistencyObligation_holds`
  (meets estimated scales pathwise).
- `learnedWeight_meets_trueUniversal` (pathwise transfer to universal-calibrated
  true scales when `1 < κ₀ ≤ κ`).
- `EmWeightBridge.uniformWeightError_le/lt_of_uniformPilotError*`.

### Newly closed (DataDrivenScales inactive concentration)
- `pilotMaxAbs_le_iff` / match to LeanWiki `inactiveMax`.
- `inactiveTarget_ge_n_mul_pilotMax` (κ≥1 algebraic envelope).
- `tendsto_prob_pilotMaxAbs_le_universal_iid`.
- `tendsto_prob_inactiveTarget_ge_n_pilotMax_iid`.

### Newly closed (RQ8 mixed-measure witness, algebraic)
- `mixedNorm = 1 + 2 e^{-c}/lam` and positivity
  (`MixedMeasureHierarchy`).
- C10 degeneration: `g = 0` ⇒ intrinsic hard/soft = soft candidate.
- Global M-step: `isMinOn_intrinsicHardSoft`; auxiliary Q maximized by
  hard/soft (`isMaxOn_auxiliary_of_intrinsicHardSoft`).
- Rate-only finite mixer observed-likelihood mono after soft M-step
  (`MixedMeasureEM.observedLogLik_mono_of_softCandidate_mstep`).
- General finite `(λ,c)` observed-likelihood mono after intrinsic hard/soft
  (`MixedMeasureEM.observedLogLik_mono_of_intrinsicHardSoft_mstep`).

### Newly closed (EndogenousSeparation packaging)
- Bonferroni: `tendsto_prob_inter_of_tendsto_one_measurable` and
  `endogenousSeparation_of_inactive_active_events`.
- Deterministic βmin→active margin:
  `active_margin_of_betaMin_estimation`,
  `exactSupportSeparation_of_betaMin_and_inactiveMax`
  (axiom audit: propext/choice/Quot.sound).
- Conditional active-margin concentration:
  `tendsto_prob_active_margin_of_estimation`
  (pathwise βmin margin + estimation event →1).
- LeanWiki: `tendsto_prob_T_le_universal_threshold` under EV.

### Newly closed (RQ8 algebraic core)
- Orthogonal mixed L1+L0 M-step: `f(0)−f(u)=(a/2)u²−g` and
  `|Z|>w/a+√(2g/a)` characterization
  (`LeanWikiLib.Optimization.IntrinsicThreshold`,
  `GlmOracle.IntrinsicThresholdMStep`).
- Operator cases: `|Z|≤w/a+√(2g/a)` ⇒ hard/soft returns 0;
  `|Z|>w/a+√(2g/a)` ⇒ returns soft candidate
  (`intrinsicHardSoft_eq_zero_of_abs_le` / `_eq_soft_of_abs_gt`).

### Newly closed
- `InactiveGaussianLawGoal_holds` / `BoundedWeightGaussianTailGoal_holds`.
- `extremeValueInProbability_inactiveMax` + `GaussianMaxExtremeValueGoal_holds`
  (`n T²/(2 log p) →ₚ 1` on canonical iid inactive Gaussians; axiom audit
  `propext`/`Classical.choice`/`Quot.sound` only).
- `tendsto_n_mul_T_le_of_extremeValue`: under EV + `p→∞`, fixed `M` satisfies
  `P(n T ≤ M) → 0` (probabilistic bounded-weight obstruction).
- `tendsto_null_softThreshold_of_extremeValue`: null soft-threshold recovery
  under weights `≤ M` has probability → 0 under EV.

## 2026-12-09 — Path B numerical revalidation (RAM-gated)

### Path selection
- FreePhysicalMemory after lean/lake kill: **0.34–0.52 GB** at session start (later ~0.24 GB during run; ~1.29 GB after Python exit). Threshold for Path A: ≥2.5 GB. **Path A skipped** (no `lake`/`lean`).
- Path B executed under objective requirement when RAM low.

### Command
```
cd glm-oracle/experiments
python sim_monotone_threshold_em.py
```
- Interpreter: Python 3.12.10; NumPy 2.1.3.
- Exit code: 0. Runtime ~2.4 s.
- Wrote `experiments/results_monotone_threshold_em.json`.

### Outcome (bit-identical to prior seeded artifact, seed `20261208`)
- Orthogonal deletion identity: `n_checks=50`, `max_abs_err=1.1368683772161603e-13`, `median_abs_err=1.4210854715202004e-14`.
- General-design Bregman: `n_checks=40`, `max_abs_err=3.1086244689504383e-15`, `median_abs_err=8.326672684688674e-16`.
- Method comparison (n=80, p=30, s=5, reps=40, homogeneous `w=sqrt(n log p)`):
  - `em_lasso` support_eq=0.15; `monotone_threshold_gem`=0.0 (mean FN 1.575); `sufficient_improvement_gem`=0.225; `post_convergence_threshold`=1.0; `adaptive_lasso`=0.975; `oracle_unpenalized`=1.0.
- Manuscript §Numerical: **not synced** (values unchanged).
- No commit. No Winkler paywall attempt. No Lean.

## 2026-12-09 — Session: monotone F_z + activation defs + semantic reclass

### LeanWiki
- **Verified:** `MonotoneMagnitudeIterate` (greatest/least fixed points of `F_z(t)=max(0,z-w(t)/a)`; antitone from `z`, monotone from `0`; continuous `w` ? fixed points). `lake build …:olean` + `AxiomAuditMonotoneMagnitudeIterate` EXIT=0; axioms ? {propext, Classical.choice, Quot.sound}.
- **Verified (partial Block B):** `ActivationCostTwoPoint` defs `twoPointPenalty` / `twoPointActivationCost`, zeros, contact exactness, continuous majorant; re-export `w'=-Var`. Build + axiom audit EXIT=0. Pending: `?'=w`, `g'=t Var`, `g=0`, `g=KL`.

### glm-oracle
- Semantic docstring reclassification of `npmleNearGapPipeline`, `emECMEPipeline`, `ebMarginalPipeline` as feasibility/transfer (not NPMLE/EB/ECME maximizers). Mathematical theorems preserved.
- `SESSION_REPORT.md` written.
- Dirty `LearnOracleSupport` CLT/measurability work remains local; disk pressure blocked some olean rebuilds earlier.

### Next
1. Finish `HasDerivAt` for activation cost (eta-safe).
2. Audit/package joint Fin-s calibrated oracle + limit estimator measurability.
3. Block B support stabilization / discontinuous majorant.
