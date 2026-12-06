import Mathlib
import External.Buethe

/-- The positive part of the error is bounded by Büthe's two-sided estimate. -/
theorem Conjectures.Cuts.Task08437a2fe7b06764506b7704 :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (17 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (19 : ℕ) → (0 : ℝ) < Chebyshev.psi x1 - x1 → Chebyshev.psi x1 - x1 ≤ 0.94 * √x1 := by
  intro x1 h17 h19 _
  have h11 : (11 : ℝ) < x1 := by
    norm_num at h17
    linarith
  exact (abs_le.mp (External.Buethe.buthe_psi_bound x1 h11 h19)).2
