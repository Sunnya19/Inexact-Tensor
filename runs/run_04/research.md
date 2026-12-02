# Run 04 — Effective inner solver: Researcher working record

Mathematical status: `PROVED_ON_PAPER` for the statements below, submitted to
independent review. Lean status is assigned separately by the Prover. The
Researcher independent phase is complete; no Skeptic output was consulted.

The useful mechanism is a negative first augmented-model value and a
quantitative nonzero gradient at the origin. At a sufficiently accurate
stationary point, local gradient Lipschitzness forces its norm away from zero.
Therefore an absolute gradient tolerance implies the relative model-gradient
condition.
No convexity, PL inequality, or convergence to a global model minimizer is
needed. Global gradient Lipschitzness of a degree >2 model is not assumed.

For rational frozen tensors define rational coefficient bounds
`H_r=sum of absolute values of every dense tensor entry`,
`H=sum H_r/r!`, `a=M/(p+1)!+c1`, `beta=c2-(p+1)c1>0`, and

```
R=1+2H/a,
G=sum H_r R^(r-1)/(r-1)! +(p+1)aR^p,
L=sum_{r=2}^p H_r(2R)^(r-2)/(r-2)! +p(p+1)a(2R)^(p-1),
h=min(1/L,R/(2G)).
```

These constants may use upper bounds on the entry sums instead of equality.
They are rational, positive, and obtained directly from the returned tensors.
Let a rational `b` satisfy `0<b<=||g0||`, where `g0=G_1`. For the outer
algorithm choose `b=epsilon-delta_1=(1-kappa_1/B)epsilon>0`: failure of
the unchanged base-point stopping test ensures the stronger strict bound.
For a standalone model one may choose
`b=||g0||^2/(1+H_1)`, which is positive and at most `||g0||`.
Set

```
ell=b/(2L),
tau=min(G,b/2,beta ell^p/2)>0,
D=H R^p,
T_inner=floor(32 D/(3h tau^2))+1.
```

## The constructive rational inner algorithm

1. Make the first exact rational step `s1=-h g0`.
2. At the current rational `s`, compute a rational vector `v` satisfying
   `||v-grad q(s)||<=tau/4`, by the explicit arithmetic procedure below.
3. If `sum v_i^2 <=9 tau^2/16`, return `s`.
4. Otherwise put `s=s-hv` and repeat step 2.

No evaluation of the objective `f`, no global model minimum, no search through
rational vectors, and no undecidable real equality is used. All outer
iterates remain rational. The fixed-target oracle domain of Run 03 therefore
does not need to be enlarged to algebraic points.

## Complete inner proof

The radial regularizer is twice continuously differentiable for every integer
`p>=1`. Its Hessian norm at norm `t` is at most
`a p(p+1)t^(p-1)` (for `p=1` it is exactly `2a`). Symmetric tensor
contraction gives the displayed bounds `G` on the R-ball and `L` on the
2R-ball. Entry-sum norms dominate the multilinear operator norm because
every coordinate of a Euclidean unit vector has absolute value at most one.

For `t>=1`, `q(s)>=a t^(p+1)-H t^p`, so `q(s)<=0` implies
`t<=max(1,H/a)<R`. On this sublevel set, `q(s)>=-H R^p=-D`.
The first segment has length `h||g0||<=hG<=R/2`; the descent lemma on
the 2R-ball gives

```
q(s1) <= -h||g0||^2/2 <0.
```

Inductively assume `q(s)<0`, whence `||s||<R`. Because `tau<=G`,
`||v||<=G+tau/4<=5G/4`. Thus the next segment stays in the 2R-ball:
its length is at most `5R/8`. Put `g=grad q(s)` and `e=v-g`.
The local descent lemma and `hL<=1` imply

```
q(s-hv) <= q(s)-h<g,v>+(h/2)||v||^2
        = q(s)-(h/2)(||g||^2-||e||^2).
```

If the rational stopping test fails, `||v||>3tau/4`, hence
`||g||>tau/2` and `||e||<=tau/4<||g||/2`. Consequently

```
q(s-hv) < q(s)-3h tau^2/32.
```

The sublevel and strict-negativity invariants follow, closing the segment
argument without assuming global smoothness. Since `q>=-D`, there are fewer
than `32D/(3h tau^2)` failed tests. In particular at most `T_inner` tests,
at most `T_inner-1` subsequent updates, and one initial update suffice.

At termination `||g||<=||v||+tau/4<=tau<=b/2`. Gradient Lipschitzness on
the segment from zero to `s` implies

```
b <= ||g0|| <= ||g||+L||s|| <= b/2+L||s||,
||s|| >= ell,
||grad m(s)|| <= tau+(p+1)c1||s||^p
             <= (beta/2+(p+1)c1)||s||^p <c2||s||^p.
```

Also `q(s)<0` gives exactly
`m(s)-m(0)<-c1||s||^(p+1)`. These are both strict original Run 03
certificates, so all of its outer analysis applies unchanged. No assertion
of model optimality or convergence of the infinite GD sequence is needed.

## Rational gradient computation and operation model

Every polynomial contraction is rational. For odd `p`, the radial gradient
is rational too, so use `v=grad q(s)` exactly. For even `p>=2`, put
`z=sum s_i^2` and approximate `sqrt(z)` on `[0,R]` by rational bisection
to absolute error

```
nu=tau/[4n(p+1)aR^(p-1)],
J=max(0,ceil(log2(R/nu))).
```

Return the interval midpoint after `J` halvings and use it in
`(p+1)a z^((p-2)/2) sqrt(z) s`. The sum of coordinate errors is at most
`n(p+1)aR^(p-1)nu=tau/4`; Euclidean error is no larger. All bisection
decisions compare rational squares. `J` can itself be obtained by repeated
halving until the rational width is at most `nu`; no logarithm oracle is
needed. Use `J=0` when `p` is odd.

The cost convention is unit-cost rational `+,-,*,/,comparison`, with dense
tensor coefficients supplied. Bit lengths are explicitly excluded. Let
`Ncoef=sum_{r=1}^p n^r`. Direct contraction, using each ordered entry once,
and the bisection above give per test/update the conservative bound

```
A_eval=4 sum_{r=1}^p (r+1)n^r +20(n+p+1)+4J.
```

The four operations in a bisection are midpoint addition/division, square,
and comparison. Each tensor entry needs at most `r+1` operations in its
contraction, with factorial scaling and vector operations covered by the
remaining terms. Constants/factorials/powers, entry sums, and first update
take at most `A_setup=100(Ncoef+p^2+n+1)` rational operations using simple
repeated multiplication. If `J` is determined operationally rather than
regarded as supplied, add `2(J+1)` setup comparisons/halvings.
Thus a convenient explicit upper bound is

```
A_inner =100(Ncoef+p^2+n+1)+2(J+1)+T_inner A_eval.
```

No integer floor is computed by the algorithm; `T_inner` is an analysis
bound. Rational numerator/denominator growth prevents interpreting this as a
bit-complexity bound. Certified bit complexity remains `OPEN`.

## Total FRTM cost: conditional theorem and available constants

Retain every function, regularity, rational-data, and oracle assumption from
Run 03. Assume each certified request has a supplied uniform rational-operation
cost `C_r(delta_r;Z)` at rational points within distance `Z` of `x0`.
This is an additional cost assumption, not a consequence of smoothness.
For an a priori fully specified upper bound, supply a rational
`Delta_bar>=f(x0)-f_inf`. The algorithm itself needs no such bound.

At every center compute the above local constants from its returned tensors
and use the fixed rational `b=epsilon-delta_1`. Then the exact output-sensitive
bound is

```
Q <= floor(Delta_bar/(c1 rho^(p+1)))+1,
Work <= sum_{k=0}^{Q_actual-1} [sum_r C_r(delta_r;Z)+A_inner,k+A_outer],
```

where `A_outer` is the explicit rational/algebraic comparison cost for the
base-point and step-norm tests. In fact both tests reduce to rational
comparisons: the first is `||G1||^2 <=(epsilon-delta_1)^2`, since
`delta_1=kappa_1 epsilon/B` is rational; the second is
`(||s||^2)^p <=(epsilon/B)^2`. Thus one can take
`A_outer=10(n+p+1)` rational operations per bundle. If the oracle returns
the target tensors directly, no refinement rounds are hidden in this formula.

Uniform constants need no additional compact-sublevel hypothesis. All accepted
large steps obey `sum ||s_k||^(p+1)<=Delta_bar/c1` and `||s_k||>rho`.
Thus `sum ||s_k||<=Delta_bar/(c1 rho^p)` directly, term by term, and all
queried centers lie in the ball of rational radius
`Z=Delta_bar B/(c1 epsilon)` around `x0`.

From the first certified bundle choose rational upper bounds
`K_r>=||G_r(x0)||_entry+delta_r>=||D^r f(x0)||_op`.
Taylor's theorem for tensor-valued derivatives gives the computable bound

```
U_r=sum_{j=0}^{p-r} K_{r+j} Z^j/j!
    +Lp Z^(p-r+1)/(p-r+1)!.
Hbar_r >= n^r(U_r+delta_r),  rational upper rounding.
```

Each returned tensor's entry sum is bounded by `Hbar_r`: each coordinate
error is bounded by the certified operator error. Replacing `H_r` by these
upper bounds in every inner solve gives a single computable `A_inner_bar`.
Consequently

```
Work <= Q [sum_r C_r(delta_r;Z)+A_inner_bar+10(n+p+1)] + A_bound_setup.
```

`A_bound_setup` counts the explicitly chosen rational upper rounding and
evaluation of the preceding finite formulas once. It must not be silently
zeroed; it is at most a polynomial number of rational operations plus the
doubling/halving steps used to bound the algebraic targets. Equivalently one
may supply rational `Hbar_r` as cost-model input and omit this optional
preprocessing. The first bundle is reused, not requested twice.

This is a finite arithmetic-complexity theorem, not an optimal asymptotic
rate. If coefficient bounds and `h,G,L,D` are uniform as epsilon decreases,
`tau=Theta(epsilon^p)` for `0<epsilon<=1`, giving the coarse inner order
`O(epsilon^(-2p))`, and total inner arithmetic order
`O(epsilon^(-2p-(p+1)/p) log(1/epsilon))` for even p (the log can be omitted
for odd p). Such epsilon-independent bounds are an extra condition; the
reachable-ball construction above normally depends on epsilon and does not
justify that simplified exponent.

## A concrete deterministic certified oracle

Take a given rational polynomial
`f(x)=sum_{alpha in A} c_alpha x^alpha`, with `m=|A|`, degree
`d<=p+1`, and a supplied valid global lower bound. Its derivative tensors
are exactly rational at rational points. Its `D^p` Lipschitz constant is zero
if `d<=p`, and otherwise any rational entry-sum bound on the constant
`D^(p+1)f` suffices. This class is nonempty for every p (a rational quadratic
already suffices) and includes nonconvex quartics for `p>=3`, for example
`(x^2-1)^2`. The quartic has `L_3=24`, lower bound zero, and rational data.

Compute exact derivatives monomial by monomial. To make the oracle genuinely
inexact, choose `j_r` as the least nonnegative integer for which
`2^(-j_r)<=delta_r`, and return

```
G_r=D^r f(x)+2^(-j_r) e_1^tensor(r).
```

The operator error equals `2^(-j_r)>0` exactly. Its certificate is verified
by comparing rationals after taking pth powers:
`2^(-p j_r)<=kappa_r^p(epsilon/B)^(p-r+1)`.
No tensor spectral-norm computation is needed. A direct implementation has
the conservative arithmetic bound

```
C_r(delta_r) <= m n^r (2d+3r+2n+10)
              +(p+2)(j_r+1)+10(n^r+p+1).
```

The first term covers ordered-coordinate differentiation of every monomial
and exact powers; zero derivative terms are permitted. Precomputed derivative
polynomials improve this bound. This certifies a concrete `C_r` with
logarithmic tolerance dependence. It is not a universal oracle for arbitrary
smooth functions, and exact rational arithmetic is not ordinary floating point.

For a generic deterministic coordinate enclosure routine costing
`E_r(x,eta)` for all entries, requested half-width
`eta=delta_r/n^r` is sufficient because the entry-sum error bounds the
operator norm. Thus `C_r<=E_r(x,delta_r/n^r)+O(n^r)` conditionally.
Smoothness alone supplies neither an enclosure routine nor its cost.
Probabilistic sample concentration is a different oracle contract and cannot
replace a deterministic certificate silently.

## Established versus remaining scope

`PROVED_ON_PAPER`: the rational rounded-GD inner solver, explicit finite
test and arithmetic bounds, conditional total arithmetic cost, and the
polynomial certified oracle. Primary-source comparison identifies their
standard reductions; no scientific novelty claim is made.

`OPEN`: practical sharp total rates, bit complexity and rational growth,
general-purpose certified derivative costs, stochastic end-to-end probability
accounting, and full Lean analytic/algorithm formalization. Convexity, PL,
global model smoothness, objective optimality, and iterate convergence are not
assumed or claimed.

## Orchestrator synthesis after both independent phases

The independent Skeptic phase rejected coefficient-independent fixed-step GD
and correctly identified an even-`p` rationality obstruction for *exact* GD.
The Researcher construction survives these attacks because its step size uses
the returned coefficient bounds and its even-`p` radial gradient is rounded by
quantified rational bisection. The combined theorem is stated and proved in
`proof.md`. The Skeptic's coefficient-size warning is retained: uniform total
work uses the explicit reachable-center bound and tensor bounds (7.2)--(7.4),
while bit complexity remains `OPEN`.
