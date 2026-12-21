# Sequential Fisher selection with vanishing data dependence

Issue #38. Analytical proof. The abstract iteration is tracked separately in
[LeanWiki #51](https://github.com/ljofreflor/lean-wiki/pull/51).
All limits in the iteration index below are at fixed design.

## 1. Functional and a deterministic positive start

For $0<r<d$ and $0<B<A$ put
$f(\lambda)=\lambda(\lambda-A)e^{-r\lambda}$,
$h(\lambda)=\lambda(B-\lambda)e^{-d\lambda}$ on the positive half-line.
Write $\langle v,g\rangle=\int_0^\infty v g$. Optimize over probability densities
$g=u^2$ with $u\ge0$, $u\in H^1(0,\infty)$, $\|u\|_2=1$. Define

$$
N(g)=\min(\langle f,g\rangle,\langle h,g\rangle),\quad
D(g)=1+A^2\|u'\|_2^2,\quad J(g)=N(g)/D(g).
$$

This chooses a coordinate and a Fisher penalty, without specifying a reference probability.
The two margins encode the desired statistical behavior. They are design inputs.
For the Fisher motivation see [2]. The objective and the adaptive argument below are our construction.

A strictly positive start exists. Fix $0<L<B$ and take $H>A$. A positive mass ratio
$t$ on the high versus low point must lie between $-f(L)/f(H)$ and $h(L)/(-h(H))$.
The ratio of upper to lower bound diverges as $H\to\infty$ since $d>r$.
Replace the two atoms by squared smooth unit bumps with disjoint sufficiently small
supports and the same normalized masses. Both strict inequalities persist by continuity.
Use $c=J(g_{\rm seed})>0$ or any smaller positive certified bound. This is a numerical
start, not a mixture family imposed on the solution. Any positive initial value
$q_0\le R=\sup J$ works. One may replace a nonpositive proposed start by $c$.
Write $M=\max(\|f\|_\infty,\|h\|_\infty)>0$.

## 2. Attainment, identification and compactness

Set $E(w)=\|w\|_2^2+A^2\|w'\|_2^2$. Extend $N$ by the same formula to
unnormalized squares. Then $R=\sup_{E(w)=1}N(w^2)>0$ by homogeneity.
Take any maximizing sequence of densities $g_i$ and put
$w_i=\sqrt{g_i}/\sqrt{D(g_i)}$. Extract a weakly convergent subsequence in
$H^1$ and, by local compactness on bounded intervals [3] and diagonal extraction,
a strongly convergent subsequence in every local $L^2$. Since $f,h$ vanish at
infinity, the outside integrals are bounded by the tail suprema times
$\|w_i\|_2^2\le1$. Hence the weak limit $w$ has $N(w^2)=R$.
Lower semicontinuity gives $E(w)\le1$ and strict inequality contradicts the
supremum by rescaling. Weak convergence with convergence of Hilbert norms is
strong. Renormalizing by $\|w_i\|_2$ now gives strong $H^1$ convergence of the
original square roots and $L^1$ convergence of densities along the subsequence.

Here is a common argument for the optimum and the inner updates. For $q>0$
and continuous $V$ vanishing at infinity consider

$$
L=\sup_{\|u\|_2=1}\{N(u^2)+\langle V,u^2\rangle-qA^2\|u'\|_2^2\}.
$$

If $L>0$, maximizing sequences are bounded in $H^1$. The same local compactness
argument and lower semicontinuity give a weak limit whose displayed functional
is at least $L$. Its norm must equal one by homogeneity. Equality also forces
convergence of derivative norms, hence strong convergence on the subsequence.
For the original optimizer take $q=R,V=0$, giving $L=R$.

Replace an optimizer by its absolute value. On the tangent space to the unit
sphere, zero lies in the convex hull of the derivatives of the active branches.
Otherwise a separating direction would increase all active branches along a
normalized variation, while inactive branches retain their strict slack.
Thus for some $\theta\in[0,1]$ supported on active branches, $U=\theta f+(1-\theta)h+V$
satisfies, for every $v\in H^1$,

$$
q A^2\int u'v'+L\int uv=\int Uuv .
$$

The multiplier follows by testing with $u$. The weak identity implies $u''=(L-U)u/(qA^2)$
and the natural boundary condition $u'(0)=0$ for potentials continuous up to zero.
Local regularity gives a classical solution. A zero of a nonnegative solution
would have zero derivative and contradict ODE uniqueness. Thus $u>0$.
On a tail $u''\ge L u/(2qA^2)$. Comparing to the decaying exponential with the
same left value bounds $u$ above by that exponential. Indeed the difference
cannot have a positive interior maximum and tends to zero by $H^1$ integrability
and uniform continuity. All polynomial moments are finite.

For two positive optima $g_1,g_2$, the half mixture is admissible by the
pointwise Cauchy inequality for $(g')^2/g$. Equality in convexity of
$4\|(\sqrt g)'\|_2^2$ requires equal logarithmic derivatives almost everywhere,
hence equal normalized densities. Since $N$ is concave, the inner objective
is strictly improved by mixing distinct optima. This proves uniqueness,
including that of $g_*$ at $q=R,V=0$. Consequently every maximizing sequence
has a subsequence converging to this same target, precisely the identification
input used in the abstract proof.

## 3. Safeguarded adaptive iteration

<!-- Cite [1] for the residual transformation. The safeguard, estimate and adaptive application are proved here. -->

At iteration $k$ propose $g_k$ maximizing $N(g)-q_k D(g)+v_k(g)$ to additive
tolerance $b_k\ge0$. The score $v_k$ can depend on the observations and the entire
past. Assume $v_k(g_k)-v_k(g_*)\le a_k$ and $e_k=a_k+b_k\ge0$ tends to zero.
Set $q_{k+1}=\max(q_k,J(g_k))$. This safeguard keeps $q_0\le q_k\le R$.
For the classical fractional residual see [1].

Comparison with $g_*$ gives

$$
R-q_k\le (R-q_k)D(g_*)\le N(g_k)-q_kD(g_k)+e_k .
$$

Hence $q_0D(g_k)\le M+e_k$ and $J(g_k)\ge q_k-e_k$. In particular

$$
q_0(R-q_k)\le (M+e_k)(q_{k+1}-q_k)+q_0e_k .
$$

The increments vanish by bounded monotonicity. Thus $q_k\to R$ and
$J(g_k)\to R$, even for rejected proposals. Section 2 applied to every
subsequence proves $\sqrt{g_k}\to\sqrt{g_*}$ strongly in $H^1$ and
$g_k\to g_*$ in $L^1$. Neither the data nor admissible initialization changes
the target. When $e_k=0$ the gap contracts by at most $1-q_0/M$ per step.
The estimate gives a perturbed recursion for positive errors, without a
uniform rate in sample size. If $e_k<q_0$ then $N(g_k)>0$ at that very step.

This is a statement about values, not derivatives. Uniformly vanishing
functions such as $\sin(kz)/k$ can retain a nonvanishing derivative at zero.

## 4. One concrete posterior-driven update

<!-- Cite [4] for the E step and [5] for the one-step sparse estimation context.
Neither paper is a source for this bounded posterior feedback rule. -->

Fix $n,p$ and a pilot $Z$. Start $\beta^0=Z$ and choose any previous probability
density on the positive ray with finite positive first moment. With $g_{-1}$
denoting this initialization, form the averaged E-step posterior

$$
P_k(ds)=\frac1p\sum_{j=1}^p
\frac{s e^{-s|\beta^k_j|}g_{k-1}(s)\,ds}
{\int t e^{-t|\beta^k_j|}g_{k-1}(t)\,dt}.
$$

Use $0\le\eta_k\le q_0/2$ with $\eta_k\to0$, for example $q_0/(k+2)$, and set

$$
V_k(\lambda)=\eta_k\int e^{-\lambda s/A^2}P_k(ds),
\qquad v_k(g)=\langle V_k,g\rangle .
$$

The kernel is a modeling choice. It uses the posterior without specifying a
reference distribution. Dominated convergence gives continuity and decay at
infinity because $P_k$ assigns mass one to strictly positive rates.
The oscillation is at most $\eta_k$. Solve the inner problem exactly.
Its $L_k$ from Section 2 is at least $q_k$ by testing with $g_*$ and using
$V_k\ge0$. Thus each update exists, is unique, has full support and all moments.
Section 3 gives both strict margins at every step and the same deterministic
limit for every pilot. This also works for any other continuous potential
vanishing at infinity with the same pointwise bounds.

For clarity, the raw EM term $\int\log g\,dP_k$ has no such uniform oscillation
bound. Multiplying it by a small positive number alone does not establish the
hypotheses. This algorithm is a modified update. Monotonicity of the original
observed likelihood is not claimed.

## 5. Coupled coefficient dynamics

Let $M_i(g,t)=\int \lambda^i e^{-\lambda t}g(\lambda)\,d\lambda$ and
$W_g=M_2/M_1$. Refresh the weights after each prior update and set

$$
\beta_j^{k+1}=S(Z_j,W_{g_k}(|\beta_j^k|)/n),\qquad
S(z,a)=\operatorname{sign}(z)(|z|-a)_+ .
$$

The square roots have uniformly bounded $H^1$ norms since $q_0D(g_k)\le M+q_0/2$.
On a common tail $\max(|f|,|h|)\le q_0/4$, so $L_k-U_k\ge q_k/4$.
The comparison in Section 2 with decay exponent $1/(2A)$ and the uniform
one-dimensional Sobolev bound give a common exponential envelope there.
Consequently $g_k\to g_*$ in $L^1$ weighted by $1+\lambda^2$.
Both tilted moments converge uniformly on compact nonnegative intervals
and the limiting denominator is bounded away from zero there.

For each coordinate with $z=|Z_j|$, the magnitude maps
$T_k(t)=(z-W_{g_k}(t)/n)_+$ converge uniformly on $[0,z]$ to $T_*$.
They are nondecreasing because $W'_g(t)$ is minus the variance under the
density proportional to $\lambda e^{-\lambda t}g(\lambda)$.
If the magnitude sequence had distinct lower and upper limits, each point
strictly between them would be fixed by $T_*$. Indeed a strict inequality
in either direction eventually prevents a crossing in the opposite direction
by monotonicity. A positive interval of fixed points would force
$W_{g_*}(t)=n(z-t)$ there. Both sides are real analytic on $(0,\infty)$
by the Laplace transform formula, so the identity would hold even for
$t>z$, contradicting positivity. Thus each coordinate converges, and the
limit solves the fixed-point equation with $g_*$. This does not prove
independence of the coefficient limit from all initializations.

For fixed deterministic starting inputs, finite iterates are measurable in
the pilot. In detail, convergence of previous densities in weighted $L^1$
and of coefficients implies total variation convergence of the normalized
posterior by dominated convergence and positivity of denominators. For
the first step only a fixed finite first moment is needed. Potentials therefore
converge in sup norm. For converging positive $q$ and such potentials, the
inner optimizers are bounded in $H^1$ by the preceding estimate. Their
objective values at the limiting parameters differ from the moving values
by $o(1)$ uniformly on this bounded set. Testing against the limiting optimizer
shows they form a maximizing sequence for the limiting problem. Section 2,
uniqueness and the common envelope give weighted $L^1$ continuity.
Induction gives continuity of each finite fit and measurability of its limit.

## 6. Statistical consequence

Use $n,p\to\infty$, $p\ge2$, independent $N(0,1/n)$ errors in $Z=\beta^*+\omega$,
$r=\sqrt{2(1+\delta)\log(p)/n}$ for fixed $\delta>0$, $d=r+1/(2n)$,
$A=nr+1$, $B=1/2$. Eventually assume every nonzero signal has magnitude
at least $2r+1/n$. Since $N(g_k)>0$, $W_{g_k}(r)>A$ and $W_{g_k}(d)<B$
simultaneously for every step. On $\|\omega\|_\infty\le r$, null pilots have
magnitude at most $r$ and are killed at every step. Active pilots have
magnitude at least $d+1/(2n)$, so each update stays within $1/(2n)$ of
its original pilot and has magnitude at least $d$ by induction.
The same closed bounds persist at the limit.

The Gaussian union bound gives failure probability at most $2p^{-\delta}$.
For any measurable choice of a positive iterate or the limit, selection
is consistent. On a deterministic block of $s$ distinct active coordinates
with fixed $s$, the scaled error differs from the exact standard Gaussian
vector by at most $1/(2\sqrt n)$ in sup norm on that event. Slutsky gives
unconditional joint convergence to $N_s(0,I_s)$. No interchange of iteration
and sample limits is needed. This extends the argument of
[LeanWiki #49](https://github.com/ljofreflor/lean-wiki/pull/49) analytically
to varying priors. Its fixed-prior theorem alone does not cover this update.

## 7. Using the actual log-density term of the M step

<!-- Cite [4] for the expected complete-data log likelihood. The moment guard,
adaptive coefficient and proof below are additional design decisions. -->

There is a second option that avoids the kernel in Section 4. It retains the
prior-dependent part of the EM auxiliary function per coordinate,

$
Q_k(g)=\int\log g(s)\,P_k(ds),
$

where $P_k$ is exactly the averaged posterior of Section 4. Take a starting
density positive almost everywhere with finite third moment. Use $q_0>0$ as
before. At each step let $w$ be the **density** maximizing the unperturbed
residual $S_q(g)=N(g)-qD(g)$ at $q=q_k$. It exists uniquely by Section 2,
has $S_q(w)\ge0$ and $D(w)\le M/q_0$. This auxiliary solve makes the
following rule constructive, at the cost of an additional optimization.

Restrict trial densities to $\int s^3g(s)\,ds\le C_q=1+2\int s^3w(s)\,ds$.
The bound is independent of the trial density. It is finite and uniformly
bounded over $q\in[q_0,R]$ by the common exponential estimate of Section 5
with $V=0$. Write $C=\max(0,\log(2/A))$. Since
$\|u\|_\infty^2\le2\|u\|_2\|u'\|_2$, every candidate has
$Q_k(g)\le C+D(g)$. The quantity $Q_k(w)$ is finite. Indeed the ODE of
Section 2 for $\sqrt w$ gives $u''\le K^2u$ for a finite $K$ since the
potential is bounded. Comparison with $u(0)e^{-Ks}$ gives a lower bound
by this exponential, so $|\log w(s)|\le C_w(1+s)$. The posterior has a
finite first moment.

Set $\tau_k=q_0/(k+2)$, $D_{\max}=2(M+q_0)/q_0$ and choose

$
\eta_k=\min\left\{q_0/2,\frac{\tau_k}{1+C+D_{\max}+|Q_k(w)|}\right\}.
$

Take $g_k$ to maximize $S_q(g)+\eta_k Q_k(g)$ under the moment guard,
then apply the same running maximum and coefficient update. This is a
regularized M step with a changing coefficient. It is not the unrestricted
EM algorithm and does not imply ascent of its original likelihood.

**Existence and uniqueness.** The upper bound $M+\eta_k C-(q-\eta_k)D(g)$
and comparison with $w$ bound maximizing sequences in square-root $H^1$.
Local uniform compactness and the third-moment bound preserve unit mass
and give convergence in weighted $L^1(1+s^2)$ along a subsequence.
Fatou preserves the moment guard. The common upper bound on $\log g$
along the sequence gives upper semicontinuity of $Q_k$ by reverse Fatou,
allowing $\log 0=-\infty$. Weak lower semicontinuity of derivative energy
therefore gives attainment. Since $P_k$ has a positive density almost
everywhere, a finite optimum must be positive almost everywhere. Strict
concavity of the log integral on such densities, concavity of $N$ and
convexity of Fisher energy give uniqueness. The positivity hypothesis
propagates to the next posterior. This proves full support in the measure
sense. All moments are established for the limiting density, while only
three are required for these intermediate fits.

**A posterior-dependent error certificate.** Optimality against $w$ gives

$
(q-\eta_k)D(g_k)\le M+\eta_k(C+|Q_k(w)|)\le M+q_0 .
$

Hence $D(g_k)\le D_{\max}$ and

$
S_q(g_k)\ge S_q(w)-\eta_k(C+D_{\max}+|Q_k(w)|)
\ge S_q(g_*)-\tau_k .
$

The last comparison uses the unrestricted optimality of $w$. It does not
require $g_*$ to pass the trial guard. This is exactly the residual hypothesis
in Section 3, even though the raw log score has unbounded oscillation. Thus
all proposals have positive margins, converge to the same $g_*$ independently
of the observations and start, and converge in weighted $L^1(1+s^2)$ by
the uniform third-moment bound. Sections 5–6 apply with this tail argument
replacing the exponential envelope for the moving densities.

**Measurability details for this variant.** The unperturbed $w(q)$ varies
continuously in weighted $L^1$ through order three and locally uniformly in
square root, by the compactness and uniqueness argument of Section 5 with
a common exponential envelope. Its value at zero is bounded away from zero
on the compact parameter interval, and the preceding lower comparison has
a common $K$ since $L\le M$. Hence $\log w(q)$ has a uniform linear envelope.
Along convergent pilot inputs, induction gives convergence of posteriors
in total variation weighted by $1+s$ from the preceding weighted density
convergence through order two. This gives continuity of $Q_k(w)$, $\eta_k$
and $C_q$. For moving maximizers extract a subsequence as in the existence
proof. Upper semicontinuity still holds by truncating the logarithm below
at $-m$, using total variation convergence and then sending $m$ to infinity.
For a lower comparison mix the limiting optimizer with any small positive
fraction of the limiting $w$. This fixed competitor has strict moment slack,
is eventually feasible, and its log has a linear envelope. Its objective
converges along the inputs. Sending the mixing fraction to zero recovers
at least the limiting optimal value by concavity. Thus every extracted
limit is the unique optimizer. This completes the induction and justifies
measurability of the selected fits for deterministic initialization.

## References and attribution

[Download the five BibTeX entries](variational-fisher.bib). The keys below follow the LeanWiki registry.

1. `dinkelbach1967fractional` · W. Dinkelbach (1967). [On Nonlinear Fractional Programming](https://doi.org/10.1287/mnsc.13.7.492). Management Science 13, 492–498. Parametric residual method.
2. `frieden1990fisher` · B. R. Frieden (1990). [Fisher information, disorder, and the equilibrium distributions of physics](https://doi.org/10.1103/PhysRevA.41.4265). Physical Review A 41, 4265. Fisher variational background.
3. `brezis2011functional` · H. Brezis (2011). [Functional Analysis, Sobolev Spaces and Partial Differential Equations](https://doi.org/10.1007/978-0-387-70914-7), Chapter 8. One-dimensional Sobolev theory.
4. `dempster1977em` · A. P. Dempster, N. M. Laird and D. B. Rubin (1977). [Maximum Likelihood from Incomplete Data Via the EM Algorithm](https://doi.org/10.1111/j.2517-6161.1977.tb01600.x). JRSS B 39, 1–22. EM framework.
5. `zouli2008onestep` · H. Zou and R. Li (2008). [One-step sparse estimates in nonconcave penalized likelihood models](https://doi.org/10.1214/009053607000000802). Annals of Statistics 36, 1509–1533. One-step oracle context.
