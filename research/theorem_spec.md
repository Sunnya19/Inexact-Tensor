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
- **Future global theorem - CONJECTURE/OPEN:** finite-dimensional real normed or
  Hilbert space, symmetric Fréchet derivatives through order `p`, uniform
  `L_p`-Lipschitz regularity on every accepted segment, and
  `f_inf > -infinity`. The exact geometry and norm compatibility require review.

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

## Approximate subproblem solution

- **Source candidate:** the two certificates with constants `c_1,c_2` displayed
  above.
- **Run 01 use - PROVED_ON_PAPER:** only the value-decrease certificate is needed
  for the accepted-step inequality.
- **OPEN:** well-posedness of the regularized model, existence of a nonzero step
  satisfying both certificates, a computable inner solver, uniformity of
  `c_1,c_2,M`, acceptance logic, and a sound zero-step termination test.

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
- **Implementable output rule - OPEN:** a specified algorithm must compute or
  otherwise certify the returned index without inaccessible exact gradients.
- Objective optimality would require convexity or another global structure;
  convergence of iterates would require additional assumptions. Neither is part
  of the current proved result.

## Conditional global guarantee and complexity

**PROVED_ON_PAPER as an implication for a pre-certified sequence; implementable
algorithm and oracle complexity OPEN.** If all accepted steps satisfy the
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
`epsilon`, conditional on the certified sequence. It does not count oracle,
refinement, rejected-step, or inner-solver work and has not been shown to follow
from an implementable algorithm.

## Necessary but unproved prerequisites

- A nonempty, nontrivial oracle class satisfying the strengthened accuracy model.
- An algorithm that requests only available information and enforces the model.
- Existence and computability of certified approximate subproblem steps.
- A correct zero-step termination rule.
- Uniform regularity and descent constants, plus a lower objective bound.
- Lean formalization of the gradient Taylor estimate and telescoping theorem.
- Oracle-complexity accounting, not only accepted-iteration complexity.
- Comparison with exact theorem statements in the closest literature and a
  standard-reduction check.

## Source versus proposed strengthening

The source uses only scalar diagonal errors and asserts preservation of one-step
decrease after an unspecified unweighted shift. Run 01 proves the precise weighted
shift for an accepted step and shows why the literal uniform reading and the
stationarity inference fail. The partial-contraction oracle model, lower bound,
termination rule, output definition, and complexity statement are proposed
strengthenings. They must be presented as additional assumptions and open proof
obligations, not as consequences already contained in the slides.
