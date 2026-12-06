import Mathlib
import External.Buethe

/-- The interval lies strictly above eleven and below Büthe's upper cutoff. -/
theorem Conjectures.Cuts.Task812e3a374e7fafc74e4a1b4c :
    ∀ (x1 : ℝ), (25 : ℝ) * (10 : ℝ) ^ (11 : ℕ) < x1 → x1 ≤ (5 : ℝ) * (10 : ℝ) ^ (12 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 := by
  intro x1 hlo hhi
  apply External.Buethe.buthe_psi_bound x1
  · norm_num at hlo
    linarith
  · norm_num at hhi ⊢
    linarith
