# Research Memory

Last completed cycle: 1
Status: COMPLETED — global convergence remains `OPEN`.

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

Specify a nontrivial vector/partial-contraction oracle model with zero-step termination, subproblem well-posedness, and uniform constants; then prove and formalize stationarity before attempting global convergence.
