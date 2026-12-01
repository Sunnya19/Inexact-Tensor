# Run 02 — Mathematical proofs

## Conventions

Let \(V=\mathbb R^n\) have its Euclidean norm and let \(V^*\) have the dual
norm.  If \(A:V^r\to\mathbb R\) is symmetric and multilinear, write

\[
 A[s]^{r-1}(v)=A(s,\ldots,s,v),\qquad
 \|A\|_{\rm op}=\sup_{\|v_i\|\le1}|A(v_1,\ldots,v_r)|.
\]

For \(r=1\), \(A[s]^0=A\in V^*\).  Approximate derivative tensors are
frozen while the model is differentiated.  These conventions are essential:
with a general nonsmooth norm the derivative of the regularizer need not
exist away from zero.

## Theorem 1 (gradient transfer) — `PROVED_ON_PAPER`

Let \(p\ge1\), let \(U\subseteq V\) be open and contain the segment
\([x,x+s]\), and let \(f\in C^p(U)\).  Assume

\[
 \|D^pf(x+ts)-D^pf(x+us)\|_{\rm op}
 \le L_p|t-u|\|s\|\quad(t,u\in[0,1]).
\]

Assume explicitly that

\[
 M\ge0,\qquad L_p\ge0,\qquad c_2\ge0,\qquad
 \kappa_r\ge0\quad(r=1,\ldots,p).
\]

The sign condition on \(M\) is essential for the displayed constant below:
without it the norm of the regularizer gradient contains \(|M|\), not \(M\).

For symmetric forms \(\widetilde D^rf(x)\), define

\[
 \widetilde m_x(u)=f(x)+\sum_{r=1}^p
 \frac{\widetilde D^rf(x)[u]^r}{r!}
 +\frac{M}{(p+1)!}\|u\|^{p+1},
 \qquad E_r=\widetilde D^rf(x)-D^rf(x).
\]

Suppose, for this \(x,s\),

\[
 \|D\widetilde m_x(s)\|_*\le c_2\|s\|^p,
 \qquad
 \|E_r[s]^{r-1}\|_*\le\kappa_r\|s\|^p
 \quad(r=1,\ldots,p).
\]

Then

\[
 \boxed{
 \|Df(x+s)\|_*
 \le B\|s\|^p,
 \quad
 B=c_2+\frac{L_p+M}{p!}
 +\sum_{r=1}^p\frac{\kappa_r}{(r-1)!}.}
\]

### Proof

For a fixed symmetric \(r\)-linear form, expansion of
\(A[s+tv]^r\) at \(t=0\) gives

\[
 D_u\left[\frac1{r!}A[u]^r\right]_{u=s}
 =\frac1{(r-1)!}A[s]^{r-1}.
\]

Using \(M\ge0\), the Euclidean regularizer satisfies, also continuously at
\(s=0\),

\[
 D\left[\frac{M}{(p+1)!}\|u\|^{p+1}\right]_{u=s}
 =\frac{M}{p!}\|s\|^{p-1}\langle s,\cdot\rangle,
\]

whose dual norm is \(M\|s\|^p/p!\).

For \(p=1\), the next estimate is exactly the assumed Lipschitz bound on
\(Df\).  For \(p\ge2\), Taylor's integral formula applied to
\(g(t)=Df(x+ts)\in V^*\) yields

\[
 R:=Df(x+s)-\sum_{r=1}^p
 \frac{D^rf(x)[s]^{r-1}}{(r-1)!}
 =\frac1{(p-2)!}\int_0^1(1-t)^{p-2}
 (D^pf(x+ts)-D^pf(x))[s]^{p-1}\,dt.
\]

Consequently,

\[
 \|R\|_*
 \le\frac{L_p\|s\|^p}{(p-2)!}
 \int_0^1t(1-t)^{p-2}\,dt
 =\frac{L_p}{p!}\|s\|^p.
\]

Subtracting the differentiated frozen model gives the exact identity

\[
 Df(x+s)=D\widetilde m_x(s)
 -D\left[\frac{M}{(p+1)!}\|u\|^{p+1}\right]_{u=s}
 -\sum_{r=1}^p\frac{E_r[s]^{r-1}}{(r-1)!}+R.
\]

The triangle inequality and the three displayed bounds prove the result. □

## Corollary 2 (compatibility with Run 01) — `PROVED_ON_PAPER`

The partial-contraction bound implies

\[
 |E_r[s]^r|=|E_r[s]^{r-1}(s)|
 \le\|E_r[s]^{r-1}\|_*\|s\|
 \le\kappa_r\|s\|^{p+1}.
\]

Thus Run 01 applies with \(\eta_r=\kappa_r\).  If also

\[
 \widetilde m_x(s)\le\widetilde m_x(0)-c_1\|s\|^{p+1},
\]

then

\[
 f(x+s)\le f(x)-A\|s\|^{p+1},\qquad
 A=c_1+\frac{M-L_p}{(p+1)!}
 -\sum_{r=1}^p\frac{\kappa_r}{r!}.
\]

Strict decrease requires \(A>0\).  A sufficient coefficient-preserving
choice is \(M\ge L_p+(p+1)!\sum_r\kappa_r/r!\), after recomputing a step
for that model.

## Theorem 3 (conditional accepted-step rate) — `PROVED_ON_PAPER`

Suppose a sequence \(x_{k+1}=x_k+s_k\) is already given and the two preceding
results hold at every accepted step with uniform \(A>0\) and \(B\ge0\).
Assume \(f(x_k)\ge f_{\inf}>-\infty\), and set
\(\Delta=f(x_0)-f_{\inf}\).  Then, for every \(N\ge1\),

\[
 \sum_{k=0}^{N-1}\|Df(x_{k+1})\|_*^{(p+1)/p}
 \le\frac{B^{(p+1)/p}}{A}\Delta
\]

and

\[
 \min_{1\le j\le N}\|Df(x_j)\|_*
 \le B\left(\frac{\Delta}{AN}\right)^{p/(p+1)}.
\]

Indeed, telescope
\(A\sum_k\|s_k\|^{p+1}\le\Delta\), use
\(\|Df(x_{k+1})\|_*\le B\|s_k\|^p\), and average.  When \(B>0\),

\[
 N\ge\frac{\Delta}{A}
 \left(\frac B\varepsilon\right)^{(p+1)/p}
\]

ensures that one of \(x_1,\ldots,x_N\) has gradient norm at most
\(\varepsilon\).  This counts accepted steps only.  It is not an oracle- or
arithmetic-complexity theorem and does not by itself provide a computable
choice of the best output index.

## Proposition 4 (zero step)

If the hypotheses of Theorem 1 are genuinely certified at \(s=0\), then the
model-gradient condition gives \(\widetilde Df(x)=0\), while the \(r=1\)
partial-contraction condition gives
\(\|\widetilde Df(x)-Df(x)\|_*=0\).  Hence \(Df(x)=0\).

This is a sound mathematical termination rule, but it requires exact gradient
accuracy.  With an accessible absolute error certificate
\(\|\widetilde Df(x)-Df(x)\|_*\le\delta_1\), the realizable
\(\varepsilon\)-stopping test is instead

\[
 \|\widetilde Df(x)\|_*+\delta_1\le\varepsilon.
\]

## Boundary of the proved results

The local lemma does not prove that the oracle condition can be certified,
that a step satisfying both model conditions exists for arbitrary
\(c_1,c_2\), or that a refinement loop terminates.  The rate theorem is an
implication for a sequence having uniform certificates, not a complexity
claim for the source slide's unspecified algorithm.
