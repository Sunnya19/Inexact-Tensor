# Proven Results

## Run 01

1. **Small-step degeneracy — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Under Theorem 1 of `runs/run_01/proof.md`, a fixed symmetric r-linear error form with the O(||s||^(p+1)) diagonal bound on a zero neighbourhood is zero. Lean verifies only the scalar discrete analogue `coefficient_eq_zero_of_power_bound_on_reciprocals`, not polarization.
2. **Accepted-step one-step decrease — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** Under the exact assumptions of Theorem 2 in `runs/run_01/proof.md`, the displayed value decrease inequality holds. Lean verifies only the abstract scalar lemmas `oneStep_decrease_of_inexact_model` and `oneStep_decrease_preserves_coefficient` in `LeanProof/LeanProof/Basic.lean`.
3. **Exact weighted regularization shift — `PROVED_ON_PAPER`, `LEAN_PARTIAL`.** The shift (p+1)! sum eta_r/r! preserves the base coefficient after a new step satisfies the shifted certificate.

These are local results only. Global convergence, stationarity, admissible step existence, iterate convergence, and objective optimality are not proven. Future entries must retain exact assumptions and the narrow Lean boundary.

Every future entry must include:

- the exact mathematical statement and all assumptions;
- a reference to the complete proof;
- the research-cycle number;
- the precise Lean verification status and relevant Lean file, when applicable.

Successful Lean verification of an auxiliary lemma must never be reported as verification of the full theorem unless the full theorem itself has been formalized and checked.
