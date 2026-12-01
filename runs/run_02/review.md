# Run 02 — Independent review

## Final verdict

**APPROVE** after the single permitted targeted correction round.

The first review returned \`REVISE\` because Theorem 1 omitted the necessary
assumption \(M\ge0\), although the proof used
\(\|D(M\|u\|^{p+1}/(p+1)!)\|=M\|s\|^p/p!\). Without the sign assumption the
constant must contain \(|M|\), and the theorem is false as written. The
correction explicitly added \(M,L_p,c_2,\kappa_r\ge0\) to the mathematical
statement and synthesis. The Reviewer rechecked the corrected files and
approved them. No second correction round occurred.

## Mathematical correctness

No blocking findings remain.

- The gradient Taylor remainder has constant \(L_p/p!\), including \(p=1\).
- Symmetry gives \(1/(r-1)!\), and the Euclidean regularizer contributes
  \(M\|s\|^p/p!\).
- Partial contraction implies the scalar Run 01 bound with
  \(\eta_r=\kappa_r\).
- The coefficients
  \[
  A=c_1+\frac{M-L_p}{(p+1)!}-\sum_r\frac{\kappa_r}{r!},\qquad
  B=c_2+\frac{L_p+M}{p!}+\sum_r\frac{\kappa_r}{(r-1)!}
  \]
  are correct.
- The conditional telescoping theorem and exponent \((p+1)/p\) are correct.
- All counterexamples and the zero-step reasoning are correct.

## Completeness of formalization

No blocking mismatch of Lean and mathematics was found. Seven new
declarations verify the finite-sum/covector algebra, diagonal bridge,
conditional zero-step statement, and a fuller \(p=1\) specialization.

The full analytic theorem correctly remains \`LEAN_PARTIAL\`: Taylor's
theorem, multilinear differentiation and contraction construction, the
general regularizer derivative, the rate theorem, and realizability are not
formalized.

Both counted builds succeeded. The separate audit covers all ten declarations
and reports only \`propext\`, \`Classical.choice\`, and \`Quot.sound\`; no
\`sorryAx\` or user axiom remains.

## Algorithmic realizability

The complete algorithm remains \`OPEN\`. Accepted-step oracle accuracy is not
observable without certified operator-error bounds; admissible-step existence
and finite computation are not established for the source method; finite
refinement is conditional on certified arbitrary absolute accuracy, a
positive-tolerance stop, a finite inner solver, and a positive lower bound on
every nonterminal step. No oracle, refinement, inner-solve, or arithmetic
complexity bound has been proved.

These are nonblocking limitations because they are explicitly retained as
open obligations.

## Literature and novelty

The theorem numbers and normalizations for Agafonov et al., Birgin et al.,
Bellavia et al., and Cartis et al. were checked against primary sources. The
comparison correctly separates the partial-contraction, exact-oracle, and
adaptive inexact baselines. No unsupported novelty claim is made: the local
lemma is a standard specialization/recombination.

## Nonblocking findings to preserve

1. The accepted-step rate is not oracle complexity.
2. Admissible-step existence and computable certification remain \`OPEN\`.
3. The full analytic lemma is not \`LEAN_VERIFIED\`.
4. Token metrics remain \`null\` because exact counts were unavailable.
