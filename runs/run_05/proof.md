# Run 05 — Certified bit complexity and rational growth

This file is being completed by the Researcher. Results below have paper
proofs; independent review and the precisely delimited Lean report determine
the final accepted status. Completed Runs 01–04 are used without modification.

## 1. Inherited mathematical setting

Use the full Run 03/04 Euclidean setting and rational public constants:
`n,p>=1`, `epsilon>0`, `f in C^p(R^n)`, globally `L_p`-Lipschitz `D^p f`,
`L_p>=0`, `f>=f_inf`, `c1>0`, `kappa_r>0`, and `c2>(p+1)c1`.
Returned rational symmetric tensors satisfy certified absolute operator
errors `||G_r-D^r f(x)||<=delta_r`. Retain exactly

\[
 M=L_p+(p+1)!\sum_{r=1}^p\kappa_r/r!,\quad
 B=c_2+(L_p+M)/p!+\sum_{r=1}^p\kappa_r/(r-1)!,
\]
\[
 \rho=(\varepsilon/B)^{1/p},\quad
 \delta_r=\kappa_r\rho^{p-r+1},\quad
 b=\varepsilon-\delta_1>0,\quad
 \beta=c_2-(p+1)c_1>0.
\]

The augmented model is
`q(s)=sum_r G_r[s]^r/r!+a||s||^(p+1)`,
`a=M/(p+1)!+c1>0`. Let `H_r` be *any* rational upper bounds on the
ordered-entry absolute sums of these tensors. Define `H,R,G,L,h,ell,tau,D`
by Run 04 proof (3.2), using these bounds. Its analytic facts still apply:
`q<=0` implies `||s||<R`, `q>=-D`; `||Dq||<=G` on the `R` ball; `Dq` is
`L`-Lipschitz on the `2R` ball; `hL<=1`, `hG<=R/2`, and
`tau<=min(G,b/2,beta ell^p/2)`, `ell=b/(2L)`.

## 2. State rounding preserves the original certificates

**Theorem 5.1 — PROVED_ON_PAPER.** Let `t>=0` be an integer satisfying

\[
 n2^{-t}\le h\tau/8.                                      \tag{5.1}
\]

Write `P_t` for coordinatewise floor to the lattice `2^(-t) Z^n`, so
`||P_t(y)-y||<=n2^(-t)`. If the base test fails, start with
`s_1=P_t(-hG_1)`. At each `s_j` compute rational `w_j` satisfying
`||w_j-Dq(s_j)||<=tau/8`. Stop when
`||w_j||^2<=9tau^2/16`; otherwise set
`s_(j+1)=P_t(s_j-hw_j)`.

This algorithm terminates in at most
`floor(32D/(3h tau^2))+1` tests. Every state is on the fixed lattice and
the output obeys both original strict FRTM certificates

\[
 m_x(s)<m_x(0)-c_1\|s\|^{p+1},\qquad
 \|Dm_x(s)\|<c_2\|s\|^p.                              \tag{5.2}
\]

**Proof.** Write the initial step as `s_1=-h(g_0+e_0)`.
The rounding bound gives `||e_0||<=tau/8<=b/16<||g_0||/16`.
Its segment has length at most `h(G+tau/8)<=9R/16<2R`.
The usual descent identity, using `hL<=1`, gives

\[
 q(s_1)\le-\frac h2(\|g_0\|^2-\|e_0\|^2)
 <-\frac{255}{512}hb^2<0.                            \tag{5.3}
\]

Suppose `q(s_j)<0`, so `||s_j||<R`. An update can be written
`s_(j+1)=s_j-h(g_j+e_j)` with
`e_j=(w_j-g_j)-(P_t(s_j-hw_j)-(s_j-hw_j))/h`.
Thus `||e_j||<=tau/4`. The update length is at most
`h(G+tau/4)<=5R/8`; the entire segment lies in the `2R` ball.
Failure of the test implies `||g_j||>3tau/4-tau/8=5tau/8`.
Consequently

\[
 q(s_{j+1})\le q(s_j)-\frac h2(\|g_j\|^2-\|e_j\|^2)
 <q(s_j)-\frac{21}{128}h\tau^2
 <q(s_j)-\frac3{32}h\tau^2.                          \tag{5.4}
\]

This preserves negativity and proves the stated count by `q>=-D`.
At termination `||Dq(s)||<=7tau/8<=tau<=b/2`.
The Run 04 separation argument gives `||s||>ell`; (5.3)–(5.4)
give `q(s)<0`; and
`||Dm_x(s)||<[(beta/2)+(p+1)c1]||s||^p<c2||s||^p`.
These are exactly (5.2). No exact evaluation of `q` is required. QED.

The explicit slack is useful: throughout the inner loop
`q(s)<-255 h b^2/512`, and the final relative-gradient slack is at least
`(beta/2)||s||^p>beta ell^p/2`. Arbitrary rounding without a budget does
not inherit these conclusions.

For odd `p`, take `w=Dq(s)` exactly. For even `p`, put
`z=sum_i s_i^2` and bisect `sqrt(z)` on `[0,R]` to width

\[
 \nu=\tau/[8n(p+1)aR^{p-1}].                         \tag{5.5}
\]

Substituting any point of the resulting interval into
`(p+1)a z^((p-2)/2) sqrt(z) s` gives error at most `tau/8` by the
same coordinate-sum estimate as Run 04. Every bisection decision is an
exact comparison of rational squares. This change only halves Run 04's
radial tolerance and adds state rounding; all outer FRTM rules are retained.

## 3. Exact rational updates can have exponential denominator growth

**Proposition 5.2 — PROVED_ON_PAPER.** The unmodified exact rational state
updates of Run 04 do not have a polynomial-in-inner-iteration bound on
denominator bit length, even for one fixed one-dimensional quartic objective.

Take `p=3`, `f(x)=x+x^4/4`, `x0=0`, `L3=6`, `c1=1/4`, `c2=2`, and
`(kappa1,kappa2,kappa3)=(1/6,1/3,1)`. This is lower bounded (`f>=-1`).
An exact derivative oracle is admissible under positive error tolerances.
The model at zero is `q(s)=s+s^4`: `S=1/2`, `M=18`, `a=1`.
Run 04's constants are `H=1`, `R=3`, `G=109`, `L=432`, `h=1/432`,
and `s1=-1/432`. Its permitted exact-gradient updates give

\[
 s_{j+1}=s_j-1/432-s_j^3/108.                         \tag{5.6}
\]

Let `v_2` be the exponent of 2 in a nonzero rational and `k_j=-v_2(s_j)`.
Initially `k1=4`. If `k_j>=4`, the summands in (5.6) have valuations
`-k_j`, `-4`, and `-3k_j-2`. The last is uniquely smallest; hence no
cancellation affects it. Consequently

\[
 k_{j+1}=3k_j+2,\qquad k_j=5\,3^{j-1}-1.             \tag{5.7}
\]

The reduced denominator has at least `k_j+1` binary digits. Every finite
prefix can occur before termination: its gradient residuals are nonzero
because `1+4s^3=0` has no rational root. Choose positive rational `epsilon`
small enough that the base test fails and `3tau/4` is below all finitely
many residuals in that prefix. This is a rational-growth obstruction, not
a lower bound against all algorithms or a claim that the outer FRTM needs
exponentially many iterations. Run 04's unit-rational theorem remains valid.

## 4. Representation and elementary height rules

For a reduced rational `u=A/B`, `B>0`, put
`lambda(u)=ceil(log2(max(1,|A|,B)+1))`. A signed numerator and positive
denominator occupy at most `2lambda(u)+1` bits. For nonzero divisors and
integer `k>=0`, writing the unreduced fraction proves

\[
 \lambda(u\pm v)\le\lambda(u)+\lambda(v)+1,\quad
 \lambda(uv),\lambda(u/v)\le\lambda(u)+\lambda(v),\quad
 \lambda(u^k)\le k\lambda(u)+1.                     \tag{5.8}
\]

Reduction only decreases magnitudes. A sum of `m` terms of height at most
`w`, including every partial sum, has height at most `m(w+1)`.

Use exact reduced rational pairs and binary schoolbook integer arithmetic.
With operands/results of height at most `W`, each rational operation,
comparison, or floor-to-dyadic operation costs at most
`C_bit(W+1)^3` bit operations for a fixed universal implementation constant
`C_bit`. This has no dependence on `epsilon,n,p` or the input. Arithmetic
and long division on `O(W)`-bit integers cost `O(W^2)`; Euclid takes
`O(W)` divisions since every two remainders halve. Comparisons use cross
products, and floor rounding uses a binary shift and integer division.
The loose cubic bound includes reduction. No unit-rational operation is
treated as unit bit cost.

## 5. Represented polynomial class and uniform constants

The input is `f=sum_(alpha in A)c_alpha x^alpha`, with `m>=1` rational
monomials and degree `d<=p+1`, exponent vectors, rational `x0`, the public
parameters in Section 1, and valid rational promises `f_inf` and
`Delta_bar>0`, `f(x0)-f_inf<=Delta_bar`. This algorithm does not decide
validity of the lower-bound promises. `L_p` is a supplied valid bound; it
can be computed as in Run 04 from the constant derivative of order `p+1`.
The class contains quadratics and, for `p>=3`, nonconvex lower-bounded
quartics. No universal smooth-function oracle is asserted.

Set `d_*=max(1,d)`, `u=epsilon/B`, and use rational quantities

\[
 Z=\overline\Delta B/(c_1\varepsilon),\quad
 X=1+\|x_0\|_1+Z,\quad C=\max(1,\sum_\alpha|c_\alpha|),
\]
\[
 \widehat\delta_r=\kappa_r\max(1,u),\qquad
 \overline H_r=n^r(Cd_*^rX^d+\widehat\delta_r).        \tag{5.9}
\]

Since `u^a<=max(1,u)` for `0<a<=1`, `delta_r<=widehat delta_r`.
Run 03's decrease bounds the path length of queried centers by `Z`.
Each coordinate there has absolute value at most `X`, and every ordered
derivative entry has absolute value at most `C d_*^r X^d`: its falling
factorial multiplier is at most `d_*^r`. Thus (5.9) bounds every returned
entry sum. These quantities are computed before the loop, without a
circular dependence on the unknown trajectory or chosen grid. Use the same
`H,R,G,L,h,ell,tau,D` computed from these upper bounds at every bundle.

Retain the concrete Run 04 oracle unchanged:

\[
 G_r(x)=D^rf(x)+2^{-j_r}e_1^{\otimes r},\qquad
 j_r=\min\{j\in\mathbb N:2^{-j}\le\delta_r\}.        \tag{5.10}
\]

Its operator error is exactly the positive number `2^(-j_r)`. Determine
the exponent by exact rational comparisons
`2^(-p j)<=kappa_r^p u^(p-r+1)`. No real-algebraic number is stored.

## 6. Explicit bit lengths, including setup and bisection

**Proposition 5.3 — PROVED_ON_PAPER.** The following finite formulas bound
all bit lengths for the fixed-grid polynomial implementation. Let
`sigma>=4` bound the height of every rational input and of the integers
`n,m,p+1,d_*`. Exponent entries are at most `p+1`. The following integer
bounds display dependence on input length without hidden conditioning data:

\[
\begin{array}{ll}
 F=(p+2)\sigma+2,& w_S=p(\sigma+F+2),\\
 w_M=\sigma+F+w_S+2,& w_B=2\sigma+w_M+F+w_S+4,\\
 w_a=w_M+F+\sigma+2,& w_u=\sigma+w_B+1,\\
 w_b=2\sigma+w_u+2,& w_\beta=3\sigma+3,\\
 w_Z=w_B+3\sigma+2,& w_X=n(\sigma+1)+w_Z+3,\\
 w_C=m(\sigma+1)+2,&
 w_{H_r}=w_C+2p\sigma+(p+1)w_X+\sigma+w_u+6,\\
 w_H=p(w_{H_r}+F+2),& w_R=\sigma+w_H+w_a+4,\\
 w_G=p(w_{H_r}+pw_R+F+3)+\sigma+w_a+pw_R+4,\\
 w_L=p(w_{H_r}+p(\sigma+w_R+1)+F+3)
       +2\sigma+w_a+p(\sigma+w_R+1)+5,\\
 w_h=\max(w_L,w_R+\sigma+w_G+2)+1,&
 w_\ell=w_b+\sigma+w_L+2,\\
 w_\tau=\max(w_G,w_b+\sigma+1,w_\beta+pw_\ell+\sigma+2)+1,\\
 w_D=w_H+pw_R+2,& w_\nu=w_\tau+3\sigma+w_a+pw_R+4.
\end{array}                                                     \tag{5.11}
\]

Let `W0` be their maximum together with `sigma`. Every setup rational
has height at most `W0`: apply (5.8) successively to the defining formulas.
Factorials have height at most `F`; tensor sums contain at most `p` terms;
powers have degree at most `p+1`; and minima/maxima select operands.
The slack covers `1,2,8`, zero powers, and every partial sum/product in
this direct evaluation order.

Choose `t` least nonnegative satisfying (5.1). For even `p`, choose `J`
least nonnegative with `R 2^(-J)<=nu`; set `J=0` for odd `p`. Then

\[
 t\le4+\sigma+w_h+w_\tau,\quad
 J\le4+2\sigma+w_a+pw_R+w_\tau,\quad
 j_r\le j_*:=\sigma+w_u+2.                           \tag{5.12}
\]

Indeed `2^(-lambda(v))<|v|<2^(lambda(v))` for nonzero rational `v`,
and `delta_r>=kappa_r min(1,u)`. The searches use rational comparisons
of height at most `p(j_*+sigma+w_u+3)+3W0+2t+2J+10`.

Every inner state has coordinates `k/2^t` of magnitude less than `R`, so
its coordinate height is at most

\[
 w_s=t+w_R+3.                                         \tag{5.13}
\]

Every queried outer center is `x0+z/2^t`, `z in Z^n`, because all accepted
steps use the same grid. Its denominator divides `den(x0_i)2^t`, independent
of the number of outer steps. Thus its coordinate height is at most

\[
 w_x=\sigma+t+w_X+3.                                 \tag{5.14}
\]

The returned point, including a terminal short step, has height at most
`w_x+w_R+3`, allowing magnitude `X+R`. These bounds apply to reduced
rationals or fixed-denominator storage, not unreduced repeated additions.

Each derivative entry is a sum of at most `m` monomials with at most `d`
coordinate factors and an integer multiplier at most `d_*^r`. Hence every
oracle coefficient and its production intermediates have height at most

\[
 w_T=m(\sigma+p\sigma+d w_x+3)+j_*+3.                \tag{5.15}
\]

This bounds the unchanged oracle (5.10). Further rounding its tensors
would require an additional operator-error budget and is not included.

In bisection store endpoints as `R k/2^i` at depth `i`; do not retain
unreduced midpoint denominators. Each endpoint/result has height at most
`w_R+J+3`. With `w_z=n(2w_s+2)`, `z=sum s_i^2` has height at most `w_z`;
comparing an endpoint square with `z` uses height at most
`2(w_R+J+3)+w_z+2`.

Define the dense representation size and expression bounds

\[
 N_c=\sum_{r=1}^p n^r,\quad w_P=N_c(w_T+pw_s+F+3),
\]
\[
 w_{\rm rad}=\sigma+w_a+pw_z+w_s+w_R+J+6,
 \qquad w_w=w_P+w_{\rm rad}+2.                        \tag{5.16}
\]

Each polynomial-gradient term uses one tensor entry, at most `p-1` state
factors, and a reciprocal factorial; all partial sums are bounded by `w_P`.
The radial formula uses a power of `z` of degree at most `p`, the square-root
approximation when needed, `a`, `p+1`, and a coordinate; this gives `w_rad`.
Finally set

\[
 W=10\left[n(2w_w+2)+p w_z+3W_0+2t+2J+w_x+w_R+w_T
          +p(j_*+\sigma+w_u+3)+20\right].            \tag{5.17}
\]

This bounds all rational operands/results, integer cross products, and
shifted numerators needed in setup, oracle evaluation, inner tests, rounded
updates, outer addition, and the exact outer comparisons
`sum G1_i^2<=b^2` and `(sum s_i^2)^p<=u^2`. Equalities are decidable
without interval refinement. Counters up to Section 7's bounds also fit
within `W` bits by their displayed formulas and (5.8). In particular
(5.13)–(5.14) do not grow with either iteration count. QED.

## 7. Total certified bit-complexity theorem

**Theorem 5.4 — PROVED_ON_PAPER.** For the polynomial input contract in
Section 5, use oracle (5.10), uniform bounds (5.9), and Theorem 5.1's inner
solver. FRTM returns a rational point `z` with `||Df(z)||<=epsilon`, using
at most

\[
 Q=\left\lfloor\frac{\overline\Delta}{c_1}
       (B/\varepsilon)^{(p+1)/p}\right\rfloor+1
 \quad\text{bundles},\qquad
 N=\left\lfloor\frac{32D}{3h\tau^2}\right\rfloor+1
 \quad\text{inner tests per bundle}.                 \tag{5.18}
\]

There are at most `pQ` derivative-tensor requests, no objective-value
requests during FRTM, and no stochastic samples. These are not bit counts.
With `W` from (5.17), a conservative total bit bound is

\[
 \boxed{\operatorname{BitWork}\le
 C_{\rm bit}[A_0+Q(C_{\rm poly}+N A_I+A_O)](W+1)^3.}  \tag{5.19}
\]

The explicit operation bounds are

\[
\begin{split}
 A_0&=100\left[(m+n+p+1)^3+(p+2)\sum_{r=1}^p(j_r+1)
                         +t+J+1\right],\\
 C_{\rm poly}&=\sum_{r=1}^p\left[
 mn^r(2d+3r+2n+10)+(p+2)(j_r+1)+10(n^r+p+1)\right],\\
 A_I&=20\sum_{r=1}^p(r+1)n^r+100(n+p+1)+10J,\\
 A_O&=30(n+p+1).
\end{split}                                                     \tag{5.20}
\]

`A0` covers rational setup, factorials, powers, and dyadic searches.
`Cpoly` is Run 04 (8.2) summed over derivative orders, using exact symbolic
monomial evaluation. Precomputing the exponents `j_r` reduces the work.
`AI` exceeds the Run 04 direct dense evaluation hand-count and includes
indexed-endpoint bisection, the squared-norm test, update, and `n` exact
integer floors after dyadic scaling. `AO` covers base/split tests and outer
addition. Reading sparse coefficients and exponent vectors is covered by
`A0(W+1)^3`. `Delta_bar` is supplied, so no function-value call is hidden.

**Proof.** Theorem 5.1 supplies exactly the strict certificates required by
Run 03; hence its outer decrease, short-step stationarity certificate,
path-length bound, and bundle count apply with unchanged constants.
Section 5 gives uniform tensor bounds and an actual certified oracle.
Proposition 5.3 bounds each operand and intermediate; direct contraction,
symbolic differentiation, bisection, and floor rounding give (5.20).
Multiplication by Section 4's elementary bit cost proves (5.19). The
algorithm does not need `Q` or `N` computed at runtime. QED.

For one inner solve supplied with coefficient height bound `w_T` and
constants, the same proof gives the conditional inner bit bound
`C_bit[A_inner_setup+N A_I](W+1)^3`, where
`A_inner_setup=100(N_c+p^2+n+t+J+1)`. It excludes the separate oracle cost.

### Meaning of the bound

No polynomial-time claim in binary input length is made. The dense size
`N_c` may be exponential in `p log n`; `Q,N` can be large for small target
or small certificate margins. The explicit `b,beta,h,tau`, including their
epsilon dependence, remain in (5.18)–(5.20). In particular `Z,X` grow as
`epsilon^(-1)`, and `overline H_r` may grow as `epsilon^(-d)` even when
the polynomial coefficients are fixed.

For fixed `n,p,m` and fixed non-epsilon rational data, with `d>=1` and
`0<epsilon<=1`, (5.11)–(5.17) are polynomial in the binary encoding length
of epsilon. One coarse consequence is
`N=O(epsilon^(-2 d p^2-2p))`, and hence

\[
 \operatorname{BitWork}=
 O\left(\varepsilon^{-[2dp^2+2p+(p+1)/p]}
       (1+\operatorname{bits}(\varepsilon))^4\right).             \tag{5.21}
\]

To verify this exponent, (5.9) gives `R=O(epsilon^(-d))`, `R>=1` and
`H<=aR/2`. The definitions yield `h>=c R^(-(p-1))`, `b=c'epsilon`,
`tau>=c'' epsilon^p R^(-p(p-1))`, and `D<=aR^(p+1)/2`, where the
positive constants depend only on the fixed data. Substitution gives
`N=O(R^(2p^2) epsilon^(-2p))`. The height formulas and `j_r,t,J` are
linear in `bits(epsilon)` for fixed data; (5.19) then has the fourth power
displayed. The explicit main bound, not this shorthand, specifies all
constants. For dyadic `epsilon=2^(-E)` the bit factor is `(1+E)^4`, but
the iteration factor is exponential in `E`. No optimal bit bound is proved.

## 8. Status boundary

- The state-rounding theorem, denominator-growth example, explicit height
  bounds, and represented-polynomial total bit theorem are
  `PROVED_ON_PAPER`, subject to independent review.
- The full algorithmic theorem is not claimed `LEAN_VERIFIED`; the exact
  checked kernels and unformalized boundary belong to `lean_report.md`.
- `OPEN`: sharper bit rates; broader certified function representations;
  hardware floating-point and interval implementation; stochastic sample
  complexity; full analytic/bit-machine Lean verification; objective
  optimality and convergence of iterates.
- This is a project-specific constructive upper bound. Scientific novelty
  and optimality are not claimed.
