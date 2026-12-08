import Mathlib

/-!
# BMOR's explicit bound for primes in arithmetic progressions

This file records a specialization of the externally verified, peer-reviewed estimate in

**Michael A. Bennett, Greg Martin, Kevin O'Bryant and Andrew Rechnitzer**,
*Explicit bounds for primes in arithmetic progressions*, Illinois J. Math. 62 (2018),
427--532, Theorem 1.9 (arXiv:1802.00085).

For `1 ≤ q ≤ 10^5`, `gcd(a,q) = 1`, and `x ≤ x₂(q)`, that theorem gives
`max_{1 ≤ y ≤ x} |ψ(y;q,a) - y/φ(q)| ≤ 1.745 √x`.
For every `3 ≤ q ≤ 105` we have `10^12 ≤ x₂(q)`: the exceptional case
`q ≡ 2 (mod 4)` reduces to `q/2 ≤ 52`, while all the other cases in equation (1.18)
have cutoff at least `10^12`.  The finite sum below is exactly `ψ(x;q,a)`, with the
natural-number representatives `0 ≤ n ≤ x` in the residue class `a (mod q)`.
-/

namespace External.BMOR

/-- Theorem 1.9 of Bennett--Martin--O'Bryant--Rechnitzer, specialized to the range
`3 ≤ q ≤ 105`, `1 ≤ x ≤ 10^12`, where the published cutoff satisfies `x₂(q) ≥ 10^12`.
This externally verified result is declared as an axiom in this repository. -/
axiom bmor_psi_bound_3_105
    (q a x : ℕ) (hq_lo : 3 ≤ q) (hq_hi : q ≤ 105)
    (ha : a < q) (haq : a.Coprime q) (hx_lo : 1 ≤ x) (hx_hi : x ≤ (10 : ℕ) ^ (12 : ℕ)) :
    |∑ n ∈ Finset.range (x + (1 : ℕ)) with n % q = a % q,
      ArithmeticFunction.vonMangoldt n - (x : ℝ) / (q.totient : ℝ)| ≤
        1.745 * √(x : ℝ)

/-- The convenient weaker window bound used by the Goldbach cuts. -/
theorem bmor_psi_bound_4_sqrt_add_log
    (q a x : ℕ) (hq_lo : 3 ≤ q) (hq_hi : q ≤ 105)
    (ha : a < q) (haq : a.Coprime q) (hx_lo : 8000000000 ≤ x)
    (hx_hi : x ≤ (10 : ℕ) ^ (12 : ℕ)) :
    |∑ n ∈ Finset.range (x + (1 : ℕ)) with n % q = a % q,
      ArithmeticFunction.vonMangoldt n - (x : ℝ) / (q.totient : ℝ)| ≤
        (4 : ℝ) * √(x : ℝ) + Real.log (x : ℝ) := by
  have hx1 : 1 ≤ x := by omega
  have h := bmor_psi_bound_3_105 q a x hq_lo hq_hi ha haq hx1 hx_hi
  have hx1r : (1 : ℝ) ≤ (x : ℝ) := by exact_mod_cast hx1
  have hlog : 0 ≤ Real.log (x : ℝ) := Real.log_nonneg hx1r
  have hsqrt : 0 ≤ √(x : ℝ) := Real.sqrt_nonneg _
  nlinarith

end External.BMOR
