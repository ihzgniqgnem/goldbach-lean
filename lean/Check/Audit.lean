import Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c
import Conjectures.Cuts.Taskc05ea3fc074a9968e056d0a4
import Conjectures.Cuts.Task08437a2fe7b06764506b7704
import Conjectures.Cuts.Task6dd9c5671c5150dd94a2badd
import Conjectures.Cuts.Task55cbc7703cb275ccd2356327
import Conjectures.Cuts.Task812e3a374e7fafc74e4a1b4c

/-- The published theorem must have exactly the frozen statement of the desk task. -/
theorem audit_statement_b0825e6604efcdfa590e1f2c :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (10 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (15 : ℕ) → (10 : ℝ) ^ (12 : ℕ) < x1 →
      |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 ∧ (0 : ℝ) ≤ x1 :=
  Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c

theorem audit_statement_c05ea3fc074a9968e056d0a4 :
    ∀ (x1 : ℝ), (99999999999999 : ℝ) < x1 → (10 : ℝ) ^ (14 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (19 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 :=
  Conjectures.Cuts.Taskc05ea3fc074a9968e056d0a4

theorem audit_statement_08437a2fe7b06764506b7704 :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (17 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (19 : ℕ) → (0 : ℝ) < Chebyshev.psi x1 - x1 → Chebyshev.psi x1 - x1 ≤ 0.94 * √x1 :=
  Conjectures.Cuts.Task08437a2fe7b06764506b7704

theorem audit_statement_6dd9c5671c5150dd94a2badd :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (17 : ℕ) ≤ x1 → x1 ≤ (10 : ℝ) ^ (19 : ℕ) → x1 ≤ (10 : ℝ) ^ (18 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 :=
  Conjectures.Cuts.Task6dd9c5671c5150dd94a2badd

theorem audit_statement_55cbc7703cb275ccd2356327 :
    ∀ (x1 : ℝ), (5 : ℝ) * (10 : ℝ) ^ (12 : ℕ) < x1 → x1 ≤ (75 : ℝ) * (10 : ℝ) ^ (11 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 :=
  Conjectures.Cuts.Task55cbc7703cb275ccd2356327

theorem audit_statement_812e3a374e7fafc74e4a1b4c :
    ∀ (x1 : ℝ), (25 : ℝ) * (10 : ℝ) ^ (11 : ℕ) < x1 → x1 ≤ (5 : ℝ) * (10 : ℝ) ^ (12 : ℕ) → |Chebyshev.psi x1 - x1| ≤ 0.94 * √x1 :=
  Conjectures.Cuts.Task812e3a374e7fafc74e4a1b4c

#print axioms Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c
#print axioms Conjectures.Cuts.Taskc05ea3fc074a9968e056d0a4
#print axioms Conjectures.Cuts.Task08437a2fe7b06764506b7704
#print axioms Conjectures.Cuts.Task6dd9c5671c5150dd94a2badd
#print axioms Conjectures.Cuts.Task55cbc7703cb275ccd2356327
#print axioms Conjectures.Cuts.Task812e3a374e7fafc74e4a1b4c
