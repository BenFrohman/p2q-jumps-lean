/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.H3TwoAdicSharp
import P2qJumps.Conjecture3Tail
import P2qJumps.Hensel

/-!
# P2qJumps.H3TwoAdicSharpBridge

Connects `P2qJumps.H3TwoAdicSharp` to `P2qJumps.Conjecture3Tail` and `P2qJumps.Hensel`:

* `conjecture3_iff_tail8`: `Conjecture3 ↔ (H2 for p ≥ 10^6) ∧ (H3 for p ≡ 7 (mod 8))`.
* `conjecture3_iff_tail16`: `Conjecture3 ↔ (H2 for p ≥ 10^6) ∧ (H3 for p ≡ 7 (mod 16))`.
* `H3_r3V_twoAdic_ge15`: unconditional Theorem F discharging `10^6 < r` via `hensel_r_le_1e6`.
-/

namespace P2qJumps

open Nat P2qStructural

/-- **Conjecture 3 ↔ (H2 for `p ≥ 10^6`) ∧ (H3 for `p ≡ 7 (mod 8)`).** -/
theorem conjecture3_iff_tail8 :
    Conjecture3 ↔
      (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → 10 ^ 6 ≤ p →
        ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧
          (simpleCount (p ^ 2 * q + 12) = 1 ∨ simpleCount (p ^ 2 * q + 12) = 2) ∧
          ¬ ∃ r s a : ℕ, r.Prime ∧ s.Prime ∧ r ≠ s ∧ 2 ≤ a ∧ p ^ 2 * q + 12 = r ^ a * s)) ∧
      (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → p % 8 = 7 →
        ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ simpleCount (p ^ 2 * q + 12))) := by
  rw [conjecture3_iff_tail]
  constructor
  · rintro ⟨h2t, h3t⟩
    exact ⟨h2t, fun p q hp hq hpq hJ h7 => h3t p q hp hq hpq hJ (by omega)⟩
  · rintro ⟨h2t, h3t⟩
    refine ⟨h2t, fun p q hp hq hpq hJ h4 => ?_⟩
    by_cases h7 : p % 8 = 7
    · exact h3t p q hp hq hpq hJ h7
    · exact H3_of_mod8_ne7 hp hq hpq hJ h7

/-- **Conjecture 3 ↔ (H2 for `p ≥ 10^6`) ∧ (H3 for `p ≡ 7 (mod 16)`).**
Restricts the H3 residue class from `p ≡ 3 (mod 4)` (in `conjecture3_iff_tail`) all the way
to `p ≡ 7 (mod 16)`, without modifying or weakening `Conjecture3`, `H2`, or `H3`. -/
theorem conjecture3_iff_tail16 :
    Conjecture3 ↔
      (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → 10 ^ 6 ≤ p →
        ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧
          (simpleCount (p ^ 2 * q + 12) = 1 ∨ simpleCount (p ^ 2 * q + 12) = 2) ∧
          ¬ ∃ r s a : ℕ, r.Prime ∧ s.Prime ∧ r ≠ s ∧ 2 ≤ a ∧ p ^ 2 * q + 12 = r ^ a * s)) ∧
      (∀ p q : ℕ, p.Prime → q.Prime → p ≠ q → Jumps (p ^ 2 * q) → p % 16 = 7 →
        ¬ ((repPrimes (p ^ 2 * q + 12)).Nonempty ∧ 3 ≤ simpleCount (p ^ 2 * q + 12))) := by
  rw [conjecture3_iff_tail8]
  constructor
  · rintro ⟨h2t, h3t⟩
    exact ⟨h2t, fun p q hp hq hpq hJ h7 => h3t p q hp hq hpq hJ (by omega)⟩
  · rintro ⟨h2t, h3t⟩
    refine ⟨h2t, fun p q hp hq hpq hJ h8 => ?_⟩
    by_cases h16 : p % 16 = 7
    · exact h3t p q hp hq hpq hJ h16
    · exact H3_of_mod16_ne7 hp hq hpq hJ h16

/-- **Theorem F (cubic repeated-prime obstruction under H3).**
If `N = p^2 q + 12 = r^3 V` with `r` prime, `V` squarefree, `gcd(r, V) = 1`, and
`3 ≤ ω(V)`, then `15 ≤ ω(V)` and `2^{15} ∣ T(p)`. -/
theorem H3_r3V_twoAdic_ge15 {p q r V : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hV : Squarefree V) (hcop : Nat.Coprime r V)
    (hV3 : 3 ≤ V.primeFactors.card) (hN : p ^ 2 * q + 12 = r ^ 3 * V) :
    15 ≤ V.primeFactors.card ∧ (2 : ℤ) ^ 15 ∣ T p := by
  obtain ⟨hp5, -, -, -, -⟩ := preamble hp hq hpq hJ
  obtain ⟨-, hgt⟩ := omega4_constraints_of_r_pow_V hp hq hpq hJ hr hcop (by omega) hV3 hN
  have hr3N : r ^ 3 ∣ p ^ 2 * q + 12 := by rw [hN]; exact dvd_mul_right _ _
  have hrN : r ∣ p ^ 2 * q + 12 := (dvd_pow_self r (by norm_num)).trans hr3N
  have hpr : p < r := hgt r hr hrN
  have hr2L : (r : ℤ) ^ 2 ∣ L p := theoremE_v hp hq hpq hJ hr hr3N
  have hr_gt_1e6 : 10 ^ 6 < r := by
    by_contra hle
    push_neg at hle
    exact hensel_r_le_1e6 hp hr hp5 hpr hle hr2L
  exact H3_r3V_twoAdic_ge15_of_r_gt hp hq hpq hJ hr hV hcop hV3 hN hr_gt_1e6

end P2qJumps
