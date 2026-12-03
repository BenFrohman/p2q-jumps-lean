/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import P2qJumps.H2Reduction
import P2qJumps.TheoremsBE
import P2qJumps.TheoremA
import P2qJumps.ClosedLedger
import P2qJumps.R3ST

/-!
# P2qJumps.TheoremE

Theorem E, split by the number of repeated primes of `N = p^2 q + 12` in the H2 range
`j(N) ∈ {1, 2}`.

* **Single repeated prime (proved).** `theorem_E_single_rep`: under both jumps, `N ≠ r^a V`
  for a prime `r`, `a ≥ 2`, and a squarefree `V` prime to `r` with `1 ≤ ω(V) ≤ 2`.
  `theorem_E_single_rep'` states the same with `|R(N)| = 1` and `j(N) ∈ {1, 2}`.
  Also exposed: `a_ge_four_impossible` (E(i), used in the proof) and
  `cubic_lock_of_r3_dvd` (E(v), `r^3 ∣ N ⇒ r^2 ∣ L(p)`).
* **Two repeated primes: constraints proved, emptiness open.** `theorem_E_double_rep` and
  `double_rep_excess_bound` are proved constraints; `theorem_E_exponent_decomposition` wraps
  `theoremE_shapes`. Emptiness is open: `TheoremETwoRep`, the conjunction of the open shapes
  `R2S2TEmpty` (`r^2 s^2 t`) and `R2S2TUEmpty` (`r^2 s^2 t u`). It is not proved here.
  `H2_of_theoremETwoRep` only records that it implies H2.

The case `j(N) ≥ 3` (H3) is not treated here.
-/

namespace P2qJumps

open Nat

/-- **Theorem E(i), exponent form.** Under both jumps no prime appears in `N` with exponent
`a ≥ 4`. -/
theorem a_ge_four_impossible {p q r a : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (ha : 4 ≤ a) : ¬ r ^ a ∣ p ^ 2 * q + 12 :=
  fun h => theoremE_i hp hq hpq hJ hr ((pow_dvd_pow r ha).trans h)

/-- **Theorem E(v), the cubic lock.** Under both jumps, `r^3 ∣ N` forces
`r^2 ∣ L(p) = p^3 - p^2 - 12`. -/
theorem cubic_lock_of_r3_dvd {p q r : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (h3 : r ^ 3 ∣ p ^ 2 * q + 12) :
    (r : ℤ) ^ 2 ∣ (p : ℤ) ^ 3 - p ^ 2 - 12 :=
  theoremE_v hp hq hpq hJ hr h3

private lemma sqfree_eq_prime {V : ℕ} (hV : Squarefree V) (h1 : V.primeFactors.card = 1) :
    ∃ s, s.Prime ∧ V = s := by
  obtain ⟨s, hs⟩ := Finset.card_eq_one.1 h1
  have hsm : s ∈ V.primeFactors := by rw [hs]; simp
  exact ⟨s, Nat.prime_of_mem_primeFactors hsm,
    by rw [← Nat.prod_primeFactors_of_squarefree hV, hs, Finset.prod_singleton]⟩

private lemma sqfree_eq_mul {V : ℕ} (hV : Squarefree V) (h2 : V.primeFactors.card = 2) :
    ∃ s t, s.Prime ∧ t.Prime ∧ s ≠ t ∧ V = s * t := by
  obtain ⟨s, t, hst, he⟩ := Finset.card_eq_two.1 h2
  have hs : s ∈ V.primeFactors := by rw [he]; simp
  have ht : t ∈ V.primeFactors := by rw [he]; simp
  refine ⟨s, t, Nat.prime_of_mem_primeFactors hs, Nat.prime_of_mem_primeFactors ht, hst, ?_⟩
  rw [← Nat.prod_primeFactors_of_squarefree hV, he, Finset.prod_pair hst]

private lemma ne_of_coprime {x V t : ℕ} (hx : x.Prime) (hcop : Nat.Coprime x V) (ht : t ∣ V) :
    x ≠ t := fun h => by
  subst h; exact (Nat.Prime.coprime_iff_not_dvd hx).1 hcop ht

/-- **Theorem E, single-repeated-prime branch (H2 range).** Under both jumps,
`N = p^2 q + 12` is not `r^a V` with `r` prime, `a ≥ 2`, `V` squarefree and prime to `r`,
and `1 ≤ ω(V) ≤ 2`. -/
theorem theorem_E_single_rep {p q r V a : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hr : r.Prime) (hV : Squarefree V) (hrV : Nat.Coprime r V)
    (ha : 2 ≤ a) (h1 : 1 ≤ V.primeFactors.card) (h2 : V.primeFactors.card ≤ 2) :
    p ^ 2 * q + 12 ≠ r ^ a * V := by
  intro hN
  by_cases h4 : 4 ≤ a
  · exact a_ge_four_impossible hp hq hpq hJ hr h4 (hN ▸ dvd_mul_right _ _)
  rcases (show V.primeFactors.card = 1 ∨ V.primeFactors.card = 2 by omega) with hc | hc
  · obtain ⟨s, hs, rfl⟩ := sqfree_eq_prime hV hc
    exact N_ne_ras hp hq hr hs hpq (ne_of_coprime hr hrV dvd_rfl) ha hJ hN
  · obtain ⟨s, t, hs, ht, hst, rfl⟩ := sqfree_eq_mul hV hc
    have hrs := ne_of_coprime hr hrV (dvd_mul_right s t)
    have hrt := ne_of_coprime hr hrV (dvd_mul_left t s)
    rw [← mul_assoc] at hN
    rcases (show a = 2 ∨ a = 3 by omega) with rfl | rfl
    · exact N_ne_r2st hp hq hpq hJ hr hs ht hrs hrt hst hN
    · exact r3st_empty hp hq hr hs ht hpq hrs hrt hst hJ hN

/-- A prime whose square divides `N ≠ 0` lies in `repPrimes N`. -/
private lemma mem_repPrimes {N r : ℕ} (hN : N ≠ 0) (hr : r.Prime) (h : r ^ 2 ∣ N) :
    r ∈ repPrimes N :=
  Finset.mem_filter.2 ⟨Nat.mem_primeFactors.2 ⟨hr, (dvd_pow_self r two_ne_zero).trans h, hN⟩,
    (hr.pow_dvd_iff_le_factorization hN).1 h⟩

/-- **Theorem E, single-repeated-prime branch, counting form.** Under both jumps there is no
solution with exactly one repeated prime (`|R(N)| = 1`) and `j(N) ∈ {1, 2}`. -/
theorem theorem_E_single_rep' {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) :
    ¬ ((repPrimes (p ^ 2 * q + 12)).card = 1 ∧
      (simpleCount (p ^ 2 * q + 12) = 1 ∨ simpleCount (p ^ 2 * q + 12) = 2)) := by
  rintro ⟨hR1, hj⟩
  set N := p ^ 2 * q + 12 with hNdef
  have hN0 : N ≠ 0 := by omega
  obtain ⟨r, hrR⟩ := Finset.card_pos.1 (by omega : 0 < (repPrimes N).card)
  have hrR' := Finset.mem_filter.1 hrR
  have hrp := Nat.prime_of_mem_primeFactors hrR'.1
  have hr2 : r ^ 2 ∣ N := (hrp.pow_dvd_iff_le_factorization hN0).2 hrR'.2
  rcases theoremE_shapes hp hq hpq hJ ⟨r, hrp, hr2⟩ with
    ⟨r, V, hr, hV, hrV, hV2, hNV⟩ | ⟨r₁, r₂, V, hr₁, hr₂, h12, -, -, -, hNV, -, -⟩
  · try rw [← hNdef] at hNV
    have hcard : ∀ e, e ≠ 0 → N = r ^ e * V → V.primeFactors.card ≤ 2 := fun e he h => by
      have := card_le_simpleCount (pow_ne_zero e hr.ne_zero) hV (Nat.Coprime.pow_left e hrV)
      rw [← h] at this; omega
    rcases hNV with h | h
    · exact theorem_E_single_rep hp hq hpq hJ hr hV hrV le_rfl (by omega)
        (hcard 2 (by norm_num) h) h
    · exact theorem_E_single_rep hp hq hpq hJ hr hV hrV (by norm_num) (by omega)
        (hcard 3 (by norm_num) h) h
  · try rw [← hNdef] at hNV
    have m1 : r₁ ∈ repPrimes N :=
      mem_repPrimes hN0 hr₁ (hNV ▸ ⟨r₂ ^ 2 * V, by ring⟩)
    have m2 : r₂ ∈ repPrimes N :=
      mem_repPrimes hN0 hr₂ (hNV ▸ ⟨r₁ ^ 2 * V, by ring⟩)
    have : 2 ≤ (repPrimes N).card := by
      rw [← Finset.card_pair h12]
      exact Finset.card_le_card (by
        intro x hx; rcases Finset.mem_insert.1 hx with rfl | hx
        · exact m1
        · rw [Finset.mem_singleton.1 hx]; exact m2)
    omega

/-- **Theorem E, exponent decomposition (wrapper of `theoremE_shapes`).** If some `r^2 ∣ N`, then
either `N = r^a V` with `a ∈ {2, 3}` and `V` squarefree prime to `r` with `ω(V) ≥ 2`, or
`N = r₁^2 r₂^2 V` with `V` squarefree prime to `r₁ r₂`, `ω(V) ≥ 1`, `r₁ r₂ ∣ L(p)` and
`q > 5p^2 - 4p - 3`. -/
theorem theorem_E_exponent_decomposition {p q : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (hR : ∃ r, r.Prime ∧ r ^ 2 ∣ p ^ 2 * q + 12) :
    (∃ r V : ℕ, r.Prime ∧ Squarefree V ∧ Nat.Coprime r V ∧ 2 ≤ V.primeFactors.card ∧
        (p ^ 2 * q + 12 = r ^ 2 * V ∨ p ^ 2 * q + 12 = r ^ 3 * V)) ∨
      (∃ r₁ r₂ V : ℕ, r₁.Prime ∧ r₂.Prime ∧ r₁ ≠ r₂ ∧ Squarefree V ∧
        Nat.Coprime (r₁ * r₂) V ∧ 1 ≤ V.primeFactors.card ∧
        p ^ 2 * q + 12 = r₁ ^ 2 * r₂ ^ 2 * V ∧
        ((r₁ * r₂ : ℕ) : ℤ) ∣ (p : ℤ) ^ 3 - p ^ 2 - 12 ∧ 5 * (p : ℤ) ^ 2 - 4 * p - 3 < q) :=
  theoremE_shapes hp hq hpq hJ hR

/-- **Theorem E, two-repeated-prime branch: proved constraints (not emptiness).** If two distinct
primes `r₁, r₂` have squares dividing `N` and `N` has a further prime factor `t`, then neither
cube divides `N`, `r₁ r₂ ∣ L(p)` and `q > 5p^2 - 4p - 3`. -/
theorem theorem_E_double_rep {p q r₁ r₂ t : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (h1 : r₁.Prime) (h2 : r₂.Prime) (ht : t.Prime) (h12 : r₁ ≠ r₂)
    (ht1 : t ≠ r₁) (ht2 : t ≠ r₂) (hd1 : r₁ ^ 2 ∣ p ^ 2 * q + 12)
    (hd2 : r₂ ^ 2 ∣ p ^ 2 * q + 12) (hdt : t ∣ p ^ 2 * q + 12) :
    ¬ r₁ ^ 3 ∣ p ^ 2 * q + 12 ∧ ¬ r₂ ^ 3 ∣ p ^ 2 * q + 12 ∧
      ((r₁ * r₂ : ℕ) : ℤ) ∣ (p : ℤ) ^ 3 - p ^ 2 - 12 ∧ 5 * (p : ℤ) ^ 2 - 4 * p - 3 < q :=
  ⟨fun h => theoremE_iv hp hq hpq hJ h1 h2 ht h12 ht1 ht2 h hd2 hdt,
    fun h => theoremE_iv hp hq hpq hJ h2 h1 ht h12.symm ht2 ht1 h hd1 hdt,
    theoremE_iv_dvd hp hq hpq hJ h1 h2 h12 hd1 hd2,
    theoremE_ii hp hq hpq hJ h1 h2 ht h12 ht1 ht2 hd1 hd2 hdt⟩

/-- **Excess bounds for two repeated primes.** Each repeated prime satisfies `N ≤ rᵢ^2 δ` with
`δ = q + 2p + 1`, and `√L(p) < N/δ`. -/
theorem double_rep_excess_bound {p q r₁ r₂ t : ℕ} (hp : p.Prime) (hq : q.Prime) (hpq : p ≠ q)
    (hJ : Jumps (p ^ 2 * q)) (h1 : r₁.Prime) (h2 : r₂.Prime) (ht : t.Prime) (h12 : r₁ ≠ r₂)
    (ht1 : t ≠ r₁) (ht2 : t ≠ r₂) (hd1 : r₁ ^ 2 ∣ p ^ 2 * q + 12)
    (hd2 : r₂ ^ 2 ∣ p ^ 2 * q + 12) (hdt : t ∣ p ^ 2 * q + 12) :
    ((p ^ 2 * q + 12 : ℕ) : ℤ) ≤ (r₁ : ℤ) ^ 2 * (q + 2 * p + 1) ∧
      ((p ^ 2 * q + 12 : ℕ) : ℤ) ≤ (r₂ : ℤ) ^ 2 * (q + 2 * p + 1) ∧
      Real.sqrt ((p : ℝ) ^ 3 - p ^ 2 - 12) <
        ((p ^ 2 * q + 12 : ℕ) : ℝ) / ((q : ℝ) + 2 * p + 1) :=
  ⟨theoremE_iv_size hp hq hpq hJ h1 hd1, theoremE_iv_size hp hq hpq hJ h2 hd2,
    theoremE_iv_sqrt hp hq hpq hJ (theoremE_ii hp hq hpq hJ h1 h2 ht h12 ht1 ht2 hd1 hd2 hdt)⟩

/-- **Theorem E, two-repeated-prime branch. OPEN.** The shapes `r^2 s^2 t` and `r^2 s^2 t u`
(pairwise distinct primes) have no solution. This is a named hypothesis, not a theorem; no
proof is given in this repository. -/
def TheoremETwoRep : Prop := R2S2TEmpty ∧ R2S2TUEmpty

/-- The open two-repeated-prime branch implies H2 (conditional; `H2_of_shapes`). -/
theorem H2_of_theoremETwoRep (h : TheoremETwoRep) : H2 := H2_of_shapes h.1 h.2

end P2qJumps
