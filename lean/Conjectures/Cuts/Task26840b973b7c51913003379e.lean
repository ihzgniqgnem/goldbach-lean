import Mathlib
import External.BMOR

/-- The BMOR small-range estimate weakens to the upper-half window bound. -/
theorem Conjectures.Cuts.Task26840b973b7c51913003379e :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → x2 < x1 → x2.Coprime x1 → (8000000000 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → (5 : ℕ) * (10 : ℕ) ^ (11 : ℕ) ≤ x3 → |∑ x11 ∈ Finset.range (x3 + (1 : ℕ)) with x11 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x11 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 := by
  intro x1 x2 x3 hq_lo hq_hi ha haq hx8 hx12 _
  exact External.BMOR.bmor_psi_bound_4_sqrt_add_log
    x1 x2 x3 hq_lo hq_hi ha haq hx8 hx12
