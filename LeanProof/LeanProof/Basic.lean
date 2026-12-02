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

/-! ## Fixed-threshold absolute-accuracy bridges -/

/--
For a step length `t` at least the fixed threshold `ρ`, an absolute
order-`r` accuracy scale `ρ^(p-r+1)` becomes an order-`p` step scale after
the remaining `r-1` contractions.

This is the scalar power bridge used by the large-step branch of the fixed-`ρ`
algorithm.  The assumptions `1 ≤ r ≤ p` make the natural-number exponents
exactly the tensor-method exponents, rather than truncated subtraction
artifacts.
-/
theorem largeStep_fixedThreshold_powerBridge
    (p r : ℕ) (ρ t : ℝ)
    (hr : 1 ≤ r) (hrp : r ≤ p)
    (hρ : 0 ≤ ρ) (hLarge : ρ ≤ t) :
    ρ ^ (p - r + 1) * t ^ (r - 1) ≤ t ^ p := by
  have ht : 0 ≤ t := hρ.trans hLarge
  have hPower : ρ ^ (p - r + 1) ≤ t ^ (p - r + 1) :=
    pow_le_pow_left₀ hρ hLarge _
  calc
    ρ ^ (p - r + 1) * t ^ (r - 1) ≤
        t ^ (p - r + 1) * t ^ (r - 1) :=
      mul_le_mul_of_nonneg_right hPower (pow_nonneg ht _)
    _ = t ^ p := by
      rw [← pow_add]
      congr 1
      omega

/--
For a step length `t` at most the fixed threshold `ρ`, the same absolute
order-`r` accuracy scale is bounded by the common order-`p` threshold scale.
This is the scalar power bridge used by the direct-stationarity branch.
-/
theorem smallStep_fixedThreshold_powerBridge
    (p r : ℕ) (ρ t : ℝ)
    (hr : 1 ≤ r) (hrp : r ≤ p)
    (ht : 0 ≤ t) (hSmall : t ≤ ρ) :
    ρ ^ (p - r + 1) * t ^ (r - 1) ≤ ρ ^ p := by
  have hρ : 0 ≤ ρ := ht.trans hSmall
  have hPower : t ^ (r - 1) ≤ ρ ^ (r - 1) :=
    pow_le_pow_left₀ ht hSmall _
  calc
    ρ ^ (p - r + 1) * t ^ (r - 1) ≤
        ρ ^ (p - r + 1) * ρ ^ (r - 1) :=
      mul_le_mul_of_nonneg_left hPower (pow_nonneg hρ _)
    _ = ρ ^ p := by
      rw [← pow_add]
      congr 1
      omega

/--
The weighted finite-sum form of the large-step bridge.  The index
`i : Fin p` represents derivative order `r=i+1`, so `i! = (r-1)!` and
`p-i = p-r+1`.  Thus the left side is precisely the sum produced by absolute
oracle accuracies `δ_r = κ_r ρ^(p-r+1)` after partial contraction along a
step of norm `t`.
-/
theorem weightedAbsoluteErrors_largeStep
    (p : ℕ) (ρ t : ℝ) (κ : Fin p → ℝ)
    (hρ : 0 ≤ ρ) (hLarge : ρ ≤ t)
    (hκ : ∀ i, 0 ≤ κ i) :
    ∑ i, (κ i / (Nat.factorial i.1 : ℝ)) *
        (ρ ^ (p - i.1) * t ^ i.1) ≤
      (∑ i, κ i / (Nat.factorial i.1 : ℝ)) * t ^ p := by
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _hi
  have hi : i.1 + 1 ≤ p := by omega
  have hExponent : p - (i.1 + 1) + 1 = p - i.1 := by omega
  have hBridge : ρ ^ (p - i.1) * t ^ i.1 ≤ t ^ p := by
    have h := largeStep_fixedThreshold_powerBridge p (i.1 + 1) ρ t
      (Nat.succ_le_succ (Nat.zero_le _)) hi hρ hLarge
    simpa [hExponent] using h
  exact mul_le_mul_of_nonneg_left hBridge
    (div_nonneg (hκ i) (by positivity))

/--
The weighted finite-sum form of the small-step bridge.  Every absolute
derivative-error contribution is bounded by the same `ρ^p` scale, with the
exact factorial weights required by the differentiated Taylor model.
-/
theorem weightedAbsoluteErrors_smallStep
    (p : ℕ) (ρ t : ℝ) (κ : Fin p → ℝ)
    (ht : 0 ≤ t) (hSmall : t ≤ ρ)
    (hκ : ∀ i, 0 ≤ κ i) :
    ∑ i, (κ i / (Nat.factorial i.1 : ℝ)) *
        (ρ ^ (p - i.1) * t ^ i.1) ≤
      (∑ i, κ i / (Nat.factorial i.1 : ℝ)) * ρ ^ p := by
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _hi
  have hi : i.1 + 1 ≤ p := by omega
  have hExponent : p - (i.1 + 1) + 1 = p - i.1 := by omega
  have hBridge : ρ ^ (p - i.1) * t ^ i.1 ≤ ρ ^ p := by
    have h := smallStep_fixedThreshold_powerBridge p (i.1 + 1) ρ t
      (Nat.succ_le_succ (Nat.zero_le _)) hi ht hSmall
    simpa [hExponent] using h
  exact mul_le_mul_of_nonneg_left hBridge
    (div_nonneg (hκ i) (by positivity))

/--
Large-step gradient transfer for the fixed-threshold absolute oracle.

Each `errors i` is the already factorial-scaled order-`i+1` contribution in
the exact gradient decomposition.  Its absolute oracle scale is
`κ i * ρ^(p-i)` and contraction along a step of norm `t` contributes `t^i`.
When `ρ ≤ t`, Lean derives exactly the relative order-`p` hypotheses of
`gradientTransfer_of_exactDecomposition` and hence the Run 02 constant.
-/
theorem absoluteAccuracyGradientTransfer_largeStep
    {G : Type*} [NormedAddCommGroup G]
    (p : ℕ)
    (gNext gModel taylorRemainder regularizerGradient : G)
    (errors : Fin p → G)
    (c₂ Lp M ρ t : ℝ) (κ : Fin p → ℝ)
    (hρ : 0 ≤ ρ) (hLarge : ρ ≤ t)
    (hκ : ∀ i, 0 ≤ κ i)
    (hDecomposition :
      gNext = gModel + taylorRemainder + regularizerGradient + ∑ i, errors i)
    (hModel : ‖gModel‖ ≤ c₂ * t ^ p)
    (hTaylor : ‖taylorRemainder‖ ≤
      (Lp / (Nat.factorial p : ℝ)) * t ^ p)
    (hRegularizer : ‖regularizerGradient‖ ≤
      (M / (Nat.factorial p : ℝ)) * t ^ p)
    (hErrors : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) *
        (ρ ^ (p - i.1) * t ^ i.1)) :
    ‖gNext‖ ≤
      (c₂ + Lp / (Nat.factorial p : ℝ) +
        M / (Nat.factorial p : ℝ) +
        ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * t ^ p := by
  have hRelativeErrors : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) * t ^ p := by
    intro i
    have hi : i.1 + 1 ≤ p := by omega
    have hExponent : p - (i.1 + 1) + 1 = p - i.1 := by omega
    have hBridge : ρ ^ (p - i.1) * t ^ i.1 ≤ t ^ p := by
      have h := largeStep_fixedThreshold_powerBridge p (i.1 + 1) ρ t
        (Nat.succ_le_succ (Nat.zero_le _)) hi hρ hLarge
      simpa [hExponent] using h
    exact (hErrors i).trans (mul_le_mul_of_nonneg_left hBridge
      (div_nonneg (hκ i) (by positivity)))
  exact gradientTransfer_of_exactDecomposition p gNext gModel
    taylorRemainder regularizerGradient errors c₂ Lp M (t ^ p) κ
    hDecomposition hModel hTaylor hRegularizer hRelativeErrors

/--
Small-step direct-stationarity transfer for the fixed-threshold absolute
oracle.  Under `t ≤ ρ`, every model, Taylor, regularizer, and absolute oracle
term is put on the common scale `ρ^p`.  The conclusion has exactly the Run 02
constant and is the algebraic core of the accessible small-step stopping
certificate.  Analytic Taylor estimates and oracle realizability remain
explicit input hypotheses.
-/
theorem absoluteAccuracyGradientTransfer_smallStep
    {G : Type*} [NormedAddCommGroup G]
    (p : ℕ)
    (gNext gModel taylorRemainder regularizerGradient : G)
    (errors : Fin p → G)
    (c₂ Lp M ρ t : ℝ) (κ : Fin p → ℝ)
    (ht : 0 ≤ t) (hSmall : t ≤ ρ)
    (hc₂ : 0 ≤ c₂) (hLp : 0 ≤ Lp) (hM : 0 ≤ M)
    (hκ : ∀ i, 0 ≤ κ i)
    (hDecomposition :
      gNext = gModel + taylorRemainder + regularizerGradient + ∑ i, errors i)
    (hModel : ‖gModel‖ ≤ c₂ * t ^ p)
    (hTaylor : ‖taylorRemainder‖ ≤
      (Lp / (Nat.factorial p : ℝ)) * t ^ p)
    (hRegularizer : ‖regularizerGradient‖ ≤
      (M / (Nat.factorial p : ℝ)) * t ^ p)
    (hErrors : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) *
        (ρ ^ (p - i.1) * t ^ i.1)) :
    ‖gNext‖ ≤
      (c₂ + Lp / (Nat.factorial p : ℝ) +
        M / (Nat.factorial p : ℝ) +
        ∑ i, κ i / (Nat.factorial i.1 : ℝ)) * ρ ^ p := by
  have hPower : t ^ p ≤ ρ ^ p := pow_le_pow_left₀ ht hSmall _
  have hModelρ : ‖gModel‖ ≤ c₂ * ρ ^ p :=
    hModel.trans (mul_le_mul_of_nonneg_left hPower hc₂)
  have hTaylorρ : ‖taylorRemainder‖ ≤
      (Lp / (Nat.factorial p : ℝ)) * ρ ^ p :=
    hTaylor.trans (mul_le_mul_of_nonneg_left hPower
      (div_nonneg hLp (by positivity)))
  have hRegularizerρ : ‖regularizerGradient‖ ≤
      (M / (Nat.factorial p : ℝ)) * ρ ^ p :=
    hRegularizer.trans (mul_le_mul_of_nonneg_left hPower
      (div_nonneg hM (by positivity)))
  have hAbsoluteErrorsρ : ∀ i, ‖errors i‖ ≤
      (κ i / (Nat.factorial i.1 : ℝ)) * ρ ^ p := by
    intro i
    have hi : i.1 + 1 ≤ p := by omega
    have hExponent : p - (i.1 + 1) + 1 = p - i.1 := by omega
    have hBridge : ρ ^ (p - i.1) * t ^ i.1 ≤ ρ ^ p := by
      have h := smallStep_fixedThreshold_powerBridge p (i.1 + 1) ρ t
        (Nat.succ_le_succ (Nat.zero_le _)) hi ht hSmall
      simpa [hExponent] using h
    exact (hErrors i).trans (mul_le_mul_of_nonneg_left hBridge
      (div_nonneg (hκ i) (by positivity)))
  exact gradientTransfer_of_exactDecomposition p gNext gModel
    taylorRemainder regularizerGradient errors c₂ Lp M (ρ ^ p) κ
    hDecomposition hModelρ hTaylorρ hRegularizerρ hAbsoluteErrorsρ

/--
Algebraic compatibility of the two model certificates obtained from a strict
nonzero witness for the augmented subproblem
`q(u) = model(u) + c₁ * ‖u‖^(p+1)`.

The first hypothesis is exactly `q(s) < q(0)` after using `q(0)=model(0)`.
The gradient identity is the norm consequence of first-order stationarity of
`q` at that witness.  If `c₂ > (p+1)c₁`, both desired strict certificates
follow with the same step scale.  Existence of such a witness and the
differential identity are deliberately not hidden in this algebraic lemma.
-/
theorem augmentedModel_strictWitness_certificates
    (p : ℕ) (modelAtStep modelAtZero gradientNorm c₁ c₂ t : ℝ)
    (ht : 0 < t)
    (hAugmentedDecrease :
      modelAtStep + c₁ * t ^ (p + 1) < modelAtZero)
    (hGradientIdentity :
      gradientNorm = ((p + 1 : ℕ) : ℝ) * c₁ * t ^ p)
    (hCompatible : ((p + 1 : ℕ) : ℝ) * c₁ < c₂) :
    modelAtStep < modelAtZero - c₁ * t ^ (p + 1) ∧
      gradientNorm < c₂ * t ^ p := by
  constructor
  · linarith
  · rw [hGradientIdentity]
    exact mul_lt_mul_of_pos_right hCompatible (pow_pos ht p)

/-! ## Rounded-gradient inner-solver estimates -/

/--
The Hilbert-space algebra behind the rounded-gradient decrease estimate.

`hDescent` is the usual descent-lemma bound for the step `-h v`.  If
`h * L ≤ 1`, replacing the quadratic term by `h / 2 * ‖v‖²` and using the
polarization identity yields the exact error-sensitive estimate used by the
Run 04 inner solver.  All differentiability and local-Lipschitz arguments are
kept outside this algebraic lemma.
-/
theorem approximateGradient_descent_decrease
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (qNext qCurrent h L : ℝ) (g v : E)
    (hh : 0 ≤ h) (hhL : h * L ≤ 1)
    (hDescent :
      qNext ≤ qCurrent - h * inner ℝ g v +
        (L * h ^ 2 / 2) * ‖v‖ ^ 2) :
    qNext ≤ qCurrent - h / 2 * (‖g‖ ^ 2 - ‖v - g‖ ^ 2) := by
  have hCoefficient : L * h ^ 2 / 2 ≤ h / 2 := by
    have hProduct : 0 ≤ h * (1 - h * L) :=
      mul_nonneg hh (sub_nonneg.mpr hhL)
    nlinarith
  have hQuadratic :
      (L * h ^ 2 / 2) * ‖v‖ ^ 2 ≤ (h / 2) * ‖v‖ ^ 2 :=
    mul_le_mul_of_nonneg_right hCoefficient (sq_nonneg ‖v‖)
  have hPolarization :
      2 * inner ℝ g v - ‖v‖ ^ 2 = ‖g‖ ^ 2 - ‖v - g‖ ^ 2 := by
    simp only [← real_inner_self_eq_norm_sq, inner_sub_left, inner_sub_right,
      real_inner_comm]
    ring
  calc
    qNext ≤ qCurrent - h * inner ℝ g v +
        (L * h ^ 2 / 2) * ‖v‖ ^ 2 := hDescent
    _ ≤ qCurrent - h * inner ℝ g v + (h / 2) * ‖v‖ ^ 2 := by
      gcongr
    _ = qCurrent - h / 2 * (‖g‖ ^ 2 - ‖v - g‖ ^ 2) := by
      rw [← hPolarization]
      ring

/--
Failure of the rounded-gradient stopping test forces a fixed amount of
decrease.  In the intended application `gNorm = ‖Dq(s)‖`,
`eNorm = ‖v-Dq(s)‖`, and `vNorm = ‖v‖`.  The theorem exposes exactly the
triangle-inequality input, so it contains no hidden analytic assumption.
-/
theorem failedApproxGradientTest_fixedDecrease
    (qNext qCurrent h τ gNorm eNorm vNorm : ℝ)
    (hh : 0 < h) (hτ : 0 < τ)
    (hg : 0 ≤ gNorm) (he : 0 ≤ eNorm)
    (hFailed : 3 * τ / 4 < vNorm)
    (hTriangle : vNorm ≤ gNorm + eNorm)
    (hError : eNorm ≤ τ / 4)
    (hDecrease :
      qNext ≤ qCurrent - h / 2 * (gNorm ^ 2 - eNorm ^ 2)) :
    qNext < qCurrent - 3 * h * τ ^ 2 / 32 := by
  have hGradient : τ / 2 < gNorm := by
    linarith
  have hSquareGap : 3 * τ ^ 2 / 16 < gNorm ^ 2 - eNorm ^ 2 := by
    nlinarith
  have hScaled := mul_lt_mul_of_pos_left hSquareGap hh
  nlinarith

/--
A small approximate gradient cannot occur too close to the origin when the
initial gradient is separated from zero.  This is the scalar core of the
Run 04 lower bound `‖s‖ > b/(2L)`.
-/
theorem stepNorm_lowerBound_of_gradientSeparation
    (initialNorm finalNorm L t b : ℝ)
    (hL : 0 < L)
    (hInitial : b < initialNorm)
    (hFinal : finalNorm ≤ b / 2)
    (hLipschitz : initialNorm ≤ finalNorm + L * t) :
    b / (2 * L) < t := by
  have hScaled : b / 2 < L * t := by
    linarith
  have hTwoL : 0 < 2 * L := mul_pos (by norm_num) hL
  exact (div_lt_iff₀ hTwoL).2 (by nlinarith)

/--
Absolute approximate-stationarity becomes the strict relative FRTM gradient
certificate once the step is separated from zero.  Here
`β = c₂ - (p+1)c₁`; the factor `1/2` leaves the strict margin.
-/
theorem absoluteToRelative_gradientCertificate
    (p : ℕ)
    (modelGradient augmentedGradient c₁ c₂ β τ ell t : ℝ)
    (hβ : 0 < β)
    (hell : 0 < ell) (hsep : ell < t)
    (hCompatibility : β = c₂ - ((p + 1 : ℕ) : ℝ) * c₁)
    (hAugmented : augmentedGradient ≤ τ)
    (hTolerance : τ ≤ β * ell ^ p / 2)
    (hTransfer :
      modelGradient ≤ augmentedGradient +
        ((p + 1 : ℕ) : ℝ) * c₁ * t ^ p) :
    modelGradient < c₂ * t ^ p := by
  have ht : 0 < t := hell.trans hsep
  have hPower : ell ^ p ≤ t ^ p :=
    pow_le_pow_left₀ hell.le hsep.le p
  have hToleranceAtStep : τ ≤ β * t ^ p / 2 := by
    calc
      τ ≤ β * ell ^ p / 2 := hTolerance
      _ ≤ β * t ^ p / 2 := by
        exact div_le_div_of_nonneg_right
          (mul_le_mul_of_nonneg_left hPower hβ.le) (by norm_num)
  have hPositiveMargin : 0 < β * t ^ p / 2 := by
    positivity
  calc
    modelGradient ≤ augmentedGradient +
        ((p + 1 : ℕ) : ℝ) * c₁ * t ^ p := hTransfer
    _ ≤ τ + ((p + 1 : ℕ) : ℝ) * c₁ * t ^ p := by
      gcongr
    _ ≤ β * t ^ p / 2 + ((p + 1 : ℕ) : ℝ) * c₁ * t ^ p := by
      gcongr
    _ < c₂ * t ^ p := by
      rw [hCompatibility]
      nlinarith

/--
Finite telescoping count for a strict descent sequence with lower bound
`-D`.  If `N` failed tests each decrease the model by more than `d`, then
`N < D/d`.  Substituting `d = 3hτ²/32` gives the Run 04 failed-test bound;
one additional test accounts for the successful stopping test.
-/
theorem strictDescent_failureCount
    (q : ℕ → ℝ) (N : ℕ) (D d : ℝ)
    (hd : 0 < d)
    (hInitial : q 0 < 0)
    (hLower : ∀ k, k ≤ N → -D ≤ q k)
    (hDecrease : ∀ k, k < N → q (k + 1) < q k - d) :
    (N : ℝ) < D / d := by
  have hTelescoping : ∀ k, k ≤ N → q k < -(k : ℝ) * d := by
    intro k hk
    induction k with
    | zero => simpa using hInitial
    | succ k ih =>
        have hkN : k < N := Nat.lt_of_succ_le hk
        calc
          q (k + 1) < q k - d := hDecrease k hkN
          _ < (-(k : ℝ) * d) - d := sub_lt_sub_right (ih (Nat.le_of_lt hkN)) d
          _ = -((k + 1 : ℕ) : ℝ) * d := by
            push_cast
            ring
  have hFinalUpper := hTelescoping N le_rfl
  have hFinalLower := hLower N le_rfl
  apply (lt_div_iff₀ hd).2
  nlinarith

/--
Natural-number test-count form of `strictDescent_failureCount`.  `N` is the
number of failed tests, so `N+1` includes the final successful test.  With
`d = 3hτ²/32`, this is exactly
`N+1 ≤ floor (32D/(3hτ²)) + 1` after elementary field normalization.
-/
theorem strictDescent_testCount
    (q : ℕ → ℝ) (N : ℕ) (D d : ℝ)
    (hd : 0 < d)
    (hInitial : q 0 < 0)
    (hLower : ∀ k, k ≤ N → -D ≤ q k)
    (hDecrease : ∀ k, k < N → q (k + 1) < q k - d) :
    N + 1 ≤ Nat.floor (D / d) + 1 := by
  have hCount := strictDescent_failureCount q N D d hd hInitial hLower hDecrease
  exact Nat.add_le_add_right (Nat.le_floor hCount.le) 1

/-! ## Fixed-dyadic rounding and rational-growth kernels -/

/--
The two error budgets used by the Run 05 fixed-dyadic update fit inside the
Run 04 total error budget.  `gradientError` is the error in the computed
gradient, while `stateError / h` is the effective gradient error introduced
by rounding the updated state.
-/
theorem combinedGradientState_errorBudget
    (gradientError stateError h τ : ℝ)
    (hh : 0 < h)
    (hGradient : gradientError ≤ τ / 8)
    (hState : stateError ≤ h * τ / 8) :
    gradientError + stateError / h ≤ τ / 4 := by
  have hStateScaled : stateError / h ≤ τ / 8 := by
    apply (div_le_iff₀ hh).2
    nlinarith
  linarith

/--
Failure of the Run 05 fixed-dyadic stopping test gives the exact decrease
constant `21/128`.  The approximation error controlling the test is only
`τ/8`; the effective update error also includes state rounding and is at most
`τ/4`.  Keeping these as separate hypotheses mirrors the paper proof and
prevents the stronger gradient separation from being inferred from the wrong
error budget.
-/
theorem failedDyadicGradientTest_fixedDecrease
    (qNext qCurrent h τ gNorm approximationError effectiveError vNorm : ℝ)
    (hh : 0 < h) (hτ : 0 < τ)
    (hg : 0 ≤ gNorm)
    (_hApproxNonneg : 0 ≤ approximationError)
    (hEffectiveNonneg : 0 ≤ effectiveError)
    (hFailed : 3 * τ / 4 < vNorm)
    (hTriangle : vNorm ≤ gNorm + approximationError)
    (hApproximation : approximationError ≤ τ / 8)
    (hEffective : effectiveError ≤ τ / 4)
    (hDecrease :
      qNext ≤ qCurrent - h / 2 * (gNorm ^ 2 - effectiveError ^ 2)) :
    qNext < qCurrent - 21 * h * τ ^ 2 / 128 := by
  have hGradient : 5 * τ / 8 < gNorm := by
    linarith
  have hSquareGap :
      21 * τ ^ 2 / 64 < gNorm ^ 2 - effectiveError ^ 2 := by
    nlinarith
  have hScaled := mul_lt_mul_of_pos_left hSquareGap hh
  nlinarith

/--
A rational initial coordinate plus any finite sum of increments on one fixed
dyadic grid has a common denominator `B * 2^t`, independent of the number of
increments.  The integer numerator may grow, but the denominator exponent
does not accumulate across outer iterations.
-/
theorem fixedDyadic_outerSum
    {ι : Type*} (s : Finset ι) (A B : ℤ) (z : ι → ℤ) (t : ℕ)
    (hB : B ≠ 0) :
    (A : ℚ) / (B : ℚ) + (∑ i ∈ s, (z i : ℚ) / (2 : ℚ) ^ t) =
      ((A : ℚ) * (2 : ℚ) ^ t +
        (B : ℚ) * (∑ i ∈ s, (z i : ℚ))) /
        ((B : ℚ) * (2 : ℚ) ^ t) := by
  have hBq : (B : ℚ) ≠ 0 := by
    exact_mod_cast hB
  have hTwoPow : (2 : ℚ) ^ t ≠ 0 := by
    positivity
  rw [← Finset.sum_div]
  field_simp [hBq, hTwoPow]

/--
Closed form for the denominator-exponent recurrence in the Run 05 quartic
example.  The paper indexes the first exact update by `j = 1`, hence the
exponent is `5 * 3^(j-1) - 1`.
-/
theorem cubicDenominatorExponent_closedForm
    (k : ℕ → ℤ)
    (hOne : k 1 = 4)
    (hRecurrence : ∀ j, 1 ≤ j → k (j + 1) = 3 * k j + 2) :
    ∀ j, 1 ≤ j → k j = 5 * (3 : ℤ) ^ (j - 1) - 1 := by
  intro j hj
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hj
  induction m with
  | zero => simpa using hOne
  | succ m ih =>
      have ih' := ih (by omega)
      rw [show 1 + m - 1 = m by omega] at ih'
      rw [show 1 + (m + 1) - 1 = m + 1 by omega]
      rw [show 1 + (m + 1) = (1 + m) + 1 by omega]
      rw [hRecurrence (1 + m) (by omega)]
      rw [ih', pow_succ]
      ring

end InexactTensor
