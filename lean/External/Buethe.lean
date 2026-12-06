import Mathlib

/-!
# Büthe's explicit bound for the Chebyshev function `ψ`

This file records, as an axiom, the following externally verified published theorem.

**Jan Büthe**, *An analytic method for bounding ψ(x)*, Mathematics of Computation 85 (2016),
no. 299, 1995–2010 (arXiv:1511.02032).  Theorem 1.1:

> For every real `t` with `11 < t ≤ 10^19`,
> `|ψ(t) - t| ≤ 0.94 * √t`.

The result is computational, has been peer reviewed, and has been independently checked.  It is
taken as an axiom here so that lemmas on the Goldbach research desk can be derived from it in
Lean without reproducing the numerical verification.
-/

namespace External.Buethe

/-- Büthe's explicit estimate for the Chebyshev function `ψ`: for `11 < t ≤ 10^19`,
`|ψ(t) - t| ≤ 0.94 * √t`.  This is an externally verified published theorem; it is declared as
an axiom in this repository. -/
axiom buthe_psi_bound (t : ℝ) (h_lo : 11 < t) (h_hi : t ≤ (10 : ℝ) ^ (19 : ℕ)) :
    |Chebyshev.psi t - t| ≤ 0.94 * √t

end External.Buethe
