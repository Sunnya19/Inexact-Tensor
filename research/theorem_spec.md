# Inexact Tensor Theorem Specification

This document separates the source proposal from proved Run 01 facts and from
candidate assumptions for a future global theorem. It is not a theorem claim.

## Status vocabulary

`CONJECTURE`, `PROVED_ON_PAPER`, `LEAN_PARTIAL`, `LEAN_VERIFIED`, `REJECTED`,
and `OPEN` have the meanings fixed in `AGENTS.md`. Lean status does not establish
novelty, algorithmic realizability, or equivalence to the presentation.

## Source formulation

The source is `references/presentation.pdf`, slides 12/30 and 29/30.

For `p >= 1`, slide 12 defines

\[
T_p(x+s;x)=f(x)+\sum_{r=1}^p\frac{1}{r!}D^r f(x)[s]^r
\]

and states the Taylor bound

\[
|f(x+s)-T_p(x+s;x)|\le
\frac{L_p}{(p+1)!}\lVert s\rVert^{p+1}
\]

when `D^p f` is `L_p`-Lipschitz. Its exact tensor step minimizes

\[
T_p(x_k+s;x_k)+\frac{M}{(p+1)!}\lVert s\rVert^{p+1}.
\]

Slide 29 replaces exact minimization by a step `s_k` satisfying

\[
m_k(s_k)\le m_k(0)-c_1\lVert s_k\rVert^{p+1},\qquad
\lVert\nabla m_k(s_k)\rVert\le c_2\lVert s_k\rVert^p,
\]

and proposes the directional oracle condition

\[
| (\widetilde D^r f(x)-D^r f(x))[s]^r |
\le\eta_r\lVert s\rVert^{p+1},\qquad r=1,\ldots,p.
\]

It suggests preserving the order of one-step decrease after
`M -> M + C sum_r eta_r`. The slide does not fix all quantifiers, the algorithm,
a stopping rule, a stationarity criterion, or a global complexity theorem.

## Target function class and ambient space

- **Source:** `p >= 1`; the displayed Taylor estimate assumes an `L_p`-Lipschitz
  `p`th derivative. The slide does not explicitly fix the ambient space,
  convexity, a lower bound, or whether Lipschitz regularity is global.
- **Run 01 local theorem - PROVED_ON_PAPER:** `f : R^n -> R` is `C^p`, and
  `D^p f` is `L_p`-Lipschitz on the segment `[x,x+s]` in the induced
  multilinear norm. Convexity and lower boundedness are unnecessary for that
  single-step value inequality.
- **Run 03 global stationarity class - PROVED_ON_PAPER, LEAN_PARTIAL:**
  Euclidean `R^n`, `f in C^p`, globally `L_p`-Lipschitz `D^p f` with
  `L_p>=0`, `f>=f_inf`, and the certified computability assumptions in
  `runs/run_03/proof.md`. Objective optimality and iterate convergence remain
  `OPEN`.

## Inexact derivative oracle

- **Literal neighbourhood-uniform interpretation - REJECTED:** for a fixed
  symmetric error tensor, the source bound for every sufficiently small `s`
  forces exactness. See `runs/run_01/proof.md`, Theorem 1.
- **Accepted-step scalar interpretation - PROVED_ON_PAPER for value decrease:**
  the source bound is imposed only on the accepted step. This controls model
  values but is insufficient for stationarity.
- **Run 02 local stationarity model - PROVED_ON_PAPER; realizability OPEN:**
  freeze each approximate tensor while differentiating the model and require
  \[
  \lVert E_{k,r}[s_k]^{r-1}\rVert_*
  \le\kappa_r\lVert s_k\rVert^p,
  \quad E_{k,r}=\widetilde D^r f(x_k)-D^r f(x_k).
  \]
  With accepted-step quantifiers this yields the local gradient-transfer lemma
  in `runs/run_02/proof.md`. An implementable accuracy mechanism and accessible
  certificates are not yet established.
- **Run 03 certified absolute oracle - PROVED_ON_PAPER for the stated oracle
  class:** request `delta_r=kappa_r rho^(p-r+1)` before solving the model and
  receive a rational symmetric tensor with an externally valid operator-error
  certificate. This realizes the Run 02 accepted-step condition on large steps
  and gives a direct stationarity certificate on small steps. Primitive
  certificate-production cost remains `OPEN`.

## Approximate subproblem solution

- **Source candidate:** the two certificates with constants `c_1,c_2` displayed
  above.
- **Run 01 use - PROVED_ON_PAPER:** only the value-decrease certificate is needed
  for the accepted-step inequality.
- **Run 03 - PROVED_ON_PAPER:** the augmented model
  `q=m+c_1||s||^(p+1)` proves existence of a strict nonzero witness for both
  original-model certificates when `c_2>(p+1)c_1`; rational density plus
  decidable algebraic comparisons gives finite discovery. This was the Run 03
  boundary.
- **Run 04 - PROVED_ON_PAPER, LEAN_PARTIAL:** coefficient-aware rounded rational
  GD replaces density search, terminates within
  `floor(32D/(3h tau^2))+1` tests, and returns both strict certificates. Its
  unit-rational work is explicit; bit complexity remains `OPEN`.

## Run 02 established local result

**PROVED_ON_PAPER; LEAN_PARTIAL.** In Euclidean geometry, with `M>=0`, frozen
symmetric tensors, and the exact hypotheses in `runs/run_02/proof.md`,
`||grad f(x+s)||_* <= B||s||^p`, where
`B=c_2+(L_p+M)/p!+sum_r kappa_r/(r-1)!`. Lean verifies the finite decomposition
core and listed specializations, not Taylor calculus or oracle realization.

Partial contraction also implies the Run 01 scalar condition, yielding
`A=c_1+(M-L_p)/(p+1)!-sum_r kappa_r/r!`; conditional accepted-step rate is
`PROVED_ON_PAPER` only for an already certified sequence.

## Established local result (Run 01)

**PROVED_ON_PAPER; LEAN_PARTIAL.** With the exact assumptions of
`runs/run_01/proof.md`, Theorem 2,

\[
f(x+s)\le f(x)-A\lVert s\rVert^{p+1},\qquad
A=c_1+\frac{M-L_p}{(p+1)!}-\sum_{r=1}^p\frac{\eta_r}{r!}.
\]

Strict decrease requires `A > 0`. The exact coefficient-preserving shift is

\[
\Delta M=(p+1)!\sum_{r=1}^p\frac{\eta_r}{r!}.
\]

Lean checks only the abstract scalar algebra and a scalar small-step obstruction.

## Stationarity criterion

- **Source:** not specified precisely.
- **Conditional accepted-sequence criterion - PROVED_ON_PAPER:** first-order
  stationarity is measured by `||grad f(x)||_* <= epsilon`, and Theorem 3 of
  `runs/run_02/proof.md` bounds the minimum gradient norm among `x_1,...,x_N`
  for a sequence already satisfying all uniform certificates.
- **Run 03 implementable output rule - PROVED_ON_PAPER:** base stopping uses
  `||G_1||+delta_1<=epsilon`; a step of length at most `rho` terminates via the
  absolute-error gradient-transfer certificate. No inaccessible exact gradient
  is queried.
- Objective optimality would require convexity or another global structure;
  convergence of iterates would require additional assumptions. Neither is part
  of the current proved result.

## Run 02 conditional global guarantee and complexity

**PROVED_ON_PAPER as an implication for a pre-certified sequence; at the Run 02
boundary the implementable algorithm was OPEN.** If all accepted steps satisfy the
partial-contraction and model certificates with uniform constants, `A > 0`,
and `f >= f_inf`, Theorem 3 of `runs/run_02/proof.md` gives

\[
\min_{1\le j\le N}\lVert\nabla f(x_j)\rVert_*
\le B\left(\frac{f(x_0)-f_{\inf}}{AN}\right)^{p/(p+1)},
\]

where

\[
B=c_2+\frac{L_p+M}{p!}
+\sum_{r=1}^p\frac{\kappa_r}{(r-1)!}.
\]

This gives `O(epsilon^(-(p+1)/p))` accepted steps for gradient-norm accuracy
`epsilon`, conditional on the certified sequence. Run 03 subsequently derives
the same-order certified-bundle bound for FRTM; neither result supplies bit,
sample, tensor-arithmetic, or practical inner-solver complexity.

## Remaining unproved prerequisites beyond Run 04

- Bit-cost/rational-growth analysis and certified finite-precision arithmetic.
- A broad explicit derivative representation with primitive certified costs;
  Run 04 supplies only a conditional `C_r` theorem and a narrow polynomial
  implementation.
- Lean formalization of the analytic bounds, rational bisection, complete
  inner/outer loops, oracle implementation, and total-work theorem.
- Additional structure for objective optimality or iterate convergence.

## Source versus proposed strengthening

The source uses only scalar diagonal errors and asserts preservation of one-step
decrease after an unspecified unweighted shift. Run 01 proves the precise weighted
shift for an accepted step and shows why the literal uniform reading and the
stationarity inference fail. Run 03 proves a theorem only after adding a
certified absolute oracle, lower bound, augmented inner search, termination rule,
and output definition. These are additional assumptions, not consequences of
the slides. Run 04 subsequently supplies conditional unit-rational costs, but
not general bit/sample complexity.

## Run 03 fixed-threshold specification

Run 03 adds a paper-proved (`PROVED_ON_PAPER`) FRTM theorem under explicit
computability assumptions: rational iterates and symmetric rational tensor
returns, externally certified absolute operator errors, positive algebraic
targets, and decidable strict real-algebraic comparisons. With `Lp>=0`,
`c1>0`, `kappa_r>0`, `c2>(p+1)c1`, set
`M=Lp+(p+1)! sum kappa_r/r!`,
`B=c2+(Lp+M)/p!+sum kappa_r/(r-1)!`,
`rho=(epsilon/B)^(1/p)`, and `delta_r=kappa_r rho^(p-r+1)`. Base stopping,
strict model tests, and the `<=rho`/`>rho` split yield epsilon-stationarity and
the bundle bound in `runs/run_03/proof.md`. The bundle count is not total
computational complexity. Full theorem status is `LEAN_PARTIAL`; the seven
auxiliary declarations in `runs/run_03/lean_report.md` are `LEAN_VERIFIED` only
for exact algebraic/norm statements. Primitive oracle cost, inner enumeration
cost, objective optimality, and iterate convergence remain `OPEN`.

## Run 04 effective-cost extension

Run 04 proves on paper, under the same assumptions plus explicit dense rational
entry bounds, a rounded-GD inner solver with constants `R,G,L,h,b,ell,tau,D`
and test bound `floor(32D/(3h tau^2))+1`. Under supplied `Delta_bar` and
certified oracle costs `C_r(delta_r;Z)`, formula (7.5) is a conditional total
unit-rational complexity theorem; the hand-count is not a bit/sample bound.
The rational polynomial oracle (8.2) is a concrete narrow implementation.
The six Lean kernels are `LEAN_VERIFIED`, but the complete theorem is
`LEAN_PARTIAL`. Bit/sample/universal-oracle complexity remains `OPEN`.

## Run 05 extension

The certified bit-complexity theorem is restricted to sparse rational
polynomials of degree `d<=p+1`, dense ordered derivative tensors, exact
rational-pair arithmetic, and oracle (5.10), with valid lower-bound and
smoothness constants supplied as promises. The fixed-grid condition is
`n2^(-t)<=h tau/8`; the exact statement and explicit epsilon-dependent
constants are in `runs/run_05/proof.md`, Theorems 5.1 and 5.4. Status:
`PROVED_ON_PAPER; LEAN_PARTIAL`. It must not be generalized to generic smooth,
compressed, floating-point, or stochastic models.
