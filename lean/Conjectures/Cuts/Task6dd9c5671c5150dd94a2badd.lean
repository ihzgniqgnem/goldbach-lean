import Mathlib
import External.Buethe

/-- Büthe's explicit bound applies directly on this interval. -/
theorem Conjectures.Cuts.Task6dd9c5671c5150dd94a2badd :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (17 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (19 : ℕ) → x1 ≤ (10 : ℝ) ^ (18 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 := by
  intro x1 h17 h19 _
  apply External.Buethe.buthe_psi_bound x1
  · norm_num at h17
    linarith
  · exact h19
