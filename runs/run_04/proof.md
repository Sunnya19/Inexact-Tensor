# Run 04 — Mathematical proofs

## 1. Scope and inherited assumptions

Retain the complete Run 03 setting: (V=\mathbb R^n), (p,n\ge1),
(\varepsilon>0), (f\in C^p(V)), globally (L_p)-Lipschitz (D^pf),
(L_p\ge0), and (f\ge f_{\inf}>-\infty). The certified oracle, rational
data, symmetric frozen returned tensors, constants (c_1>0),
(\kappa_r>0), (c_2>(p+1)c_1), and the fixed Run 03 quantities

\[
 S=\sum_{r=1}^p\frac{\kappa_r}{r!},\quad
 T=\sum_{r=1}^p\frac{\kappa_r}{(r-1)!},\quad
 M=L_p+(p+1)!S,
\]

\[
 B=c_2+\frac{L_p+M}{p!}+T,\qquad
 \rho=(\varepsilon/B)^{1/p},\qquad
 \delta_r=\kappa_r\rho^{p-r+1}
\]

are unchanged. At a rational center (x), write

\[
 m_x(s)-m_x(0)=\sum_{r=1}^p\frac{G_r[s]^r}{r!}
     +\frac{M}{(p+1)!}\|s\|^{p+1}
\]

and define the augmented model

\[
 q(s)=m_x(s)-m_x(0)+c_1\|s\|^{p+1}
     =\sum_{r=1}^p\frac{G_r[s]^r}{r!}+a\|s\|^{p+1},
 \qquad a=\frac{M}{(p+1)!}+c_1>0.
\]

All operation bounds below count unit-cost rational additions,
subtractions, multiplications, divisions, and comparisons. Numerator and
denominator bit growth is not hidden in that convention: bit complexity is
explicitly `OPEN`.

## 2. Why naive gradient descent is insufficient — `REJECTED`

For (p\ge2), (Dq) is not globally Lipschitz. More strongly, for any
coefficient-independent fixed step (\alpha>0), the one-dimensional
(p=2) model

\[
 q(t)=|t|^3-\frac{2}{\alpha^2}t
\]

has exact-gradient recurrence, after scaling (y_k=\alpha t_k),

\[
 y_{k+1}=y_k-3y_k|y_k|+2,\qquad 0,2,-8,186,\ldots,
\]

whose magnitudes diverge. Thus an explicit solver must use coefficient-aware
local bounds or certified backtracking. The full proof and a separate
nonglobal-local-minimum example are in `counterexamples.md`.

## 3. Computable local constants

Suppose the Run 03 base test fails. Put (g_0=G_1). Since

\[
 \delta_1=(\kappa_1/B)\varepsilon<\varepsilon,
\]

failure of (\|G_1\|+\delta_1\le\varepsilon) gives

\[
 \|g_0\|>b:=\varepsilon-\delta_1>0.                 \tag{3.1}
\]

For each dense rational tensor let (H_r) be the sum of the absolute values
of its ordered coefficients. This rational quantity bounds its multilinear
operator norm. Define

\[
 H=\sum_{r=1}^p\frac{H_r}{r!},\qquad
 R=1+\frac{2H}{a},
\]

\[
 G=\sum_{r=1}^p\frac{H_rR^{r-1}}{(r-1)!}
       +(p+1)aR^p,
\]

\[
 L=\sum_{r=2}^p\frac{H_r(2R)^{r-2}}{(r-2)!}
       +p(p+1)a(2R)^{p-1},
\]

\[
 h=\min\{1/L,R/(2G)\},\quad
 \beta=c_2-(p+1)c_1>0,
\]

\[
 \ell=\frac{b}{2L},\qquad
 \tau=\min\{G,b/2,\beta\ell^p/2\}>0,qquad
 D=HR^p.                                             \tag{3.2}
\]

They are positive rational constants computable from the returned bundle and
the public Run 03 data. The radial Hessian satisfies

\[
 \|D^2(a\|s\|^{p+1})\|_{\rm op}
 \le ap(p+1)\|s\|^{p-1};
\]

hence (G) bounds (\|Dq\|) on the (R)-ball and (L) is a Lipschitz
constant for (Dq) on the (2R)-ball.

If (q(s)\le0) and (t=\|s\|\ge1), then

\[
 0\ge q(s)\ge at^{p+1}-Ht^p,
\]

so (t\le H/a<R). On the same zero sublevel (q(s)\ge-D).

## 4. Rounded rational gradient descent

Start with the exact rational update

\[
 s_1=-hg_0.                                           \tag{4.1}
\]

At a rational (s_j), compute a rational vector (v_j) with

\[
 \|v_j-Dq(s_j)\|\le\tau/4.                            \tag{4.2}
\]

If

\[
 \|v_j\|^2\le9\tau^2/16,                             \tag{4.3}
\]

return (s_j); otherwise set

\[
 s_{j+1}=s_j-hv_j.                                    \tag{4.4}
\]

For odd (p), (Dq(s_j)) is rational and may be used exactly. For even
(p\ge2), only the radial factor (\sqrt{z}), (z=\sum_i s_{j,i}^2), is
irrational. Rational bisection on ([0,R]) to absolute error

\[
 \nu=\frac{\tau}{4n(p+1)aR^{p-1}}                    \tag{4.5}
\]

and substitution in
((p+1)az^{(p-2)/2}\sqrt z\,s_j) gives (4.2). Every bisection decision
compares rational squares. Thus every (s_j), including the returned step
and the next outer iterate, is rational; the Run 03 oracle domain is
preserved. This quantitatively resolves the even-(p) concern identified in
the independent Skeptic phase.

## 5. Inner termination and certificate theorem — `PROVED_ON_PAPER`

**Theorem 1.** Under Sections 1–4, rounded rational gradient descent returns
after at most

\[
 N_{\rm in}=\left\lfloor\frac{32D}{3h\tau^2}\right\rfloor+1             \tag{5.1}
\]

tests. Its output (s\ne0) satisfies the two strict FRTM certificates

\[
 m_x(s)<m_x(0)-c_1\|s\|^{p+1},\qquad
 \|Dm_x(s)\|<c_2\|s\|^p.                              \tag{5.2}
\]

**Proof.** The first segment has length at most (R/2). The descent lemma
on the (2R)-ball and (hL\le1) give

\[
 q(s_1)\le-h\|g_0\|^2/2<0.                            \tag{5.3}
\]

Inductively assume (q(s_j)<0), whence (\|s_j\|<R). From
(\tau\le G) and (4.2), (\|v_j\|\le5G/4); the next segment has length
at most (5R/8) and remains in the (2R)-ball. With
(g=Dq(s_j)), (e=v_j-g), the descent lemma gives

\[
 q(s_j-hv_j)
 \le q(s_j)-\frac h2(\|g\|^2-\|e\|^2).               \tag{5.4}
\]

If (4.3) fails, (\|g\|>\tau/2) and (\|e\|\le\tau/4<\|g\|/2), so

\[
 q(s_{j+1})<q(s_j)-3h\tau^2/32.                       \tag{5.5}
\]

Strict negativity and the radius bound are therefore invariant. Since
(q\ge-D) on this sublevel, (5.5) can fail the stopping test fewer than
(32D/(3h\tau^2)) times, proving (5.1).

At termination,

\[
 \|Dq(s)\|\le\|v\|+\tau/4\le\tau\le b/2.             \tag{5.6}
\]

Lipschitz continuity on the segment from zero to (s), together with
(3.1), yields

\[
 b<\|g_0\|\le\|Dq(s)\|+L\|s\|
 \le b/2+L\|s\|,
\]

and hence (\|s\|>\ell>0). Since (q(s)<0), the first certificate in
(5.2) holds. Finally,

\[
 \begin{aligned}
 \|Dm_x(s)\|
 &\le\|Dq(s)\|+(p+1)c_1\|s\|^p\\
 &\le\tau+(p+1)c_1\|s\|^p\\
 &\le(\beta/2+(p+1)c_1)\|s\|^p
 <c_2\|s\|^p,
 \end{aligned}
\]

which proves the second strict certificate. No convexity, PL inequality,
global gradient Lipschitz constant, global minimizer, or convergence of an
infinite GD sequence was used. □

## 6. Explicit unit-rational arithmetic cost — `PROVED_ON_PAPER`

Let (N_{\rm coef}=\sum_{r=1}^pn^r). For even (p), let (J) be the
number of rational halvings required to reduce the square-root interval from
width (R) to at most (\nu); put (J=0) for odd (p). Direct dense
contraction and the bisection implementation admit the conservative bounds

\[
 A_{\rm eval}=4\sum_{r=1}^p(r+1)n^r+20(n+p+1)+4J,
\]

\[
 A_{\rm setup}=100(N_{\rm coef}+p^2+n+1)+2(J+1),
\]

\[
 A_{\rm inner}=A_{\rm setup}+N_{\rm in}A_{\rm eval}. \tag{6.1}
\]

These are deliberately loose operation counts. They count the actual dense
representation and the even-(p) rationalization, but are not bit-complexity
bounds.

## 7. Total fixed-threshold arithmetic complexity — `PROVED_ON_PAPER`

Assume in addition a supplied rational

\[
 \overline\Delta\ge f(x_0)-f_{\inf}                   \tag{7.1}
\]

and a certified rational-operation cost
(C_r(\delta_r;Z)) for producing the (r)-th tensor at any rational query
point within distance (Z) of (x_0). These are cost-model inputs, not
consequences of smoothness. Put

\[
 Q=\left\lfloor\frac{\overline\Delta}
 {c_1\rho^{p+1}}\right\rfloor+1,
 \qquad
 Z=\frac{\overline\Delta}{c_1\rho^p}
   =\frac{\overline\Delta B}{c_1\varepsilon}.         \tag{7.2}
\]

Indeed, Run 03 gives

\[
 \sum_k\|s_k\|^{p+1}\le\overline\Delta/c_1,
 \qquad \|s_k\|>\rho,
\]

and therefore
(\sum_k\|s_k\|\le\overline\Delta/(c_1\rho^p)=Z).
All queried centers lie in that ball.

Use the first certified bundle to choose rational

\[
 K_r\ge\|G_r(x_0)\|_{\rm entry}+\delta_r
       \ge\|D^rf(x_0)\|_{\rm op}.
\]

Taylor's theorem for tensor-valued derivatives gives, on the (Z)-ball,

\[
 U_r=\sum_{j=0}^{p-r}\frac{K_{r+j}Z^j}{j!}
       +\frac{L_pZ^{p-r+1}}{(p-r+1)!}.                 \tag{7.3}
\]

Choose a rational upper rounding

\[
 \overline H_r\ge n^r(U_r+\delta_r).                  \tag{7.4}
\]

It uniformly bounds every returned entry-sum (H_r). Substitution of
(\overline H_r) into Sections 3–6 gives one computable
(\overline A_{\rm inner}). The base test and the (\rho)-split use at
most

\[
 A_{\rm outer}=10(n+p+1)
\]

rational operations per bundle: after taking powers, both are rational
comparisons. Thus the entire Run 03 method with the new inner solver obeys

\[
 \boxed{\quad
 \operatorname{Work}\le
 Q\left[\sum_{r=1}^p C_r(\delta_r;Z)
       +\overline A_{\rm inner}+10(n+p+1)\right]
       +A_{\rm bound\ setup}.\quad}                   \tag{7.5}
\]

Here (A_{\rm bound\ setup}) is the finite rational work for (7.2)–(7.4),
or is omitted only if the rational bounds are explicitly supplied as input.
The first bundle is reused. Formula (7.5) is a total unit-rational
arithmetic theorem, not a bit, sample, or practical floating-point theorem.

Without the uniformization (7.3)–(7.4), the exact output-sensitive form is

\[
 \sum_{k=0}^{Q_{\rm actual}-1}
 \left[\sum_r C_{k,r}(\delta_r)+A_{{\rm inner},k}
       +A_{{\rm outer},k}\right].                     \tag{7.6}
\]

The coefficient dependence is essential: the family
(f_K(t)=Kt^2/2) has (L_2=0) but arbitrarily large (D^2f_K=K).

## 8. Concrete certified derivative oracle — `PROVED_ON_PAPER`

Let the represented objective be a rational polynomial

\[
 f(x)=\sum_{\alpha\in\mathcal A}c_\alpha x^\alpha,
 \qquad |\mathcal A|=m,\qquad \deg f=d\le p+1,
\]

with a supplied valid global lower bound. At rational points its derivative
tensors are exactly rational. If (d\le p), take (L_p=0); if (d=p+1),
any rational entry-sum bound on the constant (D^{p+1}f) is a valid (L_p).
This class is nonempty for every (p); for (p\ge3) it includes the
nonconvex lower-bounded quartic ((x^2-1)^2).

Let (j_r) be the least nonnegative integer with
(2^{-j_r}\le\delta_r), determined by rational power comparisons, and
return

\[
 G_r(x)=D^rf(x)+2^{-j_r}e_1^{\otimes r}.               \tag{8.1}
\]

The operator error is exactly the positive number (2^{-j_r}\le\delta_r),
so this is a genuinely inexact deterministic certificate. Direct symbolic
evaluation admits, conservatively,

\[
 C_r(\delta_r)\le
 mn^r(2d+3r+2n+10)+(p+2)(j_r+1)+10(n^r+p+1).          \tag{8.2}
\]

This is a concrete realization of (7.5), not a universal oracle for arbitrary
smooth functions. Generic smoothness alone supplies neither a representation
of (f), a certificate-producing algorithm, nor its cost. Stochastic sample
bounds require a different probabilistic contract and simultaneous failure
accounting.

## 9. Status boundary

- The rounded-GD termination theorem, both strict certificates, the explicit
  unit-rational inner bound, the conditional composition (7.5), and the
  polynomial oracle are `PROVED_ON_PAPER` pending independent review.
- The full result is `LEAN_PARTIAL`; only declarations explicitly listed in
  `lean_report.md` may be called `LEAN_VERIFIED`.
- Sharp practical complexity, bit complexity and coefficient growth,
  floating-point certification, a universal certified oracle, stochastic
  sample complexity, objective optimality, and iterate convergence are `OPEN`.
