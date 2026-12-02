# Run 04 — Independent review

## Scope and evidence

I independently checked every proposed proved claim in `research.md`,
`proof.md`, `counterexamples.md`, `literature_comparison.md`, and
`lean_report.md`, the Run 04 diff in `LeanProof/LeanProof/Basic.lean` and
`LeanProof/LeanProof/AxiomAudit.lean`, both counted build logs and both axiom
audit logs. I also checked the cited primary-source theorem statements rather
than relying on the Run 04 summaries.

No completed Run 01--03 artifact was changed during this review.

## Mathematical correctness

The paper proof of the rounded-gradient inner solver is correct under the
stated Euclidean, rational-data, and unit-cost assumptions.

- Failure of the base test gives the strict, accessible separation
  `||G_1|| > b = epsilon-delta_1 > 0`; this uses the Run 03 identity
  `delta_1=(kappa_1/B)epsilon` and `B>kappa_1`.
- Dense entry sums really bound all multilinear contractions. The displayed
  `G` and `L` therefore bound respectively `||Dq||` on the `R`-ball and the
  Hessian norm on the `2R`-ball. The radial bound
  `a p(p+1)||s||^(p-1)` is valid also at the origin and in the boundary case
  `p=1`.
- The zero-sublevel argument is quantified correctly: `q(s)<=0` implies
  `||s||<R`, and `q(s)>=-D` there. The initial segment has length at most
  `R/2`; every later failed-test segment has length at most `5R/8`, so every
  invocation of the local descent lemma stays inside the declared `2R` ball.
- With error at most `tau/4`, failure of the computable squared-norm test gives
  `||Dq(s)||>tau/2`, and hence the strict decrease
  `3h tau^2/32`. Telescoping against `-D` gives fewer than
  `32D/(3h tau^2)` failures and at most the stated floor-plus-one number of
  tests. There is no missing convergence-of-an-infinite-sequence assumption.
- At termination the absolute residual is at most `tau`. Gradient
  Lipschitzness on the segment from zero separates the step strictly from
  zero, `||s||>ell`; the factor `1/2` in the definition of `tau` then gives a
  strict relative gradient certificate. Strict negativity of `q` gives the
  strict value certificate. Thus the solver returns exactly the two Run 03
  certificates, not merely non-strict variants.
- For odd `p` the radial gradient is rational. For even `p`, exactly one square
  root factor is needed; rational bisection on `[0,R]` with the stated `nu`
  makes the coordinatewise error sum at most `tau/4`. All decisions compare
  rational squares, so rational inner and outer iterates are preserved.
- The loose `A_eval`, `A_setup`, and `A_inner` bounds cover dense ordered-entry
  contractions, the stopping test, updates, powers, and the even-`p`
  bisection in the explicitly declared unit-rational model. They are not and
  are not presented as bit-complexity bounds.

The total-work composition is also correct as a conditional theorem. The Run
03 decrease gives both the outer bundle bound and the path-length bound
`Z=Delta_bar/(c1 rho^p)`. Taylor expansion of the tensor-valued derivative
from the first center gives (7.3) with the displayed factorial, and an
operator-error certificate bounds every coordinate error; consequently
`n^r(U_r+delta_r)` is a valid uniform dense entry-sum bound. No compact
sublevel assumption is being smuggled into this step. The base and step-size
tests reduce to the stated rational power comparisons.

The polynomial oracle is realizable. Exact symbolic derivatives are rational
at rational points, the rank-one perturbation has operator norm exactly
`2^(-j_r)`, and its comparison with the algebraic target is decidable after
taking positive `p`th powers. The represented class is nonempty and
nontrivial for every `p`; the supplied global lower bound is correctly an
input promise rather than something inferred from coefficient data.

The two counterexamples were also checked. The scaled `p=2` recurrence really
diverges for every coefficient-independent prescribed fixed step, and the
`p=3` polynomial has the stated stationary points, values, invariant interval,
and nonglobal attracting local minimum.

**Blocking mathematical findings:** none.

## Formalization completeness

The six new Lean declarations match the algebraic claims attributed to them.
In particular, the polarization identity in
`approximateGradient_descent_decrease`, the constant `3/32` in
`failedApproxGradientTest_fixedDecrease`, the strict lower separation in
`stepNorm_lowerBound_of_gradientSeparation`, the `beta/2` margin in
`absoluteToRelative_gradientCertificate`, and the failure/test distinction in
the two telescoping declarations all agree with the paper proof.

Both counted logs record successful pinned builds. The final axiom audit
covers all six new declarations and reports only `propext`,
`Classical.choice`, and `Quot.sound`; the source scan contains no `sorry`,
`admit`, `sorryAx`, or user axiom.

The full result is correctly labelled `LEAN_PARTIAL`. The report accurately
lists the unformalized analytic estimates, loop invariant, bisection,
operation counts, oracle construction, and outer composition. A successful
build is therefore not being used to overstate the formal result.

**Blocking formalization findings:** none, provided the six auxiliary
declarations alone retain `LEAN_VERIFIED` status and the complete theorem
retains `LEAN_PARTIAL` status.

## Algorithmic realizability

Every quantity used by the inner loop is computed from public rational data
and the returned dense rational tensors. The loop does not need `f(x)`,
`f_inf`, `Delta_bar`, a global model minimizer, an exact norm comparison, or
an inaccessible exact derivative. An admissible step exists and is reached
in a proved finite number of tests. The even-`p` construction closes the
algebraic-query gap left by exact gradient descent.

The oracle assumptions are not vacuous: rational lower-bounded polynomials
give a concrete deterministic implementation with genuine positive error.
For the unrestricted smooth class, the work theorem explicitly assumes a
uniform certified production cost `C_r(delta_r;Z)` and does not pretend that
smoothness alone supplies it. Likewise, `Delta_bar` and any supplied uniform
coefficient bounds are analysis/cost-model inputs, not hidden runtime
observations.

**Blocking realizability findings:** none.

## Scientific novelty and literature comparison

The literature comparison is materially accurate.

- Boumal--Absil--Cartis, Theorem 5 and Corollary 6, contain the standard
  descent/telescoping mechanism; Run 04 adds local coercive-region and
  rational-rounding bookkeeping, not a new convergence principle.
- Carmon--Duchi Theorems 3.1--3.2 and their later Theorem 4.1/Corollary 4.2
  provide stronger structured global-model results for the cubic (`p=2`)
  case under their additional initialization, spectral, exact-product, or
  randomization conditions. Run 04 neither subsumes nor claims to improve
  them.
- Birgin--Gardenghi--Martinez--Santos--Toint Algorithm 1 and Theorem 2.5
  already establish the `epsilon^(-(p+1)/p)` outer evaluation order and
  explicitly leave inner subproblem effort outside evaluation complexity.
- Gould--Toint provide the stronger adaptive deterministic inexact-evaluation
  baseline, while Agafonov et al. provide probabilistic tensor concentration
  and sample-size results under a different convex stochastic oracle. The
  Run 04 deterministic polynomial certificate is not confused with either.

No unsupported scientific novelty or optimality claim remains. The genuine
contribution of this cycle is a project-specific constructive closure of the
Run 03 inner-search obligation under a deliberately narrow arithmetic model.

**Blocking novelty findings:** none.

## Nonblocking qualifications to preserve

1. Formula (7.5) is a conditional unit-rational operation bound. If
   `A_bound_setup` is to be eliminated from the displayed total, rational
   uniform `Hbar_r` must be supplied as cost-model input or a separate numeric
   preprocessing bound must be stated. Its present finite-procedure
   description establishes computability but is not bit complexity.
2. The concrete polynomial `C_r` count is a conservative hand count for a
   dense ordered-tensor and monomial-list representation. It should not be
   transferred to compressed, sparse, floating-point, or binary bit-cost
   models without a new analysis.
3. The simplified epsilon exponent requires epsilon-independent uniform
   coefficient/local constants. The reachable-ball construction generally
   depends on epsilon and, as the text correctly says, does not imply that
   simplification by itself.
4. Bit complexity, rational numerator/denominator growth, floating-point
   certification, and a universal smooth-function derivative oracle remain
   `OPEN`.

## Verdict

APPROVE
