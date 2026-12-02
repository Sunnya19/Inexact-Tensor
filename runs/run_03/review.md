# Run 03 — Independent review

## Final verdict

**APPROVE** after the single permitted targeted correction round.

The initial verdict was `REVISE` for two documentation-level blocking issues:
the theorem assumptions did not explicitly state \(L_p\ge0\), and the two
Agafonov et al. rows mixed result numbering between arXiv v4 and WIAS Preprint
2818. The correction added the sign assumption and replaced the citations with
the exact version-specific result numbers. The Reviewer then reassessed the
same result and found no remaining blocking issue.

## Mathematical correctness

The fixed-\(\rho\) theorem is correct with its stated quantifiers.

- \(M=L_p+(p+1)!S\) gives exactly \(A=c_1>0\).
- \(B\) is the sum of the model residual, gradient Taylor remainder,
  regularizer gradient, and factorially weighted absolute oracle errors.
- The large- and small-step power bridges remain correct at
  \(\|s\|=\rho\).
- Both terminal rules soundly imply \(\|Df\|_*\le\varepsilon\).
- The augmented model is coercive; its nonzero minimizer gives strict
  feasibility of both original-model certificates when
  \(c_2>(p+1)c_1\).
- Strict feasibility, rational density, and decidable real-algebraic tests
  imply finite inner enumeration under the declared computability model.
- Telescoping gives the stated floor bound for accepted steps and the
  derivative-bundle count.

The construction genuinely avoids the Run 02 failures: it does not infer a
universal \(c_1\) from an arbitrary unaugmented minimizer, and a short step is
terminal rather than triggering another step-dependent refinement.

## Completeness of formalization

The seven new Lean declarations exactly verify their stated algebraic and
norm claims: the two power bridges, two factorially weighted sums, two
absolute-accuracy gradient transfers, and augmented-model certificate
compatibility. The indexing \(i=r-1\), constants, and natural exponents match
the paper proof.

Four counted builds were recorded: one failed development attempt and three
successful builds. The separate axiom audit succeeded and found only
`propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or user axiom is
present.

The full theorem correctly remains `LEAN_PARTIAL`. Taylor calculus,
coercive-minimizer existence, rational-search termination, oracle construction,
the complete algorithm, telescoping, and the call count are not Lean-verified.

## Algorithmic realizability

The algorithm is logically realizable under the explicitly strong oracle and
computable-arithmetic assumptions. Rational iterates are preserved; every
test uses returned rational tensors and algebraic constants; \(f(x)\) cancels
and \(f_{\inf}\) is used only in the analysis. The oracle class is nonempty
and admits genuine positive error.

The bound \(Q\) counts certified derivative bundles, or \(pQ\) separate
derivative requests. It is not bit, sample, tensor-arithmetic, or total time
complexity. The cost of producing a certified tensor at \(\delta_r\) and the
number and cost of inspected rational inner candidates remain `OPEN`.

## Literature and novelty

The corrected comparison uses exact version-specific labels for Agafonov et
al.; the Birgin, Bellavia, and Gould–Toint baselines were also checked. The
\((p+1)/p\) exponent and target accuracy scaling are standard. Run 03 is a
sufficient mechanism specialized to the source certificates, not a novelty
claim.

## Findings to preserve

1. Full FRTM is `PROVED_ON_PAPER` and `LEAN_PARTIAL`, not `LEAN_VERIFIED`.
2. Primitive certificate-production and inner-enumeration complexity are
   `OPEN`.
3. The certified oracle is stronger than ordinary floating-point evaluation.
4. The theorem proves first-order stationarity only, not objective optimality
   or iterate convergence.
