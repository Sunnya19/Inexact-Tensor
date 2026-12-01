import LeanProof.Basic

/-!
# Axiom audit for verified Inexact Tensor declarations

Compile this file through `scripts/check_axioms.sh`. The output is intentionally
kept separate from counted research-cycle builds.
-/

#print axioms InexactTensor.oneStep_decrease_of_inexact_model
#print axioms InexactTensor.oneStep_decrease_preserves_coefficient
#print axioms InexactTensor.coefficient_eq_zero_of_power_bound_on_reciprocals
