# Run 02 — Independent skeptic findings and counterexamples

## Verdict

The gradient-transfer lemma survives independent attack, with the Euclidean
geometry and frozen symmetric tensors made explicit.  Algorithmic
realizability does not follow from it.

## Counterexample 1: refine-and-resolve need not terminate — `REJECTED`

Fix any \(p\ge1\), let \(f\equiv0\) on \(\mathbb R\), and work at \(x=0\).
At refinement \(j\), let the oracle return

\[
 \widetilde Df(0)=\delta_j>0,\qquad
 \widetilde D^rf(0)=0\ (r\ge2),
\]

where \(\delta_j\downarrow0\) but every \(\delta_j\ne0\).  The exact global
minimizer of

\[
 m_j(u)=\delta_ju+\frac{M}{(p+1)!}|u|^{p+1}
\]

is \(s_j=-h_j\), where

\[
 h_j^p=\frac{p!\delta_j}{M}.
\]

It satisfies

\[
 Dm_j(s_j)=0,\qquad
 m_j(s_j)-m_j(0)
 =-\frac{Mp}{(p+1)!}h_j^{p+1}.
\]

Thus both source model certificates hold with \(c_2=0\) and every
\(c_1\le Mp/(p+1)!\).  But the \(r=1\) partial-contraction test requires

\[
 \delta_j\le\kappa_1h_j^p
 =\kappa_1\frac{p!\delta_j}{M},
\]

equivalently \(M\le p!\kappa_1\).  If \(M>p!\kappa_1\), no finite
refinement is accepted although the errors converge to zero and the true
point is stationary.  The coefficient-preserving Run 01 choice is especially
in tension with this test because its \(\kappa_1\) contribution is
\((p+1)!\kappa_1>p!\kappa_1\).

Therefore geometric refinement plus repeated exact model minimization is not
unconditionally finite.  A positive-accuracy stopping test, exactness at true
stationarity, or a proved positive lower bound on every nonterminal step is
needed.

## Counterexample 2: exact global minimization does not give uniform \(c_1\)

For \(p=3\), \(R>0\), and \(a>0\), consider the one-dimensional model

\[
 m_a(t)-m_a(0)
 =R\big((t-1)^2(t^2+a)-a\big)
 =R\big(t^4-2t^3+(1+a)t^2-2at\big).
\]

This has the required form “cubic Taylor polynomial plus
\(M|t|^4/4!\)” with \(M=24R\).  Its global minimum is attained at \(s=1\),
its model gradient there is zero, and

\[
 m_a(0)-m_a(1)=Ra.
\]

Since \(|s|^4=1\) and \(a\downarrow0\) is arbitrary, no uniform positive
\(c_1\) depending only on \(M\) follows from exact global minimization.
At \(a=0\), both \(0\) and \(1\) are global minima and the nonzero minimizer
has zero decrease.  The polynomial coefficients are legitimate derivatives
of a \(C^3\) function at the base point, with constant third derivative and
\(L_3=0\).

Hence an inner method must explicitly enforce a quantitative decrease
certificate or use a separately analyzed Cauchy/acceptance mechanism.

## Counterexample 3: arbitrary \(c_1,c_2\) can be incompatible

Let \(p=1\), \(f(t)=t^2/2\), \(x=1\), use the exact oracle and \(M=1\).
With \(c_2=0\), the only model-stationary step is \(s=-1\); the model decrease
is \(1/2\).  It cannot satisfy a certificate with \(c_1=2\).  The zero step
does not satisfy the gradient certificate.  Thus existence for arbitrary
fixed certificate constants is false.

## Fixed-tensor neighbourhood interpretation degenerates

If one fixed symmetric \(E_r\) obeys

\[
 \|E_r[s]^{r-1}\|_*\le\kappa_r\|s\|^p
\]

for every sufficiently small \(s\), put \(s=tu\), divide by \(t^{r-1}\),
and let \(t\downarrow0\).  Since \(p-r+1>0\),
\(E_r[u]^{r-1}=0\) for every \(u\); symmetry and polarization give
\(E_r=0\).  Therefore the neighbourhood-uniform fixed-error interpretation
is `REJECTED`, just as for the scalar Run 01 condition.  An accepted-step or
dynamically changing oracle is necessary.

## What is sufficient for a finite refinement at positive tolerance

A conditional finite procedure can be proved if all of the following are
added explicitly:

1. for every requested \(\delta_r>0\), an oracle returns in finite time a
   symmetric tensor with a certified operator bound
   \(\|E_r\|_{\rm op}\le\delta_r\);
2. before testing step-dependent accuracy, the algorithm applies
   \(\|\widetilde Df(x)\|_*+\delta_1\le\varepsilon\) with
   \(\varepsilon>0\);
3. a finite inner procedure produces a nonzero step satisfying both model
   certificates whenever the stopping test fails;
4. uniform bounds on approximate tensors and the gradient certificate imply
   a positive lower bound on such nonterminal steps;
5. requested tolerances tend to zero and \(\kappa_r>0\).

Under these extra assumptions, eventually
\(\delta_r\le\kappa_r\|s\|^{p-r+1}\), which implies the desired partial
contraction bound.  This establishes logical realizability for a specified
oracle/solver model, but no useful uniform cost bound: the number and cost of
refinements and inner solves remain `OPEN` for the source method.

## Zero-step warning

Returning \(s=0\) from an inner solver is not itself a stationarity
certificate.  It becomes sound only together with the \(r=1\) partial bound,
which forces exact gradient accuracy.  With finite absolute accuracy, only an
explicit \(\varepsilon\)-test such as the one above is implementable.
