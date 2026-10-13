# Run 01 — Lean verification report

## Environment

- Lean 4.35.0, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
- Lake 5.0.0-src.
- Mathlib revision pinned by `LeanProof/lake-manifest.json` and
  `LeanProof/lean-toolchain`.
- Source: `LeanProof/LeanProof/Basic.lean`.
- No `sorry`, `admit`, or newly declared axioms occur in that source file.

## Verified theorems

1. `InexactTensor.oneStep_decrease_of_inexact_model` (lines 23–36).
   This is the exact scalar algebraic transfer from a Taylor upper bound,
   an absolute model-oracle discrepancy, a model identity, and a model
   decrease certificate to the coefficient `c + R - L - S`.
2. `InexactTensor.oneStep_decrease_preserves_coefficient` (lines 42–56).
   With `0 ≤ H` and `L + S ≤ R`, the objective decrease retains coefficient
   `c`.
3. `InexactTensor.coefficient_eq_zero_of_power_bound_on_reciprocals`
   (lines 63–97).  If a real scalar coefficient of order `r` is dominated by
   order `p+1` at every step `t_n = 1/(n+1)`, with `r < p+1`, the coefficient
   is zero.

The third theorem is a rigorous scalar/discrete version of the small-step
degeneracy argument.  It does not formalize polarization of general symmetric
multilinear forms.

## Counted builds

All builds were invoked from `runs/run_01` using
`../../scripts/check_lean.sh`.

| Attempt | Exit code | Result |
|---|---:|---|
| 001 | 1 | Failed: cancellation/limit API issues in degeneracy proof. |
| 002 | 1 | Failed: multiplication-order and limit normalization issues. |
| 003 | 1 | Failed: unresolved type for continuous multiplication. |
| 004 | 0 | Success: all 9049 build jobs completed. |

The successful build emitted one nonfatal warning that importing `Mathlib`
uses the legacy rather than module form.

## Verification boundary

Lean has not verified the analytic Taylor remainder theorem in the exact
finite-dimensional tensor setting, the identification
`H = ‖s‖^(p+1)`, factorial-weighted aggregation of individual tensor errors,
existence or computation of an admissible model step, an iterative algorithm,
or global convergence.  The successful build therefore verifies the key
scalar algebra and a small-step obstruction, not the full intended theorem.
