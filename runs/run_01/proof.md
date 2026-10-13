# Run 01 — Mathematical proof

## Theorem 1 (small-step degeneracy)

Let \(1\le r\le p\), and let \(E_r\) be a fixed symmetric \(r\)-linear form
on a finite-dimensional real normed space.  If some η,δ>0 satisfy

\[
 |E_r[s]^r|\le η\lVert s\rVert^{p+1}
 \quad\text{for all }\lVert s\rVert<δ,
\]

then \(E_r=0\).

### Proof

Fix \(u\).  For every sufficiently small \(t>0\), apply the hypothesis to
\(s=tu\), divide by \(t^r\), and obtain

\[
 |E_r[u]^r|\le η t^{p+1-r}\lVert u\rVert^{p+1}.
\]

Since \(p+1-r>0\), the right-hand side tends to zero.  Thus
\(E_r[u]^r=0\) for every \(u\).  The real polarization identity recovers a
symmetric multilinear form from its diagonal polynomial, so \(E_r=0\). □

## Theorem 2 (one-step decrease under accepted-step error)

Let \(p\ge1\), \(f:\mathbb R^n\to\mathbb R\) be \(C^p\), and let \(D^pf\)
be \(L_p\)-Lipschitz on \([x,x+s]\).  Define

\[
 T_p(x;s)=f(x)+\sum_{r=1}^p\frac{D^rf(x)[s]^r}{r!},
\]
\[
 \widetilde m_x(s)=f(x)+\sum_{r=1}^p
 \frac{\widetilde D^rf(x)[s]^r}{r!}
 +\frac{M}{(p+1)!}\lVert s\rVert^{p+1}.
\]

Suppose

\[
 |(\widetilde D^rf(x)-D^rf(x))[s]^r|
 \leη_r\lVert s\rVert^{p+1}
 \quad(r=1,…,p)
\]

and

\[
 \widetilde m_x(s)\le\widetilde m_x(0)
 -c_1\lVert s\rVert^{p+1}.
\]

Then

\[
 f(x+s)\le f(x)-
 \left(c_1+\frac{M-L_p}{(p+1)!}
 -\sum_{r=1}^p\frac{η_r}{r!}\right)
 \lVert s\rVert^{p+1}. \tag{3}
\]

### Proof

Let \(H=\lVert s\rVert^{p+1}\) and
\(S=\sum_rη_r/r!\).  By the triangle inequality,

\[
 |\widetilde T_p(x;s)-T_p(x;s)|\le SH.
\]

The integral Taylor remainder estimate gives

\[
 f(x+s)\le T_p(x;s)+\frac{L_p}{(p+1)!}H
 \le\widetilde T_p(x;s)
   +\left(S+\frac{L_p}{(p+1)!}\right)H.
\]

Since \(\widetilde m_x(0)=f(x)\), the model-decrease hypothesis is

\[
 \widetilde T_p(x;s)+\frac{M}{(p+1)!}H
 \le f(x)-c_1H.
\]

Eliminating \(\widetilde T_p\) gives exactly (3). □

## Corollary (regularization shift)

If

\[
 M\ge L_p+(p+1)!\sum_{r=1}^p\frac{η_r}{r!},
\]

then \(f(x+s)\le f(x)-c_1\lVert s\rVert^{p+1}\). If a base parameter
\(M_0\) is shifted by exactly

\[
 (p+1)!\sum_{r=1}^p\frac{η_r}{r!},
\]

the exact-oracle coefficient associated with \(M_0\) is preserved. This
corollary applies only after a step satisfying the decrease certificate for
the shifted model has been computed.

## Scope of the proof

The theorem proves a value inequality for one accepted step.  It does not
derive the Taylor remainder from first principles, control the true gradient,
prove that an admissible step exists, or establish global convergence.  The
counterexamples in `counterexamples.md` show why those conclusions require
additional assumptions.
