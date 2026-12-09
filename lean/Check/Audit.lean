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
import Conjectures.Cuts.Task2151d33a3e5e4c787ae85cb5
import Conjectures.Cuts.Task9c9f2f882b71191f050e3723
import Conjectures.Cuts.Task3b988bfb9a3e2806b0548bb9
import Conjectures.Cuts.Taska31d1c027f364c492c7a3a4d
import Conjectures.Cuts.Task3674f293583dfaa8c9385057
import Conjectures.Cuts.Task7fbdc3938a58cfd88786cdc4
import Conjectures.Cuts.Task7aebf8488cf942446345e284
import Conjectures.Cuts.Task6f9c96a742cea02671ada649
import Conjectures.Cuts.Task2ad0eab4fc1ead57a1ac07f4
import Conjectures.Cuts.Taskc83fcd7a65be97e2bbaf87e7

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

theorem audit_statement_2151d33a3e5e4c787ae85cb5 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → x3 ≤ (100000000000 : ℕ) → |∑ x11 ∈ Finset.range (x3 + (1 : ℕ)) with x11 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x11 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task2151d33a3e5e4c787ae85cb5

theorem audit_statement_9c9f2f882b71191f050e3723 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Odd x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → (100000000000 : ℕ) < x3 → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task9c9f2f882b71191f050e3723

theorem audit_statement_3b988bfb9a3e2806b0548bb9 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Odd x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → x3 ≤ (100000000000 : ℕ) → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task3b988bfb9a3e2806b0548bb9

theorem audit_statement_a31d1c027f364c492c7a3a4d :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Odd x1 → Nat.Prime x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → x3 ≤ (10 : ℕ) ^ (11 : ℕ) → |∑ x13 ∈ Finset.range (x3 + (1 : ℕ)) with x13 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x13 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Taska31d1c027f364c492c7a3a4d

theorem audit_statement_3674f293583dfaa8c9385057 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Odd x1 → Nat.Prime x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task3674f293583dfaa8c9385057

theorem audit_statement_7fbdc3938a58cfd88786cdc4 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Odd x1 → ¬Nat.Prime x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task7fbdc3938a58cfd88786cdc4

theorem audit_statement_7aebf8488cf942446345e284 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Even x1 → ¬(4 : ℕ) ∣ x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (11 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Task7aebf8488cf942446345e284

theorem audit_statement_6f9c96a742cea02671ada649 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (52 : ℕ) → Odd x1 → Nat.Prime x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → (10 : ℕ) ^ (11 : ℕ) < x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x13 ∈ Finset.range (x3 + (1 : ℕ)) with x13 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x13 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 :=
  Conjectures.Cuts.Task6f9c96a742cea02671ada649

theorem audit_statement_2ad0eab4fc1ead57a1ac07f4 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (52 : ℕ) → Odd x1 → ¬Nat.Prime x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (10 : ℕ) ≤ x3 → (10 : ℕ) ^ (11 : ℕ) < x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x13 ∈ Finset.range (x3 + (1 : ℕ)) with x13 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x13 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 :=
  Conjectures.Cuts.Task2ad0eab4fc1ead57a1ac07f4

theorem audit_statement_c83fcd7a65be97e2bbaf87e7 :
    ∀ (x1 x2 x3 : ℕ), (3 : ℕ) ≤ x1 → x1 ≤ (105 : ℕ) → Even x1 → (4 : ℕ) ∣ x1 → x2 < x1 → x2.Coprime x1 → (10 : ℕ) ^ (11 : ℕ) ≤ x3 → x3 ≤ (10 : ℕ) ^ (12 : ℕ) → |∑ x12 ∈ Finset.range (x3 + (1 : ℕ)) with x12 % x1 = x2 % x1, ArithmeticFunction.vonMangoldt x12 - ↑x3 / ↑x1.totient| ≤ (4 : ℝ) * √↑x3 + Real.log ↑x3 :=
  Conjectures.Cuts.Taskc83fcd7a65be97e2bbaf87e7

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
#print axioms Conjectures.Cuts.Task2151d33a3e5e4c787ae85cb5
#print axioms Conjectures.Cuts.Task9c9f2f882b71191f050e3723
#print axioms Conjectures.Cuts.Task3b988bfb9a3e2806b0548bb9
#print axioms Conjectures.Cuts.Taska31d1c027f364c492c7a3a4d
#print axioms Conjectures.Cuts.Task3674f293583dfaa8c9385057
#print axioms Conjectures.Cuts.Task7fbdc3938a58cfd88786cdc4
#print axioms Conjectures.Cuts.Task7aebf8488cf942446345e284
#print axioms Conjectures.Cuts.Task6f9c96a742cea02671ada649
#print axioms Conjectures.Cuts.Task2ad0eab4fc1ead57a1ac07f4
#print axioms Conjectures.Cuts.Taskc83fcd7a65be97e2bbaf87e7
