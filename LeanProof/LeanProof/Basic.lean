/-
Copyright (c) 2026 Inexact Tensor contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Inexact Tensor contributors
-/
import Mathlib

/-!
# Algebraic lemmas for the inexact tensor method

This file isolates the algebraic and norm estimates used in the first two
research cycles.
-/

namespace InexactTensor

open Filter Topology
open scoped BigOperators

/--
An algebraic one-step decrease estimate.  `H` is the nonnegative step-scale
in the intended application, but nonnegativity is not needed for this purely
algebraic implication: it is already encoded in the four hypotheses.
-/
theorem oneStep_decrease_of_inexact_model
    (fNext exactTaylor approxTaylor model fBase L S R c H : ℝ)
    (hTaylor : fNext ≤ exactTaylor + L * H)
    (hOracle : |approxTaylor - exactTaylor| ≤ S * H)
    (hModel : model = approxTaylor + R * H)
    (hDecrease : model ≤ fBase - c * H) :
    fNext ≤ fBase - (c + R - L - S) * H := by
  have hError : exactTaylor - approxTaylor ≤ S * H := by
    calc
      exactTaylor - approxTaylor = -(approxTaylor - exactTaylor) := by ring
      _ ≤ |approxTaylor - exactTaylor| := neg_le_abs _
      _ ≤ S * H := hOracle
  rw [hModel] at hDecrease
  linarith

/--
If regularization dominates the Taylor and oracle error constants, the model
decrease coefficient `c` is preserved in the true objective decrease.
-/
theorem oneStep_decrease_preserves_coefficient
    (fNext exactTaylor approxTaylor model fBase L S R c H : ℝ)
    (hH : 0 ≤ H)
    (hTaylor : fNext ≤ exactTaylor + L * H)
    (hOracle : |approxTaylor - exactTaylor| ≤ S * H)
    (hModel : model = approxTaylor + R * H)
    (hDecrease : model ≤ fBase - c * H)
    (hDominates : L + S ≤ R) :
    fNext ≤ fBase - c * H := by
  have hMain := oneStep_decrease_of_inexact_model
    fNext exactTaylor approxTaylor model fBase L S R c H
    hTaylor hOracle hModel hDecrease
  have hExtra : 0 ≤ (R - L - S) * H := by
    exact mul_nonneg (by linarith) hH
  linarith

/--
Small-step degeneracy for a scalar power error, sampled at `t_n = 1/(n+1)`.
If an order-`r` term is bounded by an order-`p+1` term at every such step and
`r < p+1`, then its scalar coefficient must vanish.
-/
theorem coefficient_eq_zero_of_power_bound_on_reciprocals
    (E η : ℝ) (r p : ℕ)
    (hrp : r < p + 1)
    (hBound : ∀ n : ℕ,
      |E * (1 / (n + 1 : ℝ)) ^ r| ≤
        η * |(1 / (n + 1 : ℝ))| ^ (p + 1)) :
    E = 0 := by
  let d := p + 1 - r
  have hd : 0 < d := Nat.sub_pos_of_lt hrp
  have hNormalized : ∀ n : ℕ,
      |E| ≤ η * (1 / (n + 1 : ℝ)) ^ d := by
    intro n
    let t : ℝ := 1 / (n + 1 : ℝ)
    have ht : 0 < t := by
      dsimp [t]
      positivity
    have hn := hBound n
    change |E * t ^ r| ≤ η * |t| ^ (p + 1) at hn
    rw [abs_mul, abs_pow, abs_of_pos ht] at hn
    have hexponent : p + 1 = r + d := by
      dsimp [d]
      omega
    rw [hexponent, pow_add] at hn
    have hFactored : |E| * t ^ r ≤ (η * t ^ d) * t ^ r := by
      simpa [mul_assoc, mul_left_comm, mul_comm] using hn
    exact le_of_mul_le_mul_right hFactored (pow_pos ht r)
  have hLimit : Tendsto
      (fun n : ℕ => η * (1 / (n + 1 : ℝ)) ^ d) atTop (nhds 0) := by
    have hPower : Tendsto
        (fun n : ℕ => (1 / (n + 1 : ℝ)) ^ d) atTop (nhds 0) := by
      simpa [zero_pow hd.ne'] using
        ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).pow d)
    simpa using hPower.const_mul η
  have hAbsNonpos : |E| ≤ 0 := ge_of_tendsto' hLimit hNormalized
  exact abs_eq_zero.mp (le_antisymm hAbsNonpos (abs_nonneg E))

/-! ## Gradient transfer under partial-contraction error bounds -/

/--
The finite-dimensional algebraic core of the gradient-transfer argument.

The index `i : Fin p` represents derivative order `i + 1`, so its coefficient
is `1 / i!`.  The theorem deliberately works in an arbitrary normed additive
commutative group: all analytic content is isolated in the exact decomposition
and the four families of norm bounds.  In the tensor-method application, `H`
is `‖s‖ ^ p`, `taylorRemainder` is the gradient Taylor remainder,
`regularizerGradient` is the derivative of the regularizer at the step, and
`errors i` is the order-`i+1` partial-contraction error (up to sign).
-/
theorem gradientTransfer_of_exactDecomposition
    {G : Type*} [NormedAddCommGroup G]
    (p : ℕ)
    (gNext gModel taylorRemainder regularizerGradient : G)
    (errors : Fin p → G)
    (c₂ Lp M H : ℝ) (κ : Fin p → ℝ)
    (hDecomposition :
      gNext = gModel + taylorRemainder + regularizerGradient + ∑ i, errors i)
    (hModel : ‖gModel‖ ≤ c₂ * H)
    (hTaylor : ‖taylorRemainder‖ ≤
      (Lp / (Nat.factorial p : ℝ)) * H)
    (hRegularizer : ‖regularizerGradient‖ ≤
      (M / (Nat.factorial p : ℝ)) * H)
    (hErrors : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) * H) :
    ‖gNext‖ ≤
      (c₂ + Lp / (Nat.factorial p : ℝ) +
        M / (Nat.factorial p : ℝ) +
        ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
  have hErrorSum :
      ‖∑ i, errors i‖ ≤
        (∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
    calc
      ‖∑ i, errors i‖ ≤ ∑ i, ‖errors i‖ := norm_sum_le _ _
      _ ≤ ∑ i, (κ i / (Nat.factorial i.1 : ℝ)) * H := by
        exact Finset.sum_le_sum fun i _hi ↦ hErrors i
      _ = (∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
        rw [Finset.sum_mul]
  rw [hDecomposition]
  calc
    ‖gModel + taylorRemainder + regularizerGradient + ∑ i, errors i‖ ≤
        ‖gModel‖ + ‖taylorRemainder‖ + ‖regularizerGradient‖ +
          ‖∑ i, errors i‖ := by
      calc
        ‖gModel + taylorRemainder + regularizerGradient + ∑ i, errors i‖ ≤
            ‖gModel + taylorRemainder + regularizerGradient‖ +
              ‖∑ i, errors i‖ := norm_add_le _ _
        _ ≤ (‖gModel + taylorRemainder‖ + ‖regularizerGradient‖) +
              ‖∑ i, errors i‖ := by
          gcongr
          exact norm_add_le _ _
        _ ≤ (‖gModel‖ + ‖taylorRemainder‖ + ‖regularizerGradient‖) +
              ‖∑ i, errors i‖ := by
          gcongr
          exact norm_add_le _ _
    _ ≤ c₂ * H + (Lp / (Nat.factorial p : ℝ)) * H +
          (M / (Nat.factorial p : ℝ)) * H +
          (∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
      exact add_le_add (add_le_add (add_le_add hModel hTaylor) hRegularizer) hErrorSum
    _ = (c₂ + Lp / (Nat.factorial p : ℝ) +
          M / (Nat.factorial p : ℝ) +
          ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
      ring

/--
The gradient-transfer lemma in its intended covector form and with the exact
signs arising from differentiating the inexact model.  The family is indexed by
`Fin p`: index `i` is tensor order `i + 1`, hence the denominator `i!`.

This theorem formalizes the complete finite-sum norm argument.  The Taylor
remainder estimate, the regularizer derivative estimate, and the tensor
partial-contraction estimates are explicit hypotheses rather than hidden
analytic steps.
-/
theorem covectorGradientTransfer
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (p : ℕ)
    (dfNext modelGradient regularizerGradient remainder : E →L[ℝ] ℝ)
    (errors : Fin p → E →L[ℝ] ℝ)
    (c₂ Lp M H : ℝ) (κ : Fin p → ℝ)
    (hDecomposition :
      dfNext = modelGradient - regularizerGradient - ∑ i, errors i + remainder)
    (hModel : ‖modelGradient‖ ≤ c₂ * H)
    (hRemainder : ‖remainder‖ ≤
      (Lp / (Nat.factorial p : ℝ)) * H)
    (hRegularizer : ‖regularizerGradient‖ ≤
      (M / (Nat.factorial p : ℝ)) * H)
    (hErrors : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) * H) :
    ‖dfNext‖ ≤
      (c₂ + (Lp + M) / (Nat.factorial p : ℝ) +
        ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
  have hSignedDecomposition :
      dfNext = modelGradient + remainder + (-regularizerGradient) +
        ∑ i, -(errors i) := by
    rw [hDecomposition, Finset.sum_neg_distrib]
    abel
  calc
    ‖dfNext‖ ≤
        (c₂ + Lp / (Nat.factorial p : ℝ) +
          M / (Nat.factorial p : ℝ) +
          ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
      apply gradientTransfer_of_exactDecomposition p dfNext modelGradient remainder
        (-regularizerGradient) (fun i ↦ -(errors i)) c₂ Lp M H κ
        hSignedDecomposition hModel hRemainder
      · simpa using hRegularizer
      · intro i
        simpa using hErrors i
    _ = (c₂ + (Lp + M) / (Nat.factorial p : ℝ) +
          ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * H := by
      ring

/--
At scale `H = 0`, the exact covector decomposition and all zero-scale
certificates force the true next gradient to vanish.  This proves the logical
validity of the zero-step stopping rule *when* the strengthened oracle can
supply its hypotheses; it does not prove that such an oracle is realizable.
-/
theorem zeroStep_stationary_of_covectorDecomposition
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (p : ℕ)
    (dfNext modelGradient regularizerGradient remainder : E →L[ℝ] ℝ)
    (errors : Fin p → E →L[ℝ] ℝ)
    (c₂ Lp M : ℝ) (κ : Fin p → ℝ)
    (hDecomposition :
      dfNext = modelGradient - regularizerGradient - ∑ i, errors i + remainder)
    (hModel : ‖modelGradient‖ ≤ c₂ * 0)
    (hRemainder : ‖remainder‖ ≤
      (Lp / (Nat.factorial p : ℝ)) * 0)
    (hRegularizer : ‖regularizerGradient‖ ≤
      (M / (Nat.factorial p : ℝ)) * 0)
    (hErrors : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) * 0) :
    dfNext = 0 := by
  have hTransfer := covectorGradientTransfer p dfNext modelGradient
    regularizerGradient remainder errors c₂ Lp M 0 κ hDecomposition hModel
    hRemainder hRegularizer hErrors
  have hNorm : ‖dfNext‖ = 0 := by
    apply le_antisymm
    · simpa using hTransfer
    · exact norm_nonneg _
  exact norm_eq_zero.mp hNorm

/--
A partial-contraction operator-norm bound implies the corresponding diagonal
scalar bound after evaluating the remaining slot.  This is the formal bridge
from the strengthened covector oracle to a value-oracle estimate.
-/
theorem diagonalScalarBound_of_partialContractionBound
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (partialContraction : E →L[ℝ] ℝ) (s : E) (κ H : ℝ)
    (hPartial : ‖partialContraction‖ ≤ κ * H) :
    |partialContraction s| ≤ (κ * H) * ‖s‖ := by
  rw [← Real.norm_eq_abs]
  exact (partialContraction.le_opNorm s).trans
    (mul_le_mul_of_nonneg_right hPartial (norm_nonneg s))

/--
Power-form specialization of
`diagonalScalarBound_of_partialContractionBound`: a partial contraction of
order `‖s‖^p` gives the diagonal scalar error of order `‖s‖^(p+1)`.
-/
theorem diagonalPowerBound_of_partialContractionBound
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (partialContraction : E →L[ℝ] ℝ) (s : E) (κ : ℝ) (p : ℕ)
    (hPartial : ‖partialContraction‖ ≤ κ * ‖s‖ ^ p) :
    |partialContraction s| ≤ κ * ‖s‖ ^ (p + 1) := by
  calc
    |partialContraction s| ≤ (κ * ‖s‖ ^ p) * ‖s‖ :=
      diagonalScalarBound_of_partialContractionBound
        partialContraction s κ (‖s‖ ^ p) hPartial
    _ = κ * ‖s‖ ^ (p + 1) := by
      rw [pow_succ]
      ring

/--
The complete `p = 1` gradient-transfer estimate in a real Hilbert space.

`hModelIdentity` is the differentiated affine Taylor model plus quadratic
regularizer. `hLipschitzStep` is exactly the one-step Lipschitz-gradient
estimate. Thus no Taylor theorem or differentiation rule is hidden in the
proof, while the vector decomposition itself is derived rather than assumed.
-/
theorem pOne_gradientTransfer
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (gNext gBase gApprox modelGradient s : E)
    (c₂ L M κ : ℝ)
    (hM : 0 ≤ M)
    (hModelIdentity : modelGradient = gApprox + M • s)
    (hModelBound : ‖modelGradient‖ ≤ c₂ * ‖s‖)
    (hLipschitzStep : ‖gNext - gBase‖ ≤ L * ‖s‖)
    (hOracle : ‖gApprox - gBase‖ ≤ κ * ‖s‖) :
    ‖gNext‖ ≤ (c₂ + L + M + κ) * ‖s‖ := by
  have hDecomposition :
      gNext = modelGradient + (gNext - gBase) - (gApprox - gBase) - M • s := by
    rw [hModelIdentity]
    abel
  rw [hDecomposition]
  calc
    ‖modelGradient + (gNext - gBase) - (gApprox - gBase) - M • s‖ ≤
        ‖modelGradient‖ + ‖gNext - gBase‖ + ‖gApprox - gBase‖ + ‖M • s‖ := by
      calc
        ‖modelGradient + (gNext - gBase) - (gApprox - gBase) - M • s‖ ≤
            ‖modelGradient + (gNext - gBase) - (gApprox - gBase)‖ + ‖M • s‖ :=
          norm_sub_le _ _
        _ ≤ ‖modelGradient + (gNext - gBase)‖ + ‖gApprox - gBase‖ + ‖M • s‖ := by
          gcongr
          exact norm_sub_le _ _
        _ ≤ (‖modelGradient‖ + ‖gNext - gBase‖) +
              ‖gApprox - gBase‖ + ‖M • s‖ := by
          gcongr
          exact norm_add_le _ _
    _ ≤ c₂ * ‖s‖ + L * ‖s‖ + κ * ‖s‖ + M * ‖s‖ := by
      have hRegularizerNorm : ‖M • s‖ = M * ‖s‖ := by
        simp [norm_smul, Real.norm_eq_abs, abs_of_nonneg hM]
      rw [hRegularizerNorm]
      exact add_le_add (add_le_add (add_le_add hModelBound hLipschitzStep) hOracle)
        (le_refl _)
    _ = (c₂ + L + M + κ) * ‖s‖ := by
      ring

/--
For `p = 1`, a zero accepted step satisfying all strengthened transfer
hypotheses certifies true stationarity at the next point.  The conclusion is
conditional on the zero-scale oracle and model certificates; the theorem does
not assert that an inexact oracle can realize those certificates.
-/
theorem pOne_zeroStep_stationary
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (gNext gBase gApprox modelGradient : E)
    (c₂ L M κ : ℝ)
    (hM : 0 ≤ M)
    (hModelIdentity : modelGradient = gApprox + M • (0 : E))
    (hModelBound : ‖modelGradient‖ ≤ c₂ * ‖(0 : E)‖)
    (hLipschitzStep : ‖gNext - gBase‖ ≤ L * ‖(0 : E)‖)
    (hOracle : ‖gApprox - gBase‖ ≤ κ * ‖(0 : E)‖) :
    gNext = 0 := by
  have hTransfer := pOne_gradientTransfer
    gNext gBase gApprox modelGradient (0 : E) c₂ L M κ
    hM hModelIdentity hModelBound hLipschitzStep hOracle
  have hNorm : ‖gNext‖ = 0 := by
    apply le_antisymm
    · simpa using hTransfer
    · exact norm_nonneg _
  exact norm_eq_zero.mp hNorm

end InexactTensor
