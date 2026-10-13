# Run 01 — Researcher report

## Scope and source normalization

The source is Project 6 on physical page 30 of `references/presentation.pdf`
(labelled 29/30).  Together with the model definition on slide 12/30, the
normalization is

\[
T_p(x;s)=f(x)+\sum_{r=1}^p \frac{D^r f(x)[s]^r}{r!},\qquad
\widetilde m_x(s)=\widetilde T_p(x;s)
  +\frac{M}{(p+1)!}\lVert s\rVert^{p+1}.
\]

For the local result below assume \(p\ge 1\), \(f:\mathbb R^n\to\mathbb R\)
is \(C^p\), and \(D^p f\) is Lipschitz with constant \(L_p\) on the segment
from \(x\) to \(x+s\), in the induced multilinear norm.  Approximate
derivative tensors are symmetric, their constant model term is exactly
\(f(x)\), and all displayed constants are finite and nonnegative.  Convexity
and a lower bound for \(f\) are not needed for the one-step statement.

## Small-step quantifiers

Let \(E_r\) be a fixed symmetric \(r\)-linear form, \(1\le r\le p\).  If

\[
  |E_r[s]^r|\le \eta_r\lVert s\rVert^{p+1}
\]

holds for every \(s\) in a neighbourhood of zero, then \(E_r=0\).  Indeed,
putting \(s=tu\) for fixed \(u\) and arbitrarily small \(t>0\) gives

\[
 |E_r[u]^r|\le \eta_r t^{p+1-r}\lVert u\rVert^{p+1}\longrightarrow 0.
\]

Thus the diagonal polynomial is zero, and real polarization gives \(E_r=0\).
Without symmetry this only identifies the symmetric part.  Merely imposing an
upper bound on ‖s‖ does not remove the degeneracy.

Consequently the slide's condition is nontrivial only under a different
quantifier structure, for example when checked only at the accepted step
\(s_k\), or under dynamic accuracy such as

\[
  \lVert E_{k,r}\rVert_{\rm op}
  \le \eta_r\lVert s_k\rVert^{p+1-r}.
\]

If the oracle depends on a trial step, its returned tensors must be frozen
before differentiating the model with respect to its argument.

## Proved one-step decrease lemma

Let \(h=\lVert s\rVert\) and

\[
  S=\sum_{r=1}^p\frac{\eta_r}{r!}.
\]

Assume, for the accepted step,

\[
 |(\widetilde D^r f(x)-D^r f(x))[s]^r|
 \le \eta_r h^{p+1}\quad(r=1,\dots,p)
\]

and

\[
 \widetilde m_x(s)\le \widetilde m_x(0)-c_1h^{p+1}.
\]

Then

\[
 f(x+s)\le f(x)-Ah^{p+1},\qquad
 A=c_1+\frac{M-L_p}{(p+1)!}-S. \tag{1}
\]

Proof.  The oracle contribution obeys

\[
 |\widetilde T_p(x;s)-T_p(x;s)|
 \le \sum_{r=1}^p\frac{|E_r[s]^r|}{r!}
 \le Sh^{p+1}.
\]

The Taylor remainder and this estimate imply

\[
 f(x+s)\le \widetilde T_p(x;s)
 +\left(S+\frac{L_p}{(p+1)!}\right)h^{p+1}.
\]

Substitute the definition of \(\widetilde m_x\) and its decrease certificate
to obtain (1).  Strict descent requires \(A>0\).  The convenient stronger
condition

\[
 M\ge L_p+(p+1)!S
\]

preserves at least the coefficient \(c_1\).  More precisely, replacing a base
parameter \(M_0\) by

\[
 M=M_0+(p+1)!\sum_{r=1}^p\frac{\eta_r}{r!}
\]

preserves \(c_1+(M_0-L_p)/(p+1)!\).  The coarser slide notation
\(M\mapsto M+C\sum_r\eta_r\) is valid with \(C=(p+1)!\).  This is the
smallest universal constant for that unweighted form (the \(r=1\) term forces
it), but it is coarser than the exact factorial-weighted shift above.
The step must be recomputed for the changed model; the old certificate is not
automatically preserved.  The gradient certificate is not used in this
value-decrease proof.

## Candidate strengthening for global stationarity

The scalar accepted-step bound is insufficient for global stationarity.  A
sufficient additional directional-vector bound is

\[
 \lVert E_{k,r}[s_k]^{r-1}\rVert_*
 \le \kappa_r\lVert s_k\rVert^p. \tag{2}
\]

Together with the model-gradient certificate and the gradient Taylor
remainder, it yields

\[
 \lVert\nabla f(x_{k+1})\rVert\le B\lVert s_k\rVert^p,
 \quad
 B=c_2+\frac{L_p+M}{p!}
   +\sum_{r=1}^p\frac{\kappa_r}{(r-1)!}.
\]

If \(A>0\), \(f\ge f_{\inf}\), and all constants are uniform, telescoping
formally gives

\[
 \min_{1\le j\le N}\lVert\nabla f(x_j)\rVert
 \le B\left(\frac{f(x_0)-f_{\inf}}{AN}\right)^{p/(p+1)}.
\]

This is recorded as a candidate for a later cycle, not as a Run 01 proved
global theorem: the full gradient Taylor argument and implementability of
(2) were not formalized or independently reviewed as a complete algorithm.

## Targeted literature comparison

1. Artem Agafonov, Dmitry Kamzolov, Pavel Dvurechensky, Alexander Gasnikov,
   and Martin Takáč, *Inexact Tensor Methods and Their Application to
   Stochastic Convex Optimization*, arXiv:2012.15636v4 (2022),
   https://arxiv.org/pdf/2012.15636v4.  Condition 1, equation (6), controls
   the norm of a partially contracted tensor.  Lemmas 1–2, equations
   (12)–(13), retain the natural lower powers of the step in value and
   gradient errors.  Theorem 2 uses convexity and a modified model with
   lower-order regularizers, so it cannot be transferred directly to the
   slide's model.
2. Stefania Bellavia, Gianmarco Gurioli, Benedetta Morini, and Philippe L.
   Toint, *Adaptive Regularization Algorithms with Inexact Evaluations for
   Nonconvex Optimization*, SIAM J. Optim. 29(4), 2881–2915 (2019),
   https://doi.org/10.1137/18M1226282.  Lemma 2.1 gives Taylor remainder
   bounds; equation (2.13) controls relative Taylor-decrement error; Theorems
   4.5–4.6 combine adaptive accuracy and acceptance tests to obtain descent
   and evaluation complexity.  These hypotheses are materially stronger
   than a scalar error bound only at the accepted step.

This was a targeted, not exhaustive, review.  No novelty claim is made.
