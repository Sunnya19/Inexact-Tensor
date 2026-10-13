/-
Copyright (c) 2026 Inexact Tensor contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Inexact Tensor contributors
-/
import Mathlib

/-!
# Algebraic lemmas for the inexact tensor method

This file isolates the real-algebra estimates used in the first research cycle.
-/

namespace InexactTensor

open Filter Topology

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

end InexactTensor
