# Run 03 — Research synthesis

## Goal and independent phases

Run 03 addresses the algorithmic gap left by Runs 01–02: it specifies an
accessible certified oracle, a finite positive-accuracy rule, an admissible
inner step, and an implementable stopping rule for first-order
\(\varepsilon\)-stationarity. Researcher and Skeptic started independently and
in parallel and did not receive one another's provisional conclusions. Both
found the same fixed-threshold dichotomy. The final synthesis uses the
Researcher's augmented-model construction for a positive \(c_1\), while
retaining the Skeptic's warning that an arbitrary global minimizer of the
unaugmented model gives no uniform positive \(c_1\).

## Main result and status

The fixed-\(\rho\) algorithm in `proof.md`, Theorem 1, has status
`PROVED_ON_PAPER` and `LEAN_PARTIAL`. It returns a point \(z\) with

\[
  \|Df(z)\|_*\le\varepsilon
\]

after finitely many certified derivative-oracle bundles and finitely many
inner searches, under the explicit computable-oracle and certified-arithmetic
assumptions stated there. Its oracle-bundle bound is

\[
 \left\lfloor \frac{f(x_0)-f_{\inf}}{c_1}
  \left(\frac B\varepsilon\right)^{(p+1)/p}\right\rfloor+1.
\]

This is not a bit-, sample-, or tensor-arithmetic complexity bound. The
rational dense search proves finite logical computability but has no useful
known cost bound.

## Certified absolute oracle

At a rational query point \(x\) and positive algebraic tolerances
\(\delta_1,\ldots,\delta_p\), the oracle returns rational coefficients of
symmetric tensors \(G_r(x)\), together with externally valid certificates

\[
 \|G_r(x)-D^rf(x)\|_{\rm op}\le\delta_r.
\]

Every such request terminates. The algorithm never evaluates an inaccessible
actual error. This is a declared oracle class, not a claim that arbitrary
\(C^p\) functions have computable derivatives. The class is nonempty and
genuinely inexact: certified rational interval approximations for derivatives
of \(f(x)=x^2/2+a\cos x\), rational \(a>1\), give an example.

## Fixed target accuracy

Assume the known Lipschitz constant satisfies \(L_p\ge0\). Choose
\(c_1>0\), \(\kappa_r>0\), and \(c_2>(p+1)c_1\). Put

\[
 S=\sum_{r=1}^p\frac{\kappa_r}{r!},\quad
 T=\sum_{r=1}^p\frac{\kappa_r}{(r-1)!},\quad
 M=L_p+(p+1)!S,
\]

\[
 B=c_2+\frac{L_p+M}{p!}+T,\qquad
 \rho=(\varepsilon/B)^{1/p},\qquad
 \delta_r=\kappa_r\rho^{p-r+1}.
\]

The tolerance is requested directly and does not depend on the unknown step.
This removes the circular refinement of Run 02.

## Algorithm

At \(x\), query one bundle at the fixed tolerances. If
\(\|G_1(x)\|_*+\delta_1\le\varepsilon\), return \(x\). Otherwise form

\[
 m_x(u)=f(x)+\sum_{r=1}^p\frac{G_r(x)[u]^r}{r!}
       +\frac{M}{(p+1)!}\|u\|^{p+1}
\]

and find a nonzero rational \(s\) satisfying the two strict, decidable tests

\[
 m_x(s)<m_x(0)-c_1\|s\|^{p+1},\qquad
 \|Dm_x(s)\|_*<c_2\|s\|^p.
\]

If \(\|s\|\le\rho\), return \(x+s\); if \(\|s\|>\rho\), accept the step
and repeat. The constant term \(f(x)\) cancels from the test, so no function
oracle is needed.

## Why an admissible step exists

Failure of the base stopping test implies \(G_1(x)\ne0\), because
\(\delta_1=(\kappa_1/B)\varepsilon<\varepsilon\). Define

\[
 q_x(u)=m_x(u)-f(x)+c_1\|u\|^{p+1}.
\]

It is coercive. Its derivative at zero is nonzero, so its global minimum is
attained at some \(s_*\ne0\) with \(q_x(s_*)<q_x(0)\). At that minimum,

\[
 Dm_x(s_*)=-(p+1)c_1\|s_*\|^{p-1}\langle s_*,\cdot\rangle.
\]

Hence both model tests hold strictly when \(c_2>(p+1)c_1\). By continuity
they hold on a nonempty open neighbourhood. A fair enumeration of rational
vectors, coupled to exact real-algebraic comparisons, therefore terminates.
This construction enforces positive \(c_1\); it does not infer it from an
arbitrary minimizer of the original model.

## Large versus small steps

For \(t=\|s\|>\rho\),

\[
 \|E_r[s]^{r-1}\|_*
 \le\delta_rt^{r-1}
 =\kappa_r\rho^{p-r+1}t^{r-1}
 \le\kappa_rt^p.
\]

Runs 01–02 then give model-to-objective decrease with

\[
 A=c_1+\frac{M-L_p}{(p+1)!}-S=c_1
\]

and gradient transfer with constant \(B\).

For \(t\le\rho\), the absolute-error version of gradient transfer gives

\[
 \|Df(x+s)\|_*
 \le\left(c_2+\frac{L_p+M}{p!}\right)t^p
 +\sum_{r=1}^p\frac{\delta_rt^{r-1}}{(r-1)!}
 \le B\rho^p=\varepsilon.
\]

Thus a short step terminates with a direct, accessible stationarity
certificate. It is never fed back into a step-dependent refinement loop.

## Finite refinement and cost boundary

The direct oracle needs one finite bundle per outer iteration. If only a
geometric interface is available, with \(d_r\gamma^j\), \(0<\gamma<1\), then

\[
 J=\max\left(0,\max_r\left\lceil
 \frac{\log(d_r/\delta_r)}{\log(1/\gamma)}\right\rceil\right)
\]

refinements suffice before solving any model. Keeping the achieved target
thereafter costs at most \(Q+J\) bundles; restarting refinement costs at most
\((J+1)Q\). This is finite because the target is positive and fixed.

The cost of producing one certified tensor at tolerance \(\delta_r\), and the
arithmetic cost of the rational inner enumeration, remain `OPEN`. If certified
cost functions \(C_r(\delta_r)\) are supplied, the primitive oracle cost is at
most \(Q\sum_r C_r(\delta_r)\).

## Scientific boundary

The theorem proves first-order stationarity only. It proves neither objective
optimality nor convergence of iterates. Its \((p+1)/p\) exponent is standard
and no novelty claim is made. Compared with VERIFY/dynamic-accuracy methods,
the fixed-target scheme removes rejected steps and function evaluations but
places all target-accuracy cost inside the certified oracle and uses a
theoretical, inefficient inner search.
