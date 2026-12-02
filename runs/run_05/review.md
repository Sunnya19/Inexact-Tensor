# Run 05 — Independent review

## Scope and evidence

I independently checked every proposed proved claim in `research.md`,
`proof.md`, `counterexamples.md`, `literature_comparison.md`, and
`lean_report.md`. I also inspected the exact Run 05 diff in
`LeanProof/LeanProof/Basic.lean` and `LeanProof/LeanProof/AxiomAudit.lean`, all
four counted build logs and exit-code files, and the separate axiom-audit log.
The mandatory persistent context and the approved Run 04 proof/review boundary
were used throughout. No completed Run 01--04 artifact was changed.

## Mathematical correctness

### Fixed-grid rounded inner solver

Theorem 5.1 is correct with its stated constants and quantifiers.

- Coordinatewise floor rounding has Euclidean error at most the deliberately
  loose `n 2^(-t)`, so the initial rounded step is
  `-h(g_0+e_0)` with `||e_0||<=tau/8`. Since `tau<=b/2` and
  `||g_0||>b`, the descent identity gives exactly the strict initial margin
  `255 h b^2/512`. The first segment has length at most `9R/16`.
- At a later update, gradient approximation and state rounding contribute
  respectively `tau/8` and `tau/8` after division by `h`; their effective
  sum is at most `tau/4`. Failure of the accessible test gives the stronger
  separation `||Dq(s_j)||>5tau/8`. Hence the squared-norm gap is strictly
  greater than `21tau^2/64`, and the model decrease is strictly greater than
  `21h tau^2/128`.
- The update segment has length at most `5R/8`, so every descent-lemma segment
  remains in the declared `2R` ball. Strict negativity is invariant and again
  implies `||s_j||<R` and `q(s_j)>=-D`.
- Using the weaker inherited decrement `3h tau^2/32`, if `F` tests fail then
  `F<32D/(3h tau^2)`. Thus the number of failed tests plus the final successful
  test is at most `floor(32D/(3h tau^2))+1`, including the case in which the
  first test succeeds. No extra factor of two is needed.
- At termination the improved approximation budget gives
  `||Dq(s)||<=7tau/8<=b/2`. The Run 04 separation therefore still yields
  `||s||>ell`, while strict negativity and
  `tau<=beta ell^p/2` yield both original strict FRTM certificates. The
  algorithm does not have to evaluate either certificate directly.
- For even `p`, bisection width (5.5) gives radial-gradient error at most
  `tau/8` via the coordinate-sum bound
  `sum_i |s_i| ||s||^(p-2)<=nR^(p-1)`. All queries and decisions remain
  rational.

The Skeptic's alternative `G_2`/`theta` repair is also correct but weaker: it
perturbs the already established Run 04 descent and gives decrement
`3h tau^2/64` and hence a factor-two test bound. It is not needed once the
rounding displacement is absorbed directly into the effective gradient error
as in Theorem 5.1. The two analyses are compatible.

### Exact denominator-growth examples

Both examples are valid and their scope is stated correctly.

- In Proposition 5.2, the supplied constants really give
  `q(s)=s+s^4`, `R=3`, `G=109`, `L=432`, `h=1/432`, and recurrence (5.6).
  For `k_j=-v_2(s_j)>=4`, the cubic term has the unique smallest valuation
  `-3k_j-2`, so `k_{j+1}=3k_j+2` and
  `k_j=5*3^(j-1)-1`. The stationary residual cannot vanish at a rational
  iterate, and decreasing positive rational `epsilon` makes any prescribed
  finite prefix occur before the stopping test. This proves an exponential
  lower bound in the number of exact nonlinear updates for the reduced
  denominator's 2-primary part.
- In the independent Skeptic example, the recurrence denominator satisfies
  exactly `B_{j+1}=972 B_j^3`: reduction cannot cancel any prime dividing the
  denominator because the numerator is congruent to `-A_j^3` modulo that
  prime. The residual estimate implies that the stopping index minus one is
  at least
  `log(4e_1/(3tau))/(-log(1-3h))`. Taking the encoded margin
  `beta=2^(-m)` therefore forces denominator length `3^(Omega(m))` for that
  exact-state implementation.

These examples refute polynomial bit growth for the *unmodified exact-state
Run 04 iteration* and show why final-only rounding is too late. They do not
give a lower bound against all inner solvers, against the new fixed-grid
solver, or on the number of outer FRTM iterations. No such stronger claim is
made.

### Heights and total bit bound

Proposition 5.3 and Theorem 5.4 are correct as conservative upper bounds for
the explicitly stated sparse-monomial input and dense ordered-tensor output
representations.

- The elementary height rules (5.8) follow by using unreduced numerator and
  denominator products; reduction can only decrease their magnitudes. The
  deliberately loose `m(w+1)` rule covers all partial sums.
- The recurrences (5.11) cover factorials, `M,B,a`, the path enclosure
  `Z,X`, uniform returned-entry sums, and every local constant. In particular
  they do not treat `Hbar_r`, `h`, `tau`, or their separation margins as
  epsilon-independent machine constants.
- The bounds for `t`, `J`, and `j_r` follow from
  `2^(-lambda(v))<|v|<2^(lambda(v))` for nonzero rational `v`, from
  `delta_r>=kappa_r min(1,u)`, and directly from
  `R/nu=8n(p+1)aR^p/tau`. The algebraic comparisons for `rho` and `delta_r`
  are correctly replaced by positive rational `p`th-power comparisons; no
  algebraic number is stored.
- A fixed grid makes every inner state have height (5.13). Finite outer sums
  have common denominator dividing `den(x0_i)2^t`, not a product over outer
  iterations; the path-length bound controls the numerator and gives (5.14).
  This is the essential repair of exact rational growth.
- Formula (5.15) covers every exact symbolic derivative intermediate and the
  rank-one dyadic perturbation. Indexed bisection endpoints have height
  `w_R+J+3`; their square comparisons are also covered. The contraction,
  radial-term, test, update, outer-addition, shifted-numerator, and counter
  sizes are all dominated by the deliberately oversized `W` in (5.17).
- The polynomial oracle is realizable: exact derivatives at rational centers
  are rational, the rank-one perturbation has operator norm exactly
  `2^(-j_r)`, and `j_r` is found by accessible rational comparisons. Uniform
  `Hbar_r` follows from the path enclosure and the explicit polynomial
  representation, with no dependence on an unknown trajectory.
- The operation counts in (5.20) cover setup and searches, dense derivative
  production, each inner test/update including bisection and floors, and the
  outer tests/addition. Applying the stated cubic schoolbook bound to every
  operand and result of height at most `W` proves (5.19). Derivative requests
  (`<=pQ`), unit-rational operations, binary bit operations, and stochastic
  samples are kept distinct.
- For fixed non-epsilon data, `R=O(epsilon^(-d))`,
  `h>=cR^(-(p-1))`,
  `tau>=c' epsilon^p R^(-p(p-1))`, and
  `D<=aR^(p+1)/2`. Therefore
  `N=O(R^(2p^2)epsilon^(-2p))`, which gives the exponent in (5.21) after
  multiplication by the outer `Q`. Heights are linear in the precision
  encoding length, while `J` contributes one additional such factor, so the
  displayed fourth power is a valid coarse upper bound. The text correctly
  emphasizes that this is exponential, not polynomial, in the binary
  precision parameter for dyadic `epsilon`.

**Blocking mathematical findings:** none.

## Formalization completeness

The four new Lean declarations agree with the narrow paper claims attributed
to them.

- `combinedGradientState_errorBudget` proves exactly the scalar allocation of
  the two `tau/8` errors.
- `failedDyadicGradientTest_fixedDecrease` keeps the approximation error used
  for gradient separation distinct from the total effective update error and
  derives the exact `21/128` constant.
- `fixedDyadic_outerSum` gives the advertised common-denominator witness for
  an arbitrary finite sum. It does not claim a numerator-height theorem.
- `cubicDenominatorExponent_closedForm` proves precisely the closed form of
  the integer recurrence; it does not formalize the valuation argument that
  produces that recurrence.

The logs record two failed and two successful counted pinned builds, matching
`lean_report.md`. The separate audit covers all 27 listed declarations and
reports only `propext`, `Classical.choice`, and `Quot.sound`; the new recurrence
lemma does not require `Classical.choice`. The source scan contains no
`sorry`, `admit`, `sorryAx`, or user axiom.

The complete analytic solver, valuation arguments, height calculus,
bit-machine implementation, polynomial oracle, and outer composition are not
formalized. They are accurately labelled `LEAN_PARTIAL`; only the four named
kernels are `LEAN_VERIFIED`.

**Blocking formalization findings:** none, provided this boundary is
preserved.

## Algorithmic realizability

The theorem defines a nonempty, nontrivial promise class. Rational
lower-bounded quadratics are available for every `p`; for `p>=3` the class
also contains lower-bounded nonconvex quartics. Valid `f_inf`, `Delta_bar`,
and `L_p` are explicitly promises, not values inferred by an uncounted
nonnegativity procedure.

Every runtime decision uses public rational data, dyadic states, and returned
rational tensors: base stopping, short/large-step splitting, inner stopping,
bisection, and floor rounding all reduce to exact integer/rational
comparisons. The exact gradient, actual operator error, exact objective value,
and `f_inf` are not queried. Theorem 5.1 proves existence and finite discovery
of an admissible step whenever the base test fails. The concrete polynomial
oracle supplies every requested tensor with the declared certified error and
with output size included in the bound.

The algorithm need not know `Q` or `N` at runtime. Their role is analysis
only. Reusing the one uniform grid computed from the path enclosure is what
makes the outer denominator independent of the number of accepted steps.

**Blocking realizability findings:** none.

## Scientific novelty and literature comparison

The literature comparison is materially accurate and appropriately
conservative.

- Boumal--Absil--Cartis Theorems 3 and 5 and Corollary 6 provide the standard
  smooth descent/telescoping baseline. The `21/128` bookkeeping is a
  project-specific error allocation, not a new convergence principle.
- Hollender--Zampetakis Lemma 1 and Theorem 3.1 are a stronger conceptual
  finite-representation baseline: grid encoding and polynomial-time local
  moves are standard, while a PLS formulation does not provide a polynomial
  bound on the number of local steps. Their globally bounded evaluator model
  is not a direct substitution for this polynomial FRTM promise class.
- Gratton--Toint Theorem A.6 is correctly presented as a stronger practical
  variable-accuracy evaluation result, not as an arbitrary-precision integer
  bit bound.
- Birgin et al. Theorem 2.5 gives the inherited
  `epsilon^(-(p+1)/p)` evaluation order after the stated normalization and
  excludes inner bit effort. Run 05 does not claim a new outer exponent.

No novelty, optimality, or superiority claim is made. Exact semialgebraic
sampling is correctly identified as a potentially stronger alternative for
the represented polynomial class; because an exact primary theorem was not
verified, no unsupported comparison is asserted.

**Blocking novelty findings:** none.

## Nonblocking qualifications to preserve

1. The global lower-bound, gap, and Lipschitz data define a promise problem.
   The theorem does not include the cost of validating those promises for a
   general multivariate polynomial.
2. The bit theorem is representation-specific: sparse monomial input, exact
   rational pairs or the stated fixed-denominator storage, and dense ordered
   derivative tensors. It must not be transferred to compressed, floating-
   point, generic smooth-oracle, or stochastic models.
3. Proposition 5.2 controls the 2-primary denominator factor; the Skeptic's
   second example gives an exact full-denominator recurrence. Neither is an
   algorithm-independent bit lower bound.
4. Formula (5.21) is only a coarse fixed-data upper bound. The explicit
   formulas (5.11)--(5.20), including `b`, `beta`, `h`, `tau`, and all
   epsilon dependence, are the actual certified statement.
5. A precise primary-source comparison with real-algebraic sampling remains
   open. This does not support a novelty gap and should not be used to claim
   one.
6. Objective optimality, iterate convergence, a universal certified smooth
   oracle, hardware finite precision, sharper bit rates, and full Lean
   verification remain `OPEN`.

## Verdict

APPROVE
