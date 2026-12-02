# Failed Approaches

## Run 01

- `REJECTED`: a universal small-step oracle bound forces each fixed symmetric error tensor to vanish, making the model exact; accepted-step or dynamic operator bounds are needed. See `runs/run_01/proof.md`, Theorem 1.
- `REJECTED`: scalar accepted-step accuracy does not control orthogonal gradient components. Explicit p=1 and p=2 strongly-convex counterexamples converge to nonstationary points despite exact model minimization and zero directional error (`runs/run_01/counterexamples.md`).
- `REJECTED`: exact-oracle p=1 and p=2 examples show objective increase when c_1+(M-L_p)/(p+1)!-sum eta_r/r! is nonpositive; model decrease alone is insufficient.
- At the end of Run 01 the candidate vector-error stationarity-rate argument
  remained unformalized and unreviewed. Run 02 subsequently proved its local
  gradient-transfer and conditional accepted-sequence parts on paper; an
  implementable algorithm and its complexity remain `OPEN`.

Do not repeat these approaches without changing quantifiers or adding vector accuracy and termination assumptions.

## Run 02

- `REJECTED`: geometric refine-and-resolve with exact model solves need not terminate; for stationary `f=0`, finite nonzero gradient errors fail the step-dependent test when `M>p! kappa_1`.
- `REJECTED`: exact global minimization of the p=3 regularized model does not imply uniform positive `c_1`; the family in `runs/run_02/counterexamples.md` has decrease `Ra` tending to zero.
- `REJECTED`: fixed-tensor neighbourhood-uniform partial-contraction interpretation again forces the tensor to vanish.
- `OPEN`: no complete implementable algorithm, finite refinement proof, or oracle-complexity bound for the source model.

Every future entry must preserve:

- the exact formulation of the attempted approach;
- the reason it failed;
- a counterexample, when one is available;
- the research-cycle number.

## Run 03 boundaries and unsuccessful claims

- `REJECTED`: treating the certified-bundle bound as total computational
  complexity; primitive tensor-production costs are unspecified.
- `REJECTED`: claiming an explicit inner-solver cost from coercivity and
  rational density alone; these give logical finite discovery only.
- `REJECTED`: obtaining uniform positive `c1` from an arbitrary global
  minimizer of the unaugmented model; the p=3 family still has ratio tending
  to zero.
- `REJECTED`: sending a short step back to step-dependent refinement; the
  stationary `f=0` counterexample persists. Run 03 succeeds only because every
  step `<=rho` is terminal via a direct certificate.

## Run 04 boundaries

- `REJECTED`: coefficient-independent fixed-step gradient descent; the scaled p=2 recurrence diverges. Run 04 requires coefficient-aware local `h`.
- `OPEN`: the dense hand-count cannot be transferred to bit, sparse/compressed, floating-point, or universal smooth-oracle models without new assumptions.

## Run 05 boundaries

- `REJECTED`: exact nonlinear rational state updates do not have polynomial
  denominator-bit growth; examples in Proposition 5.2 and the Skeptic report.
- `REJECTED`: final-only or arbitrary fixed-precision rounding does not
  preserve strict certificates without a slack-dependent mesh.
- `OPEN`: no algorithm-independent lower bound against all inner solvers is
  claimed; no polynomial-time conclusion follows from (5.19).
