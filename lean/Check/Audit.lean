import Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c
import Conjectures.Cuts.Taskc05ea3fc074a9968e056d0a4
import Conjectures.Cuts.Task08437a2fe7b06764506b7704
import Conjectures.Cuts.Task6dd9c5671c5150dd94a2badd
import Conjectures.Cuts.Task55cbc7703cb275ccd2356327
import Conjectures.Cuts.Task812e3a374e7fafc74e4a1b4c
import Conjectures.Cuts.Task26840b973b7c51913003379e
import Conjectures.Cuts.Task9b9154c5f9898ffb2a0bcc2e
import Conjectures.Cuts.Task8030a3c624ef513b4b697704
import Conjectures.Cuts.Task64cebb2d287231209660deaf
import Conjectures.Cuts.Task16ec3bc8cc0ddc2407f91184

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

theorem audit_statement_26840b973b7c51913003379e :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → x2 < x1 → x2.Coprime x1 → (8000000000 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → (5 : ℕ) * (10 : ℕ) ^ (11 : ℕ) ≤ x3 → |∑ x11 ∈ Finset.range (x3 + (1 : ℕ)) with x11 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x11 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task26840b973b7c51913003379e

theorem audit_statement_9b9154c5f9898ffb2a0bcc2e :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → x2 < x1 → x2.Coprime x1 → (8000000000 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → x3 ≤ (5 : ℕ) * (10 : ℕ) ^ (11 : ℕ) → |∑ x11 ∈ Finset.range (x3 + (1 : ℕ)) with x11 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x11 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task9b9154c5f9898ffb2a0bcc2e

theorem audit_statement_8030a3c624ef513b4b697704 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → (100000000000 : ℕ) < x3 → |∑ x11 ∈ Finset.range (x3 + (1 : ℕ)) with x11 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x11 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task8030a3c624ef513b4b697704

theorem audit_statement_64cebb2d287231209660deaf :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Odd x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → (10 : ℕ) ^ (11 : ℕ) < x3 → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task64cebb2d287231209660deaf

theorem audit_statement_16ec3bc8cc0ddc2407f91184 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Even x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → (10 : ℕ) ^ (11 : ℕ) < x3 → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task16ec3bc8cc0ddc2407f91184

#print axioms Conjectures.Cuts.Taskb0825e6604efcdfa590e1f2c
#print axioms Conjectures.Cuts.Taskc05ea3fc074a9968e056d0a4
#print axioms Conjectures.Cuts.Task08437a2fe7b06764506b7704
#print axioms Conjectures.Cuts.Task6dd9c5671c5150dd94a2badd
#print axioms Conjectures.Cuts.Task55cbc7703cb275ccd2356327
#print axioms Conjectures.Cuts.Task812e3a374e7fafc74e4a1b4c
#print axioms Conjectures.Cuts.Task26840b973b7c51913003379e
#print axioms Conjectures.Cuts.Task9b9154c5f9898ffb2a0bcc2e
#print axioms Conjectures.Cuts.Task8030a3c624ef513b4b697704
#print axioms Conjectures.Cuts.Task64cebb2d287231209660deaf
#print axioms Conjectures.Cuts.Task16ec3bc8cc0ddc2407f91184
