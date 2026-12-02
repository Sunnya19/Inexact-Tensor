# Run 03 — Mathematical proofs

## Conventions and assumptions

Let \(V=\mathbb R^n\) with Euclidean norm and dual norm. Let \(p,n\ge1\),
\(\varepsilon>0\), and let \(f\in C^p(V)\) satisfy

\[
 \|D^pf(x)-D^pf(y)\|_{\rm op}\le L_p\|x-y\|\quad(x,y\in V),
 \qquad f(x)\ge f_{\inf}>-\infty.
\]

All approximate tensors are symmetric and frozen while differentiating a
model. Fix rational data \(x_0,\varepsilon,L_p,c_1,c_2,\kappa_r\), with

\[
 L_p\ge0,\qquad c_1>0,\qquad \kappa_r>0,\qquad
 c_2>(p+1)c_1.
\]

The certified oracle accepts every rational point and every positive
algebraic tolerance vector and, in finite time, returns rational tensor
coefficients \(G_r(x)\) and valid certificates

\[
 \|G_r(x)-D^rf(x)\|_{\rm op}\le\delta_r.
\]

Strict inequalities between the resulting real algebraic expressions are
decidable. These computability assumptions are part of the task class.

Define

\[
 S=\sum_{r=1}^p\frac{\kappa_r}{r!},\quad
 T=\sum_{r=1}^p\frac{\kappa_r}{(r-1)!},\quad
 M=L_p+(p+1)!S,
\]

\[
 B=c_2+\frac{L_p+M}{p!}+T,\quad
 \rho=(\varepsilon/B)^{1/p},\quad
 \delta_r=\kappa_r\rho^{p-r+1}.
\]

All these constants are positive, and \(B>\kappa_1\).

## Algorithm FRTM

At iterate \(x\):

1. query \(G_1(x),\ldots,G_p(x)\) at the fixed tolerances \(\delta_r\);
2. if \(\|G_1(x)\|_*+\delta_1\le\varepsilon\), return \(x\);
3. otherwise enumerate rational \(s\ne0\) until
   \[
   m_x(s)<m_x(0)-c_1\|s\|^{p+1},\qquad
   \|Dm_x(s)\|_*<c_2\|s\|^p,
   \]
   where
   \[
   m_x(u)=f(x)+\sum_{r=1}^p\frac{G_r(x)[u]^r}{r!}
          +\frac{M}{(p+1)!}\|u\|^{p+1};
   \]
4. if \(\|s\|\le\rho\), return \(x+s\); otherwise set \(x\leftarrow x+s\).

The search compares only \(m_x(s)-m_x(0)\), so it does not query \(f(x)\).

## Lemma 1 (sound base-point stopping) — `PROVED_ON_PAPER`

If \(\|G_1(x)\|_*+\delta_1\le\varepsilon\), then
\(\|Df(x)\|_*\le\varepsilon\).

### Proof

The oracle certificate and triangle inequality give
\(\|Df(x)\|_*\le\|G_1(x)\|_*+\delta_1\). □

## Lemma 2 (existence and finite discovery of a step) — `PROVED_ON_PAPER`

If the base-point test fails, the rational enumeration in step 3 terminates.

### Proof

Since

\[
 \delta_1=\kappa_1\rho^p=(\kappa_1/B)\varepsilon<\varepsilon,
\]

failure implies \(G_1(x)\ne0\). Remove the irrelevant constant and put

\[
 q(u)=\sum_{r=1}^p\frac{G_r(x)[u]^r}{r!}
      +\left(\frac{M}{(p+1)!}+c_1\right)\|u\|^{p+1}.
\]

The positive degree-\(p+1\) radial term dominates the degree-at-most-\(p\)
tensor polynomial, so \(q\) is coercive and attains a global minimum \(s_*\).
Moreover, \(Dq(0)=G_1(x)\ne0\). Along the negative gradient direction,
\(q\) is strictly below \(q(0)=0\) for all sufficiently small positive
lengths. Hence \(q(s_*)<0\) and \(s_*\ne0\).

At the minimizer, \(Dq(s_*)=0\). The Euclidean derivative of
\(c_1\|u\|^{p+1}\) has dual norm
\((p+1)c_1\|u\|^p\), so

\[
 m_x(s_*)-m_x(0)<-c_1\|s_*\|^{p+1},\qquad
 \|Dm_x(s_*)\|_*=(p+1)c_1\|s_*\|^p<c_2\|s_*\|^p.
\]

Both inequalities are strict and their two sides are continuous near the
nonzero point \(s_*\). They therefore hold on a nonempty open neighbourhood
of \(s_*\), which contains a rational vector. Fair rational enumeration finds
one after finitely many trials, and the assumed algebraic comparison procedure
decides both tests. □

## Lemma 3 (large-step transfer) — `PROVED_ON_PAPER`

Let \(s\) pass the model tests and let \(t=\|s\|>\rho\). Then

\[
 f(x+s)\le f(x)-c_1t^{p+1}
\]

and

\[
 \|Df(x+s)\|_*
 \le B t^p.
\]

### Proof

For every \(r\), the operator certificate yields

\[
 \|(G_r-D^rf(x))[s]^{r-1}\|_*
 \le \kappa_r\rho^{p-r+1}t^{r-1}\le\kappa_rt^p,
\]

because \(1\le r\le p\) and \(\rho<t\). Run 02's gradient-transfer theorem
gives the second conclusion with the displayed \(B\). Partial contraction
implies the scalar error used by Run 01. Its decrease coefficient is

\[
 c_1+\frac{M-L_p}{(p+1)!}-\sum_{r=1}^p\frac{\kappa_r}{r!}
 =c_1.
\]

Run 01 therefore gives the first conclusion. □

## Lemma 4 (small-step stationarity) — `PROVED_ON_PAPER`

Let \(s\) pass the model-gradient test and let \(t=\|s\|\le\rho\). Then
\(\|Df(x+s)\|_*\le\varepsilon\).

### Proof

The same exact decomposition as in Run 02, but before imposing a
step-dependent error bound, gives

\[
 \|Df(x+s)\|_*
 \le\left(c_2+\frac{L_p+M}{p!}\right)t^p
 +\sum_{r=1}^p\frac{\delta_rt^{r-1}}{(r-1)!}.
\]

Here the terms are respectively the model residual, gradient Taylor
remainder, regularizer gradient, and certified absolute tensor errors. Since
\(0\le t\le\rho\),

\[
 \delta_rt^{r-1}
 =\kappa_r\rho^{p-r+1}t^{r-1}\le\kappa_r\rho^p.
\]

Also \(t^p\le\rho^p\). Summation gives
\(\|Df(x+s)\|_*\le B\rho^p=\varepsilon\). This proof includes \(s=0\); the
\(r=1\) error term is then \(\delta_1\). □

## Theorem 1 (finite realizable first-order stationarity) — `PROVED_ON_PAPER`

Under the conventions and assumptions above, FRTM terminates and returns
\(z\) with \(\|Df(z)\|_*\le\varepsilon\). If
\(\Delta=f(x_0)-f_{\inf}\), the number \(K\) of accepted large steps and the
number \(Q\) of outer derivative-oracle bundles obey

\[
 K\le\left\lfloor\frac{\Delta}{c_1\rho^{p+1}}\right\rfloor,
\qquad
 Q\le\left\lfloor\frac{\Delta}{c_1}
 \left(\frac B\varepsilon\right)^{(p+1)/p}\right\rfloor+1.
\]

There are at most \(pQ\) individual derivative requests and \(Q\) finite
inner searches. The algorithm uses no function-value requests.

### Proof

Every nonterminal iteration has, by Lemma 2, a finitely discoverable step. A
large accepted step decreases \(f\) by more than
\(c_1\rho^{p+1}\), by Lemma 3. Since \(f\ge f_{\inf}\), there can be only the
displayed number of such steps. Thus a subsequent iteration must take one of
the two terminal branches. Lemmas 1 and 4 prove their soundness. Substituting
\(\rho=(\varepsilon/B)^{1/p}\) gives the bound on \(Q\). □

## Proposition 5 (finite geometric target refinement) — `PROVED_ON_PAPER`

Suppose the oracle interface starts with bounds \(d_r>0\) and reduces every
bound by \(0<\gamma<1\) per refinement. Refinement to the fixed target ends
after at most

\[
 J=\max\left(0,\max_r\left\lceil
 \frac{\log(d_r/\delta_r)}{\log(1/\gamma)}\right\rceil\right)
\]

rounds. Retaining the target accuracy across points gives at most \(Q+J\)
bundles; restarting at each point gives at most \((J+1)Q\).

### Proof

The formula is exactly the least uniform integer ensuring
\(\gamma^Jd_r\le\delta_r\) for every \(r\). The target is positive and does
not depend on a computed step. Once reached, each new point is queried at the
same target. □

## Exact boundary

The theorem counts calls to the certified derivative primitive. It supplies
no bound for producing a certificate at tolerance \(\delta_r\), no sample
complexity, and no useful cost for rational enumeration; these are `OPEN`.
It proves first-order stationarity, not objective optimality or convergence of
iterates. Lean verifies only the algebraic power dichotomy and associated
finite-sum transfer described in `lean_report.md`; the complete analytic and
algorithmic theorem is `LEAN_PARTIAL`.
