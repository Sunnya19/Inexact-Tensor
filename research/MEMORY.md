# Research Memory

Last completed cycle: 5
Status: COMPLETED — Run 05 fixed-grid bit analysis is `PROVED_ON_PAPER; LEAN_PARTIAL` for the stated rational-polynomial representation; broader bit/sample/universal-oracle complexity remains `OPEN`.

## Main objective

Establish global convergence of Inexact Tensor.

## Intermediate objective

Prove a rigorous one-step decrease lemma.

## Established results (Run 01)

- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: a fixed symmetric r-linear error form obeying the O(||s||^(p+1)) diagonal bound near zero is zero. See `runs/run_01/proof.md`, Theorem 1; Lean checks only the scalar reciprocal-sequence analogue.
- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: under Theorem 2 in `runs/run_01/proof.md` (f in C^p, segmentwise L_p-Lipschitz D^p, exact constant term, accepted-step errors eta_r, and model decrease c_1),
  f(x+s) <= f(x) - (c_1 + (M-L_p)/(p+1)! - sum eta_r/r!) ||s||^(p+1).
- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: the exact weighted shift M -> M+(p+1)! sum eta_r/r! preserves the base coefficient only after recomputing a step satisfying the shifted certificate.

Lean verifies only scalar algebra and scalar degeneracy, not Taylor's theorem, tensors/polarization, an iterative algorithm, or global convergence (`runs/run_01/lean_report.md`). The targeted literature comparison found stronger assumptions in Agafonov et al. and Bellavia et al.; no novelty claim was made.

## Next priority

Run 04 replaced Run 03's rational enumeration by a finite rounded-GD solver
and composed a conditional unit-rational work bound. Next, bound rational bit
growth and certificate production for a broader explicit representation, or
prove an appropriate impossibility boundary; do not conflate rational-operation
counts with bit or sample complexity.

## Run 02 consolidation

- `PROVED_ON_PAPER`: In Euclidean `R^n`, with `f in C^p`, segmentwise Lipschitz `D^p f`, frozen symmetric approximate tensors, and `M,L_p,c_2,kappa_r >= 0`, gradient transfer holds with exact `B=c_2+(L_p+M)/p!+sum_r kappa_r/(r-1)!` (`runs/run_02/proof.md`, Theorem 1).
- `LEAN_PARTIAL`: decomposition, covector specialization, partial-contraction diagonal bounds, zero-step conditional result, and complete `p=1` algebra are formalized under declarations in `runs/run_02/lean_report.md`; full Taylor/derivative/oracle realization is outside Lean.
- `PROVED_ON_PAPER`: compatibility gives `A=c_1+(M-L_p)/(p+1)!-sum kappa_r/r!`; conditional certified-sequence rate is `O(epsilon^(-(p+1)/p))` only.
- `REJECTED`: geometric refine-and-resolve can fail to terminate at a stationary point; exact model minimization does not imply a uniform positive `c_1` (p=3 family). Full algorithm and oracle complexity are `OPEN`.
- Reviewer Run 02: `APPROVE`; next obligation is a certified implementable oracle/acceptance/refinement mechanism with finite termination and cost accounting.

## Run 03 consolidation

- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: fixed-target FRTM under the exact
  assumptions in `runs/run_03/proof.md` terminates with epsilon-stationarity;
  `rho=(epsilon/B)^(1/p)`, `delta_r=kappa_r rho^(p-r+1)`, and bundle bound
  `floor((f(x0)-f_inf)/c1*(B/epsilon)^((p+1)/p))+1`.
- The certified rational absolute tensor oracle is nonempty and genuinely
  inexact, but stronger than ordinary floating-point evaluation.
- Seven named auxiliary declarations are `LEAN_VERIFIED`; the full analytic
  theorem, oracle realization, coercive minimizer, rational enumeration,
  telescoping, and algorithm are `LEAN_PARTIAL`. Four builds: one failure,
  three successes; axiom audit: only `propext`, `Classical.choice`, `Quot.sound`.
- Reviewer initial verdict `REVISE` (sign and literature-version documentation),
  final verdict `APPROVE` after one correction round.
- `OPEN`: primitive certificate cost and inner rational-search cost; the bundle
  count is not total computational complexity. No objective optimality or
  iterate convergence follows. Next obligation is an explicit primitive cost
  model and finite inner solver bound.

## Run 04 consolidation

- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: rounded rational GD with explicit `R,G,L,h,b,ell,tau,D` terminates within `floor(32D/(3h tau^2))+1` tests and returns both strict FRTM certificates (`runs/run_04/proof.md`, Theorem 1).
- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: conditional total unit-rational work bound (7.5); polynomial oracle (8.2) is concrete only for the declared rational-polynomial representation.
- Six declarations are `LEAN_VERIFIED`; 2/2 counted builds and 2/2 axiom audits succeeded; only `propext`, `Classical.choice`, `Quot.sound` remain.
- Reviewer verdict `APPROVE`, no correction round. Hand-count is dense ordered-tensor/unit-rational only and `A_bound_setup` remains explicit.
- `OPEN`: bit/rational growth, sample complexity, universal smooth oracle, sharp rates, full Lean analytic/loop formalization, objective optimality, iterate convergence.

## Run 05 consolidation

- **PROVED_ON_PAPER; LEAN_PARTIAL:** Theorem 5.1 fixed dyadic state rounding
  (`n2^(-t)<=h tau/8`) preserves strict certificates and the inner-test bound.
- **PROVED_ON_PAPER; LEAN_PARTIAL:** Proposition 5.2 gives denominator growth
  `k_j=5·3^(j-1)-1`; the independent example has `B_{j+1}=972B_j^3`.
- **PROVED_ON_PAPER; LEAN_PARTIAL:** Proposition 5.3 and Theorem 5.4 give
  explicit heights and bit work for sparse rational polynomials of degree at
  most `p+1`, dense tensors, and oracle (5.10). Formula (5.21) is coarse;
  no polynomial-time or novelty claim is made.
- **LEAN_VERIFIED:** `combinedGradientState_errorBudget`,
  `failedDyadicGradientTest_fixedDecrease`, `fixedDyadic_outerSum`,
  `cubicDenominatorExponent_closedForm`. Reviewer **APPROVE**, no correction.
- **OPEN:** full analytic/valuation/height Lean formalization, broader oracles,
  sharper rates, floating-point/stochastic models, optimality and iterate convergence.
