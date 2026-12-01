# Run 02 — Research synthesis

## Goal and independent phases

Run 02 tested the exact gradient-transfer obligation in
`research/CHECKPOINT.md` and the realizability of its partial-contraction
oracle.  Researcher and Skeptic started independently and in parallel; neither
received the other's provisional conclusions.  Both derived the same
factorials in the lemma and independently identified the refinement/stopping
obstruction.

The source model and certificates were checked against slides 12/30 and 29/30
of `references/presentation.pdf`.  Run 01 was treated as immutable.

## Main classifications

1. **Gradient-transfer lemma — `PROVED_ON_PAPER`.**  In Euclidean geometry,
   for frozen symmetric approximate tensors, the exact bound in the checkpoint
   holds with
   \[
   B=c_2+\frac{L_p+M}{p!}
   +\sum_{r=1}^p\frac{\kappa_r}{(r-1)!}.
   \]
   The proof and exact quantifiers are in `proof.md`.
2. **Compatibility with Run 01 — `PROVED_ON_PAPER`.**  Partial contraction
   implies the scalar accepted-step condition with \(\eta_r=\kappa_r\), so the
   decrease coefficient is
   \[
   A=c_1+\frac{M-L_p}{(p+1)!}-\sum_r\frac{\kappa_r}{r!}.
   \]
3. **Conditional accepted-step rate — `PROVED_ON_PAPER`.**  A sequence already
   possessing uniform certificates, \(A>0\), and a lower objective bound has
   the gradient-norm exponent \(O(\varepsilon^{-(p+1)/p})\).  This is not a
   complexity theorem for an implemented algorithm.
4. **Unconditional refine-and-resolve — `REJECTED`.**  A stationary
   one-dimensional example fails the step-dependent \(r=1\) test at every
   finite accuracy even though the oracle error tends to zero and every model
   is solved exactly.
5. **Exact model minimization implies uniform model decrease — `REJECTED`.**
   A \(p=3\) polynomial family makes the ratio of exact model decrease to
   \(\|s\|^{p+1}\) arbitrarily small.
6. **Complete realizable algorithm and oracle complexity — `OPEN`.**  A finite
   positive-tolerance refinement is possible only under additional certified
   absolute-accuracy, stopping, nonterminal step-lower-bound, and finite inner
   solver assumptions.  Their cost has not been bounded for the source model.

## Exact local assumptions

The proved lemma uses \(V=\mathbb R^n\) with Euclidean norm, an open set
containing the accepted segment, \(f\in C^p\), segmentwise
\(L_p\)-Lipschitz \(D^pf\) in the induced operator norm, symmetric approximate
derivative tensors frozen during model differentiation, and the two accepted
step bounds stated in the checkpoint.  The constants
\(M,L_p,c_2,\kappa_1,\ldots,\kappa_p\) are finite and nonnegative; in
particular \(M\ge0\) is necessary because the norm of the regularizer gradient
would otherwise contain \(|M|\).  No convexity or global lower bound is needed
locally.

For iteration-level use, \(A,B,L_p,M,c_1,c_2,\kappa_r\) must be uniform,
\(A>0\), and \(f\) must be bounded below along the iterates.  Objective
optimality would additionally need convexity or another global structure;
iterate convergence needs still more.  Neither follows here.

## Circular accuracy and a conditional resolution

An operator certificate \(\|E_r\|_{\rm op}\le\delta_r\) is sufficient when

\[
 \delta_r\le\kappa_r\|s\|^{p-r+1}.
\]

But \(s\) is obtained only after building and solving the model, so this is a
post-solve test.  The natural procedure is to request tolerances, solve, test,
and refine/re-solve.  The counterexample in `counterexamples.md` proves that
this loop need not terminate at a stationary point.

For a target \(\varepsilon>0\), a sound additional mechanism is:

- request certified absolute operator errors tending geometrically to zero;
- stop when \(\|\widetilde Df(x)\|_*+\delta_1\le\varepsilon\);
- otherwise compute a step satisfying both model certificates;
- accept only after all post-solve operator tests pass.

If the oracle can supply every requested certified tolerance in finite time,
the inner solver is finite, approximate tensors stay uniformly bounded, and
the gradient certificate gives a uniform positive lower bound on every
nonterminal step, the refinement loop is finite.  This is a sufficient
strengthening, not a consequence of the presentation.

## Zero step

The strengthened hypotheses remove the Run 01 zero-step logical failure: at
\(s=0\), the model-gradient certificate forces the approximate gradient to
zero and the \(r=1\) partial bound forces that gradient to be exact.  Thus a
fully certified zero step implies true stationarity.  Algorithmically this is
demanding: an oracle with only positive finite error bounds cannot certify
exact stationarity.  Positive-tolerance stopping must use the absolute error
bound explicitly.

## Nontriviality and information availability

Accepted-nonzero-step bounds are nonempty and can permit genuine error.  For
example, with \(p=1\), \(f(t)=t^2/2\), \(x=1\), \(M=2\), approximate gradient
\(1.1\), and exact model step \(s=-0.55\), the error \(0.1\) satisfies
\(0.1\le0.2|s|\); both model certificates hold for suitable constants.

This does not make the condition directly observable.  A usable algorithm
must receive certified operator error bounds from its oracle.  Numerical
stabilization of successive approximations is not such a certificate.

## Scientific boundary

The local lemma is a specialization/recombination of standard gradient Taylor
and inexact tensor estimates; no novelty claim is made.  The exponent in the
conditional rate is the standard optimal exact-oracle first-order stationarity
exponent and also appears in adaptive inexact regularization.  The contribution
of this cycle is the exact proof for the checkpoint normalization and the
strict separation between that local implication and realizability of the
source slide's oracle and stopping logic.
