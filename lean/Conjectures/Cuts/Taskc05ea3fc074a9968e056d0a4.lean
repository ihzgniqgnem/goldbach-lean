import Mathlib
import External.Buethe

/-- Büthe's explicit bound applies throughout this upper band. -/
theorem Conjectures.Cuts.Taskc05ea3fc074a9968e056d0a4 :
    ∀ (x1 : ℝ), (99999999999999 : ℝ) < x1 → (10 : ℝ) ^ (14 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (19 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 := by
  intro x1 _ h14 h19
  apply External.Buethe.buthe_psi_bound x1
  · norm_num at h14
    linarith
  · exact h19
