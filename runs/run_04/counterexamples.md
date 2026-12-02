# Run 04 — Independent Skeptic findings

## Independence and scope

This phase was performed without reading or receiving the Researcher's
provisional Run 04 conclusions. It attacks replacing Run 03's rational
enumeration by gradient descent on

\[
 q(s)=m_x(s)-m_x(0)+c_1\|s\|^{p+1}
     =\sum_{r=1}^p\frac{G_r[s]^r}{r!}+a\|s\|^{p+1},
 \qquad a=\frac{M}{(p+1)!}+c_1>0.
\]

Put \(\beta=c_2-(p+1)c_1>0\). The sufficient tests

\[
 q(s)<0,\qquad \|Dq(s)\|_*<\beta\|s\|^p                         \tag{S}
\]

imply both strict Run 03 model certificates. The first is exactly the value
test, and

\[
 \|Dm_x(s)\|_*
 \le \|Dq(s)\|_*+(p+1)c_1\|s\|^p<c_2\|s\|^p.
\]

The conclusion is mixed. Plain fixed-step gradient descent is **REJECTED**.
A coefficient-aware, descent-controlled method does have a finite (very
pessimistic) real-arithmetic bound; this is **PROVED_ON_PAPER** below. That
bound is not yet bit complexity and, for even \(p\), does not by itself
preserve Run 03's rational-query invariant.

## 1. No globally Lipschitz gradient for \(p\ge2\)

**REJECTED:** a coefficient-independent fixed step.

The radial Hessian grows as

\[
 \|D^2(a\|s\|^{p+1})\|_{\rm op}\asymp ap(p+1)\|s\|^{p-1}.
\]

Thus \(Dq\) is not globally Lipschitz for \(p\ge2\). There is an explicit
one-dimensional \(p=2\) divergence example. Given any prescribed
\(\alpha>0\), let

\[
 q(t)=|t|^3-bt,\qquad b=\frac{2}{\alpha^2},\qquad t_0=0.
\]

This is an augmented-model form with \(G_1=-b\ne0\), \(G_2=0\), and positive
radial coefficient. Exact gradient descent gives

\[
 t_{k+1}=t_k-\alpha(3t_k|t_k|-b),
\]

so

\[
 t_1=\frac2\alpha,\qquad t_2=-\frac8\alpha,\qquad
 t_3=\frac{186}{\alpha}.
\]

Indeed, for \(y_k=\alpha t_k\) the recurrence is
\(y_{k+1}=y_k-3y_k|y_k|+2\). Once \(|y_k|\ge2\), signs alternate and
\(|y_{k+1}|\ge3|y_k|^2-|y_k|-2>|y_k|\); hence the iterates diverge. A safe
step must depend on a bounded region and on the returned coefficients, or use
certified backtracking.

For \(p=1\), \(q\) is instead a strongly convex quadratic because \(a>0\);
\(Dq\) is globally Lipschitz. Any theorem for all \(p\ge1\) must separate this
easy case from \(p\ge2\).

## 2. Nonconvexity and nonglobal stationary points

### Explicit \(p=3\) example — **PROVED_ON_PAPER**

Consider

\[
 q(t)=t^4-\frac{22}{15}t^3-\frac{19}{5}t^2+\frac45t,
\qquad
 q'(t)=4(t+1)(t-\tfrac1{10})(t-2).
\]

It has local minima at \(-1\) and \(2\), with

\[
 q(-1)=-\frac{32}{15},\qquad q(2)=-\frac{28}{3}.
\]

Hence \(-1\) is not global. Starting from \(t_0=0\), gradient descent with
\(0<\alpha\le5/66\) stays in \([-1,0]\), decreases monotonically, and converges
to \(-1\). On this interval \(q'>0\), and

\[
 \frac{q'(t)}{t+1}=4(t-\tfrac1{10})(t-2)\le\frac{66}{5},
\]

so no iterate overshoots \(-1\); the only stationary point in the limiting
interval is \(-1\).

This fits the augmented model with \(p=3\) and \(a=1\). For example take
\(c_1=1/100\), \(M=594/25\), and \(c_2=1/20>4c_1\), with the displayed lower
order coefficients used as \(G_1,G_2,G_3\).

This refutes any claim that gradient descent computes the global minimizer
used in Run 03's existence proof. It does **not** refute gradient descent as
an admissible-step solver: at the nonglobal minimum \(q(-1)<0\) and
\(Dq(-1)=0\), so (S) holds. More generally, if a method starts at zero, makes
a strict descent, preserves \(q<0\), and reaches small gradient at a nonzero
point, global optimality and convexity are irrelevant.

## 3. Explicit descent bound with exact arithmetic

**PROVED_ON_PAPER.** Assume dense coefficients are available and compute

\[
 H_r\ge\|G_r\|_{\rm op}
\]

(the coefficient Frobenius norm is a valid computable choice). Set

\[
 C=\sum_{r=1}^p\frac{H_r}{r!},\qquad
 R=\max\{1,C/a\}.
\]

Failure of Run 03's base test implies \(G_1\ne0\), hence \(C>0\). Every point
in the zero sublevel \(q(s)\le0\) obeys \(\|s\|\le R\): for \(\|s\|\ge1\),

\[
 a\|s\|^{p+1}
 \le\sum_r\frac{H_r}{r!}\|s\|^r
 \le C\|s\|^p.
\]

Define

\[
 \Gamma=\sum_{r=1}^p\frac{H_rR^{r-1}}{(r-1)!}
       +(p+1)aR^p,
\]

\[
 L=\sum_{r=2}^p\frac{H_r(2R)^{r-2}}{(r-2)!}
       +p(p+1)a(2R)^{p-1}.
\]

Choose a positive rational step satisfying

\[
 \alpha\le\min\{1/L,R/\Gamma\}.                            \tag{A}
\]

Starting at \(s_0=0\), use \(s_{j+1}=s_j-\alpha Dq(s_j)\). Every update from
the zero sublevel has length at most \(R\), hence its segment lies in the ball
of radius \(2R\), where \(Dq\) is \(L\)-Lipschitz. The descent lemma gives

\[
 q(s_{j+1})\le q(s_j)-\frac\alpha2\|Dq(s_j)\|_*^2.          \tag{D}
\]

In particular,

\[
 q(s_1)\le-d,\qquad d=\frac\alpha2\|G_1\|_*^2>0,
\]

and all later iterates remain in the zero sublevel and radius-\(R\) ball.
Moreover \(q(s_j)\le-d\) implies

\[
 \|s_j\|\ge r_0:=\min\{1,d/C\}>0,                          \tag{R0}
\]

because for \(\|s\|\le1\), \(q(s)\ge-C\|s\|\). On the radius-\(R\) ball,
\(q(s)\ge-CR^p\). If the conservative stopping test

\[
 \|Dq(s_j)\|_*\le\frac\beta2\|s_j\|^p                     \tag{T}
\]

has not fired, (D) decreases \(q\) by more than
\(\alpha\beta^2r_0^{2p}/8\). Therefore (T), and thus the strict Run 03
certificates, is reached after no more than

\[
 I=
 1+\left\lceil\frac{8CR^p}{\alpha\beta^2r_0^{2p}}\right\rceil. \tag{I}
\]

The factor \(1/2\) leaves a strict margin:

\[
 \|Dm_x(s_j)\|_*
 \le\left((p+1)c_1+\frac\beta2\right)\|s_j\|^p
 <c_2\|s_j\|^p.
\]

Thus nonconvexity, local rather than global smoothness, and convergence to a
nonglobal stationary point can be handled. Formula (I) is a real-arithmetic
iteration bound, not a practical or bit bound; its dependence through \(r_0\)
can be extremely poor.

## 4. Even-\(p\) compatibility problem — **OPEN**

Run 03 queries its derivative oracle only at rational points and uses rational
steps to preserve rational outer iterates. Exact gradient descent does not
preserve this invariant for even \(p\), because the radial gradient is

\[
 (p+1)a\|s\|^{p-1}s.
\]

When \(p\) is even, a rational vector generally produces an irrational
algebraic norm factor. The next inner iterate and an accepted outer point can
then be algebraic, outside the stated oracle interface. For odd \(p\), this
gradient is polynomial and rational iterates are preserved if the step and
coefficients are rational.

One must either extend the certified oracle and its cost model to algebraic
query points, including representation-size costs, or round a strict-margin
inner iterate to a rational vector. The latter is feasible on paper using
\(q\le-d\), (R0), local value/gradient Lipschitz bounds, and a sufficiently
small rational perturbation. But the rounding radius, rational construction,
and bit growth must be counted. Invoking density alone reintroduces Run 03's
unquantified search. Repeated exact radicals can also cause rapidly growing
algebraic representations.

## 5. Strict and finite-precision stopping

**REJECTED:** using only
\(\|Dq(s)\|_*\le\beta\|s\|^p\). It proves only the non-strict model bound,
whereas Run 03 uses strict tests. Test (T) repairs this mismatch.

In floating-point or interval arithmetic, an arbitrary strict comparison may
remain undecidable at equality. A certified implementation must test separated
sufficient conditions, for example (T) and \(q\le-d/2\), and refine intervals
only until those nonzero margins are resolved. The refinement cost depends on
coefficient bit lengths and the arithmetic model.

Also, \(Dq(s_j)\to0\) alone does not prove finite termination of a relative
test whose right side may tend to zero. The quantitative separation (R0) is
essential.

## 6. Coefficient sizes are absent from Run 03's outer bound

Returned higher derivative tensors need not be bounded by \(L_p\) or the
constants in the Run 03 bundle count. For \(p=2\),

\[
 f_K(t)=\frac K2t^2
\]

is lower bounded and has \(L_2=0\), while \(D^2f_K=K\) is arbitrarily large.
A prescribed initial gap does not bound \(K\): take
\(t_0=(2\Delta/K)^{1/2}\). This can use entirely rational data, for example
\(\Delta=1/2\), \(K=N^2\), and \(t_0=1/N\). Consequently local smoothness,
safe step sizes, tensor contraction costs, and bit sizes cannot be bounded
from Run 03's constants alone.

Per-bundle \(H_{k,r}\) are computable from returned dense arrays and make (I)
an adaptive bound. A uniform theorem must assume explicit \(H_r^{\max}\),
derive them from additional structure, or sum the actual per-bundle costs.
Hiding their maximum in an unnamed constant would violate the protocol.

## 7. Certified derivative production

### Smoothness alone is insufficient — **REJECTED**

The assumptions \(f\in C^p\) and Lipschitz \(D^pf\) do not imply that
derivatives or operator-norm certificates are computable from an unspecified
representation of \(f\). Thus \(C_r(\delta_r)\) is only a conditional cost
model unless the input language and observations are stated.

With noisy value observations, arbitrarily small certified derivative error
is impossible at fixed noise. Already in one dimension, bounded smooth bumps
of width \(h\) and slope amplitude \(A\) can have gradient Lipschitz constant
\(O(A/h)\), value amplitude \(O(Ah)\), and opposite derivatives at the origin
while remaining indistinguishable within noise \(\nu\). Taking
\(h\asymp A/L_1\) gives the unavoidable scale
\(A\asymp\sqrt{L_1\nu}\). A sample theorem must state whether values are exact,
stochastic, or deterministically noisy and how noise decreases.

### Concrete restricted implementation — **PROVED_ON_PAPER**

For a rational polynomial supplied by its monomial coefficient list, at a
rational point all derivative tensor entries are rational and computable
exactly. The oracle can return them, or rationally round/perturb them with
coefficient Frobenius error at most \(\delta_r\). Since operator norm is at
most Frobenius norm, this is a valid positive-error certificate. This is a
concrete, though narrow, certified oracle.

It is not dimension-free. A dense symmetric order-\(r\) tensor has

\[
 N_r=\binom{n+r-1}{r}
\]

independent entries, so writing it costs \(\Omega(N_r)\), and model/gradient
contractions must account for comparable input size. Coordinatewise
enclosures must be converted to an operator certificate, for example via a
Frobenius bound and an \(N_r^{1/2}\) factor. A total bound omitting \(n\),
tensor representation, and precision is incomplete.

Interval/ball automatic differentiation for analytic expressions is another
possible implementation only after specifying an expression language, domain
enclosures, rounding model, and termination proof. Ordinary floating-point
derivatives are not certificates.

## 8. Combination with the Run 03 outer count

Run 03 proves

\[
 Q\le\left\lfloor\frac{f(x_0)-f_{\inf}}{c_1}
       \left(\frac B\varepsilon\right)^{(p+1)/p}\right\rfloor+1.
\]

With supplied certified-oracle, tensor-operation, and rationalization or
algebraic-representation costs, valid accounting has the conditional form

\[
 \sum_{k=0}^{Q-1}\left[
    \sum_{r=1}^p C_{k,r}(\delta_r)
   +I_k C_{\rm grad}(n,p,\{N_r\},{\rm precision})
   +C_{{\rm cert/round},k}\right].                         \tag{Total}
\]

Here \(I_k\) must be justified, for example by (I) from the \(k\)-th returned
bundle. Replacing the sum by \(Q\) times a uniform maximum requires those
maxima as assumptions. Multiplying \(Q\) merely by a unit-cost iteration count
is not bit or sample complexity.

A total real-arithmetic theorem is plausible under dense rational data,
uniform coefficient bounds, and certified rationalization (or an
algebraic-point oracle). A useful total bit/sample theorem under only Run 03's
assumptions remains **OPEN**.

## 9. Boundary and degenerate cases

- **\(p=1\):** the model is strongly convex quadratic and globally smooth; the
  outer exponent is \(2\). This does not validate the same argument for
  \(p\ge2\).
- **\(p=2\):** \(a\|s\|^3\) is locally but not globally smooth; the divergence
  example applies and exact rational inner iterates are not preserved. The
  outer exponent is \(3/2\).
- **Zero oracle error:** exact tensors can be returned under positive Run 03
  tolerances. Setting all \(\kappa_r=0\) changes the stated assumptions and may
  demand exact irrational or uncomputable data. Zero error does not imply zero
  production or bit cost.
- **Base-test boundary:** Run 03 has
  \(\delta_1=(\kappa_1/B)\varepsilon<\varepsilon\), so failure really implies
  \(G_1\ne0\), needed for \(d,r_0>0\).
- **\(c_2=(p+1)c_1\):** then \(\beta=0\), so no positive residual margin or
  bound (I) exists. Strict inequality is essential.
- **\(G_1=0\):** if the solver is nevertheless called, strict first descent
  fails and zero may be stationary. Run 03 control flow is essential.
- **\(\varepsilon=0\):** fixed positive threshold and separation disappear;
  finite exact stationarity is not proved.
- An effective inner solver still proves only first-order stationarity, not
  objective optimality or convergence of iterates.

## 10. Status summary and minimal additions

1. **REJECTED:** coefficient-independent fixed-step gradient descent for
   \(p\ge2\).
2. **REJECTED:** claiming convergence to a global minimizer of a nonconvex
   augmented model.
3. **PROVED_ON_PAPER:** coefficient-aware descent with (A), (T), and exact
   arithmetic terminates within (I) and returns a valid Run 03 inner step.
4. **OPEN:** rational outer-iterate preservation and its cost for even \(p\),
   unless the oracle is extended to algebraic points.
5. **REJECTED:** treating \(Q\sum_r C_r(\delta_r)\) as total complexity without
   defining input representation, tensor size, contractions, certification,
   rounding, and bit costs.
6. **PROVED_ON_PAPER** for a restricted class: rational polynomials admit a
   concrete certified dense derivative oracle.
7. **OPEN:** a useful uniform total bit/sample bound for the full Run 03 class.

The minimal additions for a defensible real-arithmetic theorem are computable
tensor-norm upper bounds, a local descent step or certified backtracking rule,
a strict residual margin, explicit tensor-operation costs, and either
rationalized output with a quantified perturbation radius or an oracle on
algebraic points. Bit/sample complexity additionally needs an input language,
precision/rounding model, output-size accounting, and uniform
coefficient/conditioning bounds.
