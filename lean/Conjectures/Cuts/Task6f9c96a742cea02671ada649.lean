import Mathlib
import External.BMOR

/-- The original BMOR constant gives a four-square-root bound for prime moduli. -/
theorem Conjectures.Cuts.Task6f9c96a742cea02671ada649 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (52 : ℕ) → Odd x1 → Nat.Prime x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → (10 : ℕ) ^ (11 : ℕ) < x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x13 ∈ Finset.range (x3 + (1 : ℕ)) with x13 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x13 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 := by
  intro x1 x2 x3 hq_lo hq_hi _ _ ha haq hx10 _ hx12
  have hq_hi' : x1 ≤ (105 : ℕ) := by omega
  have hx1 : (1 : ℕ) ≤ x3 := by
    norm_num at hx10
    omega
  have h := External.BMOR.bmor_psi_bound_3_105
    x1 x2 x3 hq_lo hq_hi' ha haq hx1 hx12
  have hsqrt : (0 : ℝ) ≤ √(x3 : ℝ) := Real.sqrt_nonneg _
  nlinarith
