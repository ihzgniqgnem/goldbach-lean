import Mathlib
import External.BMOR

/-- BMOR's estimate covers the upper segment for moduli not divisible by four. -/
theorem Conjectures.Cuts.Task7aebf8488cf942446345e284 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Even x1 → ¬(4 : ℕ) ∣ x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (11 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 := by
  intro x1 x2 x3 hq_lo hq_hi _ _ ha haq hx11 hx12
  have hx8 : (8000000000 : ℕ) ≤ x3 := by
    norm_num at hx11
    omega
  exact External.BMOR.bmor_psi_bound_4_sqrt_add_log
    x1 x2 x3 hq_lo hq_hi ha haq hx8 hx12
