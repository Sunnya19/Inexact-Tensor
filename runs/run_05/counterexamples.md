# Run 05 — Independent Skeptic analysis

## 0. Scope, independence, and verdict map

This phase was performed independently from the Run 05 Researcher. I read the
completed Run 01--04 record, with particular attention to the exact Run 04
algorithm, proof, review, and cost boundary, but did not inspect any Run 05
Researcher, proof, or literature artifact.

The main conclusions are deliberately split by status.

1. **REJECTED:** the exact-rational rounded-GD implementation from Run 04 does
   not, as stated, have a polynomial bound in the binary input and target
   precision. Even in one dimension with `p=3`, reduced denominator bit length
   grows as `Theta(3^j)` after `j` inner updates.
2. **REJECTED:** rounding only the returned inner step cannot repair the bit
   cost, because the huge intermediate fractions have already been formed.
3. **REJECTED:** arbitrary fixed-precision post-rounding preserves strict model
   and relative-gradient certificates. A quantitative slack-dependent mesh is
   necessary.
4. **PROVED_ON_PAPER:** Run 04 has enough explicit slack to support a minimal
   modification: round **every** inner update to a fixed dyadic grid whose mesh
   is chosen from `h,tau,R` and a gradient bound on the `2R` ball. This retains
   strict descent and both final certificates, with at most a factor-two loss
   in the inner test bound.
5. **PROVED_ON_PAPER:** one rational square-root bisection has bit length linear
   in its number of halvings. The dangerous growth is the composition with
   unrounded nonlinear updates, not bisection in isolation.
6. **OPEN:** a complete bit theorem for all Run 03 smooth functions. Smoothness
   alone still provides no finite input language or certificate-producing
   oracle.
7. **OPEN:** a full bit bound for the restricted promise class of rational
   polynomials of degree at most `p+1`. The analysis below shows that it is
   plausible only after adding per-update dyadic rounding, coefficient rounding
   with an allocated operator-error budget, and an explicitly encoded valid
   lower-bound promise or a verifiable lower-bound certificate.

All statements below distinguish unit-rational operation counts, binary bit
operations, derivative-oracle calls, and samples.

## 1. A rigorous denominator explosion inside the Run 04 inner family

### 1.1 Compatible one-dimensional augmented model

Take `n=1`, `p=3`, and

\[
 q(t)=-t+\frac14t^4.
\]

This has the Run 04 augmented-model form with `G_1=-1`, all other lower-order
tensors zero, and `a=1/4`. For example, `c_1=1/100` and `M=144/25` give
`M/4!+c_1=1/4`. This bundle can occur at `x=0` for the lower-bounded rational
polynomial

\[
 f(x)=-x+\frac1{10}x^4,
\]

whose third derivative is globally `L_3=12/5`-Lipschitz. Here
`S=(M-L_3)/4!=7/50`; for instance positive
`kappa_1=kappa_2=1/100`, `kappa_3=3/4` have
`sum kappa_r/r!=7/50`. The oracle may return the exact derivatives at zero,
so `G_1=-1,G_2=G_3=0` satisfy every positive requested tolerance. Choose
`c_2=4c_1+beta` for any rational `beta>0` and a sufficiently small positive
`epsilon` so that the base test fails. Thus making the strict relative-
residual margin small does not alter the model coefficients below.

The exact Run 04 setup gives

\[
 H=1,\qquad R=1+\frac{2H}{a}=9,
\]

\[
 G=1+4aR^3=730,\qquad
 L=12a(2R)^2=972,
\]

and therefore

\[
 h=\min\{1/L,R/(2G)\}=\frac1{972}.
\]

Because `p` is odd, Run 04 uses the exact rational gradient. Starting with
`t_1=-hG_1=1/972`, its update is

\[
 t_{j+1}=t_j+h-ht_j^3.                                      \tag{1.1}
\]

### 1.2 Exact reduced denominators

Put `C=972`. Write `t_j=A_j/B_j` in lowest terms. Then

\[
 t_{j+1}
 =\frac{A_jCB_j^2+B_j^3-A_j^3}{CB_j^3}.                    \tag{1.2}
\]

Initially `B_1=C`. If every prime divisor of `C` divides `B_j`, then for any
prime `ell | B_j` the numerator in (1.2) is congruent to `-A_j^3` modulo
`ell`, hence is nonzero modulo `ell` because `gcd(A_j,B_j)=1`. Every prime
of `C` is already a prime of `B_j`, so no cancellation with `CB_j^3` is
possible. Induction yields

\[
 B_{j+1}=CB_j^3,
 \qquad
 B_j=C^{(3^j-1)/2}.                                      \tag{1.3}
\]

Consequently

\[
 \operatorname{bitlen}(B_j)
 =\Theta(3^j\log C).                                      \tag{1.4}
\]

The iterates remain in `(0,1)`: from (1.1),

\[
 1-t_{j+1}=(1-t_j)\bigl[1-h(1+t_j+t_j^2)\bigr]>0,
\]

and they increase. Hence after the first few steps the numerator has bit
length comparable to the denominator as well. This is not merely a loose
common-denominator upper bound; (1.3) is the reduced denominator exactly.

### 1.3 Precision dependence

Let `e_j=1-t_j`. Since `0<t_j<1`,

\[
 e_{j+1}\ge(1-3h)e_j,
 \qquad |Dq(t_j)|=1-t_j^3\ge e_j.                         \tag{1.5}
\]

The exact-gradient version of the Run 04 stopping test can fire only when
`|Dq(t_j)|<=3 tau/4`. Thus the number of performed updates is at least

\[
 j-1\ge
 \frac{\log(4e_1/(3\tau))}{-\log(1-3h)}.                  \tag{1.6}
\]

The public margin `beta=c_2-4c_1` can make `tau` arbitrarily small while the
recurrence and `h` stay fixed. Combining (1.4)--(1.6), exact denominator size
is at least a positive power of `1/tau`; it is exponential in
`log(1/tau)`. Therefore the Run 04 exact-rational implementation is not
polynomial in binary target precision. Its finite unit-rational count remains
correct, but a unit division on the later fractions is not a unit bit-cost
operation.

More explicitly, keep a fixed sufficiently small rational `epsilon` and set
`beta=2^{-m}`. Then `b,ell` stay bounded above and below by positive constants
as `m` grows, while for all sufficiently large `m` the active branch is
`tau=beta ell^3/2=Theta(2^{-m})`. The input length of `beta` is `Theta(m)`,
but (1.4)--(1.6) force denominator bit length `3^{Omega(m)}`.

This example also shows why reducing fractions at every step does not cure the
problem: the displayed denominators are already reduced.

## 2. General rational-growth recurrence

For odd `p`, exact model-gradient evaluation is polynomial of degree `p` in
the current rational step. If `W_j` is a bound on numerator/denominator bit
length and coefficient/setup data have bit length `W_data`, direct evaluation
and exact update give the safe recurrence

\[
 W_{j+1}\le pW_j+O(W_{\rm data}+\log N_{\rm coef}),        \tag{2.1}
\]

where `N_coef=sum_{r=1}^p n^r` for the Run 04 dense ordered representation.
Thus `W_j=O(p^j(W_1+W_data))`; Section 1 proves that exponential-in-`j`
growth can actually occur.

For even `p>=2`, let `lambda_j` be the rational bisection approximation to
`sqrt(sum_i s_{j,i}^2)`. The radial term is a rational polynomial in
`s_j`, `sum_i s_{j,i}^2`, and `lambda_j`. Without state rounding the same
kind of recurrence holds, with an additional additive bisection precision.
In dimension one the square root is `|s|` and no irrationality is present,
but nonlinear denominator growth still can be. In dimension at least two the
bisection is additionally needed.

For `p=1`, the update is affine, so the degree-multiplication mechanism is
absent and exact denominator bit length grows at most linearly with the number
of updates. This special case does not validate the all-`p` claim.

## 3. Rational square-root bisection: benign alone, not free

Run 04 requires

\[
 \nu=\frac{\tau}{4n(p+1)aR^{p-1}}
\]

and bisects `[0,R]`. The number of halvings is exactly bounded by

\[
 J=\left\lceil
 \log_2\frac R\nu
 \right\rceil
 =\left\lceil
 \log_2\frac{4n(p+1)aR^p}{\tau}
 \right\rceil.                                           \tag{3.1}
\]

If `R` has bit length `W_R`, every endpoint produced by this dyadic bisection
has bit length `O(W_R+J)`. Rational square comparisons have intermediate bit
length `O(W_z+W_R+J)`, where `z=sum_i s_i^2`. Hence a single bisection has a
standard polynomial bit implementation, for example
`O(J M(W_z+W_R+J))` bit operations up to logarithmic factors when `M(W)` is
the integer multiplication cost.

There is also an unavoidable precision cost: this particular dyadic procedure
writes `Theta(J)` fractional bits. For generic irrational square roots, any
certified interval of width `nu` needs growing output information as
`nu -> 0`. Therefore `J` must appear in a bit theorem, even though it is not
the source of the exponential recurrence in Section 1.

## 4. Why arbitrary post-rounding is false

### 4.1 The strict value certificate has no representation-independent margin

For `p=1`, consider

\[
 q(t)=-\gamma t+at^2,\qquad a,\gamma>0.
\]

Points immediately to the left of the nonzero root `gamma/a` satisfy `q(t)<0`
with arbitrarily small slack. Rounding such a point upward on any fixed grid
can cross the root and make `q>=0`. Analogously, the gap

\[
 c_2\|s\|^p-\|Dm(s)\|
\]

can be positive but arbitrarily close to zero. Strictness by itself supplies
no uniform rounding precision.

Thus the claim “round a certified rational point to `F` bits and retain both
strict certificates” is **REJECTED** unless `F` is derived from explicit
value and residual margins.

### 4.2 Rounding only the final point is too late for bit complexity

Even if a final perturbation is small enough to preserve both certificates,
the exact fractions in Section 1 have already been generated and processed.
Final-only rounding can bound output size, but not running bit complexity.

### 4.3 Rounding an outer terminal point needs extra slack

If one first proves `||Df(z)||<=epsilon` and then independently rounds `z`,
the same `epsilon` guarantee need not survive when the inequality is tight.
For `p>1`, a bound for the change of `Df` also depends on the reachable-region
lower-derivative bounds, not only on `L_p`. A safe implementation should make
the rounded point part of the certified inner/outer algorithm, or target a
strictly smaller stationarity tolerance and budget the perturbation. Merely
rounding the reported answer is not justified by Run 03.

## 5. Minimal valid repair: dyadic rounding after every update

Run 04 actually provides enough quantitative slack for a small, mathematically
controlled modification. This section proves the key invariant; a complete
bit-cost composition still requires the representation assumptions in later
sections.

Define the accessible gradient bound on the `2R` ball

\[
 G_2=\sum_{r=1}^p\frac{H_r(2R)^{r-1}}{(r-1)!}
       +(p+1)a(2R)^p.                                    \tag{5.1}
\]

At a rounded dyadic state `s_j`, compute `v_j` exactly as in Run 04, so
`||v_j-Dq(s_j)||<=tau/4`. If the squared-norm stopping test fails, form the
exact temporary point `y_j=s_j-hv_j`, then round its coordinates to a common
dyadic grid, obtaining `s_{j+1}` with

\[
 \|s_{j+1}-y_j\|\le\theta,
 \qquad
 \theta\le
 \min\left\{\frac R8,\frac{3h\tau^2}{64G_2}\right\}.     \tag{5.2}
\]

Powers of two can be selected by rational comparisons; using the `l_1` bound,
it suffices that each coordinate rounding error be at most `theta/n`. Hence
one may take

\[
 F=\left\lceil\log_2\frac n\theta\right\rceil+1          \tag{5.3}
\]

fractional bits. No square root is needed to certify the rounding error.

Run 04 already proves for the unrounded temporary point

\[
 q(y_j)\le q(s_j)-\frac{3h\tau^2}{32}.                   \tag{5.4}
\]

The segment from `y_j` to `s_{j+1}` stays in the `2R` ball: from a zero-
sublevel state, the exact update moves by at most `5R/8`, and (5.2) adds at
most `R/8`. Therefore (5.1)--(5.2) give

\[
 q(s_{j+1})
 \le q(y_j)+G_2\theta
 \le q(s_j)-\frac{3h\tau^2}{64}.                         \tag{5.5}
\]

Strict negativity and the radius-`R` zero-sublevel invariant are restored at
the rounded point. The same choice also preserves strict negativity of the
rounded first step, because `tau<=b/2` and the unrounded first-step margin is
strictly larger than `hb^2/2`.

At a stopping state there is no further rounding. It is already dyadic, and
the original proof gives

\[
 \|Dq(s)\|\le\tau,\qquad \|s\|>\ell,
\]

so both strict Run 04 certificates remain unchanged. Telescoping (5.5) gives
the modified test bound

\[
 N_{\rm in}^{\rm dyad}
 \le\left\lfloor\frac{64D}{3h\tau^2}\right\rfloor+1.     \tag{5.6}
\]

This proves that finite-precision state control is possible; it does not prove
that the resulting overall estimate is numerically attractive.

If different bundles choose different `F_k`, sums of outer iterates remain
dyadic with denominator exponent `max_{i<=k} F_i`, not the sum of exponents.
Together with `||x_k-x_0||<=Z`, center numerator/denominator bit length is

\[
 O\left(W_{x_0}+\log(1+Z)+\max_{i<k}F_i\right).          \tag{5.7}
\]

This is the essential mechanism missing from exact Run 04 arithmetic.

## 6. Intermediate bit lengths after the repair

Let `W_coef` be the total bit length of the current returned dense tensor
bundle and the rational setup constants. At a dyadic state with `F`
fractional bits and magnitude at most `R`, a degree-`p` dense contraction can
be evaluated with intermediate rational bit length bounded, conservatively,
by

\[
 W_{\rm tmp}=O\bigl(W_{\rm coef}+p(F+\log(1+R))
                    +J+\log N_{\rm coef}\bigr).          \tag{6.1}
\]

If coefficient denominators differ, their product can occur as a common
denominator, but its bit length is at most the **sum** already counted in
`W_coef`; it is not an unrecorded unit cost. Arithmetic operations on these
values cost `M(W_tmp)` for multiplication, quasi-linear variants for division,
and `O(W_tmp)` for comparisons, rather than one unit each. Dyadic rounding of
the temporary update resets persistent state size to (5.3).

A defensible inner bit bound therefore has the form

\[
 \widetilde O\left(
 N_{\rm in}^{\rm dyad}
 [N_{\rm coef}M(W_{\rm tmp})+J M(W_{\rm tmp})]
 \right),                                               \tag{6.2}

plus setup costs. The precise polynomial depends on the chosen integer/rational
algorithms. Formula (6.2) is bit complexity; Run 04 formula (6.1) is only a
count of rational operations. Neither is a derivative-oracle or sample count.

## 7. Hidden dependence on `epsilon` and conditioning constants

No inner constant in Run 04 is automatically independent of `epsilon`.

First,

\[
 \rho=(\varepsilon/B)^{1/p},\qquad
 \delta_r=\kappa_r(\varepsilon/B)^{(p-r+1)/p},
\]

and

\[
 Z=\frac{\overline\Delta B}{c_1\varepsilon}.             \tag{7.1}
\]

The uniform derivative construction (7.3)--(7.4) of Run 04 contains powers
`Z^{p-r+1}`. With fixed nonzero input constants and no stronger reachable-
set information, its conservative scaling can be

\[
 \overline H_r=O(n^r\varepsilon^{-(p-r+1)}),\qquad
 H=O(n\varepsilon^{-p}).                                \tag{7.2}
\]

In a regime where those worst-case bounds are attained, direct substitution
in the Run 04 definitions gives

\[
 R=\Theta(\varepsilon^{-p}),\quad
 G=\Theta(\varepsilon^{-p^2}),\quad
 L=\Theta(\varepsilon^{-p(p-1)}),                        \tag{7.3}
\]

\[
 h=\Theta(\varepsilon^{p(p-1)}),\quad
 \ell=\Theta(\varepsilon^{p(p-1)+1}),                    \tag{7.4}
\]

and, when the `beta ell^p/2` branch is active,

\[
 \tau=\Theta(\varepsilon^{p^3-p^2+p}),\qquad
 D=\Theta(\varepsilon^{-(p^2+p)}).                       \tag{7.5}
\]

The displayed Run 04 inner bound can then scale as

\[
 N_{\rm in}=O(\varepsilon^{-(2p^3+2p)}).                 \tag{7.6}
\]

This is a property of the conservative bound, not a lower bound on every
instance. It is enough to refute any simplification that hides `R,G,L,h,ell,
tau,D` in an `epsilon`-independent constant. The outer bound contributes an
additional

\[
 Q=O(\varepsilon^{-(p+1)/p}).                            \tag{7.7}
\]

Even after dyadic rounding makes per-operation bit length polynomial in
`log(1/epsilon)`, the number of operations is polynomial in `1/epsilon`, hence
exponential in the binary length of `epsilon`. One may state an explicit
accuracy-dependent bit-operation bound, but not a polynomial-time theorem in
the ordinary total binary input length.

Other indispensable conditioning quantities are

\[
 \beta=c_2-(p+1)c_1>0,
 \qquad b=\varepsilon-\delta_1
 =\varepsilon(1-\kappa_1/B)>0.                           \tag{7.8}
\]

Their separation bit lengths must be included. Taking `beta=0`, `b=0`, or
`epsilon=0` destroys the positive mesh and termination margins.

A useful improvement would require, as an explicit promise, an
`epsilon`-independent rational enclosure of the reached sublevel set and
uniform represented derivative/coefficient bounds there. It does not follow
from global Lipschitzness of `D^p f` and an objective gap alone.

## 8. Dimension, order, and representation lower bounds

Run 04 uses dense ordered tensors, so merely writing the order-`r` output
takes

\[
 \Omega(n^r)
\]

rational words and at least that number times the coefficient bit length in
bits. A compressed symmetric representation still has

\[
 \binom{n+r-1}{r}
\]

independent entries in general. Therefore no bound polynomial simultaneously
in numeric `n` and `p` is possible for arbitrary dense tensors when `p` is
part of the input in binary. The theorem must be polynomial in the actual
dense/compressed input-output size, or explicitly regard `p` as fixed.

The factorials in `M` and `B` contribute `Theta(p log p)` bits. Powers such as
`R^p` contribute `p bitlen(R)` bits before cancellation. These are ordinary
bit costs and must not be hidden in a unit-rational operation.

## 9. The concrete rational-polynomial oracle

Let

\[
 f(x)=\sum_{\alpha\in\mathcal A}c_\alpha x^\alpha,
 \qquad |\mathcal A|=m,\qquad d\le p+1,
\]

with binary coefficient/exponent encoding length `W_f`. At a dyadic point
whose coordinates have magnitude bits `W_x` and `F` fractional bits, an exact
order-`r` derivative entry has conservative bit length

\[
 W_{D,r}=O(W_f+d(F+W_x)+r\log(d+1)+\log m).              \tag{9.1}
\]

Summing distinct rational coefficient denominators can make their product the
common denominator, but the resulting bit length is bounded by the total
coefficient encoding already included in `W_f`. Dense output additionally
costs `Omega(n^r W_{D,r})` bits.

For the Run 04 perturbation, when `delta_r<1`,

\[
 j_r\le 1+\log_2(1/\delta_r)
 =O\left(1+\log(1/\kappa_r)
   +\frac{p-r+1}{p}\log(B/\varepsilon)\right).            \tag{9.2}
\]

Thus, **if centers are kept dyadic**, exact evaluation followed by the
rank-one perturbation has a finite bit bound obtained from (9.1)--(9.2) and
the dense output size. Without the state rounding of Section 5, `F` must be
replaced by the exploding exact denominator length from Section 1.

### 9.1 Coefficient rounding with a valid operator certificate

It is unnecessary to output the exact, potentially long derivative entries.
Let `N_r` be the number of represented ordered entries. Compute each exact
polynomial derivative entry, then round it to a dyadic number with coordinate
error at most

\[
 \frac{\delta_r}{2\sqrt{N_r}}
\]

(or use the entirely rational, more conservative budget
`delta_r/(2N_r)`). The Frobenius or entry-sum bound makes the resulting tensor
operator error at most `delta_r/2`. Allocate the remaining `delta_r/2` to an
optional nonzero rank-one perturbation. The final returned tensor then has
operator error at most `delta_r`, and every coefficient has precision

\[
 O(\log N_r+\log(1/\delta_r))                            \tag{9.3}
\]

beyond its magnitude bits. This is a minimal modification of oracle (8.1),
not a consequence of ordinary floating-point evaluation: exact evaluation or
certified intervals are needed to direct the rounding.

### 9.2 Lower-bound promise is not a free certificate

Run 04 explicitly assumes a supplied valid global lower bound. For a general
multivariate rational polynomial, checking such a promise can itself be hard;
the derivative oracle does not certify it. A bit theorem must either be stated
as a promise problem, include a separately verifiable certificate (for
example an appropriate SOS certificate in a restricted class), or count the
verification cost. The algorithm does not use `f_inf` at runtime, but the
outer iteration theorem uses its validity.

These observations support a restricted polynomial bit theorem after the
rounding repair. They do not support a universal smooth-function oracle or a
sample-complexity statement.

## 10. Accessibility of comparisons and certificates

The following comparisons remain accessible with rational/dyadic state:

- the base norm test is reduced to a rational squared-norm comparison after
  checking the nonnegative rational right-hand side;
- `||s||<=rho` is decided by comparing
  `(sum_i s_i^2)^p` with `(epsilon/B)^2`;
- the inner stopping test is the rational comparison
  `||v||^2<=9 tau^2/16`;
- square-root bisection compares rational squares;
- dyadic rounding error is certified using the rational `l_1` bound.

The true derivative, true operator error, and true `f_inf` remain inaccessible
unless supplied through the certified oracle/input contract. The strict model
and relative-gradient certificates need not be numerically re-tested when the
rounded-loop proof of Section 5 is used; they follow from accessible tests and
the declared oracle certificate. Ordinary approximate tensors without a
verifiable operator-error certificate are insufficient.

## 11. Degenerate cases and zero oracle error

### `p=1`

The augmented model is a strongly convex rational quadratic and the update is
affine. The Run 04 formulas remain meaningful (`L=2a>0`). Exact denominator
growth is only linear in the iteration count, although a complete bit theorem
must still count coefficient size, comparisons, and accuracy dependence.

### `p=2`

The radial gradient contains a square root in dimensions at least two, so
bisection precision (3.1) is necessary. A coefficient-independent step is
already rejected by Run 04. Dyadic per-update rounding controls persistent
denominators; final-only rounding does not.

### Zero actual oracle error

An oracle may return exact tensors under positive requested tolerances, so zero
actual error does not invalidate Run 03/04. It also does not imply zero
production cost. If one sets every `kappa_r=0` in the theorem parameters, then
`delta_r=0` and the generic oracle must be exact; oracle (8.1) must be replaced
by exact polynomial derivatives because no positive `2^{-j}` is at most zero.
The polynomial promise class can do this at rational points, but the general
smooth class cannot.

### `epsilon=0`

Finite exact stationarity is not covered. For example, a rational `p=2` model
`q(t)=-t+|t|^3` has nonzero stationary point `1/sqrt(3)`, which is not rational.
No finite rational-precision theorem can promise that exact output. The strict
positive target `epsilon>0` is essential.

### Vanishing margins

If `c_2=(p+1)c_1`, then `beta=0`; if the base-test separation gives `b=0`,
then `ell=0`; in either case `tau` and the safe dyadic mesh collapse. These
are not removable technicalities.

## 12. Exact obligations for a defensible total bit theorem

The following are blocking unless explicitly assumed or proved.

1. State the binary input language: dense versus symmetric/compressed tensors,
   polynomial monomial encoding, coefficient and exponent lengths, encoding of
   `p`, and every rational public constant.
2. Replace exact persistent rational GD states by the per-update dyadic scheme
   of Section 5 (or another scheme with equally explicit error accumulation).
3. Bound all setup-number bit lengths, including `Hbar_r,R,G,L,h,ell,tau,D`,
   and retain their `epsilon,beta,b` dependence.
4. Count bit costs of contractions, comparisons, divisions, square-root
   bisection, and rounding using a stated integer-arithmetic cost `M(W)`.
5. Give a primitive certified-oracle bit cost. For polynomials, combine exact
   dyadic evaluation with the allocated coefficient-rounding budget in
   Section 9. For arbitrary smooth functions this remains `OPEN`.
6. Count dense tensor output size; do not report the unit-rational oracle count
   (8.2) as bit complexity.
7. Preserve a valid global lower-bound promise or count a certificate check.
8. Compose with `Q` only after a uniform bound on the reached region and bundle
   bit sizes is established; otherwise use the output-sensitive sum over
   actual bundles.
9. State separately: derivative-bundle calls (`<=pQ`), unit-rational
   operations, binary bit operations, and stochastic samples (none are present
   in the deterministic polynomial oracle).
10. Keep the final claim to first-order `epsilon`-stationarity. None of this
    gives objective optimality or convergence of iterates.

Under these additions, a conservative represented-polynomial bit-operation
bound is plausible and the Run 03 stationarity proof survives. Without them,
promotion of Run 04 formula (7.5) to total bit complexity is **REJECTED**.

## 13. Status summary for orchestration

- **Blocking:** exact rational numerator/denominator growth can be exponential
  in the number of nonlinear inner steps; Section 1 is an explicit compatible
  counterexample.
- **Blocking:** no fixed arbitrary rounding precision preserves strict
  certificates; precision must be tied to the explicit margins.
- **Nonblocking after a mathematical change:** round every inner update to the
  mesh (5.2)--(5.3). The modified loop retains strict certificates and has the
  bound (5.6).
- **Blocking for a universal theorem:** smoothness gives no representation or
  certified derivative-production bit cost.
- **Nonblocking for the narrow polynomial promise class:** dyadic centers,
  exact/certified polynomial evaluation, allocated tensor coefficient rounding,
  and dense output accounting yield bounded coefficient and intermediate bit
  lengths.
- **OPEN:** a fully composed, reviewed, and Lean-formalized bit theorem with all
  constants. The present analysis supplies the necessary counterexample and
  the key finite-precision repair, not that final theorem.
