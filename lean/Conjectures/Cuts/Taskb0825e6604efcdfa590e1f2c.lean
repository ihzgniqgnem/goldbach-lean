import Mathlib
import External.Buethe

/-!
# L-goldbach-cut-b0825e6604efcdfa590e1f2c

The two-sided Chebyshev error bound on `10^10 ≤ x ≤ 10^15`, restricted to `10^12 < x`.

This is a corollary of Büthe's explicit estimate `External.Buethe.buthe_psi_bound`, which
applies because `11 < x ≤ 10^19` throughout the range.
-/

theorem Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (10 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (15 : ℕ) → (10 : ℝ) ^ (12 : ℕ) < x1 →
      |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 ∧ (0 : ℝ) ≤ x1 := by
  intro x1 h₁ h₂ h₃
  -- Büthe's theorem needs `11 < x1`; this follows from `10^10 ≤ x1`.
  have h₁₁ : (11 : ℝ) < x1 := by
    have h : (11 : ℕ) < (10 : ℕ) ^ (10 : ℕ) := by norm_num
    have h' : (11 : ℝ) < ((10 : ℕ) ^ (10 : ℕ) : ℝ) := by exact_mod_cast h
    have hpow : ((10 : ℕ) ^ (10 : ℕ) : ℝ) = (10 : ℝ) ^ (10 : ℕ) := by
      norm_num [Nat.cast_pow]
    rw [hpow] at h'
    linarith
  -- Büthe's theorem needs `x1 ≤ 10^19`; this follows from `x1 ≤ 10^15`.
  have h₁₉ : x1 ≤ (10 : ℝ) ^ (19 : ℕ) := by
    have h : (10 : ℕ) ^ (15 : ℕ) ≤ (10 : ℕ) ^ (19 : ℕ) := by norm_num
    have h' : ((10 : ℕ) ^ (15 : ℕ) : ℝ) ≤ ((10 : ℕ) ^ (19 : ℕ) : ℝ) := by exact_mod_cast h
    have hpow₁ : ((10 : ℕ) ^ (15 : ℕ) : ℝ) = (10 : ℝ) ^ (15 : ℕ) := by
      norm_num [Nat.cast_pow]
    have hpow₂ : ((10 : ℕ) ^ (19 : ℕ) : ℝ) = (10 : ℝ) ^ (19 : ℕ) := by
      norm_num [Nat.cast_pow]
    rw [hpow₁, hpow₂] at h'
    linarith
  refine ⟨External.Buethe.buthe_psi_bound x1 h₁₁ h₁₉, ?_⟩
  have hpos : (0 : ℝ) ≤ (10 : ℝ) ^ (10 : ℕ) := by positivity
  linarith
