# Authentic two-point marginal MAP: existence and learning rates

Analytical theorem. Not a Lean verification. No external citations are used; every estimate below is proved from the stated identities.

## Disclaimer

The estimator below is the **marginal MAP** of the shared hyperparameters \((\eta,H)\) of the **calibrated two-point family**
\[
\pi_{\eta,H}=\eta\,\delta_L+(1-\eta)\,\delta_H,
\]
with fixed slab rate \(L>0\), under the proper hyperprior whose log-density contributes \(\log\eta+\log(1-\eta)-2\log(1+H)\) (the \(\mathrm{Beta}(2,2)\) factor on \(\eta\), up to an additive constant, and the probability density \((1+H)^{-2}\) on \([0,\infty)\)). The coefficient vector is integrated out of the orthogonal Gaussian likelihood. The truth \(\beta^0\) is **fixed** and is not drawn from \(\pi_{\eta,H}\).

This is not an NPMLE over an unrestricted mixing measure, not an EM or ECM fixed point, not a near-gap feasibility certificate, and not a prescribed tuning sequence. The comparison point \((\eta,H)=(1/n,n)\) is used only as a test value inside the proof. It is not the definition of the estimator.

The exponents requested in the statement are sufficient. The same argument yields the sharper sufficient bounds in Theorem 4; the requested bounds are Corollary 5.

## 1. Setup

Fix \(L>0\), integers \(s\ge 1\), and constants \(0<b_0\le B_*<\infty\), \(\alpha\in(0,1]\). For each integer \(n\ge 3\) let \(p=p_n\) be an integer satisfying
\[
n^\alpha\le p\le n.
\]
Let \(S\subset\{1,\ldots,p\}\) with \(|S|=s\). The unknown coefficient vector \(\beta^0\in\mathbb{R}^p\) is deterministic and satisfies
\[
\beta^0_j=0\quad(j\notin S),\qquad b_0\le|\beta^0_j|\le B_*\quad(j\in S).
\]
Let \(\varepsilon_1,\ldots,\varepsilon_p\) be i.i.d. standard normal and
\[
Z_j=\beta^0_j+\frac{\varepsilon_j}{\sqrt n}.
\]
Write \(\varphi_n\) for the \(N(0,1/n)\) density,
\[
\varphi_n(z)=\sqrt{\frac{n}{2\pi}}\,\exp\Bigl(-\frac{n z^2}{2}\Bigr).
\]
For \(\lambda>0\) the normal–Laplace kernel is
\[
K_n(z,\lambda)=\int_{\mathbb{R}}\varphi_n(z-b)\,\frac{\lambda}{2}e^{-\lambda|b|}\,db.
\]
For \((\eta,H)\in\Theta:=(0,1)\times[L,\infty)\) set
\[
f_{\eta,H}(z)=\eta\,K_n(z,L)+(1-\eta)\,K_n(z,H)
\]
and
\begin{align*}
J_n(\eta,H)
&=\sum_{j=1}^p\log f_{\eta,H}(Z_j)
+\log\eta+\log(1-\eta)-2\log(1+H).
\end{align*}
All logarithms are natural. Probabilities and \(O_p\) statements are with respect to \(\varepsilon\sim N(0,I_p)\). Constants called \(n_0\) depend only on \((L,s,b_0,B_*,\alpha)\) and may change from line to line. Throughout, \(m=p-s\) denotes the number of null coordinates. For \(n\) large enough that \(p\ge 2s\) one has \(m\ge p/2\).

A point \((\hat\eta,\hat H)\in\Theta\) is a **1-approximate maximizer** when
\[
J_n(\hat\eta,\hat H)\ge\sup_{\Theta}J_n-1.
\]

## 2. Kernel calculus

### Lemma 1 (Laplace characteristic function)

For \(\lambda>0\) and \(u\in\mathbb{R}\),
\[
\int_{\mathbb{R}}e^{iub}\,\frac{\lambda}{2}e^{-\lambda|b|}\,db=\frac{\lambda^2}{\lambda^2+u^2}.
\]

**Proof.** Split at zero:
\[
\frac{\lambda}{2}\int_0^\infty\bigl(e^{-(\lambda-iu)b}+e^{-(\lambda+iu)b}\bigr)\,db
=\frac{\lambda}{2}\Bigl(\frac{1}{\lambda-iu}+\frac{1}{\lambda+iu}\Bigr)
=\frac{\lambda^2}{\lambda^2+u^2}.
\]

### Lemma 2 (Normal–Laplace characteristic function)

For \(\lambda>0\) and \(u\in\mathbb{R}\),
\[
\int_{\mathbb{R}}e^{iuz}K_n(z,\lambda)\,dz
=e^{-u^2/(2n)}\frac{\lambda^2}{\lambda^2+u^2}.
\]
Consequently, for every \((\eta,H)\in\Theta\),
\begin{align*}
\int_{\mathbb{R}}\cos(\sqrt n\, z)\,f_{\eta,H}(z)\,dz
&=e^{-1/2}\Biggl(\eta\frac{L^2}{L^2+n}+(1-\eta)\frac{H^2}{H^2+n}\Biggr),\\[4pt]
\int_{\mathbb{R}}\cos(\sqrt n\, z)\,\varphi_n(z)\,dz
&=e^{-1/2}.
\end{align*}

**Proof.** \(K_n(\cdot,\lambda)\) is the law of \(B+\xi\) with \(B\) Laplace of rate \(\lambda\), \(\xi\sim N(0,1/n)\) independent. Characteristic functions multiply. The Gaussian factor at frequency \(u\) is \(e^{-u^2/(2n)}\). At \(u=\sqrt n\) this factor equals \(e^{-1/2}\), and \((\sqrt n)^2=n\). The mixture formula is linear. The pure Gaussian identity is the same evaluation with no Laplace factor.

### Lemma 3 (Positivity, continuity, Gaussian envelope)

For every \(z\in\mathbb{R}\) and \(\lambda>0\),
\[
0<K_n(z,\lambda)\le\min\Bigl(\frac{\lambda}{2},\,\sqrt{\frac{n}{2\pi}}\Bigr).
\]
The map \((z,\lambda)\mapsto K_n(z,\lambda)\) is continuous on \(\mathbb{R}\times(0,\infty)\). In particular \(f_{\eta,H}(z)>0\) for every \(z\) and every \((\eta,H)\in\Theta\), and
\[
\log f_{\eta,H}(z)\le\tfrac12\log\frac{n}{2\pi}.
\]

**Proof.** The integrand defining \(K_n\) is continuous and strictly positive, and the integral of a strictly positive continuous function against Lebesgue measure is positive. The Laplace density is at most \(\lambda/2\), and convolution against the probability measure \(N(z,1/n)\) does not increase the supremum, so \(K_n(z,\lambda)\le\lambda/2\). Alternatively, \(K_n(\cdot,\lambda)\) is a mixture of \(N(b,1/n)\) densities, each of which is at most \(\sqrt{n/(2\pi)}\). Continuity in \((z,\lambda)\) on \(\mathbb{R}\times(0,\infty)\) is proved by local dominated convergence, without differentiating under the integral. Fix a compact rectangle \(K\times[\lambda_0,\Lambda]\) with \(0<\lambda_0\le\Lambda<\infty\). On that set the integrand is dominated by the integrable function \(b\mapsto\sqrt{n/(2\pi)}\cdot(\Lambda/2)\,e^{-\lambda_0|b|}\). Pointwise continuity of the integrand and the dominated convergence theorem give continuity of the integral on the rectangle. The logarithm bound is the Gaussian envelope. (The closed form of Lemma 4 is not required for continuity.)

### Lemma 4 (Closed form)

For \(\lambda>0\) and \(z\in\mathbb{R}\), with \(\Phi\) the standard normal distribution function,
\begin{align*}
K_n(z,\lambda)
&=\frac{\lambda}{2}\,e^{\lambda^2/(2n)}
\Biggl[
e^{-\lambda z}\,\Phi\Bigl(\sqrt n\, z-\frac{\lambda}{\sqrt n}\Bigr)
+e^{\lambda z}\,\Phi\Bigl(-\sqrt n\, z-\frac{\lambda}{\sqrt n}\Bigr)
\Biggr].
\end{align*}

**Proof.** Complete the square. For \(b\ge 0\),
\[
-\frac n2(b-z)^2-\lambda b
=-\frac n2\Bigl(b-\bigl(z-\tfrac{\lambda}{n}\bigr)\Bigr)^2-\lambda z+\frac{\lambda^2}{2n}.
\]
For \(b\le 0\),
\[
-\frac n2(b-z)^2+\lambda b
=-\frac n2\Bigl(b-\bigl(z+\tfrac{\lambda}{n}\bigr)\Bigr)^2+\lambda z+\frac{\lambda^2}{2n}.
\]
Inserting the Gaussian normalizing constant produces the two normal probabilities \(\Phi(\sqrt n(z-\lambda/n))\) and \(\Phi(-\sqrt n(z+\lambda/n))\).

### Lemma 5 (Jensen lower bound)

Let \(U\) have density \(\tfrac12 e^{-|u|}\) on \(\mathbb{R}\). Then \(E[U]=0\) and \(E[U^2]=2\). For every \(z\in\mathbb{R}\) and \(\lambda>0\),
\[
\frac{K_n(z,\lambda)}{\varphi_n(z)}
=E\Biggl[\exp\Biggl(\frac{nz}{\lambda}U-\frac{n U^2}{2\lambda^2}\Biggr)\Biggr]
\ge\exp\Bigl(-\frac{n}{\lambda^2}\Bigr).
\]
In particular, \(K_n(z,n)/\varphi_n(z)\ge e^{-1/n}\) for every \(z\).

**Proof.** Symmetry gives \(E[U]=0\). And
\[
E[U^2]=\int_0^\infty u^2 e^{-u}\,du=2.
\]
The change of variables \(u=\lambda b\) yields
\begin{align*}
\frac{K_n(z,\lambda)}{\varphi_n(z)}
&=\int_{\mathbb{R}}\exp\Bigl(nzb-\frac n2 b^2\Bigr)\frac{\lambda}{2}e^{-\lambda|b|}\,db\\
&=E\Biggl[\exp\Biggl(\frac{nz}{\lambda}U-\frac{n U^2}{2\lambda^2}\Biggr)\Biggr].
\end{align*}
The exponent \(g(u)=(nz/\lambda)u-(n/(2\lambda^2))u^2\) is integrable under the law of \(U\) because \(E|U|+E[U^2]<\infty\). Jensen's inequality for the concave function \(\log\) gives
\[
\log E[e^{g(U)}]\ge E[g(U)]=-\frac{n}{2\lambda^2}E[U^2]=-\frac{n}{2\lambda^2}\cdot 2=-\frac{n}{\lambda^2},
\]
where the cross term vanishes because \(E[U]=0\). Exponentiating produces the claim. The case \(\lambda=n\) is \(e^{-n/n^2}=e^{-1/n}\).

### Lemma 6 (Multiplicative comparison)

If \(0<\lambda\le\lambda'\le e^{\delta}\lambda\) and \(\delta\ge 0\), then \(K_n(z,\lambda')\le e^{\delta}K_n(z,\lambda)\) for every \(z\). If also \(\eta',\eta\in(0,1)\) satisfy \(\eta'\le\eta\le e^{\delta}\eta'\), then
\[
f_{\eta,H}(z)\le e^{\delta}f_{\eta',H}(z)\qquad\text{for every }H\ge L.
\]
Combining the two comparisons, if \(h\le H\le e^{\delta}h\) and \(\eta'\le\eta\le e^{\delta}\eta'\), then
\[
f_{\eta,H}(z)\le e^{2\delta}f_{\eta',h}(z)\qquad\text{for every }z.
\]

**Proof.** For the kernels, \(\lambda'/\lambda\le e^{\delta}\) and \(e^{-\lambda'|b|}\le e^{-\lambda|b|}\), so the Laplace density at rate \(\lambda'\) is at most \(e^{\delta}\) times the density at rate \(\lambda\). Integrating against \(\varphi_n(z-b)\,db\) preserves the inequality. For the weights, \(\eta\le e^{\delta}\eta'\) and \(1-\eta\le 1-\eta'\), hence
\[
f_{\eta,H}
\le e^{\delta}\eta' K_n(\cdot,L)+(1-\eta')K_n(\cdot,H)
\le e^{\delta}f_{\eta',H}.
\]
Applying the kernel comparison to the high-rate atom and using \(e^{\delta}\ge 1\) on the fixed-\(L\) atom gives the factor \(e^{2\delta}\).

### Lemma 7 (Fixed-rate signal lower bound)

There exist \(n_0\) and \(c_L=c_L(L,B_*,b_0)>0\) such that, on an event of probability tending to one,
\[
\min_{j\in S}K_n(Z_j,L)\ge c_L
\quad\text{and}\quad
\min_{j\in S}|Z_j|\ge b_0/2.
\]
One may take
\[
c_L=\frac14\cdot\frac L2\exp\bigl(-L(B_*+b_0)\bigr).
\]

**Proof.** Let \(\xi\sim N(0,1/n)\). Then \(K_n(z,L)=E[\ell_L(z-\xi)]\) with \(\ell_L(b)=(L/2)e^{-L|b|}\). On \(|\xi|\le b_0/2\) and \(|z|\le B_*+b_0/2\),
\[
\ell_L(z-\xi)\ge\frac L2\exp\bigl(-L(B_*+b_0)\bigr).
\]
For \(n\) large, \(P(|\xi|\le b_0/2)\ge 1/2\), so \(K_n(z,L)\ge c_L\) uniformly for \(|z|\le B_*+b_0/2\). The noise event
\[
\max_{j\in S}|\varepsilon_j|\le \frac{b_0}{2}\sqrt n
\]
has probability at least \(1-2s\exp(-b_0^2 n/8)\to 1\), and on it \(|Z_j-\beta^0_j|\le b_0/2\), hence \(b_0/2\le|Z_j|\le B_*+b_0/2\).

### Lemma 8 (Large-rate kernel at a signal)

If \(|z|\ge b_0/2\) and \(\lambda>0\), then
\[
K_n(z,\lambda)
\le\sqrt{\frac{n}{2\pi}}
\Biggl(\exp\Bigl(-\frac{n b_0^2}{32}\Bigr)+\exp\Bigl(-\frac{\lambda b_0}{4}\Bigr)\Biggr).
\]
In particular, for every finite \(M\) there exists \(n_0\) such that for all \(n\ge n_0\), all \(H\ge\sqrt n\), and all \(|z|\ge b_0/2\),
\[
K_n(z,H)\le n^{-M}.
\]

**Proof.** Write \(K_n(z,\lambda)=E[\varphi_n(z-B)]\) with \(B\) Laplace of rate \(\lambda\). On \(|B|\le b_0/4\) one has \(|z-B|\ge b_0/4\), so
\[
\varphi_n(z-B)\le\sqrt{\frac{n}{2\pi}}\exp\Bigl(-\frac{n b_0^2}{32}\Bigr).
\]
On \(|B|>b_0/4\), use \(\varphi_n\le\sqrt{n/(2\pi)}\) and \(P(|B|>b_0/4)=e^{-\lambda b_0/4}\). Adding the two contributions gives the bound. For \(H\ge\sqrt n\) both \(\sqrt n\,\exp(-n b_0^2/32)\) and \(\sqrt n\,\exp(-b_0\sqrt n/4)\) are eventually smaller than \(n^{-M}\).

## 3. Existence

### Theorem 1 (Existence of maximizers)

For every \(n\ge 3\) and every \((Z_1,\ldots,Z_p)\in\mathbb{R}^p\), the function \(J_n:\Theta\to\mathbb{R}\) is continuous and attains its supremum. Every maximizer lies in \(\Theta\), and
\[
J_n(\eta,H)\to-\infty
\]
as \((\eta,H)\) approaches the boundary of \(\Theta\) in the compactification \([0,1]\times[L,\infty]\).

**Proof.** Lemma 3 gives continuity of \(K_n\) for rates at least \(L\), hence continuity of \(f_{\eta,H}\) and of \(\log f_{\eta,H}\) on \(\Theta\). The same lemma yields the envelope
\[
J_n(\eta,H)
\le\frac p2\log\frac{n}{2\pi}+\log\eta+\log(1-\eta)-2\log(1+H).
\]
The right-hand side tends to \(-\infty\) as \(\eta\to 0^+\), as \(\eta\to 1^-\), and as \(H\to\infty\), uniformly in the remaining variable. Fix the interior point \((1/2,L)\). The superlevel set \(\{J_n\ge J_n(1/2,L)\}\) is therefore closed in \(\Theta\) and bounded away from the boundary, hence compact. A continuous function on a nonempty compact set attains its maximum, and that maximum is the global maximum on \(\Theta\).

## 4. Measurable approximate selectors

### Lemma 9 (Deterministic polynomial grid)

For \(n\ge 3\) and \(p\ge 1\) set \(\delta=1/(4p)\) and
\[
\mathcal{K}_n=[e^{-p},1-e^{-p}]\times[L,e^{p}].
\]
Let \(\mathcal{G}_n\subset\mathcal{K}_n\) be a finite grid such that for every \((\eta,H)\in\mathcal{K}_n\) there exists \((\eta',h)\in\mathcal{G}_n\) with
\[
\eta'\le\eta\le e^{\delta}\eta',\qquad h\le H\le e^{\delta}h.
\]
Such a grid exists with cardinality \(N_n\le n^{8}\) for all \(n\) large enough (using \(p\le n\)). Enumerate it in a fixed deterministic order. The tie-broken argmax
\[
(\hat\eta_n^{\mathcal G},\hat H_n^{\mathcal G})
=\arg\max_{(\eta,H)\in\mathcal{G}_n}J_n(\eta,H)
\]
is a Borel function of \((Z_1,\ldots,Z_p)\). Pathwise,
\[
\sup_{\mathcal{K}_n}J_n
\le\max_{\mathcal{G}_n}J_n+1.
\]

**Proof.** Space the grid by additive steps of size \(\delta\) in \(\log\eta\) on \([-p,0]\) and in \(\log H\) on \([\log L,p]\), and retain only points that fall in \(\mathcal{K}_n\), adding the corners \(e^{-p}\), \(1-e^{-p}\), \(L\), and \(e^{p}\) if needed. The number of steps in each coordinate is at most \(1+p/\delta=1+4p^2\). Thus \(N_n\le(1+4p^2)^2\le n^{8}\) for large \(n\). Each map \(Z\mapsto J_n(\eta,H)\) at a fixed grid point is continuous, hence Borel. The smallest index attaining the maximum of finitely many Borel functions is Borel.

For the approximation, Lemma 6 gives \(f_{\eta,H}\le e^{2\delta}f_{\eta',h}\), so
\[
\sum_{j=1}^p\log f_{\eta,H}(Z_j)
\le\sum_{j=1}^p\log f_{\eta',h}(Z_j)+2p\delta
=\sum_{j=1}^p\log f_{\eta',h}(Z_j)+\tfrac12.
\]
The hyperprior satisfies \(\log\eta\le\log\eta'+\delta\), \(\log(1-\eta)\le\log(1-\eta')\) because \(\eta\ge\eta'\), and \(-2\log(1+H)\le -2\log(1+h)\) because \(H\ge h\). Adding \(\delta\le 1/(4p)\le 1/2\) produces a total slack of at most \(1\).

### Theorem 2 (Measurable 1-approximate selector)

There exists a Borel map
\[
(Z_1,\ldots,Z_p)\mapsto(\hat\eta_n,\hat H_n)\in\mathcal{G}_n
\]
such that
\[
P\bigl(J_n(\hat\eta_n,\hat H_n)\ge\sup_{\Theta}J_n-1\bigr)\to 1.
\]
On that event every 1-approximate maximizer, measurable or not, lies in \(\mathcal{K}_n\). The rate theorems below apply simultaneously to every 1-approximate maximizer.

**Proof.** Use the selector of Lemma 9. Lemma 12, which depends only on Theorem 3 and the Gaussian envelope, shows that with probability tending to one every point of \(\Theta\setminus\mathcal{K}_n\) satisfies \(J_n\le J_n(1/n,n)-2\). Since \(J_n(1/n,n)\le\sup_{\Theta}J_n\), the supremum outside \(\mathcal{K}_n\) then lies at least \(2\) below the global supremum, so the global supremum equals the supremum on \(\mathcal{K}_n\). Lemma 9 upgrades the grid maximizer to a 1-approximate global maximizer. Any other 1-approximate maximizer is forced into \(\mathcal{K}_n\): a point outside would have objective at least \(\sup J_n-1\) and at most \(\sup J_n-2\).

## 5. Witness and affinity

### Theorem 3 (Comparison witness)

Let \((\eta_\star,H_\star)=(1/n,n)\). For every \(n\ge\max(3,L)\) this point lies in \(\Theta\). There is a constant \(C_1=s+3\) and a constant \(C_0=C_0(L,s,B_*,b_0)<\infty\) such that, on an event \(\mathcal{W}_n\) with \(P(\mathcal{W}_n)\to 1\),
\[
J_n(\eta_\star,H_\star)
\ge\sum_{j\notin S}\log\varphi_n(Z_j)-C_1\log n-C_0.
\]
The event \(\mathcal{W}_n\) may be taken inside the signal event of Lemma 7.

**Proof.** Lemma 5 yields \(K_n(z,n)\ge e^{-1/n}\varphi_n(z)\). Hence
\[
f_{\eta_\star,H_\star}(z)
\ge\Bigl(1-\frac1n\Bigr)e^{-1/n}\varphi_n(z).
\]
For \(n\ge 2\) and \(x=1/n\le 1/2\), the function \(x\mapsto\log(1-x)+2x\) vanishes at \(0\) and has derivative \(-1/(1-x)+2\ge 0\), so \(\log(1-1/n)\ge -2/n\). Combined with \(-1/n\ge -2/n\),
\[
\log f_{\eta_\star,H_\star}(z)\ge\log\varphi_n(z)-\frac3n\qquad\text{for every }z.
\]
On null coordinates this is the bound we use. On signal coordinates, on the event of Lemma 7,
\[
\log f_{\eta_\star,H_\star}(Z_j)
\ge\log\bigl(\eta_\star K_n(Z_j,L)\bigr)
\ge-\log n+\log c_L.
\]
The hyperprior contributes
\[
-\log n+\log\bigl(1-\tfrac1n\bigr)-2\log(1+n)
\ge-\log n-\frac2n-2\log(2n)
\]
for \(n\ge 2\), and \(2\log(2n)=2\log 2+2\log n\). Summing the null errors costs at most \(3m/n\le 3\). Collecting \(s+1+2=s+3\) factors of \(\log n\) and putting every additive constant into \(C_0\) gives the claim. The point \((1/n,n)\) is not asserted to be a maximizer.

### Lemma 10 (Cosine gap controls Hellinger affinity)

Let \(\psi(z)=\cos(\sqrt n\, z)\), so \(|\psi|\le 1\). Define
\[
\Delta(\eta,H)
=e^{-1/2}\Biggl(
\eta\frac{n}{L^2+n}+(1-\eta)\frac{n}{H^2+n}
\Biggr).
\]
Then \(\Delta(\eta,H)=E_{\varphi_n}[\psi]-E_{f_{\eta,H}}[\psi]\). Let
\[
\rho(f_{\eta,H},\varphi_n)=\int_{\mathbb{R}}\sqrt{f_{\eta,H}(z)\,\varphi_n(z)}\,dz
\]
be the Hellinger affinity. Then
\[
\Delta(\eta,H)^2\le 8\bigl(1-\rho(f_{\eta,H},\varphi_n)\bigr).
\]
In particular \(\rho\le 1-\Delta^2/8\le\exp(-\Delta^2/8)\), and
\[
\mathrm{KL}(\varphi_n\|f_{\eta,H})\ge\frac{\Delta(\eta,H)^2}{4}.
\]

**Proof.** The cosine identities are Lemma 2, rewritten through
\[
1-\frac{\lambda^2}{\lambda^2+n}=\frac{n}{\lambda^2+n}.
\]
For the affinity, set \(P=\varphi_n\,dz\) and \(Q=f_{\eta,H}\,dz\). Then
\begin{align*}
\bigl|E_P\psi-E_Q\psi\bigr|
&=\Biggl|\int\psi\,(\sqrt{\varphi_n}-\sqrt{f})(\sqrt{\varphi_n}+\sqrt{f})\,dz\Biggr|.
\end{align*}
Cauchy–Schwarz and \(|\psi|\le 1\) give
\begin{align*}
\Delta^2
&\le\Biggl(\int(\sqrt{\varphi_n}-\sqrt{f})^2\,dz\Biggr)
\Biggl(\int(\sqrt{\varphi_n}+\sqrt{f})^2\,dz\Biggr)\\
&=(2-2\rho)(2+2\rho)
\le 8(1-\rho),
\end{align*}
where the last step uses \(1+\rho\le 2\). Thus \(1-\rho\ge\Delta^2/8\). The elementary inequality \(e^{-u}\ge 1-u\) yields \(1-\Delta^2/8\le\exp(-\Delta^2/8)\).

For the KL bound, Jensen's inequality for \(\log\) under the probability \(\varphi_n(z)\,dz\) gives
\begin{align*}
\mathrm{KL}(\varphi_n\|f)
&=2\int\varphi_n\log\sqrt{\frac{\varphi_n}{f}}\,dz
\ge-2\log\int\sqrt{f\,\varphi_n}\,dz
=-2\log\rho.
\end{align*}
The inequality \(-\log(1-u)\ge u\) for \(u\in[0,1)\) yields \(-\log\rho\ge 1-\rho\ge\Delta^2/8\), hence \(\mathrm{KL}\ge\Delta^2/4\).

### Lemma 11 (Single-point likelihood-ratio tail)

Let \(Z_1,\ldots,Z_m\) be i.i.d. with density \(\varphi_n\), and let \(f\) be a probability density with Hellinger affinity \(\rho\) against \(\varphi_n\). Set
\[
R=\prod_{i=1}^m\frac{f(Z_i)}{\varphi_n(Z_i)}.
\]
Then \(E[\sqrt R]=\rho^m\). For every real \(\tau\),
\[
P(R\ge e^{\tau})\le\rho^m e^{-\tau/2}.
\]
If \(\rho\le\exp(-\Delta^2/8)\), then
\[
P\Biggl(\sum_{i=1}^m\log\frac{f(Z_i)}{\varphi_n(Z_i)}\ge-\frac{m\Delta^2}{8}\Biggr)
\le\exp\Biggl(-\frac{m\Delta^2}{16}\Biggr),
\]
and, for every \(C>0\),
\[
P\Biggl(\sum_{i=1}^m\log\frac{f(Z_i)}{\varphi_n(Z_i)}\ge C\log n\Biggr)
\le n^{-C/2}.
\]

**Proof.** Independence factors the expectation of the product of square roots, and each factor equals \(\rho\). Markov's inequality on the nonnegative random variable \(\sqrt R\) gives the exponential tail. For the separation threshold take \(\tau=-m\Delta^2/8\). Then
\[
\rho^m e^{-\tau/2}
\le\exp\Bigl(-\frac{m\Delta^2}{8}\Bigr)\exp\Bigl(\frac{m\Delta^2}{16}\Bigr)
=\exp\Bigl(-\frac{m\Delta^2}{16}\Bigr).
\]
For the polynomial threshold take \(\tau=C\log n\) and use \(\rho\le 1\).

### Lemma 12 (Null chi-square and localization)

Let \(\mathcal{A}_n\) be the intersection of the signal event of Lemma 7 and
\[
\Biggl\{\sum_{j\notin S}(\varepsilon_j^2-1)\le m^{2/3}\Biggr\}.
\]
Then \(P(\mathcal{A}_n)\to 1\). On \(\mathcal{A}_n\cap\mathcal{W}_n\), every \((\eta,H)\in\Theta\setminus\mathcal{K}_n\) satisfies
\[
J_n(\eta,H)\le J_n(1/n,n)-2
\]
for all \(n\) large enough. This is the input required by Theorem 2.

**Proof.** The variables \(\varepsilon_j^2-1\) are i.i.d. with mean \(0\) and variance \(2\). Chebyshev's inequality yields
\[
P\Biggl(\sum_{j\notin S}(\varepsilon_j^2-1)>m^{2/3}\Biggr)
\le\frac{2m}{m^{4/3}}=\frac{2}{m^{1/3}}\to 0.
\]
On \(\mathcal{A}_n\), Theorem 3 gives
\[
J_n(1/n,n)
\ge\frac m2\log\frac{n}{2\pi}-\frac12(m+m^{2/3})-C_1\log n-C_0.
\]
Lemma 3 bounds every competitor by
\[
J_n(\eta,H)
\le\frac p2\log\frac{n}{2\pi}+\log\eta+\log(1-\eta)-2\log(1+H).
\]
Outside \(\mathcal{K}_n\) at least one of \(\log\eta\), \(\log(1-\eta)\), \(-2\log(1+H)\) is strictly less than \(-p\): if \(H>e^{p}\) then \(-2\log(1+H)<-2p\), and if \(\eta<e^{-p}\) or \(1-\eta<e^{-p}\) then the corresponding logarithm is \(<-p\). In all three cases the hyperprior is \(<-p\), so
\[
J_n(\eta,H)<\frac p2\log\frac{n}{2\pi}-p.
\]
Subtracting this upper bound from the witness lower bound produces at least
\[
p-\frac m2-\frac{m^{2/3}}{2}-O(\log n)-\frac s2\log\frac{n}{2\pi}.
\]
Since \(m\le p\), the linear term is at least \(p/2\). For large \(n\) the difference exceeds \(2\).

## 6. Separation rates

### Lemma 13 (Uniform cosine gaps on the bad regions)

Assume \(n\ge L^2\) and \(p\ge 1\).

1. If \(L\le H\le\sqrt n\, p^{1/4}(\log n)^{-1}\), then for every \(\eta\in(0,1)\) and all \(n\) large enough,
   \[
   \Delta(\eta,H)
   \ge e^{-1/2}\cdot\frac{(\log n)^2}{2}\,p^{-1/2}.
   \]
   On the smaller interval \(H\le\sqrt n\, p^{1/8}\) one has the simpler bound \(\Delta(\eta,H)\ge e^{-1/2}\cdot\tfrac12\cdot p^{-1/4}\), valid for every \(n\ge L^2\) and every \(p\ge 1\).

2. If \(\eta\ge C\sqrt{(\log n)/p}\) and \(C\ge 1\), then for every \(H\ge L\),
   \[
   \Delta(\eta,H)
   \ge e^{-1/2}\cdot\frac C2\cdot\sqrt{\frac{\log n}{p}}.
   \]
   In particular the same form holds for the larger threshold \(\eta\ge p^{-7/16}\), with \(C\) replaced by \(p^{-7/16}\sqrt{p/\log n}\), which tends to infinity.

**Proof.** Write \(a_n=n/(L^2+n)\) and \(b(H)=n/(H^2+n)\), so the parenthesis in \(\Delta\) is \(\eta a_n+(1-\eta)b(H)\). For \(n\ge L^2\) one has \(a_n\ge 1/2\).

For the first claim, \(H^2\le n p^{1/2}(\log n)^{-2}\), hence
\[
b(H)\ge\frac{1}{p^{1/2}(\log n)^{-2}+1}.
\]
Since \(p\ge n^\alpha\), one has \(p^{1/2}(\log n)^{-2}\ge 1\) for all large \(n\). The denominator is then at most \(2p^{1/2}(\log n)^{-2}\), so \(b(H)\ge\tfrac12(\log n)^2 p^{-1/2}\). For those same \(n\), this quantity is at most \(1/2\le a_n\). A convex combination of \(a_n\) and \(b(H)\) is therefore at least \(b(H)\), and multiplying by \(e^{-1/2}\) gives the display. On \(H\le\sqrt n\, p^{1/8}\) one has \(H^2\le n p^{1/4}\), so
\[
b(H)\ge\frac{1}{p^{1/4}+1}\ge\frac12 p^{-1/4},
\]
because \(p^{1/4}+1\le 2p^{1/4}\). Here \(a_n\ge 1/2\ge\tfrac12 p^{-1/4}\), and the convex combination is at least \(\tfrac12 p^{-1/4}\).

For the second claim the fixed-rate term alone yields
\[
\Delta(\eta,H)\ge e^{-1/2}\,\eta\, a_n\ge e^{-1/2}\cdot\eta\cdot\tfrac12,
\]
which is the stated bound. For \(\eta\ge p^{-7/16}\) the same estimate holds with \(\eta\) in place of \(C\sqrt{(\log n)/p}\).

### Theorem 4 (Sharp sufficient learning rates)

There exists a finite constant \(C_\star=C_\star(s)\) such that, for every 1-approximate maximizer \((\hat\eta,\hat H)\),
\begin{align*}
P\Biggl(\hat H>\sqrt n\,\frac{p^{1/4}}{\log n}\Biggr)&\to 1,\\[4pt]
P\Biggl(\hat\eta<C_\star\sqrt{\frac{\log n}{p}}\Biggr)&\to 1.
\end{align*}

**Proof.** Work on \(\mathcal{A}_n\cap\mathcal{W}_n\), which has probability tending to one, and write \(J_\star=J_n(1/n,n)\). Let \((\hat\eta,\hat H)\) satisfy \(J_n(\hat\eta,\hat H)\ge\sup J_n-1\ge J_\star-1\). By Lemma 12, \((\hat\eta,\hat H)\in\mathcal{K}_n\) for large \(n\) on this event.

Let \(\mathcal{G}_n\) be the grid of Lemma 9. For a continuum point \((\eta,H)\) let \((\eta',h)\) be an associated grid point. Lemma 6 gives, along the null coordinates only,
\[
\sum_{j\notin S}\log f_{\eta,H}(Z_j)
\le\sum_{j\notin S}\log f_{\eta',h}(Z_j)+2m\delta
\le\sum_{j\notin S}\log f_{\eta',h}(Z_j)+\tfrac12.
\]
The grid point used for an \(H\)-bad continuum point remains \(H\)-bad up to the factor \(e^{\delta}\): if \(H\le H_n^\dagger:=\sqrt n\, p^{1/4}(\log n)^{-1}\), then \(h\le H\le H_n^\dagger\). The grid point used for an \(\eta\)-bad point satisfies \(\eta'\ge e^{-\delta}\eta\). Since \(\delta=1/(4p)\le 1\), one has \(e^{-\delta}\ge e^{-1}\). Thus a continuum threshold \(\eta\ge e C\sqrt{(\log n)/p}\) forces the associated grid point to satisfy \(\eta'\ge C\sqrt{(\log n)/p}\). All gap lower bounds below are applied at that grid point.

**High-rate lower bound.** Let \(\mathcal{B}_n^H\) be the set of grid points with \(H\le H_n^\dagger\). Lemma 13 supplies a deterministic \(\Delta_H>0\) with \(\Delta(\eta,H)\ge\Delta_H\) on \(\mathcal{B}_n^H\) and
\[
\Delta_H\ge e^{-1/2}\cdot\frac{(\log n)^2}{2}\,p^{-1/2}
\]
for large \(n\). Then
\[
\frac{m\Delta_H^2}{8}
\ge\frac{p}{2}\cdot e^{-1}\cdot\frac{(\log n)^4}{4p}\cdot\frac18
=\frac{e^{-1}}{64}(\log n)^4.
\]
Lemma 11 and a union bound over at most \(n^{8}\) grid points give
\begin{align*}
&P\Biggl(\max_{(\eta,H)\in\mathcal{B}_n^H}
\sum_{j\notin S}\log\frac{f_{\eta,H}(Z_j)}{\varphi_n(Z_j)}
>-\frac{m\Delta_H^2}{8}\Biggr)\\
&\qquad\le n^{8}\exp\Biggl(-\frac{e^{-1}}{128}(\log n)^4\Biggr)\to 0.
\end{align*}
On the complementary event, every continuum point with \(H\le H_n^\dagger\) has null log-likelihood ratio at most \(-\frac{e^{-1}}{64}(\log n)^4+\tfrac12\). For any such point the signal coordinates and the hyperprior contribute at most
\[
\frac s2\log\frac{n}{2\pi},
\]
because \(\log\eta+\log(1-\eta)\le 0\) and \(-2\log(1+H)\le 0\). Theorem 3 therefore yields
\begin{align*}
J_n(\eta,H)-J_\star
&\le -\frac{e^{-1}}{64}(\log n)^4+\frac s2\log\frac{n}{2\pi}+C_1\log n+C_0+\tfrac12.
\end{align*}
The right-hand side is \(<-1\) for large \(n\). Thus no 1-approximate maximizer can satisfy \(\hat H\le H_n^\dagger\).

**Mixing-weight upper bound.** Let \(C\ge 1\) and let \(\mathcal{B}_n^\eta(C)\) be the set of grid points with \(\eta\ge C\sqrt{(\log n)/p}\). Lemma 13 gives
\[
\Delta\ge e^{-1/2}\cdot\frac C2\cdot\sqrt{\frac{\log n}{p}},
\]
hence, for \(m\ge p/2\),
\begin{align*}
\frac{m\Delta^2}{8}
&\ge\frac p2\cdot e^{-1}\cdot\frac{C^2\log n}{4p}\cdot\frac18
=\frac{e^{-1}C^2}{64}\log n.
\end{align*}
The union bound is at most
\[
n^{8}\exp\Biggl(-\frac{e^{-1}C^2}{128}\log n\Biggr)
=n^{8-e^{-1}C^2/128}.
\]
Choose \(C\) large enough that \(e^{-1}C^2/128\ge 10\), so the probability tends to \(0\), and also
\[
\frac{e^{-1}C^2}{64}> \frac s2+C_1+2.
\]
Such a finite \(C\) depends only on \(s\). On the complementary event every continuum parameter with \(\eta\ge e\, C\sqrt{(\log n)/p}\) has null log-likelihood ratio \(\le -\frac{e^{-1}C^2}{64}\log n+\tfrac12\), and the same signal-and-hyperprior estimate as above produces \(J_n-J_\star<-1\). Set \(C_\star=eC\). No 1-approximate maximizer can satisfy \(\hat\eta\ge C_\star\sqrt{(\log n)/p}\).

### Corollary 5 (Requested exponents)

For every 1-approximate maximizer \((\hat\eta,\hat H)\),
\begin{align*}
P\bigl(\hat H>\sqrt n\, p^{1/8}\bigr)&\to 1,\\
P\bigl(\hat\eta<p^{-7/16}\bigr)&\to 1.
\end{align*}

**Proof.** Since \(p\ge n^\alpha\) with \(\alpha>0\), one has \(p^{1/8}/\log n\to\infty\), so
\[
\sqrt n\,\frac{p^{1/4}}{\log n}>\sqrt n\, p^{1/8}
\]
for all large \(n\). Likewise \(p^{1/16}/\sqrt{\log n}\to\infty\), so
\[
C_\star\sqrt{\frac{\log n}{p}}<p^{-7/16}
\]
for all large \(n\). Theorem 4 implies both displays.

The numerical room in the requested exponents is the same room used by the grid. A direct proof at the requested thresholds, without passing through Theorem 4, is identical with the following gaps. For \(H\le\sqrt n\, p^{1/8}\), Lemma 13 gives \(\Delta\ge e^{-1/2}\cdot\tfrac12\cdot p^{-1/4}\), hence
\[
\frac{m\Delta^2}{8}\ge\frac{e^{-1}}{64}\,p^{1/2}
\]
and the union bound is \(n^{8}\exp(-c\sqrt p)\to 0\). For \(\eta\ge p^{-7/16}\),
\[
\frac{m\Delta^2}{8}\ge\frac{e^{-1}}{64}\,p^{1/8},
\]
and \(n^{8}\exp(-c p^{1/8})\to 0\). Both deficits dominate \(\frac s2\log n+C_1\log n\).

## 7. Polynomial upper bounds

### Lemma 14 (Uniform null likelihood-ratio envelope)

On an event of probability tending to one,
\[
\sup_{(\eta,H)\in\mathcal{K}_n}
\sum_{j\notin S}\log\frac{f_{\eta,H}(Z_j)}{\varphi_n(Z_j)}
\le 31\log n.
\]

**Proof.** Apply Lemma 11 at \(\tau=30\log n\) on each grid point of Lemma 9. The affinity is at most \(1\), so each tail is at most \(n^{-15}\). The union over \(N_n\le n^{8}\) points has probability at most \(n^{-7}\to 0\). Lemma 6 upgrades the grid bound to the continuum \(\mathcal{K}_n\) at an additive cost \(2m\delta\le 1/2\). For large \(n\), \(30\log n+1/2\le 31\log n\).

### Theorem 6 (Logarithmic control of the maximizers)

For every 1-approximate maximizer \((\hat\eta,\hat H)\),
\[
\log(1+\hat H)=O_p(\log n),
\qquad
-\log\hat\eta=O_p(\log n).
\]
More precisely, there exists a finite constant \(M=M(s)\) such that
\begin{align*}
P\bigl(\log(1+\hat H)>M\log n\bigr)&\to 0,\\
P\bigl(-\log\hat\eta>M\log n\bigr)&\to 0.
\end{align*}

**Proof.** Intersect the events of Theorem 3, Lemma 12, Lemma 14, and Theorem 4. The intersection still has probability tending to one. On it, \((\hat\eta,\hat H)\in\mathcal{K}_n\), \(\hat H>\sqrt n\, p^{1/4}(\log n)^{-1}\ge\sqrt n\) for large \(n\), and the null log-likelihood ratio of every point of \(\mathcal{K}_n\) is at most \(31\log n\).

**Upper bound on \(H\).** The Gaussian envelope of Lemma 3 bounds the \(s\) signal coordinates by \(\tfrac s2\log(n/(2\pi))\). The terms \(\log\hat\eta+\log(1-\hat\eta)\) are nonpositive. Therefore
\begin{align*}
J_n(\hat\eta,\hat H)
&\le\sum_{j\notin S}\log\varphi_n(Z_j)+31\log n
+\frac s2\log\frac{n}{2\pi}
-2\log(1+\hat H).
\end{align*}
Theorem 3 subtracts to
\begin{align*}
J_n(\hat\eta,\hat H)-J_\star
&\le\bigl(31+C_1+\tfrac s2\bigr)\log n+C_0+\tfrac s2\log\frac{1}{2\pi}
-2\log(1+\hat H).
\end{align*}
Choose an integer \(M=M(s)\) with
\[
2M>31+C_1+\frac s2+1.
\]
If \(\log(1+\hat H)>M\log n\), the right-hand side is \(< -1\) for all large \(n\), contradicting \(J_n(\hat\eta,\hat H)\ge J_\star-1\).

**Lower bound on \(\eta\).** Let \(M\) also satisfy \((s+1)M>31+C_1+2\), increasing it if needed; the choice still depends only on \(s\). Suppose \(0<\hat\eta\le n^{-M}\). On the event of Lemma 7 one has \(|Z_j|\ge b_0/2\) for every \(j\in S\). Lemma 8, using \(\hat H\ge\sqrt n\), gives \(K_n(Z_j,\hat H)\le n^{-M}\) for large \(n\). Lemma 3 gives \(K_n(Z_j,L)\le L/2\). Hence
\[
f_{\hat\eta,\hat H}(Z_j)
\le\hat\eta\cdot\frac L2+n^{-M}
\le n^{-M}\Bigl(\frac L2+1\Bigr)
\]
and
\[
\sum_{j\in S}\log f_{\hat\eta,\hat H}(Z_j)
\le -s M\log n+s\log(L/2+1).
\]
The hyperprior contributes an additional \(\log\hat\eta\le -M\log n\). Combined with Lemma 14 and Theorem 3,
\begin{align*}
J_n(\hat\eta,\hat H)-J_\star
&\le 31\log n-(s+1)M\log n+C_1\log n+O(1).
\end{align*}
The coefficient of \(\log n\) is negative by the choice of \(M\), so the difference is \(< -1\) for large \(n\), again contradicting approximate maximality. Therefore \(-\log\hat\eta\le M\log n\).

The two tail statements are exactly \(\log(1+\hat H)=O_p(\log n)\) and \(-\log\hat\eta=O_p(\log n)\).

## 8. Statement assembled

### Theorem 7 (Authentic two-point marginal MAP)

Under the assumptions of Section 1, maximizers of \(J_n\) exist for every realization (Theorem 1). The Borel grid selector of Theorem 2 is a 1-approximate maximizer with probability tending to one. Every 1-approximate maximizer \((\hat\eta,\hat H)\) satisfies
\begin{align*}
P\Biggl(\hat H>\sqrt n\,\frac{p^{1/4}}{\log n}\Biggr)&\to 1,\\
P\Biggl(\hat\eta<C_\star\sqrt{\frac{\log n}{p}}\Biggr)&\to 1,\\
\log(1+\hat H)&=O_p(\log n),\\
-\log\hat\eta&=O_p(\log n),
\end{align*}
with \(C_\star=C_\star(s)<\infty\). A fortiori,
\begin{align*}
P\bigl(\hat H>\sqrt n\, p^{1/8}\bigr)&\to 1,\\
P\bigl(\hat\eta<p^{-7/16}\bigr)&\to 1.
\end{align*}
The requested exponents are sufficient. They are not sharp: the cosine gap excludes high-rate parameters only up to order \(\sqrt n\, p^{1/4}\) times a slowly varying factor, and it excludes mixing weights only down to order \(\sqrt{(\log n)/p}\). The logarithmic losses in Theorem 4 are the grid and union-bound losses. No correction that weakens the requested exponents is required.

The proof never replaces \((\hat\eta,\hat H)\) by \((1/n,n)\). That pair is a feasible comparison value whose objective sits within \(O(\log n)\) of the null Gaussian log-likelihood on the inactive coordinates, while each active coordinate contributes only \(O(\log n)\) through the fixed slab \(L\).

## 9. Lean lemma dependency order

The following order is the mathematical dependency order. The names below are planning names. The actual LeanWiki declarations and their status (2026-12-21) are listed here; merged items are registered in `research/THEOREMS.md` only after merge.

- On lean-wiki `main` (`fbc8360`): items 2, 3, 5 and 12 (`NormalLaplaceKernel`, `NormalLaplaceJensen`, `NormalLaplaceIntegral`, `NormalLaplaceHellinger`) and item 11 (`NormalLaplaceWitness.twoRate_comparison_witness`).
- Open PRs, CI green: item 9 (PR #52), items 6 and 10 without localization (PR #54), item 8 (PR #55).
- Open PRs:
  - Item 13 (Lemma 11): `LikelihoodRatioTail.measureReal_sum_log_ge_le` and `twoRate_likelihoodRatio_{tail,sep,poly}`, PR #60.
  - Item 14 (Lemma 12) and the probabilistic half of Theorem 2: `NormalLaplaceLocalization.twoRateObjective_le_witness_sub_two` and `twoRate_theorem2`, PR #59. The formal chi-square event is \(\sum_{j\notin S}\varepsilon_j^2\le\tfrac32 m\), proved by Chebyshev with \(\operatorname{Var}(\varepsilon^2)<\infty\). The resulting gap \(p-\tfrac34 m-O(\log n)\ge p/4-O(\log n)\) exceeds \(2\) because \(p\ge n^\alpha\).
- Item 15 (Lemma 13): `NormalLaplaceCosineGapBounds.cosineGap_ge_of_sq_le` and `cosineGap_ge_weight`, PR #60. The high-rate bound is stated for any region `H² ≤ nK` with `K ≥ 1`.
- Not yet formalized: items 16–19.

1. `laplaceCF_eq` — Lemma 1. Algebraic; no measure theory.
2. `laplaceCF_fixed_rate_at_sqrt_n`, `laplaceCF_high_rate_at_sqrt_n`, `twoPointHierarchicalNullCF_at_sqrt_n` — already in `LeanWikiLib.Probability.LaplaceGaussianCF`. These are the algebraic specializations of Lemma 2, not yet the integral identification with \(K_n\).
3. `kernel_pos`, `kernel_le_laplace_sup`, `kernel_le_gaussian_sup`, `kernel_continuous` — Lemma 3.
4. `kernel_closed_form` — Lemma 4. Depends on Gaussian integrals and completion of the square.
5. `standardLaplace_second_moment`, `kernel_over_gaussian_jensen` — Lemma 5. Depends on 3 for finiteness of the ratio.
6. `kernel_multiplicative_in_rate`, `mixture_multiplicative_in_weight` — Lemma 6.
7. `kernel_signal_lower_bound` — Lemma 7. Depends on 3 and a Gaussian tail.
8. `kernel_large_rate_signal_upper` — Lemma 8.
9. `objective_attains_maximum` — Theorem 1. Depends on 3.
10. `polynomial_grid_approximation`, `measurable_grid_selector` — Lemma 9 and Theorem 2. Depends on 6 and 9. Localization input is 14.
11. `witness_objective_lower_bound` — Theorem 3. Depends on 5 and 7.
12. `cosine_gap_eq`, `hellinger_from_bounded_test`, `kl_from_hellinger` — Lemma 10. Depends on 2 and 3. The integral form of the cosine gap needs 4 or an equivalent Fubini argument connecting \(K_n\) to the product of characteristic functions.
13. `sqrt_likelihood_ratio_expectation`, `likelihood_ratio_markov` — Lemma 11. Depends on 12 only through \(\rho\le\exp(-\Delta^2/8)\); the Markov step itself is elementary.
14. `null_chi_square_chebyshev`, `outside_compact_below_witness` — Lemma 12. Depends on 11's envelope from 3, and on 11 in the numbering sense of Theorem 3.
15. `delta_lower_high_rate_region`, `delta_lower_large_weight` — Lemma 13. Depends on 10's formula for \(\Delta\).
16. `separation_high_rate`, `separation_mixing_weight` — Theorem 4. Depends on 6, 9, 11, 12, 13, 14, 15.
17. `requested_exponents_follow` — Corollary 5. Depends on 16.
18. `uniform_null_lr_envelope` — Lemma 14. Depends on 6 and 13 (the Markov half).
19. `log_high_rate_op`, `neg_log_weight_op` — Theorem 6. Depends on 7, 8, 11, 14, 16, 18.

Suggested compilation groups, each closed before the next begins: (1–2) algebra; (3–6) kernel analysis; (7–9) existence; (10–11) witness and selector; (12–13) affinity and tails; (14–17) separation; (18–19) logarithmic upper bounds.

## 10. Selector versus EM

The measurable 1-approximate maximizer of Theorems 1–2 is a **near-global** selector for \(J_n\). It is not an EM fixed point, not a local maximizer of a majorizing surrogate, and not the output of a finite number of ECME steps. Rate theorems for \((\hat\eta,\hat H)\) apply to every 1-approximate maximizer (measurable or not) on the high-probability event of Theorem 2. They do not automatically transfer to arbitrary critical points of an EM trajectory unless that trajectory is separately shown to produce a 1-approximate maximizer of \(J_n\).

The comparison value \((\eta,H)=(1/n,n)\) remains a proof device only. It is never the definition of the estimator.

## 11. What this does not prove

The argument stops at the hyperparameters \((\hat\eta,\hat H)\). It does not identify the induced posterior rate weight \(w(t)\), the activation cost, support recovery, or active-coordinate normality. Those transfers need a separate comparison of \(w\) and of the KL gap \(g(t)\) with the orthogonal soft-threshold and hard-gap maps, using the rates proved here as inputs. Closing \(P(\widehat S_n=S_n)\to 1\) and the active one-step CLT from the learned two-point prior is the next analytical obligation (directive §§7–8); it is not discharged by the learning rates alone.
