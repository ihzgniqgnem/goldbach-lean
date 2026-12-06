import Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c

/-- The published theorem must have exactly the frozen statement of the desk task. -/
theorem audit_statement :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (10 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (15 : ℕ) → (10 : ℝ) ^ (12 : ℕ) < x1 →
      |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 ∧ (0 : ℝ) ≤ x1 :=
  Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c

#print axioms Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c
