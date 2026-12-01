import LeanProof.Basic

/-!
# Axiom audit for verified Inexact Tensor declarations

Compile this file through `scripts/check_axioms.sh`. The output is intentionally
kept separate from counted research-cycle builds.
-/

#print axioms InexactTensor.oneStep_decrease_of_inexact_model
#print axioms InexactTensor.oneStep_decrease_preserves_coefficient
#print axioms InexactTensor.coefficient_eq_zero_of_power_bound_on_reciprocals
#print axioms InexactTensor.gradientTransfer_of_exactDecomposition
#print axioms InexactTensor.covectorGradientTransfer
#print axioms InexactTensor.zeroStep_stationary_of_covectorDecomposition
#print axioms InexactTensor.diagonalScalarBound_of_partialContractionBound
#print axioms InexactTensor.diagonalPowerBound_of_partialContractionBound
#print axioms InexactTensor.pOne_gradientTransfer
#print axioms InexactTensor.pOne_zeroStep_stationary
